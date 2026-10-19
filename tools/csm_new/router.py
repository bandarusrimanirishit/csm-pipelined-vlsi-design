import sys, math, itertools
from geom import get, place
def fnum(v):
    v=float(v); return str(int(v)) if v.is_integer() else repr(v)
S=3.5      # clearance required from foreign shapes (rule 3 + margin)
def gap(a,b):
    dx=max(a[0]-b[2],b[0]-a[2],0); dy=max(a[1]-b[3],b[1]-a[3],0); return (dx*dx+dy*dy)**.5
def pad(x,y,s=4): return (x-s/2,y-s/2,x+s/2,y+s/2)
def seg(x0,y0,x1,y1,w=4): return (min(x0,x1)-w/2,min(y0,y1)-w/2,max(x0,x1)+w/2,max(y0,y1)+w/2)
class Board:
    def __init__(self,insts):
        self.sh={"Metal-1":[],"Metal-2":[],"Metal-3":[],"Metal-4":[]}
        self.ports={}      # (tag,port)->(x,y,kind,comp)
        self.kind={}
        self.lines=[]; self.ids=0; self.exports=[]
        self.netname={}    # (tag,root)->logical
        for tag,kind,ox,oy,orient in insts:
            sh,p=get(kind); s,pp=place(sh,p,ox,oy,orient,tag)
            for L,rs in s.items(): self.sh[L]+= [list(r) for r in rs]
            for k,v in pp.items(): self.ports[(tag,k)]=v
            self.kind[tag]=kind
        self.inst=insts
    def name_comp(self,tag,port,net):
        self.netname[self.ports[(tag,port)][3]]=net
    def lnet(self,comp): return self.netname.get(comp,comp)
    def net_of_shape(self,r): return self.lnet(r[4])
    def why(self,L,rects,net):
        out=[]
        for r in rects:
            for s in self.sh[L]:
                g=gap(r,s)
                sn=self.lnet(s[4]) if not isinstance(s[4],str) else s[4]
                if (sn==net and 0<g<3) or (sn!=net and g<S): out.append((round(g,2),[round(v,1) for v in s[:4]],sn))
        return out
    def clear(self,L,rects,net,notch=True):
        for r in rects:
            for s in self.sh[L]:
                g=gap(r,s)
                if g>=S+8: continue
                sn=self.lnet(s[4]) if not isinstance(s[4],str) else s[4]
                if sn==net:
                    if notch and isinstance(s[4],str) and 0<g<3: return False
                elif g<S: return False
        return True
    def add(self,L,rects,net):
        for r in rects: self.sh[L].append([r[0],r[1],r[2],r[3],net])
    # ---- element emitters
    def node(self,proto,x,y):
        self.ids+=1; nm=f"{'contact' if 'Con' in proto else 'pin'}@{self.ids+900}"
        self.lines.append(f"N{proto}|{nm}||{fnum(x)}|{fnum(y)}||||"); return (nm,"",x,y)
    def arc(self,layer,a,b,w="1"):
        (an,ap,ax,ay),(bn,bp,bx,by)=a,b
        assert ax==bx or ay==by,(layer,a,b)
        ang=0 if ax>bx else 1800 if ax<bx else 900 if ay>by else 2700
        ww="" if (ax==bx and ay==by) else w
        self.ids+=1
        self.lines.append(f"A{layer}|net@{self.ids+900}||{ww}|S{ang}|{an}|{ap}|{fnum(ax)}|{fnum(ay)}|{bn}|{bp}|{fnum(bx)}|{fnum(by)}")
    def P(self,tag,port):
        x,y,k,c=self.ports[(tag,port)]; return (tag,port,x,y)

DIRS=((1,0),(-1,0),(0,1),(0,-1))
def near(board,L,x,y,R):
    return [s for s in board.sh[L] if s[0]<x+R and s[2]>x-R and s[1]<y+R and s[3]>y-R]
def ok_local(shapes,net,board,rects):
    for r in rects:
        for s in shapes:
            g=gap(r,s)
            if g>=S+1: continue
            sn=s[4] if isinstance(s[4],str) else board.lnet(s[4])
            if sn==net:
                if isinstance(s[4],str) and 0<g<3: return False
            elif g<S: return False
    return True
