"""Compare possible exit visits of one real numeric loop component under an unknown conjunct."""

import argparse
from fractions import Fraction
import json
from pathlib import Path
import re
import sys

END_GUARD = re.compile(r"maxWait = ([0-9]+)\Z")
START = re.compile(r"waited = ([0-9]+)\Z")
STEP = re.compile(r"waited\s*=\s*waited\s*\+\s*([0-9]+(?:\.[0-9]+)?)\Z", re.I)


def observations(path):
    values = {}
    lines = path.read_bytes().decode("ascii").splitlines()
    if not lines or not lines[0].startswith("ENV\t"):
        raise ValueError("missing runtime record")
    for row in lines[1:]:
        case, visit, waited, tag, enters = row.split("\t")
        if enters not in ("True", "False"):
            raise ValueError("bad observed guard")
        values.setdefault(int(case), []).append((int(visit), Fraction(waited), int(tag), enters == "True"))
    return lines[0].split("\t")[1:], values


def verify_cases(sources, experiment, logs):
    p = sources[0]["points"]
    initial = Fraction(START.fullmatch(p["init_waited"]["text"])[1])
    limit = Fraction(END_GUARD.fullmatch(p["init_maxWait"]["text"])[1])
    if p["guard"]["text"] != "waited < maxWait":
        raise ValueError("wrong guard")
    thresholds = []
    for stmt in experiment["cases"]:
        inc = Fraction(STEP.fullmatch(stmt)[1])
        if inc <= 0:
            raise ValueError("positive step required")
        threshold = 0
        visit = initial
        while visit < limit:
            threshold += 1
            if threshold > 128:
                raise ValueError("trace exceeds supported bound")
            visit += inc
        thresholds.append(threshold)
    verified = {}
    for index, log in enumerate(logs, 1):
        engine, actual = observations(log)
        if set(actual) != set(range(len(thresholds))):
            raise ValueError("missing tested transformation")
        for case, bound in enumerate(thresholds):
            inc = Fraction(STEP.fullmatch(experiment["cases"][case])[1])
            want = [(k,initial + inc*k,2 if k == 0 else 5,k < bound) for k in range(bound + 1)]
            if actual[case] != want:
                raise ValueError(f"numeric projection of {log.name}, case {case} disagrees with source model")
        verified[f"{index}:{log.name}"] = {"engine":engine,"calls_per_case":[len(actual[k]) for k in sorted(actual)]}
    return thresholds, verified


def compare(thresholds, repo):
    sys.path.insert(0,str(repo.resolve()))
    from prototype.decision import ROBDD
    if len(thresholds) != 2:
        raise ValueError("comparison requires the distinct actually emitted transition")
    original, rewritten = thresholds
    bdd = ROBDD(10000)
    variables = [bdd.node(k,0,1) for k in range(max(thresholds) + 1)]
    def exits(t):
        reach = 1
        points = []
        for k, gate in enumerate(variables):
            enter = bdd.conj(reach,gate) if k < t else 0
            leave = bdd.conj(reach,bdd.neg(gate)) if k < t else reach
            points.append(leave)
            reach = enter
        if reach != 0:
            raise ValueError("unroll incompleteness")
        return points
    orig, candidate = exits(original), exits(rewritten)
    differs = [bdd.xor(x,y) for x,y in zip(orig,candidate)]
    total = 0
    for value in differs:
        total = bdd.disj(total,value)
    signed = 0 if original == rewritten else 1
    for gate in variables[:min(thresholds) + 1]:
        signed = bdd.conj(signed,gate)
    if total != signed:
        raise ValueError("unrolled exit difference disagrees with closed form")
    witness = bdd.witness(total) if total else {}
    # It is a symbolic model witness, not an additional specimen or an execution trace.
    return {"first_visit_differing_exit":next((i for i,v in enumerate(differs) if v),None),
            "numeric_limits":thresholds,"depends_on_first_external_gates":list(range(min(thresholds)+1)) if total else [],
            "reachability_disagrees":bool(total),"symbolic_sufficient_assignment":witness,
            "shared_ROBDD_allocated_nodes":len(bdd.nodes)}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for name in ("sources","experiment","root","out"):parser.add_argument("--"+name,type=Path,required=True)
    parser.add_argument("--log",action="append",type=Path,required=True)
    a=parser.parse_args()
    sources=json.loads(a.sources.read_text())
    experiment=json.loads(a.experiment.read_text())
    limits,verified=verify_cases(sources,experiment,a.log)
    result={"source_variants":len(sources),"hosts":verified,"proof":compare(limits,a.root)}
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result["proof"],ensure_ascii=True))

if __name__=="__main__":
    main()
