from nl import *
c=load('/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib')
ls=c["csm_8bit;1{sch}"]
f,inst,node,exports=netlist(ls)
# name-union: wires named X connect to export X ; off-page handled
named={}
for l in ls:
    p=l.split("|")
    if l[0]=="A" and not p[1].startswith("net@"): named.setdefault(p[1],[]).append((p[5],p[6]))
print(len(named),list(named)[:10])
nets=nets_ = None
