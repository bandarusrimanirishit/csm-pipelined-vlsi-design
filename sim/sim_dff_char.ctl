* test_dff_char: D flip-flop characterisation. tsu = time D rises before the rising clock edge at 6 ns (swept); Q must be 1 after the edge if the flop captured it. Q starts at 0 (D = 0 at the previous edge at 2 ns); D falls at 8.6 ns so the next edge (10 ns) gives the falling clock-to-Q.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param tsu=200p
.step param tsu list 400p 300p 250p 200p 150p 120p 100p 80p 60p 40p 20p 0p -20p -50p
vclk CLK gnd PULSE(0 0.8 2n 100p 100p 1.9n 4n)
vd D gnd PWL(0 0 {6n-tsu} 0 {6n-tsu+100p} 0.8 8.5n 0.8 8.6n 0)
C_Q Q gnd 10f

.tran 0 12n 0 10p uic
.meas tran q_at_edge FIND V(Q) AT=7.5n   ; 1 = the flop captured D at the 6 ns edge
.meas tran captured PARAM (q_at_edge>0.4)
* clock-to-Q (D stable long before the edge): rising output; contamination (minimum) delay is the smaller of tcq_lh / tcq_hl
.meas tran tcq_lh TRIG V(CLK) VAL=0.4 RISE=2 TARG V(Q) VAL=0.4 RISE=1
.meas tran tcq_hl TRIG V(CLK) VAL=0.4 RISE=3 TARG V(Q) VAL=0.4 FALL=1
