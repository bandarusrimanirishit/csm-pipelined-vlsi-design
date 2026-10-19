#!/usr/bin/env python3
"""Generates CSM;1{lay} for the DICD library from the verified CSM;1{sch} netlist.

Floorplan   : one row of cells per array stage (gates / S-link inverters / full adders), rows stacked,
              every instance on the 0.5-lambda grid, M2 power rails linked port-to-port along each row
              (same idea as venkat/CSM_layer1), rows tied together with vertical Metal-3 straps.
Signals     : every terminal is lifted with a contact stack (M1-M2 where the port is on M1, then M2-M3),
              optionally after a short horizontal Metal-2 stub, and goes straight UP on Metal-3 to the
              net's own horizontal Metal-4 track (M3-M4 contact, as in venkat's CSM_layer1 stacks).
              Every net has a unique M4 track and every terminal a unique x, so no two nets ever share a
              wire; M3 and M4 cross only on different layers.
usage: gen_csm_lay.py <DICD.jelib with CSM;1{sch}> <out DICD.jelib>"""
import sys, re, bisect, time

def load_cells(path):
    head, cells, cur, order = [], {}, None, []
    for l in open(path).read().split("\n"):
        if l.startswith("# Cell "): cur = l[7:]; cells[cur] = []; order.append(cur); continue
        if cur is None: head.append(l); continue
        if l == "X": cur = None; continue
        cells[cur].append(l)
    return head, cells, order

def fnum(v):
    v = float(v); return str(int(v)) if v.is_integer() else repr(v)

# ---------------------------------------------------------------- lay-cell ports (read from the jelib)
def lay_ports(cells, cell):
    ls = cells[cell]
    nodes = {l.split("|")[1]: l.split("|") for l in ls if l[0] in "NI"}
    out = {}
    for l in ls:
        if l[0] != "E": continue
        p = l.split("|"); name, node, port = p[0][1:], p[3], p[4]
        n = nodes[node]
        if n[0][0] == "N":
            typ = n[0][1:]; x, y = float(n[3]), float(n[4])
            kind = "M1" if typ in ("Metal-1-Pin", "Metal-1-Polysilicon-1-Con") else "M3" if typ == "Metal-3-Pin" else "M4" if typ == "Metal-4-Pin" else "M2"
            assert typ in ("Metal-1-Pin", "Metal-2-Pin", "Metal-1-Metal-2-Con", "Metal-1-Polysilicon-1-Con", "Metal-3-Pin", "Metal-4-Pin"), (cell, name, typ)
        else:                                           # export of a nested instance (AND2 rails)
            sub = n[0][1:]; ix, iy = float(n[3]), float(n[4])
            sx, sy, kind = lay_ports(cells, sub)[port]
            x, y = ix + sx, iy + sy
        out[name] = (x, y, kind)
    return out
def lay_ports3(cells, cell):
    return {k: v for k, v in lay_ports_raw(cells, cell).items()}
def lay_ports_raw(cells, cell):
    r = lay_ports(cells, cell); return r

LAY = {"nand": "nand;1{lay}", "AND2": "AND2;1{lay}", "inverter": "inverter__inverter;1{lay}", "full_adder": "full_adder;1{lay}"}
PORTMAP = {"nand": {"A": "A", "B": "B", "out": "out"}, "AND2": {"A": "A", "B": "B", "OUT": "out"},
           "inverter": {"inp": "INP", "out": "OUT"}, "full_adder": {p: p for p in ("A", "B", "Cin", "Cout", "sum")}}
# escape: horizontal Metal-2 stub length (signed) before the contact that starts the Metal-3 riser
ESC = {"nand": {"A": (0, 0), "B": (0, 0), "out": (14, 0)}, "AND2": {"A": (0, 0), "B": (0, 0), "out": (0, 0)},
       "inverter": {"INP": (0, 0), "OUT": (0, 0)},
       "full_adder": {"A": (-24, 0), "Cin": (0, 15.5), "B": (-56, 0), "Cout": (24, 0), "sum": (40, 0)}}
FOOT = {"nand": (-45, 55), "AND2": (-45, 100), "inverter": (-35, 35), "full_adder": (-450, 435)}
ROWP, GAP, D = 130, 28, 12          # row pitch, min cell gap, min riser x-spacing (all lambda)
TRACKP = 14                          # Metal-4 track pitch

