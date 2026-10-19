#!/usr/bin/env python3
"""Replaces CSM{sch} (and CSM{lay} when --lay) in a DICD.jelib by the SIGNED Baugh-Wooley multiplier of signed_netlist.py.
usage: gen_signed_csm.py <DICD.jelib> [--lay]"""
import sys, os, re, subprocess
HERE = os.path.dirname(os.path.abspath(__file__)); TOOLS = os.path.abspath(HERE + "/../../tools")
sys.path.insert(0, TOOLS); sys.path.insert(0, HERE)
import tb_lib as T
import signed_netlist as SN

def main(lib, do_lay):
    text = open(lib).read()
    g, out = SN.netlist()
    # output S_k nets are named by the netlist; rename them to S<k> (the CSM ports)
    ren = {out[k]: f"S{k}" for k in range(16)}
    g = [(n, p, {k: ren.get(v, v) for k, v in pins.items()}) for n, p, pins in g]
    bad, _, _ = SN.simulate(g, {k: f"S{k}" for k in range(16)})
    assert bad == 0, bad
    b = T.TB(text, "CSM", "x.ctl"); b.power_symbols = True
    for k, (n, proto, pins) in enumerate(g):
        b.add(proto, f"{n}@{k}", (k % 16) * 26, -(k // 16) * 14, **pins)
    ins = [f"A{i}" for i in range(8)] + [f"B{i}" for i in range(8)]; outs = [f"S{k}" for k in range(16)]
    ex = []
    for k, e in enumerate(ins):
        y = 30 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
        b.nodes += [f"NOff-Page|{cn}||-40|{y}||||", f"NWire_Pin|{pn}||-34|{y}||||"]
        b.arcs.append(f"Awire|{e}|D5G1;||1800|{cn}|y|-38|{y}|{pn}||-34|{y}"); ex.append(f"E{e}||D5G2;|{cn}|y|I")
    for k, e in enumerate(outs):
        y = 30 - 4 * k; b.n += 1; cn = f"conn@{b.n}"; b.n += 1; pn = f"pin@{b.n}"; b.k += 1
        b.nodes += [f"NOff-Page|{cn}||440|{y}||||", f"NWire_Pin|{pn}||434|{y}||||"]
        b.arcs.append(f"Awire|{e}|D5G1;||0|{cn}|y|442|{y}|{pn}||434|{y}"); ex.append(f"E{e}||D5G2;|{cn}|y|O")
    t = b.text((0, 60)).rstrip("\nX").rstrip("\n") + "\n" + "\n".join(ex) + "\nX\n"
    t = "\n".join(l for l in t.split("\n") if "SIM_spice_card" not in l)
    for view in ("sch", "lay"):
        mk = f"# Cell CSM;1{{{view}}}\n"
        if mk in text and (view == "sch" or do_lay):
            i = text.index(mk); j = text.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in text[i + 5:] else len(text); text = text[:i] + text[j:]
    text = text.rstrip("\n") + "\n\n" + t
    open(lib, "w").write(text)
    print(f"CSM{{sch}} replaced: {len(g)} cells")
    if not do_lay: return
    env = dict(os.environ); cur = "/tmp/sg_p0.jelib"
    r = subprocess.run([sys.executable, "gen_csm_lay3.py", lib, cur], cwd=HERE, env=env, capture_output=True, text=True)
    print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-800:])
    for i in range(1, 30):
        nxt = f"/tmp/sg_p{i}.jelib"
        gg = subprocess.run([sys.executable, "gen_csm_lay3.py", lib, nxt], cwd=HERE, env=dict(env, HINTS=cur + ".hints.json"), capture_output=True, text=True)
        v = subprocess.run([sys.executable, "verify_csm_lay.py", nxt], cwd=HERE, env=env, capture_output=True, text=True); cur = nxt
        print(f"pass {i}:", [l for l in v.stdout.splitlines() if l.startswith(("ERRORS", "LVS"))], (gg.stdout.strip().splitlines() or [gg.stderr[-300:]])[-1][-70:], flush=True)
        if "ERRORS: 0" in v.stdout: break
    out_t = open(cur).read()
    i = out_t.index("# Cell CSM;1{lay}\n"); j = out_t.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in out_t[i + 5:] else len(out_t)
    text = open(lib).read().rstrip("\n") + "\n\n" + out_t[i:j].rstrip("\n") + "\n"
    open(lib, "w").write(text); print("CSM{lay} written")

if __name__ == "__main__":
    main(sys.argv[1], "--lay" in sys.argv)
