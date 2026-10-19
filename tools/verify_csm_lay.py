#!/usr/bin/env python3
"""Checks CSM;1{lay} of a DICD-style .jelib against CSM;1{sch}:
  grid / Manhattan / port positions / arc-to-node layer legality,
  LVS-lite (nets extracted from the layout arcs == nets of the schematic, exports match, vdd/gnd complete),
  spacing of the ADDED routing (Metal-2 stubs & rails, Metal-3, Metal-4, contact pads) between different nets.
NOT checked: DRC inside the cells or between added metal and cell internals -- run Electric's DRC for that.
usage: verify_csm_lay.py <lib.jelib>"""
import sys, os, itertools, collections
sys.path.insert(0, ".")
from gen_csm_lay import load_cells, lay_ports, sch_netlist, LAY, PORTMAP

# assumed drawn widths / required spacings (lambda) -- conservative MOSIS-style numbers
WID = {"Metal-2": 4, "Metal-3": 4, "Metal-4": 4}      # measured in Electric: arcs with width field 1 are 4 thick, all contacts are 4x4
SPC = {"Metal-2": 3, "Metal-3": 3, "Metal-4": 3}
PADS = {"Metal-2": 4, "Metal-3": 4, "Metal-4": 4}
CONTACT_LAYERS = {"Metal-1-Metal-2-Con": ("Metal-1", "Metal-2"), "Metal-2-Metal-3-Con": ("Metal-2", "Metal-3"), "Metal-3-Metal-4-Con": ("Metal-3", "Metal-4")}
PIN_LAYER = {"Metal-2-Pin": "Metal-2", "Metal-3-Pin": "Metal-3", "Metal-4-Pin": "Metal-4"}

