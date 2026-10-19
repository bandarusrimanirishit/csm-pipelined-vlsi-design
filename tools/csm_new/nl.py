from nets import load
def netlist(ls):
    par={}
    def f(x):
        par.setdefault(x,x)
        while par[x]!=x: par[x]=par[par[x]];x=par[x]
        return x
    def u(a,b): par[f(a)]=f(b)
    inst={l.split("|")[1]:l.split("|")[0][1:].split(";")[0] for l in ls if l[0]=="I"}
    node={l.split("|")[1]:l.split("|")[0] for l in ls if l[0]=="N"}
    named={}
    for l in ls:
        p=l.split("|")
        if l[0]=="A":
            for e in ((p[5],p[6]),(p[9],p[10])):
                if e[0] in node and node[e[0]]=="NOff-Page": u((e[0],"a"),(e[0],"y")); 
            u((p[5],p[6]),(p[9],p[10]))
            for e in ((p[5],p[6]),(p[9],p[10])):
                if e[0] in node and node[e[0]]=="NOff-Page": e2=(e[0],"a")
            if not p[1].startswith("net@"): named.setdefault(p[1],[]).append((p[5],p[6]))
        elif l.startswith("NOff-Page"): u((p[1],"a"),(p[1],"y"))
    for k,v in named.items():
        for e in v[1:]: u(v[0],e)
    exports={}
    for l in ls:
        if l[0]=="E":
            p=l.split("|"); exports[p[0][1:]]=f((p[3],p[4]))
            
    # named-wire ~ export of same name
    for k,v in named.items():
        if k in exports: par[f(v[0])]=f(exports[k]) if False else par[f(v[0])]; u(v[0],("EXPN",k)); 
    return f,inst,node,exports
def nets(ls):
    f,inst,node,exports=netlist(ls)
    # re-link named wires with exports
    res={}
    for l in ls:
        p=l.split("|")
        if l[0]=="A":
            for e in ((p[5],p[6]),(p[9],p[10])):
                if e[0] in inst: res.setdefault(f(e),set()).add(e)
                if e[0].startswith(("gnd","pwr")): res.setdefault(f(e),set()).add(("PWR",e[0][:3]))
    for k,r in exports.items(): res.setdefault(r,set()).add(("EXP",k))
    return res
if __name__=="__main__":
    c=load('/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib')
    for cn in ("csm_row0;1{sch}","csm_row1;1{sch}"):
        print(cn)
        for v in nets(c[cn]).values(): print("  ",sorted(v))
