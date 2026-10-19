* FA characterization, input Cin toggles; the other two inputs step through all 4 static combinations (Assignment-4 Step 1/2). FA inputs are driven by 1X inverters, so the levels below are the FA input levels.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 DC 0.8
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param alvl=0 blvl=0
.step param alvl list 0 0.8
.step param blvl list 0 0.8
vCin Cin_in gnd PULSE(0 0.8 1n 100p 100p 5n 12n)
vA A_in gnd {0.8-alvl}
vB B_in gnd {0.8-blvl}

.tran 1p 12n
* the toggled FA input falls at ~1n (driver inverts) and rises at ~6n.
.meas tran tp_so_infall TRIG v(Cin_fa) VAL=0.4 FALL=1 TARG v(SO_bar) VAL=0.4 CROSS=1
.meas tran tp_so_inrise TRIG v(Cin_fa) VAL=0.4 RISE=1 TARG v(SO_bar) VAL=0.4 CROSS=1 TD=5.5n
.meas tran tp_co_infall TRIG v(Cin_fa) VAL=0.4 FALL=1 TARG v(Cout) VAL=0.4 CROSS=1
.meas tran tp_co_inrise TRIG v(Cin_fa) VAL=0.4 RISE=1 TARG v(Cout) VAL=0.4 CROSS=1 TD=5.5n
* (a measurement shows as FAILED when that input combination does not propagate the toggle to the output)
