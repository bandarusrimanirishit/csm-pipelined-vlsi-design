import sys
def load(path):
    cells={};cur=None
    for l in open(path).read().split("\n"):
        if l.startswith("# Cell "): cur=l[7:];cells[cur]=[];continue
        if l=="X": cur=None;continue
        if cur: cells[cur].append(l)
    return cells
def sch_nets(ls):
    par={}
    def f(x):
        par.setdefault(x,x)
        while par[x]!=x: par[x]=par[par[x]];x=par[x]
        return x
    def u(a,b): par[f(a)]=f(b)
    names={};exports=[];power=[]
    for l in ls:
        p=l.split("|")
        if l[0]=="A": 
            u((p[5],p[6]),(p[9],p[10]))
            if not p[1].startswith("net@"): names.setdefault(p[1],[]).append((p[5],p[6]))
        elif l[0]=="E": exports.append((p[0][1:],(p[3],p[4])))
        elif l.startswith("NPower"): power.append((p[1],"vdd"))
        elif l.startswith("NGround"): power.append((p[1],"gnd"))
    for k,v in names.items():
        for e in v[1:]: u(v[0],e)
    return f,exports,power
if __name__=="__main__":
    cells=load(sys.argv[1])
    for cn in ("csm_row0;1{sch}","csm_row1;1{sch}"):
        ls=cells[cn]; f,ex,pw=sch_nets(ls)
        inst={l.split("|")[1]:l.split("|")[0] for l in ls if l[0]=="I"}
        print(cn, inst)
        nets={}
        for l in ls:
            if l[0]=="A":
                p=l.split("|")
                for e in ((p[5],p[6]),(p[9],p[10])):
                    if e[0] in inst: nets.setdefault(f(e),set()).add(e)
        for e,(n,pt) in ex: nets.setdefault(f((n,pt)),set()).add(("EXP",e))
        for n,k in pw: nets.setdefault(f((n,"")),set()).add(("PWR",k))
        for k,v in nets.items(): print("  ",sorted(v))
