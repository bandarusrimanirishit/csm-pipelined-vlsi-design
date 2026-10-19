import re,sys
def rects_from_xml(path,layer):
    txt=open(path).read()
    out=[]
    for m in re.finditer(r'<MessageLog message="Notch \(layer \''+layer+r'\'\)[^>]*>(.*?)</MessageLog>',txt,re.S):
        pts=re.findall(r'p1="\(([-\d.]+),([-\d.]+)\)" p2="\(([-\d.]+),([-\d.]+)\)"',m.group(1))
        lines=[tuple(map(float,p)) for p in pts]
        if len(lines)==8:
            R=[]
            for k in (0,4):
                xs=[v for l in lines[k:k+4] for v in (l[0],l[2])]; ys=[v for l in lines[k:k+4] for v in (l[1],l[3])]
                R.append((min(xs),min(ys),max(xs),max(ys)))
            out.append(R)
    return out
def fills(rects):
    res=[]
    for A,B in rects:
        if A[3]<=B[1]: lo,hi=A,B
        elif B[3]<=A[1]: lo,hi=B,A
        else: print("unhandled",A,B); continue
        x0=max(lo[0],hi[0]); x1=min(lo[2],hi[2])
        res.append(((x0+x1)/2,lo[3]-1,hi[1]+1,x1-x0))
    return res
def well_arcs(path,layer="N-Well"):
    rs=rects_from_xml(path,layer); groups={}
    for A,B in rs:
        lo,hi=(A,B) if A[3]<=B[1] else (B,A)
        k=(lo[3],hi[1]); x0=max(lo[0],hi[0]); x1=min(lo[2],hi[2])
        g=groups.setdefault(k,[1e9,-1e9]); g[0]=min(g[0],x0); g[1]=max(g[1],x1)
    return [(x0,x1,(k[0]+k[1])/2,k[1]-k[0]) for k,(x0,x1) in sorted(groups.items())]
