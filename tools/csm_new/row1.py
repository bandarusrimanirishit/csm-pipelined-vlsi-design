import sys,time,json,os
from router import *
from emit import replace_cell
LIB="/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib"
lib=open(LIB).read()
L=lib.split("\n"); i=[k for k,l in enumerate(L) if l.startswith("Ccsm_row1;1{lay}|")][0]; j=i+1
while L[j]!="X": j+=1
body=[l for l in L[i+1:j] if l[0]=="I" or l.startswith("Ngeneric")]
insts=[]
for l in body:
    if l[0]=="I":
        p=l.split("|"); kind={"and2:AND2":"AND2","carrysumcombo:C1S1":"C1S1","nand2:NAND2":"NAND2"}[p[0][1:].split(";")[0]]
        insts.append((p[1],kind,float(p[3]),float(p[4]),p[5]))
b=Board(insts)
AND=[f"AND2@{k}" for k in range(7)]; CS=[f"C1S1@{k}" for k in range(8)]; NAND="NAND2@0"
left=AND+[NAND]; right=CS
for t in left+right:
    b.name_comp(t,"vdd","vdd"); b.name_comp(t,"gnd","gnd")
for t in AND+[NAND]: b.name_comp(t,"B","B1")
for t in CS:
    for pn in ("Cin","Cin_1","Cin_2"): b.name_comp(t,pn,"gnd")
for pn in ("A","A_1","A_2"): b.name_comp("C1S1@7",pn,"vdd")
pair=[(f"AND2@{6-t}","Z",f"C1S1@{t}") for t in range(7)]+[(NAND,"X","C1S1@7")]
for k,(a,pa,c) in enumerate(pair): b.name_comp(a,pa,f"pair{k}"); b.name_comp(c,"B",f"pair{k}")
def rail_groups(tags,net):
    g={}
    for t in tags:
        x,y,k,c=b.ports[(t,net)]; g.setdefault(y,[]).append((x,t))
    return g
def do_rails(side,tags,T,net,jun):
    for y,lst in rail_groups(tags,net).items():
        lst.sort(key=lambda a:a[0],reverse=(side=="L"))   # nearest to the trunk last
        # nearest to trunk = smallest x for L => sort descending so last is smallest
        for (x1,t1),(x2,t2) in zip(lst,lst[1:]): b.arc("Metal-2",b.P(t1,net),b.P(t2,net))
        xn,tn=lst[-1]
        r=seg(xn,y,T,y)
        if not b.clear("Metal-2",[r,pad(T,y)],net,notch=False): print("RAIL STUB BLOCKED",net,tn,y,xn,b.why("Metal-2",[r,pad(T,y)],net)[:3])
        ct=b.node("Metal-2-Metal-3-Con",T,y); b.arc("Metal-2",b.P(tn,net),ct)
        b.add("Metal-2",[r,pad(T,y)],net); jun.append((y,ct))
GL,VL,GR,VR=-60.0,-72.0,300.0,312.0
YT=float(os.environ.get("YT","262")); YB=float(os.environ.get("YB","-262"))
jun={("gnd","L"):[],("gnd","R"):[],("vdd","L"):[],("vdd","R"):[]}
do_rails("L",left,GL,"gnd",jun[("gnd","L")]); do_rails("L",left,VL,"vdd",jun[("vdd","L")])
do_rails("R",right,GR,"gnd",jun[("gnd","R")]); do_rails("R",right,VR,"vdd",jun[("vdd","R")])
trunkx={("gnd","L"):GL,("vdd","L"):VL,("gnd","R"):GR,("vdd","R"):VR}
for (net,side),T in trunkx.items():
    # trunk M3 line must exist on the board so later shapes keep clear
    ys=[y for y,_ in jun[(net,side)]]
    b.add("Metal-3",[seg(T,min(ys+[YT,YB]) if False else min(ys),T,max(ys))],net)
    # extend trunks to the join tracks
    b.add("Metal-3",[seg(T,YB,T,YT)],net)
# ---- signal nets
def to_trunk(net,term,T,maxL=45,K=400):
    cs=[]
    for pn in ([term[1]] if isinstance(term[1],str) else term[1]):
        for c in escapes(b,term[0],pn,net,maxL=maxL): c["pn"]=pn; cs.append(c)
    cs.sort(key=lambda c:c["cost"])
    for c in cs[:4000]:
        e=c["e2"]
        if not b.clear("Metal-3",[pad(*e)],net): continue
        m4=[pad(*e),seg(e[0],e[1],T,e[1])]
        if not b.clear("Metal-4",m4,net): continue
        ct=commit_escape(b,term[0],c['pn'],net,c); b.add("Metal-3",[pad(*e)],net)
        c4=b.node("Metal-3-Metal-4-Con",*e); b.arc("Metal-3",ct,c4)
        t4=b.node("Metal-3-Metal-4-Con",T,e[1]); b.arc("Metal-4",c4,t4)
        b.add("Metal-4",m4,net)
        return (e[1],t4)
    print("NO TRUNK ROUTE",net,term); return None
extra={("gnd","R"):[]}
for t in CS:
    r=to_trunk("gnd",(t,["Cin_2","Cin_1","Cin"]),GR)
    if r: jun[("gnd","R")].append(r)
r=to_trunk("vdd",("C1S1@7",["A","A_1","A_2"]),VR)
if r: jun[("vdd","R")].append(r)
# ---- B1 bus: M3 spine
btags=AND+[NAND]
best=None
XLO,XHI=float(os.environ.get("BXLO","-58")),float(os.environ.get("BXHI","40"))
for xc in [x/2 for x in range(int(XLO*2),int(XHI*2))]:
    sel={}; okk=True
    for t in btags:
        v=escapes(b,t,"B","B1",maxL=45,xcol=xc)
        v=[c for c in v if b.clear("Metal-3",[pad(*c["e2"])],"B1")]
        if not v: okk=False;break
        sel[t]=v[0]
    if okk:
        ys=[c["e2"][1] for c in sel.values()]
        if not b.clear("Metal-3",[seg(xc,min(ys)-8,xc,max(ys))],"B1"): continue
        cost=sum(c["cost"] for c in sel.values())
        if best is None or cost<best[0]: best=(cost,xc)
print("B spine",best)
cost,xc=best; js=[]
for t in btags:
    c=escapes(b,t,"B","B1",maxL=45,xcol=xc); c=[c_ for c_ in c if b.clear("Metal-3",[pad(*c_["e2"])],"B1")][0]
    ct=commit_escape(b,t,"B","B1",c); b.add("Metal-3",[pad(*c["e2"])],"B1"); js.append((c["e2"][1],ct))
js.sort(key=lambda a:a[0])
for (y1,c1),(y2,c2) in zip(js,js[1:]): b.arc("Metal-3",c1,c2)
b.add("Metal-3",[seg(xc,js[0][0],xc,js[-1][0])],"B1")
bpin=b.node("Metal-3-Pin",xc,js[0][0]-8); b.arc("Metal-3",js[0][1],bpin)
b.add("Metal-3",[seg(xc,js[0][0]-8,xc,js[0][0])],"B1")
b.exports.append(f"EB1||D5G2;|{bpin[0]}||I")
# ---- pair nets
for k,(a,pa,c) in enumerate(pair):
    r=connect2(b,f"pair{k}",(a,pa),(c,"B"))
    if r is None:
        # try the other B copies of the C1S1
        for alt in ("B_1","B_2"):
            b.name_comp(c,alt,f"pair{k}")
            r=connect2(b,f"pair{k}",(a,pa),(c,alt))
            if r is not None: break
    print("pair",k,a,c,r)
