* ============================================================
* Cell      : NAND2 (2-input NAND)
* Library   : SAED_PDK_32_28 (p105 / n105 devices)
* Source    : schematics/nand2.png (Custom Compiler)
* Ports     : a b out vdd vss
*             (schematic pins: Va, Vb, Vout, vdd, gnd)
*
* Pull-up   : M0, M1 in parallel (p105)
* Pull-down : M3 (top, next to output) in series with M4 (bottom)
* Note      : transistor sizes are as drawn in the schematic (w=0.1u)
* ============================================================
.subckt NAND2 a b out vdd vss
xm0 out a  vdd vdd p105 w=0.1u l=0.03u nf=1 m=1
xm1 out b  vdd vdd p105 w=0.1u l=0.03u nf=1 m=1
xm3 out b  n1  vss n105 w=0.1u l=0.03u nf=1 m=1
xm4 n1  a  vss vss n105 w=0.1u l=0.03u nf=1 m=1
.ends NAND2
