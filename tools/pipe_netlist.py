#!/usr/bin/env python3
"""Pipelined-CSM netlist model: CSM gates (from CSM{sch}) split after array row CUT into stage 1 / stage 2, launch flops on A0..A7,B0..B7,
pipeline flops on every signal that crosses the cut, capture flops on S0..S15.  Positive-edge flip-flops built from NAND2 + inverter (11 gates)."""
import re, subprocess, os, collections
HERE = os.path.dirname(os.path.abspath(__file__)); TOOLS = os.path.abspath(HERE + "/../../tools")
PORTS = {"full_adder": ["A", "B", "Cin", "Cout", "sum"], "nand": ["A", "B", "out"], "inverter": ["inp", "out"]}
OUTS = {"full_adder": ["Cout", "sum"], "nand": ["out"], "inverter": ["out"]}
def nm(n): return "n" + n[4:] if n.startswith("net@") else n

def csm_cells(lib):
    subprocess.run(["bash", TOOLS + "/export_spice.sh", lib, "CSM{sch}", "/tmp/pp_csm.spi"], capture_output=True)
    t = open("/tmp/pp_csm.spi").read(); top = t[t.index("*** TOP LEVEL"):]
    cells = []
    for l in top.split("\n"):
        m = re.match(r"X(\S+)\s+(.*)\s+(\S+)$", l)
        if m: proto = m.group(3).split("__")[-1]; cells.append((m.group(1), proto, {p: nm(x) for p, x in zip(PORTS[proto], m.group(2).split())}))
    return cells

def build(lib, cut=4):
    cells = csm_cells(lib)
    drv = {}
    for name, proto, pins in cells:
        for o in OUTS[proto]: drv[pins[o]] = name
    stage = {}
    def st(name):
        if name in stage: return stage[name]
        m = re.match(r"(FA|pp)(\d+)_", name)
        if m: s = 1 if int(m.group(2)) <= cut else 2                      # FA row r / partial-product row r (B_r) belongs to stage 1 when r <= cut
        else:                                                              # S-link / output inverter: same stage as the gate driving its input
            pins = next(p for n, pr, p in cells if n == name); s = st(drv[pins["inp"]])
        stage[name] = s; return s
    for name, _, _ in cells: st(name)
    sig_out = {f"S{k}" for k in range(16)}
    loads = collections.defaultdict(list)
    for name, proto, pins in cells:
        for p, net in pins.items():
            if p not in OUTS[proto]: loads[net].append((name, p))
    cross = []                                                             # nets driven in stage 1 and used in stage 2 (or a stage-1 primary output)
    for net, d in drv.items():
        if net in ("vdd",): continue
        if stage[d] == 1 and (any(stage[l] == 2 for l, _ in loads[net]) or net in sig_out): cross.append(net)
    prim_in2 = sorted({net for net, ls in loads.items() if re.fullmatch(r"[AB]\d", net) and any(stage[l] == 2 for l, _ in ls)})
    prim_in = sorted({net for net in loads if re.fullmatch(r"[AB]\d", net)})
    return cells, stage, cross, prim_in, prim_in2

if __name__ == "__main__":
    import sys
    cells, stage, cross, pin, pin2 = build(sys.argv[1] if len(sys.argv) > 1 else "../DICD.jelib")
    print(len(cells), "cells; stage1", sum(1 for s in stage.values() if s == 1), "stage2", sum(1 for s in stage.values() if s == 2))
    print("crossing nets", len(cross), cross); print("inputs used in stage 2:", pin2); print("all inputs", pin)
    early = [n for n in cross if re.fullmatch(r"S\d+", n)]; print("early S outputs (stage 1):", early)
    print("flops: launch", len(pin), "+ pipeline", len(cross) + len(pin2), "+ capture 16 =", len(pin) + len(cross) + len(pin2) + 16)
