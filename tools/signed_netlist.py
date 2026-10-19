#!/usr/bin/env python3
"""Signed (two's complement, Baugh-Wooley) 8x8 carry-save multiplier built from the DICD cells full_adder / nand / inverter.
Array: 8 rows x 8 full adders.  Every full adder works in the INVERTED domain (its inputs are the complement of the logical values):
  full_adder(x',y',z'):  Cout = ~carry(x,y,z)  (inverted domain, goes straight down),  sum(pin) = true sum (needs an S-link inverter for the next row).
  pp(i,j) = a_i b_j :  NAND (inverted domain);   Baugh-Wooley sign terms ~(a_i b_j) : NAND + inverter (= AND, inverted domain).
  constants: logical 1 -> gnd, logical 0 -> vdd (inverted domain).   BW constants: 1 at weight 8 (row 1, leftmost FA) and weight 15 (row 8).
FA(r, idx): row r weights r..r+7, idx = r+7-w (carry goes straight down, sum diagonally).  Product bits: S0 = a0b0, S_k (k=1..7) = sum of FA(k, idx 7), S_w (w=8..15) = sum of FA(8, 15-w)."""
import numpy as np

def build():
    g = []                                                     # (name, proto, {port: net})
    def nand(name, a, b, out): g.append((name, "nand", dict(A=a, B=b, out=out)))
    def inv(name, i, o): g.append((name, "inverter", dict(inp=i, out=o)))
    def fa(name, a, b, c, co, s): g.append((name, "full_adder", dict(A=a, B=b, Cin=c, Cout=co, sum=s)))
    ppn = {}                                                   # (i, j) -> net carrying the inverted-domain value of the (Baugh-Wooley) partial product a_i b_j
    for j in range(8):
        for i in range(8):
            n = f"p{j}_{i}"                                    # a_i b_j
            if (i == 7) != (j == 7):                           # sign term: logical value ~(a b) -> inverted domain = a b = AND = inv(NAND)
                nand(f"pp{j}_{i}", f"A{i}", f"B{j}", f"q{j}_{i}"); inv(f"sg{j}_{i}", f"q{j}_{i}", n)
            else: nand(f"pp{j}_{i}", f"A{i}", f"B{j}", n)      # normal term (and a7b7): NAND = inverted domain
            ppn[(i, j)] = n
    inv("s0inv", "p0_0", "z0")                                 # S0 = a0 b0 in true polarity
    gnd, vdd = "gnd", "vdd"
    sumnet, carnet = {}, {}                                    # (r, w) -> net names of the FA outputs
    def dom_sum(r, w):                                         # inverted-domain value of FA(r-1,w)'s sum (through the S-link inverter)
        return f"sl{r - 1}_{r + 6 - w}"
    for r in range(1, 9):
        for w in range(r, r + 8):
            idx = r + 7 - w; name = f"FA{r}_{idx}"
            if r == 1:
                x = ppn[(w, 0)] if w <= 7 else gnd             # weight 8: constant 1 -> gnd (inverted domain)
                y = ppn[(w - 1, 1)]; c = vdd                    # carry-in 0 -> vdd
            elif r <= 7:
                x = dom_sum(r, w) if w <= r + 6 else vdd        # leftmost: constant 0 -> vdd
                y = ppn[(w - r, r)]; c = carnet[(r - 1, w - 1)]
            else:                                              # merge row
                x = dom_sum(r, w) if w <= 14 else gnd           # weight 15: BW constant 1 -> gnd
                y = carnet[(7, w - 1)]; c = vdd if w == 8 else carnet[(8, w - 1)]
            co = f"c{r}_{idx}"; s = f"s{r}_{idx}"
            fa(name, x, y, c, co, s); carnet[(r, w)] = co; sumnet[(r, w)] = s
    for r in range(1, 8):                                       # S-link inverters: FA(r, w) sum -> inverted domain for row r+1 (w = r+1..r+7)
        for w in range(r + 1, r + 8):
            inv(f"sl{r}_{r + 7 - w}", sumnet[(r, w)], f"sl{r}_{r + 7 - w}_o")
    # output naming
    out = {}
    out[0] = "z0"
    for k in range(1, 8): out[k] = sumnet[(k, k)]
    for w in range(8, 16): out[w] = sumnet[(8, w)]
    return g, out

def netlist():
    g, out = build()
    # the FA input referenced sl{r}_{idx} (the inverter's name) - the inverter output net is that name + "_o"
    g2 = []
    for n, p, pins in g:
        pins = {k: (v + "_o" if v.startswith("sl") and not v.endswith("_o") else v) for k, v in pins.items()}
        g2.append((n, p, pins))
    return g2, out

def simulate(g, out, check=True):
    N = 65536; idx = np.arange(N); A = idx & 255; B = idx >> 8
    v = {"vdd": np.ones(N, bool), "gnd": np.zeros(N, bool)}
    for i in range(8): v[f"A{i}"] = ((A >> i) & 1).astype(bool); v[f"B{i}"] = ((B >> i) & 1).astype(bool)
    outs = {"nand": ["out"], "inverter": ["out"], "full_adder": ["Cout", "sum"]}
    drv = {}; byname = {}
    for n, p, pins in g:
        byname[n] = (p, pins)
        for o in outs[p]: drv[pins[o]] = n
    done, order = set(), []
    def visit(n):
        if n in done: return
        done.add(n); p, pins = byname[n]
        for k, net in pins.items():
            if k not in outs[p] and net in drv: visit(drv[net])
        order.append(n)
    for n, _, _ in g: visit(n)
    for n in order:
        p, pins = byname[n]
        if p == "nand": v[pins["out"]] = ~(v[pins["A"]] & v[pins["B"]])
        elif p == "inverter": v[pins["out"]] = ~v[pins["inp"]]
        else:
            a, b, c = v[pins["A"]], v[pins["B"]], v[pins["Cin"]]
            v[pins["Cout"]] = (a & b) | (b & c) | (a & c); v[pins["sum"]] = ~(a ^ b ^ c)
    sa = np.where(A >= 128, A - 256, A); sb = np.where(B >= 128, B - 256, B)
    exp = (sa * sb) & 0xFFFF
    got = np.zeros(N, np.int64)
    for k in range(16):
        net = out[k]
        got |= v[net].astype(np.int64) << k
    return int((got != exp).sum()), got, exp

if __name__ == "__main__":
    g, out = netlist()
    import collections
    print(collections.Counter(p for _, p, _ in g))
    bad, got, exp = simulate(g, out)
    print("wrong products of 65536:", bad)
