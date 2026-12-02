import csv, json
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

B = Path(__file__).parent
rows = list(csv.DictReader(open(B / "resultados.csv")))
sens = json.load(open(B / "sensibilidad.json"))
PROG = ["suma_arreglo", "fibonacci", "factorial", "vocales", "matrices", "burbuja"]
NOMBRE = {"suma_arreglo": "suma\narreglo", "fibonacci": "fibonacci", "factorial": "factorial",
          "vocales": "vocales", "matrices": "matrices", "burbuja": "burbuja"}
PROCS = ["Uniciclo", "Multiciclo", "Segmentado (stalls)", "Segmentado (forwarding)"]
COL = {"Uniciclo": "#257de0", "Multiciclo": "#f47230",
       "Segmentado (stalls)": "#00b894", "Segmentado (forwarding)": "#f2a600"}
TXT, TXT2, GRID = "#191919", "#666666", "#e6e6e6"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": GRID, "axes.labelcolor": TXT2,
                     "xtick.color": TXT2, "ytick.color": TXT2, "axes.spines.top": False,
                     "axes.spines.right": False, "font.family": "DejaVu Sans"})
r = {(f["programa"], f["procesador"]): f for f in rows}

def estilo(ax):
    ax.yaxis.grid(True, color=GRID, lw=0.8); ax.set_axisbelow(True)
    ax.spines["left"].set_visible(False); ax.tick_params(length=0)

# 1. Aceleracion respecto al uniciclo
fig, ax = plt.subplots(figsize=(7.2, 3.3))
w = 0.2
for k, p in enumerate(PROCS):
    xs = [i + (k - 1.5) * w for i in range(len(PROG))]
    ys = [int(r[(n, "Uniciclo")]["tiempo_ps"]) / int(r[(n, p)]["tiempo_ps"]) for n in PROG]
    ax.bar(xs, ys, width=w - 0.03, color=COL[p], label=p, zorder=2)
    if p == "Segmentado (forwarding)":
        for x, y in zip(xs, ys):
            ax.text(x, y + 0.03, f"{y:.2f}", ha="center", va="bottom", fontsize=7, color=TXT)
ax.axhline(1, color=TXT2, lw=1, ls="--", zorder=1)
ax.set_xticks(range(len(PROG))); ax.set_xticklabels([NOMBRE[n] for n in PROG])
ax.set_ylabel("Aceleración respecto al uniciclo"); ax.set_ylim(0, 1.75)
estilo(ax)
ax.legend(ncol=4, frameon=False, loc="upper center", bbox_to_anchor=(0.5, 1.13), fontsize=8)
fig.tight_layout(); fig.savefig(B / "figuras/aceleracion.png", dpi=200); plt.close(fig)

# 2. Descomposicion del CPI de los dos segmentados
fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.1), sharey=True)
partes = [("Instrucción", "#257de0"), ("Stalls", "#f47230"), ("Flushes (2 por salto tomado)", "#00b894")]
for ax, p in zip(axes, ["Segmentado (stalls)", "Segmentado (forwarding)"]):
    for i, n in enumerate(PROG):
        f = r[(n, p)]; N = int(f["instrucciones"])
        S, F, C = int(f["stalls"]), int(f["flushes"]), int(f["ciclos"])
        seg = [1.0, S / N, 2 * (F - 1) / N]    # el flush del ret final no cuesta
        base = 0
        for (lab, col), v in zip(partes, seg):
            ax.bar(i, v, bottom=base, width=0.62, color=col, edgecolor="white",
                   lw=1, label=lab if i == 0 else None, zorder=2)
            base += v
        ax.text(i, base + 0.03, f"{C / N:.2f}", ha="center", va="bottom", fontsize=7, color=TXT)
    ax.set_title(p, fontsize=9, color=TXT)
    ax.set_xticks(range(len(PROG))); ax.set_xticklabels([NOMBRE[n] for n in PROG], fontsize=7.5)
    estilo(ax)
axes[0].set_ylabel("Ciclos por instrucción (CPI)"); axes[0].set_ylim(0, 2.6)
h, l = axes[0].get_legend_handles_labels()
fig.legend(h, l, ncol=3, frameon=False, loc="upper center", fontsize=8)
fig.tight_layout(rect=(0, 0, 1, 0.92)); fig.savefig(B / "figuras/cpi_segmentados.png", dpi=200); plt.close(fig)

# 3. Sensibilidad a la latencia de memoria
fig, ax = plt.subplots(figsize=(6.0, 3.0))
tm = [d["T_MEM"] for d in sens["barrido"]]
for p in PROCS[1:]:
    ys = [d[f"aceleracion {p}"] for d in sens["barrido"]]
    ax.plot(tm, ys, color=COL[p], lw=2, marker="o", ms=5, label=p, zorder=2)
    ax.text(tm[-1] + 8, ys[-1], p.replace("Segmentado ", "Seg. "), va="center", fontsize=7.5, color=TXT)
ax.axhline(1, color=TXT2, lw=1, ls="--", zorder=1)
ax.axvline(200, color=GRID, lw=1, zorder=0)
ax.text(203, 0.32, "valor del libro\n(200 ps)", fontsize=7, color=TXT2)
ax.set_xlabel("Latencia de lectura de memoria $t_{mem}$ (ps)")
ax.set_ylabel("Aceleración respecto al uniciclo")
ax.set_xlim(80, 500); ax.set_ylim(0.3, 1.85); estilo(ax)
# etiquetas directas al final de cada linea (sin leyenda duplicada)
fig.tight_layout(); fig.savefig(B / "figuras/sensibilidad_memoria.png", dpi=200); plt.close(fig)
print("ok")
