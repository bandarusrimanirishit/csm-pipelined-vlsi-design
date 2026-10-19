exec(open('row1.py').read().split("GL,VL,GR,VR")[0])
t="C1S1@0"; net="gnd"; x,y,k,c=b.ports[(t,net)]; print(x,y,c,b.lnet(c))
r=seg(x,y,300,y)
for s in b.sh["Metal-2"]:
    g=gap(r,s)
    if g<8: print(round(g,2),s[:4],b.lnet(s[4]) if not isinstance(s[4],str) else s[4])
