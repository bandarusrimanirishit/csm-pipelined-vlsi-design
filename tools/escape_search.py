#!/usr/bin/env python3
"""Finds, for every cell port used by the CSM layout, a DRC-safe way to reach Metal-3:
   [port] -M1 arc-> (M1-M2 contact) -M2 arc-> (M2-M3 contact)   (M1 ports)
   [port] -M2 arc-> (M2-M3 contact)                              (M2 ports)
A candidate is accepted only if all NEW Metal-1 / Metal-2 shapes keep >= SAFE lambda from every cell shape of
another net, and either touch (gap 0) or keep >= SAFE from every shape of the SAME net (no notches: Electric
reports 'Notch ... LESS THAN 3' when same-net metal is separated by 0 < gap < spacing)."""
import sys
sys.path.insert(0, ".")
from gen_csm_lay import load_cells, lay_ports, LAY
from check_cell_clearance import shapes_of, gap

SAFE = 4.0
DIRS = ((1, 0), (-1, 0), (0, 1), (0, -1))
STEPS = [0] + [2 * k for k in range(1, 26)]           # 0, 2, ... 50 lambda

def rect_seg(x0, y0, x1, y1, w):
    return (min(x0, x1) - w / 2, min(y0, y1) - w / 2, max(x0, x1) + w / 2, max(y0, y1) + w / 2)
def pad(x, y, s=4): return (x - s / 2, y - s / 2, x + s / 2, y + s / 2)

def ok(layer_shapes, comp, rects):
    for r in rects:
        for s in layer_shapes:
            g = gap(r, s)
            if s[4] == comp:
                if 0 < g < SAFE: return False
            elif g < SAFE: return False
    return True

def candidates(cells, proto):
    cname = LAY[proto]
    sh, find, node = shapes_of(cells, cname)
    ports = lay_ports(cells, cname)
    exp_node = {l.split("|")[0][1:]: l.split("|")[3] for l in cells[cname] if l[0] == "E"}
    res = {}
    for lp, (px, py, kind) in ports.items():
        if exp_node[lp] in node and node[exp_node[lp]][0][0] == "I": continue
        comp = find((exp_node[lp], ""))
        cands = []
        m1opts = [((0, 0), 0)] if kind == "M2" else [((dx * L, dy * L), L) for (dx, dy) in DIRS for L in STEPS if not (L == 0 and (dx, dy) != DIRS[0])]
        for (o1, L1) in m1opts:
            e1 = (px + o1[0], py + o1[1])
            if kind == "M1":
                r1 = [pad(*e1)] + ([rect_seg(px, py, e1[0], e1[1], 4)] if L1 else [])
                if not ok(sh["Metal-1"], comp, r1): continue
            for (dx, dy) in DIRS:
                for L2 in STEPS:
                    if L2 == 0 and (dx, dy) != DIRS[0]: continue
                    e2 = (e1[0] + dx * L2, e1[1] + dy * L2)
                    r2 = [pad(*e2)] + ([pad(*e1)] if kind == "M1" else []) + ([rect_seg(e1[0], e1[1], e2[0], e2[1], 4)] if L2 else [])
                    if kind == "M2" and L2: r2.append(rect_seg(px, py, e2[0], e2[1], 4))
                    if not ok(sh["Metal-2"], comp, r2): continue
                    if 4 < L2 < 7: continue                      # M2 pads of the two contacts: overlap (<=4) or gap >= 3 (>=10), never a notch
                    cands.append({"port": (px, py), "kind": kind, "e1": e1 if kind == "M1" else None, "e2": e2, "cost": L1 + L2})
        cands.sort(key=lambda c: (c["cost"], abs(c["e2"][0] - px)))
        res[lp] = cands
    return res

if __name__ == "__main__":
    head, cells, order = load_cells(sys.argv[1])
    for proto in ("nand", "inverter", "full_adder"):
        r = candidates(cells, proto)
        print("=====", proto)
        for lp, c in r.items():
            print(f"  {lp:5s} port {c[0]['port'] if c else '?'} kind {c[0]['kind'] if c else '?'}: {len(c)} candidates; best e1={c[0]['e1']} e2={c[0]['e2']}" if c else f"  {lp}: NO SAFE CANDIDATE")
