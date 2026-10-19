import sys,subprocess,re,os
TOOLS="/Users/bandarusrimanirishit/Documents/DIC/dic/digital_ic_design_2/final_project/tools"
def run_drc(insts,name="tst",lib="w2/csm_8bit.jelib",extra=[]):
    """insts: (proto,tag,x,y,orient) ; returns error count + lines"""
    t=open("/Users/bandarusrimanirishit/Documents/DIC/DIC_files/csm_8bit.jelib").read()
    body=[f"I{p}|{tag}||{x}|{y}|{o}||D5G4;" for (p,tag,x,y,o) in insts]
    cell=[f"C{name};1{{lay}}||mocmos|1789894676757|1789899742501|","Ngeneric:Facet-Center|art@0||0|0||||AV"]+body+extra+["X",""]
    t=t.replace("# Cell csm_row0;1{lay}\n","# Cell "+name+";1{lay}\n"+"\n".join(cell)+"\n# Cell csm_row0;1{lay}\n",1)
    open(lib,"w").write(t)
    out=f"/tmp/rt/dt_{name}.txt"
    r=subprocess.run(f"cd {TOOLS} && ./run_electric_drc.sh /tmp/rt/{lib} '{name}{{lay}}' {out}",shell=True,capture_output=True,text=True)
    txt=open(out).read()
    n=int(re.search(r"^ERRORS (\d+)",txt,re.M).group(1))
    errs=[l.split(" | ")[0] for l in txt.split("\n") if l.startswith("ERR")]
    return n,errs
if __name__=="__main__":
    A="carrysumcombo:C1S1;1{lay}"
    for dy in (64,67,70,75):
        n,e=run_drc([(A,"C@0",0,0,""),(A,"C@1",0,dy,"")],name="t1")
        print("unmirrored",dy,n)
    for dy in (45,52,60,64,67,75):
        n,e=run_drc([(A,"C@0",0,0,""),(A,"C@1",0,dy,"Y")],name="t1")
        print("mirrored",dy,n)
