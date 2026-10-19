#!/usr/bin/env python3
"""Adds CSM_1layer (first stage of the CSM, as in venkat/CSM_layer1) to final_project/DICD.jelib: schematic + icon + layout.
Stage 1 = partial products of B0 and B1 (16 NAND2 + the P0 inverter) and the first row of 7 full adders (B input tied to vdd).
Inputs A0..A7, B0, B1 ; outputs S0, S1.  Layout: same generator/router as CSM{lay}.
usage: gen_layer1.py <DICD.jelib (in/out)>"""
import sys, os, re, subprocess, time
HERE = os.path.dirname(os.path.abspath(__file__)); TOOLS = os.path.dirname(HERE) + "/../tools"
sys.path.insert(0, os.path.abspath(TOOLS)); sys.path.insert(0, HERE)
import tb_lib as T
lib = sys.argv[1]
text = open(lib).read()
# ---- netlist of the stage, from the verified CSM{sch} (Electric's own SPICE writer)
subprocess.run(["bash", os.path.abspath(TOOLS) + "/export_spice.sh", lib, "CSM{sch}", "/tmp/l1_csm.spi"], capture_output=True)
spi = open("/tmp/l1_csm.spi").read(); top = spi[spi.index("*** TOP LEVEL"):]
sel = []
for l in top.split("\n"):
    m = re.match(r"X(\S+)\s+(.*)\s+(\S+)$", l)
    if m and re.match(r"(FA1_|pp0_|pp1_|inv43)", m.group(1)): sel.append((m.group(1), m.group(2).split(), m.group(3).split("__")[-1]))
ports = {"full_adder": ["A", "B", "Cin", "Cout", "sum"], "nand": ["A", "B", "out"], "inverter": ["inp", "out"]}
def nm(n): return n if not n.startswith("net@") else "n" + n[4:]
b = T.TB(text, "CSM_1layer", None); b.power_symbols = True
col = {}
for name, nets, proto in sel:
    kw = {p: nm(x) for p, x in zip(ports[proto], nets)}
    m = re.match(r"(FA|pp)(\d)_(\d+)@", name); inst = name.replace("@", "@")
    if proto == "full_adder": j = int(m.group(3)); x, y = 46 * j + 22, 0
    elif proto == "nand" and name.startswith("pp0_") and name != "pp0_0@64": j = int(m.group(3)) - 1; x, y = 46 * j, 12
    elif proto == "nand" and name.startswith("pp1_"): j = int(m.group(3)); x, y = 46 * j, -12
    elif name == "pp0_0@64": x, y = 0, -40
    else: x, y = 24, -40                                                      # inv43 (P0 inverter)
    b.add(proto, name, x, y, **kw)
# ---- exports on off-page connectors (connected by net name)
ins = [f"A{i}" for i in range(8)] + ["B0", "B1"]; outs = ["S0", "S1"]
exp_lines = []
for k, e in enumerate(ins):
    y = 30 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
    b.nodes += [f"NOff-Page|{cn}||-30|{y}||||", f"NWire_Pin|{pn}||-24|{y}||||"]
    b.arcs.append(f"Awire|{e}|D5G1;||1800|{cn}|y|-28|{y}|{pn}||-24|{y}"); exp_lines.append(f"E{e}||D5G2;|{cn}|y|I")
for k, e in enumerate(outs):
    y = -60 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
    b.nodes += [f"NOff-Page|{cn}||340|{y}||||", f"NWire_Pin|{pn}||334|{y}||||"]
    b.arcs.append(f"Awire|{e}|D5G1;||0|{cn}|y|342|{y}|{pn}||334|{y}"); exp_lines.append(f"E{e}||D5G2;|{cn}|y|O")
sch = b.text((0, -80)).rstrip("\nX").rstrip("\n") + "\n" + "\n".join(exp_lines) + "\nX\n"
# ---- icon
H = 22; nin = len(ins)
icon = ["# Cell CSM_1layer;1{ic}", f"CCSM_1layer;1{{ic}}||artwork|{T.STAMP}|{T.STAMP}|E", "Ngeneric:Facet-Center|art@0||0|0||||AV",
        f"NOpened-Thicker-Polygon|art@1||0|0|6|{H}|||SCHEM_function(D5G2;)SCSM_1layer|trace()V[-3/-11,-3/11,3/11,3/-11,-3/-11]"]
ex = []; n = 0
def pin(e, x, y, wx, io):
    global n
    icon.append(f"Nschematic:Bus_Pin|pin@{n}||{x}|{y}||||"); icon.append(f"Nschematic:Wire_Pin|pin@{n + 1}||{wx}|{y}||||")
    icon.append(f"Aschematic:wire|net@{n}|||{0 if x > 0 else 1800}|pin@{n + 1}||{wx}|{y}|pin@{n}||{x}|{y}"); ex.append(f"E{e}||D5G2;|pin@{n}||{io}"); n += 2
for k, e in enumerate(ins): pin(e, -5, 9 - 2 * k, -3, "I")
for k, e in enumerate(outs): pin(e, 5, 1 - 2 * k, 3, "O")
icon += ex + ["X", ""]
# ---- put schematic + icon into a staging copy, run the router for CSM_1layer, take the layout back
for cellname in ("CSM_1layer;1{sch}", "CSM_1layer;1{ic}", "CSM_1layer;1{lay}"):
    if f"# Cell {cellname}\n" in text:
        i = text.index(f"# Cell {cellname}\n"); j = text.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in text[i + 5:] else len(text); text = text[:i] + text[j:]
text = text.rstrip("\n") + "\n\n" + "\n".join(icon) + "\n" + sch
open("/tmp/l1_stage.jelib", "w").write(text)
r = subprocess.run([sys.executable, "gen_csm_lay3.py", "/tmp/l1_stage.jelib", "/tmp/l1_out.jelib"], cwd=HERE, env=dict(os.environ, CSM_CELL="CSM_1layer"), capture_output=True, text=True)
print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-400:])
out = open("/tmp/l1_out.jelib").read()
i = out.index("# Cell CSM_1layer;1{lay}\n"); j = out.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in out[i + 5:] else len(out)
lay = out[i:j].rstrip("\n") + "\n"
open(lib, "w").write(text.rstrip("\n") + "\n\n" + lay)
print("CSM_1layer{sch,ic,lay} written to", lib)
