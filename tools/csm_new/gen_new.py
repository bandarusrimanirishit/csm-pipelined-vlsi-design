import sys,os,time,json,math,collections
from router import *
from maze import Grid
from place8 import floorplan, P
import place8
PORTS={"C1S1":{"A":["A","A_1","A_2"],"B":["B","B_1","B_2"],"Cin":["Cin","Cin_1","Cin_2"],"Coutbar":["Cout_bar","Cout_bar_1"],"Sbar":["Sum_bar","Sum_bar_1","Sum_bar_2","Sum_bar_3"]},
       "AND2":{"A":["A"],"B":["B"],"Z":["Z"]},"NAND2":{"A":["A"],"B":["B"],"Y":["X"]},"INV":{"A":["Y"],"Y":["A"]}}
HB=float(os.environ.get("HB",110)); HG=float(os.environ.get("HG",120)); HT=place8.HT
KINDB={"AND2":(-29.5,33.5),"NAND2":(-31.5,28.0),"INV":(-36.0,28.0)}
def local_cands(kind,sch_port,orient=""):
    """escape candidates of a terminal in the cell-local frame (cell at origin)"""
    out=[]
    b=Board([("t",kind,0,0,orient)])
    for pn in PORTS[kind][sch_port]:
        b.name_comp("t",pn,"N")
        for c in escapes(b,"t",pn,"N",maxL=30,step=0.5):
            if c["e2"][0]!=int(c["e2"][0]) or c["e2"][1]!=int(c["e2"][1]): continue
            c["pn"]=pn; out.append(c)
    out.sort(key=lambda c:c["cost"])
    # dedupe by e2 & port
    seen=set(); res=[]
    for c in out:
        k=(c["pn"],c["e2"])
        if k in seen: continue
        seen.add(k); res.append(c)
    return res
def shift(c,dx,dy):
    f=lambda p:(p[0]+dx,p[1]+dy)
    g=lambda r:(r[0]+dx,r[1]+dy,r[2]+dx,r[3]+dy)
    d=dict(c); d["port"]=f(c["port"]); d["e1"]=f(c["e1"]) if c["e1"] else None; d["e2"]=f(c["e2"]); d["r1"]=[g(r) for r in c["r1"]]; d["r2"]=[g(r) for r in c["r2"]]
    return d

def build_all():
    inst,nets,drv,order,xs,cplace,gate_target=place8.floorplan()
    YC=0.0
    top_c=43.0; bot_c=-191.5
    # gates
    AND=[g for g in inst if inst[g]=="AND2"]; NAND=[g for g in inst if inst[g]=="NAND2"]
    yA=math.ceil(top_c+HT+29.5)                      # AND2 origin y
    yN=math.ceil(yA+33.5+30+31.5)                    # NAND2 origin y
    yI=math.floor(bot_c-HB-28.0)                      # inverter row
    def place_row(gates,pitch,y,kind):
        res=[]; last=-1e9
        for g in sorted(gates,key=lambda g:(gate_target[g] if gate_target[g] is not None else -1e9)):
            t=gate_target[g]
            if t is None: t=place8.P*0+120.0
            x=float(round(max(t,last+pitch))); last=x; res.append((g,kind,x,y,""))
        return res
    gp=place_row(AND,73.0,yA,"AND2")+place_row(NAND,40.0,yN,"NAND2")
    # inverters: below the C1S1 they read from
    invs=[g for g in inst if inst[g]=="INV"]
    src={}
    for g in invs:
        n=nets[drv[(g,"A")]]; s=[t for t in n["terms"] if t[0]!=g][0][0]; src[g]=xs[s]
    ip=place_row_inv=[]
    last=-1e9
    for g in sorted(invs,key=lambda g:src[g]):
        x=float(round(max(src[g],last+40.0))); last=x; ip.append((g,"INV",x,yI,""))
    return inst,nets,drv,order,xs,cplace+gp+ip,dict(yA=yA,yN=yN,yI=yI)

