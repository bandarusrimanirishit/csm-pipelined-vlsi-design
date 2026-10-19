* test_fa_sum: SUM delay vs input slew Sin(A) and Cload (B=gnd, Cin=gnd)
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 DC 0.8
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param cslew=10f cload=10f
* sweep exactly as in the assignment: Cslew 10f..200f step 10f, Cload 10f..500f step 50f
.step param cslew 10f 200f 10f
.step param cload 10f 500f 50f
vin Ain gnd PULSE(0 0.8 2n 100p 100p 40n 80n)
C_slew A gnd {cslew}
C_loadS sum gnd {cload}
C_loadC Cout gnd {cload}

.tran 0 84n 0 10p
* input slew Sin (10%-90%) of the node driving the FA
.meas tran sin_f TRIG v(A) VAL=0.72 FALL=1 TARG v(A) VAL=0.08 FALL=1
.meas tran sin_r TRIG v(A) VAL=0.08 RISE=1 TARG v(A) VAL=0.72 RISE=1 TD=40n
* SUM (=SO_bar, inverted) output delay: A falls -> SUM rises, A rises -> SUM falls
.meas tran tp_sum_lh TRIG v(A) VAL=0.4 FALL=1 TARG v(sum) VAL=0.4 RISE=1
.meas tran tp_sum_hl TRIG v(A) VAL=0.4 RISE=1 TD=40n TARG v(sum) VAL=0.4 FALL=1 TD=40n
.meas tran sl_sum_r TRIG v(sum) VAL=0.08 RISE=1 TARG v(sum) VAL=0.72 RISE=1
.meas tran sl_sum_f TRIG v(sum) VAL=0.72 FALL=1 TD=40n TARG v(sum) VAL=0.08 FALL=1 TD=40n