# ---------------------------------------------------------------- netlist from the schematic
def sch_netlist(sch):
    par = {}
    def find(x):
        par.setdefault(x, x)
        while par[x] != x: par[x] = par[par[x]]; x = par[x]
        return x
    def uni(a, b): par[find(a)] = find(b)
    insts, power, exports, names = {}, [], {}, {}
    for l in sch:
        p = l.split("|")
        if l[0] == "I": insts[p[1]] = p[0][1:].split(";")[0]
        elif l.startswith("NPower"): power.append((p[1], "vdd"))
        elif l.startswith("NGround"): power.append((p[1], "gnd"))
        elif l[0] == "A":
            uni((p[5], p[6]), (p[9], p[10]))
            if not p[1].startswith("net@"): names.setdefault(p[1], []).append((p[5], p[6]))
        elif l[0] == "E": exports[p[0][1:]] = (p[3], p[4]); uni(("EXP", p[0][1:]), (p[3], p[4]))
    for nm, v in names.items():
        for e in v[1:]: uni(v[0], e)
    comps = {}
    for n, proto in insts.items():
        for sp, lp in PORTMAP[proto].items():
            comps.setdefault(find((n, sp)), {"terms": [], "exp": [], "pwr": False})["terms"].append((n, lp))
    for n, kind in power: comps.setdefault(find((n, "")), {"terms": [], "exp": [], "pwr": False})["pwr"] = kind      # "vdd" / "gnd"
    for e in exports: comps.setdefault(find(("EXP", e)), {"terms": [], "exp": [], "pwr": False})["exp"].append(e)
    return insts, comps

