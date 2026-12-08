"""Run a checked literal-output observer in two fresh isolated Wine prefixes."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace

sys.path.insert(0, str(Path(__file__).resolve().parent))
from prepare_tool_replay import build_program


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for field in ("base", "trial", "wine-root"):
        p.add_argument("--" + field, type=Path, required=True)
    args = p.parse_args()
    sys.path.insert(0, str(args.base / "code"))
    from vbs_differential import Sandbox, Wine
    trial = args.trial.resolve()
    probe = build_program(json.loads((trial / "private-probe.json").read_text()))
    if (trial / "typed-ltool.vbs").read_bytes() != probe:
        raise ValueError("input differs from the fixed scalar observer")
    wine = Wine(SimpleNamespace(wine_root=args.wine_root, wine=args.wine_root / "usr/bin/wine"), Sandbox(False))
    with TemporaryDirectory(dir=trial) as temporary:
        folder = Path(temporary)
        inputs = folder / "input"
        inputs.mkdir()
        (inputs / "probe.vbs").write_bytes(probe)

        def run(i):
            prefix = folder / f"prefix-{i}"
            prefix.mkdir()
            result = wine.run(prefix, inputs, ["cscript.exe", "//nologo", "//T:60", r"Z:\work\probe.vbs"], 120)
            (trial / f"wine-{i}.stderr").write_bytes(result.stderr)
            (trial / f"wine-{i}.stdout").write_bytes(result.stdout)
            result.check_returncode()
            return len(result.stdout.splitlines())

        with ThreadPoolExecutor(max_workers=2) as pool:
            print(list(pool.map(run, (1, 2))))


if __name__ == "__main__":
    main()
