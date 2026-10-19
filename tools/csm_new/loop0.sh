cd /tmp/rt; rm -f wells0.json
for i in 1 2 3 4 5 6; do
python3 row0.py >/dev/null
(cd /Users/bandarusrimanirishit/Documents/DIC/dic/digital_ic_design_2/final_project/tools && ./run_electric_drc.sh /tmp/rt/w/csm_8bit.jelib "csm_row0{lay}" /tmp/rt/d0b.txt | sed -n 3p)
python3 - <<'P'
import sys,json,os; sys.path.insert(0,'/tmp/rt')
from wellfix import *
arcs=json.load(open('/tmp/rt/wells0.json')) if os.path.exists('/tmp/rt/wells0.json') else []
rs=rects_from_xml('/tmp/rt/d0b.txt.xml','N-Well')
for A,B in rs:
    lo,hi=(A,B) if A[3]<=B[1] else (B,A)
    x0=min(lo[0],hi[0]); x1=max(lo[2],hi[2]); yc=(lo[3]+hi[1])/2
    if not any(abs(a[2]-yc)<0.1 and a[0]<=x0+0.1 and a[1]>=x1-0.1 for a in arcs): arcs.append([x0,x1,yc])
json.dump(arcs,open('/tmp/rt/wells0.json','w')); print(len(arcs),"arcs")
P
done
