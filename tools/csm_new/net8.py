"""netlist of csm_8bit{sch}: returns insts, nets"""
from nl import netlist, load
LIBF='/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib'
KIND={"carrysumcombo:C1S1":"C1S1","and2:AND2":"AND2","nand2:NAND2":"NAND2","inverter:inverter":"INV"}
LP={"C1S1":{"A":"A","B":"B","Cin":"Cin","Coutbar":"Cout_bar","Sbar":"Sum_bar"},"AND2":{"A":"A","B":"B","Z":"Z"},
    "NAND2":{"A":"A","B":"B","Y":"X"},"INV":{"A":"Y","Y":"A"}}
def build(cell="csm_8bit;1{sch}",path=LIBF):
    ls=load(path)[cell]
    f,_,node,exports=netlist(ls)
    inst={l.split("|")[1]:KIND[l.split("|")[0][1:].split(";")[0]] for l in ls if l[0]=="I" and l.split("|")[0][1:].split(";")[0] in KIND}
    # named wires <-> exports of same name
    names={}
    for l in ls:
        p=l.split("|")
        if l[0]=="A" and not p[1].startswith("net@"): names.setdefault(p[1],[]).append((p[5],p[6]))
    par={}
    def g(x):
        r=f(x); return r
    # extend union-find: emulate by mapping through dict of merges
    merge={}
    def rep(x):
        x=f(x)
        while x in merge: x=merge[x]
        return x
    for nm,v in names.items():
        if nm in exports:
            a,b=rep(v[0]),rep(exports[nm])
            if a!=b: merge[b]=a
    res={}
    for l in ls:
        p=l.split("|")
        if l[0]=="A":
            for e in ((p[5],p[6]),(p[9],p[10])):
                if e[0] in inst: res.setdefault(rep(e),{"terms":set(),"exp":set(),"pwr":None})["terms"].add(e)
                if e[0].startswith(("gnd","pwr")): res.setdefault(rep(e),{"terms":set(),"exp":set(),"pwr":None})["pwr"]="gnd" if e[0].startswith("gnd") else "vdd"
    for k,r in exports.items(): res.setdefault(rep(exports[k]),{"terms":set(),"exp":set(),"pwr":None})["exp"].add(k)
    nets=[]
    for v in res.values():
        v["terms"]=sorted(v["terms"]); v["exp"]=sorted(v["exp"])
        nets.append(v)
    return inst,nets
if __name__=="__main__":
    inst,nets=build()
    from collections import Counter
    print(Counter(inst.values()),len(nets))
    print(Counter((len(n["terms"]),bool(n["exp"]),n["pwr"]) for n in nets))
    for n in nets:
        if n["exp"] and not n["terms"]: print("dangling export",n)
        if n["pwr"]: print("pwr",n["pwr"],len(n["terms"]))
    print([ (n["exp"],len(n["terms"])) for n in nets if n["exp"]])
