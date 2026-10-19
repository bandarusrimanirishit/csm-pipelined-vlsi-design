* test_critical_path: sum-propagating path (7 FAs, A input) followed by a carry-propagating ripple (7 FAs, Cin input), every FA loaded by an FA
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param lbs=0 lcs=0 lbc=0 lac=0.8
* non-toggling inputs: one combination of Bs,Cs (sum stages) and Bc,Ac (carry stages) per run -> pick the worst one from the .log
.step param lbs list 0 0.8
.step param lcs list 0 0.8
.step param lbc list 0 0.8
.step param lac list 0 0.8
vBs Bs gnd {lbs}
vCs Cs gnd {lcs}
vBc Bc gnd {lbc}
vAc Ac gnd {lac}
vin pin gnd PULSE(0 0.8 3n 100p 100p 10n 20n)

* speed: .save keeps only the measured nodes (a full save of ~2000 transistors is what makes LTspice slow),
* the supply is a 0.5 ns ramp + UIC so LTspice skips the failing Gmin/source-stepping DC solve; dtmax is coarse (edges are 100 ps).
.save V(p0) V(p7) V(cc6)
.tran 0 20n 0 20p uic
* the supply ramps in the first 0.5 ns, so every measurement starts after 2.5 ns (input edge at 3 ns falls at p0, next edge at 13 ns)
.meas tran tp_path_f TRIG v(p0) VAL=0.4 FALL=1 TD=2.5n TARG v(cc6) VAL=0.4 CROSS=1 TD=2.5n
.meas tran tp_path_r TRIG v(p0) VAL=0.4 RISE=1 TD=12n TARG v(cc6) VAL=0.4 CROSS=1 TD=12n
.meas tran tp_sum_part TRIG v(p0) VAL=0.4 FALL=1 TD=2.5n TARG v(p7) VAL=0.4 CROSS=1 TD=2.5n
