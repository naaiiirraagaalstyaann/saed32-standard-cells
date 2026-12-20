* ============================================================
* Cell      : INV (inverter)
* Library   : SAED_PDK_32_28 (p105 / n105 devices)
* Source    : schematics/inv.png (Custom Compiler)
* Ports     : in out vdd vss
* ============================================================
.subckt INV in out vdd vss
xm7 out in vdd vdd p105 w=0.48u l=0.03u nf=1 m=1
xm8 out in vss vss n105 w=0.25u l=0.03u nf=1 m=1
.ends INV
