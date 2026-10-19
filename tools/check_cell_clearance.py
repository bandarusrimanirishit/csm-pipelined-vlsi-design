#!/usr/bin/env python3
"""For every port that the CSM layout touches, checks the ADDED metal (M1-M2 pad, M2 stub, M2-M3 pad) against the
cell's own Metal-1 / Metal-2 shapes (arcs w=3, contact/pin pads) that belong to a DIFFERENT net than the port.
Reports the closest approach; anything < required spacing (M1 3, M2 3) is listed.
usage: check_cell_clearance.py <lib.jelib>"""
import sys
sys.path.insert(0, ".")
from gen_csm_lay import load_cells, lay_ports, LAY, ESC

def shapes_of(cells, cellname, ox=0.0, oy=0.0, par=None, prefix="", out=None):
    """Flattened Metal-1/Metal-2 shapes of a cell (sub-instances included), with nets resolved through
    arcs, contacts and exported sub-cell ports.  Returns (shapes, find, exportnode->key)."""
    top = par is None
    if top: par, out = {}, {"Metal-1": [], "Metal-2": []}
    def find(x):
        par.setdefault(x, x)
        while par[x] != x: par[x] = par[par[x]]; x = par[x]
        return x
    ls = cells[cellname]
    node = {}
    for l in ls:
        p = l.split("|")
        if l[0] in "NI" and "Facet" not in l: node[p[1]] = (p[0][1:], float(p[3]) + ox, float(p[4]) + oy)
    K = lambda n, port="": (prefix + n, port)
    for l in ls:
        p = l.split("|")
        if l[0] == "I":
            sub = p[0][1:]; sx, sy = float(p[3]), float(p[4])
            assert p[5] == "", "rotated sub-instance not handled"
            shapes_of(cells, sub, ox + sx, oy + sy, par, prefix + p[1] + "/", out)
            # exported ports of the sub-cell -> their internal nodes
            for e in cells[sub]:
                if e[0] == "E":
                    q = e[1:].split("|"); par[find((prefix + p[1], q[0]))] = find((prefix + p[1] + "/" + q[3], q[4]))
        elif l[0] == "A" and p[0] in ("AMetal-1", "AMetal-2"):
            a, b = K(p[5], p[6]), K(p[9], p[10]); par[find(a)] = find(b)
            x0, y0, x1, y1 = float(p[7]) + ox, float(p[8]) + oy, float(p[11]) + ox, float(p[12]) + oy
            w = (3.0 + float(p[3])) / 2 if p[3] else 1.5          # thickness = 3 + width field (measured in Electric)
            out[p[0][1:]].append([min(x0, x1) - w, min(y0, y1) - w, max(x0, x1) + w, max(y0, y1) + w, a])
    for n, (typ, x, y) in node.items():
        if typ.startswith("generic") or n.startswith("art"): continue
        if "Metal-1-Metal-2-Con" in typ:
            for layer in ("Metal-1", "Metal-2"): out[layer].append([x - 2, y - 2, x + 2, y + 2, K(n)])
        elif "Metal-1-" in typ and "Con" in typ: out["Metal-1"].append([x - 2, y - 2, x + 2, y + 2, K(n)])
    if top:
        for layer in out:
            for r in out[layer]: r[4] = find(r[4])
        return out, find, node
    return None

def gap(a, b):
    dx = max(a[0] - b[2], b[0] - a[2], 0); dy = max(a[1] - b[3], b[1] - a[3], 0); return (dx * dx + dy * dy) ** .5

def main(path):
    head, cells, order = load_cells(path)
    bad = 0
    for proto, cname in LAY.items():
        if proto == "AND2": continue                              # nested instances: ports exported from sub-cells
        sh, find, node = shapes_of(cells, cname)
        ports = lay_ports(cells, cname)
        exp_node = {}
        for l in cells[cname]:
            if l[0] == "E": p = l.split("|"); exp_node[p[0][1:]] = p[3]
        for lp, (px, py, kind) in ports.items():
            if lp in ("vdd", "gnd"): continue
            comp = find((exp_node[lp], ""))
            if exp_node[lp] in node and node[exp_node[lp]][0][0] == "I":      # nested export (AND2)
                continue
            dx, dy = ESC[proto].get(lp, (0, 0))
            added = []                                             # (layer, rect)
            if kind == "M1": added.append(("Metal-1", (px - 2.5, py - 2.5, px + 2.5, py + 2.5)))
            xlo, xhi = sorted((px, px + dx)); ylo, yhi = sorted((py, py + dy))
            added.append(("Metal-2", (xlo - 2.5, ylo - 2.5, xhi + 2.5, yhi + 2.5)))            # pads at both ends + stub
            for layer, r in added:
                need = 3
                worst = None
                for s in sh[layer]:
                    if s[4] == comp: continue
                    g = gap((r[0], r[1], r[2], r[3]), s)
                    if worst is None or g < worst[0]: worst = (g, s)
                flag = "  <-- CHECK" if worst and worst[0] < need else ""
                if flag: bad += 1
                print(f"{proto:10s} {lp:5s} {layer}: closest foreign shape {worst[0]:.1f} lambda (need {need}){flag}")
    # ---- rail links: a straight Metal-2 run at the rail port's y across the whole cell
    for proto, cname in LAY.items():
        if proto == "AND2": continue
        sh, find, node = shapes_of(cells, cname)
        ports = lay_ports(cells, cname)
        exp_node = {l.split("|")[0][1:]: l.split("|")[3] for l in cells[cname] if l[0] == "E"}
        xs = [r[0] for r in sh["Metal-2"]] + [r[2] for r in sh["Metal-2"]]
        for rail in ("vdd", "gnd"):
            px, py, _ = ports[rail]; comp = find((exp_node[rail], ""))
            r = (min(xs) - 5, py - 1.5, max(xs) + 5, py + 1.5)
            worst = min(((gap(r, s), s) for s in sh["Metal-2"] if s[4] != comp), key=lambda t: t[0])
            flag = "  <-- CHECK" if worst[0] < 3 else ""
            if flag: bad += 1
            print(f"{proto:10s} {rail} link across cell: closest foreign Metal-2 {worst[0]:.1f} lambda (need 3){flag}")
    print("ports/links below the assumed spacing:", bad)

if __name__ == "__main__":
    main(sys.argv[1])
