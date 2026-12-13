<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1930,1190,1,0,0>
  <Grid=5,5,1>
  <DataSet=Shutdown_TAG.dat>
  <DataDisplay=Shutdown_TAG.dpl>
  <OpenDisplay=1>
  <RunScript=0>
  <showFrame=0>
</Properties>
<Symbol>

</Symbol>
<Components>
  <Sub Stage1 1 910 165 -95 95 0 0 "stages/clean.sch" 0>
  <Sub Stage2 1 1520 165 -95 95 0 0 "stages/tone.sch" 0>
  <Sub Stage3 1 300 165 -95 95 0 0 "stages/fet.sch" 0>
  <Sub Stage4 1 300 410 -95 95 0 0 "stages/overdrive.sch" 0>
  <Sub Stage5 1 910 410 -95 95 0 0 "stages/inverter.sch" 0>
  <Sub Stage6 1 1520 410 -95 95 0 0 "stages/output.sch" 0>
  <Sub Stage7 1 300 655 -95 95 0 0 "stages/high_voltage_shutdown.sch" 0>
  <Sub Stage8 1 910 655 -95 95 0 0 "stages/bias.sch" 0>
  <Sub Stage9 1 1520 655 -95 95 0 0 "stages/relays.sch" 0>
  <SpicePar Settings1 1 75 835 -15 18 0 0 "mains_rms=120" 1 "ht_half=348" 1 "bias_vac=60" 1 "r58val=470" 1 "r59val=10k" 1 "r60val=15k" 1 "biaspot=10k" 1>
  <SpicePar Settings2 1 385 835 -15 18 0 0 "biaspos=.5" 1 "wiper_open=0" 1 "fet_r19=8.2k" 1 "fet_rs=3k" 1 "od_entry=220k" 1 "fet_input=0" 1 "od_on=0" 1>
  <SpicePar Settings3 1 695 835 -15 18 0 0 "pab_on=0" 1 "rock=1" 1 "midboost=0" 1 "bright=0" 1 "master=.25" 1 "volume=.5" 1 "treble=.5" 1>
  <SpicePar Settings4 1 1005 835 -15 18 0 0 "middle=.5" 1 "bass=.5" 1 "od_trim=.35" 1 "od_level=.5" 1 "od_ratio=.5" 1 "fet_trim=.5" 1 "pi_balance=.5" 1>
  <SpicePar Settings5 1 1315 835 -15 18 0 0 "presence=.5" 1 "tap_ohms=4" 1 "load_ohms=4" 1 "standby_run=1" 1 "drive_v=0" 1 "drive_hz=1000" 1 "fb_enable=1" 1 "cutoff=0" 1>
  <SpiceInclude Models 1 70 1065 -15 20 0 0 "shutdown_tubes.inc" 1>
  <SpiceModel InputFixture 1 480 1065 -15 20 0 0 "Vguitar guitar input_return SIN(0 {drive_v} {drive_hz} 7.8)" 0 "Rpickup guitar jack_drive 10k" 0 "Rnormal jack_drive normal_in {contact(1-fet_input)}" 0 "Rfet jack_drive fet_in {contact(fet_input)}" 0>
  <SpiceModel Solver 1 870 1065 -15 20 0 0 ".options method=gear reltol=.001 abstol=1e-10 vntol=2u" 0 ".csparam old_od={od_on}" 0>
  <.CUSTOMSIM OFF 1 1180 1065 -20 45 0 0 "set numdgt=10\nforeach mode 0 1\nalterparam cutoff=$mode\nif $mode = 0\nset state=hot\nelse\nset state=cutoff\nend\nreset\nsave v(xstage7.hv_raw) v(xstage7.reservoir_mid) v(b1) v(b2) v(b3) v(b4) v(b5) v(xstage8.bias_raw) v(bias) v(xstage9.relay_raw) v(relay_12v) v(fet_vdd) v(mains_sw_line)\ntran .01 360 59 .001\nlet c37=v(xstage7.hv_raw,xstage7.reservoir_mid)\nlet c38=v(xstage7.reservoir_mid)\nlet c39=v(b2)\nlet c40=v(b3)\nlet c41=v(b4)\nlet c42=v(b5)\nlet b1=v(b1)\nlet c35=-v(xstage8.bias_raw)\nlet c36=-v(bias)\nlet c33=v(xstage9.relay_raw)\nlet c34=v(relay_12v)\nlet c13=v(fet_vdd)\nlinearize c37 c38 c39 c40 c41 c42 b1 c35 c36 c33 c34 c13\nlet const.seconds=time-60\nlet const.c37=c37\nlet const.c38=c38\nlet const.c39=c39\nlet const.c40=c40\nlet const.c41=c41\nlet const.c42=c42\nlet const.b1=b1\nlet const.c35=c35\nlet const.c36=c36\nlet const.c33=c33\nlet const.c34=c34\nlet const.c13=c13\nsetplot const\nsetscale seconds\nsettype notype c37 c38 c39 c40 c41 c42 b1 c35 c36 c33 c34 c13\nwrite custom#{$state}#.plot c37 c38 c39 c40 c41 c42 b1 c35 c36 c33 c34 c13\nunlet c37 c38 c39 c40 c41 c42 b1 c35 c36 c33 c34 c13\ndestroy all\nend\nreset" 0 "" 0 "custom#hot#.plot;custom#cutoff#.plot" 0>
  <IProbe InputReturn 1 1530 1065 -25 -55 0 0>
  <GND * 1 1600 1095 0 0 0 0>
