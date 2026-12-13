# TAG #124 • Qucs-S and ngspice | Model release 1.1

An independent simulation based on The Amp Garage #124 schematic revision 1.4. This package contains the nominal circuit, its stage schematics, local device models and saved simulation results. Release 1.1 identifies this simulation package.

## Labeled reference schematic

[Open the full #124 schematic (PDF)](TAG_124_prj/reference/TAG_124_Schematic.pdf) · [Look up a component (CSV)](TAG_124_prj/reference/component-register.csv)

The model follows the 1988 Skyliner drawing, version 1.4, with MP Manning’s May 9, 2025 revision and the October 24, 2026 reference overlay. The PDF contains all 175 active component references. Search for a label such as **R58**, **RV12** or **C37** in the PDF. The index gives its value, circuit section, drawing grid and function. **SK1–SK7** identify the sockets for **V1–V7**. The faded historical circuit and conditional C43–C46 are outside the active model.

## First look

1. Download the [120 V project ZIP with saved results](https://github.com/mathgeek2/dumble_124_simulation/raw/refs/heads/main/downloads/TAG_124_QucsS_v1.1.zip) or clone this repository. Extract any ZIP and keep the TAG_124_prj folder together. In Qucs-S choose Open Project and select that folder.
2. If you cloned the source, run Full_124.sch with F2 first to generate the dataset. Open Full_124.dpl in Content to see the saved waveforms, idle voltages, settling times and seven signal-path charts. For a quick check, B+1 at settled idle is about 483.4 V and bias is about −50.67 V.
3. Open Full_124.sch to edit the parameters. Select ngspice and press F2 to recalculate. Open any stage with Go into Subcircuit. The two test schematics share most stages.
4. After a source checkout, run Shutdown_TAG.sch first. Open Shutdown_TAG.dpl for the five-minute discharge curves. Run Shutdown_TAG.sch separately to recalculate them.

Prepared with Qucs-S 26.2.0 and ngspice 47 on macOS. For standalone ngspice, run either command from inside TAG_124_prj. The commands produce raw plot files in the working directory.

```sh
ngspice -b Full_124.cir
ngspice -b Shutdown_TAG.cir
```

The .cir files and CSV tables are snapshots of this release. Re-export a netlist from Qucs-S to include later schematic edits.

## Nominal settings

The baseline uses 120 V RMS at 60 Hz. The transformer ratios use 348–0–348 V HT, 60 V bias and 6.3 V heaters at 115.9 V reference. At 120 V the corresponding ideal secondary values are 360.3–0–360.3 V, 62.12 V and 6.52 V RMS. The bias network uses 470 Ω / 10 kΩ / 15 kΩ for R58–R60, two 47 µF bias capacitors and a strapped 10 kΩ RV12 at midpoint. The FET stage uses R19 = 8.2 kΩ and R23 = 3 kΩ. The output load is 4 Ω. All control positions represent electrical track fractions.

The main speaker waveform defaults to clean. The seven signal-path charts default to overdrive so the V2 stages are active. Set trace_od = 0 for a clean comparison.

## Signal path and controls

The input jack selects the normal or 2N4416A FET path into V1. The tone stack and volume sit between its two triodes. K2 selects the clean signal or both V2 overdrive stages. The master and normalled effects loop feed V3, the long-tailed-pair phase inverter. Its outputs drive two pairs of 6L6s through 220 kΩ grid returns and 5.1 kΩ stoppers. The feedback and presence network samples the fixed 4 Ω winding tap.

| Control | Behavior |
|---|---|
| `fet_input`, `od_on`, `pab_on`, `bright`, `midboost` | 0 off, 1 on. Relay contacts respond to coil voltage. |
| `rock` | 1 Rock, 0 Jazz, 2 center/off |
| `volume`, `master`, `treble`, `middle`, `bass`, `presence`, `od_level`, `od_ratio`, `od_trim`, `fet_trim`, `pi_balance` | Electrical fraction 0–1 |
| `biaspos`, `wiper_open` | 0 cold to 1 warm. Set `wiper_open=1` for an open slider contact with the track intact. |
| `tap_ohms`, `load_ohms` | Modeled selector 4, 8 or 16 Ω. Set the load independently. |
| `fb_enable`, `standby_run` | 1 for feedback connected and standby closed |
| `drive_v`, `drive_hz` | Input generator peak voltage and frequency. The printed Fourier measurement is specifically the 1 kHz fundamental. |

## Test conditions

The simulation starts with discharged supplies and conducting-capable tube models. A 10 mV peak, 1 kHz sine starts at 7.8 s through a 10 kΩ source resistance. The default master is 25% and volume is 50% of electrical track. The deck retains waveforms from 7.7 to 8.05 s. Remove the 7.7 s output-start argument from the transient command to retain the full electrical startup. Tube heater warm-up is omitted.

`simulation_results.csv` records five ngspice runs. DC readings are averages over three whole 60 Hz cycles before excitation. Audio readings are the RMS of the 1 kHz fundamental over 50 driven cycles. The V4 current comes from the 1 Ω cathode resistor and includes screen current. The two other controls tested individually were PAB on and feedback disconnected. The model exports waveform data for all five B+ nodes, the FET supply and drain, clean and OD outputs, the loop, phase-inverter plates, power-grid buses, four cathodes, BIAS, the relay rail and the speaker.

## Signal-path charts

On the linked data display (.dpl), scroll below the idle tables to see the same five milliseconds of audio at seven points along the amplifier. The separate PATH run uses the schematic's guitar source and controls. Set `trace_od` in Settings5 to 1 for overdrive (default) or 0 for clean. The AMP and IDLE runs use `od_on`. F2 refreshes all three analyses.

All signal traces show the instantaneous value minus its time average over 8.044–8.049 s. The horizontal axis gives milliseconds from 8.044 s. Voltage traces are in volts and plate-current traces in milliamps. Each trace label identifies its left or right axis. Charts 2 and 3 use the same time scale, ±4 V left scale, and ±80 V right scale. Large component or drive changes may call for adjusting those fixed limits in both chart properties.

| Chart | What it measures |
|---|---|
| 1 | Voltage at the input jack after the 10 kΩ source resistance, and voltage across the speaker load |
| 2 | Jack, optional FET output, first V1 plate, volume wiper after the tone stack, second V1 plate and OD entry |
| 3 | OD entry, both V2 grids and plates, OD ratio wiper, PI input and grid drive on each side of the power section |
| 4 | PI input, V3 plate pins 6 and 1, and the differential voltage (pin 6 minus pin 1) |
| 5 | Each 6L6 control grid relative to its cathode and the AC component of its modeled plate conduction current. The current excludes screen and displacement currents. Matched tubes on the same half have coincident traces. |
| 6 | Sum of the two plate-current traces on each half, V4 + V5 and V6 + V7 |
| 7 | Each primary end relative to its center tap, the full primary A minus B, and the loaded speaker-jack voltage |

## Idle voltage and settling tables

Press **F2** to run and open the linked results page, then scroll below its waveform charts. A separate 60 s startup run uses zero guitar drive and the current schematic settings. The tables pair volts and seconds for 12 supply readings and all 34 modeled electrode pins. Triode rows 1/6 are plates, 2/7 are grids and 3/8 are cathodes. The 6L6 rows 3, 4, 5 and 8 are plate, screen, control grid and cathode. DC voltages are relative to circuit ground. The heater winding and bias tap use AC RMS. The heater voltage across each socket is inferred from the common winding. The model omits individual heater lead drops and tube warm-up.

Each 100 ms window spans six mains cycles. The reference is the final second's DC average or AC RMS. Settling time is the end of the first window that stays within the larger of 1% of the reference magnitude and 1 mV for all remaining windows. A value of −1 s means fewer than five seconds of stability were confirmed. The idle_voltages.csv table lists the nominal readings. Editing a schematic and running F2 updates its linked tables.

## Scope of the model

- Connectivity and component numbers follow the nine functional sheets of the project's TAG #124 v1.4 KiCad capture. Published source values leave R24 unresolved at 220–470 kΩ. The default is 220 kΩ.
- Tube equations use the Qucs-S 12AX7 and 6L6GC parameter sets with a numerically stable plate-current expression and positive-voltage cutoff. All examples of each tube type are matched. Q1 uses the project's one-device DC fit. Predicted idle current, clipping, gain, and bandwidth depend on the actual tubes and transformer.
- The power transformer uses scaled secondaries, 30 Ω assumed per HT half, instantaneous heater loading, and no core model. L1 uses the earlier project estimate of 4 H and 108 Ω. The OT uses a 2 kΩ plate-to-plate primary, estimated 20 H full-primary inductance, 35 Ω per primary half and 0.9995 coupling. Secondary taps are assumed to ascend 4/8/16 Ω. Winding capacitance, core saturation and speaker impedance versus frequency are omitted. The speaker test uses a resistor.
- Ground groups are bonded to one ideal reference, including the source drawing's unresolved panel LED return. The 12 VAC relay bridge and 7812 use an approximate winding resistance, dropout and output resistance. Relay coils use a DC resistance and voltage threshold. Contact bounce, regulator thermal limiting, fuse clearing, chassis hum, and physical safety-earth behavior are outside this model.
- Default jack states represent an attached speaker and a normalled effects loop. The power switch and fuse conduct. Switch labels describe circuit routing and make no assertion about physical relay package pin numbering.

## S8 power-off with S9 closed

Open **Shutdown_TAG.dpl** for the nominal results. Open the matching shutdown schematic and press **F2** to run it again. The switch test starts from 60 s of silent operation at 120 V RMS, with standby closed, the bias control at midpoint and an attached 4 Ω load. S8 opens at a mains zero crossing. Time on each chart is relative to opening S8. The simulation follows the next 300 s.

The two columns vary how long the tubes conduct after heater power disappears. The hot model retains the original plate and screen emission equations. The immediate-cutoff sensitivity test reduces the emission terms to zero over 1 ms. Rectifiers, filter and balance resistors, the FET branch, other modeled loads and stored capacitor/inductor energy remain active in both runs. Actual heater cooling and cathode emission versus temperature have not been characterized for these tubes. The primary-side transformer model uses controlled sources and a 100 kΩ reference across the switched supply. It excludes mains-switch arcing and magnetizing transients.

C37 and C38 are the two 220 µF series reservoir capacitors, each with 270 kΩ across it. Their traces coincide for the equal modeled values. C37 is measured from the reservoir top to the midpoint, C38 from midpoint to ground. B1 is the total reservoir voltage after closed S9. C39–C42 are the four 22 µF B+2 through B+5 filters to ground. The auxiliary charts include the two bias caps C35/C36 (positive-to-negative terminal voltage, so their negative rail voltages have the opposite sign), relay filters C33/C34 and FET filter C13. The charts show modeled electrical voltages. They do not establish when a physical amplifier is safe to handle.

**Shutdown_voltages.csv** lists the two tube-emission scenarios at selected times.
