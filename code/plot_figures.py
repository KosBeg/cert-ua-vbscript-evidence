"""Regenerate the two manuscript plots from archived native VBScript observations."""

import argparse
import json
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch


NAVY = "#183052"
TEAL = "#167469"
ORANGE = "#a84b22"
FAINT = "#e7ebf2"
INK = "#1e2430"


def numeric_guard(root, out):
    rows = {0: [], 1: []}
    for line in (root / "native/run-2/timer.txt").read_text(encoding="ascii").splitlines()[1:]:
        series, index, value, _, allowed = line.split("\t")
        rows[int(series)].append((int(index), float(value), allowed == "True"))
    source = json.loads((root / "timer/sources.json").read_text(encoding="utf-8"))[0]
    limit = int(source["points"]["init_maxWait"]["text"].split()[-1])
    fig, ax = plt.subplots(figsize=(6.8, 3.35))
    for series, title, color in ((0, "Вихідний крок {}", TEAL), (1, "Крок {} після заміни", ORANGE)):
        x, y, passed = zip(*rows[series])
        if not all(passed[:-1]) or passed[-1] or y[-1] != limit:
            raise ValueError("expected the first false guard at the end of each recorded series")
        label = str(y[1] - y[0]).replace(".", ",")
        ax.plot(x, y, color=color, linewidth=2, label=title.format(label))
        ax.scatter(x[-1], y[-1], color=color, zorder=4, s=27)
        stop = x[-1]
        ax.annotate(str(stop), xy=(stop, limit), xytext=(-4 if stop > 10 else 0, 9),
                    textcoords="offset points", ha="center", color=color, fontweight="bold")
    ax.axhline(limit, color=NAVY, alpha=.55, linestyle="--", linewidth=1, label=f"Межа {limit}")
    last = rows[0][-1][0]
    ax.set(xlabel="Кількість застосованих оновлень", ylabel="Значення waited", xlim=(-1, last + 2), ylim=(0, limit + 5))
    ax.set_xticks([0, rows[1][-1][0], 20, 40, last])
    ax.grid(axis="y", color=FAINT, linewidth=.7)
    ax.spines[["top", "right"]].set_visible(False)
    ax.legend(loc="center right", frameon=False)
    fig.tight_layout()
    fig.savefig(out / "A-guard.png", dpi=300)
    plt.close(fig)


def phase_figure(root, out):
    native = root / "native-locale/native-1/typed-lstate-full.txt"
    rows = {}
    for line in native.read_text(encoding="ascii").splitlines():
        tag, *parts = line.split("\t")
        rows[tag] = {parts[i]: (parts[i+1], parts[i+2]) for i in range(0, len(parts), 3)}
    sarif = json.loads((root / "cut-audit/verified-order.sarif").read_text(encoding="utf-8"))
    orders = {r["properties"]["entry"]: r["codeFlows"][0]["threadFlows"][0]["locations"][-1]["executionOrder"]
              for r in sarif["runs"][0]["results"]}
    subtypes = {"2": "Integer", "5": "Double"}
    fig, ax = plt.subplots(figsize=(6.8, 2.8))
    ax.axis("off")
    ax.set_xlim(0, 1)
    ax.set_ylim(0, 1)
    for tag, title, x, color in (("S1.pre", "До присвоєння", .035, TEAL), ("S1.post", "Після присвоєння", .555, ORANGE)):
        ax.add_patch(FancyBboxPatch((x, .19), .41, .61, boxstyle="round,pad=0.015",
                                    facecolor="#f8fafc", edgecolor=color, linewidth=1))
        ax.text(x + .025, .684, title, weight="bold", color=color)
        for i, (name, (value, subtype)) in enumerate(rows[tag].items()):
            ax.text(x + .025, .53 - i * .14, f"{name} = {value.replace('.', ',')}  ·  {subtypes[subtype]}", fontsize=9)
        ax.text(x + .025, .27, f"Порядок {orders[tag + '/full']}", fontsize=9, color=NAVY, weight="bold")
    ax.add_patch(FancyArrowPatch((.465, .48), (.535, .48), arrowstyle="-|>", mutation_scale=14, color=NAVY))
    ax.text(.5, .91, "Той самий байтовий регіон присвоєння", ha="center", weight="bold", fontsize=9)
    fig.tight_layout(pad=.3)
    fig.savefig(out / "B-phases.png", dpi=300)
    plt.close(fig)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    cli.add_argument("--out", type=Path, required=True)
    args = cli.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 9, "text.color": INK, "axes.labelcolor": INK})
    numeric_guard(args.root, args.out)
    phase_figure(args.root, args.out)


if __name__ == "__main__":
    main()
