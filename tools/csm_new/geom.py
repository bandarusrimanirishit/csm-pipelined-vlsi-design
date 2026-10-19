import sys
from nets import load
LIBDIR='/Users/bandarusrimanirishit/Documents/DIC/DIC_files/'
def leaf(fname, cell):
    ls=[]; on=False
    for l in open(LIBDIR+fname).read().split("\n"):
        if l.startswith("# Cell "): on = l[7:]==cell; continue
        if l=="X": on=False
        elif on: ls.append(l)
    par={}
    def f(x):
        par.setdefault(x,x)
        while par[x]!=x: par[x]=par[par[x]];x=par[x]
        return x
    node={}; arcs=[]; exports={}
    for l in ls:
        p=l.split("|")
        if l[0]=="N" and "Facet" not in l: node[p[1]]=(p[0][1:],float(p[3]),float(p[4]))
        elif l[0]=="A": arcs.append(p)
        elif l[0]=="E": exports[p[0][1:]]=(p[3],p[4])
    sh={"Metal-1":[],"Metal-2":[],"Metal-3":[]}
    def K(n,pt): return (n,pt) if node[n][0].endswith("Transistor") else (n,"")
    for p in arcs:
        lay=p[0][1:]
        par[f(K(p[5],p[6]))]=f(K(p[9],p[10]))
        if lay not in sh: continue
        x0,y0,x1,y1=float(p[7]),float(p[8]),float(p[11]),float(p[12])
        w=(3.0+float(p[3]))/2 if p[3] else 1.5
        sh[lay].append([min(x0,x1)-w,min(y0,y1)-w,max(x0,x1)+w,max(y0,y1)+w,(p[5],"")])
    # nodes joining layers: same node id ties arcs of any layer (contacts, pins)
    for n,(t,x,y) in node.items():
        if "Metal-1-Metal-2-Con" in t:
            for L in ("Metal-1","Metal-2"): sh[L].append([x-2,y-2,x+2,y+2,(n,"")])
        elif "Metal-2-Metal-3-Con" in t:
            for L in ("Metal-2","Metal-3"): sh[L].append([x-2,y-2,x+2,y+2,(n,"")])
        elif t.startswith("Metal-1-") and "Con" in t: sh["Metal-1"].append([x-2,y-2,x+2,y+2,(n,"")])
    for L in sh:
        for r in sh[L]: r[4]=f(r[4])
    ports={}
    for name,(n,pt) in exports.items():
        t,x,y=node[n]; kind="M1" if t.startswith(("Metal-1-Pin","Metal-1-Poly")) or t=="Metal-1-Metal-2-Con" and False else None
        kind={"Metal-1-Pin":"M1","Metal-1-Polysilicon-1-Con":"M1","Metal-2-Pin":"M2","Metal-1-Metal-2-Con":"C12"}.get(t,t)
        ports[name]=(x,y,kind,f((n,"")))
    return sh,ports
def place(sh,ports,ox,oy,orient,tag):
    out={L:[] for L in sh}
    if orient=="RRR":
        for L,rs in sh.items():
            for r in rs: out[L].append((r[1]+ox,-r[2]+oy,r[3]+ox,-r[0]+oy,(tag,r[4])))
        pp={k:(y+ox,-x+oy,kd,(tag,net)) for k,(x,y,kd,net) in ports.items()}
        return out,pp
    s=-1 if orient=="Y" else 1
    for L,rs in sh.items():
        for r in rs:
            y0,y1=(r[1],r[3]) if s==1 else (-r[3],-r[1])
            out[L].append((r[0]+ox,y0+oy,r[2]+ox,y1+oy,(tag,r[4])))
    pp={k:(x+ox,s*y+oy,kd,(tag,net)) for k,(x,y,kd,net) in ports.items()}
    return out,pp
CELLS={"INV":("inverter.jelib","inverter;1{lay}"),"AND2":("and2.jelib","AND2;1{lay}"),"NAND2":("nand2.jelib","NAND2;1{lay}"),"C1S1":("carrysumcombo.jelib","C1S1;1{lay}")}
_cache={}
def get(kind):
    if kind not in _cache: _cache[kind]=leaf(*CELLS[kind])
    return _cache[kind]
if __name__=="__main__":
    for k in CELLS:
        sh,p=get(k); print(k,{L:len(v) for L,v in sh.items()}); print({n:v[:3] for n,v in p.items()})
