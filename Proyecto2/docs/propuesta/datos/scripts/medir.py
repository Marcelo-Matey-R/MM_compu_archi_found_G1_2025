"""Ejecuta cada programa en los 4 procesadores y guarda las metricas en CSV."""
import csv, sys, json
from collections import Counter
from pathlib import Path

sys.path.insert(0, sys.argv[1])            # carpeta Proyecto2 (copia)
from simulador.parser.parser import parse_file
from simulador.core.bits import s32
from simulador.core.instr import Fmt
from simulador.procesadores.uniciclo import Uniciclo
from simulador.procesadores.multiciclo import Multiciclo
from simulador.procesadores.segmentado_stalls import SegmentadoStalls
from simulador.procesadores.segmentado_forwarding import SegmentadoForwarding

PROCS = [Uniciclo, Multiciclo, SegmentadoStalls, SegmentadoForwarding]
ESPERADO = {"suma_arreglo": 45, "fibonacci": 46368, "factorial": 3628800,
            "burbuja": 15, "matrices": -22, "vocales": 16}
B = Path(sys.argv[2])

def mezcla(prog):
    """Mezcla dinamica de instrucciones, con el uniciclo como referencia."""
    cpu = Uniciclo(prog); c = Counter()
    while True:
        info = cpu.step()
        if info.halted and not info.stages.get("Uniciclo"):
            break
        i = info.stages["Uniciclo"]
        if i.is_load: c["cargas"] += 1
        elif i.is_store: c["stores"] += 1
        elif i.is_branch:
            c["saltos_cond"] += 1
            if any("salto" in e for e in info.events): c["saltos_tomados"] += 1
        elif i.is_jump: c["jal_jalr"] += 1; c["saltos_tomados"] += 1
        elif i.op in ("mul","mulh","mulhsu","mulhu","div","divu","rem","remu"): c["mul_div"] += 1
        else: c["alu"] += 1
        if info.halted: break
    return c

filas, mezclas = [], {}
for prog_path in sorted((B / "s").glob("*.s")):
    n = prog_path.stem
    prog = parse_file(prog_path)
    mezclas[n] = mezcla(prog)
    finales = []
    for P in PROCS:
        cpu = P(prog)
        haz = Counter()
        while not cpu.halted:
            info = cpu.step()
            for h in getattr(info, "hazards", ()):
                haz[h] += 1
        m = cpu.metrics()
        a0 = s32(cpu.state.regs.read(10))
        finales.append((cpu.state.regs.as_list(), bytes(cpu.state.mem._b)))
        assert a0 == ESPERADO[n], (n, P.name, a0)
        filas.append({"programa": n, "procesador": P.name, **m,
                      "ciclos_con_riesgo_datos": haz.get("datos", 0),
                      "ciclos_load_use": haz.get("load-use", 0),
                      "ciclos_control": haz.get("control", 0),
                      "ciclos_forwarding": haz.get("forwarding", 0),
                      "a0": a0})
    assert all(f == finales[0] for f in finales), f"{n}: estados finales distintos"

campos = list(dict.fromkeys(k for f in filas for k in f))
with open(B / "resultados.csv", "w", newline="") as fh:
    w = csv.DictWriter(fh, fieldnames=campos); w.writeheader(); w.writerows(filas)
json.dump({k: dict(v) for k, v in mezclas.items()}, open(B / "mezcla.json", "w"), indent=1)
print("OK: los 4 procesadores dan el mismo estado final y el valor esperado en los 6 programas")
