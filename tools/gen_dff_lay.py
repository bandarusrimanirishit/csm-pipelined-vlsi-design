#!/usr/bin/env python3
"""Adds dff{lay} to final_project/DICD.jelib: the flip-flop of dff{sch} (8 NAND2 + 3 inverters) laid out with the same router as the CSM
(gates-only mode, all signal pins in a column on the left of the cell).  usage: gen_dff_lay.py <DICD.jelib>"""
import sys, os, subprocess
HERE = os.path.dirname(os.path.abspath(__file__)); lib = sys.argv[1]
env = dict(os.environ, CSM_CELL="dff", GATES_ONLY="1", PIN_COLUMN="1")
cur = "/tmp/dfl_p0.jelib"
r = subprocess.run([sys.executable, "gen_csm_lay3.py", lib, cur], cwd=HERE, env=env, capture_output=True, text=True); print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-500:])
for i in range(1, 20):
    nxt = f"/tmp/dfl_p{i}.jelib"
    g = subprocess.run([sys.executable, "gen_csm_lay3.py", lib, nxt], cwd=HERE, env=dict(env, HINTS=cur + ".hints.json"), capture_output=True, text=True)
    v = subprocess.run([sys.executable, "verify_csm_lay.py", nxt], cwd=HERE, env=env, capture_output=True, text=True); cur = nxt
    print(f"pass {i}:", [l for l in v.stdout.splitlines() if l.startswith(("ERRORS", "LVS"))], flush=True)
    if "ERRORS: 0" in v.stdout: break
out = open(cur).read(); text = open(lib).read()
mk = "# Cell dff;1{lay}\n"
if mk in text:
    a = text.index(mk); b = text.index("\n# Cell ", a + 5) + 1 if "\n# Cell " in text[a + 5:] else len(text); text = text[:a] + text[b:]
i = out.index(mk); j = out.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in out[i + 5:] else len(out)
open(lib, "w").write(text.rstrip("\n") + "\n\n" + out[i:j].rstrip("\n") + "\n"); print("dff{lay} written")
