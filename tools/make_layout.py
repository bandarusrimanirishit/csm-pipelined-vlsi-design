#!/usr/bin/env python3
"""Builds the final CSM{lay} and checks it.
  1. gen_csm_lay3.py, repeated with cumulative lane hints until my own checker (verify_csm_lay.py) is clean
  2. Electric's own DRC (run_electric_drc.sh) and NCC (run_electric_ncc.sh) on the result
usage: make_layout.py <in DICD.jelib (with CSM sch)> <out DICD.jelib>"""
import subprocess, sys, os, shutil
src, dst = sys.argv[1], sys.argv[2]
HERE = os.path.dirname(os.path.abspath(__file__))
def run(cmd, env=None):
    e = dict(os.environ); e.update(env or {})
    return subprocess.run(cmd, cwd=HERE, env=e, capture_output=True, text=True)
cur = "/tmp/mk_p0.jelib"
print(run([sys.executable, "gen_csm_lay3.py", src, cur]).stdout.strip().splitlines()[-1])
for i in range(1, 25):
    nxt = f"/tmp/mk_p{i}.jelib"
    g = run([sys.executable, "gen_csm_lay3.py", src, nxt], {"HINTS": cur + ".hints.json"})
    v = run([sys.executable, "verify_csm_lay.py", nxt]); cur = nxt
    if "ERRORS: 0" in v.stdout: print(f"pass {i}: checker clean;", g.stdout.strip().splitlines()[-1]); break
else: sys.exit("no checker-clean pass")
shutil.copy(cur, dst)
run(["bash", "run_electric_drc.sh", dst, "CSM{lay}", "/tmp/mk_drc.txt"])
print("Electric DRC:", [l.strip() for l in open("/tmp/mk_drc.txt") if l.startswith(("READ-ERRORS", "ERRORS"))][:2])
run(["bash", "run_electric_ncc.sh", dst, "CSM", "/tmp/mk_ncc.txt"])
print("Electric NCC:", open("/tmp/mk_ncc.txt").read().splitlines()[0])
