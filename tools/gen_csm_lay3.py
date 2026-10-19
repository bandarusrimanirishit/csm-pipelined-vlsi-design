#!/usr/bin/env python3
"""CSM;1{lay}, compact version (v3).  usage: gen_csm_lay3.py <DICD.jelib with CSM;1{sch}> <out DICD.jelib>

Floorplan (top -> bottom)
    band H   : vdd lane for the NAND row
    NAND row : 64 nand cells (partial products), unrotated
    channel T: M4 lanes for every net whose terminals are on the top side
    FA row   : 56 full_adder cells, all rotated RRR (66 wide x 769 tall), side by side; inputs on top, outputs at the bottom
    channel B: M4 lanes for nets on the bottom side
    INV row  : 44 inverter cells (S-link inverters, P0, P15), unrotated
    band L   : gnd lane for the INV row
Every terminal is lifted from its cell port with a DRC-safe escape (escape_search.py), goes up/down on Metal-3 to its
net's Metal-4 lane; lanes are shared between nets by left-edge packing.  Power: one lane per rail per channel, tied
together by vertical Metal-3 straps at the left end.  Rotated FAs are used because Electric's DRC produces spurious
Notch errors for unrotated full_adder instances that overlap in x (see README)."""
import sys, re, bisect, time, collections, os, random
sys.path.insert(0, ".")
from gen_csm_lay import load_cells, lay_ports, sch_netlist, fnum
from gen_csm_lay import LAY as G_LAY, PORTMAP as G_PORTMAP
import escape_search as _es0; _es0.SAFE = float(os.environ.get("SAFE", 3.0))   # M2 spacing rule is 3; the tighter full adder needs the exact rule
from escape_search import candidates

LAYC = {"nand": "nand;1{lay}", "inverter": "inverter__inverter;1{lay}", "full_adder": "full_adder;1{lay}"}
PORTMAP = {"nand": {"A": "A", "B": "B", "out": "out"}, "inverter": {"inp": "INP", "out": "OUT"},
           "full_adder": {p: p for p in ("A", "B", "Cin", "Cout", "sum")}}
ROT = {"full_adder": "RRR"}                          # (x,y) -> (y,-x)
SIDE = {"nand": "B", "inverter": "T", "dff": "B"}                 # NAND row is BELOW the FA row, inverter row ABOVE (Electric DRC quirk, see README)                 # side of the FA row a cell's signal ports face
FA_SIDE = {"A": "T", "B": "T", "Cin": "T", "Cout": "B", "sum": "B"}
RAIL_LANE = {("dff", "vdd"): "vdd_B", ("dff", "gnd"): "gnd_L", ("nand", "vdd"): "vdd_B", ("nand", "gnd"): "gnd_L", ("inverter", "vdd"): "vdd_H", ("inverter", "gnd"): "gnd_T",
             ("full_adder", "vdd"): "vdd_T", ("full_adder", "gnd"): "gnd_T"}
LANE_CH = {"vdd_H": "H", "gnd_T": "T", "vdd_T": "T", "vdd_B": "B", "gnd_L": "L"}
CHAINED = ()
import os
D, TRACKP, MARG, GAPX = float(os.environ.get('RISER_D', 10)), float(os.environ.get('TRACKP', 14)), 24, 14
GAPFA = float(os.environ.get('GAPFA', 12))
_r = random.Random(int(os.environ.get('SEED', 1)) * 7919 + 13)
JIT = [0, 3.5, 1, 5, 2, 6.5, 0.5, 4, 2.5, 6, 1.5, 3, 5.5, 0, 4.5, 2, 6, 1, 3.5, 5] if not int(os.environ.get('SEED', 1)) else [_r.choice([0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4, 5, 6, 7]) for _ in range(56)]      # varied gaps: exact equal spacing of FAs triggers spurious Notch errors in Electric's DRC
WIDTH = {k: v for k, v in (kv.split('=') for kv in os.environ.get('ARCW', 'Metal-1=1,Metal-2=1,Metal-3=1,Metal-4=1').split(',') if kv)}
FA_TOP, FA_BOT = 16.0, 746.5            # full_adder outline after rotation: y' in [-742.5, 16]
FA_XLO, FA_XHI = -3.0, 63.0
if os.environ.get('GATES_ONLY'): FA_TOP, FA_BOT = 10.0, 10.0          # no full-adder row: channels T and B sit right next to each other