class Ctx: pass
def setup():
    c=Ctx()
    (c.inst,c.nets,c.drv,c.order,c.xs,c.pl,c.info)=build_all()
    c.b=Board(c.pl); b=c.b
    c.name={}
    for i,n in enumerate(c.nets):
        nm=n["pwr"] if n["pwr"] else f"n{i}"
        c.name[i]=nm
        for (g,sp) in n["terms"]:
            for pn in PORTS[c.inst[g]][sp]: b.name_comp(g,pn,nm)
    for g in c.inst:
        b.name_comp(g,"vdd","vdd"); b.name_comp(g,"gnd","gnd")
    allx=[v for L in b.sh for r in b.sh[L] for v in (r[0],r[2])]; ally=[v for L in b.sh for r in b.sh[L] for v in (r[1],r[3])]
    c.bbox=(min(allx)-130,min(ally)-60,max(allx)+40,max(ally)+60)
    c.grid=Grid(*c.bbox)
    c.ids={"vdd":2,"gnd":3}
    for nm in c.name.values():
        if nm not in c.ids: c.ids[nm]=len(c.ids)+2
    mark_cells(c)
    return c
def mark_cells(c):
    for li,L in enumerate(("Metal-2","Metal-3")):
        for s in c.b.sh[L]:
            nm=c.b.lnet(s[4]) if not isinstance(s[4],str) else s[4]
            oid=c.ids.get(nm,1)
            c.grid.mark(li,s[:4],oid)

def W(x): return x
class Tree:
    def __init__(s,name): s.name=name; s.nodes={}; s.sig=set()
def node_at(b,tree,x,y,layer,create=True):
    k=('V',x,y)
    if k in tree.nodes: return tree.nodes[k]
    k=(layer,x,y)
    if k in tree.nodes: return tree.nodes[k]
    if not create: return None
    nd=b.node("Metal-2-Pin" if layer==0 else "Metal-3-Pin",x,y); tree.nodes[k]=nd; return nd
def via_at(b,tree,x,y):
    k=('V',x,y)
    if k in tree.nodes: return tree.nodes[k]
    nd=b.node("Metal-2-Metal-3-Con",x,y); tree.nodes[k]=nd
    # move existing pins at that spot? (none expected)
    return nd
LAYN=("Metal-2","Metal-3")
def emit_path(c,tree,path,net_id):
    b=c.b; g=c.grid
    runs=[[path[0]]]
    for p in path[1:]:
        if p[0]==runs[-1][-1][0]: runs[-1].append(p)
        else: runs.append([p])
    for ri,run in enumerate(runs):
        L=run[0][0]
        pts=[run[0]]
        for i in range(1,len(run)-1):
            a,bb,cc=run[i-1],run[i],run[i+1]
            if (bb[1]-a[1],bb[2]-a[2])!=(cc[1]-bb[1],cc[2]-bb[2]): pts.append(bb)
        if len(run)>1: pts.append(run[-1])
        nodes=[]
        for j,(l,x,y) in enumerate(pts):
            isvia=(j==0 and ri>0) or (j==len(pts)-1 and ri<len(runs)-1)
            nd=via_at(b,tree,x,y) if isvia else node_at(b,tree,x,y,l)
            nodes.append(nd); tree.sig.add((l,x,y))
            if isvia:
                tree.sig.add((0,x,y)); tree.sig.add((1,x,y))
                for lay in (0,1): g.mark(lay,pad(x,y),net_id)
        for a,bn in zip(nodes,nodes[1:]):
            if (a[2],a[3])==(bn[2],bn[3]): continue
            b.arc(LAYN[L],a,bn)
            r=seg(a[2],a[3],bn[2],bn[3]); g.mark(L,r,net_id)
            b.add(LAYN[L],[r],tree.name)

def rail_line(c,net,ports,y,extra_step=8,lo=None,hi=None,tree=None):
    """M2 rail through instance ports (fractional x ok) + integer pins; returns list of (x,node)"""
    b=c.b; g=c.grid; nid=c.ids[net]
    xs=sorted(p[0] for p in ports)
    pins=[(p[0],p[1]) for p in ports]                # (x,nodeRef)
    lo=xs[0] if lo is None else lo; hi=xs[-1] if hi is None else hi
    ex=[]; x=math.ceil(lo)
    while x<=hi:
        if all(abs(x-q)>=6 for q in xs): ex.append(x)
        x+=extra_step
    for x in ex:
        nd=b.node("Metal-2-Pin",x,y); tree.nodes[(0,x,y)]=nd; pins.append((x,nd)); tree.sig.add((0,x,y))
    pins.sort(key=lambda a:a[0])
    for (x1,n1),(x2,n2) in zip(pins,pins[1:]):
        b.arc("Metal-2",n1,n2); g.mark(0,seg(x1,y,x2,y),nid); b.add("Metal-2",[seg(x1,y,x2,y)],net)
    return pins
