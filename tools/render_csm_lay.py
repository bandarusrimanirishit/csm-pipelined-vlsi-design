#!/usr/bin/env python3
"""Draws CSM;1{lay}: cell footprints (from their node extents), Metal-2 / Metal-3 / Metal-4 routing, contacts.
usage: render_csm_lay.py <lib.jelib> <out.png> [x0 y0 x1 y1]"""
import sys
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
sys.path.insert(0, ".")
from gen_csm_lay import load_cells, LAY
head, cells, order = load_cells(sys.argv[1])
base = {c: p for p, c in LAY.items()}
def extent(cname):
    xs, ys = [], []
    for l in cells[cname]:
        p = l.split("|")
        if l[0] == "N" and "Facet" not in l: xs.append(float(p[3])); ys.append(float(p[4]))
        if l[0] == "I":
            e = extent(p[0][1:]); xs += [e[0] + float(p[3]), e[2] + float(p[3])]; ys += [e[1] + float(p[4]), e[3] + float(p[4])]
    return min(xs), min(ys), max(xs), max(ys)
ext = {c: extent(c) for c in LAY.values()}
COL = {"nand": "#ffd966", "AND2": "#f4b183", "inverter": "#a9d18e", "full_adder": "#9dc3e6"}
lay = cells["CSM;1{lay}"]
fig, ax = plt.subplots(figsize=(24, 20) if len(sys.argv) < 4 else (18, 12))
LC = {"Metal-2": ("#2e75b6", 0.5), "Metal-3": ("#c00000", 0.3), "Metal-4": ("#548235", 0.5)}
for l in lay:
    p = l.split("|")
    if l[0] == "I":
        e = ext[p[0][1:]]; x, y = float(p[3]), float(p[4])
        if p[5] == "RRR": e = (e[1], -e[2], e[3], -e[0])                     # (x,y) -> (y,-x)
        ax.add_patch(Rectangle((x + e[0], y + e[1]), e[2] - e[0], e[3] - e[1], fc=COL[base[p[0][1:]]], ec="k", lw=0.4, zorder=1, alpha=0.9))
for l in lay:
    p = l.split("|")
    if l[0] == "A" and p[0][1:] in LC:
        c, w = LC[p[0][1:]]
        ax.plot([float(p[7]), float(p[11])], [float(p[8]), float(p[12])], c=c, lw=w, zorder=2 if p[0][1:] != "Metal-4" else 3)
    elif l[0] == "N" and p[0] in ("NMetal-2-Metal-3-Con", "NMetal-3-Metal-4-Con", "NMetal-1-Metal-2-Con"):
        ax.plot(float(p[3]), float(p[4]), "s", c="k", ms=1.2, zorder=4)
ax.set_aspect("equal")
if len(sys.argv) >= 7: ax.set_xlim(float(sys.argv[3]), float(sys.argv[5])); ax.set_ylim(float(sys.argv[4]), float(sys.argv[6]))
ax.axis("off"); fig.savefig(sys.argv[2], dpi=90 if len(sys.argv) < 4 else 130, bbox_inches="tight")
