* test_full_adder: functional test of the full adder (sum output is INVERTED, Cout is true)
.include "/Users/bandarusrimanirishit/Documents/DIC/Model.pm"

* --- supplies ---
v1 vdd 0 DC 0.8
v2 gnd 0 DC 0

va A gnd PULSE(0 0.8 1n 100p 100p 8n 16n)
vb B gnd PULSE(0 0.8 1n 100p 100p 4n 8n)
vc Cin gnd PULSE(0 0.8 1n 100p 100p 2n 4n)
C_sum sum gnd 10f
C_Cout Cout gnd 10f

.tran 1p 18n
.meas tran vs_000 FIND v(sum) AT=0.9n
.meas tran vc_000 FIND v(Cout) AT=0.9n
.meas tran vs_111 FIND v(sum) AT=2.9n
.meas tran vc_111 FIND v(Cout) AT=2.9n
.meas tran vs_110 FIND v(sum) AT=4.9n
.meas tran vc_110 FIND v(Cout) AT=4.9n
.meas tran vs_101 FIND v(sum) AT=6.9n
.meas tran vc_101 FIND v(Cout) AT=6.9n
.meas tran vs_100 FIND v(sum) AT=8.9n
.meas tran vc_100 FIND v(Cout) AT=8.9n
.meas tran vs_011 FIND v(sum) AT=10.9n
.meas tran vc_011 FIND v(Cout) AT=10.9n
.meas tran vs_010 FIND v(sum) AT=12.9n
.meas tran vc_010 FIND v(Cout) AT=12.9n
.meas tran vs_001 FIND v(sum) AT=14.9n
.meas tran vc_001 FIND v(Cout) AT=14.9n
.meas tran sum_ok PARAM ((vs_000>0.4)*1 + (vs_111>0.4)*0 + (vs_110>0.4)*1 + (vs_101>0.4)*1 + (vs_100>0.4)*0 + (vs_011>0.4)*1 + (vs_010>0.4)*0 + (vs_001>0.4)*0 )
.meas tran cout_ok PARAM ((vc_000>0.4)*0 + (vc_111>0.4)*1 + (vc_110>0.4)*1 + (vc_101>0.4)*1 + (vc_100>0.4)*0 + (vc_011>0.4)*1 + (vc_010>0.4)*0 + (vc_001>0.4)*0 )
* PASS when sum_ok = 4 and cout_ok = 4  (weights = number of states where the output is 1)
