* test_CSM_table: 96 8-bit input pairs, one every tclk; the output is sampled 50 ps before the next vector. Sweeping tclk shows how many results are WRONG because the CSM is too slow.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param tclk=2n
.step param tclk list 2n 1.4n 1.1n 0.9n 0.7n
vA0 A0 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {7*tclk} 0 {7*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {9*tclk} 0 {9*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {15*tclk} 0 {15*tclk+100p} 0.8 {16*tclk} 0.8 {16*tclk+100p} 0 {17*tclk} 0 {17*tclk+100p} 0.8 {25*tclk} 0.8 {25*tclk+100p} 0 {28*tclk} 0 {28*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {33*tclk} 0 {33*tclk+100p} 0.8 {35*tclk} 0.8 {35*tclk+100p} 0 {36*tclk} 0 {36*tclk+100p} 0.8 {39*tclk} 0.8 {39*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {42*tclk} 0.8 {42*tclk+100p} 0 {45*tclk} 0 {45*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {49*tclk} 0.8 {49*tclk+100p} 0 {50*tclk} 0 {50*tclk+100p} 0.8 {51*tclk} 0.8 {51*tclk+100p} 0 {52*tclk} 0 {52*tclk+100p} 0.8 {53*tclk} 0.8 {53*tclk+100p} 0 {56*tclk} 0 {56*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {76*tclk} 0.8 {76*tclk+100p} 0 {78*tclk} 0 {78*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {84*tclk} 0 {84*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {88*tclk} 0 {88*tclk+100p} 0.8 {93*tclk} 0.8 {93*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8 {95*tclk} 0.8 {95*tclk+100p} 0)
vB0 B0 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {5*tclk} 0.8 {5*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {7*tclk} 0.8 {7*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {11*tclk} 0.8 {11*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {13*tclk} 0.8 {13*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {17*tclk} 0.8 {17*tclk+100p} 0 {18*tclk} 0 {18*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {23*tclk} 0 {23*tclk+100p} 0.8 {24*tclk} 0.8 {24*tclk+100p} 0 {25*tclk} 0 {25*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {35*tclk} 0 {35*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {39*tclk} 0.8 {39*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {42*tclk} 0.8 {42*tclk+100p} 0 {46*tclk} 0 {46*tclk+100p} 0.8 {48*tclk} 0.8 {48*tclk+100p} 0 {51*tclk} 0 {51*tclk+100p} 0.8 {54*tclk} 0.8 {54*tclk+100p} 0 {59*tclk} 0 {59*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {66*tclk} 0.8 {66*tclk+100p} 0 {68*tclk} 0 {68*tclk+100p} 0.8 {69*tclk} 0.8 {69*tclk+100p} 0 {70*tclk} 0 {70*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {74*tclk} 0.8 {74*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {79*tclk} 0.8 {79*tclk+100p} 0 {82*tclk} 0 {82*tclk+100p} 0.8 {83*tclk} 0.8 {83*tclk+100p} 0 {86*tclk} 0 {86*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {90*tclk} 0 {90*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8)
vA1 A1 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {9*tclk} 0 {9*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {15*tclk} 0 {15*tclk+100p} 0.8 {16*tclk} 0.8 {16*tclk+100p} 0 {17*tclk} 0 {17*tclk+100p} 0.8 {18*tclk} 0.8 {18*tclk+100p} 0 {21*tclk} 0 {21*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {24*tclk} 0 {24*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {31*tclk} 0 {31*tclk+100p} 0.8 {32*tclk} 0.8 {32*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {39*tclk} 0 {39*tclk+100p} 0.8 {40*tclk} 0.8 {40*tclk+100p} 0 {44*tclk} 0 {44*tclk+100p} 0.8 {47*tclk} 0.8 {47*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {60*tclk} 0.8 {60*tclk+100p} 0 {63*tclk} 0 {63*tclk+100p} 0.8 {66*tclk} 0.8 {66*tclk+100p} 0 {74*tclk} 0 {74*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {80*tclk} 0.8 {80*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {84*tclk} 0 {84*tclk+100p} 0.8 {85*tclk} 0.8 {85*tclk+100p} 0 {87*tclk} 0 {87*tclk+100p} 0.8 {90*tclk} 0.8 {90*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8 {94*tclk} 0.8 {94*tclk+100p} 0 {95*tclk} 0 {95*tclk+100p} 0.8)
vB1 B1 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {9*tclk} 0.8 {9*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {13*tclk} 0.8 {13*tclk+100p} 0 {17*tclk} 0 {17*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {21*tclk} 0 {21*tclk+100p} 0.8 {24*tclk} 0.8 {24*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {29*tclk} 0.8 {29*tclk+100p} 0 {30*tclk} 0 {30*tclk+100p} 0.8 {33*tclk} 0.8 {33*tclk+100p} 0 {35*tclk} 0 {35*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {42*tclk} 0.8 {42*tclk+100p} 0 {43*tclk} 0 {43*tclk+100p} 0.8 {44*tclk} 0.8 {44*tclk+100p} 0 {45*tclk} 0 {45*tclk+100p} 0.8 {47*tclk} 0.8 {47*tclk+100p} 0 {48*tclk} 0 {48*tclk+100p} 0.8 {50*tclk} 0.8 {50*tclk+100p} 0 {51*tclk} 0 {51*tclk+100p} 0.8 {52*tclk} 0.8 {52*tclk+100p} 0 {55*tclk} 0 {55*tclk+100p} 0.8 {56*tclk} 0.8 {56*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {59*tclk} 0.8 {59*tclk+100p} 0 {60*tclk} 0 {60*tclk+100p} 0.8 {64*tclk} 0.8 {64*tclk+100p} 0 {68*tclk} 0 {68*tclk+100p} 0.8 {69*tclk} 0.8 {69*tclk+100p} 0 {71*tclk} 0 {71*tclk+100p} 0.8 {72*tclk} 0.8 {72*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {74*tclk} 0.8 {74*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {77*tclk} 0.8 {77*tclk+100p} 0 {79*tclk} 0 {79*tclk+100p} 0.8 {80*tclk} 0.8 {80*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {83*tclk} 0.8 {83*tclk+100p} 0 {85*tclk} 0 {85*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {89*tclk} 0 {89*tclk+100p} 0.8 {94*tclk} 0.8 {94*tclk+100p} 0)
vA2 A2 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {5*tclk} 0 {5*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {7*tclk} 0 {7*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {9*tclk} 0 {9*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {13*tclk} 0 {13*tclk+100p} 0.8 {14*tclk} 0.8 {14*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {31*tclk} 0 {31*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {39*tclk} 0 {39*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {44*tclk} 0 {44*tclk+100p} 0.8 {45*tclk} 0.8 {45*tclk+100p} 0 {46*tclk} 0 {46*tclk+100p} 0.8 {47*tclk} 0.8 {47*tclk+100p} 0 {50*tclk} 0 {50*tclk+100p} 0.8 {51*tclk} 0.8 {51*tclk+100p} 0 {52*tclk} 0 {52*tclk+100p} 0.8 {54*tclk} 0.8 {54*tclk+100p} 0 {55*tclk} 0 {55*tclk+100p} 0.8 {58*tclk} 0.8 {58*tclk+100p} 0 {59*tclk} 0 {59*tclk+100p} 0.8 {60*tclk} 0.8 {60*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {63*tclk} 0.8 {63*tclk+100p} 0 {65*tclk} 0 {65*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {69*tclk} 0 {69*tclk+100p} 0.8 {70*tclk} 0.8 {70*tclk+100p} 0 {71*tclk} 0 {71*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {79*tclk} 0.8 {79*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {84*tclk} 0 {84*tclk+100p} 0.8 {87*tclk} 0.8 {87*tclk+100p} 0 {91*tclk} 0 {91*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8)
vB2 B2 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {5*tclk} 0.8 {5*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {7*tclk} 0.8 {7*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {9*tclk} 0.8 {9*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {13*tclk} 0.8 {13*tclk+100p} 0 {14*tclk} 0 {14*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {29*tclk} 0.8 {29*tclk+100p} 0 {30*tclk} 0 {30*tclk+100p} 0.8 {31*tclk} 0.8 {31*tclk+100p} 0 {36*tclk} 0 {36*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {41*tclk} 0 {41*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {58*tclk} 0.8 {58*tclk+100p} 0 {59*tclk} 0 {59*tclk+100p} 0.8 {60*tclk} 0.8 {60*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {63*tclk} 0.8 {63*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {65*tclk} 0.8 {65*tclk+100p} 0 {66*tclk} 0 {66*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {79*tclk} 0.8 {79*tclk+100p} 0 {80*tclk} 0 {80*tclk+100p} 0.8 {81*tclk} 0.8 {81*tclk+100p} 0 {84*tclk} 0 {84*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {87*tclk} 0 {87*tclk+100p} 0.8 {91*tclk} 0.8 {91*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8 {95*tclk} 0.8 {95*tclk+100p} 0)
vA3 A3 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {9*tclk} 0 {9*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {14*tclk} 0 {14*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {17*tclk} 0 {17*tclk+100p} 0.8 {18*tclk} 0.8 {18*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {21*tclk} 0 {21*tclk+100p} 0.8 {25*tclk} 0.8 {25*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {28*tclk} 0.8 {28*tclk+100p} 0 {33*tclk} 0 {33*tclk+100p} 0.8 {34*tclk} 0.8 {34*tclk+100p} 0 {36*tclk} 0 {36*tclk+100p} 0.8 {37*tclk} 0.8 {37*tclk+100p} 0 {38*tclk} 0 {38*tclk+100p} 0.8 {39*tclk} 0.8 {39*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {44*tclk} 0.8 {44*tclk+100p} 0 {45*tclk} 0 {45*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {48*tclk} 0.8 {48*tclk+100p} 0 {49*tclk} 0 {49*tclk+100p} 0.8 {52*tclk} 0.8 {52*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {55*tclk} 0.8 {55*tclk+100p} 0 {56*tclk} 0 {56*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {60*tclk} 0.8 {60*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {63*tclk} 0 {63*tclk+100p} 0.8 {64*tclk} 0.8 {64*tclk+100p} 0 {69*tclk} 0 {69*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {72*tclk} 0 {72*tclk+100p} 0.8 {73*tclk} 0.8 {73*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {80*tclk} 0.8 {80*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {83*tclk} 0 {83*tclk+100p} 0.8 {85*tclk} 0.8 {85*tclk+100p} 0 {88*tclk} 0 {88*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8)
vB3 B3 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {9*tclk} 0.8 {9*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {14*tclk} 0.8 {14*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {17*tclk} 0.8 {17*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {21*tclk} 0 {21*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {23*tclk} 0 {23*tclk+100p} 0.8 {26*tclk} 0.8 {26*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {28*tclk} 0.8 {28*tclk+100p} 0 {29*tclk} 0 {29*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {31*tclk} 0 {31*tclk+100p} 0.8 {32*tclk} 0.8 {32*tclk+100p} 0 {34*tclk} 0 {34*tclk+100p} 0.8 {35*tclk} 0.8 {35*tclk+100p} 0 {38*tclk} 0 {38*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {44*tclk} 0 {44*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {48*tclk} 0.8 {48*tclk+100p} 0 {52*tclk} 0 {52*tclk+100p} 0.8 {53*tclk} 0.8 {53*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {55*tclk} 0.8 {55*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {59*tclk} 0.8 {59*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {66*tclk} 0 {66*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {78*tclk} 0.8 {78*tclk+100p} 0 {79*tclk} 0 {79*tclk+100p} 0.8 {81*tclk} 0.8 {81*tclk+100p} 0 {82*tclk} 0 {82*tclk+100p} 0.8 {83*tclk} 0.8 {83*tclk+100p} 0 {84*tclk} 0 {84*tclk+100p} 0.8 {85*tclk} 0.8 {85*tclk+100p} 0 {86*tclk} 0 {86*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {91*tclk} 0 {91*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8)
vA4 A4 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {5*tclk} 0 {5*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {21*tclk} 0.8 {21*tclk+100p} 0 {25*tclk} 0 {25*tclk+100p} 0.8 {27*tclk} 0.8 {27*tclk+100p} 0 {30*tclk} 0 {30*tclk+100p} 0.8 {31*tclk} 0.8 {31*tclk+100p} 0 {32*tclk} 0 {32*tclk+100p} 0.8 {33*tclk} 0.8 {33*tclk+100p} 0 {34*tclk} 0 {34*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {38*tclk} 0 {38*tclk+100p} 0.8 {40*tclk} 0.8 {40*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {46*tclk} 0 {46*tclk+100p} 0.8 {47*tclk} 0.8 {47*tclk+100p} 0 {49*tclk} 0 {49*tclk+100p} 0.8 {50*tclk} 0.8 {50*tclk+100p} 0 {51*tclk} 0 {51*tclk+100p} 0.8 {53*tclk} 0.8 {53*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {55*tclk} 0.8 {55*tclk+100p} 0 {56*tclk} 0 {56*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {59*tclk} 0.8 {59*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {63*tclk} 0 {63*tclk+100p} 0.8 {64*tclk} 0.8 {64*tclk+100p} 0 {65*tclk} 0 {65*tclk+100p} 0.8 {66*tclk} 0.8 {66*tclk+100p} 0 {67*tclk} 0 {67*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {70*tclk} 0 {70*tclk+100p} 0.8 {72*tclk} 0.8 {72*tclk+100p} 0 {73*tclk} 0 {73*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {77*tclk} 0.8 {77*tclk+100p} 0 {78*tclk} 0 {78*tclk+100p} 0.8 {79*tclk} 0.8 {79*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {87*tclk} 0 {87*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {89*tclk} 0 {89*tclk+100p} 0.8 {90*tclk} 0.8 {90*tclk+100p} 0 {91*tclk} 0 {91*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8 {94*tclk} 0.8 {94*tclk+100p} 0 {95*tclk} 0 {95*tclk+100p} 0.8)
vB4 B4 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {5*tclk} 0.8 {5*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {13*tclk} 0.8 {13*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {17*tclk} 0.8 {17*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {25*tclk} 0 {25*tclk+100p} 0.8 {28*tclk} 0.8 {28*tclk+100p} 0 {31*tclk} 0 {31*tclk+100p} 0.8 {32*tclk} 0.8 {32*tclk+100p} 0 {33*tclk} 0 {33*tclk+100p} 0.8 {34*tclk} 0.8 {34*tclk+100p} 0 {35*tclk} 0 {35*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {39*tclk} 0 {39*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {48*tclk} 0 {48*tclk+100p} 0.8 {49*tclk} 0.8 {49*tclk+100p} 0 {51*tclk} 0 {51*tclk+100p} 0.8 {52*tclk} 0.8 {52*tclk+100p} 0 {53*tclk} 0 {53*tclk+100p} 0.8 {54*tclk} 0.8 {54*tclk+100p} 0 {55*tclk} 0 {55*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {59*tclk} 0.8 {59*tclk+100p} 0 {60*tclk} 0 {60*tclk+100p} 0.8 {61*tclk} 0.8 {61*tclk+100p} 0 {63*tclk} 0 {63*tclk+100p} 0.8 {65*tclk} 0.8 {65*tclk+100p} 0 {66*tclk} 0 {66*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {69*tclk} 0 {69*tclk+100p} 0.8 {72*tclk} 0.8 {72*tclk+100p} 0 {74*tclk} 0 {74*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {77*tclk} 0 {77*tclk+100p} 0.8 {79*tclk} 0.8 {79*tclk+100p} 0 {81*tclk} 0 {81*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {85*tclk} 0 {85*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {87*tclk} 0 {87*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {89*tclk} 0 {89*tclk+100p} 0.8 {90*tclk} 0.8 {90*tclk+100p} 0 {92*tclk} 0 {92*tclk+100p} 0.8 {94*tclk} 0.8 {94*tclk+100p} 0 {95*tclk} 0 {95*tclk+100p} 0.8)
vA5 A5 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {7*tclk} 0.8 {7*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {13*tclk} 0 {13*tclk+100p} 0.8 {14*tclk} 0.8 {14*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {17*tclk} 0.8 {17*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {24*tclk} 0.8 {24*tclk+100p} 0 {26*tclk} 0 {26*tclk+100p} 0.8 {28*tclk} 0.8 {28*tclk+100p} 0 {30*tclk} 0 {30*tclk+100p} 0.8 {32*tclk} 0.8 {32*tclk+100p} 0 {33*tclk} 0 {33*tclk+100p} 0.8 {35*tclk} 0.8 {35*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {45*tclk} 0 {45*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {49*tclk} 0.8 {49*tclk+100p} 0 {51*tclk} 0 {51*tclk+100p} 0.8 {55*tclk} 0.8 {55*tclk+100p} 0 {57*tclk} 0 {57*tclk+100p} 0.8 {58*tclk} 0.8 {58*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {63*tclk} 0.8 {63*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {65*tclk} 0.8 {65*tclk+100p} 0 {66*tclk} 0 {66*tclk+100p} 0.8 {68*tclk} 0.8 {68*tclk+100p} 0 {69*tclk} 0 {69*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {72*tclk} 0 {72*tclk+100p} 0.8 {77*tclk} 0.8 {77*tclk+100p} 0 {79*tclk} 0 {79*tclk+100p} 0.8 {81*tclk} 0.8 {81*tclk+100p} 0 {82*tclk} 0 {82*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {90*tclk} 0 {90*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8)
vB5 B5 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {7*tclk} 0 {7*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {13*tclk} 0.8 {13*tclk+100p} 0 {14*tclk} 0 {14*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {17*tclk} 0 {17*tclk+100p} 0.8 {18*tclk} 0.8 {18*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {22*tclk} 0 {22*tclk+100p} 0.8 {25*tclk} 0.8 {25*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {31*tclk} 0.8 {31*tclk+100p} 0 {32*tclk} 0 {32*tclk+100p} 0.8 {33*tclk} 0.8 {33*tclk+100p} 0 {34*tclk} 0 {34*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {38*tclk} 0 {38*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {44*tclk} 0 {44*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {49*tclk} 0.8 {49*tclk+100p} 0 {50*tclk} 0 {50*tclk+100p} 0.8 {53*tclk} 0.8 {53*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {56*tclk} 0.8 {56*tclk+100p} 0 {57*tclk} 0 {57*tclk+100p} 0.8 {58*tclk} 0.8 {58*tclk+100p} 0 {60*tclk} 0 {60*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {63*tclk} 0 {63*tclk+100p} 0.8 {65*tclk} 0.8 {65*tclk+100p} 0 {66*tclk} 0 {66*tclk+100p} 0.8 {67*tclk} 0.8 {67*tclk+100p} 0 {68*tclk} 0 {68*tclk+100p} 0.8 {69*tclk} 0.8 {69*tclk+100p} 0 {70*tclk} 0 {70*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {78*tclk} 0 {78*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {83*tclk} 0 {83*tclk+100p} 0.8 {84*tclk} 0.8 {84*tclk+100p} 0 {86*tclk} 0 {86*tclk+100p} 0.8 {87*tclk} 0.8 {87*tclk+100p} 0 {88*tclk} 0 {88*tclk+100p} 0.8 {90*tclk} 0.8 {90*tclk+100p} 0 {91*tclk} 0 {91*tclk+100p} 0.8 {93*tclk} 0.8 {93*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8 {95*tclk} 0.8 {95*tclk+100p} 0)
vA6 A6 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {3*tclk} 0 {3*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {5*tclk} 0 {5*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {13*tclk} 0 {13*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {17*tclk} 0.8 {17*tclk+100p} 0 {18*tclk} 0 {18*tclk+100p} 0.8 {20*tclk} 0.8 {20*tclk+100p} 0 {21*tclk} 0 {21*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {23*tclk} 0 {23*tclk+100p} 0.8 {26*tclk} 0.8 {26*tclk+100p} 0 {27*tclk} 0 {27*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {32*tclk} 0 {32*tclk+100p} 0.8 {35*tclk} 0.8 {35*tclk+100p} 0 {39*tclk} 0 {39*tclk+100p} 0.8 {42*tclk} 0.8 {42*tclk+100p} 0 {43*tclk} 0 {43*tclk+100p} 0.8 {45*tclk} 0.8 {45*tclk+100p} 0 {46*tclk} 0 {46*tclk+100p} 0.8 {47*tclk} 0.8 {47*tclk+100p} 0 {49*tclk} 0 {49*tclk+100p} 0.8 {55*tclk} 0.8 {55*tclk+100p} 0 {56*tclk} 0 {56*tclk+100p} 0.8 {58*tclk} 0.8 {58*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {64*tclk} 0.8 {64*tclk+100p} 0 {67*tclk} 0 {67*tclk+100p} 0.8 {69*tclk} 0.8 {69*tclk+100p} 0 {70*tclk} 0 {70*tclk+100p} 0.8 {72*tclk} 0.8 {72*tclk+100p} 0 {79*tclk} 0 {79*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {83*tclk} 0 {83*tclk+100p} 0.8 {91*tclk} 0.8 {91*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8)
vB6 B6 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {2*tclk} 0.8 {2*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {5*tclk} 0.8 {5*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {18*tclk} 0.8 {18*tclk+100p} 0 {19*tclk} 0 {19*tclk+100p} 0.8 {21*tclk} 0.8 {21*tclk+100p} 0 {23*tclk} 0 {23*tclk+100p} 0.8 {25*tclk} 0.8 {25*tclk+100p} 0 {26*tclk} 0 {26*tclk+100p} 0.8 {27*tclk} 0.8 {27*tclk+100p} 0 {30*tclk} 0 {30*tclk+100p} 0.8 {32*tclk} 0.8 {32*tclk+100p} 0 {33*tclk} 0 {33*tclk+100p} 0.8 {36*tclk} 0.8 {36*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {39*tclk} 0 {39*tclk+100p} 0.8 {40*tclk} 0.8 {40*tclk+100p} 0 {41*tclk} 0 {41*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {45*tclk} 0 {45*tclk+100p} 0.8 {48*tclk} 0.8 {48*tclk+100p} 0 {50*tclk} 0 {50*tclk+100p} 0.8 {51*tclk} 0.8 {51*tclk+100p} 0 {54*tclk} 0 {54*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {59*tclk} 0 {59*tclk+100p} 0.8 {60*tclk} 0.8 {60*tclk+100p} 0 {61*tclk} 0 {61*tclk+100p} 0.8 {64*tclk} 0.8 {64*tclk+100p} 0 {65*tclk} 0 {65*tclk+100p} 0.8 {66*tclk} 0.8 {66*tclk+100p} 0 {68*tclk} 0 {68*tclk+100p} 0.8 {73*tclk} 0.8 {73*tclk+100p} 0 {74*tclk} 0 {74*tclk+100p} 0.8 {75*tclk} 0.8 {75*tclk+100p} 0 {77*tclk} 0 {77*tclk+100p} 0.8 {78*tclk} 0.8 {78*tclk+100p} 0 {79*tclk} 0 {79*tclk+100p} 0.8 {82*tclk} 0.8 {82*tclk+100p} 0 {83*tclk} 0 {83*tclk+100p} 0.8 {87*tclk} 0.8 {87*tclk+100p} 0 {88*tclk} 0 {88*tclk+100p} 0.8 {89*tclk} 0.8 {89*tclk+100p} 0 {92*tclk} 0 {92*tclk+100p} 0.8 {93*tclk} 0.8 {93*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8 {95*tclk} 0.8 {95*tclk+100p} 0)
vA7 A7 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {4*tclk} 0.8 {4*tclk+100p} 0 {6*tclk} 0 {6*tclk+100p} 0.8 {7*tclk} 0.8 {7*tclk+100p} 0 {8*tclk} 0 {8*tclk+100p} 0.8 {9*tclk} 0.8 {9*tclk+100p} 0 {11*tclk} 0 {11*tclk+100p} 0.8 {12*tclk} 0.8 {12*tclk+100p} 0 {14*tclk} 0 {14*tclk+100p} 0.8 {15*tclk} 0.8 {15*tclk+100p} 0 {16*tclk} 0 {16*tclk+100p} 0.8 {19*tclk} 0.8 {19*tclk+100p} 0 {20*tclk} 0 {20*tclk+100p} 0.8 {21*tclk} 0.8 {21*tclk+100p} 0 {22*tclk} 0 {22*tclk+100p} 0.8 {23*tclk} 0.8 {23*tclk+100p} 0 {25*tclk} 0 {25*tclk+100p} 0.8 {28*tclk} 0.8 {28*tclk+100p} 0 {29*tclk} 0 {29*tclk+100p} 0.8 {33*tclk} 0.8 {33*tclk+100p} 0 {37*tclk} 0 {37*tclk+100p} 0.8 {38*tclk} 0.8 {38*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {43*tclk} 0.8 {43*tclk+100p} 0 {44*tclk} 0 {44*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {47*tclk} 0 {47*tclk+100p} 0.8 {48*tclk} 0.8 {48*tclk+100p} 0 {55*tclk} 0 {55*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {62*tclk} 0.8 {62*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {65*tclk} 0.8 {65*tclk+100p} 0 {75*tclk} 0 {75*tclk+100p} 0.8 {76*tclk} 0.8 {76*tclk+100p} 0 {82*tclk} 0 {82*tclk+100p} 0.8 {84*tclk} 0.8 {84*tclk+100p} 0 {85*tclk} 0 {85*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {88*tclk} 0 {88*tclk+100p} 0.8 {89*tclk} 0.8 {89*tclk+100p} 0 {90*tclk} 0 {90*tclk+100p} 0.8 {91*tclk} 0.8 {91*tclk+100p} 0 {93*tclk} 0 {93*tclk+100p} 0.8 {94*tclk} 0.8 {94*tclk+100p} 0 {95*tclk} 0 {95*tclk+100p} 0.8)
vB7 B7 gnd PWL(0 0 {1*tclk} 0 {1*tclk+100p} 0.8 {3*tclk} 0.8 {3*tclk+100p} 0 {4*tclk} 0 {4*tclk+100p} 0.8 {6*tclk} 0.8 {6*tclk+100p} 0 {7*tclk} 0 {7*tclk+100p} 0.8 {8*tclk} 0.8 {8*tclk+100p} 0 {9*tclk} 0 {9*tclk+100p} 0.8 {10*tclk} 0.8 {10*tclk+100p} 0 {12*tclk} 0 {12*tclk+100p} 0.8 {14*tclk} 0.8 {14*tclk+100p} 0 {15*tclk} 0 {15*tclk+100p} 0.8 {16*tclk} 0.8 {16*tclk+100p} 0 {18*tclk} 0 {18*tclk+100p} 0.8 {22*tclk} 0.8 {22*tclk+100p} 0 {23*tclk} 0 {23*tclk+100p} 0.8 {24*tclk} 0.8 {24*tclk+100p} 0 {26*tclk} 0 {26*tclk+100p} 0.8 {27*tclk} 0.8 {27*tclk+100p} 0 {28*tclk} 0 {28*tclk+100p} 0.8 {30*tclk} 0.8 {30*tclk+100p} 0 {31*tclk} 0 {31*tclk+100p} 0.8 {34*tclk} 0.8 {34*tclk+100p} 0 {36*tclk} 0 {36*tclk+100p} 0.8 {39*tclk} 0.8 {39*tclk+100p} 0 {40*tclk} 0 {40*tclk+100p} 0.8 {41*tclk} 0.8 {41*tclk+100p} 0 {42*tclk} 0 {42*tclk+100p} 0.8 {46*tclk} 0.8 {46*tclk+100p} 0 {50*tclk} 0 {50*tclk+100p} 0.8 {52*tclk} 0.8 {52*tclk+100p} 0 {53*tclk} 0 {53*tclk+100p} 0.8 {57*tclk} 0.8 {57*tclk+100p} 0 {58*tclk} 0 {58*tclk+100p} 0.8 {59*tclk} 0.8 {59*tclk+100p} 0 {62*tclk} 0 {62*tclk+100p} 0.8 {63*tclk} 0.8 {63*tclk+100p} 0 {64*tclk} 0 {64*tclk+100p} 0.8 {66*tclk} 0.8 {66*tclk+100p} 0 {70*tclk} 0 {70*tclk+100p} 0.8 {71*tclk} 0.8 {71*tclk+100p} 0 {76*tclk} 0 {76*tclk+100p} 0.8 {77*tclk} 0.8 {77*tclk+100p} 0 {80*tclk} 0 {80*tclk+100p} 0.8 {86*tclk} 0.8 {86*tclk+100p} 0 {87*tclk} 0 {87*tclk+100p} 0.8 {88*tclk} 0.8 {88*tclk+100p} 0 {89*tclk} 0 {89*tclk+100p} 0.8 {90*tclk} 0.8 {90*tclk+100p} 0 {91*tclk} 0 {91*tclk+100p} 0.8 {92*tclk} 0.8 {92*tclk+100p} 0 {94*tclk} 0 {94*tclk+100p} 0.8 {95*tclk} 0.8 {95*tclk+100p} 0)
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
.tran 0 {96*tclk} 0 50p uic
* vector k (A,B listed in csm_table_vectors.txt) is applied at k*tclk and sampled at (k+1)*tclk-50p; prod_k = decoded product, err_k = prod_k - A*B
.meas tran v0_S0 FIND V(S0) AT={1*tclk-50p}
.meas tran v0_S1 FIND V(S1) AT={1*tclk-50p}
.meas tran v0_S2 FIND V(S2) AT={1*tclk-50p}
.meas tran v0_S3 FIND V(S3) AT={1*tclk-50p}
.meas tran v0_S4 FIND V(S4) AT={1*tclk-50p}
.meas tran v0_S5 FIND V(S5) AT={1*tclk-50p}
.meas tran v0_S6 FIND V(S6) AT={1*tclk-50p}
.meas tran v0_S7 FIND V(S7) AT={1*tclk-50p}
.meas tran v0_S8 FIND V(S8) AT={1*tclk-50p}
.meas tran v0_S9 FIND V(S9) AT={1*tclk-50p}
.meas tran v0_S10 FIND V(S10) AT={1*tclk-50p}
.meas tran v0_S11 FIND V(S11) AT={1*tclk-50p}
.meas tran v0_S12 FIND V(S12) AT={1*tclk-50p}
.meas tran v0_S13 FIND V(S13) AT={1*tclk-50p}
.meas tran v0_S14 FIND V(S14) AT={1*tclk-50p}
.meas tran v0_S15 FIND V(S15) AT={1*tclk-50p}
.meas tran prod_0 PARAM ((v0_S0>0.4)*1 + (v0_S1>0.4)*2 + (v0_S2>0.4)*4 + (v0_S3>0.4)*8 + (v0_S4>0.4)*16 + (v0_S5>0.4)*32 + (v0_S6>0.4)*64 + (v0_S7>0.4)*128 + (v0_S8>0.4)*256 + (v0_S9>0.4)*512 + (v0_S10>0.4)*1024 + (v0_S11>0.4)*2048 + (v0_S12>0.4)*4096 + (v0_S13>0.4)*8192 + (v0_S14>0.4)*16384 + (v0_S15>0.4)*32768)
.meas tran bad_0 PARAM (abs(prod_0-0)>0.5)
.meas tran v1_S0 FIND V(S0) AT={2*tclk-50p}
.meas tran v1_S1 FIND V(S1) AT={2*tclk-50p}
.meas tran v1_S2 FIND V(S2) AT={2*tclk-50p}
.meas tran v1_S3 FIND V(S3) AT={2*tclk-50p}
.meas tran v1_S4 FIND V(S4) AT={2*tclk-50p}
.meas tran v1_S5 FIND V(S5) AT={2*tclk-50p}
.meas tran v1_S6 FIND V(S6) AT={2*tclk-50p}
.meas tran v1_S7 FIND V(S7) AT={2*tclk-50p}
.meas tran v1_S8 FIND V(S8) AT={2*tclk-50p}
.meas tran v1_S9 FIND V(S9) AT={2*tclk-50p}
.meas tran v1_S10 FIND V(S10) AT={2*tclk-50p}
.meas tran v1_S11 FIND V(S11) AT={2*tclk-50p}
.meas tran v1_S12 FIND V(S12) AT={2*tclk-50p}
.meas tran v1_S13 FIND V(S13) AT={2*tclk-50p}
.meas tran v1_S14 FIND V(S14) AT={2*tclk-50p}
.meas tran v1_S15 FIND V(S15) AT={2*tclk-50p}
.meas tran prod_1 PARAM ((v1_S0>0.4)*1 + (v1_S1>0.4)*2 + (v1_S2>0.4)*4 + (v1_S3>0.4)*8 + (v1_S4>0.4)*16 + (v1_S5>0.4)*32 + (v1_S6>0.4)*64 + (v1_S7>0.4)*128 + (v1_S8>0.4)*256 + (v1_S9>0.4)*512 + (v1_S10>0.4)*1024 + (v1_S11>0.4)*2048 + (v1_S12>0.4)*4096 + (v1_S13>0.4)*8192 + (v1_S14>0.4)*16384 + (v1_S15>0.4)*32768)
.meas tran bad_1 PARAM (abs(prod_1-65025)>0.5)
.meas tran v2_S0 FIND V(S0) AT={3*tclk-50p}
.meas tran v2_S1 FIND V(S1) AT={3*tclk-50p}
.meas tran v2_S2 FIND V(S2) AT={3*tclk-50p}
.meas tran v2_S3 FIND V(S3) AT={3*tclk-50p}
.meas tran v2_S4 FIND V(S4) AT={3*tclk-50p}
.meas tran v2_S5 FIND V(S5) AT={3*tclk-50p}
.meas tran v2_S6 FIND V(S6) AT={3*tclk-50p}
.meas tran v2_S7 FIND V(S7) AT={3*tclk-50p}
.meas tran v2_S8 FIND V(S8) AT={3*tclk-50p}
.meas tran v2_S9 FIND V(S9) AT={3*tclk-50p}
.meas tran v2_S10 FIND V(S10) AT={3*tclk-50p}
.meas tran v2_S11 FIND V(S11) AT={3*tclk-50p}
.meas tran v2_S12 FIND V(S12) AT={3*tclk-50p}
.meas tran v2_S13 FIND V(S13) AT={3*tclk-50p}
.meas tran v2_S14 FIND V(S14) AT={3*tclk-50p}
.meas tran v2_S15 FIND V(S15) AT={3*tclk-50p}
.meas tran prod_2 PARAM ((v2_S0>0.4)*1 + (v2_S1>0.4)*2 + (v2_S2>0.4)*4 + (v2_S3>0.4)*8 + (v2_S4>0.4)*16 + (v2_S5>0.4)*32 + (v2_S6>0.4)*64 + (v2_S7>0.4)*128 + (v2_S8>0.4)*256 + (v2_S9>0.4)*512 + (v2_S10>0.4)*1024 + (v2_S11>0.4)*2048 + (v2_S12>0.4)*4096 + (v2_S13>0.4)*8192 + (v2_S14>0.4)*16384 + (v2_S15>0.4)*32768)
.meas tran bad_2 PARAM (abs(prod_2-16384)>0.5)
.meas tran v3_S0 FIND V(S0) AT={4*tclk-50p}
.meas tran v3_S1 FIND V(S1) AT={4*tclk-50p}
.meas tran v3_S2 FIND V(S2) AT={4*tclk-50p}
.meas tran v3_S3 FIND V(S3) AT={4*tclk-50p}
.meas tran v3_S4 FIND V(S4) AT={4*tclk-50p}
.meas tran v3_S5 FIND V(S5) AT={4*tclk-50p}
.meas tran v3_S6 FIND V(S6) AT={4*tclk-50p}
.meas tran v3_S7 FIND V(S7) AT={4*tclk-50p}
.meas tran v3_S8 FIND V(S8) AT={4*tclk-50p}
.meas tran v3_S9 FIND V(S9) AT={4*tclk-50p}
.meas tran v3_S10 FIND V(S10) AT={4*tclk-50p}
.meas tran v3_S11 FIND V(S11) AT={4*tclk-50p}
.meas tran v3_S12 FIND V(S12) AT={4*tclk-50p}
.meas tran v3_S13 FIND V(S13) AT={4*tclk-50p}
.meas tran v3_S14 FIND V(S14) AT={4*tclk-50p}
.meas tran v3_S15 FIND V(S15) AT={4*tclk-50p}
.meas tran prod_3 PARAM ((v3_S0>0.4)*1 + (v3_S1>0.4)*2 + (v3_S2>0.4)*4 + (v3_S3>0.4)*8 + (v3_S4>0.4)*16 + (v3_S5>0.4)*32 + (v3_S6>0.4)*64 + (v3_S7>0.4)*128 + (v3_S8>0.4)*256 + (v3_S9>0.4)*512 + (v3_S10>0.4)*1024 + (v3_S11>0.4)*2048 + (v3_S12>0.4)*4096 + (v3_S13>0.4)*8192 + (v3_S14>0.4)*16384 + (v3_S15>0.4)*32768)
.meas tran bad_3 PARAM (abs(prod_3-255)>0.5)
.meas tran v4_S0 FIND V(S0) AT={5*tclk-50p}
.meas tran v4_S1 FIND V(S1) AT={5*tclk-50p}
.meas tran v4_S2 FIND V(S2) AT={5*tclk-50p}
.meas tran v4_S3 FIND V(S3) AT={5*tclk-50p}
.meas tran v4_S4 FIND V(S4) AT={5*tclk-50p}
.meas tran v4_S5 FIND V(S5) AT={5*tclk-50p}
.meas tran v4_S6 FIND V(S6) AT={5*tclk-50p}
.meas tran v4_S7 FIND V(S7) AT={5*tclk-50p}
.meas tran v4_S8 FIND V(S8) AT={5*tclk-50p}
.meas tran v4_S9 FIND V(S9) AT={5*tclk-50p}
.meas tran v4_S10 FIND V(S10) AT={5*tclk-50p}
.meas tran v4_S11 FIND V(S11) AT={5*tclk-50p}
.meas tran v4_S12 FIND V(S12) AT={5*tclk-50p}
.meas tran v4_S13 FIND V(S13) AT={5*tclk-50p}
.meas tran v4_S14 FIND V(S14) AT={5*tclk-50p}
.meas tran v4_S15 FIND V(S15) AT={5*tclk-50p}
.meas tran prod_4 PARAM ((v4_S0>0.4)*1 + (v4_S1>0.4)*2 + (v4_S2>0.4)*4 + (v4_S3>0.4)*8 + (v4_S4>0.4)*16 + (v4_S5>0.4)*32 + (v4_S6>0.4)*64 + (v4_S7>0.4)*128 + (v4_S8>0.4)*256 + (v4_S9>0.4)*512 + (v4_S10>0.4)*1024 + (v4_S11>0.4)*2048 + (v4_S12>0.4)*4096 + (v4_S13>0.4)*8192 + (v4_S14>0.4)*16384 + (v4_S15>0.4)*32768)
.meas tran bad_4 PARAM (abs(prod_4-255)>0.5)
.meas tran v5_S0 FIND V(S0) AT={6*tclk-50p}
.meas tran v5_S1 FIND V(S1) AT={6*tclk-50p}
.meas tran v5_S2 FIND V(S2) AT={6*tclk-50p}
.meas tran v5_S3 FIND V(S3) AT={6*tclk-50p}
.meas tran v5_S4 FIND V(S4) AT={6*tclk-50p}
.meas tran v5_S5 FIND V(S5) AT={6*tclk-50p}
.meas tran v5_S6 FIND V(S6) AT={6*tclk-50p}
.meas tran v5_S7 FIND V(S7) AT={6*tclk-50p}
.meas tran v5_S8 FIND V(S8) AT={6*tclk-50p}
.meas tran v5_S9 FIND V(S9) AT={6*tclk-50p}
.meas tran v5_S10 FIND V(S10) AT={6*tclk-50p}
.meas tran v5_S11 FIND V(S11) AT={6*tclk-50p}
.meas tran v5_S12 FIND V(S12) AT={6*tclk-50p}
.meas tran v5_S13 FIND V(S13) AT={6*tclk-50p}
.meas tran v5_S14 FIND V(S14) AT={6*tclk-50p}
.meas tran v5_S15 FIND V(S15) AT={6*tclk-50p}
.meas tran prod_5 PARAM ((v5_S0>0.4)*1 + (v5_S1>0.4)*2 + (v5_S2>0.4)*4 + (v5_S3>0.4)*8 + (v5_S4>0.4)*16 + (v5_S5>0.4)*32 + (v5_S6>0.4)*64 + (v5_S7>0.4)*128 + (v5_S8>0.4)*256 + (v5_S9>0.4)*512 + (v5_S10>0.4)*1024 + (v5_S11>0.4)*2048 + (v5_S12>0.4)*4096 + (v5_S13>0.4)*8192 + (v5_S14>0.4)*16384 + (v5_S15>0.4)*32768)
.meas tran bad_5 PARAM (abs(prod_5-14450)>0.5)
.meas tran v6_S0 FIND V(S0) AT={7*tclk-50p}
.meas tran v6_S1 FIND V(S1) AT={7*tclk-50p}
.meas tran v6_S2 FIND V(S2) AT={7*tclk-50p}
.meas tran v6_S3 FIND V(S3) AT={7*tclk-50p}
.meas tran v6_S4 FIND V(S4) AT={7*tclk-50p}
.meas tran v6_S5 FIND V(S5) AT={7*tclk-50p}
.meas tran v6_S6 FIND V(S6) AT={7*tclk-50p}
.meas tran v6_S7 FIND V(S7) AT={7*tclk-50p}
.meas tran v6_S8 FIND V(S8) AT={7*tclk-50p}
.meas tran v6_S9 FIND V(S9) AT={7*tclk-50p}
.meas tran v6_S10 FIND V(S10) AT={7*tclk-50p}
.meas tran v6_S11 FIND V(S11) AT={7*tclk-50p}
.meas tran v6_S12 FIND V(S12) AT={7*tclk-50p}
.meas tran v6_S13 FIND V(S13) AT={7*tclk-50p}
.meas tran v6_S14 FIND V(S14) AT={7*tclk-50p}
.meas tran v6_S15 FIND V(S15) AT={7*tclk-50p}
.meas tran prod_6 PARAM ((v6_S0>0.4)*1 + (v6_S1>0.4)*2 + (v6_S2>0.4)*4 + (v6_S3>0.4)*8 + (v6_S4>0.4)*16 + (v6_S5>0.4)*32 + (v6_S6>0.4)*64 + (v6_S7>0.4)*128 + (v6_S8>0.4)*256 + (v6_S9>0.4)*512 + (v6_S10>0.4)*1024 + (v6_S11>0.4)*2048 + (v6_S12>0.4)*4096 + (v6_S13>0.4)*8192 + (v6_S14>0.4)*16384 + (v6_S15>0.4)*32768)
.meas tran bad_6 PARAM (abs(prod_6-14450)>0.5)
.meas tran v7_S0 FIND V(S0) AT={8*tclk-50p}
.meas tran v7_S1 FIND V(S1) AT={8*tclk-50p}
.meas tran v7_S2 FIND V(S2) AT={8*tclk-50p}
.meas tran v7_S3 FIND V(S3) AT={8*tclk-50p}
.meas tran v7_S4 FIND V(S4) AT={8*tclk-50p}
.meas tran v7_S5 FIND V(S5) AT={8*tclk-50p}
.meas tran v7_S6 FIND V(S6) AT={8*tclk-50p}
.meas tran v7_S7 FIND V(S7) AT={8*tclk-50p}
.meas tran v7_S8 FIND V(S8) AT={8*tclk-50p}
.meas tran v7_S9 FIND V(S9) AT={8*tclk-50p}
.meas tran v7_S10 FIND V(S10) AT={8*tclk-50p}
.meas tran v7_S11 FIND V(S11) AT={8*tclk-50p}
.meas tran v7_S12 FIND V(S12) AT={8*tclk-50p}
.meas tran v7_S13 FIND V(S13) AT={8*tclk-50p}
.meas tran v7_S14 FIND V(S14) AT={8*tclk-50p}
.meas tran v7_S15 FIND V(S15) AT={8*tclk-50p}
.meas tran prod_7 PARAM ((v7_S0>0.4)*1 + (v7_S1>0.4)*2 + (v7_S2>0.4)*4 + (v7_S3>0.4)*8 + (v7_S4>0.4)*16 + (v7_S5>0.4)*32 + (v7_S6>0.4)*64 + (v7_S7>0.4)*128 + (v7_S8>0.4)*256 + (v7_S9>0.4)*512 + (v7_S10>0.4)*1024 + (v7_S11>0.4)*2048 + (v7_S12>0.4)*4096 + (v7_S13>0.4)*8192 + (v7_S14>0.4)*16384 + (v7_S15>0.4)*32768)
.meas tran bad_7 PARAM (abs(prod_7-3600)>0.5)
.meas tran v8_S0 FIND V(S0) AT={9*tclk-50p}
.meas tran v8_S1 FIND V(S1) AT={9*tclk-50p}
.meas tran v8_S2 FIND V(S2) AT={9*tclk-50p}
.meas tran v8_S3 FIND V(S3) AT={9*tclk-50p}
.meas tran v8_S4 FIND V(S4) AT={9*tclk-50p}
.meas tran v8_S5 FIND V(S5) AT={9*tclk-50p}
.meas tran v8_S6 FIND V(S6) AT={9*tclk-50p}
.meas tran v8_S7 FIND V(S7) AT={9*tclk-50p}
.meas tran v8_S8 FIND V(S8) AT={9*tclk-50p}
.meas tran v8_S9 FIND V(S9) AT={9*tclk-50p}
.meas tran v8_S10 FIND V(S10) AT={9*tclk-50p}
.meas tran v8_S11 FIND V(S11) AT={9*tclk-50p}
.meas tran v8_S12 FIND V(S12) AT={9*tclk-50p}
.meas tran v8_S13 FIND V(S13) AT={9*tclk-50p}
.meas tran v8_S14 FIND V(S14) AT={9*tclk-50p}
.meas tran v8_S15 FIND V(S15) AT={9*tclk-50p}
.meas tran prod_8 PARAM ((v8_S0>0.4)*1 + (v8_S1>0.4)*2 + (v8_S2>0.4)*4 + (v8_S3>0.4)*8 + (v8_S4>0.4)*16 + (v8_S5>0.4)*32 + (v8_S6>0.4)*64 + (v8_S7>0.4)*128 + (v8_S8>0.4)*256 + (v8_S9>0.4)*512 + (v8_S10>0.4)*1024 + (v8_S11>0.4)*2048 + (v8_S12>0.4)*4096 + (v8_S13>0.4)*8192 + (v8_S14>0.4)*16384 + (v8_S15>0.4)*32768)
.meas tran bad_8 PARAM (abs(prod_8-3600)>0.5)
.meas tran v9_S0 FIND V(S0) AT={10*tclk-50p}
.meas tran v9_S1 FIND V(S1) AT={10*tclk-50p}
.meas tran v9_S2 FIND V(S2) AT={10*tclk-50p}
.meas tran v9_S3 FIND V(S3) AT={10*tclk-50p}
.meas tran v9_S4 FIND V(S4) AT={10*tclk-50p}
.meas tran v9_S5 FIND V(S5) AT={10*tclk-50p}
.meas tran v9_S6 FIND V(S6) AT={10*tclk-50p}
.meas tran v9_S7 FIND V(S7) AT={10*tclk-50p}
.meas tran v9_S8 FIND V(S8) AT={10*tclk-50p}
.meas tran v9_S9 FIND V(S9) AT={10*tclk-50p}
.meas tran v9_S10 FIND V(S10) AT={10*tclk-50p}
.meas tran v9_S11 FIND V(S11) AT={10*tclk-50p}
.meas tran v9_S12 FIND V(S12) AT={10*tclk-50p}
.meas tran v9_S13 FIND V(S13) AT={10*tclk-50p}
.meas tran v9_S14 FIND V(S14) AT={10*tclk-50p}
.meas tran v9_S15 FIND V(S15) AT={10*tclk-50p}
.meas tran prod_9 PARAM ((v9_S0>0.4)*1 + (v9_S1>0.4)*2 + (v9_S2>0.4)*4 + (v9_S3>0.4)*8 + (v9_S4>0.4)*16 + (v9_S5>0.4)*32 + (v9_S6>0.4)*64 + (v9_S7>0.4)*128 + (v9_S8>0.4)*256 + (v9_S9>0.4)*512 + (v9_S10>0.4)*1024 + (v9_S11>0.4)*2048 + (v9_S12>0.4)*4096 + (v9_S13>0.4)*8192 + (v9_S14>0.4)*16384 + (v9_S15>0.4)*32768)
.meas tran bad_9 PARAM (abs(prod_9-16383)>0.5)
.meas tran v10_S0 FIND V(S0) AT={11*tclk-50p}
.meas tran v10_S1 FIND V(S1) AT={11*tclk-50p}
.meas tran v10_S2 FIND V(S2) AT={11*tclk-50p}
.meas tran v10_S3 FIND V(S3) AT={11*tclk-50p}
.meas tran v10_S4 FIND V(S4) AT={11*tclk-50p}
.meas tran v10_S5 FIND V(S5) AT={11*tclk-50p}
.meas tran v10_S6 FIND V(S6) AT={11*tclk-50p}
.meas tran v10_S7 FIND V(S7) AT={11*tclk-50p}
.meas tran v10_S8 FIND V(S8) AT={11*tclk-50p}
.meas tran v10_S9 FIND V(S9) AT={11*tclk-50p}
.meas tran v10_S10 FIND V(S10) AT={11*tclk-50p}
.meas tran v10_S11 FIND V(S11) AT={11*tclk-50p}
.meas tran v10_S12 FIND V(S12) AT={11*tclk-50p}
.meas tran v10_S13 FIND V(S13) AT={11*tclk-50p}
.meas tran v10_S14 FIND V(S14) AT={11*tclk-50p}
.meas tran v10_S15 FIND V(S15) AT={11*tclk-50p}
.meas tran prod_10 PARAM ((v10_S0>0.4)*1 + (v10_S1>0.4)*2 + (v10_S2>0.4)*4 + (v10_S3>0.4)*8 + (v10_S4>0.4)*16 + (v10_S5>0.4)*32 + (v10_S6>0.4)*64 + (v10_S7>0.4)*128 + (v10_S8>0.4)*256 + (v10_S9>0.4)*512 + (v10_S10>0.4)*1024 + (v10_S11>0.4)*2048 + (v10_S12>0.4)*4096 + (v10_S13>0.4)*8192 + (v10_S14>0.4)*16384 + (v10_S15>0.4)*32768)
.meas tran bad_10 PARAM (abs(prod_10-1)>0.5)
.meas tran v11_S0 FIND V(S0) AT={12*tclk-50p}
.meas tran v11_S1 FIND V(S1) AT={12*tclk-50p}
.meas tran v11_S2 FIND V(S2) AT={12*tclk-50p}
.meas tran v11_S3 FIND V(S3) AT={12*tclk-50p}
.meas tran v11_S4 FIND V(S4) AT={12*tclk-50p}
.meas tran v11_S5 FIND V(S5) AT={12*tclk-50p}
.meas tran v11_S6 FIND V(S6) AT={12*tclk-50p}
.meas tran v11_S7 FIND V(S7) AT={12*tclk-50p}
.meas tran v11_S8 FIND V(S8) AT={12*tclk-50p}
.meas tran v11_S9 FIND V(S9) AT={12*tclk-50p}
.meas tran v11_S10 FIND V(S10) AT={12*tclk-50p}
.meas tran v11_S11 FIND V(S11) AT={12*tclk-50p}
.meas tran v11_S12 FIND V(S12) AT={12*tclk-50p}
.meas tran v11_S13 FIND V(S13) AT={12*tclk-50p}
.meas tran v11_S14 FIND V(S14) AT={12*tclk-50p}
.meas tran v11_S15 FIND V(S15) AT={12*tclk-50p}
.meas tran prod_11 PARAM ((v11_S0>0.4)*1 + (v11_S1>0.4)*2 + (v11_S2>0.4)*4 + (v11_S3>0.4)*8 + (v11_S4>0.4)*16 + (v11_S5>0.4)*32 + (v11_S6>0.4)*64 + (v11_S7>0.4)*128 + (v11_S8>0.4)*256 + (v11_S9>0.4)*512 + (v11_S10>0.4)*1024 + (v11_S11>0.4)*2048 + (v11_S12>0.4)*4096 + (v11_S13>0.4)*8192 + (v11_S14>0.4)*16384 + (v11_S15>0.4)*32768)
.meas tran bad_11 PARAM (abs(prod_11-0)>0.5)
.meas tran v12_S0 FIND V(S0) AT={13*tclk-50p}
.meas tran v12_S1 FIND V(S1) AT={13*tclk-50p}
.meas tran v12_S2 FIND V(S2) AT={13*tclk-50p}
.meas tran v12_S3 FIND V(S3) AT={13*tclk-50p}
.meas tran v12_S4 FIND V(S4) AT={13*tclk-50p}
.meas tran v12_S5 FIND V(S5) AT={13*tclk-50p}
.meas tran v12_S6 FIND V(S6) AT={13*tclk-50p}
.meas tran v12_S7 FIND V(S7) AT={13*tclk-50p}
.meas tran v12_S8 FIND V(S8) AT={13*tclk-50p}
.meas tran v12_S9 FIND V(S9) AT={13*tclk-50p}
.meas tran v12_S10 FIND V(S10) AT={13*tclk-50p}
.meas tran v12_S11 FIND V(S11) AT={13*tclk-50p}
.meas tran v12_S12 FIND V(S12) AT={13*tclk-50p}
.meas tran v12_S13 FIND V(S13) AT={13*tclk-50p}
.meas tran v12_S14 FIND V(S14) AT={13*tclk-50p}
.meas tran v12_S15 FIND V(S15) AT={13*tclk-50p}
.meas tran prod_12 PARAM ((v12_S0>0.4)*1 + (v12_S1>0.4)*2 + (v12_S2>0.4)*4 + (v12_S3>0.4)*8 + (v12_S4>0.4)*16 + (v12_S5>0.4)*32 + (v12_S6>0.4)*64 + (v12_S7>0.4)*128 + (v12_S8>0.4)*256 + (v12_S9>0.4)*512 + (v12_S10>0.4)*1024 + (v12_S11>0.4)*2048 + (v12_S12>0.4)*4096 + (v12_S13>0.4)*8192 + (v12_S14>0.4)*16384 + (v12_S15>0.4)*32768)
.meas tran bad_12 PARAM (abs(prod_12-0)>0.5)
.meas tran v13_S0 FIND V(S0) AT={14*tclk-50p}
.meas tran v13_S1 FIND V(S1) AT={14*tclk-50p}
.meas tran v13_S2 FIND V(S2) AT={14*tclk-50p}
.meas tran v13_S3 FIND V(S3) AT={14*tclk-50p}
.meas tran v13_S4 FIND V(S4) AT={14*tclk-50p}
.meas tran v13_S5 FIND V(S5) AT={14*tclk-50p}
.meas tran v13_S6 FIND V(S6) AT={14*tclk-50p}
.meas tran v13_S7 FIND V(S7) AT={14*tclk-50p}
.meas tran v13_S8 FIND V(S8) AT={14*tclk-50p}
.meas tran v13_S9 FIND V(S9) AT={14*tclk-50p}
.meas tran v13_S10 FIND V(S10) AT={14*tclk-50p}
.meas tran v13_S11 FIND V(S11) AT={14*tclk-50p}
.meas tran v13_S12 FIND V(S12) AT={14*tclk-50p}
.meas tran v13_S13 FIND V(S13) AT={14*tclk-50p}
.meas tran v13_S14 FIND V(S14) AT={14*tclk-50p}
.meas tran v13_S15 FIND V(S15) AT={14*tclk-50p}
.meas tran prod_13 PARAM ((v13_S0>0.4)*1 + (v13_S1>0.4)*2 + (v13_S2>0.4)*4 + (v13_S3>0.4)*8 + (v13_S4>0.4)*16 + (v13_S5>0.4)*32 + (v13_S6>0.4)*64 + (v13_S7>0.4)*128 + (v13_S8>0.4)*256 + (v13_S9>0.4)*512 + (v13_S10>0.4)*1024 + (v13_S11>0.4)*2048 + (v13_S12>0.4)*4096 + (v13_S13>0.4)*8192 + (v13_S14>0.4)*16384 + (v13_S15>0.4)*32768)
.meas tran bad_13 PARAM (abs(prod_13-20000)>0.5)
.meas tran v14_S0 FIND V(S0) AT={15*tclk-50p}
.meas tran v14_S1 FIND V(S1) AT={15*tclk-50p}
.meas tran v14_S2 FIND V(S2) AT={15*tclk-50p}
.meas tran v14_S3 FIND V(S3) AT={15*tclk-50p}
.meas tran v14_S4 FIND V(S4) AT={15*tclk-50p}
.meas tran v14_S5 FIND V(S5) AT={15*tclk-50p}
.meas tran v14_S6 FIND V(S6) AT={15*tclk-50p}
.meas tran v14_S7 FIND V(S7) AT={15*tclk-50p}
.meas tran v14_S8 FIND V(S8) AT={15*tclk-50p}
.meas tran v14_S9 FIND V(S9) AT={15*tclk-50p}
.meas tran v14_S10 FIND V(S10) AT={15*tclk-50p}
.meas tran v14_S11 FIND V(S11) AT={15*tclk-50p}
.meas tran v14_S12 FIND V(S12) AT={15*tclk-50p}
.meas tran v14_S13 FIND V(S13) AT={15*tclk-50p}
.meas tran v14_S14 FIND V(S14) AT={15*tclk-50p}
.meas tran v14_S15 FIND V(S15) AT={15*tclk-50p}
.meas tran prod_14 PARAM ((v14_S0>0.4)*1 + (v14_S1>0.4)*2 + (v14_S2>0.4)*4 + (v14_S3>0.4)*8 + (v14_S4>0.4)*16 + (v14_S5>0.4)*32 + (v14_S6>0.4)*64 + (v14_S7>0.4)*128 + (v14_S8>0.4)*256 + (v14_S9>0.4)*512 + (v14_S10>0.4)*1024 + (v14_S11>0.4)*2048 + (v14_S12>0.4)*4096 + (v14_S13>0.4)*8192 + (v14_S14>0.4)*16384 + (v14_S15>0.4)*32768)
.meas tran bad_14 PARAM (abs(prod_14-20000)>0.5)
.meas tran v15_S0 FIND V(S0) AT={16*tclk-50p}
.meas tran v15_S1 FIND V(S1) AT={16*tclk-50p}
.meas tran v15_S2 FIND V(S2) AT={16*tclk-50p}
.meas tran v15_S3 FIND V(S3) AT={16*tclk-50p}
.meas tran v15_S4 FIND V(S4) AT={16*tclk-50p}
.meas tran v15_S5 FIND V(S5) AT={16*tclk-50p}
.meas tran v15_S6 FIND V(S6) AT={16*tclk-50p}
.meas tran v15_S7 FIND V(S7) AT={16*tclk-50p}
.meas tran v15_S8 FIND V(S8) AT={16*tclk-50p}
.meas tran v15_S9 FIND V(S9) AT={16*tclk-50p}
.meas tran v15_S10 FIND V(S10) AT={16*tclk-50p}
.meas tran v15_S11 FIND V(S11) AT={16*tclk-50p}
.meas tran v15_S12 FIND V(S12) AT={16*tclk-50p}
.meas tran v15_S13 FIND V(S13) AT={16*tclk-50p}
.meas tran v15_S14 FIND V(S14) AT={16*tclk-50p}
.meas tran v15_S15 FIND V(S15) AT={16*tclk-50p}
.meas tran prod_15 PARAM ((v15_S0>0.4)*1 + (v15_S1>0.4)*2 + (v15_S2>0.4)*4 + (v15_S3>0.4)*8 + (v15_S4>0.4)*16 + (v15_S5>0.4)*32 + (v15_S6>0.4)*64 + (v15_S7>0.4)*128 + (v15_S8>0.4)*256 + (v15_S9>0.4)*512 + (v15_S10>0.4)*1024 + (v15_S11>0.4)*2048 + (v15_S12>0.4)*4096 + (v15_S13>0.4)*8192 + (v15_S14>0.4)*16384 + (v15_S15>0.4)*32768)
.meas tran bad_15 PARAM (abs(prod_15-384)>0.5)
.meas tran v16_S0 FIND V(S0) AT={17*tclk-50p}
.meas tran v16_S1 FIND V(S1) AT={17*tclk-50p}
.meas tran v16_S2 FIND V(S2) AT={17*tclk-50p}
.meas tran v16_S3 FIND V(S3) AT={17*tclk-50p}
.meas tran v16_S4 FIND V(S4) AT={17*tclk-50p}
.meas tran v16_S5 FIND V(S5) AT={17*tclk-50p}
.meas tran v16_S6 FIND V(S6) AT={17*tclk-50p}
.meas tran v16_S7 FIND V(S7) AT={17*tclk-50p}
.meas tran v16_S8 FIND V(S8) AT={17*tclk-50p}
.meas tran v16_S9 FIND V(S9) AT={17*tclk-50p}
.meas tran v16_S10 FIND V(S10) AT={17*tclk-50p}
.meas tran v16_S11 FIND V(S11) AT={17*tclk-50p}
.meas tran v16_S12 FIND V(S12) AT={17*tclk-50p}
.meas tran v16_S13 FIND V(S13) AT={17*tclk-50p}
.meas tran v16_S14 FIND V(S14) AT={17*tclk-50p}
.meas tran v16_S15 FIND V(S15) AT={17*tclk-50p}
.meas tran prod_16 PARAM ((v16_S0>0.4)*1 + (v16_S1>0.4)*2 + (v16_S2>0.4)*4 + (v16_S3>0.4)*8 + (v16_S4>0.4)*16 + (v16_S5>0.4)*32 + (v16_S6>0.4)*64 + (v16_S7>0.4)*128 + (v16_S8>0.4)*256 + (v16_S9>0.4)*512 + (v16_S10>0.4)*1024 + (v16_S11>0.4)*2048 + (v16_S12>0.4)*4096 + (v16_S13>0.4)*8192 + (v16_S14>0.4)*16384 + (v16_S15>0.4)*32768)
.meas tran bad_16 PARAM (abs(prod_16-22320)>0.5)
.meas tran v17_S0 FIND V(S0) AT={18*tclk-50p}
.meas tran v17_S1 FIND V(S1) AT={18*tclk-50p}
.meas tran v17_S2 FIND V(S2) AT={18*tclk-50p}
.meas tran v17_S3 FIND V(S3) AT={18*tclk-50p}
.meas tran v17_S4 FIND V(S4) AT={18*tclk-50p}
.meas tran v17_S5 FIND V(S5) AT={18*tclk-50p}
.meas tran v17_S6 FIND V(S6) AT={18*tclk-50p}
.meas tran v17_S7 FIND V(S7) AT={18*tclk-50p}
.meas tran v17_S8 FIND V(S8) AT={18*tclk-50p}
.meas tran v17_S9 FIND V(S9) AT={18*tclk-50p}
.meas tran v17_S10 FIND V(S10) AT={18*tclk-50p}
.meas tran v17_S11 FIND V(S11) AT={18*tclk-50p}
.meas tran v17_S12 FIND V(S12) AT={18*tclk-50p}
.meas tran v17_S13 FIND V(S13) AT={18*tclk-50p}
.meas tran v17_S14 FIND V(S14) AT={18*tclk-50p}
.meas tran v17_S15 FIND V(S15) AT={18*tclk-50p}
.meas tran prod_17 PARAM ((v17_S0>0.4)*1 + (v17_S1>0.4)*2 + (v17_S2>0.4)*4 + (v17_S3>0.4)*8 + (v17_S4>0.4)*16 + (v17_S5>0.4)*32 + (v17_S6>0.4)*64 + (v17_S7>0.4)*128 + (v17_S8>0.4)*256 + (v17_S9>0.4)*512 + (v17_S10>0.4)*1024 + (v17_S11>0.4)*2048 + (v17_S12>0.4)*4096 + (v17_S13>0.4)*8192 + (v17_S14>0.4)*16384 + (v17_S15>0.4)*32768)
.meas tran bad_17 PARAM (abs(prod_17-15810)>0.5)
.meas tran v18_S0 FIND V(S0) AT={19*tclk-50p}
.meas tran v18_S1 FIND V(S1) AT={19*tclk-50p}
.meas tran v18_S2 FIND V(S2) AT={19*tclk-50p}
.meas tran v18_S3 FIND V(S3) AT={19*tclk-50p}
.meas tran v18_S4 FIND V(S4) AT={19*tclk-50p}
.meas tran v18_S5 FIND V(S5) AT={19*tclk-50p}
.meas tran v18_S6 FIND V(S6) AT={19*tclk-50p}
.meas tran v18_S7 FIND V(S7) AT={19*tclk-50p}
.meas tran v18_S8 FIND V(S8) AT={19*tclk-50p}
.meas tran v18_S9 FIND V(S9) AT={19*tclk-50p}
.meas tran v18_S10 FIND V(S10) AT={19*tclk-50p}
.meas tran v18_S11 FIND V(S11) AT={19*tclk-50p}
.meas tran v18_S12 FIND V(S12) AT={19*tclk-50p}
.meas tran v18_S13 FIND V(S13) AT={19*tclk-50p}
.meas tran v18_S14 FIND V(S14) AT={19*tclk-50p}
.meas tran v18_S15 FIND V(S15) AT={19*tclk-50p}
.meas tran prod_18 PARAM ((v18_S0>0.4)*1 + (v18_S1>0.4)*2 + (v18_S2>0.4)*4 + (v18_S3>0.4)*8 + (v18_S4>0.4)*16 + (v18_S5>0.4)*32 + (v18_S6>0.4)*64 + (v18_S7>0.4)*128 + (v18_S8>0.4)*256 + (v18_S9>0.4)*512 + (v18_S10>0.4)*1024 + (v18_S11>0.4)*2048 + (v18_S12>0.4)*4096 + (v18_S13>0.4)*8192 + (v18_S14>0.4)*16384 + (v18_S15>0.4)*32768)
.meas tran bad_18 PARAM (abs(prod_18-28215)>0.5)
.meas tran v19_S0 FIND V(S0) AT={20*tclk-50p}
.meas tran v19_S1 FIND V(S1) AT={20*tclk-50p}
.meas tran v19_S2 FIND V(S2) AT={20*tclk-50p}
.meas tran v19_S3 FIND V(S3) AT={20*tclk-50p}
.meas tran v19_S4 FIND V(S4) AT={20*tclk-50p}
.meas tran v19_S5 FIND V(S5) AT={20*tclk-50p}
.meas tran v19_S6 FIND V(S6) AT={20*tclk-50p}
.meas tran v19_S7 FIND V(S7) AT={20*tclk-50p}
.meas tran v19_S8 FIND V(S8) AT={20*tclk-50p}
.meas tran v19_S9 FIND V(S9) AT={20*tclk-50p}
.meas tran v19_S10 FIND V(S10) AT={20*tclk-50p}
.meas tran v19_S11 FIND V(S11) AT={20*tclk-50p}
.meas tran v19_S12 FIND V(S12) AT={20*tclk-50p}
.meas tran v19_S13 FIND V(S13) AT={20*tclk-50p}
.meas tran v19_S14 FIND V(S14) AT={20*tclk-50p}
.meas tran v19_S15 FIND V(S15) AT={20*tclk-50p}
.meas tran prod_19 PARAM ((v19_S0>0.4)*1 + (v19_S1>0.4)*2 + (v19_S2>0.4)*4 + (v19_S3>0.4)*8 + (v19_S4>0.4)*16 + (v19_S5>0.4)*32 + (v19_S6>0.4)*64 + (v19_S7>0.4)*128 + (v19_S8>0.4)*256 + (v19_S9>0.4)*512 + (v19_S10>0.4)*1024 + (v19_S11>0.4)*2048 + (v19_S12>0.4)*4096 + (v19_S13>0.4)*8192 + (v19_S14>0.4)*16384 + (v19_S15>0.4)*32768)
.meas tran bad_19 PARAM (abs(prod_19-31875)>0.5)
.meas tran v20_S0 FIND V(S0) AT={21*tclk-50p}
.meas tran v20_S1 FIND V(S1) AT={21*tclk-50p}
.meas tran v20_S2 FIND V(S2) AT={21*tclk-50p}
.meas tran v20_S3 FIND V(S3) AT={21*tclk-50p}
.meas tran v20_S4 FIND V(S4) AT={21*tclk-50p}
.meas tran v20_S5 FIND V(S5) AT={21*tclk-50p}
.meas tran v20_S6 FIND V(S6) AT={21*tclk-50p}
.meas tran v20_S7 FIND V(S7) AT={21*tclk-50p}
.meas tran v20_S8 FIND V(S8) AT={21*tclk-50p}
.meas tran v20_S9 FIND V(S9) AT={21*tclk-50p}
.meas tran v20_S10 FIND V(S10) AT={21*tclk-50p}
.meas tran v20_S11 FIND V(S11) AT={21*tclk-50p}
.meas tran v20_S12 FIND V(S12) AT={21*tclk-50p}
.meas tran v20_S13 FIND V(S13) AT={21*tclk-50p}
.meas tran v20_S14 FIND V(S14) AT={21*tclk-50p}
.meas tran v20_S15 FIND V(S15) AT={21*tclk-50p}
.meas tran prod_20 PARAM ((v20_S0>0.4)*1 + (v20_S1>0.4)*2 + (v20_S2>0.4)*4 + (v20_S3>0.4)*8 + (v20_S4>0.4)*16 + (v20_S5>0.4)*32 + (v20_S6>0.4)*64 + (v20_S7>0.4)*128 + (v20_S8>0.4)*256 + (v20_S9>0.4)*512 + (v20_S10>0.4)*1024 + (v20_S11>0.4)*2048 + (v20_S12>0.4)*4096 + (v20_S13>0.4)*8192 + (v20_S14>0.4)*16384 + (v20_S15>0.4)*32768)
.meas tran bad_20 PARAM (abs(prod_20-38372)>0.5)
.meas tran v21_S0 FIND V(S0) AT={22*tclk-50p}
.meas tran v21_S1 FIND V(S1) AT={22*tclk-50p}
.meas tran v21_S2 FIND V(S2) AT={22*tclk-50p}
.meas tran v21_S3 FIND V(S3) AT={22*tclk-50p}
.meas tran v21_S4 FIND V(S4) AT={22*tclk-50p}
.meas tran v21_S5 FIND V(S5) AT={22*tclk-50p}
.meas tran v21_S6 FIND V(S6) AT={22*tclk-50p}
.meas tran v21_S7 FIND V(S7) AT={22*tclk-50p}
.meas tran v21_S8 FIND V(S8) AT={22*tclk-50p}
.meas tran v21_S9 FIND V(S9) AT={22*tclk-50p}
.meas tran v21_S10 FIND V(S10) AT={22*tclk-50p}
.meas tran v21_S11 FIND V(S11) AT={22*tclk-50p}
.meas tran v21_S12 FIND V(S12) AT={22*tclk-50p}
.meas tran v21_S13 FIND V(S13) AT={22*tclk-50p}
.meas tran v21_S14 FIND V(S14) AT={22*tclk-50p}
.meas tran v21_S15 FIND V(S15) AT={22*tclk-50p}
.meas tran prod_21 PARAM ((v21_S0>0.4)*1 + (v21_S1>0.4)*2 + (v21_S2>0.4)*4 + (v21_S3>0.4)*8 + (v21_S4>0.4)*16 + (v21_S5>0.4)*32 + (v21_S6>0.4)*64 + (v21_S7>0.4)*128 + (v21_S8>0.4)*256 + (v21_S9>0.4)*512 + (v21_S10>0.4)*1024 + (v21_S11>0.4)*2048 + (v21_S12>0.4)*4096 + (v21_S13>0.4)*8192 + (v21_S14>0.4)*16384 + (v21_S15>0.4)*32768)
.meas tran bad_21 PARAM (abs(prod_21-17538)>0.5)
.meas tran v22_S0 FIND V(S0) AT={23*tclk-50p}
.meas tran v22_S1 FIND V(S1) AT={23*tclk-50p}
.meas tran v22_S2 FIND V(S2) AT={23*tclk-50p}
.meas tran v22_S3 FIND V(S3) AT={23*tclk-50p}
.meas tran v22_S4 FIND V(S4) AT={23*tclk-50p}
.meas tran v22_S5 FIND V(S5) AT={23*tclk-50p}
.meas tran v22_S6 FIND V(S6) AT={23*tclk-50p}
.meas tran v22_S7 FIND V(S7) AT={23*tclk-50p}
.meas tran v22_S8 FIND V(S8) AT={23*tclk-50p}
.meas tran v22_S9 FIND V(S9) AT={23*tclk-50p}
.meas tran v22_S10 FIND V(S10) AT={23*tclk-50p}
.meas tran v22_S11 FIND V(S11) AT={23*tclk-50p}
.meas tran v22_S12 FIND V(S12) AT={23*tclk-50p}
.meas tran v22_S13 FIND V(S13) AT={23*tclk-50p}
.meas tran v22_S14 FIND V(S14) AT={23*tclk-50p}
.meas tran v22_S15 FIND V(S15) AT={23*tclk-50p}
.meas tran prod_22 PARAM ((v22_S0>0.4)*1 + (v22_S1>0.4)*2 + (v22_S2>0.4)*4 + (v22_S3>0.4)*8 + (v22_S4>0.4)*16 + (v22_S5>0.4)*32 + (v22_S6>0.4)*64 + (v22_S7>0.4)*128 + (v22_S8>0.4)*256 + (v22_S9>0.4)*512 + (v22_S10>0.4)*1024 + (v22_S11>0.4)*2048 + (v22_S12>0.4)*4096 + (v22_S13>0.4)*8192 + (v22_S14>0.4)*16384 + (v22_S15>0.4)*32768)
.meas tran bad_22 PARAM (abs(prod_22-6422)>0.5)
.meas tran v23_S0 FIND V(S0) AT={24*tclk-50p}
.meas tran v23_S1 FIND V(S1) AT={24*tclk-50p}
.meas tran v23_S2 FIND V(S2) AT={24*tclk-50p}
.meas tran v23_S3 FIND V(S3) AT={24*tclk-50p}
.meas tran v23_S4 FIND V(S4) AT={24*tclk-50p}
.meas tran v23_S5 FIND V(S5) AT={24*tclk-50p}
.meas tran v23_S6 FIND V(S6) AT={24*tclk-50p}
.meas tran v23_S7 FIND V(S7) AT={24*tclk-50p}
.meas tran v23_S8 FIND V(S8) AT={24*tclk-50p}
.meas tran v23_S9 FIND V(S9) AT={24*tclk-50p}
.meas tran v23_S10 FIND V(S10) AT={24*tclk-50p}
.meas tran v23_S11 FIND V(S11) AT={24*tclk-50p}
.meas tran v23_S12 FIND V(S12) AT={24*tclk-50p}
.meas tran v23_S13 FIND V(S13) AT={24*tclk-50p}
.meas tran v23_S14 FIND V(S14) AT={24*tclk-50p}
.meas tran v23_S15 FIND V(S15) AT={24*tclk-50p}
.meas tran prod_23 PARAM ((v23_S0>0.4)*1 + (v23_S1>0.4)*2 + (v23_S2>0.4)*4 + (v23_S3>0.4)*8 + (v23_S4>0.4)*16 + (v23_S5>0.4)*32 + (v23_S6>0.4)*64 + (v23_S7>0.4)*128 + (v23_S8>0.4)*256 + (v23_S9>0.4)*512 + (v23_S10>0.4)*1024 + (v23_S11>0.4)*2048 + (v23_S12>0.4)*4096 + (v23_S13>0.4)*8192 + (v23_S14>0.4)*16384 + (v23_S15>0.4)*32768)
.meas tran bad_23 PARAM (abs(prod_23-25095)>0.5)
.meas tran v24_S0 FIND V(S0) AT={25*tclk-50p}
.meas tran v24_S1 FIND V(S1) AT={25*tclk-50p}
.meas tran v24_S2 FIND V(S2) AT={25*tclk-50p}
.meas tran v24_S3 FIND V(S3) AT={25*tclk-50p}
.meas tran v24_S4 FIND V(S4) AT={25*tclk-50p}
.meas tran v24_S5 FIND V(S5) AT={25*tclk-50p}
.meas tran v24_S6 FIND V(S6) AT={25*tclk-50p}
.meas tran v24_S7 FIND V(S7) AT={25*tclk-50p}
.meas tran v24_S8 FIND V(S8) AT={25*tclk-50p}
.meas tran v24_S9 FIND V(S9) AT={25*tclk-50p}
.meas tran v24_S10 FIND V(S10) AT={25*tclk-50p}
.meas tran v24_S11 FIND V(S11) AT={25*tclk-50p}
.meas tran v24_S12 FIND V(S12) AT={25*tclk-50p}
.meas tran v24_S13 FIND V(S13) AT={25*tclk-50p}
.meas tran v24_S14 FIND V(S14) AT={25*tclk-50p}
.meas tran v24_S15 FIND V(S15) AT={25*tclk-50p}
.meas tran prod_24 PARAM ((v24_S0>0.4)*1 + (v24_S1>0.4)*2 + (v24_S2>0.4)*4 + (v24_S3>0.4)*8 + (v24_S4>0.4)*16 + (v24_S5>0.4)*32 + (v24_S6>0.4)*64 + (v24_S7>0.4)*128 + (v24_S8>0.4)*256 + (v24_S9>0.4)*512 + (v24_S10>0.4)*1024 + (v24_S11>0.4)*2048 + (v24_S12>0.4)*4096 + (v24_S13>0.4)*8192 + (v24_S14>0.4)*16384 + (v24_S15>0.4)*32768)
.meas tran bad_24 PARAM (abs(prod_24-8100)>0.5)
.meas tran v25_S0 FIND V(S0) AT={26*tclk-50p}
.meas tran v25_S1 FIND V(S1) AT={26*tclk-50p}
.meas tran v25_S2 FIND V(S2) AT={26*tclk-50p}
.meas tran v25_S3 FIND V(S3) AT={26*tclk-50p}
.meas tran v25_S4 FIND V(S4) AT={26*tclk-50p}
.meas tran v25_S5 FIND V(S5) AT={26*tclk-50p}
.meas tran v25_S6 FIND V(S6) AT={26*tclk-50p}
.meas tran v25_S7 FIND V(S7) AT={26*tclk-50p}
.meas tran v25_S8 FIND V(S8) AT={26*tclk-50p}
.meas tran v25_S9 FIND V(S9) AT={26*tclk-50p}
.meas tran v25_S10 FIND V(S10) AT={26*tclk-50p}
.meas tran v25_S11 FIND V(S11) AT={26*tclk-50p}
.meas tran v25_S12 FIND V(S12) AT={26*tclk-50p}
.meas tran v25_S13 FIND V(S13) AT={26*tclk-50p}
.meas tran v25_S14 FIND V(S14) AT={26*tclk-50p}
.meas tran v25_S15 FIND V(S15) AT={26*tclk-50p}
.meas tran prod_25 PARAM ((v25_S0>0.4)*1 + (v25_S1>0.4)*2 + (v25_S2>0.4)*4 + (v25_S3>0.4)*8 + (v25_S4>0.4)*16 + (v25_S5>0.4)*32 + (v25_S6>0.4)*64 + (v25_S7>0.4)*128 + (v25_S8>0.4)*256 + (v25_S9>0.4)*512 + (v25_S10>0.4)*1024 + (v25_S11>0.4)*2048 + (v25_S12>0.4)*4096 + (v25_S13>0.4)*8192 + (v25_S14>0.4)*16384 + (v25_S15>0.4)*32768)
.meas tran bad_25 PARAM (abs(prod_25-6090)>0.5)
.meas tran v26_S0 FIND V(S0) AT={27*tclk-50p}
.meas tran v26_S1 FIND V(S1) AT={27*tclk-50p}
.meas tran v26_S2 FIND V(S2) AT={27*tclk-50p}
.meas tran v26_S3 FIND V(S3) AT={27*tclk-50p}
.meas tran v26_S4 FIND V(S4) AT={27*tclk-50p}
.meas tran v26_S5 FIND V(S5) AT={27*tclk-50p}
.meas tran v26_S6 FIND V(S6) AT={27*tclk-50p}
.meas tran v26_S7 FIND V(S7) AT={27*tclk-50p}
.meas tran v26_S8 FIND V(S8) AT={27*tclk-50p}
.meas tran v26_S9 FIND V(S9) AT={27*tclk-50p}
.meas tran v26_S10 FIND V(S10) AT={27*tclk-50p}
.meas tran v26_S11 FIND V(S11) AT={27*tclk-50p}
.meas tran v26_S12 FIND V(S12) AT={27*tclk-50p}
.meas tran v26_S13 FIND V(S13) AT={27*tclk-50p}
.meas tran v26_S14 FIND V(S14) AT={27*tclk-50p}
.meas tran v26_S15 FIND V(S15) AT={27*tclk-50p}
.meas tran prod_26 PARAM ((v26_S0>0.4)*1 + (v26_S1>0.4)*2 + (v26_S2>0.4)*4 + (v26_S3>0.4)*8 + (v26_S4>0.4)*16 + (v26_S5>0.4)*32 + (v26_S6>0.4)*64 + (v26_S7>0.4)*128 + (v26_S8>0.4)*256 + (v26_S9>0.4)*512 + (v26_S10>0.4)*1024 + (v26_S11>0.4)*2048 + (v26_S12>0.4)*4096 + (v26_S13>0.4)*8192 + (v26_S14>0.4)*16384 + (v26_S15>0.4)*32768)
.meas tran bad_26 PARAM (abs(prod_26-37914)>0.5)
.meas tran v27_S0 FIND V(S0) AT={28*tclk-50p}
.meas tran v27_S1 FIND V(S1) AT={28*tclk-50p}
.meas tran v27_S2 FIND V(S2) AT={28*tclk-50p}
.meas tran v27_S3 FIND V(S3) AT={28*tclk-50p}
.meas tran v27_S4 FIND V(S4) AT={28*tclk-50p}
.meas tran v27_S5 FIND V(S5) AT={28*tclk-50p}
.meas tran v27_S6 FIND V(S6) AT={28*tclk-50p}
.meas tran v27_S7 FIND V(S7) AT={28*tclk-50p}
.meas tran v27_S8 FIND V(S8) AT={28*tclk-50p}
.meas tran v27_S9 FIND V(S9) AT={28*tclk-50p}
.meas tran v27_S10 FIND V(S10) AT={28*tclk-50p}
.meas tran v27_S11 FIND V(S11) AT={28*tclk-50p}
.meas tran v27_S12 FIND V(S12) AT={28*tclk-50p}
.meas tran v27_S13 FIND V(S13) AT={28*tclk-50p}
.meas tran v27_S14 FIND V(S14) AT={28*tclk-50p}
.meas tran v27_S15 FIND V(S15) AT={28*tclk-50p}
.meas tran prod_27 PARAM ((v27_S0>0.4)*1 + (v27_S1>0.4)*2 + (v27_S2>0.4)*4 + (v27_S3>0.4)*8 + (v27_S4>0.4)*16 + (v27_S5>0.4)*32 + (v27_S6>0.4)*64 + (v27_S7>0.4)*128 + (v27_S8>0.4)*256 + (v27_S9>0.4)*512 + (v27_S10>0.4)*1024 + (v27_S11>0.4)*2048 + (v27_S12>0.4)*4096 + (v27_S13>0.4)*8192 + (v27_S14>0.4)*16384 + (v27_S15>0.4)*32768)
.meas tran bad_27 PARAM (abs(prod_27-14994)>0.5)
.meas tran v28_S0 FIND V(S0) AT={29*tclk-50p}
.meas tran v28_S1 FIND V(S1) AT={29*tclk-50p}
.meas tran v28_S2 FIND V(S2) AT={29*tclk-50p}
.meas tran v28_S3 FIND V(S3) AT={29*tclk-50p}
.meas tran v28_S4 FIND V(S4) AT={29*tclk-50p}
.meas tran v28_S5 FIND V(S5) AT={29*tclk-50p}
.meas tran v28_S6 FIND V(S6) AT={29*tclk-50p}
.meas tran v28_S7 FIND V(S7) AT={29*tclk-50p}
.meas tran v28_S8 FIND V(S8) AT={29*tclk-50p}
.meas tran v28_S9 FIND V(S9) AT={29*tclk-50p}
.meas tran v28_S10 FIND V(S10) AT={29*tclk-50p}
.meas tran v28_S11 FIND V(S11) AT={29*tclk-50p}
.meas tran v28_S12 FIND V(S12) AT={29*tclk-50p}
.meas tran v28_S13 FIND V(S13) AT={29*tclk-50p}
.meas tran v28_S14 FIND V(S14) AT={29*tclk-50p}
.meas tran v28_S15 FIND V(S15) AT={29*tclk-50p}
.meas tran prod_28 PARAM ((v28_S0>0.4)*1 + (v28_S1>0.4)*2 + (v28_S2>0.4)*4 + (v28_S3>0.4)*8 + (v28_S4>0.4)*16 + (v28_S5>0.4)*32 + (v28_S6>0.4)*64 + (v28_S7>0.4)*128 + (v28_S8>0.4)*256 + (v28_S9>0.4)*512 + (v28_S10>0.4)*1024 + (v28_S11>0.4)*2048 + (v28_S12>0.4)*4096 + (v28_S13>0.4)*8192 + (v28_S14>0.4)*16384 + (v28_S15>0.4)*32768)
.meas tran bad_28 PARAM (abs(prod_28-11857)>0.5)
.meas tran v29_S0 FIND V(S0) AT={30*tclk-50p}
.meas tran v29_S1 FIND V(S1) AT={30*tclk-50p}
.meas tran v29_S2 FIND V(S2) AT={30*tclk-50p}
.meas tran v29_S3 FIND V(S3) AT={30*tclk-50p}
.meas tran v29_S4 FIND V(S4) AT={30*tclk-50p}
.meas tran v29_S5 FIND V(S5) AT={30*tclk-50p}
.meas tran v29_S6 FIND V(S6) AT={30*tclk-50p}
.meas tran v29_S7 FIND V(S7) AT={30*tclk-50p}
.meas tran v29_S8 FIND V(S8) AT={30*tclk-50p}
.meas tran v29_S9 FIND V(S9) AT={30*tclk-50p}
.meas tran v29_S10 FIND V(S10) AT={30*tclk-50p}
.meas tran v29_S11 FIND V(S11) AT={30*tclk-50p}
.meas tran v29_S12 FIND V(S12) AT={30*tclk-50p}
.meas tran v29_S13 FIND V(S13) AT={30*tclk-50p}
.meas tran v29_S14 FIND V(S14) AT={30*tclk-50p}
.meas tran v29_S15 FIND V(S15) AT={30*tclk-50p}
.meas tran prod_29 PARAM ((v29_S0>0.4)*1 + (v29_S1>0.4)*2 + (v29_S2>0.4)*4 + (v29_S3>0.4)*8 + (v29_S4>0.4)*16 + (v29_S5>0.4)*32 + (v29_S6>0.4)*64 + (v29_S7>0.4)*128 + (v29_S8>0.4)*256 + (v29_S9>0.4)*512 + (v29_S10>0.4)*1024 + (v29_S11>0.4)*2048 + (v29_S12>0.4)*4096 + (v29_S13>0.4)*8192 + (v29_S14>0.4)*16384 + (v29_S15>0.4)*32768)
.meas tran bad_29 PARAM (abs(prod_29-33631)>0.5)
.meas tran v30_S0 FIND V(S0) AT={31*tclk-50p}
.meas tran v30_S1 FIND V(S1) AT={31*tclk-50p}
.meas tran v30_S2 FIND V(S2) AT={31*tclk-50p}
.meas tran v30_S3 FIND V(S3) AT={31*tclk-50p}
.meas tran v30_S4 FIND V(S4) AT={31*tclk-50p}
.meas tran v30_S5 FIND V(S5) AT={31*tclk-50p}
.meas tran v30_S6 FIND V(S6) AT={31*tclk-50p}
.meas tran v30_S7 FIND V(S7) AT={31*tclk-50p}
.meas tran v30_S8 FIND V(S8) AT={31*tclk-50p}
.meas tran v30_S9 FIND V(S9) AT={31*tclk-50p}
.meas tran v30_S10 FIND V(S10) AT={31*tclk-50p}
.meas tran v30_S11 FIND V(S11) AT={31*tclk-50p}
.meas tran v30_S12 FIND V(S12) AT={31*tclk-50p}
.meas tran v30_S13 FIND V(S13) AT={31*tclk-50p}
.meas tran v30_S14 FIND V(S14) AT={31*tclk-50p}
.meas tran v30_S15 FIND V(S15) AT={31*tclk-50p}
.meas tran prod_30 PARAM ((v30_S0>0.4)*1 + (v30_S1>0.4)*2 + (v30_S2>0.4)*4 + (v30_S3>0.4)*8 + (v30_S4>0.4)*16 + (v30_S5>0.4)*32 + (v30_S6>0.4)*64 + (v30_S7>0.4)*128 + (v30_S8>0.4)*256 + (v30_S9>0.4)*512 + (v30_S10>0.4)*1024 + (v30_S11>0.4)*2048 + (v30_S12>0.4)*4096 + (v30_S13>0.4)*8192 + (v30_S14>0.4)*16384 + (v30_S15>0.4)*32768)
.meas tran bad_30 PARAM (abs(prod_30-17952)>0.5)
.meas tran v31_S0 FIND V(S0) AT={32*tclk-50p}
.meas tran v31_S1 FIND V(S1) AT={32*tclk-50p}
.meas tran v31_S2 FIND V(S2) AT={32*tclk-50p}
.meas tran v31_S3 FIND V(S3) AT={32*tclk-50p}
.meas tran v31_S4 FIND V(S4) AT={32*tclk-50p}
.meas tran v31_S5 FIND V(S5) AT={32*tclk-50p}
.meas tran v31_S6 FIND V(S6) AT={32*tclk-50p}
.meas tran v31_S7 FIND V(S7) AT={32*tclk-50p}
.meas tran v31_S8 FIND V(S8) AT={32*tclk-50p}
.meas tran v31_S9 FIND V(S9) AT={32*tclk-50p}
.meas tran v31_S10 FIND V(S10) AT={32*tclk-50p}
.meas tran v31_S11 FIND V(S11) AT={32*tclk-50p}
.meas tran v31_S12 FIND V(S12) AT={32*tclk-50p}
.meas tran v31_S13 FIND V(S13) AT={32*tclk-50p}
.meas tran v31_S14 FIND V(S14) AT={32*tclk-50p}
.meas tran v31_S15 FIND V(S15) AT={32*tclk-50p}
.meas tran prod_31 PARAM ((v31_S0>0.4)*1 + (v31_S1>0.4)*2 + (v31_S2>0.4)*4 + (v31_S3>0.4)*8 + (v31_S4>0.4)*16 + (v31_S5>0.4)*32 + (v31_S6>0.4)*64 + (v31_S7>0.4)*128 + (v31_S8>0.4)*256 + (v31_S9>0.4)*512 + (v31_S10>0.4)*1024 + (v31_S11>0.4)*2048 + (v31_S12>0.4)*4096 + (v31_S13>0.4)*8192 + (v31_S14>0.4)*16384 + (v31_S15>0.4)*32768)
.meas tran bad_31 PARAM (abs(prod_31-36188)>0.5)
.meas tran v32_S0 FIND V(S0) AT={33*tclk-50p}
.meas tran v32_S1 FIND V(S1) AT={33*tclk-50p}
.meas tran v32_S2 FIND V(S2) AT={33*tclk-50p}
.meas tran v32_S3 FIND V(S3) AT={33*tclk-50p}
.meas tran v32_S4 FIND V(S4) AT={33*tclk-50p}
.meas tran v32_S5 FIND V(S5) AT={33*tclk-50p}
.meas tran v32_S6 FIND V(S6) AT={33*tclk-50p}
.meas tran v32_S7 FIND V(S7) AT={33*tclk-50p}
.meas tran v32_S8 FIND V(S8) AT={33*tclk-50p}
.meas tran v32_S9 FIND V(S9) AT={33*tclk-50p}
.meas tran v32_S10 FIND V(S10) AT={33*tclk-50p}
.meas tran v32_S11 FIND V(S11) AT={33*tclk-50p}
.meas tran v32_S12 FIND V(S12) AT={33*tclk-50p}
.meas tran v32_S13 FIND V(S13) AT={33*tclk-50p}
.meas tran v32_S14 FIND V(S14) AT={33*tclk-50p}
.meas tran v32_S15 FIND V(S15) AT={33*tclk-50p}
.meas tran prod_32 PARAM ((v32_S0>0.4)*1 + (v32_S1>0.4)*2 + (v32_S2>0.4)*4 + (v32_S3>0.4)*8 + (v32_S4>0.4)*16 + (v32_S5>0.4)*32 + (v32_S6>0.4)*64 + (v32_S7>0.4)*128 + (v32_S8>0.4)*256 + (v32_S9>0.4)*512 + (v32_S10>0.4)*1024 + (v32_S11>0.4)*2048 + (v32_S12>0.4)*4096 + (v32_S13>0.4)*8192 + (v32_S14>0.4)*16384 + (v32_S15>0.4)*32768)
.meas tran bad_32 PARAM (abs(prod_32-34344)>0.5)
.meas tran v33_S0 FIND V(S0) AT={34*tclk-50p}
.meas tran v33_S1 FIND V(S1) AT={34*tclk-50p}
.meas tran v33_S2 FIND V(S2) AT={34*tclk-50p}
.meas tran v33_S3 FIND V(S3) AT={34*tclk-50p}
.meas tran v33_S4 FIND V(S4) AT={34*tclk-50p}
.meas tran v33_S5 FIND V(S5) AT={34*tclk-50p}
.meas tran v33_S6 FIND V(S6) AT={34*tclk-50p}
.meas tran v33_S7 FIND V(S7) AT={34*tclk-50p}
.meas tran v33_S8 FIND V(S8) AT={34*tclk-50p}
.meas tran v33_S9 FIND V(S9) AT={34*tclk-50p}
.meas tran v33_S10 FIND V(S10) AT={34*tclk-50p}
.meas tran v33_S11 FIND V(S11) AT={34*tclk-50p}
.meas tran v33_S12 FIND V(S12) AT={34*tclk-50p}
.meas tran v33_S13 FIND V(S13) AT={34*tclk-50p}
.meas tran v33_S14 FIND V(S14) AT={34*tclk-50p}
.meas tran v33_S15 FIND V(S15) AT={34*tclk-50p}
.meas tran prod_33 PARAM ((v33_S0>0.4)*1 + (v33_S1>0.4)*2 + (v33_S2>0.4)*4 + (v33_S3>0.4)*8 + (v33_S4>0.4)*16 + (v33_S5>0.4)*32 + (v33_S6>0.4)*64 + (v33_S7>0.4)*128 + (v33_S8>0.4)*256 + (v33_S9>0.4)*512 + (v33_S10>0.4)*1024 + (v33_S11>0.4)*2048 + (v33_S12>0.4)*4096 + (v33_S13>0.4)*8192 + (v33_S14>0.4)*16384 + (v33_S15>0.4)*32768)
.meas tran bad_33 PARAM (abs(prod_33-22672)>0.5)
.meas tran v34_S0 FIND V(S0) AT={35*tclk-50p}
.meas tran v34_S1 FIND V(S1) AT={35*tclk-50p}
.meas tran v34_S2 FIND V(S2) AT={35*tclk-50p}
.meas tran v34_S3 FIND V(S3) AT={35*tclk-50p}
.meas tran v34_S4 FIND V(S4) AT={35*tclk-50p}
.meas tran v34_S5 FIND V(S5) AT={35*tclk-50p}
.meas tran v34_S6 FIND V(S6) AT={35*tclk-50p}
.meas tran v34_S7 FIND V(S7) AT={35*tclk-50p}
.meas tran v34_S8 FIND V(S8) AT={35*tclk-50p}
.meas tran v34_S9 FIND V(S9) AT={35*tclk-50p}
.meas tran v34_S10 FIND V(S10) AT={35*tclk-50p}
.meas tran v34_S11 FIND V(S11) AT={35*tclk-50p}
.meas tran v34_S12 FIND V(S12) AT={35*tclk-50p}
.meas tran v34_S13 FIND V(S13) AT={35*tclk-50p}
.meas tran v34_S14 FIND V(S14) AT={35*tclk-50p}
.meas tran v34_S15 FIND V(S15) AT={35*tclk-50p}
.meas tran prod_34 PARAM ((v34_S0>0.4)*1 + (v34_S1>0.4)*2 + (v34_S2>0.4)*4 + (v34_S3>0.4)*8 + (v34_S4>0.4)*16 + (v34_S5>0.4)*32 + (v34_S6>0.4)*64 + (v34_S7>0.4)*128 + (v34_S8>0.4)*256 + (v34_S9>0.4)*512 + (v34_S10>0.4)*1024 + (v34_S11>0.4)*2048 + (v34_S12>0.4)*4096 + (v34_S13>0.4)*8192 + (v34_S14>0.4)*16384 + (v34_S15>0.4)*32768)
.meas tran bad_34 PARAM (abs(prod_34-12168)>0.5)
.meas tran v35_S0 FIND V(S0) AT={36*tclk-50p}
.meas tran v35_S1 FIND V(S1) AT={36*tclk-50p}
.meas tran v35_S2 FIND V(S2) AT={36*tclk-50p}
.meas tran v35_S3 FIND V(S3) AT={36*tclk-50p}
.meas tran v35_S4 FIND V(S4) AT={36*tclk-50p}
.meas tran v35_S5 FIND V(S5) AT={36*tclk-50p}
.meas tran v35_S6 FIND V(S6) AT={36*tclk-50p}
.meas tran v35_S7 FIND V(S7) AT={36*tclk-50p}
.meas tran v35_S8 FIND V(S8) AT={36*tclk-50p}
.meas tran v35_S9 FIND V(S9) AT={36*tclk-50p}
.meas tran v35_S10 FIND V(S10) AT={36*tclk-50p}
.meas tran v35_S11 FIND V(S11) AT={36*tclk-50p}
.meas tran v35_S12 FIND V(S12) AT={36*tclk-50p}
.meas tran v35_S13 FIND V(S13) AT={36*tclk-50p}
.meas tran v35_S14 FIND V(S14) AT={36*tclk-50p}
.meas tran v35_S15 FIND V(S15) AT={36*tclk-50p}
.meas tran prod_35 PARAM ((v35_S0>0.4)*1 + (v35_S1>0.4)*2 + (v35_S2>0.4)*4 + (v35_S3>0.4)*8 + (v35_S4>0.4)*16 + (v35_S5>0.4)*32 + (v35_S6>0.4)*64 + (v35_S7>0.4)*128 + (v35_S8>0.4)*256 + (v35_S9>0.4)*512 + (v35_S10>0.4)*1024 + (v35_S11>0.4)*2048 + (v35_S12>0.4)*4096 + (v35_S13>0.4)*8192 + (v35_S14>0.4)*16384 + (v35_S15>0.4)*32768)
.meas tran bad_35 PARAM (abs(prod_35-2300)>0.5)
.meas tran v36_S0 FIND V(S0) AT={37*tclk-50p}
.meas tran v36_S1 FIND V(S1) AT={37*tclk-50p}
.meas tran v36_S2 FIND V(S2) AT={37*tclk-50p}
.meas tran v36_S3 FIND V(S3) AT={37*tclk-50p}
.meas tran v36_S4 FIND V(S4) AT={37*tclk-50p}
.meas tran v36_S5 FIND V(S5) AT={37*tclk-50p}
.meas tran v36_S6 FIND V(S6) AT={37*tclk-50p}
.meas tran v36_S7 FIND V(S7) AT={37*tclk-50p}
.meas tran v36_S8 FIND V(S8) AT={37*tclk-50p}
.meas tran v36_S9 FIND V(S9) AT={37*tclk-50p}
.meas tran v36_S10 FIND V(S10) AT={37*tclk-50p}
.meas tran v36_S11 FIND V(S11) AT={37*tclk-50p}
.meas tran v36_S12 FIND V(S12) AT={37*tclk-50p}
.meas tran v36_S13 FIND V(S13) AT={37*tclk-50p}
.meas tran v36_S14 FIND V(S14) AT={37*tclk-50p}
.meas tran v36_S15 FIND V(S15) AT={37*tclk-50p}
.meas tran prod_36 PARAM ((v36_S0>0.4)*1 + (v36_S1>0.4)*2 + (v36_S2>0.4)*4 + (v36_S3>0.4)*8 + (v36_S4>0.4)*16 + (v36_S5>0.4)*32 + (v36_S6>0.4)*64 + (v36_S7>0.4)*128 + (v36_S8>0.4)*256 + (v36_S9>0.4)*512 + (v36_S10>0.4)*1024 + (v36_S11>0.4)*2048 + (v36_S12>0.4)*4096 + (v36_S13>0.4)*8192 + (v36_S14>0.4)*16384 + (v36_S15>0.4)*32768)
.meas tran bad_36 PARAM (abs(prod_36-1188)>0.5)
.meas tran v37_S0 FIND V(S0) AT={38*tclk-50p}
.meas tran v37_S1 FIND V(S1) AT={38*tclk-50p}
.meas tran v37_S2 FIND V(S2) AT={38*tclk-50p}
.meas tran v37_S3 FIND V(S3) AT={38*tclk-50p}
.meas tran v37_S4 FIND V(S4) AT={38*tclk-50p}
.meas tran v37_S5 FIND V(S5) AT={38*tclk-50p}
.meas tran v37_S6 FIND V(S6) AT={38*tclk-50p}
.meas tran v37_S7 FIND V(S7) AT={38*tclk-50p}
.meas tran v37_S8 FIND V(S8) AT={38*tclk-50p}
.meas tran v37_S9 FIND V(S9) AT={38*tclk-50p}
.meas tran v37_S10 FIND V(S10) AT={38*tclk-50p}
.meas tran v37_S11 FIND V(S11) AT={38*tclk-50p}
.meas tran v37_S12 FIND V(S12) AT={38*tclk-50p}
.meas tran v37_S13 FIND V(S13) AT={38*tclk-50p}
.meas tran v37_S14 FIND V(S14) AT={38*tclk-50p}
.meas tran v37_S15 FIND V(S15) AT={38*tclk-50p}
.meas tran prod_37 PARAM ((v37_S0>0.4)*1 + (v37_S1>0.4)*2 + (v37_S2>0.4)*4 + (v37_S3>0.4)*8 + (v37_S4>0.4)*16 + (v37_S5>0.4)*32 + (v37_S6>0.4)*64 + (v37_S7>0.4)*128 + (v37_S8>0.4)*256 + (v37_S9>0.4)*512 + (v37_S10>0.4)*1024 + (v37_S11>0.4)*2048 + (v37_S12>0.4)*4096 + (v37_S13>0.4)*8192 + (v37_S14>0.4)*16384 + (v37_S15>0.4)*32768)
.meas tran bad_37 PARAM (abs(prod_37-35045)>0.5)
.meas tran v38_S0 FIND V(S0) AT={39*tclk-50p}
.meas tran v38_S1 FIND V(S1) AT={39*tclk-50p}
.meas tran v38_S2 FIND V(S2) AT={39*tclk-50p}
.meas tran v38_S3 FIND V(S3) AT={39*tclk-50p}
.meas tran v38_S4 FIND V(S4) AT={39*tclk-50p}
.meas tran v38_S5 FIND V(S5) AT={39*tclk-50p}
.meas tran v38_S6 FIND V(S6) AT={39*tclk-50p}
.meas tran v38_S7 FIND V(S7) AT={39*tclk-50p}
.meas tran v38_S8 FIND V(S8) AT={39*tclk-50p}
.meas tran v38_S9 FIND V(S9) AT={39*tclk-50p}
.meas tran v38_S10 FIND V(S10) AT={39*tclk-50p}
.meas tran v38_S11 FIND V(S11) AT={39*tclk-50p}
.meas tran v38_S12 FIND V(S12) AT={39*tclk-50p}
.meas tran v38_S13 FIND V(S13) AT={39*tclk-50p}
.meas tran v38_S14 FIND V(S14) AT={39*tclk-50p}
.meas tran v38_S15 FIND V(S15) AT={39*tclk-50p}
.meas tran prod_38 PARAM ((v38_S0>0.4)*1 + (v38_S1>0.4)*2 + (v38_S2>0.4)*4 + (v38_S3>0.4)*8 + (v38_S4>0.4)*16 + (v38_S5>0.4)*32 + (v38_S6>0.4)*64 + (v38_S7>0.4)*128 + (v38_S8>0.4)*256 + (v38_S9>0.4)*512 + (v38_S10>0.4)*1024 + (v38_S11>0.4)*2048 + (v38_S12>0.4)*4096 + (v38_S13>0.4)*8192 + (v38_S14>0.4)*16384 + (v38_S15>0.4)*32768)
.meas tran bad_38 PARAM (abs(prod_38-9633)>0.5)
.meas tran v39_S0 FIND V(S0) AT={40*tclk-50p}
.meas tran v39_S1 FIND V(S1) AT={40*tclk-50p}
.meas tran v39_S2 FIND V(S2) AT={40*tclk-50p}
.meas tran v39_S3 FIND V(S3) AT={40*tclk-50p}
.meas tran v39_S4 FIND V(S4) AT={40*tclk-50p}
.meas tran v39_S5 FIND V(S5) AT={40*tclk-50p}
.meas tran v39_S6 FIND V(S6) AT={40*tclk-50p}
.meas tran v39_S7 FIND V(S7) AT={40*tclk-50p}
.meas tran v39_S8 FIND V(S8) AT={40*tclk-50p}
.meas tran v39_S9 FIND V(S9) AT={40*tclk-50p}
.meas tran v39_S10 FIND V(S10) AT={40*tclk-50p}
.meas tran v39_S11 FIND V(S11) AT={40*tclk-50p}
.meas tran v39_S12 FIND V(S12) AT={40*tclk-50p}
.meas tran v39_S13 FIND V(S13) AT={40*tclk-50p}
.meas tran v39_S14 FIND V(S14) AT={40*tclk-50p}
.meas tran v39_S15 FIND V(S15) AT={40*tclk-50p}
.meas tran prod_39 PARAM ((v39_S0>0.4)*1 + (v39_S1>0.4)*2 + (v39_S2>0.4)*4 + (v39_S3>0.4)*8 + (v39_S4>0.4)*16 + (v39_S5>0.4)*32 + (v39_S6>0.4)*64 + (v39_S7>0.4)*128 + (v39_S8>0.4)*256 + (v39_S9>0.4)*512 + (v39_S10>0.4)*1024 + (v39_S11>0.4)*2048 + (v39_S12>0.4)*4096 + (v39_S13>0.4)*8192 + (v39_S14>0.4)*16384 + (v39_S15>0.4)*32768)
.meas tran bad_39 PARAM (abs(prod_39-14160)>0.5)
.meas tran v40_S0 FIND V(S0) AT={41*tclk-50p}
.meas tran v40_S1 FIND V(S1) AT={41*tclk-50p}
.meas tran v40_S2 FIND V(S2) AT={41*tclk-50p}
.meas tran v40_S3 FIND V(S3) AT={41*tclk-50p}
.meas tran v40_S4 FIND V(S4) AT={41*tclk-50p}
.meas tran v40_S5 FIND V(S5) AT={41*tclk-50p}
.meas tran v40_S6 FIND V(S6) AT={41*tclk-50p}
.meas tran v40_S7 FIND V(S7) AT={41*tclk-50p}
.meas tran v40_S8 FIND V(S8) AT={41*tclk-50p}
.meas tran v40_S9 FIND V(S9) AT={41*tclk-50p}
.meas tran v40_S10 FIND V(S10) AT={41*tclk-50p}
.meas tran v40_S11 FIND V(S11) AT={41*tclk-50p}
.meas tran v40_S12 FIND V(S12) AT={41*tclk-50p}
.meas tran v40_S13 FIND V(S13) AT={41*tclk-50p}
.meas tran v40_S14 FIND V(S14) AT={41*tclk-50p}
.meas tran v40_S15 FIND V(S15) AT={41*tclk-50p}
.meas tran prod_40 PARAM ((v40_S0>0.4)*1 + (v40_S1>0.4)*2 + (v40_S2>0.4)*4 + (v40_S3>0.4)*8 + (v40_S4>0.4)*16 + (v40_S5>0.4)*32 + (v40_S6>0.4)*64 + (v40_S7>0.4)*128 + (v40_S8>0.4)*256 + (v40_S9>0.4)*512 + (v40_S10>0.4)*1024 + (v40_S11>0.4)*2048 + (v40_S12>0.4)*4096 + (v40_S13>0.4)*8192 + (v40_S14>0.4)*16384 + (v40_S15>0.4)*32768)
.meas tran bad_40 PARAM (abs(prod_40-44319)>0.5)
.meas tran v41_S0 FIND V(S0) AT={42*tclk-50p}
.meas tran v41_S1 FIND V(S1) AT={42*tclk-50p}
.meas tran v41_S2 FIND V(S2) AT={42*tclk-50p}
.meas tran v41_S3 FIND V(S3) AT={42*tclk-50p}
.meas tran v41_S4 FIND V(S4) AT={42*tclk-50p}
.meas tran v41_S5 FIND V(S5) AT={42*tclk-50p}
.meas tran v41_S6 FIND V(S6) AT={42*tclk-50p}
.meas tran v41_S7 FIND V(S7) AT={42*tclk-50p}
.meas tran v41_S8 FIND V(S8) AT={42*tclk-50p}
.meas tran v41_S9 FIND V(S9) AT={42*tclk-50p}
.meas tran v41_S10 FIND V(S10) AT={42*tclk-50p}
.meas tran v41_S11 FIND V(S11) AT={42*tclk-50p}
.meas tran v41_S12 FIND V(S12) AT={42*tclk-50p}
.meas tran v41_S13 FIND V(S13) AT={42*tclk-50p}
.meas tran v41_S14 FIND V(S14) AT={42*tclk-50p}
.meas tran v41_S15 FIND V(S15) AT={42*tclk-50p}
.meas tran prod_41 PARAM ((v41_S0>0.4)*1 + (v41_S1>0.4)*2 + (v41_S2>0.4)*4 + (v41_S3>0.4)*8 + (v41_S4>0.4)*16 + (v41_S5>0.4)*32 + (v41_S6>0.4)*64 + (v41_S7>0.4)*128 + (v41_S8>0.4)*256 + (v41_S9>0.4)*512 + (v41_S10>0.4)*1024 + (v41_S11>0.4)*2048 + (v41_S12>0.4)*4096 + (v41_S13>0.4)*8192 + (v41_S14>0.4)*16384 + (v41_S15>0.4)*32768)
.meas tran bad_41 PARAM (abs(prod_41-7107)>0.5)
.meas tran v42_S0 FIND V(S0) AT={43*tclk-50p}
.meas tran v42_S1 FIND V(S1) AT={43*tclk-50p}
.meas tran v42_S2 FIND V(S2) AT={43*tclk-50p}
.meas tran v42_S3 FIND V(S3) AT={43*tclk-50p}
.meas tran v42_S4 FIND V(S4) AT={43*tclk-50p}
.meas tran v42_S5 FIND V(S5) AT={43*tclk-50p}
.meas tran v42_S6 FIND V(S6) AT={43*tclk-50p}
.meas tran v42_S7 FIND V(S7) AT={43*tclk-50p}
.meas tran v42_S8 FIND V(S8) AT={43*tclk-50p}
.meas tran v42_S9 FIND V(S9) AT={43*tclk-50p}
.meas tran v42_S10 FIND V(S10) AT={43*tclk-50p}
.meas tran v42_S11 FIND V(S11) AT={43*tclk-50p}
.meas tran v42_S12 FIND V(S12) AT={43*tclk-50p}
.meas tran v42_S13 FIND V(S13) AT={43*tclk-50p}
.meas tran v42_S14 FIND V(S14) AT={43*tclk-50p}
.meas tran v42_S15 FIND V(S15) AT={43*tclk-50p}
.meas tran prod_42 PARAM ((v42_S0>0.4)*1 + (v42_S1>0.4)*2 + (v42_S2>0.4)*4 + (v42_S3>0.4)*8 + (v42_S4>0.4)*16 + (v42_S5>0.4)*32 + (v42_S6>0.4)*64 + (v42_S7>0.4)*128 + (v42_S8>0.4)*256 + (v42_S9>0.4)*512 + (v42_S10>0.4)*1024 + (v42_S11>0.4)*2048 + (v42_S12>0.4)*4096 + (v42_S13>0.4)*8192 + (v42_S14>0.4)*16384 + (v42_S15>0.4)*32768)
.meas tran bad_42 PARAM (abs(prod_42-47376)>0.5)
.meas tran v43_S0 FIND V(S0) AT={44*tclk-50p}
.meas tran v43_S1 FIND V(S1) AT={44*tclk-50p}
.meas tran v43_S2 FIND V(S2) AT={44*tclk-50p}
.meas tran v43_S3 FIND V(S3) AT={44*tclk-50p}
.meas tran v43_S4 FIND V(S4) AT={44*tclk-50p}
.meas tran v43_S5 FIND V(S5) AT={44*tclk-50p}
.meas tran v43_S6 FIND V(S6) AT={44*tclk-50p}
.meas tran v43_S7 FIND V(S7) AT={44*tclk-50p}
.meas tran v43_S8 FIND V(S8) AT={44*tclk-50p}
.meas tran v43_S9 FIND V(S9) AT={44*tclk-50p}
.meas tran v43_S10 FIND V(S10) AT={44*tclk-50p}
.meas tran v43_S11 FIND V(S11) AT={44*tclk-50p}
.meas tran v43_S12 FIND V(S12) AT={44*tclk-50p}
.meas tran v43_S13 FIND V(S13) AT={44*tclk-50p}
.meas tran v43_S14 FIND V(S14) AT={44*tclk-50p}
.meas tran v43_S15 FIND V(S15) AT={44*tclk-50p}
.meas tran prod_43 PARAM ((v43_S0>0.4)*1 + (v43_S1>0.4)*2 + (v43_S2>0.4)*4 + (v43_S3>0.4)*8 + (v43_S4>0.4)*16 + (v43_S5>0.4)*32 + (v43_S6>0.4)*64 + (v43_S7>0.4)*128 + (v43_S8>0.4)*256 + (v43_S9>0.4)*512 + (v43_S10>0.4)*1024 + (v43_S11>0.4)*2048 + (v43_S12>0.4)*4096 + (v43_S13>0.4)*8192 + (v43_S14>0.4)*16384 + (v43_S15>0.4)*32768)
.meas tran bad_43 PARAM (abs(prod_43-9648)>0.5)
.meas tran v44_S0 FIND V(S0) AT={45*tclk-50p}
.meas tran v44_S1 FIND V(S1) AT={45*tclk-50p}
.meas tran v44_S2 FIND V(S2) AT={45*tclk-50p}
.meas tran v44_S3 FIND V(S3) AT={45*tclk-50p}
.meas tran v44_S4 FIND V(S4) AT={45*tclk-50p}
.meas tran v44_S5 FIND V(S5) AT={45*tclk-50p}
.meas tran v44_S6 FIND V(S6) AT={45*tclk-50p}
.meas tran v44_S7 FIND V(S7) AT={45*tclk-50p}
.meas tran v44_S8 FIND V(S8) AT={45*tclk-50p}
.meas tran v44_S9 FIND V(S9) AT={45*tclk-50p}
.meas tran v44_S10 FIND V(S10) AT={45*tclk-50p}
.meas tran v44_S11 FIND V(S11) AT={45*tclk-50p}
.meas tran v44_S12 FIND V(S12) AT={45*tclk-50p}
.meas tran v44_S13 FIND V(S13) AT={45*tclk-50p}
.meas tran v44_S14 FIND V(S14) AT={45*tclk-50p}
.meas tran v44_S15 FIND V(S15) AT={45*tclk-50p}
.meas tran prod_44 PARAM ((v44_S0>0.4)*1 + (v44_S1>0.4)*2 + (v44_S2>0.4)*4 + (v44_S3>0.4)*8 + (v44_S4>0.4)*16 + (v44_S5>0.4)*32 + (v44_S6>0.4)*64 + (v44_S7>0.4)*128 + (v44_S8>0.4)*256 + (v44_S9>0.4)*512 + (v44_S10>0.4)*1024 + (v44_S11>0.4)*2048 + (v44_S12>0.4)*4096 + (v44_S13>0.4)*8192 + (v44_S14>0.4)*16384 + (v44_S15>0.4)*32768)
.meas tran bad_44 PARAM (abs(prod_44-34056)>0.5)
.meas tran v45_S0 FIND V(S0) AT={46*tclk-50p}
.meas tran v45_S1 FIND V(S1) AT={46*tclk-50p}
.meas tran v45_S2 FIND V(S2) AT={46*tclk-50p}
.meas tran v45_S3 FIND V(S3) AT={46*tclk-50p}
.meas tran v45_S4 FIND V(S4) AT={46*tclk-50p}
.meas tran v45_S5 FIND V(S5) AT={46*tclk-50p}
.meas tran v45_S6 FIND V(S6) AT={46*tclk-50p}
.meas tran v45_S7 FIND V(S7) AT={46*tclk-50p}
.meas tran v45_S8 FIND V(S8) AT={46*tclk-50p}
.meas tran v45_S9 FIND V(S9) AT={46*tclk-50p}
.meas tran v45_S10 FIND V(S10) AT={46*tclk-50p}
.meas tran v45_S11 FIND V(S11) AT={46*tclk-50p}
.meas tran v45_S12 FIND V(S12) AT={46*tclk-50p}
.meas tran v45_S13 FIND V(S13) AT={46*tclk-50p}
.meas tran v45_S14 FIND V(S14) AT={46*tclk-50p}
.meas tran v45_S15 FIND V(S15) AT={46*tclk-50p}
.meas tran prod_45 PARAM ((v45_S0>0.4)*1 + (v45_S1>0.4)*2 + (v45_S2>0.4)*4 + (v45_S3>0.4)*8 + (v45_S4>0.4)*16 + (v45_S5>0.4)*32 + (v45_S6>0.4)*64 + (v45_S7>0.4)*128 + (v45_S8>0.4)*256 + (v45_S9>0.4)*512 + (v45_S10>0.4)*1024 + (v45_S11>0.4)*2048 + (v45_S12>0.4)*4096 + (v45_S13>0.4)*8192 + (v45_S14>0.4)*16384 + (v45_S15>0.4)*32768)
.meas tran bad_45 PARAM (abs(prod_45-40698)>0.5)
.meas tran v46_S0 FIND V(S0) AT={47*tclk-50p}
.meas tran v46_S1 FIND V(S1) AT={47*tclk-50p}
.meas tran v46_S2 FIND V(S2) AT={47*tclk-50p}
.meas tran v46_S3 FIND V(S3) AT={47*tclk-50p}
.meas tran v46_S4 FIND V(S4) AT={47*tclk-50p}
.meas tran v46_S5 FIND V(S5) AT={47*tclk-50p}
.meas tran v46_S6 FIND V(S6) AT={47*tclk-50p}
.meas tran v46_S7 FIND V(S7) AT={47*tclk-50p}
.meas tran v46_S8 FIND V(S8) AT={47*tclk-50p}
.meas tran v46_S9 FIND V(S9) AT={47*tclk-50p}
.meas tran v46_S10 FIND V(S10) AT={47*tclk-50p}
.meas tran v46_S11 FIND V(S11) AT={47*tclk-50p}
.meas tran v46_S12 FIND V(S12) AT={47*tclk-50p}
.meas tran v46_S13 FIND V(S13) AT={47*tclk-50p}
.meas tran v46_S14 FIND V(S14) AT={47*tclk-50p}
.meas tran v46_S15 FIND V(S15) AT={47*tclk-50p}
.meas tran prod_46 PARAM ((v46_S0>0.4)*1 + (v46_S1>0.4)*2 + (v46_S2>0.4)*4 + (v46_S3>0.4)*8 + (v46_S4>0.4)*16 + (v46_S5>0.4)*32 + (v46_S6>0.4)*64 + (v46_S7>0.4)*128 + (v46_S8>0.4)*256 + (v46_S9>0.4)*512 + (v46_S10>0.4)*1024 + (v46_S11>0.4)*2048 + (v46_S12>0.4)*4096 + (v46_S13>0.4)*8192 + (v46_S14>0.4)*16384 + (v46_S15>0.4)*32768)
.meas tran bad_46 PARAM (abs(prod_46-5762)>0.5)
.meas tran v47_S0 FIND V(S0) AT={48*tclk-50p}
.meas tran v47_S1 FIND V(S1) AT={48*tclk-50p}
.meas tran v47_S2 FIND V(S2) AT={48*tclk-50p}
.meas tran v47_S3 FIND V(S3) AT={48*tclk-50p}
.meas tran v47_S4 FIND V(S4) AT={48*tclk-50p}
.meas tran v47_S5 FIND V(S5) AT={48*tclk-50p}
.meas tran v47_S6 FIND V(S6) AT={48*tclk-50p}
.meas tran v47_S7 FIND V(S7) AT={48*tclk-50p}
.meas tran v47_S8 FIND V(S8) AT={48*tclk-50p}
.meas tran v47_S9 FIND V(S9) AT={48*tclk-50p}
.meas tran v47_S10 FIND V(S10) AT={48*tclk-50p}
.meas tran v47_S11 FIND V(S11) AT={48*tclk-50p}
.meas tran v47_S12 FIND V(S12) AT={48*tclk-50p}
.meas tran v47_S13 FIND V(S13) AT={48*tclk-50p}
.meas tran v47_S14 FIND V(S14) AT={48*tclk-50p}
.meas tran v47_S15 FIND V(S15) AT={48*tclk-50p}
.meas tran prod_47 PARAM ((v47_S0>0.4)*1 + (v47_S1>0.4)*2 + (v47_S2>0.4)*4 + (v47_S3>0.4)*8 + (v47_S4>0.4)*16 + (v47_S5>0.4)*32 + (v47_S6>0.4)*64 + (v47_S7>0.4)*128 + (v47_S8>0.4)*256 + (v47_S9>0.4)*512 + (v47_S10>0.4)*1024 + (v47_S11>0.4)*2048 + (v47_S12>0.4)*4096 + (v47_S13>0.4)*8192 + (v47_S14>0.4)*16384 + (v47_S15>0.4)*32768)
.meas tran bad_47 PARAM (abs(prod_47-17745)>0.5)
.meas tran v48_S0 FIND V(S0) AT={49*tclk-50p}
.meas tran v48_S1 FIND V(S1) AT={49*tclk-50p}
.meas tran v48_S2 FIND V(S2) AT={49*tclk-50p}
.meas tran v48_S3 FIND V(S3) AT={49*tclk-50p}
.meas tran v48_S4 FIND V(S4) AT={49*tclk-50p}
.meas tran v48_S5 FIND V(S5) AT={49*tclk-50p}
.meas tran v48_S6 FIND V(S6) AT={49*tclk-50p}
.meas tran v48_S7 FIND V(S7) AT={49*tclk-50p}
.meas tran v48_S8 FIND V(S8) AT={49*tclk-50p}
.meas tran v48_S9 FIND V(S9) AT={49*tclk-50p}
.meas tran v48_S10 FIND V(S10) AT={49*tclk-50p}
.meas tran v48_S11 FIND V(S11) AT={49*tclk-50p}
.meas tran v48_S12 FIND V(S12) AT={49*tclk-50p}
.meas tran v48_S13 FIND V(S13) AT={49*tclk-50p}
.meas tran v48_S14 FIND V(S14) AT={49*tclk-50p}
.meas tran v48_S15 FIND V(S15) AT={49*tclk-50p}
.meas tran prod_48 PARAM ((v48_S0>0.4)*1 + (v48_S1>0.4)*2 + (v48_S2>0.4)*4 + (v48_S3>0.4)*8 + (v48_S4>0.4)*16 + (v48_S5>0.4)*32 + (v48_S6>0.4)*64 + (v48_S7>0.4)*128 + (v48_S8>0.4)*256 + (v48_S9>0.4)*512 + (v48_S10>0.4)*1024 + (v48_S11>0.4)*2048 + (v48_S12>0.4)*4096 + (v48_S13>0.4)*8192 + (v48_S14>0.4)*16384 + (v48_S15>0.4)*32768)
.meas tran bad_48 PARAM (abs(prod_48-1650)>0.5)
.meas tran v49_S0 FIND V(S0) AT={50*tclk-50p}
.meas tran v49_S1 FIND V(S1) AT={50*tclk-50p}
.meas tran v49_S2 FIND V(S2) AT={50*tclk-50p}
.meas tran v49_S3 FIND V(S3) AT={50*tclk-50p}
.meas tran v49_S4 FIND V(S4) AT={50*tclk-50p}
.meas tran v49_S5 FIND V(S5) AT={50*tclk-50p}
.meas tran v49_S6 FIND V(S6) AT={50*tclk-50p}
.meas tran v49_S7 FIND V(S7) AT={50*tclk-50p}
.meas tran v49_S8 FIND V(S8) AT={50*tclk-50p}
.meas tran v49_S9 FIND V(S9) AT={50*tclk-50p}
.meas tran v49_S10 FIND V(S10) AT={50*tclk-50p}
.meas tran v49_S11 FIND V(S11) AT={50*tclk-50p}
.meas tran v49_S12 FIND V(S12) AT={50*tclk-50p}
.meas tran v49_S13 FIND V(S13) AT={50*tclk-50p}
.meas tran v49_S14 FIND V(S14) AT={50*tclk-50p}
.meas tran v49_S15 FIND V(S15) AT={50*tclk-50p}
.meas tran prod_49 PARAM ((v49_S0>0.4)*1 + (v49_S1>0.4)*2 + (v49_S2>0.4)*4 + (v49_S3>0.4)*8 + (v49_S4>0.4)*16 + (v49_S5>0.4)*32 + (v49_S6>0.4)*64 + (v49_S7>0.4)*128 + (v49_S8>0.4)*256 + (v49_S9>0.4)*512 + (v49_S10>0.4)*1024 + (v49_S11>0.4)*2048 + (v49_S12>0.4)*4096 + (v49_S13>0.4)*8192 + (v49_S14>0.4)*16384 + (v49_S15>0.4)*32768)
.meas tran bad_49 PARAM (abs(prod_49-176)>0.5)
.meas tran v50_S0 FIND V(S0) AT={51*tclk-50p}
.meas tran v50_S1 FIND V(S1) AT={51*tclk-50p}
.meas tran v50_S2 FIND V(S2) AT={51*tclk-50p}
.meas tran v50_S3 FIND V(S3) AT={51*tclk-50p}
.meas tran v50_S4 FIND V(S4) AT={51*tclk-50p}
.meas tran v50_S5 FIND V(S5) AT={51*tclk-50p}
.meas tran v50_S6 FIND V(S6) AT={51*tclk-50p}
.meas tran v50_S7 FIND V(S7) AT={51*tclk-50p}
.meas tran v50_S8 FIND V(S8) AT={51*tclk-50p}
.meas tran v50_S9 FIND V(S9) AT={51*tclk-50p}
.meas tran v50_S10 FIND V(S10) AT={51*tclk-50p}
.meas tran v50_S11 FIND V(S11) AT={51*tclk-50p}
.meas tran v50_S12 FIND V(S12) AT={51*tclk-50p}
.meas tran v50_S13 FIND V(S13) AT={51*tclk-50p}
.meas tran v50_S14 FIND V(S14) AT={51*tclk-50p}
.meas tran v50_S15 FIND V(S15) AT={51*tclk-50p}
.meas tran prod_50 PARAM ((v50_S0>0.4)*1 + (v50_S1>0.4)*2 + (v50_S2>0.4)*4 + (v50_S3>0.4)*8 + (v50_S4>0.4)*16 + (v50_S5>0.4)*32 + (v50_S6>0.4)*64 + (v50_S7>0.4)*128 + (v50_S8>0.4)*256 + (v50_S9>0.4)*512 + (v50_S10>0.4)*1024 + (v50_S11>0.4)*2048 + (v50_S12>0.4)*4096 + (v50_S13>0.4)*8192 + (v50_S14>0.4)*16384 + (v50_S15>0.4)*32768)
.meas tran bad_50 PARAM (abs(prod_50-17248)>0.5)
.meas tran v51_S0 FIND V(S0) AT={52*tclk-50p}
.meas tran v51_S1 FIND V(S1) AT={52*tclk-50p}
.meas tran v51_S2 FIND V(S2) AT={52*tclk-50p}
.meas tran v51_S3 FIND V(S3) AT={52*tclk-50p}
.meas tran v51_S4 FIND V(S4) AT={52*tclk-50p}
.meas tran v51_S5 FIND V(S5) AT={52*tclk-50p}
.meas tran v51_S6 FIND V(S6) AT={52*tclk-50p}
.meas tran v51_S7 FIND V(S7) AT={52*tclk-50p}
.meas tran v51_S8 FIND V(S8) AT={52*tclk-50p}
.meas tran v51_S9 FIND V(S9) AT={52*tclk-50p}
.meas tran v51_S10 FIND V(S10) AT={52*tclk-50p}
.meas tran v51_S11 FIND V(S11) AT={52*tclk-50p}
.meas tran v51_S12 FIND V(S12) AT={52*tclk-50p}
.meas tran v51_S13 FIND V(S13) AT={52*tclk-50p}
.meas tran v51_S14 FIND V(S14) AT={52*tclk-50p}
.meas tran v51_S15 FIND V(S15) AT={52*tclk-50p}
.meas tran prod_51 PARAM ((v51_S0>0.4)*1 + (v51_S1>0.4)*2 + (v51_S2>0.4)*4 + (v51_S3>0.4)*8 + (v51_S4>0.4)*16 + (v51_S5>0.4)*32 + (v51_S6>0.4)*64 + (v51_S7>0.4)*128 + (v51_S8>0.4)*256 + (v51_S9>0.4)*512 + (v51_S10>0.4)*1024 + (v51_S11>0.4)*2048 + (v51_S12>0.4)*4096 + (v51_S13>0.4)*8192 + (v51_S14>0.4)*16384 + (v51_S15>0.4)*32768)
.meas tran bad_51 PARAM (abs(prod_51-21480)>0.5)
.meas tran v52_S0 FIND V(S0) AT={53*tclk-50p}
.meas tran v52_S1 FIND V(S1) AT={53*tclk-50p}
.meas tran v52_S2 FIND V(S2) AT={53*tclk-50p}
.meas tran v52_S3 FIND V(S3) AT={53*tclk-50p}
.meas tran v52_S4 FIND V(S4) AT={53*tclk-50p}
.meas tran v52_S5 FIND V(S5) AT={53*tclk-50p}
.meas tran v52_S6 FIND V(S6) AT={53*tclk-50p}
.meas tran v52_S7 FIND V(S7) AT={53*tclk-50p}
.meas tran v52_S8 FIND V(S8) AT={53*tclk-50p}
.meas tran v52_S9 FIND V(S9) AT={53*tclk-50p}
.meas tran v52_S10 FIND V(S10) AT={53*tclk-50p}
.meas tran v52_S11 FIND V(S11) AT={53*tclk-50p}
.meas tran v52_S12 FIND V(S12) AT={53*tclk-50p}
.meas tran v52_S13 FIND V(S13) AT={53*tclk-50p}
.meas tran v52_S14 FIND V(S14) AT={53*tclk-50p}
.meas tran v52_S15 FIND V(S15) AT={53*tclk-50p}
.meas tran prod_52 PARAM ((v52_S0>0.4)*1 + (v52_S1>0.4)*2 + (v52_S2>0.4)*4 + (v52_S3>0.4)*8 + (v52_S4>0.4)*16 + (v52_S5>0.4)*32 + (v52_S6>0.4)*64 + (v52_S7>0.4)*128 + (v52_S8>0.4)*256 + (v52_S9>0.4)*512 + (v52_S10>0.4)*1024 + (v52_S11>0.4)*2048 + (v52_S12>0.4)*4096 + (v52_S13>0.4)*8192 + (v52_S14>0.4)*16384 + (v52_S15>0.4)*32768)
.meas tran bad_52 PARAM (abs(prod_52-4797)>0.5)
.meas tran v53_S0 FIND V(S0) AT={54*tclk-50p}
.meas tran v53_S1 FIND V(S1) AT={54*tclk-50p}
.meas tran v53_S2 FIND V(S2) AT={54*tclk-50p}
.meas tran v53_S3 FIND V(S3) AT={54*tclk-50p}
.meas tran v53_S4 FIND V(S4) AT={54*tclk-50p}
.meas tran v53_S5 FIND V(S5) AT={54*tclk-50p}
.meas tran v53_S6 FIND V(S6) AT={54*tclk-50p}
.meas tran v53_S7 FIND V(S7) AT={54*tclk-50p}
.meas tran v53_S8 FIND V(S8) AT={54*tclk-50p}
.meas tran v53_S9 FIND V(S9) AT={54*tclk-50p}
.meas tran v53_S10 FIND V(S10) AT={54*tclk-50p}
.meas tran v53_S11 FIND V(S11) AT={54*tclk-50p}
.meas tran v53_S12 FIND V(S12) AT={54*tclk-50p}
.meas tran v53_S13 FIND V(S13) AT={54*tclk-50p}
.meas tran v53_S14 FIND V(S14) AT={54*tclk-50p}
.meas tran v53_S15 FIND V(S15) AT={54*tclk-50p}
.meas tran prod_53 PARAM ((v53_S0>0.4)*1 + (v53_S1>0.4)*2 + (v53_S2>0.4)*4 + (v53_S3>0.4)*8 + (v53_S4>0.4)*16 + (v53_S5>0.4)*32 + (v53_S6>0.4)*64 + (v53_S7>0.4)*128 + (v53_S8>0.4)*256 + (v53_S9>0.4)*512 + (v53_S10>0.4)*1024 + (v53_S11>0.4)*2048 + (v53_S12>0.4)*4096 + (v53_S13>0.4)*8192 + (v53_S14>0.4)*16384 + (v53_S15>0.4)*32768)
.meas tran bad_53 PARAM (abs(prod_53-14500)>0.5)
.meas tran v54_S0 FIND V(S0) AT={55*tclk-50p}
.meas tran v54_S1 FIND V(S1) AT={55*tclk-50p}
.meas tran v54_S2 FIND V(S2) AT={55*tclk-50p}
.meas tran v54_S3 FIND V(S3) AT={55*tclk-50p}
.meas tran v54_S4 FIND V(S4) AT={55*tclk-50p}
.meas tran v54_S5 FIND V(S5) AT={55*tclk-50p}
.meas tran v54_S6 FIND V(S6) AT={55*tclk-50p}
.meas tran v54_S7 FIND V(S7) AT={55*tclk-50p}
.meas tran v54_S8 FIND V(S8) AT={55*tclk-50p}
.meas tran v54_S9 FIND V(S9) AT={55*tclk-50p}
.meas tran v54_S10 FIND V(S10) AT={55*tclk-50p}
.meas tran v54_S11 FIND V(S11) AT={55*tclk-50p}
.meas tran v54_S12 FIND V(S12) AT={55*tclk-50p}
.meas tran v54_S13 FIND V(S13) AT={55*tclk-50p}
.meas tran v54_S14 FIND V(S14) AT={55*tclk-50p}
.meas tran v54_S15 FIND V(S15) AT={55*tclk-50p}
.meas tran prod_54 PARAM ((v54_S0>0.4)*1 + (v54_S1>0.4)*2 + (v54_S2>0.4)*4 + (v54_S3>0.4)*8 + (v54_S4>0.4)*16 + (v54_S5>0.4)*32 + (v54_S6>0.4)*64 + (v54_S7>0.4)*128 + (v54_S8>0.4)*256 + (v54_S9>0.4)*512 + (v54_S10>0.4)*1024 + (v54_S11>0.4)*2048 + (v54_S12>0.4)*4096 + (v54_S13>0.4)*8192 + (v54_S14>0.4)*16384 + (v54_S15>0.4)*32768)
.meas tran bad_54 PARAM (abs(prod_54-28792)>0.5)
.meas tran v55_S0 FIND V(S0) AT={56*tclk-50p}
.meas tran v55_S1 FIND V(S1) AT={56*tclk-50p}
.meas tran v55_S2 FIND V(S2) AT={56*tclk-50p}
.meas tran v55_S3 FIND V(S3) AT={56*tclk-50p}
.meas tran v55_S4 FIND V(S4) AT={56*tclk-50p}
.meas tran v55_S5 FIND V(S5) AT={56*tclk-50p}
.meas tran v55_S6 FIND V(S6) AT={56*tclk-50p}
.meas tran v55_S7 FIND V(S7) AT={56*tclk-50p}
.meas tran v55_S8 FIND V(S8) AT={56*tclk-50p}
.meas tran v55_S9 FIND V(S9) AT={56*tclk-50p}
.meas tran v55_S10 FIND V(S10) AT={56*tclk-50p}
.meas tran v55_S11 FIND V(S11) AT={56*tclk-50p}
.meas tran v55_S12 FIND V(S12) AT={56*tclk-50p}
.meas tran v55_S13 FIND V(S13) AT={56*tclk-50p}
.meas tran v55_S14 FIND V(S14) AT={56*tclk-50p}
.meas tran v55_S15 FIND V(S15) AT={56*tclk-50p}
.meas tran prod_55 PARAM ((v55_S0>0.4)*1 + (v55_S1>0.4)*2 + (v55_S2>0.4)*4 + (v55_S3>0.4)*8 + (v55_S4>0.4)*16 + (v55_S5>0.4)*32 + (v55_S6>0.4)*64 + (v55_S7>0.4)*128 + (v55_S8>0.4)*256 + (v55_S9>0.4)*512 + (v55_S10>0.4)*1024 + (v55_S11>0.4)*2048 + (v55_S12>0.4)*4096 + (v55_S13>0.4)*8192 + (v55_S14>0.4)*16384 + (v55_S15>0.4)*32768)
.meas tran bad_55 PARAM (abs(prod_55-32964)>0.5)
.meas tran v56_S0 FIND V(S0) AT={57*tclk-50p}
.meas tran v56_S1 FIND V(S1) AT={57*tclk-50p}
.meas tran v56_S2 FIND V(S2) AT={57*tclk-50p}
.meas tran v56_S3 FIND V(S3) AT={57*tclk-50p}
.meas tran v56_S4 FIND V(S4) AT={57*tclk-50p}
.meas tran v56_S5 FIND V(S5) AT={57*tclk-50p}
.meas tran v56_S6 FIND V(S6) AT={57*tclk-50p}
.meas tran v56_S7 FIND V(S7) AT={57*tclk-50p}
.meas tran v56_S8 FIND V(S8) AT={57*tclk-50p}
.meas tran v56_S9 FIND V(S9) AT={57*tclk-50p}
.meas tran v56_S10 FIND V(S10) AT={57*tclk-50p}
.meas tran v56_S11 FIND V(S11) AT={57*tclk-50p}
.meas tran v56_S12 FIND V(S12) AT={57*tclk-50p}
.meas tran v56_S13 FIND V(S13) AT={57*tclk-50p}
.meas tran v56_S14 FIND V(S14) AT={57*tclk-50p}
.meas tran v56_S15 FIND V(S15) AT={57*tclk-50p}
.meas tran prod_56 PARAM ((v56_S0>0.4)*1 + (v56_S1>0.4)*2 + (v56_S2>0.4)*4 + (v56_S3>0.4)*8 + (v56_S4>0.4)*16 + (v56_S5>0.4)*32 + (v56_S6>0.4)*64 + (v56_S7>0.4)*128 + (v56_S8>0.4)*256 + (v56_S9>0.4)*512 + (v56_S10>0.4)*1024 + (v56_S11>0.4)*2048 + (v56_S12>0.4)*4096 + (v56_S13>0.4)*8192 + (v56_S14>0.4)*16384 + (v56_S15>0.4)*32768)
.meas tran bad_56 PARAM (abs(prod_56-47276)>0.5)
.meas tran v57_S0 FIND V(S0) AT={58*tclk-50p}
.meas tran v57_S1 FIND V(S1) AT={58*tclk-50p}
.meas tran v57_S2 FIND V(S2) AT={58*tclk-50p}
.meas tran v57_S3 FIND V(S3) AT={58*tclk-50p}
.meas tran v57_S4 FIND V(S4) AT={58*tclk-50p}
.meas tran v57_S5 FIND V(S5) AT={58*tclk-50p}
.meas tran v57_S6 FIND V(S6) AT={58*tclk-50p}
.meas tran v57_S7 FIND V(S7) AT={58*tclk-50p}
.meas tran v57_S8 FIND V(S8) AT={58*tclk-50p}
.meas tran v57_S9 FIND V(S9) AT={58*tclk-50p}
.meas tran v57_S10 FIND V(S10) AT={58*tclk-50p}
.meas tran v57_S11 FIND V(S11) AT={58*tclk-50p}
.meas tran v57_S12 FIND V(S12) AT={58*tclk-50p}
.meas tran v57_S13 FIND V(S13) AT={58*tclk-50p}
.meas tran v57_S14 FIND V(S14) AT={58*tclk-50p}
.meas tran v57_S15 FIND V(S15) AT={58*tclk-50p}
.meas tran prod_57 PARAM ((v57_S0>0.4)*1 + (v57_S1>0.4)*2 + (v57_S2>0.4)*4 + (v57_S3>0.4)*8 + (v57_S4>0.4)*16 + (v57_S5>0.4)*32 + (v57_S6>0.4)*64 + (v57_S7>0.4)*128 + (v57_S8>0.4)*256 + (v57_S9>0.4)*512 + (v57_S10>0.4)*1024 + (v57_S11>0.4)*2048 + (v57_S12>0.4)*4096 + (v57_S13>0.4)*8192 + (v57_S14>0.4)*16384 + (v57_S15>0.4)*32768)
.meas tran bad_57 PARAM (abs(prod_57-3672)>0.5)
.meas tran v58_S0 FIND V(S0) AT={59*tclk-50p}
.meas tran v58_S1 FIND V(S1) AT={59*tclk-50p}
.meas tran v58_S2 FIND V(S2) AT={59*tclk-50p}
.meas tran v58_S3 FIND V(S3) AT={59*tclk-50p}
.meas tran v58_S4 FIND V(S4) AT={59*tclk-50p}
.meas tran v58_S5 FIND V(S5) AT={59*tclk-50p}
.meas tran v58_S6 FIND V(S6) AT={59*tclk-50p}
.meas tran v58_S7 FIND V(S7) AT={59*tclk-50p}
.meas tran v58_S8 FIND V(S8) AT={59*tclk-50p}
.meas tran v58_S9 FIND V(S9) AT={59*tclk-50p}
.meas tran v58_S10 FIND V(S10) AT={59*tclk-50p}
.meas tran v58_S11 FIND V(S11) AT={59*tclk-50p}
.meas tran v58_S12 FIND V(S12) AT={59*tclk-50p}
.meas tran v58_S13 FIND V(S13) AT={59*tclk-50p}
.meas tran v58_S14 FIND V(S14) AT={59*tclk-50p}
.meas tran v58_S15 FIND V(S15) AT={59*tclk-50p}
.meas tran prod_58 PARAM ((v58_S0>0.4)*1 + (v58_S1>0.4)*2 + (v58_S2>0.4)*4 + (v58_S3>0.4)*8 + (v58_S4>0.4)*16 + (v58_S5>0.4)*32 + (v58_S6>0.4)*64 + (v58_S7>0.4)*128 + (v58_S8>0.4)*256 + (v58_S9>0.4)*512 + (v58_S10>0.4)*1024 + (v58_S11>0.4)*2048 + (v58_S12>0.4)*4096 + (v58_S13>0.4)*8192 + (v58_S14>0.4)*16384 + (v58_S15>0.4)*32768)
.meas tran bad_58 PARAM (abs(prod_58-23716)>0.5)
.meas tran v59_S0 FIND V(S0) AT={60*tclk-50p}
.meas tran v59_S1 FIND V(S1) AT={60*tclk-50p}
.meas tran v59_S2 FIND V(S2) AT={60*tclk-50p}
.meas tran v59_S3 FIND V(S3) AT={60*tclk-50p}
.meas tran v59_S4 FIND V(S4) AT={60*tclk-50p}
.meas tran v59_S5 FIND V(S5) AT={60*tclk-50p}
.meas tran v59_S6 FIND V(S6) AT={60*tclk-50p}
.meas tran v59_S7 FIND V(S7) AT={60*tclk-50p}
.meas tran v59_S8 FIND V(S8) AT={60*tclk-50p}
.meas tran v59_S9 FIND V(S9) AT={60*tclk-50p}
.meas tran v59_S10 FIND V(S10) AT={60*tclk-50p}
.meas tran v59_S11 FIND V(S11) AT={60*tclk-50p}
.meas tran v59_S12 FIND V(S12) AT={60*tclk-50p}
.meas tran v59_S13 FIND V(S13) AT={60*tclk-50p}
.meas tran v59_S14 FIND V(S14) AT={60*tclk-50p}
.meas tran v59_S15 FIND V(S15) AT={60*tclk-50p}
.meas tran prod_59 PARAM ((v59_S0>0.4)*1 + (v59_S1>0.4)*2 + (v59_S2>0.4)*4 + (v59_S3>0.4)*8 + (v59_S4>0.4)*16 + (v59_S5>0.4)*32 + (v59_S6>0.4)*64 + (v59_S7>0.4)*128 + (v59_S8>0.4)*256 + (v59_S9>0.4)*512 + (v59_S10>0.4)*1024 + (v59_S11>0.4)*2048 + (v59_S12>0.4)*4096 + (v59_S13>0.4)*8192 + (v59_S14>0.4)*16384 + (v59_S15>0.4)*32768)
.meas tran bad_59 PARAM (abs(prod_59-9798)>0.5)
.meas tran v60_S0 FIND V(S0) AT={61*tclk-50p}
.meas tran v60_S1 FIND V(S1) AT={61*tclk-50p}
.meas tran v60_S2 FIND V(S2) AT={61*tclk-50p}
.meas tran v60_S3 FIND V(S3) AT={61*tclk-50p}
.meas tran v60_S4 FIND V(S4) AT={61*tclk-50p}
.meas tran v60_S5 FIND V(S5) AT={61*tclk-50p}
.meas tran v60_S6 FIND V(S6) AT={61*tclk-50p}
.meas tran v60_S7 FIND V(S7) AT={61*tclk-50p}
.meas tran v60_S8 FIND V(S8) AT={61*tclk-50p}
.meas tran v60_S9 FIND V(S9) AT={61*tclk-50p}
.meas tran v60_S10 FIND V(S10) AT={61*tclk-50p}
.meas tran v60_S11 FIND V(S11) AT={61*tclk-50p}
.meas tran v60_S12 FIND V(S12) AT={61*tclk-50p}
.meas tran v60_S13 FIND V(S13) AT={61*tclk-50p}
.meas tran v60_S14 FIND V(S14) AT={61*tclk-50p}
.meas tran v60_S15 FIND V(S15) AT={61*tclk-50p}
.meas tran prod_60 PARAM ((v60_S0>0.4)*1 + (v60_S1>0.4)*2 + (v60_S2>0.4)*4 + (v60_S3>0.4)*8 + (v60_S4>0.4)*16 + (v60_S5>0.4)*32 + (v60_S6>0.4)*64 + (v60_S7>0.4)*128 + (v60_S8>0.4)*256 + (v60_S9>0.4)*512 + (v60_S10>0.4)*1024 + (v60_S11>0.4)*2048 + (v60_S12>0.4)*4096 + (v60_S13>0.4)*8192 + (v60_S14>0.4)*16384 + (v60_S15>0.4)*32768)
.meas tran bad_60 PARAM (abs(prod_60-6528)>0.5)
.meas tran v61_S0 FIND V(S0) AT={62*tclk-50p}
.meas tran v61_S1 FIND V(S1) AT={62*tclk-50p}
.meas tran v61_S2 FIND V(S2) AT={62*tclk-50p}
.meas tran v61_S3 FIND V(S3) AT={62*tclk-50p}
.meas tran v61_S4 FIND V(S4) AT={62*tclk-50p}
.meas tran v61_S5 FIND V(S5) AT={62*tclk-50p}
.meas tran v61_S6 FIND V(S6) AT={62*tclk-50p}
.meas tran v61_S7 FIND V(S7) AT={62*tclk-50p}
.meas tran v61_S8 FIND V(S8) AT={62*tclk-50p}
.meas tran v61_S9 FIND V(S9) AT={62*tclk-50p}
.meas tran v61_S10 FIND V(S10) AT={62*tclk-50p}
.meas tran v61_S11 FIND V(S11) AT={62*tclk-50p}
.meas tran v61_S12 FIND V(S12) AT={62*tclk-50p}
.meas tran v61_S13 FIND V(S13) AT={62*tclk-50p}
.meas tran v61_S14 FIND V(S14) AT={62*tclk-50p}
.meas tran v61_S15 FIND V(S15) AT={62*tclk-50p}
.meas tran prod_61 PARAM ((v61_S0>0.4)*1 + (v61_S1>0.4)*2 + (v61_S2>0.4)*4 + (v61_S3>0.4)*8 + (v61_S4>0.4)*16 + (v61_S5>0.4)*32 + (v61_S6>0.4)*64 + (v61_S7>0.4)*128 + (v61_S8>0.4)*256 + (v61_S9>0.4)*512 + (v61_S10>0.4)*1024 + (v61_S11>0.4)*2048 + (v61_S12>0.4)*4096 + (v61_S13>0.4)*8192 + (v61_S14>0.4)*16384 + (v61_S15>0.4)*32768)
.meas tran bad_61 PARAM (abs(prod_61-28083)>0.5)
.meas tran v62_S0 FIND V(S0) AT={63*tclk-50p}
.meas tran v62_S1 FIND V(S1) AT={63*tclk-50p}
.meas tran v62_S2 FIND V(S2) AT={63*tclk-50p}
.meas tran v62_S3 FIND V(S3) AT={63*tclk-50p}
.meas tran v62_S4 FIND V(S4) AT={63*tclk-50p}
.meas tran v62_S5 FIND V(S5) AT={63*tclk-50p}
.meas tran v62_S6 FIND V(S6) AT={63*tclk-50p}
.meas tran v62_S7 FIND V(S7) AT={63*tclk-50p}
.meas tran v62_S8 FIND V(S8) AT={63*tclk-50p}
.meas tran v62_S9 FIND V(S9) AT={63*tclk-50p}
.meas tran v62_S10 FIND V(S10) AT={63*tclk-50p}
.meas tran v62_S11 FIND V(S11) AT={63*tclk-50p}
.meas tran v62_S12 FIND V(S12) AT={63*tclk-50p}
.meas tran v62_S13 FIND V(S13) AT={63*tclk-50p}
.meas tran v62_S14 FIND V(S14) AT={63*tclk-50p}
.meas tran v62_S15 FIND V(S15) AT={63*tclk-50p}
.meas tran prod_62 PARAM ((v62_S0>0.4)*1 + (v62_S1>0.4)*2 + (v62_S2>0.4)*4 + (v62_S3>0.4)*8 + (v62_S4>0.4)*16 + (v62_S5>0.4)*32 + (v62_S6>0.4)*64 + (v62_S7>0.4)*128 + (v62_S8>0.4)*256 + (v62_S9>0.4)*512 + (v62_S10>0.4)*1024 + (v62_S11>0.4)*2048 + (v62_S12>0.4)*4096 + (v62_S13>0.4)*8192 + (v62_S14>0.4)*16384 + (v62_S15>0.4)*32768)
.meas tran bad_62 PARAM (abs(prod_62-19800)>0.5)
.meas tran v63_S0 FIND V(S0) AT={64*tclk-50p}
.meas tran v63_S1 FIND V(S1) AT={64*tclk-50p}
.meas tran v63_S2 FIND V(S2) AT={64*tclk-50p}
.meas tran v63_S3 FIND V(S3) AT={64*tclk-50p}
.meas tran v63_S4 FIND V(S4) AT={64*tclk-50p}
.meas tran v63_S5 FIND V(S5) AT={64*tclk-50p}
.meas tran v63_S6 FIND V(S6) AT={64*tclk-50p}
.meas tran v63_S7 FIND V(S7) AT={64*tclk-50p}
.meas tran v63_S8 FIND V(S8) AT={64*tclk-50p}
.meas tran v63_S9 FIND V(S9) AT={64*tclk-50p}
.meas tran v63_S10 FIND V(S10) AT={64*tclk-50p}
.meas tran v63_S11 FIND V(S11) AT={64*tclk-50p}
.meas tran v63_S12 FIND V(S12) AT={64*tclk-50p}
.meas tran v63_S13 FIND V(S13) AT={64*tclk-50p}
.meas tran v63_S14 FIND V(S14) AT={64*tclk-50p}
.meas tran v63_S15 FIND V(S15) AT={64*tclk-50p}
.meas tran prod_63 PARAM ((v63_S0>0.4)*1 + (v63_S1>0.4)*2 + (v63_S2>0.4)*4 + (v63_S3>0.4)*8 + (v63_S4>0.4)*16 + (v63_S5>0.4)*32 + (v63_S6>0.4)*64 + (v63_S7>0.4)*128 + (v63_S8>0.4)*256 + (v63_S9>0.4)*512 + (v63_S10>0.4)*1024 + (v63_S11>0.4)*2048 + (v63_S12>0.4)*4096 + (v63_S13>0.4)*8192 + (v63_S14>0.4)*16384 + (v63_S15>0.4)*32768)
.meas tran bad_63 PARAM (abs(prod_63-10260)>0.5)
.meas tran v64_S0 FIND V(S0) AT={65*tclk-50p}
.meas tran v64_S1 FIND V(S1) AT={65*tclk-50p}
.meas tran v64_S2 FIND V(S2) AT={65*tclk-50p}
.meas tran v64_S3 FIND V(S3) AT={65*tclk-50p}
.meas tran v64_S4 FIND V(S4) AT={65*tclk-50p}
.meas tran v64_S5 FIND V(S5) AT={65*tclk-50p}
.meas tran v64_S6 FIND V(S6) AT={65*tclk-50p}
.meas tran v64_S7 FIND V(S7) AT={65*tclk-50p}
.meas tran v64_S8 FIND V(S8) AT={65*tclk-50p}
.meas tran v64_S9 FIND V(S9) AT={65*tclk-50p}
.meas tran v64_S10 FIND V(S10) AT={65*tclk-50p}
.meas tran v64_S11 FIND V(S11) AT={65*tclk-50p}
.meas tran v64_S12 FIND V(S12) AT={65*tclk-50p}
.meas tran v64_S13 FIND V(S13) AT={65*tclk-50p}
.meas tran v64_S14 FIND V(S14) AT={65*tclk-50p}
.meas tran v64_S15 FIND V(S15) AT={65*tclk-50p}
.meas tran prod_64 PARAM ((v64_S0>0.4)*1 + (v64_S1>0.4)*2 + (v64_S2>0.4)*4 + (v64_S3>0.4)*8 + (v64_S4>0.4)*16 + (v64_S5>0.4)*32 + (v64_S6>0.4)*64 + (v64_S7>0.4)*128 + (v64_S8>0.4)*256 + (v64_S9>0.4)*512 + (v64_S10>0.4)*1024 + (v64_S11>0.4)*2048 + (v64_S12>0.4)*4096 + (v64_S13>0.4)*8192 + (v64_S14>0.4)*16384 + (v64_S15>0.4)*32768)
.meas tran bad_64 PARAM (abs(prod_64-29503)>0.5)
.meas tran v65_S0 FIND V(S0) AT={66*tclk-50p}
.meas tran v65_S1 FIND V(S1) AT={66*tclk-50p}
.meas tran v65_S2 FIND V(S2) AT={66*tclk-50p}
.meas tran v65_S3 FIND V(S3) AT={66*tclk-50p}
.meas tran v65_S4 FIND V(S4) AT={66*tclk-50p}
.meas tran v65_S5 FIND V(S5) AT={66*tclk-50p}
.meas tran v65_S6 FIND V(S6) AT={66*tclk-50p}
.meas tran v65_S7 FIND V(S7) AT={66*tclk-50p}
.meas tran v65_S8 FIND V(S8) AT={66*tclk-50p}
.meas tran v65_S9 FIND V(S9) AT={66*tclk-50p}
.meas tran v65_S10 FIND V(S10) AT={66*tclk-50p}
.meas tran v65_S11 FIND V(S11) AT={66*tclk-50p}
.meas tran v65_S12 FIND V(S12) AT={66*tclk-50p}
.meas tran v65_S13 FIND V(S13) AT={66*tclk-50p}
.meas tran v65_S14 FIND V(S14) AT={66*tclk-50p}
.meas tran v65_S15 FIND V(S15) AT={66*tclk-50p}
.meas tran prod_65 PARAM ((v65_S0>0.4)*1 + (v65_S1>0.4)*2 + (v65_S2>0.4)*4 + (v65_S3>0.4)*8 + (v65_S4>0.4)*16 + (v65_S5>0.4)*32 + (v65_S6>0.4)*64 + (v65_S7>0.4)*128 + (v65_S8>0.4)*256 + (v65_S9>0.4)*512 + (v65_S10>0.4)*1024 + (v65_S11>0.4)*2048 + (v65_S12>0.4)*4096 + (v65_S13>0.4)*8192 + (v65_S14>0.4)*16384 + (v65_S15>0.4)*32768)
.meas tran bad_65 PARAM (abs(prod_65-4439)>0.5)
.meas tran v66_S0 FIND V(S0) AT={67*tclk-50p}
.meas tran v66_S1 FIND V(S1) AT={67*tclk-50p}
.meas tran v66_S2 FIND V(S2) AT={67*tclk-50p}
.meas tran v66_S3 FIND V(S3) AT={67*tclk-50p}
.meas tran v66_S4 FIND V(S4) AT={67*tclk-50p}
.meas tran v66_S5 FIND V(S5) AT={67*tclk-50p}
.meas tran v66_S6 FIND V(S6) AT={67*tclk-50p}
.meas tran v66_S7 FIND V(S7) AT={67*tclk-50p}
.meas tran v66_S8 FIND V(S8) AT={67*tclk-50p}
.meas tran v66_S9 FIND V(S9) AT={67*tclk-50p}
.meas tran v66_S10 FIND V(S10) AT={67*tclk-50p}
.meas tran v66_S11 FIND V(S11) AT={67*tclk-50p}
.meas tran v66_S12 FIND V(S12) AT={67*tclk-50p}
.meas tran v66_S13 FIND V(S13) AT={67*tclk-50p}
.meas tran v66_S14 FIND V(S14) AT={67*tclk-50p}
.meas tran v66_S15 FIND V(S15) AT={67*tclk-50p}
.meas tran prod_66 PARAM ((v66_S0>0.4)*1 + (v66_S1>0.4)*2 + (v66_S2>0.4)*4 + (v66_S3>0.4)*8 + (v66_S4>0.4)*16 + (v66_S5>0.4)*32 + (v66_S6>0.4)*64 + (v66_S7>0.4)*128 + (v66_S8>0.4)*256 + (v66_S9>0.4)*512 + (v66_S10>0.4)*1024 + (v66_S11>0.4)*2048 + (v66_S12>0.4)*4096 + (v66_S13>0.4)*8192 + (v66_S14>0.4)*16384 + (v66_S15>0.4)*32768)
.meas tran bad_66 PARAM (abs(prod_66-2220)>0.5)
.meas tran v67_S0 FIND V(S0) AT={68*tclk-50p}
.meas tran v67_S1 FIND V(S1) AT={68*tclk-50p}
.meas tran v67_S2 FIND V(S2) AT={68*tclk-50p}
.meas tran v67_S3 FIND V(S3) AT={68*tclk-50p}
.meas tran v67_S4 FIND V(S4) AT={68*tclk-50p}
.meas tran v67_S5 FIND V(S5) AT={68*tclk-50p}
.meas tran v67_S6 FIND V(S6) AT={68*tclk-50p}
.meas tran v67_S7 FIND V(S7) AT={68*tclk-50p}
.meas tran v67_S8 FIND V(S8) AT={68*tclk-50p}
.meas tran v67_S9 FIND V(S9) AT={68*tclk-50p}
.meas tran v67_S10 FIND V(S10) AT={68*tclk-50p}
.meas tran v67_S11 FIND V(S11) AT={68*tclk-50p}
.meas tran v67_S12 FIND V(S12) AT={68*tclk-50p}
.meas tran v67_S13 FIND V(S13) AT={68*tclk-50p}
.meas tran v67_S14 FIND V(S14) AT={68*tclk-50p}
.meas tran v67_S15 FIND V(S15) AT={68*tclk-50p}
.meas tran prod_67 PARAM ((v67_S0>0.4)*1 + (v67_S1>0.4)*2 + (v67_S2>0.4)*4 + (v67_S3>0.4)*8 + (v67_S4>0.4)*16 + (v67_S5>0.4)*32 + (v67_S6>0.4)*64 + (v67_S7>0.4)*128 + (v67_S8>0.4)*256 + (v67_S9>0.4)*512 + (v67_S10>0.4)*1024 + (v67_S11>0.4)*2048 + (v67_S12>0.4)*4096 + (v67_S13>0.4)*8192 + (v67_S14>0.4)*16384 + (v67_S15>0.4)*32768)
.meas tran bad_67 PARAM (abs(prod_67-3276)>0.5)
.meas tran v68_S0 FIND V(S0) AT={69*tclk-50p}
.meas tran v68_S1 FIND V(S1) AT={69*tclk-50p}
.meas tran v68_S2 FIND V(S2) AT={69*tclk-50p}
.meas tran v68_S3 FIND V(S3) AT={69*tclk-50p}
.meas tran v68_S4 FIND V(S4) AT={69*tclk-50p}
.meas tran v68_S5 FIND V(S5) AT={69*tclk-50p}
.meas tran v68_S6 FIND V(S6) AT={69*tclk-50p}
.meas tran v68_S7 FIND V(S7) AT={69*tclk-50p}
.meas tran v68_S8 FIND V(S8) AT={69*tclk-50p}
.meas tran v68_S9 FIND V(S9) AT={69*tclk-50p}
.meas tran v68_S10 FIND V(S10) AT={69*tclk-50p}
.meas tran v68_S11 FIND V(S11) AT={69*tclk-50p}
.meas tran v68_S12 FIND V(S12) AT={69*tclk-50p}
.meas tran v68_S13 FIND V(S13) AT={69*tclk-50p}
.meas tran v68_S14 FIND V(S14) AT={69*tclk-50p}
.meas tran v68_S15 FIND V(S15) AT={69*tclk-50p}
.meas tran prod_68 PARAM ((v68_S0>0.4)*1 + (v68_S1>0.4)*2 + (v68_S2>0.4)*4 + (v68_S3>0.4)*8 + (v68_S4>0.4)*16 + (v68_S5>0.4)*32 + (v68_S6>0.4)*64 + (v68_S7>0.4)*128 + (v68_S8>0.4)*256 + (v68_S9>0.4)*512 + (v68_S10>0.4)*1024 + (v68_S11>0.4)*2048 + (v68_S12>0.4)*4096 + (v68_S13>0.4)*8192 + (v68_S14>0.4)*16384 + (v68_S15>0.4)*32768)
.meas tran bad_68 PARAM (abs(prod_68-6848)>0.5)
.meas tran v69_S0 FIND V(S0) AT={70*tclk-50p}
.meas tran v69_S1 FIND V(S1) AT={70*tclk-50p}
.meas tran v69_S2 FIND V(S2) AT={70*tclk-50p}
.meas tran v69_S3 FIND V(S3) AT={70*tclk-50p}
.meas tran v69_S4 FIND V(S4) AT={70*tclk-50p}
.meas tran v69_S5 FIND V(S5) AT={70*tclk-50p}
.meas tran v69_S6 FIND V(S6) AT={70*tclk-50p}
.meas tran v69_S7 FIND V(S7) AT={70*tclk-50p}
.meas tran v69_S8 FIND V(S8) AT={70*tclk-50p}
.meas tran v69_S9 FIND V(S9) AT={70*tclk-50p}
.meas tran v69_S10 FIND V(S10) AT={70*tclk-50p}
.meas tran v69_S11 FIND V(S11) AT={70*tclk-50p}
.meas tran v69_S12 FIND V(S12) AT={70*tclk-50p}
.meas tran v69_S13 FIND V(S13) AT={70*tclk-50p}
.meas tran v69_S14 FIND V(S14) AT={70*tclk-50p}
.meas tran v69_S15 FIND V(S15) AT={70*tclk-50p}
.meas tran prod_69 PARAM ((v69_S0>0.4)*1 + (v69_S1>0.4)*2 + (v69_S2>0.4)*4 + (v69_S3>0.4)*8 + (v69_S4>0.4)*16 + (v69_S5>0.4)*32 + (v69_S6>0.4)*64 + (v69_S7>0.4)*128 + (v69_S8>0.4)*256 + (v69_S9>0.4)*512 + (v69_S10>0.4)*1024 + (v69_S11>0.4)*2048 + (v69_S12>0.4)*4096 + (v69_S13>0.4)*8192 + (v69_S14>0.4)*16384 + (v69_S15>0.4)*32768)
.meas tran bad_69 PARAM (abs(prod_69-3872)>0.5)
.meas tran v70_S0 FIND V(S0) AT={71*tclk-50p}
.meas tran v70_S1 FIND V(S1) AT={71*tclk-50p}
.meas tran v70_S2 FIND V(S2) AT={71*tclk-50p}
.meas tran v70_S3 FIND V(S3) AT={71*tclk-50p}
.meas tran v70_S4 FIND V(S4) AT={71*tclk-50p}
.meas tran v70_S5 FIND V(S5) AT={71*tclk-50p}
.meas tran v70_S6 FIND V(S6) AT={71*tclk-50p}
.meas tran v70_S7 FIND V(S7) AT={71*tclk-50p}
.meas tran v70_S8 FIND V(S8) AT={71*tclk-50p}
.meas tran v70_S9 FIND V(S9) AT={71*tclk-50p}
.meas tran v70_S10 FIND V(S10) AT={71*tclk-50p}
.meas tran v70_S11 FIND V(S11) AT={71*tclk-50p}
.meas tran v70_S12 FIND V(S12) AT={71*tclk-50p}
.meas tran v70_S13 FIND V(S13) AT={71*tclk-50p}
.meas tran v70_S14 FIND V(S14) AT={71*tclk-50p}
.meas tran v70_S15 FIND V(S15) AT={71*tclk-50p}
.meas tran prod_70 PARAM ((v70_S0>0.4)*1 + (v70_S1>0.4)*2 + (v70_S2>0.4)*4 + (v70_S3>0.4)*8 + (v70_S4>0.4)*16 + (v70_S5>0.4)*32 + (v70_S6>0.4)*64 + (v70_S7>0.4)*128 + (v70_S8>0.4)*256 + (v70_S9>0.4)*512 + (v70_S10>0.4)*1024 + (v70_S11>0.4)*2048 + (v70_S12>0.4)*4096 + (v70_S13>0.4)*8192 + (v70_S14>0.4)*16384 + (v70_S15>0.4)*32768)
.meas tran bad_70 PARAM (abs(prod_70-29880)>0.5)
.meas tran v71_S0 FIND V(S0) AT={72*tclk-50p}
.meas tran v71_S1 FIND V(S1) AT={72*tclk-50p}
.meas tran v71_S2 FIND V(S2) AT={72*tclk-50p}
.meas tran v71_S3 FIND V(S3) AT={72*tclk-50p}
.meas tran v71_S4 FIND V(S4) AT={72*tclk-50p}
.meas tran v71_S5 FIND V(S5) AT={72*tclk-50p}
.meas tran v71_S6 FIND V(S6) AT={72*tclk-50p}
.meas tran v71_S7 FIND V(S7) AT={72*tclk-50p}
.meas tran v71_S8 FIND V(S8) AT={72*tclk-50p}
.meas tran v71_S9 FIND V(S9) AT={72*tclk-50p}
.meas tran v71_S10 FIND V(S10) AT={72*tclk-50p}
.meas tran v71_S11 FIND V(S11) AT={72*tclk-50p}
.meas tran v71_S12 FIND V(S12) AT={72*tclk-50p}
.meas tran v71_S13 FIND V(S13) AT={72*tclk-50p}
.meas tran v71_S14 FIND V(S14) AT={72*tclk-50p}
.meas tran v71_S15 FIND V(S15) AT={72*tclk-50p}
.meas tran prod_71 PARAM ((v71_S0>0.4)*1 + (v71_S1>0.4)*2 + (v71_S2>0.4)*4 + (v71_S3>0.4)*8 + (v71_S4>0.4)*16 + (v71_S5>0.4)*32 + (v71_S6>0.4)*64 + (v71_S7>0.4)*128 + (v71_S8>0.4)*256 + (v71_S9>0.4)*512 + (v71_S10>0.4)*1024 + (v71_S11>0.4)*2048 + (v71_S12>0.4)*4096 + (v71_S13>0.4)*8192 + (v71_S14>0.4)*16384 + (v71_S15>0.4)*32768)
.meas tran bad_71 PARAM (abs(prod_71-6888)>0.5)
.meas tran v72_S0 FIND V(S0) AT={73*tclk-50p}
.meas tran v72_S1 FIND V(S1) AT={73*tclk-50p}
.meas tran v72_S2 FIND V(S2) AT={73*tclk-50p}
.meas tran v72_S3 FIND V(S3) AT={73*tclk-50p}
.meas tran v72_S4 FIND V(S4) AT={73*tclk-50p}
.meas tran v72_S5 FIND V(S5) AT={73*tclk-50p}
.meas tran v72_S6 FIND V(S6) AT={73*tclk-50p}
.meas tran v72_S7 FIND V(S7) AT={73*tclk-50p}
.meas tran v72_S8 FIND V(S8) AT={73*tclk-50p}
.meas tran v72_S9 FIND V(S9) AT={73*tclk-50p}
.meas tran v72_S10 FIND V(S10) AT={73*tclk-50p}
.meas tran v72_S11 FIND V(S11) AT={73*tclk-50p}
.meas tran v72_S12 FIND V(S12) AT={73*tclk-50p}
.meas tran v72_S13 FIND V(S13) AT={73*tclk-50p}
.meas tran v72_S14 FIND V(S14) AT={73*tclk-50p}
.meas tran v72_S15 FIND V(S15) AT={73*tclk-50p}
.meas tran prod_72 PARAM ((v72_S0>0.4)*1 + (v72_S1>0.4)*2 + (v72_S2>0.4)*4 + (v72_S3>0.4)*8 + (v72_S4>0.4)*16 + (v72_S5>0.4)*32 + (v72_S6>0.4)*64 + (v72_S7>0.4)*128 + (v72_S8>0.4)*256 + (v72_S9>0.4)*512 + (v72_S10>0.4)*1024 + (v72_S11>0.4)*2048 + (v72_S12>0.4)*4096 + (v72_S13>0.4)*8192 + (v72_S14>0.4)*16384 + (v72_S15>0.4)*32768)
.meas tran bad_72 PARAM (abs(prod_72-2816)>0.5)
.meas tran v73_S0 FIND V(S0) AT={74*tclk-50p}
.meas tran v73_S1 FIND V(S1) AT={74*tclk-50p}
.meas tran v73_S2 FIND V(S2) AT={74*tclk-50p}
.meas tran v73_S3 FIND V(S3) AT={74*tclk-50p}
.meas tran v73_S4 FIND V(S4) AT={74*tclk-50p}
.meas tran v73_S5 FIND V(S5) AT={74*tclk-50p}
.meas tran v73_S6 FIND V(S6) AT={74*tclk-50p}
.meas tran v73_S7 FIND V(S7) AT={74*tclk-50p}
.meas tran v73_S8 FIND V(S8) AT={74*tclk-50p}
.meas tran v73_S9 FIND V(S9) AT={74*tclk-50p}
.meas tran v73_S10 FIND V(S10) AT={74*tclk-50p}
.meas tran v73_S11 FIND V(S11) AT={74*tclk-50p}
.meas tran v73_S12 FIND V(S12) AT={74*tclk-50p}
.meas tran v73_S13 FIND V(S13) AT={74*tclk-50p}
.meas tran v73_S14 FIND V(S14) AT={74*tclk-50p}
.meas tran v73_S15 FIND V(S15) AT={74*tclk-50p}
.meas tran prod_73 PARAM ((v73_S0>0.4)*1 + (v73_S1>0.4)*2 + (v73_S2>0.4)*4 + (v73_S3>0.4)*8 + (v73_S4>0.4)*16 + (v73_S5>0.4)*32 + (v73_S6>0.4)*64 + (v73_S7>0.4)*128 + (v73_S8>0.4)*256 + (v73_S9>0.4)*512 + (v73_S10>0.4)*1024 + (v73_S11>0.4)*2048 + (v73_S12>0.4)*4096 + (v73_S13>0.4)*8192 + (v73_S14>0.4)*16384 + (v73_S15>0.4)*32768)
.meas tran bad_73 PARAM (abs(prod_73-795)>0.5)
.meas tran v74_S0 FIND V(S0) AT={75*tclk-50p}
.meas tran v74_S1 FIND V(S1) AT={75*tclk-50p}
.meas tran v74_S2 FIND V(S2) AT={75*tclk-50p}
.meas tran v74_S3 FIND V(S3) AT={75*tclk-50p}
.meas tran v74_S4 FIND V(S4) AT={75*tclk-50p}
.meas tran v74_S5 FIND V(S5) AT={75*tclk-50p}
.meas tran v74_S6 FIND V(S6) AT={75*tclk-50p}
.meas tran v74_S7 FIND V(S7) AT={75*tclk-50p}
.meas tran v74_S8 FIND V(S8) AT={75*tclk-50p}
.meas tran v74_S9 FIND V(S9) AT={75*tclk-50p}
.meas tran v74_S10 FIND V(S10) AT={75*tclk-50p}
.meas tran v74_S11 FIND V(S11) AT={75*tclk-50p}
.meas tran v74_S12 FIND V(S12) AT={75*tclk-50p}
.meas tran v74_S13 FIND V(S13) AT={75*tclk-50p}
.meas tran v74_S14 FIND V(S14) AT={75*tclk-50p}
.meas tran v74_S15 FIND V(S15) AT={75*tclk-50p}
.meas tran prod_74 PARAM ((v74_S0>0.4)*1 + (v74_S1>0.4)*2 + (v74_S2>0.4)*4 + (v74_S3>0.4)*8 + (v74_S4>0.4)*16 + (v74_S5>0.4)*32 + (v74_S6>0.4)*64 + (v74_S7>0.4)*128 + (v74_S8>0.4)*256 + (v74_S9>0.4)*512 + (v74_S10>0.4)*1024 + (v74_S11>0.4)*2048 + (v74_S12>0.4)*4096 + (v74_S13>0.4)*8192 + (v74_S14>0.4)*16384 + (v74_S15>0.4)*32768)
.meas tran bad_74 PARAM (abs(prod_74-5060)>0.5)
.meas tran v75_S0 FIND V(S0) AT={76*tclk-50p}
.meas tran v75_S1 FIND V(S1) AT={76*tclk-50p}
.meas tran v75_S2 FIND V(S2) AT={76*tclk-50p}
.meas tran v75_S3 FIND V(S3) AT={76*tclk-50p}
.meas tran v75_S4 FIND V(S4) AT={76*tclk-50p}
.meas tran v75_S5 FIND V(S5) AT={76*tclk-50p}
.meas tran v75_S6 FIND V(S6) AT={76*tclk-50p}
.meas tran v75_S7 FIND V(S7) AT={76*tclk-50p}
.meas tran v75_S8 FIND V(S8) AT={76*tclk-50p}
.meas tran v75_S9 FIND V(S9) AT={76*tclk-50p}
.meas tran v75_S10 FIND V(S10) AT={76*tclk-50p}
.meas tran v75_S11 FIND V(S11) AT={76*tclk-50p}
.meas tran v75_S12 FIND V(S12) AT={76*tclk-50p}
.meas tran v75_S13 FIND V(S13) AT={76*tclk-50p}
.meas tran v75_S14 FIND V(S14) AT={76*tclk-50p}
.meas tran v75_S15 FIND V(S15) AT={76*tclk-50p}
.meas tran prod_75 PARAM ((v75_S0>0.4)*1 + (v75_S1>0.4)*2 + (v75_S2>0.4)*4 + (v75_S3>0.4)*8 + (v75_S4>0.4)*16 + (v75_S5>0.4)*32 + (v75_S6>0.4)*64 + (v75_S7>0.4)*128 + (v75_S8>0.4)*256 + (v75_S9>0.4)*512 + (v75_S10>0.4)*1024 + (v75_S11>0.4)*2048 + (v75_S12>0.4)*4096 + (v75_S13>0.4)*8192 + (v75_S14>0.4)*16384 + (v75_S15>0.4)*32768)
.meas tran bad_75 PARAM (abs(prod_75-0)>0.5)
.meas tran v76_S0 FIND V(S0) AT={77*tclk-50p}
.meas tran v76_S1 FIND V(S1) AT={77*tclk-50p}
.meas tran v76_S2 FIND V(S2) AT={77*tclk-50p}
.meas tran v76_S3 FIND V(S3) AT={77*tclk-50p}
.meas tran v76_S4 FIND V(S4) AT={77*tclk-50p}
.meas tran v76_S5 FIND V(S5) AT={77*tclk-50p}
.meas tran v76_S6 FIND V(S6) AT={77*tclk-50p}
.meas tran v76_S7 FIND V(S7) AT={77*tclk-50p}
.meas tran v76_S8 FIND V(S8) AT={77*tclk-50p}
.meas tran v76_S9 FIND V(S9) AT={77*tclk-50p}
.meas tran v76_S10 FIND V(S10) AT={77*tclk-50p}
.meas tran v76_S11 FIND V(S11) AT={77*tclk-50p}
.meas tran v76_S12 FIND V(S12) AT={77*tclk-50p}
.meas tran v76_S13 FIND V(S13) AT={77*tclk-50p}
.meas tran v76_S14 FIND V(S14) AT={77*tclk-50p}
.meas tran v76_S15 FIND V(S15) AT={77*tclk-50p}
.meas tran prod_76 PARAM ((v76_S0>0.4)*1 + (v76_S1>0.4)*2 + (v76_S2>0.4)*4 + (v76_S3>0.4)*8 + (v76_S4>0.4)*16 + (v76_S5>0.4)*32 + (v76_S6>0.4)*64 + (v76_S7>0.4)*128 + (v76_S8>0.4)*256 + (v76_S9>0.4)*512 + (v76_S10>0.4)*1024 + (v76_S11>0.4)*2048 + (v76_S12>0.4)*4096 + (v76_S13>0.4)*8192 + (v76_S14>0.4)*16384 + (v76_S15>0.4)*32768)
.meas tran bad_76 PARAM (abs(prod_76-8866)>0.5)
.meas tran v77_S0 FIND V(S0) AT={78*tclk-50p}
.meas tran v77_S1 FIND V(S1) AT={78*tclk-50p}
.meas tran v77_S2 FIND V(S2) AT={78*tclk-50p}
.meas tran v77_S3 FIND V(S3) AT={78*tclk-50p}
.meas tran v77_S4 FIND V(S4) AT={78*tclk-50p}
.meas tran v77_S5 FIND V(S5) AT={78*tclk-50p}
.meas tran v77_S6 FIND V(S6) AT={78*tclk-50p}
.meas tran v77_S7 FIND V(S7) AT={78*tclk-50p}
.meas tran v77_S8 FIND V(S8) AT={78*tclk-50p}
.meas tran v77_S9 FIND V(S9) AT={78*tclk-50p}
.meas tran v77_S10 FIND V(S10) AT={78*tclk-50p}
.meas tran v77_S11 FIND V(S11) AT={78*tclk-50p}
.meas tran v77_S12 FIND V(S12) AT={78*tclk-50p}
.meas tran v77_S13 FIND V(S13) AT={78*tclk-50p}
.meas tran v77_S14 FIND V(S14) AT={78*tclk-50p}
.meas tran v77_S15 FIND V(S15) AT={78*tclk-50p}
.meas tran prod_77 PARAM ((v77_S0>0.4)*1 + (v77_S1>0.4)*2 + (v77_S2>0.4)*4 + (v77_S3>0.4)*8 + (v77_S4>0.4)*16 + (v77_S5>0.4)*32 + (v77_S6>0.4)*64 + (v77_S7>0.4)*128 + (v77_S8>0.4)*256 + (v77_S9>0.4)*512 + (v77_S10>0.4)*1024 + (v77_S11>0.4)*2048 + (v77_S12>0.4)*4096 + (v77_S13>0.4)*8192 + (v77_S14>0.4)*16384 + (v77_S15>0.4)*32768)
.meas tran bad_77 PARAM (abs(prod_77-1302)>0.5)
.meas tran v78_S0 FIND V(S0) AT={79*tclk-50p}
.meas tran v78_S1 FIND V(S1) AT={79*tclk-50p}
.meas tran v78_S2 FIND V(S2) AT={79*tclk-50p}
.meas tran v78_S3 FIND V(S3) AT={79*tclk-50p}
.meas tran v78_S4 FIND V(S4) AT={79*tclk-50p}
.meas tran v78_S5 FIND V(S5) AT={79*tclk-50p}
.meas tran v78_S6 FIND V(S6) AT={79*tclk-50p}
.meas tran v78_S7 FIND V(S7) AT={79*tclk-50p}
.meas tran v78_S8 FIND V(S8) AT={79*tclk-50p}
.meas tran v78_S9 FIND V(S9) AT={79*tclk-50p}
.meas tran v78_S10 FIND V(S10) AT={79*tclk-50p}
.meas tran v78_S11 FIND V(S11) AT={79*tclk-50p}
.meas tran v78_S12 FIND V(S12) AT={79*tclk-50p}
.meas tran v78_S13 FIND V(S13) AT={79*tclk-50p}
.meas tran v78_S14 FIND V(S14) AT={79*tclk-50p}
.meas tran v78_S15 FIND V(S15) AT={79*tclk-50p}
.meas tran prod_78 PARAM ((v78_S0>0.4)*1 + (v78_S1>0.4)*2 + (v78_S2>0.4)*4 + (v78_S3>0.4)*8 + (v78_S4>0.4)*16 + (v78_S5>0.4)*32 + (v78_S6>0.4)*64 + (v78_S7>0.4)*128 + (v78_S8>0.4)*256 + (v78_S9>0.4)*512 + (v78_S10>0.4)*1024 + (v78_S11>0.4)*2048 + (v78_S12>0.4)*4096 + (v78_S13>0.4)*8192 + (v78_S14>0.4)*16384 + (v78_S15>0.4)*32768)
.meas tran bad_78 PARAM (abs(prod_78-1643)>0.5)
.meas tran v79_S0 FIND V(S0) AT={80*tclk-50p}
.meas tran v79_S1 FIND V(S1) AT={80*tclk-50p}
.meas tran v79_S2 FIND V(S2) AT={80*tclk-50p}
.meas tran v79_S3 FIND V(S3) AT={80*tclk-50p}
.meas tran v79_S4 FIND V(S4) AT={80*tclk-50p}
.meas tran v79_S5 FIND V(S5) AT={80*tclk-50p}
.meas tran v79_S6 FIND V(S6) AT={80*tclk-50p}
.meas tran v79_S7 FIND V(S7) AT={80*tclk-50p}
.meas tran v79_S8 FIND V(S8) AT={80*tclk-50p}
.meas tran v79_S9 FIND V(S9) AT={80*tclk-50p}
.meas tran v79_S10 FIND V(S10) AT={80*tclk-50p}
.meas tran v79_S11 FIND V(S11) AT={80*tclk-50p}
.meas tran v79_S12 FIND V(S12) AT={80*tclk-50p}
.meas tran v79_S13 FIND V(S13) AT={80*tclk-50p}
.meas tran v79_S14 FIND V(S14) AT={80*tclk-50p}
.meas tran v79_S15 FIND V(S15) AT={80*tclk-50p}
.meas tran prod_79 PARAM ((v79_S0>0.4)*1 + (v79_S1>0.4)*2 + (v79_S2>0.4)*4 + (v79_S3>0.4)*8 + (v79_S4>0.4)*16 + (v79_S5>0.4)*32 + (v79_S6>0.4)*64 + (v79_S7>0.4)*128 + (v79_S8>0.4)*256 + (v79_S9>0.4)*512 + (v79_S10>0.4)*1024 + (v79_S11>0.4)*2048 + (v79_S12>0.4)*4096 + (v79_S13>0.4)*8192 + (v79_S14>0.4)*16384 + (v79_S15>0.4)*32768)
.meas tran bad_79 PARAM (abs(prod_79-11342)>0.5)
.meas tran v80_S0 FIND V(S0) AT={81*tclk-50p}
.meas tran v80_S1 FIND V(S1) AT={81*tclk-50p}
.meas tran v80_S2 FIND V(S2) AT={81*tclk-50p}
.meas tran v80_S3 FIND V(S3) AT={81*tclk-50p}
.meas tran v80_S4 FIND V(S4) AT={81*tclk-50p}
.meas tran v80_S5 FIND V(S5) AT={81*tclk-50p}
.meas tran v80_S6 FIND V(S6) AT={81*tclk-50p}
.meas tran v80_S7 FIND V(S7) AT={81*tclk-50p}
.meas tran v80_S8 FIND V(S8) AT={81*tclk-50p}
.meas tran v80_S9 FIND V(S9) AT={81*tclk-50p}
.meas tran v80_S10 FIND V(S10) AT={81*tclk-50p}
.meas tran v80_S11 FIND V(S11) AT={81*tclk-50p}
.meas tran v80_S12 FIND V(S12) AT={81*tclk-50p}
.meas tran v80_S13 FIND V(S13) AT={81*tclk-50p}
.meas tran v80_S14 FIND V(S14) AT={81*tclk-50p}
.meas tran v80_S15 FIND V(S15) AT={81*tclk-50p}
.meas tran prod_80 PARAM ((v80_S0>0.4)*1 + (v80_S1>0.4)*2 + (v80_S2>0.4)*4 + (v80_S3>0.4)*8 + (v80_S4>0.4)*16 + (v80_S5>0.4)*32 + (v80_S6>0.4)*64 + (v80_S7>0.4)*128 + (v80_S8>0.4)*256 + (v80_S9>0.4)*512 + (v80_S10>0.4)*1024 + (v80_S11>0.4)*2048 + (v80_S12>0.4)*4096 + (v80_S13>0.4)*8192 + (v80_S14>0.4)*16384 + (v80_S15>0.4)*32768)
.meas tran bad_80 PARAM (abs(prod_80-22892)>0.5)
.meas tran v81_S0 FIND V(S0) AT={82*tclk-50p}
.meas tran v81_S1 FIND V(S1) AT={82*tclk-50p}
.meas tran v81_S2 FIND V(S2) AT={82*tclk-50p}
.meas tran v81_S3 FIND V(S3) AT={82*tclk-50p}
.meas tran v81_S4 FIND V(S4) AT={82*tclk-50p}
.meas tran v81_S5 FIND V(S5) AT={82*tclk-50p}
.meas tran v81_S6 FIND V(S6) AT={82*tclk-50p}
.meas tran v81_S7 FIND V(S7) AT={82*tclk-50p}
.meas tran v81_S8 FIND V(S8) AT={82*tclk-50p}
.meas tran v81_S9 FIND V(S9) AT={82*tclk-50p}
.meas tran v81_S10 FIND V(S10) AT={82*tclk-50p}
.meas tran v81_S11 FIND V(S11) AT={82*tclk-50p}
.meas tran v81_S12 FIND V(S12) AT={82*tclk-50p}
.meas tran v81_S13 FIND V(S13) AT={82*tclk-50p}
.meas tran v81_S14 FIND V(S14) AT={82*tclk-50p}
.meas tran v81_S15 FIND V(S15) AT={82*tclk-50p}
.meas tran prod_81 PARAM ((v81_S0>0.4)*1 + (v81_S1>0.4)*2 + (v81_S2>0.4)*4 + (v81_S3>0.4)*8 + (v81_S4>0.4)*16 + (v81_S5>0.4)*32 + (v81_S6>0.4)*64 + (v81_S7>0.4)*128 + (v81_S8>0.4)*256 + (v81_S9>0.4)*512 + (v81_S10>0.4)*1024 + (v81_S11>0.4)*2048 + (v81_S12>0.4)*4096 + (v81_S13>0.4)*8192 + (v81_S14>0.4)*16384 + (v81_S15>0.4)*32768)
.meas tran bad_81 PARAM (abs(prod_81-22990)>0.5)
.meas tran v82_S0 FIND V(S0) AT={83*tclk-50p}
.meas tran v82_S1 FIND V(S1) AT={83*tclk-50p}
.meas tran v82_S2 FIND V(S2) AT={83*tclk-50p}
.meas tran v82_S3 FIND V(S3) AT={83*tclk-50p}
.meas tran v82_S4 FIND V(S4) AT={83*tclk-50p}
.meas tran v82_S5 FIND V(S5) AT={83*tclk-50p}
.meas tran v82_S6 FIND V(S6) AT={83*tclk-50p}
.meas tran v82_S7 FIND V(S7) AT={83*tclk-50p}
.meas tran v82_S8 FIND V(S8) AT={83*tclk-50p}
.meas tran v82_S9 FIND V(S9) AT={83*tclk-50p}
.meas tran v82_S10 FIND V(S10) AT={83*tclk-50p}
.meas tran v82_S11 FIND V(S11) AT={83*tclk-50p}
.meas tran v82_S12 FIND V(S12) AT={83*tclk-50p}
.meas tran v82_S13 FIND V(S13) AT={83*tclk-50p}
.meas tran v82_S14 FIND V(S14) AT={83*tclk-50p}
.meas tran v82_S15 FIND V(S15) AT={83*tclk-50p}
.meas tran prod_82 PARAM ((v82_S0>0.4)*1 + (v82_S1>0.4)*2 + (v82_S2>0.4)*4 + (v82_S3>0.4)*8 + (v82_S4>0.4)*16 + (v82_S5>0.4)*32 + (v82_S6>0.4)*64 + (v82_S7>0.4)*128 + (v82_S8>0.4)*256 + (v82_S9>0.4)*512 + (v82_S10>0.4)*1024 + (v82_S11>0.4)*2048 + (v82_S12>0.4)*4096 + (v82_S13>0.4)*8192 + (v82_S14>0.4)*16384 + (v82_S15>0.4)*32768)
.meas tran bad_82 PARAM (abs(prod_82-22240)>0.5)
.meas tran v83_S0 FIND V(S0) AT={84*tclk-50p}
.meas tran v83_S1 FIND V(S1) AT={84*tclk-50p}
.meas tran v83_S2 FIND V(S2) AT={84*tclk-50p}
.meas tran v83_S3 FIND V(S3) AT={84*tclk-50p}
.meas tran v83_S4 FIND V(S4) AT={84*tclk-50p}
.meas tran v83_S5 FIND V(S5) AT={84*tclk-50p}
.meas tran v83_S6 FIND V(S6) AT={84*tclk-50p}
.meas tran v83_S7 FIND V(S7) AT={84*tclk-50p}
.meas tran v83_S8 FIND V(S8) AT={84*tclk-50p}
.meas tran v83_S9 FIND V(S9) AT={84*tclk-50p}
.meas tran v83_S10 FIND V(S10) AT={84*tclk-50p}
.meas tran v83_S11 FIND V(S11) AT={84*tclk-50p}
.meas tran v83_S12 FIND V(S12) AT={84*tclk-50p}
.meas tran v83_S13 FIND V(S13) AT={84*tclk-50p}
.meas tran v83_S14 FIND V(S14) AT={84*tclk-50p}
.meas tran v83_S15 FIND V(S15) AT={84*tclk-50p}
.meas tran prod_83 PARAM ((v83_S0>0.4)*1 + (v83_S1>0.4)*2 + (v83_S2>0.4)*4 + (v83_S3>0.4)*8 + (v83_S4>0.4)*16 + (v83_S5>0.4)*32 + (v83_S6>0.4)*64 + (v83_S7>0.4)*128 + (v83_S8>0.4)*256 + (v83_S9>0.4)*512 + (v83_S10>0.4)*1024 + (v83_S11>0.4)*2048 + (v83_S12>0.4)*4096 + (v83_S13>0.4)*8192 + (v83_S14>0.4)*16384 + (v83_S15>0.4)*32768)
.meas tran bad_83 PARAM (abs(prod_83-51968)>0.5)
.meas tran v84_S0 FIND V(S0) AT={85*tclk-50p}
.meas tran v84_S1 FIND V(S1) AT={85*tclk-50p}
.meas tran v84_S2 FIND V(S2) AT={85*tclk-50p}
.meas tran v84_S3 FIND V(S3) AT={85*tclk-50p}
.meas tran v84_S4 FIND V(S4) AT={85*tclk-50p}
.meas tran v84_S5 FIND V(S5) AT={85*tclk-50p}
.meas tran v84_S6 FIND V(S6) AT={85*tclk-50p}
.meas tran v84_S7 FIND V(S7) AT={85*tclk-50p}
.meas tran v84_S8 FIND V(S8) AT={85*tclk-50p}
.meas tran v84_S9 FIND V(S9) AT={85*tclk-50p}
.meas tran v84_S10 FIND V(S10) AT={85*tclk-50p}
.meas tran v84_S11 FIND V(S11) AT={85*tclk-50p}
.meas tran v84_S12 FIND V(S12) AT={85*tclk-50p}
.meas tran v84_S13 FIND V(S13) AT={85*tclk-50p}
.meas tran v84_S14 FIND V(S14) AT={85*tclk-50p}
.meas tran v84_S15 FIND V(S15) AT={85*tclk-50p}
.meas tran prod_84 PARAM ((v84_S0>0.4)*1 + (v84_S1>0.4)*2 + (v84_S2>0.4)*4 + (v84_S3>0.4)*8 + (v84_S4>0.4)*16 + (v84_S5>0.4)*32 + (v84_S6>0.4)*64 + (v84_S7>0.4)*128 + (v84_S8>0.4)*256 + (v84_S9>0.4)*512 + (v84_S10>0.4)*1024 + (v84_S11>0.4)*2048 + (v84_S12>0.4)*4096 + (v84_S13>0.4)*8192 + (v84_S14>0.4)*16384 + (v84_S15>0.4)*32768)
.meas tran bad_84 PARAM (abs(prod_84-22644)>0.5)
.meas tran v85_S0 FIND V(S0) AT={86*tclk-50p}
.meas tran v85_S1 FIND V(S1) AT={86*tclk-50p}
.meas tran v85_S2 FIND V(S2) AT={86*tclk-50p}
.meas tran v85_S3 FIND V(S3) AT={86*tclk-50p}
.meas tran v85_S4 FIND V(S4) AT={86*tclk-50p}
.meas tran v85_S5 FIND V(S5) AT={86*tclk-50p}
.meas tran v85_S6 FIND V(S6) AT={86*tclk-50p}
.meas tran v85_S7 FIND V(S7) AT={86*tclk-50p}
.meas tran v85_S8 FIND V(S8) AT={86*tclk-50p}
.meas tran v85_S9 FIND V(S9) AT={86*tclk-50p}
.meas tran v85_S10 FIND V(S10) AT={86*tclk-50p}
.meas tran v85_S11 FIND V(S11) AT={86*tclk-50p}
.meas tran v85_S12 FIND V(S12) AT={86*tclk-50p}
.meas tran v85_S13 FIND V(S13) AT={86*tclk-50p}
.meas tran v85_S14 FIND V(S14) AT={86*tclk-50p}
.meas tran v85_S15 FIND V(S15) AT={86*tclk-50p}
.meas tran prod_85 PARAM ((v85_S0>0.4)*1 + (v85_S1>0.4)*2 + (v85_S2>0.4)*4 + (v85_S3>0.4)*8 + (v85_S4>0.4)*16 + (v85_S5>0.4)*32 + (v85_S6>0.4)*64 + (v85_S7>0.4)*128 + (v85_S8>0.4)*256 + (v85_S9>0.4)*512 + (v85_S10>0.4)*1024 + (v85_S11>0.4)*2048 + (v85_S12>0.4)*4096 + (v85_S13>0.4)*8192 + (v85_S14>0.4)*16384 + (v85_S15>0.4)*32768)
.meas tran bad_85 PARAM (abs(prod_85-49006)>0.5)
.meas tran v86_S0 FIND V(S0) AT={87*tclk-50p}
.meas tran v86_S1 FIND V(S1) AT={87*tclk-50p}
.meas tran v86_S2 FIND V(S2) AT={87*tclk-50p}
.meas tran v86_S3 FIND V(S3) AT={87*tclk-50p}
.meas tran v86_S4 FIND V(S4) AT={87*tclk-50p}
.meas tran v86_S5 FIND V(S5) AT={87*tclk-50p}
.meas tran v86_S6 FIND V(S6) AT={87*tclk-50p}
.meas tran v86_S7 FIND V(S7) AT={87*tclk-50p}
.meas tran v86_S8 FIND V(S8) AT={87*tclk-50p}
.meas tran v86_S9 FIND V(S9) AT={87*tclk-50p}
.meas tran v86_S10 FIND V(S10) AT={87*tclk-50p}
.meas tran v86_S11 FIND V(S11) AT={87*tclk-50p}
.meas tran v86_S12 FIND V(S12) AT={87*tclk-50p}
.meas tran v86_S13 FIND V(S13) AT={87*tclk-50p}
.meas tran v86_S14 FIND V(S14) AT={87*tclk-50p}
.meas tran v86_S15 FIND V(S15) AT={87*tclk-50p}
.meas tran prod_86 PARAM ((v86_S0>0.4)*1 + (v86_S1>0.4)*2 + (v86_S2>0.4)*4 + (v86_S3>0.4)*8 + (v86_S4>0.4)*16 + (v86_S5>0.4)*32 + (v86_S6>0.4)*64 + (v86_S7>0.4)*128 + (v86_S8>0.4)*256 + (v86_S9>0.4)*512 + (v86_S10>0.4)*1024 + (v86_S11>0.4)*2048 + (v86_S12>0.4)*4096 + (v86_S13>0.4)*8192 + (v86_S14>0.4)*16384 + (v86_S15>0.4)*32768)
.meas tran bad_86 PARAM (abs(prod_86-7276)>0.5)
.meas tran v87_S0 FIND V(S0) AT={88*tclk-50p}
.meas tran v87_S1 FIND V(S1) AT={88*tclk-50p}
.meas tran v87_S2 FIND V(S2) AT={88*tclk-50p}
.meas tran v87_S3 FIND V(S3) AT={88*tclk-50p}
.meas tran v87_S4 FIND V(S4) AT={88*tclk-50p}
.meas tran v87_S5 FIND V(S5) AT={88*tclk-50p}
.meas tran v87_S6 FIND V(S6) AT={88*tclk-50p}
.meas tran v87_S7 FIND V(S7) AT={88*tclk-50p}
.meas tran v87_S8 FIND V(S8) AT={88*tclk-50p}
.meas tran v87_S9 FIND V(S9) AT={88*tclk-50p}
.meas tran v87_S10 FIND V(S10) AT={88*tclk-50p}
.meas tran v87_S11 FIND V(S11) AT={88*tclk-50p}
.meas tran v87_S12 FIND V(S12) AT={88*tclk-50p}
.meas tran v87_S13 FIND V(S13) AT={88*tclk-50p}
.meas tran v87_S14 FIND V(S14) AT={88*tclk-50p}
.meas tran v87_S15 FIND V(S15) AT={88*tclk-50p}
.meas tran prod_87 PARAM ((v87_S0>0.4)*1 + (v87_S1>0.4)*2 + (v87_S2>0.4)*4 + (v87_S3>0.4)*8 + (v87_S4>0.4)*16 + (v87_S5>0.4)*32 + (v87_S6>0.4)*64 + (v87_S7>0.4)*128 + (v87_S8>0.4)*256 + (v87_S9>0.4)*512 + (v87_S10>0.4)*1024 + (v87_S11>0.4)*2048 + (v87_S12>0.4)*4096 + (v87_S13>0.4)*8192 + (v87_S14>0.4)*16384 + (v87_S15>0.4)*32768)
.meas tran bad_87 PARAM (abs(prod_87-13038)>0.5)
.meas tran v88_S0 FIND V(S0) AT={89*tclk-50p}
.meas tran v88_S1 FIND V(S1) AT={89*tclk-50p}
.meas tran v88_S2 FIND V(S2) AT={89*tclk-50p}
.meas tran v88_S3 FIND V(S3) AT={89*tclk-50p}
.meas tran v88_S4 FIND V(S4) AT={89*tclk-50p}
.meas tran v88_S5 FIND V(S5) AT={89*tclk-50p}
.meas tran v88_S6 FIND V(S6) AT={89*tclk-50p}
.meas tran v88_S7 FIND V(S7) AT={89*tclk-50p}
.meas tran v88_S8 FIND V(S8) AT={89*tclk-50p}
.meas tran v88_S9 FIND V(S9) AT={89*tclk-50p}
.meas tran v88_S10 FIND V(S10) AT={89*tclk-50p}
.meas tran v88_S11 FIND V(S11) AT={89*tclk-50p}
.meas tran v88_S12 FIND V(S12) AT={89*tclk-50p}
.meas tran v88_S13 FIND V(S13) AT={89*tclk-50p}
.meas tran v88_S14 FIND V(S14) AT={89*tclk-50p}
.meas tran v88_S15 FIND V(S15) AT={89*tclk-50p}
.meas tran prod_88 PARAM ((v88_S0>0.4)*1 + (v88_S1>0.4)*2 + (v88_S2>0.4)*4 + (v88_S3>0.4)*8 + (v88_S4>0.4)*16 + (v88_S5>0.4)*32 + (v88_S6>0.4)*64 + (v88_S7>0.4)*128 + (v88_S8>0.4)*256 + (v88_S9>0.4)*512 + (v88_S10>0.4)*1024 + (v88_S11>0.4)*2048 + (v88_S12>0.4)*4096 + (v88_S13>0.4)*8192 + (v88_S14>0.4)*16384 + (v88_S15>0.4)*32768)
.meas tran bad_88 PARAM (abs(prod_88-20300)>0.5)
.meas tran v89_S0 FIND V(S0) AT={90*tclk-50p}
.meas tran v89_S1 FIND V(S1) AT={90*tclk-50p}
.meas tran v89_S2 FIND V(S2) AT={90*tclk-50p}
.meas tran v89_S3 FIND V(S3) AT={90*tclk-50p}
.meas tran v89_S4 FIND V(S4) AT={90*tclk-50p}
.meas tran v89_S5 FIND V(S5) AT={90*tclk-50p}
.meas tran v89_S6 FIND V(S6) AT={90*tclk-50p}
.meas tran v89_S7 FIND V(S7) AT={90*tclk-50p}
.meas tran v89_S8 FIND V(S8) AT={90*tclk-50p}
.meas tran v89_S9 FIND V(S9) AT={90*tclk-50p}
.meas tran v89_S10 FIND V(S10) AT={90*tclk-50p}
.meas tran v89_S11 FIND V(S11) AT={90*tclk-50p}
.meas tran v89_S12 FIND V(S12) AT={90*tclk-50p}
.meas tran v89_S13 FIND V(S13) AT={90*tclk-50p}
.meas tran v89_S14 FIND V(S14) AT={90*tclk-50p}
.meas tran v89_S15 FIND V(S15) AT={90*tclk-50p}
.meas tran prod_89 PARAM ((v89_S0>0.4)*1 + (v89_S1>0.4)*2 + (v89_S2>0.4)*4 + (v89_S3>0.4)*8 + (v89_S4>0.4)*16 + (v89_S5>0.4)*32 + (v89_S6>0.4)*64 + (v89_S7>0.4)*128 + (v89_S8>0.4)*256 + (v89_S9>0.4)*512 + (v89_S10>0.4)*1024 + (v89_S11>0.4)*2048 + (v89_S12>0.4)*4096 + (v89_S13>0.4)*8192 + (v89_S14>0.4)*16384 + (v89_S15>0.4)*32768)
.meas tran bad_89 PARAM (abs(prod_89-16562)>0.5)
.meas tran v90_S0 FIND V(S0) AT={91*tclk-50p}
.meas tran v90_S1 FIND V(S1) AT={91*tclk-50p}
.meas tran v90_S2 FIND V(S2) AT={91*tclk-50p}
.meas tran v90_S3 FIND V(S3) AT={91*tclk-50p}
.meas tran v90_S4 FIND V(S4) AT={91*tclk-50p}
.meas tran v90_S5 FIND V(S5) AT={91*tclk-50p}
.meas tran v90_S6 FIND V(S6) AT={91*tclk-50p}
.meas tran v90_S7 FIND V(S7) AT={91*tclk-50p}
.meas tran v90_S8 FIND V(S8) AT={91*tclk-50p}
.meas tran v90_S9 FIND V(S9) AT={91*tclk-50p}
.meas tran v90_S10 FIND V(S10) AT={91*tclk-50p}
.meas tran v90_S11 FIND V(S11) AT={91*tclk-50p}
.meas tran v90_S12 FIND V(S12) AT={91*tclk-50p}
.meas tran v90_S13 FIND V(S13) AT={91*tclk-50p}
.meas tran v90_S14 FIND V(S14) AT={91*tclk-50p}
.meas tran v90_S15 FIND V(S15) AT={91*tclk-50p}
.meas tran prod_90 PARAM ((v90_S0>0.4)*1 + (v90_S1>0.4)*2 + (v90_S2>0.4)*4 + (v90_S3>0.4)*8 + (v90_S4>0.4)*16 + (v90_S5>0.4)*32 + (v90_S6>0.4)*64 + (v90_S7>0.4)*128 + (v90_S8>0.4)*256 + (v90_S9>0.4)*512 + (v90_S10>0.4)*1024 + (v90_S11>0.4)*2048 + (v90_S12>0.4)*4096 + (v90_S13>0.4)*8192 + (v90_S14>0.4)*16384 + (v90_S15>0.4)*32768)
.meas tran bad_90 PARAM (abs(prod_90-1631)>0.5)
.meas tran v91_S0 FIND V(S0) AT={92*tclk-50p}
.meas tran v91_S1 FIND V(S1) AT={92*tclk-50p}
.meas tran v91_S2 FIND V(S2) AT={92*tclk-50p}
.meas tran v91_S3 FIND V(S3) AT={92*tclk-50p}
.meas tran v91_S4 FIND V(S4) AT={92*tclk-50p}
.meas tran v91_S5 FIND V(S5) AT={92*tclk-50p}
.meas tran v91_S6 FIND V(S6) AT={92*tclk-50p}
.meas tran v91_S7 FIND V(S7) AT={92*tclk-50p}
.meas tran v91_S8 FIND V(S8) AT={92*tclk-50p}
.meas tran v91_S9 FIND V(S9) AT={92*tclk-50p}
.meas tran v91_S10 FIND V(S10) AT={92*tclk-50p}
.meas tran v91_S11 FIND V(S11) AT={92*tclk-50p}
.meas tran v91_S12 FIND V(S12) AT={92*tclk-50p}
.meas tran v91_S13 FIND V(S13) AT={92*tclk-50p}
.meas tran v91_S14 FIND V(S14) AT={92*tclk-50p}
.meas tran v91_S15 FIND V(S15) AT={92*tclk-50p}
.meas tran prod_91 PARAM ((v91_S0>0.4)*1 + (v91_S1>0.4)*2 + (v91_S2>0.4)*4 + (v91_S3>0.4)*8 + (v91_S4>0.4)*16 + (v91_S5>0.4)*32 + (v91_S6>0.4)*64 + (v91_S7>0.4)*128 + (v91_S8>0.4)*256 + (v91_S9>0.4)*512 + (v91_S10>0.4)*1024 + (v91_S11>0.4)*2048 + (v91_S12>0.4)*4096 + (v91_S13>0.4)*8192 + (v91_S14>0.4)*16384 + (v91_S15>0.4)*32768)
.meas tran bad_91 PARAM (abs(prod_91-10431)>0.5)
.meas tran v92_S0 FIND V(S0) AT={93*tclk-50p}
.meas tran v92_S1 FIND V(S1) AT={93*tclk-50p}
.meas tran v92_S2 FIND V(S2) AT={93*tclk-50p}
.meas tran v92_S3 FIND V(S3) AT={93*tclk-50p}
.meas tran v92_S4 FIND V(S4) AT={93*tclk-50p}
.meas tran v92_S5 FIND V(S5) AT={93*tclk-50p}
.meas tran v92_S6 FIND V(S6) AT={93*tclk-50p}
.meas tran v92_S7 FIND V(S7) AT={93*tclk-50p}
.meas tran v92_S8 FIND V(S8) AT={93*tclk-50p}
.meas tran v92_S9 FIND V(S9) AT={93*tclk-50p}
.meas tran v92_S10 FIND V(S10) AT={93*tclk-50p}
.meas tran v92_S11 FIND V(S11) AT={93*tclk-50p}
.meas tran v92_S12 FIND V(S12) AT={93*tclk-50p}
.meas tran v92_S13 FIND V(S13) AT={93*tclk-50p}
.meas tran v92_S14 FIND V(S14) AT={93*tclk-50p}
.meas tran v92_S15 FIND V(S15) AT={93*tclk-50p}
.meas tran prod_92 PARAM ((v92_S0>0.4)*1 + (v92_S1>0.4)*2 + (v92_S2>0.4)*4 + (v92_S3>0.4)*8 + (v92_S4>0.4)*16 + (v92_S5>0.4)*32 + (v92_S6>0.4)*64 + (v92_S7>0.4)*128 + (v92_S8>0.4)*256 + (v92_S9>0.4)*512 + (v92_S10>0.4)*1024 + (v92_S11>0.4)*2048 + (v92_S12>0.4)*4096 + (v92_S13>0.4)*8192 + (v92_S14>0.4)*16384 + (v92_S15>0.4)*32768)
.meas tran bad_92 PARAM (abs(prod_92-114)>0.5)
.meas tran v93_S0 FIND V(S0) AT={94*tclk-50p}
.meas tran v93_S1 FIND V(S1) AT={94*tclk-50p}
.meas tran v93_S2 FIND V(S2) AT={94*tclk-50p}
.meas tran v93_S3 FIND V(S3) AT={94*tclk-50p}
.meas tran v93_S4 FIND V(S4) AT={94*tclk-50p}
.meas tran v93_S5 FIND V(S5) AT={94*tclk-50p}
.meas tran v93_S6 FIND V(S6) AT={94*tclk-50p}
.meas tran v93_S7 FIND V(S7) AT={94*tclk-50p}
.meas tran v93_S8 FIND V(S8) AT={94*tclk-50p}
.meas tran v93_S9 FIND V(S9) AT={94*tclk-50p}
.meas tran v93_S10 FIND V(S10) AT={94*tclk-50p}
.meas tran v93_S11 FIND V(S11) AT={94*tclk-50p}
.meas tran v93_S12 FIND V(S12) AT={94*tclk-50p}
.meas tran v93_S13 FIND V(S13) AT={94*tclk-50p}
.meas tran v93_S14 FIND V(S14) AT={94*tclk-50p}
.meas tran v93_S15 FIND V(S15) AT={94*tclk-50p}
.meas tran prod_93 PARAM ((v93_S0>0.4)*1 + (v93_S1>0.4)*2 + (v93_S2>0.4)*4 + (v93_S3>0.4)*8 + (v93_S4>0.4)*16 + (v93_S5>0.4)*32 + (v93_S6>0.4)*64 + (v93_S7>0.4)*128 + (v93_S8>0.4)*256 + (v93_S9>0.4)*512 + (v93_S10>0.4)*1024 + (v93_S11>0.4)*2048 + (v93_S12>0.4)*4096 + (v93_S13>0.4)*8192 + (v93_S14>0.4)*16384 + (v93_S15>0.4)*32768)
.meas tran bad_93 PARAM (abs(prod_93-4066)>0.5)
.meas tran v94_S0 FIND V(S0) AT={95*tclk-50p}
.meas tran v94_S1 FIND V(S1) AT={95*tclk-50p}
.meas tran v94_S2 FIND V(S2) AT={95*tclk-50p}
.meas tran v94_S3 FIND V(S3) AT={95*tclk-50p}
.meas tran v94_S4 FIND V(S4) AT={95*tclk-50p}
.meas tran v94_S5 FIND V(S5) AT={95*tclk-50p}
.meas tran v94_S6 FIND V(S6) AT={95*tclk-50p}
.meas tran v94_S7 FIND V(S7) AT={95*tclk-50p}
.meas tran v94_S8 FIND V(S8) AT={95*tclk-50p}
.meas tran v94_S9 FIND V(S9) AT={95*tclk-50p}
.meas tran v94_S10 FIND V(S10) AT={95*tclk-50p}
.meas tran v94_S11 FIND V(S11) AT={95*tclk-50p}
.meas tran v94_S12 FIND V(S12) AT={95*tclk-50p}
.meas tran v94_S13 FIND V(S13) AT={95*tclk-50p}
.meas tran v94_S14 FIND V(S14) AT={95*tclk-50p}
.meas tran v94_S15 FIND V(S15) AT={95*tclk-50p}
.meas tran prod_94 PARAM ((v94_S0>0.4)*1 + (v94_S1>0.4)*2 + (v94_S2>0.4)*4 + (v94_S3>0.4)*8 + (v94_S4>0.4)*16 + (v94_S5>0.4)*32 + (v94_S6>0.4)*64 + (v94_S7>0.4)*128 + (v94_S8>0.4)*256 + (v94_S9>0.4)*512 + (v94_S10>0.4)*1024 + (v94_S11>0.4)*2048 + (v94_S12>0.4)*4096 + (v94_S13>0.4)*8192 + (v94_S14>0.4)*16384 + (v94_S15>0.4)*32768)
.meas tran bad_94 PARAM (abs(prod_94-25833)>0.5)
.meas tran v95_S0 FIND V(S0) AT={96*tclk-50p}
.meas tran v95_S1 FIND V(S1) AT={96*tclk-50p}
.meas tran v95_S2 FIND V(S2) AT={96*tclk-50p}
.meas tran v95_S3 FIND V(S3) AT={96*tclk-50p}
.meas tran v95_S4 FIND V(S4) AT={96*tclk-50p}
.meas tran v95_S5 FIND V(S5) AT={96*tclk-50p}
.meas tran v95_S6 FIND V(S6) AT={96*tclk-50p}
.meas tran v95_S7 FIND V(S7) AT={96*tclk-50p}
.meas tran v95_S8 FIND V(S8) AT={96*tclk-50p}
.meas tran v95_S9 FIND V(S9) AT={96*tclk-50p}
.meas tran v95_S10 FIND V(S10) AT={96*tclk-50p}
.meas tran v95_S11 FIND V(S11) AT={96*tclk-50p}
.meas tran v95_S12 FIND V(S12) AT={96*tclk-50p}
.meas tran v95_S13 FIND V(S13) AT={96*tclk-50p}
.meas tran v95_S14 FIND V(S14) AT={96*tclk-50p}
.meas tran v95_S15 FIND V(S15) AT={96*tclk-50p}
.meas tran prod_95 PARAM ((v95_S0>0.4)*1 + (v95_S1>0.4)*2 + (v95_S2>0.4)*4 + (v95_S3>0.4)*8 + (v95_S4>0.4)*16 + (v95_S5>0.4)*32 + (v95_S6>0.4)*64 + (v95_S7>0.4)*128 + (v95_S8>0.4)*256 + (v95_S9>0.4)*512 + (v95_S10>0.4)*1024 + (v95_S11>0.4)*2048 + (v95_S12>0.4)*4096 + (v95_S13>0.4)*8192 + (v95_S14>0.4)*16384 + (v95_S15>0.4)*32768)
.meas tran bad_95 PARAM (abs(prod_95-6350)>0.5)
.meas tran nerr_0 PARAM (bad_0+bad_1+bad_2+bad_3+bad_4+bad_5+bad_6+bad_7+bad_8+bad_9+bad_10+bad_11+bad_12+bad_13+bad_14+bad_15)
.meas tran nerr_1 PARAM (bad_16+bad_17+bad_18+bad_19+bad_20+bad_21+bad_22+bad_23+bad_24+bad_25+bad_26+bad_27+bad_28+bad_29+bad_30+bad_31)
.meas tran nerr_2 PARAM (bad_32+bad_33+bad_34+bad_35+bad_36+bad_37+bad_38+bad_39+bad_40+bad_41+bad_42+bad_43+bad_44+bad_45+bad_46+bad_47)
.meas tran nerr_3 PARAM (bad_48+bad_49+bad_50+bad_51+bad_52+bad_53+bad_54+bad_55+bad_56+bad_57+bad_58+bad_59+bad_60+bad_61+bad_62+bad_63)
.meas tran nerr_4 PARAM (bad_64+bad_65+bad_66+bad_67+bad_68+bad_69+bad_70+bad_71+bad_72+bad_73+bad_74+bad_75+bad_76+bad_77+bad_78+bad_79)
.meas tran nerr_5 PARAM (bad_80+bad_81+bad_82+bad_83+bad_84+bad_85+bad_86+bad_87+bad_88+bad_89+bad_90+bad_91+bad_92+bad_93+bad_94+bad_95)
.meas tran errors PARAM (nerr_0+nerr_1+nerr_2+nerr_3+nerr_4+nerr_5)   ; number of wrong products at this tclk (of 96)
