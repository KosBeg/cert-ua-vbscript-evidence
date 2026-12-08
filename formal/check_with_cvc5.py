"""Replay the published bit-vector queries with cvc5 1.3.3."""

from pathlib import Path

import cvc5


solver = cvc5.Solver()
solver.setOption("incremental", "true")
parser = cvc5.InputParser(solver)
source = Path(__file__).with_name("guarded-addsub.smt2")
parser.setFileInput(cvc5.InputLanguage.SMT_LIB_2_6, str(source))
while True:
    command = parser.nextCommand()
    if command.isNull():
        break
    result = command.invoke(solver, parser.getSymbolManager()).strip()
    if result:
        print(result.strip('"'))
