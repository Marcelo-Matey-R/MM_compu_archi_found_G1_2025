import sys, json
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from simulador.parser.parser import parse_file
from simulador.procesadores.uniciclo import Uniciclo
B = Path(sys.argv[2]); out = {}
for p in sorted((B / "s").glob("*.s")):
    prog = parse_file(p)
    est = sum(1 for i in prog.instrs if i.op == "jal" and i.rd == 0 and i.imm == 4)
    cpu = Uniciclo(prog); din = 0
    while True:
        pc = cpu.state.pc
        info = cpu.step()
        i = info.stages.get("Uniciclo")
        if i is None: break
        if i.op == "jal" and i.rd == 0 and i.imm == 4: din += 1
        if info.halted: break
    out[p.stem] = {"estaticos": est, "dinamicos": din, "instr_estaticas": len(prog.instrs)}
    print(p.stem, out[p.stem])
json.dump(out, open(B / "redundantes.json", "w"), indent=1)
