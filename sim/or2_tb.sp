* ============================================================
* HSPICE testbench : OR2
* Corners          : TT 25C 1.05V | SS 125C 0.945V | FF -40C 1.155V
* Load / input     : 4 fF, 100 ps input edges, 500 MHz
* Stimulus         : input a toggles, input b held at 0 V (non-controlling)
*                    a drives the top series PMOS (M0) -> worst-case NOR rise
* Run (from sim/)  : hspice -i or2_tb.sp -o ../results/or2
* PDK              : place saed32nm.lib in ../pdk/ (not distributed)
* ============================================================

****netlist****
.include '../netlists/or2.sp'
xdut a b out vdd vss OR2
***************

****lib****
.prot
.lib '../pdk/saed32nm.lib' TT
.unprot
***********

****parms****
.temp 25
.param xvdd  = 1.05
.param xpw   = (xper/2)-tr
.param tr    = 100p
.param tf    = 100p
.param xper  = 1/xfreq
.param xfreq = 500Meg
*************

vvss vss 0 0
vvdd vdd 0 xvdd
va a 0 pulse(0 xvdd 0 tf tr xpw xper)
vb b 0 0
cload out 0 4f

****options****
.option post probe
.option runlvl = 5
.option captab
***************

****analyses****
.tran 1p 10n
****************

****probes****
.probe v(*) i(*) isub(*)
**************

* non-inverting cell: input rise -> output rise, input fall -> output fall
.meas tran trise   trig v(out) rise=2 val='0.1*xvdd' targ v(out) rise=2 val='0.9*xvdd'
.meas tran tfall   trig v(out) fall=2 val='0.9*xvdd' targ v(out) fall=2 val='0.1*xvdd'
.meas tran TriseTfallDiff param='abs(trise-tfall)/min(trise,tfall)*100'
.meas tran tpLH    trig v(a) rise=2 val='0.5*xvdd' targ v(out) rise=2 val='0.5*xvdd'
.meas tran tpHL    trig v(a) fall=2 val='0.5*xvdd' targ v(out) fall=2 val='0.5*xvdd'
.meas tran DelaylDiff param='(abs(abs(tpLH)-abs(tpHL))/min(abs(tpLH),abs(tpHL)))*100'
.meas tran Avg_delay param='abs((tplh)+abs(tphl))/2'
.meas tran AVG_TRAN_Time param='abs((tfall)+abs(trise))/2'
.meas tran outpw   trig v(out) rise=1 val='0.5*xvdd' targ v(out) fall=1 val='0.5*xvdd'
.meas tran xper_out trig v(out) rise=1 val='0.5*xvdd' targ v(out) rise=2 val='0.5*xvdd'
.meas tran DutyCycle param='outpw*100/xper_out'
.meas tran Iavg avg I(vvdd) from 0 to 2n
.meas tran Imax max I(vvdd) from 0 to 2n

.alter ss case
.prot
.lib '../pdk/saed32nm.lib' SS
.unprot
.temp 125
.param xvdd=0.945

.alter ff case
.prot
.lib '../pdk/saed32nm.lib' FF
.unprot
.temp -40
.param xvdd=1.155
.end
