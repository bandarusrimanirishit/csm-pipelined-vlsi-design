#!/usr/bin/env python3
"""Turns the LTspice log of test_CSM_table into a table  vector | A | B | expected A*B | got | OK/ERR   for every clock period tclk,
and prints how many products are wrong at each period.
usage: python3 csm_table.py test_CSM_table.log [csm_table_vectors.txt]      (writes csm_table_<tclk>.csv next to the log)"""
import re, sys, os
log = sys.argv[1]; vec = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(os.path.abspath(log)), "csm_table_vectors.txt")
t = open(log).read()
vectors = [tuple(map(int, l.split())) for l in open(vec) if l.strip()]              # k A B A*B 
steps = re.findall(r"^\.step tclk=(\S+)", t, re.M)
def blocks(name_re):
    out = {}
    for m in re.finditer(r"Measurement: (" + name_re + r")\n(.*?)(?:\n\n|\Z)", t, re.S):
        rows = [l.split() for l in m.group(2).strip().split("\n")[1:]]
        out[m.group(1)] = {int(r[0]): (None if r[1] == "failed" else float(r[1])) for r in rows}
    return out
prod = blocks(r"prod_\d+")
single = not steps                                                                     # no .step: plain "name: value" lines
if single:
    steps = ["(no .step)"]; prod = {f"prod_{k}": {1: float(v)} for k, v in re.findall(r"^prod_(\d+):.*?=([-0-9.e+]+)\s*$", t, re.M)}
print(f"{'tclk':>8} {'wrong':>6} / {len(vectors)}")
allrows = {}
for si, tc in enumerate(steps, start=1):
    rows, bad = [], 0
    for k, a, b, e in vectors:
        g = prod.get(f"prod_{k}", {}).get(si)
        ok = g is not None and int(round(g)) == e; bad += (not ok)
        rows.append((k, a, b, e, None if g is None else int(round(g)), "OK" if ok else "ERR"))
    print(f"{tc:>8} {bad:>6} / {len(vectors)}")
    allrows[tc] = (bad, rows)
    fn = os.path.join(os.path.dirname(os.path.abspath(log)), f"csm_table_{tc}.csv")
    with open(fn, "w") as f:
        f.write("vector,A,B,expected,got,result\n" + "\n".join(",".join("" if x is None else str(x) for x in r) for r in rows) + "\n")
print("tables written: csm_table_<tclk>.csv  (one row per input pair)")

# ---- one combined text table: a row per input pair, a column per clock period ("*" marks a wrong result)
def ns(tc):
    try: return f"{float(tc) * 1e9:g} ns"
    except ValueError: return tc
out = os.path.join(os.path.dirname(os.path.abspath(log)), "csm_table.txt")
cols = list(allrows)
with open(out, "w") as f:
    f.write("CSM 8x8 multiplier - output table for the 8-bit input pairs of test_CSM_table\n")
    f.write("each vector is applied for one clock period tclk and the product S15..S0 is read 50 ps before the next vector;\n")
    f.write("'got' is the decimal value read from S15..S0, '*' marks a result that differs from A*B (a delay error).\n\n")
    f.write("errors per clock period\n" + "\n".join(f"  tclk = {ns(tc):>8} : {allrows[tc][0]:3d} wrong of {len(vectors)}   ({100.0 * allrows[tc][0] / len(vectors):.1f} %)" for tc in cols) + "\n\n")
    head = f"{'vec':>3} {'A':>4} {'B':>4} {'A*B':>6} | " + " | ".join(f"{ns(tc):>10}" for tc in cols)
    f.write(head + "\n" + "-" * len(head) + "\n")
    for i, (k, a, b, e) in enumerate(vectors):
        cells = []
        for tc in cols:
            g = allrows[tc][1][i][4]; ok = allrows[tc][1][i][5] == "OK"
            cells.append(f"{'' if g is None else g:>9}{' ' if ok else '*'}")
        f.write(f"{k:>3} {a:>4} {b:>4} {e:>6} | " + " | ".join(cells) + "\n")
print("combined table:", out)
