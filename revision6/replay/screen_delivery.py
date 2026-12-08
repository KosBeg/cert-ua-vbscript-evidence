"""Screen byte-authenticated copies using predefined scalar contexts (static only)."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from closed_contexts import extra_contexts
from strict_markup import strict_scripts

MAX_MARKUP = 4 << 20
_HEX = re.compile(r"[Hh][0-9A-Fa-f]{1,8}")


def shape(tokens):
    parts = []
    for kind, text, _, _ in tokens:
        if kind == "num":
            parts.append("decimal" if "." in text else "integer")
        elif kind == "str":
            parts.append("hex-string")
        elif kind == "hex":
            parts.append("hex-literal")
        else:
            parts.append(text.lower())
    return " ".join(parts)


def qualified_ranges(scanner, view, fmt, name_class, counts):
    if fmt == "code" and name_class == "vbs":
        return [(0, len(view), 1)]
    if fmt != "html":
        counts["not-confirmed-text-vbscript"] += 1
        return []
    problems, strict = strict_scripts(view, max_bytes=MAX_MARKUP)
    for issue, count in problems.items():
        counts[issue] += count
    if not strict:
        counts["no-strict-vbscript-block"] += 1
    return [(start, end, 1 + len(scanner.NL.findall(view, 0, start))) for start, end in strict]


def merge_hex(tokens):
    """Recognize contiguous VB hex literals currently tokenized as '&' plus 'H...'."""
    out = []
    i = 0
    while i < len(tokens):
        k, text, start, line = tokens[i]
        if k == "op" and text == "&" and i + 1 < len(tokens):
            j, value, pos, _ = tokens[i + 1]
            if j == "id" and pos == start + 1 and _HEX.fullmatch(value):
                out.append(("hex", text + value, start, line))
                i += 2
                continue
        out.append(tokens[i])
        i += 1
    return out


def contexts(scanner, tokens, cond, rid, counts, mode):
    for start, end, kind, _, _ in scanner.harvest(tokens, cond, rid, counts):
        yield "baseline", kind, start, end
    for kind, start, end in extra_contexts(tokens):
        yield "additional", kind, start, end
    if mode == "extended":
        merged = merge_hex(tokens)
        if not any(t[0] == "hex" for t in merged):
            return
        # The scan parser accepts a hex token in the same syntactic places as a
        # numeric literal. The evaluator must validate the original spelling.
        alias = [("num" if k == "hex" else k, s, i, l) for k, s, i, l in merged]
        extended = [(kind, start, end)
                    for start, end, kind, _, _ in scanner.harvest(alias, cond, rid, Counter())]
        extended.extend(extra_contexts(merged))
        for kind, start, end in extended:
            if any(t[0] == "hex" for t in merged[start:end]):
                yield "hex-discovery", kind, (merged, start), end


def screen_one(scanner, check_expression, source, raw, scope):
    reject = Counter()
    enc, fmt, base, width, view = scanner.classify(raw, source["filename_in_report"])
    name_class = source["file_class"]
    observed = {
        "report": source["cert_ua_article_id"], "sha256": source["sha256"],
        "file_class": name_class, "heuristic_format": fmt, "lexical_encoding": enc,
        "bytes": source["bytes"],
    }
    loci, seen, self_observer = [], set(), Counter()
    counts = Counter()
    if view is not None:
        codec = "latin-1" if width == 1 else ("utf-16-le" if "le" in enc else "utf-16-be")
        blocks = qualified_ranges(scanner, view, fmt, name_class, reject)
        observed["blocks"] = len(blocks)
        for bounds in blocks:
            for tokens, conditional in scanner.statements(view, *bounds):
                counts["statements"] += 1
                for t in tokens:
                    if t[0] == "id" and t[1].lower() in {"vartype", "typename", "chrw", "chr"}:
                        self_observer[t[1].lower()] += 1
                if any(t[0] in {"amb", "cont"} for t in tokens):
                    reject["statement-with-continuation-or-ambiguous-quote"] += 1
                    continue
                for pass_name, kind, first, stop in contexts(
                    scanner, tokens, conditional, source["cert_ua_article_id"], reject, scope
                ):
                    values = tokens
                    if pass_name == "hex-discovery":
                        values, first = first
                    segment = values[first:stop]
                    begin_view = segment[0][2]
                    end_view = segment[-1][2] + len(segment[-1][1])
                    begin, end = base + width * begin_view, base + width * end_view
                    loc = begin, end
                    if loc in seen:
                        continue
                    expr = view[begin_view:end_view]
                    fragment = raw[begin:end]
                    if fragment.decode(codec) != expr:
                        raise ValueError("source spelling disagrees with its byte interval")
                    if pass_name != "hex-discovery":
                        try:
                            check_expression(expr, "conditional" if kind == "increment_known" else "numeric")
                        except ValueError as reason:
                            reject[f"{pass_name}-grammar:" + str(reason).split("@")[0]] += 1
                            continue
                    elif len(expr) > 120 or not expr.isascii() or not expr.isprintable():
                        reject["hex-discovery-safety-prescreen"] += 1
                        continue
                    seen.add(loc)
                    loci.append({
                        "report": source["cert_ua_article_id"], "source_sha256": source["sha256"],
                        "local_filename": source["local_filename"], "kind": kind, "series": pass_name,
                        "span_sha256": sha256(fragment).hexdigest(), "start": begin, "end": end,
                        "line": segment[0][3], "codec": codec, "expression": expr, "shape": shape(segment),
                    })
                    counts[pass_name] += 1
    else:
        reject["no-lexical-text-view"] += 1
    observed.update({**counts, "refusals": dict(sorted(reject.items())), "consumer_tokens": dict(self_observer)})
    return observed, loci


def run(base, inventory, samples, scope):
    sys.path.insert(0, str(base / "code"))
    from allowlist import check_expression
    from coordinate_audit import SCANNER_PATH, scanner_from
    scanner = scanner_from(base / SCANNER_PATH)
    with inventory.open(encoding="utf-8", newline="") as handle:
        rows = list(csv.DictReader(handle))
    by, files, loci = defaultdict(Counter), [], []
    for row in rows:
        src = {
            "name": row["local_filename"], "md5": row["md5"], "sha": row["sha256"],
            "size": int(row["bytes"]),
        }
        raw, reason = scanner.safe_read(samples, src)
        if reason:
            raise ValueError("source bytes could not be verified: " + reason)
        observed, sites = screen_one(scanner, check_expression, row, raw, scope)
        by[row["cert_ua_article_id"]].update(
            files=1, admitted_files=bool(sites), blocks=observed.get("blocks", 0),
            baseline=observed.get("baseline", 0), additional=observed.get("additional", 0),
            hex_discovery=observed.get("hex-discovery", 0),
        )
        files.append(observed)
        loci.extend(sites)

    def report_group(rows):
        shapes = Counter(row["shape"] for row in rows)
        return {
            "positions": len(rows),
            "files": len({row["source_sha256"] for row in rows}),
            "reports": len({row["report"] for row in rows}),
            "exact_texts": len({row["expression"] for row in rows}),
            "shapes": len(shapes),
            "shape_counts": dict(shapes.most_common(35)),
            "by_kind": dict(Counter(row["kind"] for row in rows)),
            "positions_by_report": dict(Counter(row["report"] for row in rows)),
        }

    summary = {
        "delivery_files": len(files),
        "delivery_bulletins": len(by),
        "files_with_vbscript_blocks": sum(f.get("blocks", 0) > 0 for f in files),
        "bulletins_with_vbscript_blocks": sum(r["blocks"] > 0 for r in by.values()),
        "files_with_admitted_positions": sum(r["admitted_files"] for r in by.values()),
        "bulletins_with_admitted_positions": sum(r["admitted_files"] > 0 for r in by.values()),
        "by_report": {k: dict(v) for k, v in sorted(by.items())},
        "series": {
            name: report_group([r for r in loci if r["series"] == name])
            for name in ("baseline", "additional", "hex-discovery")
        },
        "files": files,
    }
    return summary, loci


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("base", "inventory", "samples", "out"):
        p.add_argument("--" + name, type=Path, required=True)
    p.add_argument("--scope", choices=("frozen", "extended"), default="frozen")
    args = p.parse_args()
    summary, loci = run(args.base, args.inventory, args.samples, args.scope)
    args.out.mkdir()
    (args.out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    (args.out / "private-position-index.json").write_text(json.dumps(loci, indent=2) + "\n")
    print(json.dumps({k: v for k, v in summary.items() if k not in {"files", "by_report"}}, indent=2))


if __name__ == "__main__":
    main()