def build_rails(c):
    b=c.b; g=c.grid
    TX={"gnd":60.0,"vdd":46.0}
    c.trees={"vdd":Tree("vdd"),"gnd":Tree("gnd")}
    LANE={"gnd":-202.0,"vdd":-210.0}
    junc={"vdd":[],"gnd":[]}
    groups=collections.defaultdict(list)
    for tag,kind,ox,oy,orient in c.pl:
        for net in ("vdd","gnd"):
            x,y,k,comp=b.ports[(tag,net)]
            groups[(net,y)].append((x,tag))
    for net in ("gnd","vdd"):
        tr=c.trees[net]; nid=c.ids[net]
        cs=[(x,tag) for (n2,y),l in groups.items() if n2==net and l[0][1].startswith("C1S1") for (x,tag) in l]
        ys=[y for (n2,y),l in groups.items() if n2==net and l[0][1].startswith("C1S1")][0]
        cs.sort()
        pins=[]
        for x,tag in cs:
            p=b.P(tag,net)
            if net=="gnd":
                nd=b.node("Metal-2-Pin",x,LANE[net]); b.arc("Metal-2",p,nd)
                r=seg(x,ys,x,LANE[net]); g.mark(0,r,nid); b.add("Metal-2",[r],net)
            else:
                ct=b.node("Metal-2-Metal-3-Con",x,ys-5); b.arc("Metal-2",p,ct)
                nd=b.node("Metal-2-Metal-3-Con",x,LANE[net]); b.arc("Metal-3",ct,nd)
                for lay,r in ((0,seg(x,ys,x,ys-5)),(1,seg(x,ys-5,x,LANE[net]))): g.mark(lay,r,nid)
                b.add("Metal-3",[seg(x,ys-5,x,LANE[net])],net)
            pins.append((x,nd)); tr.nodes[('V' if net=="vdd" else 0,x,LANE[net])]=nd
        # integer extra pins on the lane
        ex=[]; x0=math.ceil(cs[0][0]); 
        xx=x0
        while xx<=cs[-1][0]:
            if all(abs(xx-q[0])>=6 for q in pins): ex.append(xx)
            xx+=8
        for xx in ex:
            nd=b.node("Metal-2-Pin",xx,LANE[net]); pins.append((xx,nd)); tr.nodes[(0,xx,LANE[net])]=nd; tr.sig.add((0,xx,LANE[net]))
        tct=b.node("Metal-2-Metal-3-Con",TX[net],LANE[net]); pins.append((TX[net],tct)); junc[net].append((LANE[net],tct))
        pins.sort(key=lambda a:a[0])
        for (x1,n1),(x2,n2) in zip(pins,pins[1:]):
            b.arc("Metal-2",n1,n2); r=seg(x1,LANE[net],x2,LANE[net]); g.mark(0,r,nid); b.add("Metal-2",[r],net)
        for x,nd in pins: tr.sig.add((0,x,LANE[net]))
        # other groups: chain along y
        for (n2,y),l in sorted(groups.items()):
            if n2!=net or l[0][1].startswith("C1S1"): continue
            l.sort(); pn=[(x,b.P(t,net)) for x,t in l]
            xs=[x for x,_ in l]
            ex=[]; xx=math.ceil(xs[0])
            while xx<=xs[-1]:
                if all(abs(xx-q)>=6 for q in xs): ex.append(xx)
                xx+=8
            for xx in ex:
                nd=b.node("Metal-2-Pin",xx,y); pn.append((xx,nd)); tr.nodes[(0,xx,y)]=nd; tr.sig.add((0,xx,y))
            tct=b.node("Metal-2-Metal-3-Con",TX[net],y); pn.append((TX[net],tct)); junc[net].append((y,tct))
            pn.sort(key=lambda a:a[0])
            for (x1,n1),(x2,n2_) in zip(pn,pn[1:]):
                b.arc("Metal-2",n1,n2_); r=seg(x1,y,x2,y); g.mark(0,r,nid); b.add("Metal-2",[r],net)
        jl=sorted(junc[net],key=lambda a:a[0])
        for (y1,a),(y2,bn) in zip(jl,jl[1:]):
            b.arc("Metal-3",a,bn); r=seg(TX[net],y1,TX[net],y2); g.mark(1,r,nid); b.add("Metal-3",[r],net)
        for y,nd in jl: g.mark(0,pad(TX[net],y),nid); g.mark(1,pad(TX[net],y),nid)
        c.junc=getattr(c,"junc",{}); c.junc[net]=jl

