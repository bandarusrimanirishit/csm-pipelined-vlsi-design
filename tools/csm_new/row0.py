import sys,time
from router import *
insts=[("AND2@0","AND2",-82.5,-110,""),("AND2@1","AND2",-78.5,-47,"Y"),("AND2@2","AND2",-73.5,8,""),("AND2@3","AND2",-69.5,71,"Y"),
("AND2@4","AND2",-64.5,126,""),("AND2@5","AND2",-60.5,189,"Y"),("AND2@6","AND2",-54,244,""),("NAND2@5","NAND2",-47,-167,"Y")]
b=Board(insts)
tags=[t for t,*_ in insts]
for t in tags:
    b.name_comp(t,"vdd","vdd"); b.name_comp(t,"gnd","gnd"); b.name_comp(t,"B","B0")
def rails(b,tags,GT,VT,left=True):
    """chain ports on same y, stub to M3 trunk (x=GT for gnd, VT for vdd), return trunk junction lists"""
    jun={"gnd":[],"vdd":[]}
    for net,T in (("gnd",GT),("vdd",VT)):
        ports=[(b.ports[(t,net)][1],b.ports[(t,net)][0],t) for t in tags]
        ports.sort()
        groups={}
        for y,x,t in ports: groups.setdefault(y,[]).append((x,t))
        for y,lst in groups.items():
            lst.sort(reverse=left is False)   # nearest to trunk last
            lst.sort(key=lambda a:-a[0]) if left else lst.sort(key=lambda a:a[0])
            # chain from the port farthest from trunk to nearest, then stub
            for (x1,t1),(x2,t2) in zip(lst,lst[1:]): b.arc("Metal-2",b.P(t1,net),b.P(t2,net))
            xn,tn=lst[-1]
            ct=b.node("Metal-2-Metal-3-Con",T,y)
            b.arc("Metal-2",b.P(tn,net),ct)
            b.add("Metal-2",[seg(xn,y,T,y)],net); b.add("Metal-2",[pad(T,y)],net)
            jun[net].append((y,ct))
    return jun
def trunk(b,net,T,jun,exp=None):
    jun=sorted(jun,key=lambda a:a[0])
    if exp is not None: pass
    for (y1,c1),(y2,c2) in zip(jun,jun[1:]):
        b.arc("Metal-3",c1,c2)
    b.add("Metal-3",[seg(T,jun[0][0],T,jun[-1][0])],net)
if __name__=="__main__":
    GT,VT=-150.0,-162.0
    jun=rails(b,tags,GT,VT)
    for net,T in (("gnd",GT),("vdd",VT)):
        trunk(b,net,T,jun[net])
        y,ct=sorted(jun[net])[0]
        pin=b.node("Metal-3-Pin",T,y-8)      # export pin below the lowest junction
        b.arc("Metal-3",ct,pin); b.exports.append(f"E{net}||D5G2;|{pin[0]}||{'G' if net=='gnd' else 'P'}")
    # B bus
    t0=time.time()
    cand={t:escapes(b,t,"B","B0",maxL=45) for t in tags}
    print("escape time",time.time()-t0,{t:len(v) for t,v in cand.items()})
    xs=None
    for t,v in cand.items():
        s={c["e2"][0] for c in v}; xs=s if xs is None else xs&s
    print("common x",sorted(xs)[:40])
    best=None
    for xc in [x/2 for x in range(-330,-60)]:
        ok_all=True; sel={}
        for t in tags:
            v=escapes(b,t,"B","B0",maxL=45,xcol=xc)
            if not v: ok_all=False;break
            sel[t]=v[0]
        if ok_all:
            cost=sum(c["cost"] for c in sel.values())
            if best is None or cost<best[0]: best=(cost,xc,sel); print("xc",xc,cost)
    print("best",best[:2])
    cost,xc,_=best
    sel={}
    for t in tags:
        v=escapes(b,t,"B","B0",maxL=45,xcol=xc)
        c=v[0]; sel[t]=c
        ct=commit_escape(b,t,"B","B0",c)
        b.add("Metal-3",[pad(*c["e2"])],"B0")
        sel[t]=(ct,c["e2"])
    js=sorted([(v[1][1],v[0]) for v in sel.values()])
    trunk(b,"B0",xc,js)
    pin=b.node("Metal-3-Pin",xc,js[0][0]-8); b.arc("Metal-3",js[0][1],pin)
    b.exports.append(f"EB0||D5G2;|{pin[0]}||I")
    amap={"AND2@6":0,"AND2@0":1,"AND2@1":2,"AND2@2":3,"AND2@3":4,"AND2@4":5,"AND2@5":6,"NAND2@5":7}
    zmap={"AND2@6":"Z0","AND2@0":"P10","AND2@1":"P20","AND2@2":"P30","AND2@3":"P40","AND2@4":"P50","AND2@5":"P60","NAND2@5":"P70"}
    for t,k in amap.items():
        b.exports.append(f"EA{k}||D5G2;|{t}|A|I")
        b.exports.append(f"E{zmap[t]}||D5G2;|{t}|{'X' if t.startswith('NAND') else 'Z'}|O")
    lib=open("/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib").read()
    L=lib.split("\n"); i=[k for k,l in enumerate(L) if l.startswith("Ccsm_row0;1{lay}|")][0]
    j=i+1
    while L[j]!="X": j+=1
    body=[l for l in L[i+1:j] if l[0]=="I" or l.startswith("Ngeneric")]
    from emit import replace_cell
    new=replace_cell(lib,"Ccsm_row0;1{lay}",body+b.lines+b.exports)
    open("w/csm_8bit.jelib","w").write(new)
    print("written",len(b.lines),len(b.exports))
    import wellfix,os,json
    arcs=json.load(open("wells0.json")) if os.path.exists("wells0.json") else []
    for (x0,x1,yc) in arcs:
        h=6
        a=b.node("N-Well-Pin",x0+h,yc); c=b.node("N-Well-Pin",x1-h,yc)
        b.arc("N-Well",a,c,"10")
    new=replace_cell(lib,"Ccsm_row0;1{lay}",body+b.lines+b.exports)
    open("w/csm_8bit.jelib","w").write(new)
