import sys, csv, json
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from simulador.core import latencias as L
from simulador.parser.parser import parse
from simulador.procesadores.uniciclo import Uniciclo
from simulador.procesadores.multiciclo import Multiciclo
from simulador.procesadores.segmentado_stalls import SegmentadoStalls
from simulador.procesadores.segmentado_forwarding import SegmentadoForwarding
B = Path(sys.argv[2]); P = parse("nop")
rows = list(csv.DictReader(open(B / "resultados.csv")))
tot = {}
for f in rows:
    tot[f["procesador"]] = tot.get(f["procesador"], 0) + int(f["ciclos"])
out = []
base = L.T_MEM
for tm in (100, 150, 200, 250, 300, 400):
    L.T_MEM = tm
    per = {C.name: C(P).period_ps for C in (Uniciclo, Multiciclo, SegmentadoStalls, SegmentadoForwarding)}
    t = {k: tot[k] * per[k] for k in per}
    out.append({"T_MEM": tm, **{f"periodo {k}": v for k, v in per.items()},
                **{f"aceleracion {k}": round(t["Uniciclo"] / t[k], 3) for k in per}})
    print(tm, per, {k: round(t["Uniciclo"] / t[k], 2) for k in per})
L.T_MEM = base
json.dump({"ciclos_totales": tot, "barrido": out}, open(B / "sensibilidad.json", "w"), indent=1)
