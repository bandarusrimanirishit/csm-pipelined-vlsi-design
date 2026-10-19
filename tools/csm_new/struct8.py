from net8 import build
from collections import defaultdict
def structure():
    inst,nets=build()
    drv={}   # (inst,port)->net idx
    for i,n in enumerate(nets):
        for t in n["terms"]: drv[t]=i
    def peers(t): return [u for u in nets[drv[t]]["terms"] if u!=t]
    C=[k for k,v in inst.items() if v=="C1S1"]
    down={}; sumn={}
    for c in C:
        for (m,p) in peers((c,"Coutbar")) if (c,"Coutbar") in drv else []:
            if p=="Cin": down[c]=m
        for (m,p) in peers((c,"Sbar")) if (c,"Sbar") in drv else []:
            if inst[m]=="C1S1": sumn[c]=(m,p)
    return inst,nets,drv,C,down,sumn
if __name__=="__main__":
    inst,nets,drv,C,down,sumn=structure()
    tied=[c for c in C if any(nets[drv[(c,"Cin")]]["pwr"]=="gnd" for _ in [0])]
    print("gnd-cin cells",sorted(tied))
    # chains via down
    chains=[]
    for c in tied:
        ch=[c]
        while ch[-1] in down and down[ch[-1]] not in ch: ch.append(down[ch[-1]])
        chains.append(ch)
    for ch in chains: print(ch)
    print({c:sumn[c] for c in sorted(sumn)[:10]})
    # who is not covered
    cov={x for ch in chains for x in ch}; print("uncovered",sorted(set(C)-cov))