def main(src, dst):
    head, cells, order = load_cells(src)
    insts, comps = sch_netlist(cells["CSM;1{sch}"])
    ports = {p: lay_ports(cells, c) for p, c in LAY.items()}
    # ---- which FA does each non-FA instance feed?  (row / column of the consumer)
    net_of = {}
    for k, c in comps.items():
        for t in c["terms"]: net_of[t] = k
    def consumer(n, seen=()):
        proto = insts[n]
        outp = {"nand": "out", "AND2": "out", "inverter": "OUT"}[proto]
        c = comps[net_of[(n, outp)]]
        for (m, lp) in c["terms"]:
            if m == n: continue
            if insts[m] == "full_adder": return m
            if insts[m] == "inverter" and m not in seen: return consumer(m, seen + (n,))
        return None
    def fa_rc(n): m = re.match(r"FA(\d+)_(\d+)@", n); return int(m.group(1)), int(m.group(2))
    rowcol = {}
    for n, proto in insts.items():
        if proto == "full_adder": r, j = fa_rc(n); rowcol[n] = (r, j, 3)
    for n, proto in insts.items():
        if proto == "full_adder": continue
        f = consumer(n)
        if f is None:
            c = comps[net_of[(n, {"nand": "out", "AND2": "out", "inverter": "OUT"}[proto])]]
            rowcol[n] = (8, 7, 0) if "S15" in c["exp"] else (1, -1, 0)      # P15 inverter / P0 AND2
        else:
            r, j = fa_rc(f); rowcol[n] = (r, j, 0 if proto != "inverter" else 1)
    rows = {}
    for n, (r, j, k) in rowcol.items(): rows.setdefault(r, []).append((j, k, n))
    for r in rows: rows[r].sort()
    # ---- channel assignment: a net lives in the channel next to the rows it touches
    def net_rows(c): return sorted({rowcol[n][0] for n, _ in c["terms"]})
    vddnet = {"terms": [t for c in comps.values() if c["pwr"] for t in c["terms"]], "exp": [], "pwr": True}   # all Power ties are one net
    sigs = [c for c in comps.values() if not c["pwr"] and (len(c["terms"]) + len(c["exp"]) >= 2 or c["exp"])]
    def chan(c):
        r = net_rows(c)
        if len(r) == 1: return r[0] - 1                       # channel above row r (0 = top band)
        if len(r) == 2 and r[1] == r[0] + 1: return r[0]      # channel between the two rows
        return 0                                              # global nets (A/B buses ...) -> top band
    chan_of = {id(c): chan(c) for c in sigs}; chan_of[id(vddnet)] = 0
    ntr = {}
    for c in sigs + [vddnet]: ntr[chan_of[id(c)]] = ntr.get(chan_of[id(c)], 0) + 1
    ntr[0] = ntr.get(0, 0) + 1                                # + vdd strap connection
    RTOP, RBOT, MARG = 50, 40, 26
    height = {k: MARG * 2 + TRACKP * v for k, v in ntr.items()}
    Yv = {1: 0.0}
    for r in range(2, 9): Yv[r] = Yv[r - 1] - RBOT - height.get(r - 1, 2 * MARG) - RTOP
    chan_lo = {}; chan_hi = {}                                # extent of every channel
    chan_hi[0] = Yv[1] + RTOP + height.get(0, 0); chan_lo[0] = Yv[1] + RTOP
    for r in range(1, 8): chan_hi[r] = Yv[r] - RBOT; chan_lo[r] = Yv[r + 1] + RTOP
    # ---- placement: greedy, every riser keeps D from every riser whose y-interval overlaps its own
    risers = []                                               # (x, ylo, yhi)
    is_global = {id(c): (len(net_rows(c)) > 2 or (len(net_rows(c)) == 2 and net_rows(c)[1] != net_rows(c)[0] + 1)) for c in sigs + [vddnet]}
    def riser_span(n, lp, yport, c):
        k = chan_of[id(c)]
        if is_global[id(c)]: return (yport, chan_hi[0])
        return (chan_lo[k], yport) if yport >= chan_hi[k] else (yport, chan_hi[k])   # channel below / above the terminal
    def net_of_term(n, lp): return next(c for c in sigs + [vddnet] if (n, lp) in c["terms"])
    def free(items):
        for x, lo, hi in items:
            for (ux, ul, uh) in risers:
                if abs(x - ux) < D and lo <= uh + 6 and ul <= hi + 6: return False
        return True
    place, rails = {}, {}
    for r in sorted(rows):
        xcur = 0.0; row = []
        for (_j, _k, n) in rows[r]:
            proto = insts[n]; P = ports[proto]; lo_, hi_ = FOOT[proto]
            yoff = Yv[r] - P["vdd"][1]
            terms = []
            for lp in ESC[proto]:
                if (n, lp) in net_of: pass
                c = next((c for c in sigs + [vddnet] if (n, lp) in c["terms"]), None)
                if c is None: continue
                terms.append((lp, P[lp][0] + ESC[proto][lp][0], riser_span(n, lp, yoff + P[lp][1] + ESC[proto][lp][1], c)))
            x0 = round((xcur - lo_) * 2) / 2
            while not free([(x0 + e, s0, s1) for _lp, e, (s0, s1) in terms]): x0 += 0.5
            for _lp, e, (s0, s1) in terms: risers.append((x0 + e, s0, s1))
            place[n] = (x0, yoff); row.append(n); xcur = x0 + hi_ + GAP
        rails[r] = (Yv[r], row)
    xmin = min(place[n][0] + FOOT[insts[n]][0] for n in place)
    xmax = max(place[n][0] + FOOT[insts[n]][1] for n in place)
    top = chan_lo[0]
    # ---------------------------------------------------------------- emit
    now = int(time.time() * 1000)
    N, A, E = [], [], []
    cnt = {"c": 0, "p": 0, "a": 0}
    def node(proto, x, y, base):
        cnt[base] += 1; nm = f"{'contact' if base == 'c' else 'pin'}@{cnt[base]}"
        N.append(f"N{proto}|{nm}||{fnum(x)}|{fnum(y)}||||"); return nm
    def arc(layer, a, b):
        (an, ap, ax, ay), (bn, bp, bx, by) = a, b
        assert ax == bx or ay == by, (layer, a, b)
        ang = 0 if (ax - bx) > 0 else 1800 if (ax - bx) < 0 else 900 if (ay - by) > 0 else 2700
        cnt["a"] += 1
        A.append(f"A{layer}|net@{cnt['a']}|||S{ang}|{an}|{ap}|{fnum(ax)}|{fnum(ay)}|{bn}|{bp}|{fnum(bx)}|{fnum(by)}")
    def cpt(nm, x, y): return (nm, "", x, y)
    inst_lines = []
    for n in place:
        x0, y0 = place[n]; inst_lines.append(f"I{LAY[insts[n]]}|{n}||{fnum(x0)}|{fnum(y0)}|||D5G4;")
    def port_abs(n, lp):
        x0, y0 = place[n]; px, py, kind = ports[insts[n]][lp]; return (n, lp, x0 + px, y0 + py), kind
    # ---- power rails along each row
    for r, (Yr_, row) in rails.items():
        for rail in ("vdd", "gnd"):
            for a, b in zip(row, row[1:]):
                (pa, _), (pb, _) = port_abs(a, rail), port_abs(b, rail)
                if pa[3] == pb[3]: arc("Metal-2", pa, pb)
                else:
                    xm = round((pa[2] + pb[2]) / 4) * 2
                    m1 = node("Metal-2-Pin", xm, pa[3], "p"); m2 = node("Metal-2-Pin", xm, pb[3], "p")
                    arc("Metal-2", pa, (m1, "", xm, pa[3])); arc("Metal-2", (m1, "", xm, pa[3]), (m2, "", xm, pb[3])); arc("Metal-2", (m2, "", xm, pb[3]), pb)
    # ---- vertical Metal-3 straps (vdd, gnd) at the far left
    XV, XG = xmin - 120, xmin - 90
    strap = {"vdd": [], "gnd": []}
    for r, (Yr_, row) in sorted(rails.items()):
        for rail, xs in (("vdd", XV), ("gnd", XG)):
            pa, _ = port_abs(row[0], rail)
            c = node("Metal-2-Metal-3-Con", xs, pa[3], "c")
            arc("Metal-2", cpt(c, xs, pa[3]), pa); strap[rail].append((c, xs, pa[3]))
    # ---- tracks
    def netkey(c): return (min(place[n][0] + ports[insts[n]][lp][0] for n, lp in c["terms"]) if c["terms"] else 0)
    bychan = {}
    for c in sigs: bychan.setdefault(chan_of[id(c)], []).append(c)
    bychan.setdefault(0, []).append(vddnet)
    def ytrack(k, i): return chan_lo[0] + MARG + TRACKP * i if k == 0 else chan_hi[k] - MARG - TRACKP * i
    def riser(n, lp, ytr):
        pa, kind = port_abs(n, lp); px, py = pa[2], pa[3]
        xe = px + ESC[insts[n]][lp][0]; ye = py + ESC[insts[n]][lp][1]
        if kind == "M1":
            c1 = node("Metal-1-Metal-2-Con", px, py, "c"); arc("Metal-1", pa, cpt(c1, px, py)); last = cpt(c1, px, py)
        else: last = pa
        c2 = node("Metal-2-Metal-3-Con", xe, ye, "c"); arc("Metal-2", last, cpt(c2, xe, ye))
        c3 = node("Metal-3-Metal-4-Con", xe, ytr, "c"); arc("Metal-3", cpt(c2, xe, ye), cpt(c3, xe, ytr))
        return c3, xe
    exports_lay = []; yv = None; cs = None; ntracks = 0
    for k, lst in sorted(bychan.items()):
        lst.sort(key=lambda c: (c is vddnet, netkey(c)))
        for i, c in enumerate(lst):
            yt = ytrack(k, i); ntracks += 1; pts = [riser(n, lp, yt) for n, lp in c["terms"]]
            if c is vddnet:
                yv = yt; cs = node("Metal-3-Metal-4-Con", XV, yt, "c"); pts.append((cs, XV))
            if c["exp"]:
                xpin = xmin - 160
                pin = node("Metal-4-Pin", xpin, yt, "p"); pts.append((pin, xpin))
                for e in c["exp"]: exports_lay.append(f"E{e}||D5G2;|{pin}||{'I' if e[0] in 'AB' else 'O'}")
            pts.sort(key=lambda t: t[1])
            for a, b in zip(pts, pts[1:]): arc("Metal-4", cpt(a[0], a[1], yt), cpt(b[0], b[1], yt))
    for rail, xs in (("vdd", XV), ("gnd", XG)):
        cl = strap[rail]
        for a, b in zip(cl, cl[1:]): arc("Metal-3", cpt(a[0], xs, a[2]), cpt(b[0], xs, b[2]))
        if rail == "vdd":
            arc("Metal-3", cpt(cl[0][0], xs, cl[0][2]), cpt(cs, xs, yv)); base = cpt(cs, xs, yv); ytop = yv + 20
        else: base = cpt(cl[0][0], xs, cl[0][2]); ytop = chan_hi[0] + 20
        pin = node("Metal-3-Pin", xs, ytop, "p"); arc("Metal-3", base, cpt(pin, xs, ytop))
        exports_lay.append(f"E{rail}||D5G2;|{pin}||{'P' if rail == 'vdd' else 'G'}")
    lay = ["CCSM;1{lay}||mocmos|%d|%d|" % (now, now), "Ngeneric:Facet-Center|art@0||0|0||||AV"] + inst_lines + N + A + exports_lay
    sig = sigs
    # ---------------------------------------------------------------- write library
    cells["CSM;1{lay}"] = lay
    order.insert(order.index("CSM;1{sch}"), "CSM;1{lay}")
    t = "\n".join(head).rstrip("\n") + "\n\n"
    for k in order: t += f"# Cell {k}\n" + "\n".join(cells[k]) + "\nX\n\n"
    open(dst, "w").write(t)
    print(f"CSM;1{{lay}}: {len(inst_lines)} instances, {len(N)} nodes, {len(A)} arcs, {len(sig)+1} signal/tie nets, "
          f"array x[{xmin:.0f},{xmax:.0f}] y[{Yv[8]-RBOT:.0f},{chan_hi[0]+20:.0f}] rows={len(rails)} tracks={ntracks}")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
