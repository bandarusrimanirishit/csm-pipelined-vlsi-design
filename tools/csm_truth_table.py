#!/usr/bin/env python3
"""Builds the full 8x8 CSM truth table (A = 0..255 x B = 0..255) from the LTspice logs of test_CSM_truth_0 ... test_CSM_truth_15.
usage: python3 csm_truth_table.py [folder with the .log files = .]
writes   csm_truth_table.txt  (summary + every A,B,A*B,got,result row)   and   csm_truth_table.csv
A log may be missing: the table then covers the B values that were simulated and says which are missing."""
import re, sys, os, glob
folder = sys.argv[1] if len(sys.argv) > 1 else "."
got = {}                                                         # (A, B) -> value read from S15..S0
logs = sorted(glob.glob(os.path.join(folder, "test_CSM_truth_*.log")))
for lg in logs:
    t = open(lg, errors="replace").read()
    steps = [int(round(float(x))) for x in re.findall(r"^\.step blk=(\S+)", t, re.M)]
    for m in re.finditer(r"Measurement: p_(\d+)\n(.*?)(?:\n\n|\Z)", t, re.S):
        k = int(m.group(1))
        for row in m.group(2).strip().split("\n")[1:]:
            c = row.split()
            if len(c) >= 2 and c[0].isdigit() and c[1] != "failed" and 1 <= int(c[0]) <= len(steps): got[(k, steps[int(c[0]) - 1])] = float(c[1])
blks = sorted({b for _, b in got})
missing = [b for b in range(256) if b not in blks]
rows, bad = [], []
for b in blks:
    for a in range(256):
        g = got.get((a, b)); e = a * b
        ok = g is not None and int(round(g)) == e
        rows.append((a, b, e, None if g is None else int(round(g)), ok))
        if not ok: bad.append(rows[-1])
n = len(rows)
with open(os.path.join(folder, "csm_truth_table.csv"), "w") as f:
    f.write("A,B,expected,got,result\n" + "\n".join(f"{a},{b},{e},{'' if g is None else g},{'OK' if ok else 'ERR'}" for a, b, e, g, ok in rows) + "\n")
with open(os.path.join(folder, "csm_truth_table.txt"), "w") as f:
    f.write("CSM 8x8 multiplier - truth table check (A x B, both 0..255)\n")
    f.write(f"logs read: {len(logs)}   B values covered: {len(blks)} of 256   input pairs: {n} of 65536\n")
    f.write(f"correct: {n - len(bad)}   wrong: {len(bad)}   ({100.0 * (n - len(bad)) / max(n, 1):.3f} % correct)\n")
    if missing: f.write("B values NOT simulated (log missing): " + ", ".join(map(str, missing[:40])) + (" ..." if len(missing) > 40 else "") + "\n")
    f.write("RESULT: " + ("ALL simulated products are correct - the CSM matches A*B for every simulated input pair.\n" if not bad and n else "MISMATCHES FOUND - see the list below.\n"))
    if bad:
        f.write("\nwrong products\n   A    B  expected     got   difference (got-expected)\n")
        for a, b, e, g, ok in bad: f.write(f"{a:4d} {b:4d} {e:9d} {'' if g is None else g:>7}   {'' if g is None else g - e}\n")
    f.write("\nfull table (a row per input pair; '*' marks a wrong product)\n   A    B      A*B      got\n")
    for a, b, e, g, ok in rows: f.write(f"{a:4d} {b:4d} {e:8d} {'' if g is None else g:>8}{'' if ok else ' *'}\n")
    f.write("\nmatrix of products: row = A, column = B is available in the CSV (columns A,B,expected,got,result).\n")
print(f"{n} pairs read from {len(logs)} log(s); wrong: {len(bad)}; missing B values: {len(missing)}")
print("written: csm_truth_table.txt, csm_truth_table.csv")
