# INV – measurement results

Schematic-level HSPICE simulation (pre-layout), SAED_PDK_32_28, 4 fF load, 100 ps input edges, 500 MHz.

| Parameter | Unit | Corner | Value |
|---|---|---|---|
| Capacitive load | fF | TT | 4 |
| Input capacitance | aF | TT | 187.47 |
| Duty cycle | % | FF | 49.721 |
| Average dynamic current | µA | FF | -4.236 |
| Peak current | µA | FF | 109.10 |
| Leakage current | µA | FF | 233 |
| Maximum frequency | MHz | SS | 3210 |
| Maximum load | fF | SS | 39.5 |
| Delay mismatch (tpLH vs tpHL) | % | TT | 12.9 |
| Output transition mismatch (trise vs tfall) | % | TT | 13.40 |
| Delay mismatch (tpLH vs tpHL) | % | SS | 6.18 |
| Output transition mismatch (trise vs tfall) | % | SS | 6.41 |
| Delay mismatch (tpLH vs tpHL) | % | FF | 21.22 |
| Output transition mismatch (trise vs tfall) | % | FF | 11.54 |

## Output transitions (10–90 %), read from the waveforms

| Corner | Conditions | tfall | trise |
|---|---|---|---|
| TT | 25 °C, 1.05 V | 87.4 ps | 76.9 ps |
| SS | 125 °C, 0.945 V | 118 ps | 111 ps |
| FF | −40 °C, 1.155 V | 68.7 ps | 61.6 ps |

Input edges measure 80 ps (10–90 %) for the 100 ps (0–100 %) ramp.

![Inverter waveforms – TT, SS, FF](waveforms/inv_tt_ss_ff.png)

Note: the negative average current is HSPICE's sign convention for current flowing out of the `vvdd` source.
