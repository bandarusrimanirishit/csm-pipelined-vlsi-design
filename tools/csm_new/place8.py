import os, collections
from struct8 import structure
from router import Board
P=float(os.environ.get("PITCH",70))
HT=float(os.environ.get("HT",120))     # T channel height between C1S1 top and gate rows
def floorplan():
    inst,nets,drv,C,down,sumn=structure()
    tied=sorted([c for c in C if nets[drv[(c,"Cin")]]["pwr"]=="gnd"],key=lambda s:int(s.split("@")[1]))
    chains=[]
    for c in tied:
        ch=[c]
        while ch[-1] in down and down[ch[-1]] not in ch: ch.append(down[ch[-1]])
        chains.append(ch)
    final=sorted(set(C)-{x for ch in chains for x in ch},key=lambda s:int(s.split("@")[1]))
    order=[c for ch in chains for c in ch]+final
    xs={}
    X0=200.0
    for k,c in enumerate(order): xs[c]=X0+k*P
    # C1S1 rotated RRR: local x range [-39,24.5] ->width; y' = -x_local in [-191.5,43]
    YC=0.0
    place=[]
    for c in order: place.append((c,"C1S1",xs[c],YC,"RRR"))
    # gates
    gate_target={}
    for g,k in inst.items():
        if k not in ("AND2","NAND2"): continue
        outp="Z" if k=="AND2" else "Y"
        n=nets[drv[(g,outp)]]
        tgt=[t for t in n["terms"] if t[0]!=g and inst[t[0]]=="C1S1"]
        gate_target[g]=xs[tgt[0][0]] if tgt else None
    return inst,nets,drv,order,xs,place,gate_target
if __name__=="__main__":
    inst,nets,drv,order,xs,place,gt=floorplan()
    print(len(order),xs[order[0]],xs[order[-1]])
    print(sum(v is None for v in gt.values()),"gates without C1S1 target")
    import collections
    print(collections.Counter((inst[g],round(v or 0)) for g,v in gt.items()).most_common(5))
    # gates per cell
    per=collections.Counter(v for v in gt.values()); print(collections.Counter(per.values()))
    # types per chain row
    rows=collections.defaultdict(set)
    for g,v in gt.items():
        if v: rows[order[int((v-200)/P)]].add(inst[g])
    print(list(rows.items())[:16])