</Components>
<Wires>
  <1410 1065 1500 1065 "input_return" 1400 1025 0 "">
  <1560 1065 1600 1065 "" 0 0 0 "">
  <1600 1065 1600 1095 "" 0 0 0 "">
  <675 120 765 120 "b5" 677 95 0 "">
  <675 165 765 165 "clean_out" 677 140 0 "">
  <675 210 765 210 "fet_out" 677 185 0 "">
  <1055 120 1145 120 "normal_in" 1057 95 0 "">
  <1055 165 1145 165 "v1a_p" 1057 140 0 "">
  <1055 210 1145 210 "volume_w" 1057 185 0 "">
  <1285 120 1375 120 "pab_coil_low" 1287 95 0 "">
  <1285 165 1375 165 "relay_12v" 1287 140 0 "">
  <1665 120 1755 120 "v1a_p" 1667 95 0 "">
  <1665 165 1755 165 "volume_w" 1667 140 0 "">
  <65 120 155 120 "b5" 67 95 0 "">
  <65 165 155 165 "fet_d" 67 140 0 "">
  <65 210 155 210 "fet_in" 67 185 0 "">
  <445 120 535 120 "fet_out" 447 95 0 "">
  <445 165 535 165 "fet_vdd" 447 140 0 "">
  <65 320 155 320 "b4" 67 295 0 "">
  <65 365 155 365 "clean_out" 67 340 0 "">
  <65 410 155 410 "od_coil_low" 67 385 0 "">
  <65 455 155 455 "od_out" 67 430 0 "">
  <445 320 535 320 "pi_in" 447 295 0 "">
  <445 365 535 365 "relay_12v" 447 340 0 "">
  <445 410 535 410 "send" 447 385 0 "">
  <675 320 765 320 "b3" 677 295 0 "">
  <675 365 765 365 "bias" 677 340 0 "">
  <675 410 765 410 "ot_4_ohm" 677 385 0 "">
  <675 455 765 455 "pi_a_p" 677 430 0 "">
  <1055 320 1145 320 "pi_b_p" 1057 295 0 "">
  <1055 365 1145 365 "pi_in" 1057 340 0 "">
  <1055 410 1145 410 "power_grid_a" 1057 385 0 "">
  <1055 455 1145 455 "power_grid_b" 1057 430 0 "">
  <1285 320 1375 320 "b1" 1287 295 0 "">
  <1285 365 1375 365 "b2" 1287 340 0 "">
  <1285 410 1375 410 "ot_4_ohm" 1287 385 0 "">
  <1285 455 1375 455 "power_grid_a" 1287 430 0 "">
  <1285 500 1375 500 "power_grid_b" 1287 475 0 "">
  <1665 320 1755 320 "speaker_out" 1667 295 0 "">
  <1665 365 1755 365 "v4_k" 1667 340 0 "">
  <1665 410 1755 410 "v5_k" 1667 385 0 "">
  <1665 455 1755 455 "v6_k" 1667 430 0 "">
  <1665 500 1755 500 "v7_k" 1667 475 0 "">
  <65 565 155 565 "b1" 67 540 0 "">
  <65 610 155 610 "b2" 67 585 0 "">
  <65 655 155 655 "b3" 67 630 0 "">
  <65 700 155 700 "b4" 67 675 0 "">
  <65 745 155 745 "b5" 67 720 0 "">
  <445 565 535 565 "bias_ac" 447 540 0 "">
  <445 610 535 610 "heater_a" 447 585 0 "">
  <445 655 535 655 "heater_b" 447 630 0 "">
  <445 700 535 700 "mains_sw_line" 447 675 0 "">
  <675 610 765 610 "bias" 677 585 0 "">
  <675 655 765 655 "bias_ac" 677 630 0 "">
  <1055 610 1145 610 "heater_a" 1057 585 0 "">
  <1055 655 1145 655 "heater_b" 1057 630 0 "">
  <1285 610 1375 610 "mains_sw_line" 1287 585 0 "">
  <1285 655 1375 655 "od_coil_low" 1287 630 0 "">
  <1665 610 1755 610 "pab_coil_low" 1667 585 0 "">
  <1665 655 1755 655 "relay_12v" 1667 630 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
  <Text 50 20 24 #244158 0 "Shutdown TAG | S8 power-off">
  <Text 50 68 12 #244158 0 "TAG v1.4  |  Open a stage to inspect or edit its circuit. Equal net labels connect across this sheet.">
  <Text 55 775 18 #244158 0 "Simulation controls">
  <Text 55 1140 12 #244158 0 "Silent idle for 60 s, then S8 opens at a mains zero crossing. S9 stays closed for 300 s.">
</Paintings>