_LC={}
def term_cands(c,inst,sp,K=10):
    kind=c.inst[inst]; orient="RRR" if kind=="C1S1" else ""
    key=(kind,sp)
    if key not in _LC: _LC[key]=local_cands(kind,sp,orient)
    b=c.b; oc=[p for p in c.pl if p[0]==inst][0]; ox,oy=oc[2],oc[3]
    net=c.name[c.drv[(inst,sp)]]
    out=[]; seen=set()
    others=lambda L,r:[s for s in b.sh[L] if s[4][0]!=inst and s[0]<r[2]+8 and s[2]>r[0]-8 and s[1]<r[3]+8 and s[3]>r[1]-8] if False else None
    for lc in _LC[key]:
        cd=shift(lc,ox,oy)
        e2=cd["e2"]
        if e2 in seen: continue
        ok=True
        for L,rects in (("Metal-1",cd["r1"]),("Metal-2",cd["r2"])):
            if not rects: continue
            for r in rects:
                nb=[s for s in b.sh[L] if s[4][0]!=inst and s[0]<r[2]+5 and s[2]>r[0]-5 and s[1]<r[3]+5 and s[3]>r[1]-5]
                if not ok_local(nb,net,b,[r]): ok=False;break
            if not ok: break
        if not ok: continue
        cd["tag"]=inst; cd["sp"]=sp
        seen.add(e2); out.append(cd)
        if len(out)>=K: break
    return out
def commit_cand(c,tree,cd,net_id):
    b=c.b; net=tree.name
    ct=commit_escape(b,cd["tag"],cd["pn"],net,cd)
    b.add("Metal-3",[pad(*cd["e2"])],net)
    tree.nodes[('V',)+tuple(cd["e2"])]=ct
    for lay in (0,1): c.grid.mark(lay,pad(*cd["e2"]),net_id)
    for r in cd["r2"]: c.grid.mark(0,r,net_id)
    tree.sig.add((0,)+tuple(cd["e2"])); tree.sig.add((1,)+tuple(cd["e2"]))
def route_net(c,i,terms,pin=None):
    """terms: list of (inst,schport); pin: optional fixed M3 pin (x,y,name,dir)"""
    net=c.name[i]; nid=c.ids[net]; b=c.b
    tree=c.trees.get(net) or Tree(net)
    c.trees[net]=tree
    cands=[term_cands(c,t[0],t[1]) for t in terms]
    if any(not x for x in cands): print("NO CANDS",net,[terms[k] for k,x in enumerate(cands) if not x]); return False
    items=[("t",k) for k in range(len(terms))]
    pending=list(range(len(terms)))
    pinnode=None
    if pin:
        px,py,nm,dr=pin
        pinnode=b.node("Metal-3-Pin",px,py); tree.nodes[(1,px,py)]=pinnode; tree.sig.add((1,px,py))
        b.exports.append(f"E{nm}||D5G2;|{pinnode[0]}||{dr}")
        c.grid.mark(1,pad(px,py),nid)
    committed=set()
    def srcs(cs): 
        d={}
        for cd in cs:
            for l in (0,1): d[(l,cd["e2"][0],cd["e2"][1])]=min(d.get((l,cd["e2"][0],cd["e2"][1]),1e9),cd["cost"])
        return d
    def find(cs,pt): 
        r=[cd for cd in cs if cd["e2"]==(pt[1],pt[2])]
        if not r: print("DBG",pt,[cd["e2"] for cd in cs][:5]); raise SystemExit
        return r[0]
    is_pwr=net in ("vdd","gnd")
    # first connection
    if is_pwr or pin: base_targets=set(tree.sig)
    else: base_targets=None
    order=sorted(range(len(terms)),key=lambda k:cands[k][0]["e2"][0])
    first=True
    for k in order:
        if base_targets is None and first:
            first=False
            # pair with nearest other terminal
            others=[m for m in order if m!=k]
            if not others:
                return True
            m=others[0]
            tg=set((l,cd["e2"][0],cd["e2"][1]) for cd in cands[m] for l in (0,1))
            r=c.grid.route(srcs(cands[k]),tg,nid)
            if not r: print("FAIL pair",net,terms[k],terms[m]); return False
            cost,path=r
            cs=find(cands[k],path[0]); ce=find(cands[m],path[-1])
            commit_cand(c,tree,cs,nid); commit_cand(c,tree,ce,nid); committed|={k,m}
            emit_path(c,tree,path,nid); continue
        if k in committed: continue
        if base_targets is None: tg=set(tree.sig)
        else: tg=set(tree.sig)
        r=c.grid.route(srcs(cands[k]),tg,nid)
        if not r: print("FAIL",net,terms[k]); return False
        cost,path=r
        cs=find(cands[k],path[0]); commit_cand(c,tree,cs,nid); committed.add(k)
        emit_path(c,tree,path,nid)
    return True