def main(path):
    head, cells, order = load_cells(path)
    if "dff;1{lay}" in cells and os.environ.get("CSM_CELL", "CSM") != "dff":
        LAY["dff"] = "dff;1{lay}"; PORTMAP["dff"] = {"D": "D", "CLK": "CLK", "Q": "Q"}
    lay = cells[os.environ.get("CSM_CELL", "CSM") + ";1{lay}"]
    ports = {p: lay_ports(cells, c) for p, c in LAY.items()}
    base_of = {c: p for p, c in LAY.items()}
    inst, node, arcs, exports = {}, {}, [], []
    for l in lay:
        p = l.split("|")
        if l[0] == "I": inst[p[1]] = (base_of[p[0][1:]], float(p[3]), float(p[4]), p[5])
        elif l[0] == "N" and "Facet" not in l: node[p[1]] = (p[0][1:], float(p[3]), float(p[4]))
        elif l[0] == "A": arcs.append(p)
        elif l[0] == "E": exports.append(p)
    errs = []
    # ---- ports / geometry basics
    def pos(n, port):
        if n in inst:
            b, x, y, o = inst[n]; px, py, k = ports[b][port]
            if o == "RRR": px, py = py, -px
            else: assert o == ""
            return (x + px, y + py)
        return (node[n][1], node[n][2])
    par = {}
    def find(x):
        par.setdefault(x, x)
        while par[x] != x: par[x] = par[par[x]]; x = par[x]
        return x
    for a in arcs:
        layer = a[0][1:]; t, h = (a[5], a[6], float(a[7]), float(a[8])), (a[9], a[10], float(a[11]), float(a[12]))
        for e in (t, h):
            if (e[2] * 2) % 1 or (e[3] * 2) % 1: errs.append(f"off-grid {a[1]} {e}")
            if pos(e[0], e[1]) != (e[2], e[3]): errs.append(f"{a[1]}: endpoint {e[:2]} claims {e[2:]} but is at {pos(e[0], e[1])}")
            if e[0] not in inst:
                typ = node[e[0]][0]
                ok = (typ in CONTACT_LAYERS and layer in CONTACT_LAYERS[typ]) or PIN_LAYER.get(typ) == layer
                if not ok: errs.append(f"{a[1]}: {layer} arc ends on {typ}")
        if t[2] != h[2] and t[3] != h[3]: errs.append(f"slanted {a[1]}")
        par[find((t[0], t[1]))] = find((h[0], h[1]))
    for n, (b, x, y, o) in inst.items():
        if (x * 2) % 1 or (y * 2) % 1: errs.append(f"off-grid instance {n}")
    # ---- LVS-lite
    insts_s, comps = sch_netlist(cells[os.environ.get("CSM_CELL", "CSM") + ";1{sch}"])
    exp_nets = {}
    for c in comps.values():
        if c["pwr"]: continue
        if len(c["terms"]) + len(c["exp"]) >= 2 or c["exp"]: exp_nets[frozenset(c["terms"])] = tuple(sorted(c["exp"]))
    tie = frozenset(t for c in comps.values() if c["pwr"] == "vdd" for t in c["terms"])            # constants tied to vdd
    tieg = frozenset(t for c in comps.values() if c["pwr"] == "gnd" for t in c["terms"])           # constants tied to gnd
    got = collections.defaultdict(lambda: {"terms": set(), "exp": set()})
    for n, (b, x, y, o) in inst.items():
        if insts_s.get(n) != b: errs.append(f"instance {n}: schematic has {insts_s.get(n)}, layout has {b}")
        for lp in ports[b]:
            got[find((n, lp))]["terms"].add((n, lp))
    for e in exports:
        got[find((e[3], ""))]["exp"].add(e[0][1:])
    vdd = [g for g in got.values() if "vdd" in g["exp"]]; gnd = [g for g in got.values() if "gnd" in g["exp"]]
    if len(vdd) != 1 or len(gnd) != 1: errs.append("vdd/gnd exports missing")
    else:
        v, g = vdd[0]["terms"], gnd[0]["terms"]
        allv = {(n, "vdd") for n in inst}; allg = {(n, "gnd") for n in inst}
        if not (allv <= v and allg <= g): errs.append(f"rails incomplete: vdd missing {len(allv - v)}, gnd missing {len(allg - g)}")
        if v & g: errs.append("vdd and gnd shorted")
        if not tie <= v: errs.append("tie ports not on vdd")
        if (v - allv) != set(tie): errs.append(f"vdd net has unexpected terminals {sorted((v - allv) - set(tie))[:4]}")
        if not tieg <= g: errs.append("gnd tie ports not on gnd")
        if (g - allg) != set(tieg): errs.append("gnd net has unexpected terminals")
    seen = set()
    for g in got.values():
        sig = frozenset(t for t in g["terms"] if t[1] not in ("vdd", "gnd"))
        if not sig or g in (vdd[0] if vdd else None, gnd[0] if gnd else None): continue
        if g is (vdd[0] if vdd else None) or g is (gnd[0] if gnd else None): continue
        if sig in exp_nets:
            if tuple(sorted(g["exp"])) != exp_nets[sig]: errs.append(f"exports differ on net {sorted(sig)[:2]}: {g['exp']} vs {exp_nets[sig]}")
            seen.add(sig)
        elif len(sig) > 1 or g["exp"]: errs.append(f"layout net not in schematic: {sorted(sig)[:4]}")
    missing = set(exp_nets) - seen
    if missing: errs.append(f"{len(missing)} schematic nets not realised as one layout net, e.g. {sorted(next(iter(missing)))[:4]}")
    # ---- spacing of added metal
    comp_id = {}
    def cid(n, port): return find((n, port))
    shapes = collections.defaultdict(list)
    for a in arcs:
        layer = a[0][1:]
        if layer == "Metal-1": continue
        x0, y0, x1, y1 = float(a[7]), float(a[8]), float(a[11]), float(a[12]); w = WID[layer] / 2
        shapes[layer].append((min(x0, x1) - w, min(y0, y1) - w, max(x0, x1) + w, max(y0, y1) + w, cid(a[5], a[6]), a[1]))
    for n, (typ, x, y) in node.items():
        if typ in CONTACT_LAYERS:
            for layer in CONTACT_LAYERS[typ]:
                if layer != "Metal-1": shapes[layer].append((x - PADS[layer] / 2, y - PADS[layer] / 2, x + PADS[layer] / 2, y + PADS[layer] / 2, cid(n, ""), n))
        elif typ in PIN_LAYER:
            shapes[PIN_LAYER[typ]].append((x - 2, y - 2, x + 2, y + 2, cid(n, ""), n))
    nviol = 0
    for layer, sh in shapes.items():
        s = SPC[layer]; B = 200; grid = collections.defaultdict(list)
        for i, r in enumerate(sh):
            for gx in range(int((r[0] - s) // B), int((r[2] + s) // B) + 1):
                for gy in range(int((r[1] - s) // B), int((r[3] + s) // B) + 1): grid[(gx, gy)].append(i)
        done = set()
        for ids in grid.values():
            for i, j in itertools.combinations(ids, 2):
                if (i, j) in done: continue
                done.add((i, j)); a, b = sh[i], sh[j]
                if a[4] == b[4]: continue
                dx = max(a[0] - b[2], b[0] - a[2], 0); dy = max(a[1] - b[3], b[1] - a[3], 0)
                if dx < s and dy < s:
                    nviol += 1
                    if nviol <= 12: errs.append(f"{layer} spacing {a[5]} vs {b[5]}: dx={dx:.1f} dy={dy:.1f} (need {s})")
    print("instances:", len(inst), "| nodes:", len(node), "| arcs:", len(arcs), "| layout nets extracted:", len(got))
    print("routing-layer shapes checked:", {k: len(v) for k, v in shapes.items()}, "| spacing violations between different nets:", nviol)
    print("LVS-lite:", "schematic and layout nets MATCH" if not any(not e.startswith(("Metal", "off-grid", "slanted")) for e in errs) else "MISMATCH")
    print("ERRORS:", len(errs)); [print("  ", e) for e in errs[:30]]
    return len(errs)

if __name__ == "__main__":
    sys.exit(1 if main(sys.argv[1]) else 0)