def LANE_CH_LANE(proto, lp): return RAIL_LANE[(proto, lp)]

def xf(proto, dx, dy): return (dy, -dx) if proto in ROT else (dx, dy)

def backtrack(grp, cand, P, proto):
    """cheapest-first depth-first search for one candidate per port with all riser x (placed frame) >= D apart"""
    def ax_of(c): return c["e2"][1] if proto in ROT else c["e2"][0]
    def go(i, ch):
        if i == len(grp): return ch
        for c in cand[grp[i]]:
            if all(abs(ax_of(c) - ax_of(o)) >= D for o in ch.values()):
                r = go(i + 1, {**ch, grp[i]: c})
                if r: return r
    r = go(0, {})
    return None if r is None else {lp: (ax_of(c), c) for lp, c in r.items()}

def choose_escapes(cells):
    """per proto/port -> dict(e1, e2) offsets (unrotated cell frame) ; ports of one cell whose risers share a direction keep >= D in x."""
    groups = {"nand": [["A", "B", "out", "gnd", "vdd"]], "inverter": [["INP", "OUT", "vdd", "gnd"]],
              "full_adder": [["A", "B", "Cin", "Cout", "sum", "vdd", "gnd"]]}
    esc, ports = {}, {}
    for proto in LAYC:
        if proto == "dff":
            P = lay_ports(cells, LAYC[proto]); ports[proto] = P
            for lp, (px, py, kind) in P.items(): esc[(proto, lp)] = {"e1": None, "e2": (px, py), "port": (px, py), "kind": kind, "cost": 0}
            continue
        cand = candidates(cells, proto); P = lay_ports(cells, LAYC[proto]); ports[proto] = P
        for grp in groups[proto]:
            chosen = {}
            def fits(lp, c):
                x = xf(proto, c["e2"][0] - P[lp][0], 0)[0] if proto not in ROT else (c["e2"][1] - P[lp][1]) + xf(proto, P[lp][0], P[lp][1])[0]
                return x
            for lp in grp:
                skip = int(os.environ.get(f"RAIL_SKIP_{proto.upper()}_{lp.upper()}", os.environ.get("RAIL_SKIP_" + proto.upper(), os.environ.get("RAIL_SKIP", 0)))) if lp in ("vdd", "gnd") else int(os.environ.get(f"SIG_SKIP_{proto.upper()}_{lp.upper()}", 1 if (proto, lp) == ("inverter", "INP") else 0))
                outk = os.environ.get(f"OUT_{proto.upper()}_{lp.upper()}")
                for c in cand[lp]:
                    if outk is not None and (round(c["e2"][0] - ports[proto][lp][0], 3), round(c["e2"][1] - ports[proto][lp][1], 3)) != (-float(outk), 0.0): continue
                    ex, ey = c["e2"]
                    ax = ex if proto not in ROT else ey                     # riser x in the placed frame (rotated: local y)
                    if all(abs(ax - chosen[o][0]) >= D for o in chosen):
                        if skip > 0: skip -= 1; continue
                        chosen[lp] = (ax, c); break
                else:                                                       # greedy dead end: backtrack over the whole group
                    chosen = backtrack(grp, cand, ports[proto], proto)
                    if chosen is None: raise SystemExit(f"no escape for {proto}.{lp}")
                    break
            for lp, (ax, c) in chosen.items(): esc[(proto, lp)] = c
    return esc, ports

BODY = {"nand": (-30, 30), "inverter": (-25, 25), "full_adder": (FA_XLO, FA_XHI), "dff": (-342, 469)}
def footprint(proto, esc, ports):
    xs = []
    for lp in ports[proto]:
        if (proto, lp) not in esc: continue
        c = esc[(proto, lp)]; xs.append(xf(proto, c["e2"][0], c["e2"][1])[0]); xs.append(xf(proto, ports[proto][lp][0], ports[proto][lp][1])[0])
    lo, hi = BODY[proto]
    return min(lo, min(xs)), max(hi, max(xs))

