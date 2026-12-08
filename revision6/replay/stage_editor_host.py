"""Prepare a private Code - OSS extension-host replay with hash-verified local text."""
import argparse
import csv
from hashlib import sha256
import json
from pathlib import Path
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("base", "samples", "inventory", "cases", "microsoft-viewer", "independent-viewer", "out"):
        parser.add_argument("--" + name, type=Path, required=True)
    args = parser.parse_args()
    sys.path.insert(0, str(args.base / "code"))
    from coordinate_audit import SCANNER_PATH, scanner_from

    scanner = scanner_from(args.base / SCANNER_PATH)
    inventory = {r["sha"]: r for r in scanner.load_inventory(args.base / "origins/inventory.csv")}
    with args.inventory.open(encoding="utf-8", newline="") as handle:
        for row in csv.DictReader(handle):
            sha = row["sha256"]
            inventory[sha] = {"name": row["local_filename"], "sha": sha, "md5": row["md5"], "size": int(row["bytes"])}
    payload = json.loads(args.cases.read_text())
    args.out.mkdir(mode=0o700)
    for sha in payload["documents"]:
        data, reason = scanner.safe_read(args.samples, inventory[sha])
        if reason or sha256(data).hexdigest() != sha:
            raise ValueError("cannot authenticate editor bytes")
        (args.out / f"cases-{sha}.bin").write_bytes(data)
    (args.out / "cases.json").write_text(json.dumps(payload))
    (args.out / "package.json").write_text(json.dumps({
        "name": "sarif-replay-local", "version": "0.0.1", "publisher": "local",
        "engines": {"vscode": "^1.90.0"}, "activationEvents": [], "main": "./test.cjs"
    }))
    shutil.copyfile(HERE / "editor-host-test.cjs", args.out / "test.cjs")
    subprocess.run(["node", str(HERE / "stage_editor_modules.mjs"), str(args.microsoft_viewer),
                    str(args.independent_viewer), str(args.out)], check=True)


if __name__ == "__main__":
    main()