def write_lib(c,out):
    src=open("/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib").read().split("\n")
    head=[];cells={};cur=None
    for l in src:
        if l.startswith("# Cell "): cur=l[7:]; cells[cur]=[l]; continue
        if cur is None: head.append(l)
        else:
            cells[cur].append(l)
            if l=="X": cur=None
    txt="\n".join(head).replace("Hcsm_8bit","Hcsm_new")
    keep=[]
    for nm in ("csm_8bit;1{ic}","csm_8bit;1{sch}"):
        keep.append("\n".join(cells[nm]).replace("csm_8bit","csm_new"))
    lay=["# Cell csm_new;1{lay}","Ccsm_new;1{lay}||mocmos|1790000000000|1790000000000|"]
    for (tag,kind,ox,oy,orient) in c.pl:
        proto={"C1S1":"carrysumcombo:C1S1","AND2":"and2:AND2","NAND2":"nand2:NAND2","INV":"inverter:inverter"}[kind]
        lay.append(f"I{proto};1{{lay}}|{tag}||{fnum(ox)}|{fnum(oy)}|{orient}||D5G4;")
    lay.append("Ngeneric:Facet-Center|art@0||0|0||||AV")
    lay+=c.b.lines+c.b.exports+["X"]
    open(out,"w").write(txt+"\n"+keep[0]+"\n\n"+"\n".join(lay)+"\n\n"+keep[1]+"\n")
def main():
    t0=time.time(); c=setup(); b=c.b
    build_rails(c); print("rails",round(time.time()-t0,1))
    yT=c.info["yN"]+28+50; yB=c.info["yI"]-36-40
    pins={}
    k=0
    for i,n in enumerate(c.nets):
        for e in n["exp"]:
            if e[0] in "AB": idx=int(e[1:])+(0 if e[0]=="A" else 8); pins[i]=(100+14*idx,yT,e,"I")
            else: pins[i]=(100+14*int(e[1:]),yB,e,"O")
    def hp(i):
        xs=[b.ports[(t[0],PORTS[c.inst[t[0]]][t[1]][0])][0] for t in c.nets[i]["terms"]]
        return (max(xs)-min(xs)) if xs else 0
    todo=[i for i,n in enumerate(c.nets) if n["terms"]]
    todo.sort(key=lambda i:(0 if c.nets[i]["pwr"] else 1,-hp(i)))
    fails=[]
    for i in todo:
        n=c.nets[i]
        t1=time.time(); ok=route_net(c,i,n["terms"],pins.get(i)); print(c.name[i],len(n['terms']),ok,round(time.time()-t1,1),flush=True)
        if not ok: fails.append(c.name[i])
    print("routed",len(todo)-len(fails),"of",len(todo),"fails",fails[:20],round(time.time()-t0,1))
    os.makedirs("w3",exist_ok=True)
    write_lib(c,"w3/csm_new.jelib")
if __name__=="__main__": main()
