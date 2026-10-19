#!/usr/bin/env python3
"""Adds dff{sch,ic}  and  csm_pipelined{sch,ic,lay}  to final_project/DICD.jelib.
dff            : positive-edge D flip-flop from 8 NAND2 + 3 inverters (two gated D latches).  ports D, CLK, Q
csm_pipelined  : launch flops on A0..A7,B0..B7  ->  CSM rows 1-4 (stage 1)  ->  pipeline flops on every crossing signal
                 ->  CSM rows 5-8 (stage 2)  ->  capture flops on S0..S15.   Ports A0..A7,B0..B7,CLK,S0..S15.  Latency 2 clock edges after the launch edge.
usage: gen_pipelined.py <DICD.jelib (in/out)> [cut=4]"""
import sys, os, re, subprocess
HERE = os.path.dirname(os.path.abspath(__file__)); TOOLS = os.path.abspath(HERE + "/../../tools")
sys.path.insert(0, TOOLS); sys.path.insert(0, HERE)
import tb_lib as T
import pipe_netlist as PN

def drop(text, name, views=("sch", "ic", "lay")):
    for view in views:
        mk = f"# Cell {name};1{{{view}}}\n"
        if mk in text:
            i = text.index(mk); j = text.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in text[i + 5:] else len(text); text = text[:i] + text[j:]
    return text

