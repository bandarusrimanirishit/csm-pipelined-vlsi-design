#!/usr/bin/env python3
"""Summarises an Electric DRC xml export: counts per rule, and (for CSM{lay}) which instance/local position each error is in.
usage: analyze_drc.py <drc.xml> [lib.jelib]"""
import sys, re, collections
sys.path.insert(0, ".")
import xml.etree.ElementTree as ET
from gen_csm_lay import load_cells, LAY
xml = ET.parse(sys.argv[1]).getroot()
errs = []
for m in xml.iter("MessageLog"):
    pts = []
    for e in m.iter():
        for k in ("p1", "p2", "pt"):
            v = e.get(k)
            if v:
                a = re.findall(r"-?\d+\.?\d*", v); pts.append((float(a[0]), float(a[1])))
    if pts:
        xs, ys = [p[0] for p in pts], [p[1] for p in pts]
        errs.append((m.get("message"), (min(xs) + max(xs)) / 2, (min(ys) + max(ys)) / 2, (max(xs) - min(xs), max(ys) - min(ys))))
    else: errs.append((m.get("message"), None, None, None))
c = collections.Counter(re.sub(r"\(BY [\d.]+\)", "(BY x)", e[0]) for e in errs)
print("total", len(errs))
for k, v in c.most_common(25): print(f"{v:6d}  {k[:150]}")
if len(sys.argv) > 2:
    head, cells, order = load_cells(sys.argv[2])
    base = {c_: p for p, c_ in LAY.items()}
    inst = []
    for l in cells["CSM;1{lay}"]:
        if l[0] == "I": p = l.split("|"); inst.append((p[1], base[p[0][1:]], float(p[3]), float(p[4])))
    def where(x, y):
        best = None
        for n, b, ix, iy in inst:
            lo, hi = {"nand": (-30, 30), "inverter": (-25, 25), "full_adder": (-390, 390), "AND2": (-40, 100)}[b]
            if ix + lo - 3 <= x <= ix + hi + 3 and iy - 30 <= y <= iy + 90:
                return n, b, x - ix, y - iy
        return None
    loc = collections.Counter()
    for msg, x, y, sz in errs:
        if x is None: continue
        w = where(x, y)
        loc[(w[1], round(w[2]), round(w[3])) if w else ("outside-cells", round(x / 100), round(y / 100))] += 1
    print("\nmost frequent local positions (proto, local x, local y): count")
    for k, v in loc.most_common(25): print(f"{v:6d}  {k}")
