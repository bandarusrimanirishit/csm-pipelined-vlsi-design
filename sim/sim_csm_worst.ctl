* test_CSM_worst: input change [-128 x 3] -> [0 x 3]  (A = 0x80 -> 0x00, B = 0x03 constant); product 384 -> 0
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

vA7 A7 gnd PWL(0 0.8 5n 0.8 5.1n 0)
vA0 A0 gnd 0
vA1 A1 gnd 0
vA2 A2 gnd 0
vA3 A3 gnd 0
vA4 A4 gnd 0
vA5 A5 gnd 0
vA6 A6 gnd 0
vB0 B0 gnd 0.8
vB1 B1 gnd 0.8
vB2 B2 gnd 0
vB3 B3 gnd 0
vB4 B4 gnd 0
vB5 B5 gnd 0
vB6 B6 gnd 0
vB7 B7 gnd 0
C_S0 S0 gnd 10f
C_S1 S1 gnd 10f
C_S2 S2 gnd 10f
C_S3 S3 gnd 10f
C_S4 S4 gnd 10f
C_S5 S5 gnd 10f
C_S6 S6 gnd 10f
C_S7 S7 gnd 10f
C_S8 S8 gnd 10f
C_S9 S9 gnd 10f
C_S10 S10 gnd 10f
C_S11 S11 gnd 10f
C_S12 S12 gnd 10f
C_S13 S13 gnd 10f
C_S14 S14 gnd 10f
C_S15 S15 gnd 10f

* speed: .save keeps only the measured nodes (a full save of ~2000 transistors is what makes LTspice slow),
* the supply is a 0.5 ns ramp + UIC so LTspice skips the failing Gmin/source-stepping DC solve; dtmax is coarse (edges are 100 ps).
.save V(A7) V(S0) V(S1) V(S2) V(S3) V(S4) V(S5) V(S6) V(S7) V(S8) V(S9) V(S10) V(S11) V(S12) V(S13) V(S14) V(S15)
.tran 0 12n 0 20p uic
.meas tran s_before_S7 FIND V(S7) AT=4n
.meas tran s_before_S8 FIND V(S8) AT=4n
.meas tran s_after_S7 FIND V(S7) AT=11n
.meas tran s_after_S8 FIND V(S8) AT=11n
* 384 = 0x0180 -> S7 and S8 are 1 before the change and fall to 0 after it
.meas tran tpd_S7 TRIG V(A7) VAL=0.4 FALL=1 TARG V(S7) VAL=0.4 FALL=1
.meas tran tpd_S8 TRIG V(A7) VAL=0.4 FALL=1 TARG V(S8) VAL=0.4 FALL=1
.meas tran tpd_worst PARAM max(tpd_S7,tpd_S8)
