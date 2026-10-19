import re
src=open('row1.py').read().split("# ---- pair nets")[0]
exec(src)
a,pa,c=pair[0]
ca=escapes(b,a,pa,"pair0",maxL=40); print("Z cands",len(ca), ca[:2] and [(x["e2"],x["cost"]) for x in ca[:5]])
for pn in ("B","B_1","B_2"):
    b.name_comp(c,pn,"pair0")
    cb=escapes(b,c,pn,"pair0",maxL=40); print(pn,len(cb),[(x["e2"],x["cost"]) for x in cb[:5]])
px,py=b.ports[(a,pa)][:2]; print(px,py,b.ports[(a,pa)])
for L1 in (0,2,4,6):
  for d in DIRS:
    e1=(px+d[0]*L1,py+d[1]*L1)
    w1=b.why("Metal-1",[pad(*e1)]+([seg(px,py,*e1)] if L1 else []),"pair0")
    w2=b.why("Metal-2",[pad(*e1)],"pair0")
    print(L1,d,"M1:",[(x[0],x[2]) for x in w1][:3],"M2:",[(x[0],x[1],x[2]) for x in w2][:3])
