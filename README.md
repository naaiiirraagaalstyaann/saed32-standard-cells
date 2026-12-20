# Digital Standard Cell Design – SAED 32/28 nm

Schematic design and HSPICE characterization of digital standard library cells (**INV, NAND2, OR2**) in the Synopsys SAED 32/28 nm educational PDK.

Course project, Chair of Microelectronic Circuits and Systems (Synopsys Armenia), French University in Armenia.

- **Author:** Naira Galstyan
- **Supervisor:** Sevak Ghukasyan
- **Tools:** Synopsys Custom Compiler (schematic entry), HSPICE (simulation), WaveView (waveforms)

The full presentation (in Armenian) is in [`docs/presentation_hy.pdf`](docs/presentation_hy.pdf).

## Specification

| Item | Value |
|---|---|
| Technology | SAED 32/28 nm (`p105` / `n105` devices, L = 30 nm) |
| Supply voltage | 1.05 V ± 10 % (0.945 V – 1.155 V) |
| Temperatures | −40 °C, +25 °C, +125 °C |
| Operating frequency | 500 MHz |
| Input transition | 100 ps |
| Output edges | 100 ps ± 15 %; rise/fall and delay mismatch ≤ 15 % |
| Standard load | 4 fF |
| Cells | Inverter, NAND2, OR2 |

### PVT corners

| Corner | Process | Temperature | VDD |
|---|---|---|---|
| TT | typical | 25 °C | 1.05 V |
| SS | slow | 125 °C | 0.945 V |
| FF | fast | −40 °C | 1.155 V |

## Cells

### Inverter

| Device | Type | W | L |
|---|---|---|---|
| M7 (pull-up) | p105 | 0.48 µm | 30 nm |
| M8 (pull-down) | n105 | 0.25 µm | 30 nm |

![Inverter schematic](schematics/inv.png)

### NAND2

Two parallel PMOS pull-ups (M0, M1) and two series NMOS pull-downs (M3, M4).

![NAND2 schematic](schematics/nand2.png)

### OR2

A NOR2 stage (series PMOS M0/M1, parallel NMOS M2/M3) followed by an output inverter (M4/M5).

![OR2 schematic](schematics/or2.png)

## Results – Inverter

| Metric | TT | SS | FF |
|---|---|---|---|
| Output fall time (10–90 %) | 87.4 ps | 118 ps | 68.7 ps |
| Output rise time (10–90 %) | 76.9 ps | 111 ps | 61.6 ps |
| Rise/fall transition mismatch | 13.40 % | 6.41 % | 11.54 % |
| tpLH / tpHL delay mismatch | 12.9 % | 6.18 % | 21.22 % |

| Metric | Value | Corner |
|---|---|---|
| Input capacitance | 187.47 aF | TT |
| Maximum frequency | 3210 MHz | SS |
| Maximum load | 39.5 fF | SS |
| Duty cycle | 49.72 % | FF |
| Peak supply current | 109.10 µA | FF |

The full table is in [`results/inv_measurements.md`](results/inv_measurements.md).

![Inverter waveforms](results/waveforms/inv_tt_ss_ff.png)

## Repository layout

```
├── docs/                 presentation (PDF, Armenian)
├── schematics/           Custom Compiler schematic screenshots
├── netlists/             SPICE subcircuits: inv.sp, nand2.sp, or2.sp
├── sim/                  HSPICE testbenches (TT/SS/FF via .alter) + run_all.sh
├── results/              measurement tables and waveform plots
└── pdk/                  put saed32nm.lib here (not distributed, see pdk/README.md)
```

## Running the simulations

1. Copy or link `saed32nm.lib` from your SAED32/28 PDK installation into `pdk/` (see [`pdk/README.md`](pdk/README.md)).
2. Run all cells:
   ```bash
   cd sim
   ./run_all.sh
   ```
   or a single cell:
   ```bash
   cd sim
   hspice -i inv_tb.sp -o ../results/inv
   ```
3. The measurements for each corner are written to `results/<cell>.mt0` (TT), `.mt1` (SS) and `.mt2` (FF). Open the waveforms with WaveView or Custom WaveView.

### Measurements in each testbench

| Name | Meaning |
|---|---|
| `trise`, `tfall` | output 10–90 % transition times |
| `TriseTfallDiff` | rise/fall transition mismatch, % |
| `tpLH`, `tpHL` | 50 %–50 % propagation delays |
| `DelaylDiff` | delay mismatch, % |
| `Avg_delay`, `AVG_TRAN_Time` | average delay and average transition time |
| `DutyCycle` | output duty cycle, % |
| `Iavg`, `Imax` | average and peak supply current over the first 2 ns |

For NAND2 the testbench toggles input `a` with `b` held at VDD; for OR2 it toggles `a` with `b` held at 0 V. In both cells, `a` drives the transistor farthest from the output in the series stack, which is the worst case.

## Status

- **Inverter:** sized and characterized across TT/SS/FF.
- **NAND2, OR2:** schematics and testbenches done; transistors are still at the default W = 0.1 µm, and sizing plus characterization are next.
- The inverter's FF delay mismatch (21.22 %) is above the 15 % target.

## References

1. J. Rabaey, *Digital Integrated Circuits*, Prentice Hall, 1996.
2. R. J. Baker, *CMOS: Circuit Design, Layout, and Simulation*, Revised 2nd ed., Wiley-IEEE Press, 2007.
3. V. Movsisyan, *Logic Design of Digital Systems* (in Armenian), 2014.
