* ============================================================
* Cell      : OR2 (2-input OR = NOR2 + inverter)
* Library   : SAED_PDK_32_28 (p105 / n105 devices)
* Source    : schematics/or2.png (Custom Compiler)
* Ports     : a b out vdd vss
*             (schematic pins: A, B, Vout, Vdd, Vss)
*
* NOR stage : M0 (top, gate A) in series with M1 (gate B) to node nor
*             M2 (gate A) and M3 (gate B) in parallel to vss
* INV stage : M4 (p105) / M5 (n105), input = nor, output = out
* Note      : transistor sizes are as drawn in the schematic (w=0.1u)
* ============================================================
.subckt OR2 a b out vdd vss
* NOR2 stage
xm0 n1  a   vdd vdd p105 w=0.1u l=0.03u nf=1 m=1
xm1 nor b   n1  vdd p105 w=0.1u l=0.03u nf=1 m=1
xm2 nor a   vss vss n105 w=0.1u l=0.03u nf=1 m=1
xm3 nor b   vss vss n105 w=0.1u l=0.03u nf=1 m=1
* output inverter
xm4 out nor vdd vdd p105 w=0.1u l=0.03u nf=1 m=1
xm5 out nor vss vss n105 w=0.1u l=0.03u nf=1 m=1
.ends OR2