def main(src, dst):
    head, cells, order = load_cells(src)
    CSMN = os.environ.get("CSM_CELL", "CSM")                       # cell to lay out (CSM, or a sub-circuit such as CSM_1layer)
    if "dff;1{lay}" in cells and CSMN != "dff":                                # hierarchical use of the flip-flop layout cell
        LAYC["dff"] = "dff;1{lay}"; G_LAY["dff"] = "dff;1{lay}"; G_PORTMAP["dff"] = {"D": "D", "CLK": "CLK", "Q": "Q"}
    insts, comps = sch_netlist(cells[f"{CSMN};1{{sch}}"])
    esc, ports = choose_escapes(cells)
    # ---------------------------------------------------------------- netlist
    net_of = {}
    for k, c in comps.items():
        for t in c["terms"]: net_of[t] = k
    tie_terms = [(t, c["pwr"]) for c in comps.values() if c["pwr"] for t in c["terms"]]      # ((inst, port), "vdd"/"gnd")
    nets = [c for c in comps.values() if not c["pwr"] and (len(c["terms"]) + len(c["exp"]) >= 2 or c["exp"])]
    def side(n, lp):
        p = insts[n]; return FA_SIDE[lp] if p == "full_adder" else SIDE[p]
    def net_chan(c):
        s = collections.Counter(side(n, lp) for n, lp in c["terms"])
        return "T" if s["T"] >= s["B"] else "B"
    chan_of = {id(c): net_chan(c) for c in nets}
    # ---------------------------------------------------------------- FA sequence, helper assignment
    fa_names = {}
    for n, p in insts.items():
        if p == "full_adder": m = re.match(r"FA(\d+)_(\d+)@", n); fa_names[(int(m.group(1)), int(m.group(2)))] = n
    seq = [fa_names[(r, j)] for j in range(max([j for _, j in fa_names] or [-1]), -1, -1) for r in range(1, 9) if (r, j) in fa_names]
    def out_port(n): return {"nand": "out", "inverter": "OUT"}[insts[n]]
    def in_terms(n): return [(m, lp) for lp in {"nand": ["A", "B"], "inverter": ["INP"]}[insts[n]] for m in [n]]
    def peers(n, lp):
        c = comps[net_of[(n, lp)]]; return [t for t in c["terms"] if t != (n, lp)]
    nand_of, inv_of = collections.defaultdict(list), collections.defaultdict(list)
    lone_nand, lone_inv = [], []
    for n, p in insts.items():
        if p == "nand":
            fa = next((m for m, lp in peers(n, "out") if insts[m] == "full_adder"), None)
            (nand_of[fa].append(n) if fa else lone_nand.append(n))
        elif p == "inverter":
            src_ = next((m for m, lp in peers(n, "INP") if insts[m] == "full_adder"), None)
            (inv_of[src_].append(n) if src_ else lone_inv.append(n))
    # ---- anchor every gate that is not directly attached to an FA (e.g. flip-flop gates) to the nearest FA through the netlist (BFS over
    #      nets with <= 8 terminals, so clock / bus nets do not glue everything together)
    dff_of = collections.defaultdict(list)
    lone_dff = [n for n, p in insts.items() if p == "dff"]
    if lone_nand or lone_inv or lone_dff:
        anchor = {}
        for fa, lst in list(nand_of.items()) + list(inv_of.items()):
            for n in lst: anchor[n] = fa
        nbr = collections.defaultdict(set)
        for c in comps.values():
            if c["pwr"] or len(c["terms"]) > 8: continue
            for (a, _) in c["terms"]:
                for (b, _) in c["terms"]:
                    if a != b: nbr[a].add(b)
        queue = collections.deque(list(anchor) + [n for n, p in insts.items() if p == "full_adder"])
        for n in list(queue):
            if insts[n] == "full_adder": anchor[n] = n
        while queue:
            n = queue.popleft()
            for m in sorted(nbr[n]):
                if m not in anchor: anchor[m] = anchor[n]; queue.append(m)
        still_n, still_i = [], []
        for n in lone_nand:
            (nand_of[anchor[n]].append(n) if n in anchor else still_n.append(n))
        for n in lone_inv:
            (inv_of[anchor[n]].append(n) if n in anchor else still_i.append(n))
        lone_nand, lone_inv = still_n, still_i
        for n in list(lone_dff):
            if n in anchor: dff_of[anchor[n]].append(n); lone_dff.remove(n)
    if fa_names: nand_of[fa_names[(1, int(os.environ.get("P0_COL", 0)))]] += lone_nand      # P0 = NAND + inverter, placed next to FA(1,j) like any other pp cell
    if fa_names: inv_of[fa_names[(1, int(os.environ.get("P0_COL", 0)))]] += lone_inv
    # ---------------------------------------------------------------- placement (x only; y fixed after lane packing)
    import json
    HINTS = json.load(open(os.environ["HINTS"])) if os.environ.get("HINTS") else None
    def netkey(c): return "|".join(sorted(f"{n}.{lp}" for n, lp in c["terms"]))
    HG = 520
    YH, YL = FA_TOP + HG + 70, -FA_BOT - HG - 70
    YF = YL - 900                                                     # flip-flop row (below the NAND row): estimate for the riser intervals
    def abs_port(n, lp, org):
        proto = insts[n]; lx, ly, kind = ports[proto][lp]; dx, dy = xf(proto, lx, ly)
        return (org[0] + dx, org[1] + dy), kind
    def esc_pt(n, lp, org):
        proto = insts[n]; c = esc[(proto, lp)]; px, py = ports[proto][lp][0], ports[proto][lp][1]
        e1 = c["e1"]; e2 = c["e2"]
        f = lambda p_: (org[0] + xf(proto, p_[0], p_[1])[0], org[1] + xf(proto, p_[0], p_[1])[1])
        return (f((px, py)), f(e1) if e1 else None, f(e2))
    lane_of_term = {}                    # (n,lp) -> ("net", idx) / ("rail", lane)
    for i, c in enumerate(nets):
        for t in c["terms"]: lane_of_term[t] = ("net", i)
    for t, kind in tie_terms: lane_of_term[t] = ("rail", "vdd_T" if kind == "vdd" else "gnd_T")
    def riser_iv(n, lp, org):
        (pp, e1, e2) = esc_pt(n, lp, org); cy = e2[1]
        if lp in ("vdd", "gnd"): lane = RAIL_LANE[(insts[n], lp)]; ch = LANE_CH[lane]
        else:
            kind, ref = lane_of_term[(n, lp)]
            ch = "T" if kind == "rail" else chan_of[id(nets[ref])]
            lane_ch = ch
        ch = ch if lp not in ("vdd", "gnd") else LANE_CH[lane]
        far = {"T": FA_TOP + HG, "B": -FA_BOT - HG, "H": YH + 90, "L": YL - 90}[ch]
        fars = [far]
        if HINTS:
            if lp in ("vdd", "gnd"): fars = HINTS["rail"][LANE_CH_LANE(insts[n], lp)]
            else:
                kind, ref = lane_of_term[(n, lp)]
                fars = HINTS["rail"][ref] if kind == "rail" else HINTS["net"][netkey(nets[ref])]
            fars = fars if isinstance(fars, list) else [fars]
        lo, hi = (min([cy] + fars), max([cy] + fars))
        return (e2[0], lo, hi)
    risers = []
    def free(items):
        for x, lo, hi in items:
            for ux, ul, uh in risers:
                if abs(x - ux) < D and lo <= uh + IVM and ul <= hi + IVM: return False
        return True
    IVM = 8 if not HINTS else 10
    place = {}
    def try_place(n, org_y, x0, xs_fixed=None):
        proto = insts[n]; x = x0
        while True:
            org = (x, org_y)
            its = [riser_iv(n, lp, org) for lp in ports[proto] if (n, lp) in lane_of_term or (lp in ("vdd", "gnd") and proto not in CHAINED)]
            if free(its): break
            x += 0.5
        for it in its: risers.append(it)
        place[n] = org
        return x
    # cell extents (local bbox halves)
    HALF = {p: footprint(p, esc, ports) for p in LAYC}
    print("footprints:", HALF)
    SHIFTS = json.load(open(os.environ["SHIFTS"])) if os.environ.get("SHIFTS") else {}
    rng = random.Random(int(os.environ.get("SEED", 1)))
    jit_cell = {}
    def pack(n, cur, want):
        if want is not None:
            if n not in jit_cell: jit_cell[n] = rng.choice([-6, -4.5, -3, -1.5, 0, 1.5, 3, 4.5, 6]) if int(os.environ.get("SEED", 1)) else 0
            want = want + jit_cell[n]
        lo, hi = HALF[insts[n]]
        x0 = max(cur - lo, want - (hi - lo) / 2 - lo) if want is not None else cur - lo
        x0 += SHIFTS.get(n, 0)
        x0 = round(x0 * 2) / 2
        return x0
    curH, curL, curF, curD = -200.0, -200.0, 0.0, -200.0
    for fa_idx, fa in enumerate(seq):
        # rotated FA: local x' = y in [18.5, 84]  => origin x = curF - 18.5 (+ margin)
        x = try_place(fa, 0.0, round((curF - HALF["full_adder"][0]) * 2) / 2)
        cx = x + 51
        curF = x + HALF["full_adder"][1] + GAPFA + JIT[fa_idx % len(JIT)]
        for n in nand_of.get(fa, []):
            x2 = try_place(n, YL, pack(n, curL, cx)); curL = x2 + HALF["nand"][1] + GAPX
        for n in inv_of.get(fa, []):
            x2 = try_place(n, YH, pack(n, curH, cx)); curH = x2 + HALF["inverter"][1] + GAPX
        for n in dff_of.get(fa, []):
            x2 = try_place(n, YF, pack(n, curD, cx)); curD = x2 + HALF["dff"][1] + 40
    if not fa_names:                                                  # gates-only cell (e.g. a flip-flop): the rows are filled left to right
        for n in lone_nand: x2 = try_place(n, YL, pack(n, curL, None)); curL = x2 + HALF[insts[n]][1] + GAPX
        for n in lone_inv: x2 = try_place(n, YH, pack(n, curH, None)); curH = x2 + HALF[insts[n]][1] + GAPX
    for n in lone_dff: x2 = try_place(n, YF, pack(n, curD, None)); curD = x2 + HALF["dff"][1] + 40
    # ---------------------------------------------------------------- lane packing (left-edge) per channel
    def term_x(n, lp): return esc_pt(n, lp, place[n])[2][0]
    lanes = {"T": [], "B": []}                            # list of [end_x, [nets]]
    net_lane = {}
    xs_of = {i: [term_x(n, lp) for n, lp in c["terms"]] for i, c in enumerate(nets)}
    for i, c in enumerate(nets):
        if c["exp"]:
            xs_of[i].append(min(xs_of[i]) - 40)                    # room for the export pin
            if os.environ.get("PIN_COLUMN"): xs_of[i].append(min(x for _, x in [(0, min(min(v) for v in xs_of.values()))]) - 70 - 12 * 40)   # pins sit in a column far left: the lane is busy from there
    for ch in ("T", "B"):
        mine = sorted((i for i in range(len(nets)) if chan_of[id(nets[i])] == ch), key=lambda i: min(xs_of[i]))
        for i in mine:
            lo, hi = min(xs_of[i]) - 8, max(xs_of[i]) + 8
            for k, ln in enumerate(lanes[ch]):
                if ln[0] + 14 <= lo: ln[0] = hi; ln[1].append(i); net_lane[i] = (ch, k); break
            else: lanes[ch].append([hi, [i]]); net_lane[i] = (ch, len(lanes[ch]) - 1)
    nT, nB = len(lanes["T"]), len(lanes["B"])
    # ---------------------------------------------------------------- final y coordinates
    RAILS_T, RAILS_B = 2, 1                                # gnd_T, vdd_T | vdd_B
    HT = 2 * MARG + TRACKP * (nT + RAILS_T); HB = 2 * MARG + TRACKP * (nB + RAILS_B)
    yT0 = FA_TOP + MARG; yB0 = -FA_BOT - MARG           # lane index 0 next to the FA row
    lane_y = {}
    lane_y["gnd_T"] = yT0; lane_y["vdd_T"] = yT0 + TRACKP
    for k in range(nT): lane_y[("T", k)] = yT0 + TRACKP * (RAILS_T + k)
    lane_y["vdd_B"] = yB0
    for k in range(nB): lane_y[("B", k)] = yB0 - TRACKP * (RAILS_B + k)
    topT = FA_TOP + HT; botB = -FA_BOT - HB
    yH_org = topT + 24 + 21.5 + 3; yL_org = botB - 24 - 42.5 - 3
    lane_y["vdd_H"] = yH_org + 43.5 + 24; lane_y["gnd_L"] = yL_org - 22.5 - 24
    for n, (x, y) in list(place.items()):
        if insts[n] == "inverter": place[n] = (x, yH_org)
        elif insts[n] == "nand": place[n] = (x, yL_org)
        elif insts[n] == "dff": place[n] = (x, lane_y["gnd_L"] - 30 - 252)          # flip-flop row: cell top (org+252) 30 below the gnd_L lane
    # ---------------------------------------------------------------- emit
    now = int(time.time() * 1000)
    N, A = [], []
    cnt = {"c": 0, "p": 0, "a": 0}
    def node(proto, x, y, base):
        cnt[base] += 1; nm = f"{'contact' if base == 'c' else 'pin'}@{cnt[base]}"
        N.append(f"N{proto}|{nm}||{fnum(x)}|{fnum(y)}||||"); return nm
    def arc(layer, a, b):
        (an, ap, ax, ay), (bn, bp, bx, by) = a, b
        assert ax == bx or ay == by, (layer, a, b)
        ang = 0 if (ax - bx) > 0 else 1800 if (ax - bx) < 0 else 900 if (ay - by) > 0 else 2700
        cnt["a"] += 1
        w_ = "" if (ax == bx and ay == by) else WIDTH.get(layer, "")            # zero-length arcs stay thinner than the 4x4 pads (coincident polygons trip Electric's sweep)
        A.append(f"A{layer}|net@{cnt['a']}||{w_}|S{ang}|{an}|{ap}|{fnum(ax)}|{fnum(ay)}|{bn}|{bp}|{fnum(bx)}|{fnum(by)}")
    def cpt(nm, x, y): return (nm, "", x, y)
    inst_lines = []
    for n, (x, y) in place.items():
        p = insts[n]; o = ROT.get(p, "")
        inst_lines.append(f"I{LAYC[p]}|{n}||{fnum(x)}|{fnum(y)}|{o}||D5G4;")
    def riser(n, lp, ytr):
        proto = insts[n]; (pp, e1, e2) = esc_pt(n, lp, place[n]); kind = ports[proto][lp][2]
        portpt = (n, lp, pp[0], pp[1]); last = portpt
        if kind == "M4":                                                          # Metal-4 pin of a sub-cell: M4 stub -> M3-M4 contact on the pin -> M3 riser
            ca = node("Metal-3-Metal-4-Con", e2[0], e2[1], "c"); arc("Metal-4", portpt, cpt(ca, e2[0], e2[1]))
            c3 = node("Metal-3-Metal-4-Con", e2[0], ytr, "c"); arc("Metal-3", cpt(ca, e2[0], e2[1]), cpt(c3, e2[0], ytr)); return c3, e2[0]
        if kind == "M3":                                                          # Metal-3 pin of a sub-cell: straight M3 riser to the lane
            c3 = node("Metal-3-Metal-4-Con", e2[0], ytr, "c"); arc("Metal-3", portpt, cpt(c3, e2[0], ytr)); return c3, e2[0]
        if kind == "M1":
            c1 = node("Metal-1-Metal-2-Con", e1[0], e1[1], "c")
            if e1 != pp: arc("Metal-1", portpt, cpt(c1, e1[0], e1[1]))
            else: arc("Metal-1", portpt, cpt(c1, e1[0], e1[1]))
            last = cpt(c1, e1[0], e1[1])
        c2 = node("Metal-2-Metal-3-Con", e2[0], e2[1], "c")
        if last[2:] != (e2[0], e2[1]) or True: arc("Metal-2", last, cpt(c2, e2[0], e2[1]))
        c3 = node("Metal-3-Metal-4-Con", e2[0], ytr, "c"); arc("Metal-3", cpt(c2, e2[0], e2[1]), cpt(c3, e2[0], ytr))
        return c3, e2[0]
    lane_pts = collections.defaultdict(list)             # key -> [(x, contact)]
    exports_lay = []; pin_k = [0]
    xmin = min(x for x, _ in [(p[0], p[1]) for p in place.values()]) - 60
    for i, c in enumerate(nets):
        ch, k = net_lane[i]; yt = lane_y[(ch, k)]
        pts = [riser(n, lp, yt) for n, lp in c["terms"]]
        if c["exp"]:
            xpin = min(x for _, x in pts) - 30
            if os.environ.get("PIN_COLUMN"): pin_k[0] += 1; xpin = xmin - 70 - 12 * pin_k[0]           # all signal pins in a column left of the cell body
            pin = node("Metal-4-Pin", xpin, yt, "p"); pts.append((pin, xpin))
            for e in c["exp"]: exports_lay.append(f"E{e}||D5G2;|{pin}||{'I' if (e[0] in 'AB' or e in ('D', 'CLK')) else 'O'}")
        pts.sort(key=lambda t: t[1])
        for a, b in zip(pts, pts[1:]): arc("Metal-4", cpt(a[0], a[1], yt), cpt(b[0], b[1], yt))
    for n, p in insts.items():
        if p in CHAINED: continue
        for lp in ("vdd", "gnd"):
            lane = RAIL_LANE[(p, lp)]; lane_pts[lane].append((riser(n, lp, lane_y[lane])))
    for (n, lp), kind in tie_terms:
        lane = "vdd_T" if kind == "vdd" else "gnd_T"; lane_pts[lane].append(riser(n, lp, lane_y[lane]))
    XV, XG = xmin - 40, xmin - 10
    strap = {"vdd": ["vdd_H", "vdd_T", "vdd_B"], "gnd": ["gnd_T", "gnd_L"]}
    for rail, xs in (("vdd", XV), ("gnd", XG)):
        conts = []
        for lane in strap[rail]:
            yl = lane_y[lane]; cs = node("Metal-3-Metal-4-Con", xs, yl, "c"); lane_pts[lane].append((cs, xs)); conts.append((yl, cs))
        conts.sort()
        for (y0, c0), (y1, c1) in zip(conts, conts[1:]): arc("Metal-3", cpt(c0, xs, y0), cpt(c1, xs, y1))
        ytop = conts[-1][0] + 20
        pin = node("Metal-3-Pin", xs, ytop, "p"); arc("Metal-3", cpt(conts[-1][1], xs, conts[-1][0]), cpt(pin, xs, ytop))
        exports_lay.append(f"E{rail}||D5G2;|{pin}||{'P' if rail == 'vdd' else 'G'}")
    for lane, pts in lane_pts.items():
        pts.sort(key=lambda t: t[1]); yl = lane_y[lane]
        for a, b in zip(pts, pts[1:]): arc("Metal-4", cpt(a[0], a[1], yl), cpt(b[0], b[1], yl))
    lay = [f"C{CSMN};1{{lay}}||mocmos|{now}|{now}|", "Ngeneric:Facet-Center|art@0||0|0||||AV"] + inst_lines + N + A + exports_lay
    cells[f"{CSMN};1{{lay}}"] = lay
    if f"{CSMN};1{{lay}}" not in order: order.insert(order.index(f"{CSMN};1{{sch}}"), f"{CSMN};1{{lay}}")
    t = "\n".join(head).rstrip("\n") + "\n\n"
    for k in order: t += f"# Cell {k}\n" + "\n".join(cells[k]) + "\nX\n\n"
    open(dst, "w").write(t)
    def merge(old_v, new_v):
        old_l = old_v if isinstance(old_v, list) else ([old_v] if old_v is not None else [])
        return sorted(set(old_l + [new_v]))[:1] + sorted(set(old_l + [new_v]))[-1:] if len(set(old_l + [new_v])) > 1 else [new_v]
    hn = {netkey(c): merge(HINTS["net"].get(netkey(c)) if HINTS else None, lane_y[net_lane[i]]) for i, c in enumerate(nets)}
    hr = {k: merge(HINTS["rail"].get(k) if HINTS else None, v) for k, v in lane_y.items() if isinstance(k, str)}
    json.dump({"net": hn, "rail": hr}, open(dst + ".hints.json", "w"))
    W = max(p[0] for p in place.values()) - xmin; Hh = lane_y["vdd_H"] - lane_y["gnd_L"]
    print(f"CSM{{lay}}: {len(inst_lines)} instances, {len(N)} nodes, {len(A)} arcs; lanes T={nT} B={nB}; approx {W:.0f} x {Hh:.0f} lambda")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
