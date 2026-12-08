"""Repeat on Wine with only a regenerated private scalar probe mounted."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from deliberate_scalar_trials import ASCII_SOURCE


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("base", "trials", "wine-root"):
        parser.add_argument("--" + name, required=True, type=Path)
    args = parser.parse_args()
    sys.path.insert(0, str(args.base / "code"))
    from allowlist import check_expression
    from vbs_differential import Sandbox, Wine

    # Regenerate from source records with the public preparation command first.
    # The expected observer is built from checked expressions and fixed code.
    from deliberate_scalar_trials import observer
    queries = json.loads((args.trials / "private-queries.json").read_text())
    for trial in queries:
        original = trial["actual"]
        if not ASCII_SOURCE.fullmatch(original):
            check_expression(original)
        check_expression(trial["candidate"])
    expected = observer(queries)
    probe = args.trials / "typed-lphase.vbs"
    if expected != probe.read_bytes():
        raise ValueError("probe differs from the fixed scalar harness")
    wine = Wine(SimpleNamespace(wine_root=args.wine_root, wine=args.wine_root / "usr/bin/wine"), Sandbox(False))
    with TemporaryDirectory(dir=args.trials.resolve()) as temporary:
        root = Path(temporary)
        inputs = root / "probes"
        inputs.mkdir()
        (inputs / "trial.vbs").write_bytes(expected)

        def one(i):
            prefix = root / f"instance-{i}"
            prefix.mkdir()
            result = wine.run(prefix, inputs, ["cscript.exe", "//nologo", "//T:60", r"Z:\work\trial.vbs"], 120)
            (args.trials / f"wine-{i}.stdout").write_bytes(result.stdout)
            (args.trials / f"wine-{i}.stderr").write_bytes(result.stderr)
            result.check_returncode()

        with ThreadPoolExecutor(max_workers=2) as pool:
            list(pool.map(one, (1, 2)))


if __name__ == "__main__":
    main()
