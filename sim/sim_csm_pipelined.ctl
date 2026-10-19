* test_csm_pipelined: 3-stage pipelined CSM (launch flops, pipeline flops after array row 4, capture flops). 24 vectors, one per clock; vector k is read 4 edges later. Sweeps the clock period.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param tclk=2n
.step param tclk list 3n 2n 1.5n 1.1n 0.75n 0.6n 0.5n 0.4n
vclk CLK gnd PULSE(0 0.8 {tclk} 100p 100p {tclk/2-100p} {tclk})
vA0 A0 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {7.5*tclk} 0 {7.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {9.5*tclk} 0 {9.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {15.5*tclk} 0 {15.5*tclk+100p} 0.8 {16.5*tclk} 0.8 {16.5*tclk+100p} 0 {17.5*tclk} 0 {17.5*tclk+100p} 0.8)
vB0 B0 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {5.5*tclk} 0.8 {5.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {7.5*tclk} 0.8 {7.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {11.5*tclk} 0.8 {11.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {13.5*tclk} 0.8 {13.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {17.5*tclk} 0.8 {17.5*tclk+100p} 0 {18.5*tclk} 0 {18.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {23.5*tclk} 0 {23.5*tclk+100p} 0.8)
vA1 A1 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {9.5*tclk} 0 {9.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {15.5*tclk} 0 {15.5*tclk+100p} 0.8 {16.5*tclk} 0.8 {16.5*tclk+100p} 0 {17.5*tclk} 0 {17.5*tclk+100p} 0.8 {18.5*tclk} 0.8 {18.5*tclk+100p} 0 {21.5*tclk} 0 {21.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0)
vB1 B1 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {9.5*tclk} 0.8 {9.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {13.5*tclk} 0.8 {13.5*tclk+100p} 0 {17.5*tclk} 0 {17.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {21.5*tclk} 0 {21.5*tclk+100p} 0.8)
vA2 A2 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {5.5*tclk} 0 {5.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {7.5*tclk} 0 {7.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {9.5*tclk} 0 {9.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {13.5*tclk} 0 {13.5*tclk+100p} 0.8 {14.5*tclk} 0.8 {14.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0)
vB2 B2 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {5.5*tclk} 0.8 {5.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {7.5*tclk} 0.8 {7.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {9.5*tclk} 0.8 {9.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {13.5*tclk} 0.8 {13.5*tclk+100p} 0 {14.5*tclk} 0 {14.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8)
vA3 A3 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {9.5*tclk} 0 {9.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {14.5*tclk} 0 {14.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {17.5*tclk} 0 {17.5*tclk+100p} 0.8 {18.5*tclk} 0.8 {18.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {21.5*tclk} 0 {21.5*tclk+100p} 0.8)
vB3 B3 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {9.5*tclk} 0.8 {9.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {14.5*tclk} 0.8 {14.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {17.5*tclk} 0.8 {17.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {21.5*tclk} 0 {21.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0 {23.5*tclk} 0 {23.5*tclk+100p} 0.8)
vA4 A4 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {5.5*tclk} 0 {5.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {21.5*tclk} 0.8 {21.5*tclk+100p} 0)
vB4 B4 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {5.5*tclk} 0.8 {5.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {13.5*tclk} 0.8 {13.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {17.5*tclk} 0.8 {17.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0)
vA5 A5 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {7.5*tclk} 0.8 {7.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {13.5*tclk} 0 {13.5*tclk+100p} 0.8 {14.5*tclk} 0.8 {14.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {17.5*tclk} 0.8 {17.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8)
vB5 B5 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {7.5*tclk} 0 {7.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {13.5*tclk} 0.8 {13.5*tclk+100p} 0 {14.5*tclk} 0 {14.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {17.5*tclk} 0 {17.5*tclk+100p} 0.8 {18.5*tclk} 0.8 {18.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {22.5*tclk} 0 {22.5*tclk+100p} 0.8)
vA6 A6 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {3.5*tclk} 0 {3.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {5.5*tclk} 0 {5.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {13.5*tclk} 0 {13.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {17.5*tclk} 0.8 {17.5*tclk+100p} 0 {18.5*tclk} 0 {18.5*tclk+100p} 0.8 {20.5*tclk} 0.8 {20.5*tclk+100p} 0 {21.5*tclk} 0 {21.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0 {23.5*tclk} 0 {23.5*tclk+100p} 0.8)
vB6 B6 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {2.5*tclk} 0.8 {2.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {5.5*tclk} 0.8 {5.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {18.5*tclk} 0.8 {18.5*tclk+100p} 0 {19.5*tclk} 0 {19.5*tclk+100p} 0.8 {21.5*tclk} 0.8 {21.5*tclk+100p} 0 {23.5*tclk} 0 {23.5*tclk+100p} 0.8)
vA7 A7 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {4.5*tclk} 0.8 {4.5*tclk+100p} 0 {6.5*tclk} 0 {6.5*tclk+100p} 0.8 {7.5*tclk} 0.8 {7.5*tclk+100p} 0 {8.5*tclk} 0 {8.5*tclk+100p} 0.8 {9.5*tclk} 0.8 {9.5*tclk+100p} 0 {11.5*tclk} 0 {11.5*tclk+100p} 0.8 {12.5*tclk} 0.8 {12.5*tclk+100p} 0 {14.5*tclk} 0 {14.5*tclk+100p} 0.8 {15.5*tclk} 0.8 {15.5*tclk+100p} 0 {16.5*tclk} 0 {16.5*tclk+100p} 0.8 {19.5*tclk} 0.8 {19.5*tclk+100p} 0 {20.5*tclk} 0 {20.5*tclk+100p} 0.8 {21.5*tclk} 0.8 {21.5*tclk+100p} 0 {22.5*tclk} 0 {22.5*tclk+100p} 0.8 {23.5*tclk} 0.8 {23.5*tclk+100p} 0)
vB7 B7 gnd PWL(0 0 {1.5*tclk} 0 {1.5*tclk+100p} 0.8 {3.5*tclk} 0.8 {3.5*tclk+100p} 0 {4.5*tclk} 0 {4.5*tclk+100p} 0.8 {6.5*tclk} 0.8 {6.5*tclk+100p} 0 {7.5*tclk} 0 {7.5*tclk+100p} 0.8 {8.5*tclk} 0.8 {8.5*tclk+100p} 0 {9.5*tclk} 0 {9.5*tclk+100p} 0.8 {10.5*tclk} 0.8 {10.5*tclk+100p} 0 {12.5*tclk} 0 {12.5*tclk+100p} 0.8 {14.5*tclk} 0.8 {14.5*tclk+100p} 0 {15.5*tclk} 0 {15.5*tclk+100p} 0.8 {16.5*tclk} 0.8 {16.5*tclk+100p} 0 {18.5*tclk} 0 {18.5*tclk+100p} 0.8 {22.5*tclk} 0.8 {22.5*tclk+100p} 0 {23.5*tclk} 0 {23.5*tclk+100p} 0.8)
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
.save V(CLK) V(S0) V(S1) V(S2) V(S3) V(S4) V(S5) V(S6) V(S7) V(S8) V(S9) V(S10) V(S11) V(S12) V(S13) V(S14) V(S15)
.tran 0 {28*tclk} 0 50p uic
.meas tran v0_S0 FIND V(S0) AT={4*tclk-50p}
.meas tran v0_S1 FIND V(S1) AT={4*tclk-50p}
.meas tran v0_S2 FIND V(S2) AT={4*tclk-50p}
.meas tran v0_S3 FIND V(S3) AT={4*tclk-50p}
.meas tran v0_S4 FIND V(S4) AT={4*tclk-50p}
.meas tran v0_S5 FIND V(S5) AT={4*tclk-50p}
.meas tran v0_S6 FIND V(S6) AT={4*tclk-50p}
.meas tran v0_S7 FIND V(S7) AT={4*tclk-50p}
.meas tran v0_S8 FIND V(S8) AT={4*tclk-50p}
.meas tran v0_S9 FIND V(S9) AT={4*tclk-50p}
.meas tran v0_S10 FIND V(S10) AT={4*tclk-50p}
.meas tran v0_S11 FIND V(S11) AT={4*tclk-50p}
.meas tran v0_S12 FIND V(S12) AT={4*tclk-50p}
.meas tran v0_S13 FIND V(S13) AT={4*tclk-50p}
.meas tran v0_S14 FIND V(S14) AT={4*tclk-50p}
.meas tran v0_S15 FIND V(S15) AT={4*tclk-50p}
.meas tran prod_0 PARAM ((v0_S0>0.4)*1 + (v0_S1>0.4)*2 + (v0_S2>0.4)*4 + (v0_S3>0.4)*8 + (v0_S4>0.4)*16 + (v0_S5>0.4)*32 + (v0_S6>0.4)*64 + (v0_S7>0.4)*128 + (v0_S8>0.4)*256 + (v0_S9>0.4)*512 + (v0_S10>0.4)*1024 + (v0_S11>0.4)*2048 + (v0_S12>0.4)*4096 + (v0_S13>0.4)*8192 + (v0_S14>0.4)*16384 + (v0_S15>0.4)*32768)
.meas tran bad_0 PARAM (abs(prod_0-0)>0.5)
.meas tran v1_S0 FIND V(S0) AT={5*tclk-50p}
.meas tran v1_S1 FIND V(S1) AT={5*tclk-50p}
.meas tran v1_S2 FIND V(S2) AT={5*tclk-50p}
.meas tran v1_S3 FIND V(S3) AT={5*tclk-50p}
.meas tran v1_S4 FIND V(S4) AT={5*tclk-50p}
.meas tran v1_S5 FIND V(S5) AT={5*tclk-50p}
.meas tran v1_S6 FIND V(S6) AT={5*tclk-50p}
.meas tran v1_S7 FIND V(S7) AT={5*tclk-50p}
.meas tran v1_S8 FIND V(S8) AT={5*tclk-50p}
.meas tran v1_S9 FIND V(S9) AT={5*tclk-50p}
.meas tran v1_S10 FIND V(S10) AT={5*tclk-50p}
.meas tran v1_S11 FIND V(S11) AT={5*tclk-50p}
.meas tran v1_S12 FIND V(S12) AT={5*tclk-50p}
.meas tran v1_S13 FIND V(S13) AT={5*tclk-50p}
.meas tran v1_S14 FIND V(S14) AT={5*tclk-50p}
.meas tran v1_S15 FIND V(S15) AT={5*tclk-50p}
.meas tran prod_1 PARAM ((v1_S0>0.4)*1 + (v1_S1>0.4)*2 + (v1_S2>0.4)*4 + (v1_S3>0.4)*8 + (v1_S4>0.4)*16 + (v1_S5>0.4)*32 + (v1_S6>0.4)*64 + (v1_S7>0.4)*128 + (v1_S8>0.4)*256 + (v1_S9>0.4)*512 + (v1_S10>0.4)*1024 + (v1_S11>0.4)*2048 + (v1_S12>0.4)*4096 + (v1_S13>0.4)*8192 + (v1_S14>0.4)*16384 + (v1_S15>0.4)*32768)
.meas tran bad_1 PARAM (abs(prod_1-65025)>0.5)
.meas tran v2_S0 FIND V(S0) AT={6*tclk-50p}
.meas tran v2_S1 FIND V(S1) AT={6*tclk-50p}
.meas tran v2_S2 FIND V(S2) AT={6*tclk-50p}
.meas tran v2_S3 FIND V(S3) AT={6*tclk-50p}
.meas tran v2_S4 FIND V(S4) AT={6*tclk-50p}
.meas tran v2_S5 FIND V(S5) AT={6*tclk-50p}
.meas tran v2_S6 FIND V(S6) AT={6*tclk-50p}
.meas tran v2_S7 FIND V(S7) AT={6*tclk-50p}
.meas tran v2_S8 FIND V(S8) AT={6*tclk-50p}
.meas tran v2_S9 FIND V(S9) AT={6*tclk-50p}
.meas tran v2_S10 FIND V(S10) AT={6*tclk-50p}
.meas tran v2_S11 FIND V(S11) AT={6*tclk-50p}
.meas tran v2_S12 FIND V(S12) AT={6*tclk-50p}
.meas tran v2_S13 FIND V(S13) AT={6*tclk-50p}
.meas tran v2_S14 FIND V(S14) AT={6*tclk-50p}
.meas tran v2_S15 FIND V(S15) AT={6*tclk-50p}
.meas tran prod_2 PARAM ((v2_S0>0.4)*1 + (v2_S1>0.4)*2 + (v2_S2>0.4)*4 + (v2_S3>0.4)*8 + (v2_S4>0.4)*16 + (v2_S5>0.4)*32 + (v2_S6>0.4)*64 + (v2_S7>0.4)*128 + (v2_S8>0.4)*256 + (v2_S9>0.4)*512 + (v2_S10>0.4)*1024 + (v2_S11>0.4)*2048 + (v2_S12>0.4)*4096 + (v2_S13>0.4)*8192 + (v2_S14>0.4)*16384 + (v2_S15>0.4)*32768)
.meas tran bad_2 PARAM (abs(prod_2-16384)>0.5)
.meas tran v3_S0 FIND V(S0) AT={7*tclk-50p}
.meas tran v3_S1 FIND V(S1) AT={7*tclk-50p}
.meas tran v3_S2 FIND V(S2) AT={7*tclk-50p}
.meas tran v3_S3 FIND V(S3) AT={7*tclk-50p}
.meas tran v3_S4 FIND V(S4) AT={7*tclk-50p}
.meas tran v3_S5 FIND V(S5) AT={7*tclk-50p}
.meas tran v3_S6 FIND V(S6) AT={7*tclk-50p}
.meas tran v3_S7 FIND V(S7) AT={7*tclk-50p}
.meas tran v3_S8 FIND V(S8) AT={7*tclk-50p}
.meas tran v3_S9 FIND V(S9) AT={7*tclk-50p}
.meas tran v3_S10 FIND V(S10) AT={7*tclk-50p}
.meas tran v3_S11 FIND V(S11) AT={7*tclk-50p}
.meas tran v3_S12 FIND V(S12) AT={7*tclk-50p}
.meas tran v3_S13 FIND V(S13) AT={7*tclk-50p}
.meas tran v3_S14 FIND V(S14) AT={7*tclk-50p}
.meas tran v3_S15 FIND V(S15) AT={7*tclk-50p}
.meas tran prod_3 PARAM ((v3_S0>0.4)*1 + (v3_S1>0.4)*2 + (v3_S2>0.4)*4 + (v3_S3>0.4)*8 + (v3_S4>0.4)*16 + (v3_S5>0.4)*32 + (v3_S6>0.4)*64 + (v3_S7>0.4)*128 + (v3_S8>0.4)*256 + (v3_S9>0.4)*512 + (v3_S10>0.4)*1024 + (v3_S11>0.4)*2048 + (v3_S12>0.4)*4096 + (v3_S13>0.4)*8192 + (v3_S14>0.4)*16384 + (v3_S15>0.4)*32768)
.meas tran bad_3 PARAM (abs(prod_3-255)>0.5)
.meas tran v4_S0 FIND V(S0) AT={8*tclk-50p}
.meas tran v4_S1 FIND V(S1) AT={8*tclk-50p}
.meas tran v4_S2 FIND V(S2) AT={8*tclk-50p}
.meas tran v4_S3 FIND V(S3) AT={8*tclk-50p}
.meas tran v4_S4 FIND V(S4) AT={8*tclk-50p}
.meas tran v4_S5 FIND V(S5) AT={8*tclk-50p}
.meas tran v4_S6 FIND V(S6) AT={8*tclk-50p}
.meas tran v4_S7 FIND V(S7) AT={8*tclk-50p}
.meas tran v4_S8 FIND V(S8) AT={8*tclk-50p}
.meas tran v4_S9 FIND V(S9) AT={8*tclk-50p}
.meas tran v4_S10 FIND V(S10) AT={8*tclk-50p}
.meas tran v4_S11 FIND V(S11) AT={8*tclk-50p}
.meas tran v4_S12 FIND V(S12) AT={8*tclk-50p}
.meas tran v4_S13 FIND V(S13) AT={8*tclk-50p}
.meas tran v4_S14 FIND V(S14) AT={8*tclk-50p}
.meas tran v4_S15 FIND V(S15) AT={8*tclk-50p}
.meas tran prod_4 PARAM ((v4_S0>0.4)*1 + (v4_S1>0.4)*2 + (v4_S2>0.4)*4 + (v4_S3>0.4)*8 + (v4_S4>0.4)*16 + (v4_S5>0.4)*32 + (v4_S6>0.4)*64 + (v4_S7>0.4)*128 + (v4_S8>0.4)*256 + (v4_S9>0.4)*512 + (v4_S10>0.4)*1024 + (v4_S11>0.4)*2048 + (v4_S12>0.4)*4096 + (v4_S13>0.4)*8192 + (v4_S14>0.4)*16384 + (v4_S15>0.4)*32768)
.meas tran bad_4 PARAM (abs(prod_4-255)>0.5)
.meas tran v5_S0 FIND V(S0) AT={9*tclk-50p}
.meas tran v5_S1 FIND V(S1) AT={9*tclk-50p}
.meas tran v5_S2 FIND V(S2) AT={9*tclk-50p}
.meas tran v5_S3 FIND V(S3) AT={9*tclk-50p}
.meas tran v5_S4 FIND V(S4) AT={9*tclk-50p}
.meas tran v5_S5 FIND V(S5) AT={9*tclk-50p}
.meas tran v5_S6 FIND V(S6) AT={9*tclk-50p}
.meas tran v5_S7 FIND V(S7) AT={9*tclk-50p}
.meas tran v5_S8 FIND V(S8) AT={9*tclk-50p}
.meas tran v5_S9 FIND V(S9) AT={9*tclk-50p}
.meas tran v5_S10 FIND V(S10) AT={9*tclk-50p}
.meas tran v5_S11 FIND V(S11) AT={9*tclk-50p}
.meas tran v5_S12 FIND V(S12) AT={9*tclk-50p}
.meas tran v5_S13 FIND V(S13) AT={9*tclk-50p}
.meas tran v5_S14 FIND V(S14) AT={9*tclk-50p}
.meas tran v5_S15 FIND V(S15) AT={9*tclk-50p}
.meas tran prod_5 PARAM ((v5_S0>0.4)*1 + (v5_S1>0.4)*2 + (v5_S2>0.4)*4 + (v5_S3>0.4)*8 + (v5_S4>0.4)*16 + (v5_S5>0.4)*32 + (v5_S6>0.4)*64 + (v5_S7>0.4)*128 + (v5_S8>0.4)*256 + (v5_S9>0.4)*512 + (v5_S10>0.4)*1024 + (v5_S11>0.4)*2048 + (v5_S12>0.4)*4096 + (v5_S13>0.4)*8192 + (v5_S14>0.4)*16384 + (v5_S15>0.4)*32768)
.meas tran bad_5 PARAM (abs(prod_5-14450)>0.5)
.meas tran v6_S0 FIND V(S0) AT={10*tclk-50p}
.meas tran v6_S1 FIND V(S1) AT={10*tclk-50p}
.meas tran v6_S2 FIND V(S2) AT={10*tclk-50p}
.meas tran v6_S3 FIND V(S3) AT={10*tclk-50p}
.meas tran v6_S4 FIND V(S4) AT={10*tclk-50p}
.meas tran v6_S5 FIND V(S5) AT={10*tclk-50p}
.meas tran v6_S6 FIND V(S6) AT={10*tclk-50p}
.meas tran v6_S7 FIND V(S7) AT={10*tclk-50p}
.meas tran v6_S8 FIND V(S8) AT={10*tclk-50p}
.meas tran v6_S9 FIND V(S9) AT={10*tclk-50p}
.meas tran v6_S10 FIND V(S10) AT={10*tclk-50p}
.meas tran v6_S11 FIND V(S11) AT={10*tclk-50p}
.meas tran v6_S12 FIND V(S12) AT={10*tclk-50p}
.meas tran v6_S13 FIND V(S13) AT={10*tclk-50p}
.meas tran v6_S14 FIND V(S14) AT={10*tclk-50p}
.meas tran v6_S15 FIND V(S15) AT={10*tclk-50p}
.meas tran prod_6 PARAM ((v6_S0>0.4)*1 + (v6_S1>0.4)*2 + (v6_S2>0.4)*4 + (v6_S3>0.4)*8 + (v6_S4>0.4)*16 + (v6_S5>0.4)*32 + (v6_S6>0.4)*64 + (v6_S7>0.4)*128 + (v6_S8>0.4)*256 + (v6_S9>0.4)*512 + (v6_S10>0.4)*1024 + (v6_S11>0.4)*2048 + (v6_S12>0.4)*4096 + (v6_S13>0.4)*8192 + (v6_S14>0.4)*16384 + (v6_S15>0.4)*32768)
.meas tran bad_6 PARAM (abs(prod_6-14450)>0.5)
.meas tran v7_S0 FIND V(S0) AT={11*tclk-50p}
.meas tran v7_S1 FIND V(S1) AT={11*tclk-50p}
.meas tran v7_S2 FIND V(S2) AT={11*tclk-50p}
.meas tran v7_S3 FIND V(S3) AT={11*tclk-50p}
.meas tran v7_S4 FIND V(S4) AT={11*tclk-50p}
.meas tran v7_S5 FIND V(S5) AT={11*tclk-50p}
.meas tran v7_S6 FIND V(S6) AT={11*tclk-50p}
.meas tran v7_S7 FIND V(S7) AT={11*tclk-50p}
.meas tran v7_S8 FIND V(S8) AT={11*tclk-50p}
.meas tran v7_S9 FIND V(S9) AT={11*tclk-50p}
.meas tran v7_S10 FIND V(S10) AT={11*tclk-50p}
.meas tran v7_S11 FIND V(S11) AT={11*tclk-50p}
.meas tran v7_S12 FIND V(S12) AT={11*tclk-50p}
.meas tran v7_S13 FIND V(S13) AT={11*tclk-50p}
.meas tran v7_S14 FIND V(S14) AT={11*tclk-50p}
.meas tran v7_S15 FIND V(S15) AT={11*tclk-50p}
.meas tran prod_7 PARAM ((v7_S0>0.4)*1 + (v7_S1>0.4)*2 + (v7_S2>0.4)*4 + (v7_S3>0.4)*8 + (v7_S4>0.4)*16 + (v7_S5>0.4)*32 + (v7_S6>0.4)*64 + (v7_S7>0.4)*128 + (v7_S8>0.4)*256 + (v7_S9>0.4)*512 + (v7_S10>0.4)*1024 + (v7_S11>0.4)*2048 + (v7_S12>0.4)*4096 + (v7_S13>0.4)*8192 + (v7_S14>0.4)*16384 + (v7_S15>0.4)*32768)
.meas tran bad_7 PARAM (abs(prod_7-3600)>0.5)
.meas tran v8_S0 FIND V(S0) AT={12*tclk-50p}
.meas tran v8_S1 FIND V(S1) AT={12*tclk-50p}
.meas tran v8_S2 FIND V(S2) AT={12*tclk-50p}
.meas tran v8_S3 FIND V(S3) AT={12*tclk-50p}
.meas tran v8_S4 FIND V(S4) AT={12*tclk-50p}
.meas tran v8_S5 FIND V(S5) AT={12*tclk-50p}
.meas tran v8_S6 FIND V(S6) AT={12*tclk-50p}
.meas tran v8_S7 FIND V(S7) AT={12*tclk-50p}
.meas tran v8_S8 FIND V(S8) AT={12*tclk-50p}
.meas tran v8_S9 FIND V(S9) AT={12*tclk-50p}
.meas tran v8_S10 FIND V(S10) AT={12*tclk-50p}
.meas tran v8_S11 FIND V(S11) AT={12*tclk-50p}
.meas tran v8_S12 FIND V(S12) AT={12*tclk-50p}
.meas tran v8_S13 FIND V(S13) AT={12*tclk-50p}
.meas tran v8_S14 FIND V(S14) AT={12*tclk-50p}
.meas tran v8_S15 FIND V(S15) AT={12*tclk-50p}
.meas tran prod_8 PARAM ((v8_S0>0.4)*1 + (v8_S1>0.4)*2 + (v8_S2>0.4)*4 + (v8_S3>0.4)*8 + (v8_S4>0.4)*16 + (v8_S5>0.4)*32 + (v8_S6>0.4)*64 + (v8_S7>0.4)*128 + (v8_S8>0.4)*256 + (v8_S9>0.4)*512 + (v8_S10>0.4)*1024 + (v8_S11>0.4)*2048 + (v8_S12>0.4)*4096 + (v8_S13>0.4)*8192 + (v8_S14>0.4)*16384 + (v8_S15>0.4)*32768)
.meas tran bad_8 PARAM (abs(prod_8-3600)>0.5)
.meas tran v9_S0 FIND V(S0) AT={13*tclk-50p}
.meas tran v9_S1 FIND V(S1) AT={13*tclk-50p}
.meas tran v9_S2 FIND V(S2) AT={13*tclk-50p}
.meas tran v9_S3 FIND V(S3) AT={13*tclk-50p}
.meas tran v9_S4 FIND V(S4) AT={13*tclk-50p}
.meas tran v9_S5 FIND V(S5) AT={13*tclk-50p}
.meas tran v9_S6 FIND V(S6) AT={13*tclk-50p}
.meas tran v9_S7 FIND V(S7) AT={13*tclk-50p}
.meas tran v9_S8 FIND V(S8) AT={13*tclk-50p}
.meas tran v9_S9 FIND V(S9) AT={13*tclk-50p}
.meas tran v9_S10 FIND V(S10) AT={13*tclk-50p}
.meas tran v9_S11 FIND V(S11) AT={13*tclk-50p}
.meas tran v9_S12 FIND V(S12) AT={13*tclk-50p}
.meas tran v9_S13 FIND V(S13) AT={13*tclk-50p}
.meas tran v9_S14 FIND V(S14) AT={13*tclk-50p}
.meas tran v9_S15 FIND V(S15) AT={13*tclk-50p}
.meas tran prod_9 PARAM ((v9_S0>0.4)*1 + (v9_S1>0.4)*2 + (v9_S2>0.4)*4 + (v9_S3>0.4)*8 + (v9_S4>0.4)*16 + (v9_S5>0.4)*32 + (v9_S6>0.4)*64 + (v9_S7>0.4)*128 + (v9_S8>0.4)*256 + (v9_S9>0.4)*512 + (v9_S10>0.4)*1024 + (v9_S11>0.4)*2048 + (v9_S12>0.4)*4096 + (v9_S13>0.4)*8192 + (v9_S14>0.4)*16384 + (v9_S15>0.4)*32768)
.meas tran bad_9 PARAM (abs(prod_9-16383)>0.5)
.meas tran v10_S0 FIND V(S0) AT={14*tclk-50p}
.meas tran v10_S1 FIND V(S1) AT={14*tclk-50p}
.meas tran v10_S2 FIND V(S2) AT={14*tclk-50p}
.meas tran v10_S3 FIND V(S3) AT={14*tclk-50p}
.meas tran v10_S4 FIND V(S4) AT={14*tclk-50p}
.meas tran v10_S5 FIND V(S5) AT={14*tclk-50p}
.meas tran v10_S6 FIND V(S6) AT={14*tclk-50p}
.meas tran v10_S7 FIND V(S7) AT={14*tclk-50p}
.meas tran v10_S8 FIND V(S8) AT={14*tclk-50p}
.meas tran v10_S9 FIND V(S9) AT={14*tclk-50p}
.meas tran v10_S10 FIND V(S10) AT={14*tclk-50p}
.meas tran v10_S11 FIND V(S11) AT={14*tclk-50p}
.meas tran v10_S12 FIND V(S12) AT={14*tclk-50p}
.meas tran v10_S13 FIND V(S13) AT={14*tclk-50p}
.meas tran v10_S14 FIND V(S14) AT={14*tclk-50p}
.meas tran v10_S15 FIND V(S15) AT={14*tclk-50p}
.meas tran prod_10 PARAM ((v10_S0>0.4)*1 + (v10_S1>0.4)*2 + (v10_S2>0.4)*4 + (v10_S3>0.4)*8 + (v10_S4>0.4)*16 + (v10_S5>0.4)*32 + (v10_S6>0.4)*64 + (v10_S7>0.4)*128 + (v10_S8>0.4)*256 + (v10_S9>0.4)*512 + (v10_S10>0.4)*1024 + (v10_S11>0.4)*2048 + (v10_S12>0.4)*4096 + (v10_S13>0.4)*8192 + (v10_S14>0.4)*16384 + (v10_S15>0.4)*32768)
.meas tran bad_10 PARAM (abs(prod_10-1)>0.5)
.meas tran v11_S0 FIND V(S0) AT={15*tclk-50p}
.meas tran v11_S1 FIND V(S1) AT={15*tclk-50p}
.meas tran v11_S2 FIND V(S2) AT={15*tclk-50p}
.meas tran v11_S3 FIND V(S3) AT={15*tclk-50p}
.meas tran v11_S4 FIND V(S4) AT={15*tclk-50p}
.meas tran v11_S5 FIND V(S5) AT={15*tclk-50p}
.meas tran v11_S6 FIND V(S6) AT={15*tclk-50p}
.meas tran v11_S7 FIND V(S7) AT={15*tclk-50p}
.meas tran v11_S8 FIND V(S8) AT={15*tclk-50p}
.meas tran v11_S9 FIND V(S9) AT={15*tclk-50p}
.meas tran v11_S10 FIND V(S10) AT={15*tclk-50p}
.meas tran v11_S11 FIND V(S11) AT={15*tclk-50p}
.meas tran v11_S12 FIND V(S12) AT={15*tclk-50p}
.meas tran v11_S13 FIND V(S13) AT={15*tclk-50p}
.meas tran v11_S14 FIND V(S14) AT={15*tclk-50p}
.meas tran v11_S15 FIND V(S15) AT={15*tclk-50p}
.meas tran prod_11 PARAM ((v11_S0>0.4)*1 + (v11_S1>0.4)*2 + (v11_S2>0.4)*4 + (v11_S3>0.4)*8 + (v11_S4>0.4)*16 + (v11_S5>0.4)*32 + (v11_S6>0.4)*64 + (v11_S7>0.4)*128 + (v11_S8>0.4)*256 + (v11_S9>0.4)*512 + (v11_S10>0.4)*1024 + (v11_S11>0.4)*2048 + (v11_S12>0.4)*4096 + (v11_S13>0.4)*8192 + (v11_S14>0.4)*16384 + (v11_S15>0.4)*32768)
.meas tran bad_11 PARAM (abs(prod_11-0)>0.5)
.meas tran v12_S0 FIND V(S0) AT={16*tclk-50p}
.meas tran v12_S1 FIND V(S1) AT={16*tclk-50p}
.meas tran v12_S2 FIND V(S2) AT={16*tclk-50p}
.meas tran v12_S3 FIND V(S3) AT={16*tclk-50p}
.meas tran v12_S4 FIND V(S4) AT={16*tclk-50p}
.meas tran v12_S5 FIND V(S5) AT={16*tclk-50p}
.meas tran v12_S6 FIND V(S6) AT={16*tclk-50p}
.meas tran v12_S7 FIND V(S7) AT={16*tclk-50p}
.meas tran v12_S8 FIND V(S8) AT={16*tclk-50p}
.meas tran v12_S9 FIND V(S9) AT={16*tclk-50p}
.meas tran v12_S10 FIND V(S10) AT={16*tclk-50p}
.meas tran v12_S11 FIND V(S11) AT={16*tclk-50p}
.meas tran v12_S12 FIND V(S12) AT={16*tclk-50p}
.meas tran v12_S13 FIND V(S13) AT={16*tclk-50p}
.meas tran v12_S14 FIND V(S14) AT={16*tclk-50p}
.meas tran v12_S15 FIND V(S15) AT={16*tclk-50p}
.meas tran prod_12 PARAM ((v12_S0>0.4)*1 + (v12_S1>0.4)*2 + (v12_S2>0.4)*4 + (v12_S3>0.4)*8 + (v12_S4>0.4)*16 + (v12_S5>0.4)*32 + (v12_S6>0.4)*64 + (v12_S7>0.4)*128 + (v12_S8>0.4)*256 + (v12_S9>0.4)*512 + (v12_S10>0.4)*1024 + (v12_S11>0.4)*2048 + (v12_S12>0.4)*4096 + (v12_S13>0.4)*8192 + (v12_S14>0.4)*16384 + (v12_S15>0.4)*32768)
.meas tran bad_12 PARAM (abs(prod_12-0)>0.5)
.meas tran v13_S0 FIND V(S0) AT={17*tclk-50p}
.meas tran v13_S1 FIND V(S1) AT={17*tclk-50p}
.meas tran v13_S2 FIND V(S2) AT={17*tclk-50p}
.meas tran v13_S3 FIND V(S3) AT={17*tclk-50p}
.meas tran v13_S4 FIND V(S4) AT={17*tclk-50p}
.meas tran v13_S5 FIND V(S5) AT={17*tclk-50p}
.meas tran v13_S6 FIND V(S6) AT={17*tclk-50p}
.meas tran v13_S7 FIND V(S7) AT={17*tclk-50p}
.meas tran v13_S8 FIND V(S8) AT={17*tclk-50p}
.meas tran v13_S9 FIND V(S9) AT={17*tclk-50p}
.meas tran v13_S10 FIND V(S10) AT={17*tclk-50p}
.meas tran v13_S11 FIND V(S11) AT={17*tclk-50p}
.meas tran v13_S12 FIND V(S12) AT={17*tclk-50p}
.meas tran v13_S13 FIND V(S13) AT={17*tclk-50p}
.meas tran v13_S14 FIND V(S14) AT={17*tclk-50p}
.meas tran v13_S15 FIND V(S15) AT={17*tclk-50p}
.meas tran prod_13 PARAM ((v13_S0>0.4)*1 + (v13_S1>0.4)*2 + (v13_S2>0.4)*4 + (v13_S3>0.4)*8 + (v13_S4>0.4)*16 + (v13_S5>0.4)*32 + (v13_S6>0.4)*64 + (v13_S7>0.4)*128 + (v13_S8>0.4)*256 + (v13_S9>0.4)*512 + (v13_S10>0.4)*1024 + (v13_S11>0.4)*2048 + (v13_S12>0.4)*4096 + (v13_S13>0.4)*8192 + (v13_S14>0.4)*16384 + (v13_S15>0.4)*32768)
.meas tran bad_13 PARAM (abs(prod_13-20000)>0.5)
.meas tran v14_S0 FIND V(S0) AT={18*tclk-50p}
.meas tran v14_S1 FIND V(S1) AT={18*tclk-50p}
.meas tran v14_S2 FIND V(S2) AT={18*tclk-50p}
.meas tran v14_S3 FIND V(S3) AT={18*tclk-50p}
.meas tran v14_S4 FIND V(S4) AT={18*tclk-50p}
.meas tran v14_S5 FIND V(S5) AT={18*tclk-50p}
.meas tran v14_S6 FIND V(S6) AT={18*tclk-50p}
.meas tran v14_S7 FIND V(S7) AT={18*tclk-50p}
.meas tran v14_S8 FIND V(S8) AT={18*tclk-50p}
.meas tran v14_S9 FIND V(S9) AT={18*tclk-50p}
.meas tran v14_S10 FIND V(S10) AT={18*tclk-50p}
.meas tran v14_S11 FIND V(S11) AT={18*tclk-50p}
.meas tran v14_S12 FIND V(S12) AT={18*tclk-50p}
.meas tran v14_S13 FIND V(S13) AT={18*tclk-50p}
.meas tran v14_S14 FIND V(S14) AT={18*tclk-50p}
.meas tran v14_S15 FIND V(S15) AT={18*tclk-50p}
.meas tran prod_14 PARAM ((v14_S0>0.4)*1 + (v14_S1>0.4)*2 + (v14_S2>0.4)*4 + (v14_S3>0.4)*8 + (v14_S4>0.4)*16 + (v14_S5>0.4)*32 + (v14_S6>0.4)*64 + (v14_S7>0.4)*128 + (v14_S8>0.4)*256 + (v14_S9>0.4)*512 + (v14_S10>0.4)*1024 + (v14_S11>0.4)*2048 + (v14_S12>0.4)*4096 + (v14_S13>0.4)*8192 + (v14_S14>0.4)*16384 + (v14_S15>0.4)*32768)
.meas tran bad_14 PARAM (abs(prod_14-20000)>0.5)
.meas tran v15_S0 FIND V(S0) AT={19*tclk-50p}
.meas tran v15_S1 FIND V(S1) AT={19*tclk-50p}
.meas tran v15_S2 FIND V(S2) AT={19*tclk-50p}
.meas tran v15_S3 FIND V(S3) AT={19*tclk-50p}
.meas tran v15_S4 FIND V(S4) AT={19*tclk-50p}
.meas tran v15_S5 FIND V(S5) AT={19*tclk-50p}
.meas tran v15_S6 FIND V(S6) AT={19*tclk-50p}
.meas tran v15_S7 FIND V(S7) AT={19*tclk-50p}
.meas tran v15_S8 FIND V(S8) AT={19*tclk-50p}
.meas tran v15_S9 FIND V(S9) AT={19*tclk-50p}
.meas tran v15_S10 FIND V(S10) AT={19*tclk-50p}
.meas tran v15_S11 FIND V(S11) AT={19*tclk-50p}
.meas tran v15_S12 FIND V(S12) AT={19*tclk-50p}
.meas tran v15_S13 FIND V(S13) AT={19*tclk-50p}
.meas tran v15_S14 FIND V(S14) AT={19*tclk-50p}
.meas tran v15_S15 FIND V(S15) AT={19*tclk-50p}
.meas tran prod_15 PARAM ((v15_S0>0.4)*1 + (v15_S1>0.4)*2 + (v15_S2>0.4)*4 + (v15_S3>0.4)*8 + (v15_S4>0.4)*16 + (v15_S5>0.4)*32 + (v15_S6>0.4)*64 + (v15_S7>0.4)*128 + (v15_S8>0.4)*256 + (v15_S9>0.4)*512 + (v15_S10>0.4)*1024 + (v15_S11>0.4)*2048 + (v15_S12>0.4)*4096 + (v15_S13>0.4)*8192 + (v15_S14>0.4)*16384 + (v15_S15>0.4)*32768)
.meas tran bad_15 PARAM (abs(prod_15-384)>0.5)
.meas tran v16_S0 FIND V(S0) AT={20*tclk-50p}
.meas tran v16_S1 FIND V(S1) AT={20*tclk-50p}
.meas tran v16_S2 FIND V(S2) AT={20*tclk-50p}
.meas tran v16_S3 FIND V(S3) AT={20*tclk-50p}
.meas tran v16_S4 FIND V(S4) AT={20*tclk-50p}
.meas tran v16_S5 FIND V(S5) AT={20*tclk-50p}
.meas tran v16_S6 FIND V(S6) AT={20*tclk-50p}
.meas tran v16_S7 FIND V(S7) AT={20*tclk-50p}
.meas tran v16_S8 FIND V(S8) AT={20*tclk-50p}
.meas tran v16_S9 FIND V(S9) AT={20*tclk-50p}
.meas tran v16_S10 FIND V(S10) AT={20*tclk-50p}
.meas tran v16_S11 FIND V(S11) AT={20*tclk-50p}
.meas tran v16_S12 FIND V(S12) AT={20*tclk-50p}
.meas tran v16_S13 FIND V(S13) AT={20*tclk-50p}
.meas tran v16_S14 FIND V(S14) AT={20*tclk-50p}
.meas tran v16_S15 FIND V(S15) AT={20*tclk-50p}
.meas tran prod_16 PARAM ((v16_S0>0.4)*1 + (v16_S1>0.4)*2 + (v16_S2>0.4)*4 + (v16_S3>0.4)*8 + (v16_S4>0.4)*16 + (v16_S5>0.4)*32 + (v16_S6>0.4)*64 + (v16_S7>0.4)*128 + (v16_S8>0.4)*256 + (v16_S9>0.4)*512 + (v16_S10>0.4)*1024 + (v16_S11>0.4)*2048 + (v16_S12>0.4)*4096 + (v16_S13>0.4)*8192 + (v16_S14>0.4)*16384 + (v16_S15>0.4)*32768)
.meas tran bad_16 PARAM (abs(prod_16-22320)>0.5)
.meas tran v17_S0 FIND V(S0) AT={21*tclk-50p}
.meas tran v17_S1 FIND V(S1) AT={21*tclk-50p}
.meas tran v17_S2 FIND V(S2) AT={21*tclk-50p}
.meas tran v17_S3 FIND V(S3) AT={21*tclk-50p}
.meas tran v17_S4 FIND V(S4) AT={21*tclk-50p}
.meas tran v17_S5 FIND V(S5) AT={21*tclk-50p}
.meas tran v17_S6 FIND V(S6) AT={21*tclk-50p}
.meas tran v17_S7 FIND V(S7) AT={21*tclk-50p}
.meas tran v17_S8 FIND V(S8) AT={21*tclk-50p}
.meas tran v17_S9 FIND V(S9) AT={21*tclk-50p}
.meas tran v17_S10 FIND V(S10) AT={21*tclk-50p}
.meas tran v17_S11 FIND V(S11) AT={21*tclk-50p}
.meas tran v17_S12 FIND V(S12) AT={21*tclk-50p}
.meas tran v17_S13 FIND V(S13) AT={21*tclk-50p}
.meas tran v17_S14 FIND V(S14) AT={21*tclk-50p}
.meas tran v17_S15 FIND V(S15) AT={21*tclk-50p}
.meas tran prod_17 PARAM ((v17_S0>0.4)*1 + (v17_S1>0.4)*2 + (v17_S2>0.4)*4 + (v17_S3>0.4)*8 + (v17_S4>0.4)*16 + (v17_S5>0.4)*32 + (v17_S6>0.4)*64 + (v17_S7>0.4)*128 + (v17_S8>0.4)*256 + (v17_S9>0.4)*512 + (v17_S10>0.4)*1024 + (v17_S11>0.4)*2048 + (v17_S12>0.4)*4096 + (v17_S13>0.4)*8192 + (v17_S14>0.4)*16384 + (v17_S15>0.4)*32768)
.meas tran bad_17 PARAM (abs(prod_17-15810)>0.5)
.meas tran v18_S0 FIND V(S0) AT={22*tclk-50p}
.meas tran v18_S1 FIND V(S1) AT={22*tclk-50p}
.meas tran v18_S2 FIND V(S2) AT={22*tclk-50p}
.meas tran v18_S3 FIND V(S3) AT={22*tclk-50p}
.meas tran v18_S4 FIND V(S4) AT={22*tclk-50p}
.meas tran v18_S5 FIND V(S5) AT={22*tclk-50p}
.meas tran v18_S6 FIND V(S6) AT={22*tclk-50p}
.meas tran v18_S7 FIND V(S7) AT={22*tclk-50p}
.meas tran v18_S8 FIND V(S8) AT={22*tclk-50p}
.meas tran v18_S9 FIND V(S9) AT={22*tclk-50p}
.meas tran v18_S10 FIND V(S10) AT={22*tclk-50p}
.meas tran v18_S11 FIND V(S11) AT={22*tclk-50p}
.meas tran v18_S12 FIND V(S12) AT={22*tclk-50p}
.meas tran v18_S13 FIND V(S13) AT={22*tclk-50p}
.meas tran v18_S14 FIND V(S14) AT={22*tclk-50p}
.meas tran v18_S15 FIND V(S15) AT={22*tclk-50p}
.meas tran prod_18 PARAM ((v18_S0>0.4)*1 + (v18_S1>0.4)*2 + (v18_S2>0.4)*4 + (v18_S3>0.4)*8 + (v18_S4>0.4)*16 + (v18_S5>0.4)*32 + (v18_S6>0.4)*64 + (v18_S7>0.4)*128 + (v18_S8>0.4)*256 + (v18_S9>0.4)*512 + (v18_S10>0.4)*1024 + (v18_S11>0.4)*2048 + (v18_S12>0.4)*4096 + (v18_S13>0.4)*8192 + (v18_S14>0.4)*16384 + (v18_S15>0.4)*32768)
.meas tran bad_18 PARAM (abs(prod_18-28215)>0.5)
.meas tran v19_S0 FIND V(S0) AT={23*tclk-50p}
.meas tran v19_S1 FIND V(S1) AT={23*tclk-50p}
.meas tran v19_S2 FIND V(S2) AT={23*tclk-50p}
.meas tran v19_S3 FIND V(S3) AT={23*tclk-50p}
.meas tran v19_S4 FIND V(S4) AT={23*tclk-50p}
.meas tran v19_S5 FIND V(S5) AT={23*tclk-50p}
.meas tran v19_S6 FIND V(S6) AT={23*tclk-50p}
.meas tran v19_S7 FIND V(S7) AT={23*tclk-50p}
.meas tran v19_S8 FIND V(S8) AT={23*tclk-50p}
.meas tran v19_S9 FIND V(S9) AT={23*tclk-50p}
.meas tran v19_S10 FIND V(S10) AT={23*tclk-50p}
.meas tran v19_S11 FIND V(S11) AT={23*tclk-50p}
.meas tran v19_S12 FIND V(S12) AT={23*tclk-50p}
.meas tran v19_S13 FIND V(S13) AT={23*tclk-50p}
.meas tran v19_S14 FIND V(S14) AT={23*tclk-50p}
.meas tran v19_S15 FIND V(S15) AT={23*tclk-50p}
.meas tran prod_19 PARAM ((v19_S0>0.4)*1 + (v19_S1>0.4)*2 + (v19_S2>0.4)*4 + (v19_S3>0.4)*8 + (v19_S4>0.4)*16 + (v19_S5>0.4)*32 + (v19_S6>0.4)*64 + (v19_S7>0.4)*128 + (v19_S8>0.4)*256 + (v19_S9>0.4)*512 + (v19_S10>0.4)*1024 + (v19_S11>0.4)*2048 + (v19_S12>0.4)*4096 + (v19_S13>0.4)*8192 + (v19_S14>0.4)*16384 + (v19_S15>0.4)*32768)
.meas tran bad_19 PARAM (abs(prod_19-31875)>0.5)
.meas tran v20_S0 FIND V(S0) AT={24*tclk-50p}
.meas tran v20_S1 FIND V(S1) AT={24*tclk-50p}
.meas tran v20_S2 FIND V(S2) AT={24*tclk-50p}
.meas tran v20_S3 FIND V(S3) AT={24*tclk-50p}
.meas tran v20_S4 FIND V(S4) AT={24*tclk-50p}
.meas tran v20_S5 FIND V(S5) AT={24*tclk-50p}
.meas tran v20_S6 FIND V(S6) AT={24*tclk-50p}
.meas tran v20_S7 FIND V(S7) AT={24*tclk-50p}
.meas tran v20_S8 FIND V(S8) AT={24*tclk-50p}
.meas tran v20_S9 FIND V(S9) AT={24*tclk-50p}
.meas tran v20_S10 FIND V(S10) AT={24*tclk-50p}
.meas tran v20_S11 FIND V(S11) AT={24*tclk-50p}
.meas tran v20_S12 FIND V(S12) AT={24*tclk-50p}
.meas tran v20_S13 FIND V(S13) AT={24*tclk-50p}
.meas tran v20_S14 FIND V(S14) AT={24*tclk-50p}
.meas tran v20_S15 FIND V(S15) AT={24*tclk-50p}
.meas tran prod_20 PARAM ((v20_S0>0.4)*1 + (v20_S1>0.4)*2 + (v20_S2>0.4)*4 + (v20_S3>0.4)*8 + (v20_S4>0.4)*16 + (v20_S5>0.4)*32 + (v20_S6>0.4)*64 + (v20_S7>0.4)*128 + (v20_S8>0.4)*256 + (v20_S9>0.4)*512 + (v20_S10>0.4)*1024 + (v20_S11>0.4)*2048 + (v20_S12>0.4)*4096 + (v20_S13>0.4)*8192 + (v20_S14>0.4)*16384 + (v20_S15>0.4)*32768)
.meas tran bad_20 PARAM (abs(prod_20-38372)>0.5)
.meas tran v21_S0 FIND V(S0) AT={25*tclk-50p}
.meas tran v21_S1 FIND V(S1) AT={25*tclk-50p}
.meas tran v21_S2 FIND V(S2) AT={25*tclk-50p}
.meas tran v21_S3 FIND V(S3) AT={25*tclk-50p}
.meas tran v21_S4 FIND V(S4) AT={25*tclk-50p}
.meas tran v21_S5 FIND V(S5) AT={25*tclk-50p}
.meas tran v21_S6 FIND V(S6) AT={25*tclk-50p}
.meas tran v21_S7 FIND V(S7) AT={25*tclk-50p}
.meas tran v21_S8 FIND V(S8) AT={25*tclk-50p}
.meas tran v21_S9 FIND V(S9) AT={25*tclk-50p}
.meas tran v21_S10 FIND V(S10) AT={25*tclk-50p}
.meas tran v21_S11 FIND V(S11) AT={25*tclk-50p}
.meas tran v21_S12 FIND V(S12) AT={25*tclk-50p}
.meas tran v21_S13 FIND V(S13) AT={25*tclk-50p}
.meas tran v21_S14 FIND V(S14) AT={25*tclk-50p}
.meas tran v21_S15 FIND V(S15) AT={25*tclk-50p}
.meas tran prod_21 PARAM ((v21_S0>0.4)*1 + (v21_S1>0.4)*2 + (v21_S2>0.4)*4 + (v21_S3>0.4)*8 + (v21_S4>0.4)*16 + (v21_S5>0.4)*32 + (v21_S6>0.4)*64 + (v21_S7>0.4)*128 + (v21_S8>0.4)*256 + (v21_S9>0.4)*512 + (v21_S10>0.4)*1024 + (v21_S11>0.4)*2048 + (v21_S12>0.4)*4096 + (v21_S13>0.4)*8192 + (v21_S14>0.4)*16384 + (v21_S15>0.4)*32768)
.meas tran bad_21 PARAM (abs(prod_21-17538)>0.5)
.meas tran v22_S0 FIND V(S0) AT={26*tclk-50p}
.meas tran v22_S1 FIND V(S1) AT={26*tclk-50p}
.meas tran v22_S2 FIND V(S2) AT={26*tclk-50p}
.meas tran v22_S3 FIND V(S3) AT={26*tclk-50p}
.meas tran v22_S4 FIND V(S4) AT={26*tclk-50p}
.meas tran v22_S5 FIND V(S5) AT={26*tclk-50p}
.meas tran v22_S6 FIND V(S6) AT={26*tclk-50p}
.meas tran v22_S7 FIND V(S7) AT={26*tclk-50p}
.meas tran v22_S8 FIND V(S8) AT={26*tclk-50p}
.meas tran v22_S9 FIND V(S9) AT={26*tclk-50p}
.meas tran v22_S10 FIND V(S10) AT={26*tclk-50p}
.meas tran v22_S11 FIND V(S11) AT={26*tclk-50p}
.meas tran v22_S12 FIND V(S12) AT={26*tclk-50p}
.meas tran v22_S13 FIND V(S13) AT={26*tclk-50p}
.meas tran v22_S14 FIND V(S14) AT={26*tclk-50p}
.meas tran v22_S15 FIND V(S15) AT={26*tclk-50p}
.meas tran prod_22 PARAM ((v22_S0>0.4)*1 + (v22_S1>0.4)*2 + (v22_S2>0.4)*4 + (v22_S3>0.4)*8 + (v22_S4>0.4)*16 + (v22_S5>0.4)*32 + (v22_S6>0.4)*64 + (v22_S7>0.4)*128 + (v22_S8>0.4)*256 + (v22_S9>0.4)*512 + (v22_S10>0.4)*1024 + (v22_S11>0.4)*2048 + (v22_S12>0.4)*4096 + (v22_S13>0.4)*8192 + (v22_S14>0.4)*16384 + (v22_S15>0.4)*32768)
.meas tran bad_22 PARAM (abs(prod_22-6422)>0.5)
.meas tran v23_S0 FIND V(S0) AT={27*tclk-50p}
.meas tran v23_S1 FIND V(S1) AT={27*tclk-50p}
.meas tran v23_S2 FIND V(S2) AT={27*tclk-50p}
.meas tran v23_S3 FIND V(S3) AT={27*tclk-50p}
.meas tran v23_S4 FIND V(S4) AT={27*tclk-50p}
.meas tran v23_S5 FIND V(S5) AT={27*tclk-50p}
.meas tran v23_S6 FIND V(S6) AT={27*tclk-50p}
.meas tran v23_S7 FIND V(S7) AT={27*tclk-50p}
.meas tran v23_S8 FIND V(S8) AT={27*tclk-50p}
.meas tran v23_S9 FIND V(S9) AT={27*tclk-50p}
.meas tran v23_S10 FIND V(S10) AT={27*tclk-50p}
.meas tran v23_S11 FIND V(S11) AT={27*tclk-50p}
.meas tran v23_S12 FIND V(S12) AT={27*tclk-50p}
.meas tran v23_S13 FIND V(S13) AT={27*tclk-50p}
.meas tran v23_S14 FIND V(S14) AT={27*tclk-50p}
.meas tran v23_S15 FIND V(S15) AT={27*tclk-50p}
.meas tran prod_23 PARAM ((v23_S0>0.4)*1 + (v23_S1>0.4)*2 + (v23_S2>0.4)*4 + (v23_S3>0.4)*8 + (v23_S4>0.4)*16 + (v23_S5>0.4)*32 + (v23_S6>0.4)*64 + (v23_S7>0.4)*128 + (v23_S8>0.4)*256 + (v23_S9>0.4)*512 + (v23_S10>0.4)*1024 + (v23_S11>0.4)*2048 + (v23_S12>0.4)*4096 + (v23_S13>0.4)*8192 + (v23_S14>0.4)*16384 + (v23_S15>0.4)*32768)
.meas tran bad_23 PARAM (abs(prod_23-25095)>0.5)
.meas tran errors PARAM (bad_0+bad_1+bad_2+bad_3+bad_4+bad_5+bad_6+bad_7+bad_8+bad_9+bad_10+bad_11+bad_12+bad_13+bad_14+bad_15+bad_16+bad_17+bad_18+bad_19+bad_20+bad_21+bad_22+bad_23)   ; wrong products at this clock period (of 24)