def icon(name, ins, outs):
    H = 2 * max(len(ins), len(outs)) + 2
    L = [f"# Cell {name};1{{ic}}", f"C{name};1{{ic}}||artwork|{T.STAMP}|{T.STAMP}|E", "Ngeneric:Facet-Center|art@0||0|0||||AV",
         f"NOpened-Thicker-Polygon|art@1||0|0|6|{H}|||SCHEM_function(D5G2;)S{name}|trace()V[-3/-{H // 2},-3/{H // 2},3/{H // 2},3/-{H // 2},-3/-{H // 2}]"]
    ex = []; n = [0]
    def pin(e, x, y, wx, io):
        L.append(f"Nschematic:Bus_Pin|pin@{n[0]}||{x}|{y}||||"); L.append(f"Nschematic:Wire_Pin|pin@{n[0] + 1}||{wx}|{y}||||")
        L.append(f"Aschematic:wire|net@{n[0]}|||{0 if x > 0 else 1800}|pin@{n[0] + 1}||{wx}|{y}|pin@{n[0]}||{x}|{y}"); ex.append(f"E{e}||D5G2;|pin@{n[0]}||{io}"); n[0] += 2
    for k, e in enumerate(ins): pin(e, -5, H // 2 - 1 - 2 * k, -3, "I")
    for k, e in enumerate(outs): pin(e, 5, H // 2 - 1 - 2 * k, 3, "O")
    return L + ex + ["X", ""]

def offpage_exports(b, ins, outs, x_in, x_out, y0):
    ex = []
    for k, e in enumerate(ins):
        y = y0 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
        b.nodes += [f"NOff-Page|{cn}||{x_in}|{y}||||", f"NWire_Pin|{pn}||{x_in + 6}|{y}||||"]
        b.arcs.append(f"Awire|{e}|D5G1;||1800|{cn}|y|{x_in + 2}|{y}|{pn}||{x_in + 6}|{y}"); ex.append(f"E{e}||D5G2;|{cn}|y|I")
    for k, e in enumerate(outs):
        y = y0 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
        b.nodes += [f"NOff-Page|{cn}||{x_out}|{y}||||", f"NWire_Pin|{pn}||{x_out - 6}|{y}||||"]
        b.arcs.append(f"Awire|{e}|D5G1;||0|{cn}|y|{x_out + 2}|{y}|{pn}||{x_out - 6}|{y}"); ex.append(f"E{e}||D5G2;|{cn}|y|O")
    return ex

def cell_text(b, ex, ctl_xy):
    t = b.text(ctl_xy).rstrip("\nX").rstrip("\n")
    return t + "\n" + "\n".join(ex) + "\nX\n"

def dff_gates(D, CLK, Q, p=""):
    """(proto, name, {port: net}) list of the 11 gates of one flip-flop; internal nets are prefixed with p"""
    n = lambda s: p + s
    g = [("inverter", n("g0"), dict(inp=D, out=n("Db"))), ("inverter", n("g1"), dict(inp=CLK, out=n("CLKB"))), ("inverter", n("g2"), dict(inp=n("Qm"), out=n("Qmi"))),
         ("nand", n("g3"), dict(A=D, B=n("CLKB"), out=n("m1"))), ("nand", n("g4"), dict(A=n("Db"), B=n("CLKB"), out=n("m2"))),
         ("nand", n("g5"), dict(A=n("m1"), B=n("Qmb"), out=n("Qm"))), ("nand", n("g6"), dict(A=n("m2"), B=n("Qm"), out=n("Qmb"))),
         ("nand", n("g7"), dict(A=n("Qm"), B=CLK, out=n("s1"))), ("nand", n("g8"), dict(A=n("Qmi"), B=CLK, out=n("s2"))),
         ("nand", n("g9"), dict(A=n("s1"), B=n("Qb"), out=Q)), ("nand", n("g10"), dict(A=n("s2"), B=Q, out=n("Qb")))]
    return g

def build_dff(text):
    b = T.TB(text, "dff", None)
    pos = {"g0": (0, 12), "g1": (0, -12), "g2": (48, 12), "g3": (24, 24), "g4": (24, 8), "g5": (48, 24), "g6": (48, 8),
           "g7": (72, 24), "g8": (72, 8), "g9": (96, 24), "g10": (96, 8)}
    for proto, name, pins in dff_gates("D", "CLK", "Q"):
        x, y = pos[name]; b.add(proto, name, x, y, **pins)
    ex = offpage_exports(b, ["D", "CLK"], ["Q"], -30, 130, 20)
    sch = cell_text(b, ex, (0, -30))
    return drop(text, "dff", ("sch", "ic")).rstrip("\n") + "\n\n" + "\n".join(icon("dff", ["D", "CLK"], ["Q"])) + "\n" + sch

def netlist(lib, cut):
    """-> (gate instances [(name, proto, pins)], flops [(name, D, Q)], flat_gates) with all pipelining nets renamed"""
    cells, stage, cross, prim_in, prim_in2 = PN.build(lib, cut)
    ren = {}                                                          # (stage, net) -> net name seen by that stage's loads
    flops = []
    for a in prim_in:                                                  # launch flops: primary input -> launched input
        flops.append((f"ffL_{a}", a, f"L{a}"))
    for a in prim_in2:                                                 # pipeline flops on the launched inputs used by stage 2
        flops.append((f"ffP_{a}", f"L{a}", f"P{a}"))
    for net in cross:
        flops.append((f"ffP_{net}", net if not re.fullmatch(r"S\d+", net) else f"so{net[1:]}", f"P{net}"))
    gates = []
    for name, proto, pins in cells:
        s = stage[name]; q = {}
        for p, net in pins.items():
            if p in PN.OUTS[proto]:
                q[p] = f"so{net[1:]}" if re.fullmatch(r"S\d+", net) else net             # primary outputs feed the capture flops
            elif re.fullmatch(r"[AB]\d", net): q[p] = f"L{net}" if s == 1 else f"P{net}"     # launched (stage 1) / pipelined (stage 2) inputs
            elif net in cross and s == 2: q[p] = f"P{net}"
            else: q[p] = net
        gates.append((name, proto, q))
    for k in range(16):
        d = f"so{k}" if f"S{k}" not in cross else f"PS{k}"
        flops.append((f"ffC_S{k}", d, f"S{k}"))
    return gates, flops

def place_grid(b, items, cols, dx, dy):
    for k, (proto, name, pins) in enumerate(items):
        b.add(proto, name, (k % cols) * dx, -(k // cols) * dy, **pins)

def main(lib, cut=4):
    text = open(lib).read()
    text = build_dff(text)
    gates, flops = netlist(lib, cut)
    # ---- hierarchical schematic csm_pipelined (dff icons + CSM gates)
    items = [(p, n, q) for n, p, q in gates] + [("dff", n, dict(D=d, CLK="CLK", Q=q)) for n, d, q in flops]
    b = T.TB(text, "csm_pipelined", None); b.power_symbols = True
    place_grid(b, items, 24, 26, 14)
    ins = [f"A{i}" for i in range(8)] + [f"B{i}" for i in range(8)] + ["CLK"]; outs = [f"S{k}" for k in range(16)]
    ex = offpage_exports(b, ins, outs, -40, 24 * 26 + 30, 40)
    sch_h = cell_text(b, ex, (0, 60))
    # ---- flat gate-level twin (staging only) for the layout generator
    flat = [(p, n, q) for n, p, q in gates]
    for n, d, q in flops: flat += dff_gates(d, "CLK", q, p=n + "_")
    fb = T.TB(text, "csm_pipelined", None); fb.power_symbols = True
    place_grid(fb, flat, 40, 26, 14)
    fex = offpage_exports(fb, ins, outs, -40, 40 * 26 + 30, 40)
    sch_f = cell_text(fb, fex, (0, 60))
    text = drop(text, "csm_pipelined").rstrip("\n") + "\n\n" + "\n".join(icon("csm_pipelined", ins, outs)) + "\n"
    stage_text = text + (sch_f if "--flat" in sys.argv else sch_h)          # default: the flip-flops are cells (dff{lay} is placed), --flat: their 11 gates are laid out inline
    text = text + sch_h
    open("/tmp/pp_stage.jelib", "w").write(stage_text)
    print(f"{len(gates)} CSM gates, {len(flops)} flops, {len(flat)} gates in the flat twin")
    # ---- layout: cumulative-hint passes until the routing checker is clean
    env = dict(os.environ, CSM_CELL="csm_pipelined")
    cur = "/tmp/pp_p0.jelib"
    r = subprocess.run([sys.executable, "gen_csm_lay3.py", "/tmp/pp_stage.jelib", cur], cwd=HERE, env=env, capture_output=True, text=True)
    print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-600:])
    for i in range(1, 30):
        nxt = f"/tmp/pp_p{i}.jelib"
        g = subprocess.run([sys.executable, "gen_csm_lay3.py", "/tmp/pp_stage.jelib", nxt], cwd=HERE, env=dict(env, HINTS=cur + ".hints.json"), capture_output=True, text=True)
        v = subprocess.run([sys.executable, "verify_csm_lay.py", nxt], cwd=HERE, env=env, capture_output=True, text=True); cur = nxt
        print(f"pass {i}:", [l for l in v.stdout.splitlines() if l.startswith("ERRORS")], g.stdout.strip().splitlines()[-1][-80:] if g.stdout.strip() else g.stderr[-300:], flush=True)
        if "ERRORS: 0" in v.stdout: break
    out = open(cur).read()
    i = out.index("# Cell csm_pipelined;1{lay}\n"); j = out.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in out[i + 5:] else len(out)
    text = text.rstrip("\n") + "\n\n" + out[i:j].rstrip("\n") + "\n"
    open(lib, "w").write(text)
    print("dff{sch,ic} and csm_pipelined{sch,ic,lay} written to", lib)

def read_choices(lib):
    """pipeline_choices.txt next to the library: CUT_ROW and FLOP_LAYOUT (command line still overrides)"""
    ch = {"CUT_ROW": "4", "FLOP_LAYOUT": "cell"}
    f = os.path.join(os.path.dirname(os.path.abspath(lib)), "pipeline_choices.txt")
    if os.path.exists(f):
        for l in open(f):
            l = l.split("#")[0].strip()
            if "=" in l: k, v = [x.strip() for x in l.split("=", 1)]; ch[k.upper()] = v
    return ch

if __name__ == "__main__":
    ch = read_choices(sys.argv[1])
    cut = int(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2].isdigit() else int(ch["CUT_ROW"])
    if ch["FLOP_LAYOUT"].lower() == "flat" and "--flat" not in sys.argv: sys.argv.append("--flat")
    print(f"choices: CUT_ROW = {cut}, FLOP_LAYOUT = {'flat' if '--flat' in sys.argv else 'cell'}")
    main(sys.argv[1], cut)
