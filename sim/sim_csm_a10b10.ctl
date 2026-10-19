* test_CSM_a10b10: A = 0x10 (A4=1), B = 0x10 (B4=1), all other inputs 0, vdd = 1 V (ramped in 0.5 ns), read at 2 ns  ->  expected S = 16*16 = 256 = 0x0100 (only S8 = 1)
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies (1 V as in the requested input) ---
v1 vdd 0 PWL(0 0 500p 1)   ; 0.5 ns ramp + UIC: no DC operating-point solve
v2 gnd 0 DC 0
.options gmin=1e-12 reltol=0.01

* --- inputs: DC levels ---
vA0 A0 gnd DC 0
vA1 A1 gnd DC 0
vA2 A2 gnd DC 0
vA3 A3 gnd DC 0
vA4 A4 gnd DC 1
vA5 A5 gnd DC 0
vA6 A6 gnd DC 0
vA7 A7 gnd DC 0
vB0 B0 gnd DC 0
vB1 B1 gnd DC 0
vB2 B2 gnd DC 0
vB3 B3 gnd DC 0
vB4 B4 gnd DC 1
vB5 B5 gnd DC 0
vB6 B6 gnd DC 0
vB7 B7 gnd DC 0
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
.save V(S0) V(S1) V(S2) V(S3) V(S4) V(S5) V(S6) V(S7) V(S8) V(S9) V(S10) V(S11) V(S12) V(S13) V(S14) V(S15)
.tran 0 2n 0 20p uic
.meas tran v_S0 FIND V(S0) AT=2n
.meas tran v_S1 FIND V(S1) AT=2n
.meas tran v_S2 FIND V(S2) AT=2n
.meas tran v_S3 FIND V(S3) AT=2n
.meas tran v_S4 FIND V(S4) AT=2n
.meas tran v_S5 FIND V(S5) AT=2n
.meas tran v_S6 FIND V(S6) AT=2n
.meas tran v_S7 FIND V(S7) AT=2n
.meas tran v_S8 FIND V(S8) AT=2n
.meas tran v_S9 FIND V(S9) AT=2n
.meas tran v_S10 FIND V(S10) AT=2n
.meas tran v_S11 FIND V(S11) AT=2n
.meas tran v_S12 FIND V(S12) AT=2n
.meas tran v_S13 FIND V(S13) AT=2n
.meas tran v_S14 FIND V(S14) AT=2n
.meas tran v_S15 FIND V(S15) AT=2n
.meas tran prod PARAM ((v_S0>0.5)*1 + (v_S1>0.5)*2 + (v_S2>0.5)*4 + (v_S3>0.5)*8 + (v_S4>0.5)*16 + (v_S5>0.5)*32 + (v_S6>0.5)*64 + (v_S7>0.5)*128 + (v_S8>0.5)*256 + (v_S9>0.5)*512 + (v_S10>0.5)*1024 + (v_S11>0.5)*2048 + (v_S12>0.5)*4096 + (v_S13>0.5)*8192 + (v_S14>0.5)*16384 + (v_S15>0.5)*32768)
.meas tran err PARAM (prod-256)   ; must be 0
