import sys, csv, json
from collections import Counter
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from simulador.parser.parser import parse_file
from simulador.procesadores.uniciclo import Uniciclo
from simulador.core.instr import Fmt
B = Path(sys.argv[2])
# ciclos del multiciclo por clase (FSM del equipo)
MC = {"load": 5, "store": 4, "R": 4, "I": 4, "U": 4, "jal": 4, "jalr": 5, "branch": 3, "sys": 3}
res = {}
for p in sorted((B / "s").glob("*.s")):
    cpu = Uniciclo(parse_file(p)); c = Counter()
    while True:
        info = cpu.step()
        i = info.stages.get("Uniciclo")
        if i is None: break
        k = ("load" if i.is_load else "store" if i.is_store else "branch" if i.is_branch
             else i.op if i.op in ("jal", "jalr") else "U" if i.op in ("lui", "auipc")
             else "sys" if i.fmt is Fmt.SYS else "R" if i.fmt is Fmt.R else "I")
        c[k] += 1
        if i.is_branch and any("salto" in e for e in info.events): c["branch_tomado"] += 1
        if info.halted: break
    res[p.stem] = dict(c)
json.dump(res, open(B / "mezcla_fina.json", "w"), indent=1)
rows = list(csv.DictReader(open(B / "resultados.csv")))
print("programa      N    MC_pred MC_real | stalls: pred real | fwd: pred real")
for n, c in res.items():
    N = sum(v for k, v in c.items() if k != "branch_tomado")
    mc = sum(MC[k] * v for k, v in c.items() if k in MC)
    r = {f["procesador"]: f for f in rows if f["programa"] == n}
    def pipe(name):
        f = r[name]; S, F = int(f["stalls"]), int(f["flushes"])
        return N + 4 + S + 2 * (F - 1), int(f["ciclos"])
    print(f"{n:12s} {N:5d} {mc:7d} {r['Multiciclo']['ciclos']:>7s} | {pipe('Segmentado (stalls)')} | {pipe('Segmentado (forwarding)')}", c)
