import re
def notch_boxes(path):
    txt=open(path).read(); out=[]
    for m in re.finditer(r'<MessageLog message="Notch \(layer \'([^\']+)\'\)[^"]*"[^>]*>(.*?)</MessageLog>',txt,re.S):
        pts=re.findall(r'p1="\(([-\d.]+),([-\d.]+)\)" p2="\(([-\d.]+),([-\d.]+)\)"',m.group(2))
        xs=[float(v) for p in pts for v in (p[0],p[2])]; ys=[float(v) for p in pts for v in (p[1],p[3])]
        if xs: out.append((m.group(1),min(xs),min(ys),max(xs),max(ys)))
    return out
if __name__=="__main__":
    import sys
    for b in notch_boxes(sys.argv[1]): print(b)
