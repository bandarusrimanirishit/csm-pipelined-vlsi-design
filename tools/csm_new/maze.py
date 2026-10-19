import heapq, math
import numpy as np
INFL=5.5
class Grid:
    def __init__(self,x0,y0,x1,y1):
        self.x0,self.y0=int(math.floor(x0)),int(math.floor(y0)); self.W=int(x1-x0)+2; self.H=int(y1-y0)+2
        self.blk=[np.zeros((self.W,self.H),np.uint16) for _ in range(2)]
    def ix(self,x): return int(round(x))-self.x0
    def iy(self,y): return int(round(y))-self.y0
    def mark(self,layer,rect,owner,infl=INFL):
        x0,y0,x1,y1=rect
        a=int(math.floor(x0-infl))+1-self.x0; b=int(math.ceil(x1+infl))-1-self.x0
        c=int(math.floor(y0-infl))+1-self.y0; d=int(math.ceil(y1+infl))-1-self.y0
        a=max(a,0); c=max(c,0); b=min(b,self.W-1); d=min(d,self.H-1)
        if a>b or c>d: return
        sub=self.blk[layer][a:b+1,c:d+1]
        m0=(sub==0); mo=(sub!=0)&(sub!=owner)
        sub[m0]=owner; sub[mo]=1
    def free(self,layer,ix,iy,net):
        if ix<0 or iy<0 or ix>=self.W or iy>=self.H: return False
        v=self.blk[layer][ix,iy]; return v==0 or v==net
    def route(self,sources,targets,net,margin=60,viacost=6.0,turn=1.0,maxexp=400_000):
        """sources: {(layer,x,y):cost}; targets: set of (layer,x,y).  returns (cost,path) or None"""
        S={(l,self.ix(x),self.iy(y)):c for (l,x,y),c in sources.items()}
        T={(l,self.ix(x),self.iy(y)) for (l,x,y) in targets}
        xs=[k[1] for k in list(S)+list(T)]; ys=[k[2] for k in list(S)+list(T)]
        for mg in (margin,margin*4):
            lo_x=max(min(xs)-mg,0); hi_x=min(max(xs)+mg,self.W-1); lo_y=max(min(ys)-mg,0); hi_y=min(max(ys)+mg,self.H-1)
            r=self._search(S,T,net,lo_x,hi_x,lo_y,hi_y,viacost,turn,maxexp)
            if r: return r
        return None
    def _search(self,S,T,net,lo_x,hi_x,lo_y,hi_y,viacost,turn,maxexp):
        tx0=min(k[1] for k in T); tx1=max(k[1] for k in T); ty0=min(k[2] for k in T); ty1=max(k[2] for k in T)
        def h(x,y): return max(tx0-x,0,x-tx1)+max(ty0-y,0,y-ty1)
        heap=[]; best={}; prev={}
        cnt=0
        for k,c in S.items():
            heapq.heappush(heap,(c+h(k[1],k[2]),c,cnt,(k,0))); cnt+=1; best[(k,0)]=c; prev[(k,0)]=None
        blk=self.blk; exp=0
        while heap:
            f,g,_,st=heapq.heappop(heap)
            if best.get(st,1e18)<g: continue
            (l,x,y),d=st
            if (l,x,y) in T: return g,self._path(prev,st)
            exp+=1
            if exp>maxexp: return None
            # moves: d = last direction (0 none,1 horiz,2 vert)
            for (dx,dy,nd) in ((1,0,1),(-1,0,1),(0,1,2),(0,-1,2)):
                nx,ny=x+dx,y+dy
                if nx<lo_x or nx>hi_x or ny<lo_y or ny>hi_y: continue
                v=blk[l][nx,ny]
                if v!=0 and v!=net: continue
                c=1.0
                if (l==0 and nd==2) or (l==1 and nd==1): c+=0.6      # preferred: M2 horizontal, M3 vertical
                if d and d!=nd: c+=turn
                ng=g+c; ns=((l,nx,ny),nd)
                if ng<best.get(ns,1e18):
                    best[ns]=ng; prev[ns]=st; heapq.heappush(heap,(ng+h(nx,ny),ng,cnt,ns)); cnt+=1
            ol=1-l; v=blk[ol][x,y]
            if v==0 or v==net:
                ns=((ol,x,y),0); ng=g+viacost
                if ng<best.get(ns,1e18):
                    best[ns]=ng; prev[ns]=st; heapq.heappush(heap,(ng+h(x,y),ng,cnt,ns)); cnt+=1
        return None
    def _path(self,prev,st):
        out=[]
        while st is not None:
            (l,x,y),d=st; out.append((l,x+self.x0,y+self.y0)); st=prev[st]
        out.reverse()
        # drop duplicates
        res=[out[0]]
        for p in out[1:]:
            if p!=res[-1]: res.append(p)
        return res
