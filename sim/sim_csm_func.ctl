* test_CSM_func: 8x8 carry-save multiplier, 4 corner patterns (MSB of A and B each 0/1) after an all-zero vector; 6 ns per vector
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

vA0 A0 gnd PWL(0 0 6n 0 6.1n 0.8 18n 0.8 18.1n 0)
vA1 A1 gnd PWL(0 0 6n 0 6.1n 0.8 12n 0.8 12.1n 0 24n 0 24.1n 0.8)
vA2 A2 gnd PWL(0 0 12n 0 12.1n 0.8 24n 0.8 24.1n 0)
vA3 A3 gnd PWL(0 0 18n 0 18.1n 0.8)
vA4 A4 gnd PWL(0 0 18n 0 18.1n 0.8)
vA5 A5 gnd PWL(0 0 12n 0 12.1n 0.8 24n 0.8 24.1n 0)
vA6 A6 gnd PWL(0 0 24n 0 24.1n 0.8)
vA7 A7 gnd PWL(0 0 6n 0 6.1n 0.8 18n 0.8 18.1n 0)
vB0 B0 gnd PWL(0 0 6n 0 6.1n 0.8 12n 0.8 12.1n 0 18n 0 18.1n 0.8)
vB1 B1 gnd PWL(0 0 24n 0 24.1n 0.8)
vB2 B2 gnd PWL(0 0 6n 0 6.1n 0.8 24n 0.8 24.1n 0)
vB3 B3 gnd PWL(0 0 12n 0 12.1n 0.8 18n 0.8 18.1n 0)
vB4 B4 gnd PWL(0 0 12n 0 12.1n 0.8 18n 0.8 18.1n 0 24n 0 24.1n 0.8)
vB5 B5 gnd PWL(0 0 12n 0 12.1n 0.8)
vB6 B6 gnd PWL(0 0 6n 0 6.1n 0.8 12n 0.8 12.1n 0)
vB7 B7 gnd PWL(0 0 6n 0 6.1n 0.8 12n 0.8 12.1n 0 18n 0 18.1n 0.8 24n 0.8 24.1n 0)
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
.tran 0 30n 0 100p uic
* The CSM is an UNSIGNED 8x8 array: expected result = A*B taken as unsigned bit patterns (MSB=1 is 'negative' only as a corner-case label).
.meas tran v1_S0 FIND V(S0) AT=11.5n
.meas tran v1_S1 FIND V(S1) AT=11.5n
.meas tran v1_S2 FIND V(S2) AT=11.5n
.meas tran v1_S3 FIND V(S3) AT=11.5n
.meas tran v1_S4 FIND V(S4) AT=11.5n
.meas tran v1_S5 FIND V(S5) AT=11.5n
.meas tran v1_S6 FIND V(S6) AT=11.5n
.meas tran v1_S7 FIND V(S7) AT=11.5n
.meas tran v1_S8 FIND V(S8) AT=11.5n
.meas tran v1_S9 FIND V(S9) AT=11.5n
.meas tran v1_S10 FIND V(S10) AT=11.5n
.meas tran v1_S11 FIND V(S11) AT=11.5n
.meas tran v1_S12 FIND V(S12) AT=11.5n
.meas tran v1_S13 FIND V(S13) AT=11.5n
.meas tran v1_S14 FIND V(S14) AT=11.5n
.meas tran v1_S15 FIND V(S15) AT=11.5n
.meas tran prod1 PARAM ((v1_S0>0.4)*1 + (v1_S1>0.4)*2 + (v1_S2>0.4)*4 + (v1_S3>0.4)*8 + (v1_S4>0.4)*16 + (v1_S5>0.4)*32 + (v1_S6>0.4)*64 + (v1_S7>0.4)*128 + (v1_S8>0.4)*256 + (v1_S9>0.4)*512 + (v1_S10>0.4)*1024 + (v1_S11>0.4)*2048 + (v1_S12>0.4)*4096 + (v1_S13>0.4)*8192 + (v1_S14>0.4)*16384 + (v1_S15>0.4)*32768)
.meas tran err1 PARAM (prod1-25807)   ; neg_x_neg: A=0x83 B=0xC5 expected 25807 = 0x64CF; err must be 0
.meas tran v2_S0 FIND V(S0) AT=17.5n
.meas tran v2_S1 FIND V(S1) AT=17.5n
.meas tran v2_S2 FIND V(S2) AT=17.5n
.meas tran v2_S3 FIND V(S3) AT=17.5n
.meas tran v2_S4 FIND V(S4) AT=17.5n
.meas tran v2_S5 FIND V(S5) AT=17.5n
.meas tran v2_S6 FIND V(S6) AT=17.5n
.meas tran v2_S7 FIND V(S7) AT=17.5n
.meas tran v2_S8 FIND V(S8) AT=17.5n
.meas tran v2_S9 FIND V(S9) AT=17.5n
.meas tran v2_S10 FIND V(S10) AT=17.5n
.meas tran v2_S11 FIND V(S11) AT=17.5n
.meas tran v2_S12 FIND V(S12) AT=17.5n
.meas tran v2_S13 FIND V(S13) AT=17.5n
.meas tran v2_S14 FIND V(S14) AT=17.5n
.meas tran v2_S15 FIND V(S15) AT=17.5n
.meas tran prod2 PARAM ((v2_S0>0.4)*1 + (v2_S1>0.4)*2 + (v2_S2>0.4)*4 + (v2_S3>0.4)*8 + (v2_S4>0.4)*16 + (v2_S5>0.4)*32 + (v2_S6>0.4)*64 + (v2_S7>0.4)*128 + (v2_S8>0.4)*256 + (v2_S9>0.4)*512 + (v2_S10>0.4)*1024 + (v2_S11>0.4)*2048 + (v2_S12>0.4)*4096 + (v2_S13>0.4)*8192 + (v2_S14>0.4)*16384 + (v2_S15>0.4)*32768)
.meas tran err2 PARAM (prod2-9900)   ; neg_x_pos: A=0xA5 B=0x3C expected 9900 = 0x26AC; err must be 0
.meas tran v3_S0 FIND V(S0) AT=23.5n
.meas tran v3_S1 FIND V(S1) AT=23.5n
.meas tran v3_S2 FIND V(S2) AT=23.5n
.meas tran v3_S3 FIND V(S3) AT=23.5n
.meas tran v3_S4 FIND V(S4) AT=23.5n
.meas tran v3_S5 FIND V(S5) AT=23.5n
.meas tran v3_S6 FIND V(S6) AT=23.5n
.meas tran v3_S7 FIND V(S7) AT=23.5n
.meas tran v3_S8 FIND V(S8) AT=23.5n
.meas tran v3_S9 FIND V(S9) AT=23.5n
.meas tran v3_S10 FIND V(S10) AT=23.5n
.meas tran v3_S11 FIND V(S11) AT=23.5n
.meas tran v3_S12 FIND V(S12) AT=23.5n
.meas tran v3_S13 FIND V(S13) AT=23.5n
.meas tran v3_S14 FIND V(S14) AT=23.5n
.meas tran v3_S15 FIND V(S15) AT=23.5n
.meas tran prod3 PARAM ((v3_S0>0.4)*1 + (v3_S1>0.4)*2 + (v3_S2>0.4)*4 + (v3_S3>0.4)*8 + (v3_S4>0.4)*16 + (v3_S5>0.4)*32 + (v3_S6>0.4)*64 + (v3_S7>0.4)*128 + (v3_S8>0.4)*256 + (v3_S9>0.4)*512 + (v3_S10>0.4)*1024 + (v3_S11>0.4)*2048 + (v3_S12>0.4)*4096 + (v3_S13>0.4)*8192 + (v3_S14>0.4)*16384 + (v3_S15>0.4)*32768)
.meas tran err3 PARAM (prod3-9900)   ; pos_x_neg: A=0x3C B=0xA5 expected 9900 = 0x26AC; err must be 0
.meas tran v4_S0 FIND V(S0) AT=29.5n
.meas tran v4_S1 FIND V(S1) AT=29.5n
.meas tran v4_S2 FIND V(S2) AT=29.5n
.meas tran v4_S3 FIND V(S3) AT=29.5n
.meas tran v4_S4 FIND V(S4) AT=29.5n
.meas tran v4_S5 FIND V(S5) AT=29.5n
.meas tran v4_S6 FIND V(S6) AT=29.5n
.meas tran v4_S7 FIND V(S7) AT=29.5n
.meas tran v4_S8 FIND V(S8) AT=29.5n
.meas tran v4_S9 FIND V(S9) AT=29.5n
.meas tran v4_S10 FIND V(S10) AT=29.5n
.meas tran v4_S11 FIND V(S11) AT=29.5n
.meas tran v4_S12 FIND V(S12) AT=29.5n
.meas tran v4_S13 FIND V(S13) AT=29.5n
.meas tran v4_S14 FIND V(S14) AT=29.5n
.meas tran v4_S15 FIND V(S15) AT=29.5n
.meas tran prod4 PARAM ((v4_S0>0.4)*1 + (v4_S1>0.4)*2 + (v4_S2>0.4)*4 + (v4_S3>0.4)*8 + (v4_S4>0.4)*16 + (v4_S5>0.4)*32 + (v4_S6>0.4)*64 + (v4_S7>0.4)*128 + (v4_S8>0.4)*256 + (v4_S9>0.4)*512 + (v4_S10>0.4)*1024 + (v4_S11>0.4)*2048 + (v4_S12>0.4)*4096 + (v4_S13>0.4)*8192 + (v4_S14>0.4)*16384 + (v4_S15>0.4)*32768)
.meas tran err4 PARAM (prod4-4590)   ; pos_x_pos: A=0x5A B=0x33 expected 4590 = 0x11EE; err must be 0