def escapes(board,tag,port,net,maxL=60,xcol=None,step=1,third=True,frac=False):
    """candidate ways to reach an M2-M3 contact.  yields dicts sorted by cost"""
    px,py,kind,comp=board.ports[(tag,port)]
    R=maxL*2+20
    m1=near(board,"Metal-1",px,py,R); m2=near(board,"Metal-2",px,py,R)
    res=[]
    if kind=="M1":
        o1=[(dx*L,dy*L,L) for (dx,dy) in DIRS for L in [k*step for k in range(0,int(40/step)+1)] if not (L==0 and (dx,dy)!=DIRS[0])]
    else: o1=[(0,0,0)]
    for (ox,oy,L1) in o1:
        e1=(px+ox,py+oy)
        if kind=="M1":
            r1=[pad(*e1)]+([seg(px,py,e1[0],e1[1])] if L1 else [])
            if not ok_local(m1,net,board,r1): continue
        for (dx,dy) in DIRS:
            if xcol is not None and dx!=0:
                L2s=[(xcol-e1[0])*dx]
                if L2s[0]<0 or L2s[0]>maxL: continue
            elif xcol is not None and e1[0]!=xcol: continue
            else: L2s=[k*step for k in range(0,int(maxL/step)+1)]
            for L2 in L2s:
                if L2==0 and (dx,dy)!=DIRS[0]: continue
                if kind!="M2" and 4<L2<7 and kind=="M1": continue
                e2=(e1[0]+dx*L2,e1[1]+dy*L2)
                r2=[pad(*e2)]
                if kind=="M1": r2.append(pad(*e1))
                if L2:
                    r2.append(seg(e1[0],e1[1],e2[0],e2[1]))
                if kind=="M1" and L1==0 and False: pass
                if not ok_local(m2,net,board,r2): continue
                res.append({"port":(px,py),"kind":kind,"e1":e1 if kind=="M1" else None,"e2":e2,"cost":L1+L2,"r1":r1 if kind=="M1" else [],"r2":r2})
    res.sort(key=lambda c:c["cost"])
    return res
def commit_escape(board,tag,port,net,c):
    """emit M1 arc / con / M2 arc / M2-M3 con; returns the M2-M3 contact ref"""
    p=board.P(tag,port); kind=c["kind"]
    if kind=="M1":
        e1=c["e1"]; ct=board.node("Metal-1-Metal-2-Con",*e1)
        if e1!=c["port"]: board.arc("Metal-1",p,ct)
        else: board.arc("Metal-1",p,ct)   # zero-length
        board.add("Metal-1",c["r1"],net); cur=ct
    else: cur=p
    e2=c["e2"]
    ct2=board.node("Metal-2-Metal-3-Con",*e2)
    board.arc("Metal-2",cur,ct2)
    board.add("Metal-2",c["r2"],net)
    return ct2

def m3_route(board,a,b,net):
    """M3 connection between pad centers a,b: straight or L (two variants). returns list of point lists or None"""
    (ax,ay),(bx,by)=a,b
    opts=[]
    if ax==bx or ay==by: opts.append([a,b])
    else:
        opts.append([a,(ax,by),b]); opts.append([a,(bx,ay),b])
    for pts in opts:
        rects=[seg(*pts[i],*pts[i+1]) for i in range(len(pts)-1)]
        if board.clear("Metal-3",rects,net): return pts
    return None
def emit_m3(board,cta,ctb,pts,net):
    prev=cta
    for p in pts[1:-1]:
        pin=board.node("Metal-3-Pin",*p); board.arc("Metal-3",prev,pin); prev=pin
    board.arc("Metal-3",prev,ctb)
    board.add("Metal-3",[seg(*pts[i],*pts[i+1]) for i in range(len(pts)-1)],net)
def connect2(board,net,ta,tb,K=80,maxL=40):
    ca=escapes(board,ta[0],ta[1],net,maxL=maxL); cb=escapes(board,tb[0],tb[1],net,maxL=maxL)
    def top(c):
        seen=set(); out=[]
        for x in c:
            if x["e2"] in seen: continue
            seen.add(x["e2"]); out.append(x)
            if len(out)>=K: break
        return out
    ca,cb=top(ca),top(cb)
    best=None
    for x in ca:
        for y in cb:
            e,f=x["e2"],y["e2"]
            base=x["cost"]+y["cost"]+abs(e[0]-f[0])+abs(e[1]-f[1])
            if best and base>=best[0]: continue
            if math.hypot(e[0]-f[0],e[1]-f[1])<7 and e!=f: continue
            if e==f: continue
            pts=m3_route(board,e,f,net)
            if pts is None: continue
            # pads must clear each other (same net: touching/overlap ok)
            best=(base,x,y,pts)
    if best is None: return None
    _,x,y,pts=best
    cta=commit_escape(board,ta[0],ta[1],net,x); board.add("Metal-3",[pad(*x["e2"])],net)
    ctb=commit_escape(board,tb[0],tb[1],net,y); board.add("Metal-3",[pad(*y["e2"])],net)
    emit_m3(board,cta,ctb,pts,net)
    return best[0]
