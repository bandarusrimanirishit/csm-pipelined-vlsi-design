* test_dff: positive-edge D flip-flop (8 NAND2 + 3 inverters). D=1 before edge 1 and edge 3, D=0 before edge 2 and 4; tcq = CLK rise -> Q.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

vclk CLK gnd PULSE(0 0.8 2n 100p 100p 1.9n 4n)
vd D gnd PWL(0 0 1.5n 0 1.6n 0.8 5.5n 0.8 5.6n 0 9.5n 0 9.6n 0.8 13.5n 0.8 13.6n 0)
C_Q Q gnd 10f

.tran 0 17n 0 20p uic
.meas tran q_after1 FIND V(Q) AT=3.9n
.meas tran q_after2 FIND V(Q) AT=7.9n
.meas tran q_after3 FIND V(Q) AT=11.9n
.meas tran q_after4 FIND V(Q) AT=15.9n
.meas tran ok PARAM ((q_after1>0.4)*1 + (q_after2>0.4)*2 + (q_after3>0.4)*4 + (q_after4>0.4)*8)   ; must be 5 (1,0,1,0)
.meas tran tcq_lh TRIG V(CLK) VAL=0.4 RISE=1 TARG V(Q) VAL=0.4 RISE=1
.meas tran tcq_hl TRIG V(CLK) VAL=0.4 RISE=2 TARG V(Q) VAL=0.4 FALL=1
