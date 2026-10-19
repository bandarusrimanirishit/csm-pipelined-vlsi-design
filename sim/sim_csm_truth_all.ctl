* test_CSM_truth_all: truth table of the 8x8 CSM, ALL 256 B values in one run: B = 0..255 (one .step each), A counts 0..255 (one value per tclk). Product read 50 ps before the next A value; p_k = product for A = k.
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 PWL(0 0 500p 0.8)   ; supply ramps up in 0.5 ns and .tran uses UIC: no DC operating-point solve (that is what made LTspice crawl)
v2 gnd 0 DC 0
* deep-submicron BSIM4 + LTspice Newton solver: loosen gmin/reltol for a reliable DC operating point
.options gmin=1e-12 reltol=0.01

.param tclk=1.6n blk=0
.step param blk 0 255 1
vA0 A0 gnd PULSE(0 0.8 {1*tclk} 100p 100p {1*tclk-100p} {2*tclk})
vA1 A1 gnd PULSE(0 0.8 {2*tclk} 100p 100p {2*tclk-100p} {4*tclk})
vA2 A2 gnd PULSE(0 0.8 {4*tclk} 100p 100p {4*tclk-100p} {8*tclk})
vA3 A3 gnd PULSE(0 0.8 {8*tclk} 100p 100p {8*tclk-100p} {16*tclk})
vA4 A4 gnd PULSE(0 0.8 {16*tclk} 100p 100p {16*tclk-100p} {32*tclk})
vA5 A5 gnd PULSE(0 0.8 {32*tclk} 100p 100p {32*tclk-100p} {64*tclk})
vA6 A6 gnd PULSE(0 0.8 {64*tclk} 100p 100p {64*tclk-100p} {128*tclk})
vA7 A7 gnd PULSE(0 0.8 {128*tclk} 100p 100p {128*tclk-100p} {256*tclk})
vB0 B0 gnd {0.8*(floor(blk/1)-2*floor(blk/2))}
vB1 B1 gnd {0.8*(floor(blk/2)-2*floor(blk/4))}
vB2 B2 gnd {0.8*(floor(blk/4)-2*floor(blk/8))}
vB3 B3 gnd {0.8*(floor(blk/8)-2*floor(blk/16))}
vB4 B4 gnd {0.8*(floor(blk/16)-2*floor(blk/32))}
vB5 B5 gnd {0.8*(floor(blk/32)-2*floor(blk/64))}
vB6 B6 gnd {0.8*(floor(blk/64)-2*floor(blk/128))}
vB7 B7 gnd {0.8*(floor(blk/128)-2*floor(blk/256))}
* decoded product as a voltage: V(prod) = S15..S0 read as a binary number (so one .meas per product is enough)
Bprod prod gnd V=u(V(S0)-0.4)*1+u(V(S1)-0.4)*2+u(V(S2)-0.4)*4+u(V(S3)-0.4)*8+u(V(S4)-0.4)*16+u(V(S5)-0.4)*32+u(V(S6)-0.4)*64+u(V(S7)-0.4)*128+u(V(S8)-0.4)*256+u(V(S9)-0.4)*512+u(V(S10)-0.4)*1024+u(V(S11)-0.4)*2048+u(V(S12)-0.4)*4096+u(V(S13)-0.4)*8192+u(V(S14)-0.4)*16384+u(V(S15)-0.4)*32768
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
.save V(prod)
.tran 0 {256*tclk} 0 100p uic
.meas tran p_0 FIND V(prod) AT={1*tclk-50p}
.meas tran p_1 FIND V(prod) AT={2*tclk-50p}
.meas tran p_2 FIND V(prod) AT={3*tclk-50p}
.meas tran p_3 FIND V(prod) AT={4*tclk-50p}
.meas tran p_4 FIND V(prod) AT={5*tclk-50p}
.meas tran p_5 FIND V(prod) AT={6*tclk-50p}
.meas tran p_6 FIND V(prod) AT={7*tclk-50p}
.meas tran p_7 FIND V(prod) AT={8*tclk-50p}
.meas tran p_8 FIND V(prod) AT={9*tclk-50p}
.meas tran p_9 FIND V(prod) AT={10*tclk-50p}
.meas tran p_10 FIND V(prod) AT={11*tclk-50p}
.meas tran p_11 FIND V(prod) AT={12*tclk-50p}
.meas tran p_12 FIND V(prod) AT={13*tclk-50p}
.meas tran p_13 FIND V(prod) AT={14*tclk-50p}
.meas tran p_14 FIND V(prod) AT={15*tclk-50p}
.meas tran p_15 FIND V(prod) AT={16*tclk-50p}
.meas tran p_16 FIND V(prod) AT={17*tclk-50p}
.meas tran p_17 FIND V(prod) AT={18*tclk-50p}
.meas tran p_18 FIND V(prod) AT={19*tclk-50p}
.meas tran p_19 FIND V(prod) AT={20*tclk-50p}
.meas tran p_20 FIND V(prod) AT={21*tclk-50p}
.meas tran p_21 FIND V(prod) AT={22*tclk-50p}
.meas tran p_22 FIND V(prod) AT={23*tclk-50p}
.meas tran p_23 FIND V(prod) AT={24*tclk-50p}
.meas tran p_24 FIND V(prod) AT={25*tclk-50p}
.meas tran p_25 FIND V(prod) AT={26*tclk-50p}
.meas tran p_26 FIND V(prod) AT={27*tclk-50p}
.meas tran p_27 FIND V(prod) AT={28*tclk-50p}
.meas tran p_28 FIND V(prod) AT={29*tclk-50p}
.meas tran p_29 FIND V(prod) AT={30*tclk-50p}
.meas tran p_30 FIND V(prod) AT={31*tclk-50p}
.meas tran p_31 FIND V(prod) AT={32*tclk-50p}
.meas tran p_32 FIND V(prod) AT={33*tclk-50p}
.meas tran p_33 FIND V(prod) AT={34*tclk-50p}
.meas tran p_34 FIND V(prod) AT={35*tclk-50p}
.meas tran p_35 FIND V(prod) AT={36*tclk-50p}
.meas tran p_36 FIND V(prod) AT={37*tclk-50p}
.meas tran p_37 FIND V(prod) AT={38*tclk-50p}
.meas tran p_38 FIND V(prod) AT={39*tclk-50p}
.meas tran p_39 FIND V(prod) AT={40*tclk-50p}
.meas tran p_40 FIND V(prod) AT={41*tclk-50p}
.meas tran p_41 FIND V(prod) AT={42*tclk-50p}
.meas tran p_42 FIND V(prod) AT={43*tclk-50p}
.meas tran p_43 FIND V(prod) AT={44*tclk-50p}
.meas tran p_44 FIND V(prod) AT={45*tclk-50p}
.meas tran p_45 FIND V(prod) AT={46*tclk-50p}
.meas tran p_46 FIND V(prod) AT={47*tclk-50p}
.meas tran p_47 FIND V(prod) AT={48*tclk-50p}
.meas tran p_48 FIND V(prod) AT={49*tclk-50p}
.meas tran p_49 FIND V(prod) AT={50*tclk-50p}
.meas tran p_50 FIND V(prod) AT={51*tclk-50p}
.meas tran p_51 FIND V(prod) AT={52*tclk-50p}
.meas tran p_52 FIND V(prod) AT={53*tclk-50p}
.meas tran p_53 FIND V(prod) AT={54*tclk-50p}
.meas tran p_54 FIND V(prod) AT={55*tclk-50p}
.meas tran p_55 FIND V(prod) AT={56*tclk-50p}
.meas tran p_56 FIND V(prod) AT={57*tclk-50p}
.meas tran p_57 FIND V(prod) AT={58*tclk-50p}
.meas tran p_58 FIND V(prod) AT={59*tclk-50p}
.meas tran p_59 FIND V(prod) AT={60*tclk-50p}
.meas tran p_60 FIND V(prod) AT={61*tclk-50p}
.meas tran p_61 FIND V(prod) AT={62*tclk-50p}
.meas tran p_62 FIND V(prod) AT={63*tclk-50p}
.meas tran p_63 FIND V(prod) AT={64*tclk-50p}
.meas tran p_64 FIND V(prod) AT={65*tclk-50p}
.meas tran p_65 FIND V(prod) AT={66*tclk-50p}
.meas tran p_66 FIND V(prod) AT={67*tclk-50p}
.meas tran p_67 FIND V(prod) AT={68*tclk-50p}
.meas tran p_68 FIND V(prod) AT={69*tclk-50p}
.meas tran p_69 FIND V(prod) AT={70*tclk-50p}
.meas tran p_70 FIND V(prod) AT={71*tclk-50p}
.meas tran p_71 FIND V(prod) AT={72*tclk-50p}
.meas tran p_72 FIND V(prod) AT={73*tclk-50p}
.meas tran p_73 FIND V(prod) AT={74*tclk-50p}
.meas tran p_74 FIND V(prod) AT={75*tclk-50p}
.meas tran p_75 FIND V(prod) AT={76*tclk-50p}
.meas tran p_76 FIND V(prod) AT={77*tclk-50p}
.meas tran p_77 FIND V(prod) AT={78*tclk-50p}
.meas tran p_78 FIND V(prod) AT={79*tclk-50p}
.meas tran p_79 FIND V(prod) AT={80*tclk-50p}
.meas tran p_80 FIND V(prod) AT={81*tclk-50p}
.meas tran p_81 FIND V(prod) AT={82*tclk-50p}
.meas tran p_82 FIND V(prod) AT={83*tclk-50p}
.meas tran p_83 FIND V(prod) AT={84*tclk-50p}
.meas tran p_84 FIND V(prod) AT={85*tclk-50p}
.meas tran p_85 FIND V(prod) AT={86*tclk-50p}
.meas tran p_86 FIND V(prod) AT={87*tclk-50p}
.meas tran p_87 FIND V(prod) AT={88*tclk-50p}
.meas tran p_88 FIND V(prod) AT={89*tclk-50p}
.meas tran p_89 FIND V(prod) AT={90*tclk-50p}
.meas tran p_90 FIND V(prod) AT={91*tclk-50p}
.meas tran p_91 FIND V(prod) AT={92*tclk-50p}
.meas tran p_92 FIND V(prod) AT={93*tclk-50p}
.meas tran p_93 FIND V(prod) AT={94*tclk-50p}
.meas tran p_94 FIND V(prod) AT={95*tclk-50p}
.meas tran p_95 FIND V(prod) AT={96*tclk-50p}
.meas tran p_96 FIND V(prod) AT={97*tclk-50p}
.meas tran p_97 FIND V(prod) AT={98*tclk-50p}
.meas tran p_98 FIND V(prod) AT={99*tclk-50p}
.meas tran p_99 FIND V(prod) AT={100*tclk-50p}
.meas tran p_100 FIND V(prod) AT={101*tclk-50p}
.meas tran p_101 FIND V(prod) AT={102*tclk-50p}
.meas tran p_102 FIND V(prod) AT={103*tclk-50p}
.meas tran p_103 FIND V(prod) AT={104*tclk-50p}
.meas tran p_104 FIND V(prod) AT={105*tclk-50p}
.meas tran p_105 FIND V(prod) AT={106*tclk-50p}
.meas tran p_106 FIND V(prod) AT={107*tclk-50p}
.meas tran p_107 FIND V(prod) AT={108*tclk-50p}
.meas tran p_108 FIND V(prod) AT={109*tclk-50p}
.meas tran p_109 FIND V(prod) AT={110*tclk-50p}
.meas tran p_110 FIND V(prod) AT={111*tclk-50p}
.meas tran p_111 FIND V(prod) AT={112*tclk-50p}
.meas tran p_112 FIND V(prod) AT={113*tclk-50p}
.meas tran p_113 FIND V(prod) AT={114*tclk-50p}
.meas tran p_114 FIND V(prod) AT={115*tclk-50p}
.meas tran p_115 FIND V(prod) AT={116*tclk-50p}
.meas tran p_116 FIND V(prod) AT={117*tclk-50p}
.meas tran p_117 FIND V(prod) AT={118*tclk-50p}
.meas tran p_118 FIND V(prod) AT={119*tclk-50p}
.meas tran p_119 FIND V(prod) AT={120*tclk-50p}
.meas tran p_120 FIND V(prod) AT={121*tclk-50p}
.meas tran p_121 FIND V(prod) AT={122*tclk-50p}
.meas tran p_122 FIND V(prod) AT={123*tclk-50p}
.meas tran p_123 FIND V(prod) AT={124*tclk-50p}
.meas tran p_124 FIND V(prod) AT={125*tclk-50p}
.meas tran p_125 FIND V(prod) AT={126*tclk-50p}
.meas tran p_126 FIND V(prod) AT={127*tclk-50p}
.meas tran p_127 FIND V(prod) AT={128*tclk-50p}
.meas tran p_128 FIND V(prod) AT={129*tclk-50p}
.meas tran p_129 FIND V(prod) AT={130*tclk-50p}
.meas tran p_130 FIND V(prod) AT={131*tclk-50p}
.meas tran p_131 FIND V(prod) AT={132*tclk-50p}
.meas tran p_132 FIND V(prod) AT={133*tclk-50p}
.meas tran p_133 FIND V(prod) AT={134*tclk-50p}
.meas tran p_134 FIND V(prod) AT={135*tclk-50p}
.meas tran p_135 FIND V(prod) AT={136*tclk-50p}
.meas tran p_136 FIND V(prod) AT={137*tclk-50p}
.meas tran p_137 FIND V(prod) AT={138*tclk-50p}
.meas tran p_138 FIND V(prod) AT={139*tclk-50p}
.meas tran p_139 FIND V(prod) AT={140*tclk-50p}
.meas tran p_140 FIND V(prod) AT={141*tclk-50p}
.meas tran p_141 FIND V(prod) AT={142*tclk-50p}
.meas tran p_142 FIND V(prod) AT={143*tclk-50p}
.meas tran p_143 FIND V(prod) AT={144*tclk-50p}
.meas tran p_144 FIND V(prod) AT={145*tclk-50p}
.meas tran p_145 FIND V(prod) AT={146*tclk-50p}
.meas tran p_146 FIND V(prod) AT={147*tclk-50p}
.meas tran p_147 FIND V(prod) AT={148*tclk-50p}
.meas tran p_148 FIND V(prod) AT={149*tclk-50p}
.meas tran p_149 FIND V(prod) AT={150*tclk-50p}
.meas tran p_150 FIND V(prod) AT={151*tclk-50p}
.meas tran p_151 FIND V(prod) AT={152*tclk-50p}
.meas tran p_152 FIND V(prod) AT={153*tclk-50p}
.meas tran p_153 FIND V(prod) AT={154*tclk-50p}
.meas tran p_154 FIND V(prod) AT={155*tclk-50p}
.meas tran p_155 FIND V(prod) AT={156*tclk-50p}
.meas tran p_156 FIND V(prod) AT={157*tclk-50p}
.meas tran p_157 FIND V(prod) AT={158*tclk-50p}
.meas tran p_158 FIND V(prod) AT={159*tclk-50p}
.meas tran p_159 FIND V(prod) AT={160*tclk-50p}
.meas tran p_160 FIND V(prod) AT={161*tclk-50p}
.meas tran p_161 FIND V(prod) AT={162*tclk-50p}
.meas tran p_162 FIND V(prod) AT={163*tclk-50p}
.meas tran p_163 FIND V(prod) AT={164*tclk-50p}
.meas tran p_164 FIND V(prod) AT={165*tclk-50p}
.meas tran p_165 FIND V(prod) AT={166*tclk-50p}
.meas tran p_166 FIND V(prod) AT={167*tclk-50p}
.meas tran p_167 FIND V(prod) AT={168*tclk-50p}
.meas tran p_168 FIND V(prod) AT={169*tclk-50p}
.meas tran p_169 FIND V(prod) AT={170*tclk-50p}
.meas tran p_170 FIND V(prod) AT={171*tclk-50p}
.meas tran p_171 FIND V(prod) AT={172*tclk-50p}
.meas tran p_172 FIND V(prod) AT={173*tclk-50p}
.meas tran p_173 FIND V(prod) AT={174*tclk-50p}
.meas tran p_174 FIND V(prod) AT={175*tclk-50p}
.meas tran p_175 FIND V(prod) AT={176*tclk-50p}
.meas tran p_176 FIND V(prod) AT={177*tclk-50p}
.meas tran p_177 FIND V(prod) AT={178*tclk-50p}
.meas tran p_178 FIND V(prod) AT={179*tclk-50p}
.meas tran p_179 FIND V(prod) AT={180*tclk-50p}
.meas tran p_180 FIND V(prod) AT={181*tclk-50p}
.meas tran p_181 FIND V(prod) AT={182*tclk-50p}
.meas tran p_182 FIND V(prod) AT={183*tclk-50p}
.meas tran p_183 FIND V(prod) AT={184*tclk-50p}
.meas tran p_184 FIND V(prod) AT={185*tclk-50p}
.meas tran p_185 FIND V(prod) AT={186*tclk-50p}
.meas tran p_186 FIND V(prod) AT={187*tclk-50p}
.meas tran p_187 FIND V(prod) AT={188*tclk-50p}
.meas tran p_188 FIND V(prod) AT={189*tclk-50p}
.meas tran p_189 FIND V(prod) AT={190*tclk-50p}
.meas tran p_190 FIND V(prod) AT={191*tclk-50p}
.meas tran p_191 FIND V(prod) AT={192*tclk-50p}
.meas tran p_192 FIND V(prod) AT={193*tclk-50p}
.meas tran p_193 FIND V(prod) AT={194*tclk-50p}
.meas tran p_194 FIND V(prod) AT={195*tclk-50p}
.meas tran p_195 FIND V(prod) AT={196*tclk-50p}
.meas tran p_196 FIND V(prod) AT={197*tclk-50p}
.meas tran p_197 FIND V(prod) AT={198*tclk-50p}
.meas tran p_198 FIND V(prod) AT={199*tclk-50p}
.meas tran p_199 FIND V(prod) AT={200*tclk-50p}
.meas tran p_200 FIND V(prod) AT={201*tclk-50p}
.meas tran p_201 FIND V(prod) AT={202*tclk-50p}
.meas tran p_202 FIND V(prod) AT={203*tclk-50p}
.meas tran p_203 FIND V(prod) AT={204*tclk-50p}
.meas tran p_204 FIND V(prod) AT={205*tclk-50p}
.meas tran p_205 FIND V(prod) AT={206*tclk-50p}
.meas tran p_206 FIND V(prod) AT={207*tclk-50p}
.meas tran p_207 FIND V(prod) AT={208*tclk-50p}
.meas tran p_208 FIND V(prod) AT={209*tclk-50p}
.meas tran p_209 FIND V(prod) AT={210*tclk-50p}
.meas tran p_210 FIND V(prod) AT={211*tclk-50p}
.meas tran p_211 FIND V(prod) AT={212*tclk-50p}
.meas tran p_212 FIND V(prod) AT={213*tclk-50p}
.meas tran p_213 FIND V(prod) AT={214*tclk-50p}
.meas tran p_214 FIND V(prod) AT={215*tclk-50p}
.meas tran p_215 FIND V(prod) AT={216*tclk-50p}
.meas tran p_216 FIND V(prod) AT={217*tclk-50p}
.meas tran p_217 FIND V(prod) AT={218*tclk-50p}
.meas tran p_218 FIND V(prod) AT={219*tclk-50p}
.meas tran p_219 FIND V(prod) AT={220*tclk-50p}
.meas tran p_220 FIND V(prod) AT={221*tclk-50p}
.meas tran p_221 FIND V(prod) AT={222*tclk-50p}
.meas tran p_222 FIND V(prod) AT={223*tclk-50p}
.meas tran p_223 FIND V(prod) AT={224*tclk-50p}
.meas tran p_224 FIND V(prod) AT={225*tclk-50p}
.meas tran p_225 FIND V(prod) AT={226*tclk-50p}
.meas tran p_226 FIND V(prod) AT={227*tclk-50p}
.meas tran p_227 FIND V(prod) AT={228*tclk-50p}
.meas tran p_228 FIND V(prod) AT={229*tclk-50p}
.meas tran p_229 FIND V(prod) AT={230*tclk-50p}
.meas tran p_230 FIND V(prod) AT={231*tclk-50p}
.meas tran p_231 FIND V(prod) AT={232*tclk-50p}
.meas tran p_232 FIND V(prod) AT={233*tclk-50p}
.meas tran p_233 FIND V(prod) AT={234*tclk-50p}
.meas tran p_234 FIND V(prod) AT={235*tclk-50p}
.meas tran p_235 FIND V(prod) AT={236*tclk-50p}
.meas tran p_236 FIND V(prod) AT={237*tclk-50p}
.meas tran p_237 FIND V(prod) AT={238*tclk-50p}
.meas tran p_238 FIND V(prod) AT={239*tclk-50p}
.meas tran p_239 FIND V(prod) AT={240*tclk-50p}
.meas tran p_240 FIND V(prod) AT={241*tclk-50p}
.meas tran p_241 FIND V(prod) AT={242*tclk-50p}
.meas tran p_242 FIND V(prod) AT={243*tclk-50p}
.meas tran p_243 FIND V(prod) AT={244*tclk-50p}
.meas tran p_244 FIND V(prod) AT={245*tclk-50p}
.meas tran p_245 FIND V(prod) AT={246*tclk-50p}
.meas tran p_246 FIND V(prod) AT={247*tclk-50p}
.meas tran p_247 FIND V(prod) AT={248*tclk-50p}
.meas tran p_248 FIND V(prod) AT={249*tclk-50p}
.meas tran p_249 FIND V(prod) AT={250*tclk-50p}
.meas tran p_250 FIND V(prod) AT={251*tclk-50p}
.meas tran p_251 FIND V(prod) AT={252*tclk-50p}
.meas tran p_252 FIND V(prod) AT={253*tclk-50p}
.meas tran p_253 FIND V(prod) AT={254*tclk-50p}
.meas tran p_254 FIND V(prod) AT={255*tclk-50p}
.meas tran p_255 FIND V(prod) AT={256*tclk-50p}
.meas tran nerr_0 PARAM ((abs(p_0-0*blk)>0.5)+(abs(p_1-1*blk)>0.5)+(abs(p_2-2*blk)>0.5)+(abs(p_3-3*blk)>0.5)+(abs(p_4-4*blk)>0.5)+(abs(p_5-5*blk)>0.5)+(abs(p_6-6*blk)>0.5)+(abs(p_7-7*blk)>0.5)+(abs(p_8-8*blk)>0.5)+(abs(p_9-9*blk)>0.5)+(abs(p_10-10*blk)>0.5)+(abs(p_11-11*blk)>0.5)+(abs(p_12-12*blk)>0.5)+(abs(p_13-13*blk)>0.5)+(abs(p_14-14*blk)>0.5)+(abs(p_15-15*blk)>0.5))
.meas tran nerr_1 PARAM ((abs(p_16-16*blk)>0.5)+(abs(p_17-17*blk)>0.5)+(abs(p_18-18*blk)>0.5)+(abs(p_19-19*blk)>0.5)+(abs(p_20-20*blk)>0.5)+(abs(p_21-21*blk)>0.5)+(abs(p_22-22*blk)>0.5)+(abs(p_23-23*blk)>0.5)+(abs(p_24-24*blk)>0.5)+(abs(p_25-25*blk)>0.5)+(abs(p_26-26*blk)>0.5)+(abs(p_27-27*blk)>0.5)+(abs(p_28-28*blk)>0.5)+(abs(p_29-29*blk)>0.5)+(abs(p_30-30*blk)>0.5)+(abs(p_31-31*blk)>0.5))
.meas tran nerr_2 PARAM ((abs(p_32-32*blk)>0.5)+(abs(p_33-33*blk)>0.5)+(abs(p_34-34*blk)>0.5)+(abs(p_35-35*blk)>0.5)+(abs(p_36-36*blk)>0.5)+(abs(p_37-37*blk)>0.5)+(abs(p_38-38*blk)>0.5)+(abs(p_39-39*blk)>0.5)+(abs(p_40-40*blk)>0.5)+(abs(p_41-41*blk)>0.5)+(abs(p_42-42*blk)>0.5)+(abs(p_43-43*blk)>0.5)+(abs(p_44-44*blk)>0.5)+(abs(p_45-45*blk)>0.5)+(abs(p_46-46*blk)>0.5)+(abs(p_47-47*blk)>0.5))
.meas tran nerr_3 PARAM ((abs(p_48-48*blk)>0.5)+(abs(p_49-49*blk)>0.5)+(abs(p_50-50*blk)>0.5)+(abs(p_51-51*blk)>0.5)+(abs(p_52-52*blk)>0.5)+(abs(p_53-53*blk)>0.5)+(abs(p_54-54*blk)>0.5)+(abs(p_55-55*blk)>0.5)+(abs(p_56-56*blk)>0.5)+(abs(p_57-57*blk)>0.5)+(abs(p_58-58*blk)>0.5)+(abs(p_59-59*blk)>0.5)+(abs(p_60-60*blk)>0.5)+(abs(p_61-61*blk)>0.5)+(abs(p_62-62*blk)>0.5)+(abs(p_63-63*blk)>0.5))
.meas tran nerr_4 PARAM ((abs(p_64-64*blk)>0.5)+(abs(p_65-65*blk)>0.5)+(abs(p_66-66*blk)>0.5)+(abs(p_67-67*blk)>0.5)+(abs(p_68-68*blk)>0.5)+(abs(p_69-69*blk)>0.5)+(abs(p_70-70*blk)>0.5)+(abs(p_71-71*blk)>0.5)+(abs(p_72-72*blk)>0.5)+(abs(p_73-73*blk)>0.5)+(abs(p_74-74*blk)>0.5)+(abs(p_75-75*blk)>0.5)+(abs(p_76-76*blk)>0.5)+(abs(p_77-77*blk)>0.5)+(abs(p_78-78*blk)>0.5)+(abs(p_79-79*blk)>0.5))
.meas tran nerr_5 PARAM ((abs(p_80-80*blk)>0.5)+(abs(p_81-81*blk)>0.5)+(abs(p_82-82*blk)>0.5)+(abs(p_83-83*blk)>0.5)+(abs(p_84-84*blk)>0.5)+(abs(p_85-85*blk)>0.5)+(abs(p_86-86*blk)>0.5)+(abs(p_87-87*blk)>0.5)+(abs(p_88-88*blk)>0.5)+(abs(p_89-89*blk)>0.5)+(abs(p_90-90*blk)>0.5)+(abs(p_91-91*blk)>0.5)+(abs(p_92-92*blk)>0.5)+(abs(p_93-93*blk)>0.5)+(abs(p_94-94*blk)>0.5)+(abs(p_95-95*blk)>0.5))
.meas tran nerr_6 PARAM ((abs(p_96-96*blk)>0.5)+(abs(p_97-97*blk)>0.5)+(abs(p_98-98*blk)>0.5)+(abs(p_99-99*blk)>0.5)+(abs(p_100-100*blk)>0.5)+(abs(p_101-101*blk)>0.5)+(abs(p_102-102*blk)>0.5)+(abs(p_103-103*blk)>0.5)+(abs(p_104-104*blk)>0.5)+(abs(p_105-105*blk)>0.5)+(abs(p_106-106*blk)>0.5)+(abs(p_107-107*blk)>0.5)+(abs(p_108-108*blk)>0.5)+(abs(p_109-109*blk)>0.5)+(abs(p_110-110*blk)>0.5)+(abs(p_111-111*blk)>0.5))
.meas tran nerr_7 PARAM ((abs(p_112-112*blk)>0.5)+(abs(p_113-113*blk)>0.5)+(abs(p_114-114*blk)>0.5)+(abs(p_115-115*blk)>0.5)+(abs(p_116-116*blk)>0.5)+(abs(p_117-117*blk)>0.5)+(abs(p_118-118*blk)>0.5)+(abs(p_119-119*blk)>0.5)+(abs(p_120-120*blk)>0.5)+(abs(p_121-121*blk)>0.5)+(abs(p_122-122*blk)>0.5)+(abs(p_123-123*blk)>0.5)+(abs(p_124-124*blk)>0.5)+(abs(p_125-125*blk)>0.5)+(abs(p_126-126*blk)>0.5)+(abs(p_127-127*blk)>0.5))
.meas tran nerr_8 PARAM ((abs(p_128-128*blk)>0.5)+(abs(p_129-129*blk)>0.5)+(abs(p_130-130*blk)>0.5)+(abs(p_131-131*blk)>0.5)+(abs(p_132-132*blk)>0.5)+(abs(p_133-133*blk)>0.5)+(abs(p_134-134*blk)>0.5)+(abs(p_135-135*blk)>0.5)+(abs(p_136-136*blk)>0.5)+(abs(p_137-137*blk)>0.5)+(abs(p_138-138*blk)>0.5)+(abs(p_139-139*blk)>0.5)+(abs(p_140-140*blk)>0.5)+(abs(p_141-141*blk)>0.5)+(abs(p_142-142*blk)>0.5)+(abs(p_143-143*blk)>0.5))
.meas tran nerr_9 PARAM ((abs(p_144-144*blk)>0.5)+(abs(p_145-145*blk)>0.5)+(abs(p_146-146*blk)>0.5)+(abs(p_147-147*blk)>0.5)+(abs(p_148-148*blk)>0.5)+(abs(p_149-149*blk)>0.5)+(abs(p_150-150*blk)>0.5)+(abs(p_151-151*blk)>0.5)+(abs(p_152-152*blk)>0.5)+(abs(p_153-153*blk)>0.5)+(abs(p_154-154*blk)>0.5)+(abs(p_155-155*blk)>0.5)+(abs(p_156-156*blk)>0.5)+(abs(p_157-157*blk)>0.5)+(abs(p_158-158*blk)>0.5)+(abs(p_159-159*blk)>0.5))
.meas tran nerr_10 PARAM ((abs(p_160-160*blk)>0.5)+(abs(p_161-161*blk)>0.5)+(abs(p_162-162*blk)>0.5)+(abs(p_163-163*blk)>0.5)+(abs(p_164-164*blk)>0.5)+(abs(p_165-165*blk)>0.5)+(abs(p_166-166*blk)>0.5)+(abs(p_167-167*blk)>0.5)+(abs(p_168-168*blk)>0.5)+(abs(p_169-169*blk)>0.5)+(abs(p_170-170*blk)>0.5)+(abs(p_171-171*blk)>0.5)+(abs(p_172-172*blk)>0.5)+(abs(p_173-173*blk)>0.5)+(abs(p_174-174*blk)>0.5)+(abs(p_175-175*blk)>0.5))
.meas tran nerr_11 PARAM ((abs(p_176-176*blk)>0.5)+(abs(p_177-177*blk)>0.5)+(abs(p_178-178*blk)>0.5)+(abs(p_179-179*blk)>0.5)+(abs(p_180-180*blk)>0.5)+(abs(p_181-181*blk)>0.5)+(abs(p_182-182*blk)>0.5)+(abs(p_183-183*blk)>0.5)+(abs(p_184-184*blk)>0.5)+(abs(p_185-185*blk)>0.5)+(abs(p_186-186*blk)>0.5)+(abs(p_187-187*blk)>0.5)+(abs(p_188-188*blk)>0.5)+(abs(p_189-189*blk)>0.5)+(abs(p_190-190*blk)>0.5)+(abs(p_191-191*blk)>0.5))
.meas tran nerr_12 PARAM ((abs(p_192-192*blk)>0.5)+(abs(p_193-193*blk)>0.5)+(abs(p_194-194*blk)>0.5)+(abs(p_195-195*blk)>0.5)+(abs(p_196-196*blk)>0.5)+(abs(p_197-197*blk)>0.5)+(abs(p_198-198*blk)>0.5)+(abs(p_199-199*blk)>0.5)+(abs(p_200-200*blk)>0.5)+(abs(p_201-201*blk)>0.5)+(abs(p_202-202*blk)>0.5)+(abs(p_203-203*blk)>0.5)+(abs(p_204-204*blk)>0.5)+(abs(p_205-205*blk)>0.5)+(abs(p_206-206*blk)>0.5)+(abs(p_207-207*blk)>0.5))
.meas tran nerr_13 PARAM ((abs(p_208-208*blk)>0.5)+(abs(p_209-209*blk)>0.5)+(abs(p_210-210*blk)>0.5)+(abs(p_211-211*blk)>0.5)+(abs(p_212-212*blk)>0.5)+(abs(p_213-213*blk)>0.5)+(abs(p_214-214*blk)>0.5)+(abs(p_215-215*blk)>0.5)+(abs(p_216-216*blk)>0.5)+(abs(p_217-217*blk)>0.5)+(abs(p_218-218*blk)>0.5)+(abs(p_219-219*blk)>0.5)+(abs(p_220-220*blk)>0.5)+(abs(p_221-221*blk)>0.5)+(abs(p_222-222*blk)>0.5)+(abs(p_223-223*blk)>0.5))
.meas tran nerr_14 PARAM ((abs(p_224-224*blk)>0.5)+(abs(p_225-225*blk)>0.5)+(abs(p_226-226*blk)>0.5)+(abs(p_227-227*blk)>0.5)+(abs(p_228-228*blk)>0.5)+(abs(p_229-229*blk)>0.5)+(abs(p_230-230*blk)>0.5)+(abs(p_231-231*blk)>0.5)+(abs(p_232-232*blk)>0.5)+(abs(p_233-233*blk)>0.5)+(abs(p_234-234*blk)>0.5)+(abs(p_235-235*blk)>0.5)+(abs(p_236-236*blk)>0.5)+(abs(p_237-237*blk)>0.5)+(abs(p_238-238*blk)>0.5)+(abs(p_239-239*blk)>0.5))
.meas tran nerr_15 PARAM ((abs(p_240-240*blk)>0.5)+(abs(p_241-241*blk)>0.5)+(abs(p_242-242*blk)>0.5)+(abs(p_243-243*blk)>0.5)+(abs(p_244-244*blk)>0.5)+(abs(p_245-245*blk)>0.5)+(abs(p_246-246*blk)>0.5)+(abs(p_247-247*blk)>0.5)+(abs(p_248-248*blk)>0.5)+(abs(p_249-249*blk)>0.5)+(abs(p_250-250*blk)>0.5)+(abs(p_251-251*blk)>0.5)+(abs(p_252-252*blk)>0.5)+(abs(p_253-253*blk)>0.5)+(abs(p_254-254*blk)>0.5)+(abs(p_255-255*blk)>0.5))
.meas tran errors PARAM (nerr_0+nerr_1+nerr_2+nerr_3+nerr_4+nerr_5+nerr_6+nerr_7+nerr_8+nerr_9+nerr_10+nerr_11+nerr_12+nerr_13+nerr_14+nerr_15)   ; wrong products in this B block (of 256)
