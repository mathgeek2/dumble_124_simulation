<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1930,1190,1,0,0>
  <Grid=5,5,1>
  <DataSet=Full_124.dat>
  <DataDisplay=Full_124.dpl>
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
  <Sub Stage7 1 300 655 -95 95 0 0 "stages/high_voltage.sch" 0>
  <Sub Stage8 1 910 655 -95 95 0 0 "stages/bias.sch" 0>
  <Sub Stage9 1 1520 655 -95 95 0 0 "stages/relays.sch" 0>
  <SpicePar Settings1 1 75 835 -15 18 0 0 "mains_rms=120" 1 "ht_half=348" 1 "bias_vac=60" 1 "r58val=470" 1 "r59val=10k" 1 "r60val=15k" 1 "biaspot=10k" 1>
  <SpicePar Settings2 1 385 835 -15 18 0 0 "biaspos=.5" 1 "wiper_open=0" 1 "fet_r19=8.2k" 1 "fet_rs=3k" 1 "od_entry=220k" 1 "fet_input=0" 1 "od_on=0" 1>
  <SpicePar Settings3 1 695 835 -15 18 0 0 "pab_on=0" 1 "rock=1" 1 "midboost=0" 1 "bright=0" 1 "master=.25" 1 "volume=.5" 1 "treble=.5" 1>
  <SpicePar Settings4 1 1005 835 -15 18 0 0 "middle=.5" 1 "bass=.5" 1 "od_trim=.35" 1 "od_level=.5" 1 "od_ratio=.5" 1 "fet_trim=.5" 1 "pi_balance=.5" 1>
  <SpicePar Settings5 1 1315 835 -15 18 0 0 "presence=.5" 1 "tap_ohms=4" 1 "load_ohms=4" 1 "standby_run=1" 1 "drive_v=.01" 1 "drive_hz=1000" 1 "fb_enable=1" 1 "trace_od=1" 1>
  <SpiceInclude Models 1 70 1065 -15 20 0 0 "devices.inc" 1>
  <SpiceModel InputFixture 1 480 1065 -15 20 0 0 "Vguitar guitar input_return SIN(0 {drive_v} {drive_hz} 7.8)" 0 "Rpickup guitar jack_drive 10k" 0 "Rnormal jack_drive normal_in {contact(1-fet_input)}" 0 "Rfet jack_drive fet_in {contact(fet_input)}" 0>
  <SpiceModel Solver 1 870 1065 -15 20 0 0 ".options method=gear reltol=.001 abstol=1e-10 vntol=2u" 0 ".csparam old_od={od_on}" 0 ".csparam path_setting={trace_od}" 0>
  <.CUSTOMSIM AMP 1 1180 1065 -20 45 0 0 "set numdgt=8\ntran 25u 8.05 7.7 50u\nmeas tran bias_v AVG v(bias) from=7.75 to=7.8\nmeas tran bplus_v AVG v(b1) from=7.75 to=7.8\nmeas tran cathode_v AVG v(v4_k) from=7.75 to=7.8\nlet inphase = v(speaker_out)*sin(2*pi*1000*time)\nlet quadrature = v(speaker_out)*cos(2*pi*1000*time)\nmeas tran out_s AVG inphase from=8 to=8.05\nmeas tran out_c AVG quadrature from=8 to=8.05\nlet output_1khz_vrms = sqrt(2*(out_s^2+out_c^2))\nprint output_1khz_vrms\nlet speaker_v=v(speaker_out)\nlet bias_rail_v=v(bias)\nwrite custom#amp#.plot speaker_v bias_rail_v v(normal_in) v(fet_in) v(fet_d) v(fet_vdd) v(clean_out) v(od_out) v(send) v(pi_in) v(pi_a_p) v(pi_b_p) v(power_grid_a) v(power_grid_b) v(speaker_out) v(bias) v(b1) v(b2) v(b3) v(b4) v(b5) v(v4_k) v(v5_k) v(v6_k) v(v7_k) v(relay_12v)" 0 "" 0 "custom#amp#.plot" 0>
  <IProbe InputReturn 1 1530 1065 -25 -55 0 0>
  <GND * 1 1600 1095 0 0 0 0>
  <.CUSTOMSIM PATH 1 1350 1130 -20 45 0 0 "let const.restore_od=old_od\nalterparam od_on=$&path_setting\nreset\nsave all @b.xstage6.xsk4.xval.bp[i] @b.xstage6.xsk5.xval.bp[i] @b.xstage6.xsk6.xval.bp[i] @b.xstage6.xsk7.xval.bp[i]\ntran 5u 8.049 8.04395 20u\nlet x_jack=v(jack_drive)\nlet x_speaker=v(speaker_out)\nlet x_v1a_plate=v(v1a_p)\nlet x_volume_wiper=v(volume_w)\nlet x_v1b_plate=v(xstage1.v1b_p)\nlet x_od_entry=v(xstage4.od_in)\nlet x_v2a_grid=v(xstage4.v2a_g)\nlet x_v2a_plate=v(xstage4.v2a_p)\nlet x_v2b_grid=v(xstage4.v2b_g)\nlet x_v2b_plate=v(xstage4.v2b_p)\nlet x_od_out=v(od_out)\nlet x_pi_in=v(pi_in)\nlet x_pi_a=v(pi_a_p)\nlet x_pi_b=v(pi_b_p)\nlet x_pi_diff=v(pi_a_p,pi_b_p)\nlet x_ot_a=v(xstage6.ot_plate_a,b1)\nlet x_ot_b=v(xstage6.ot_plate_b,b1)\nlet x_ot_diff=v(xstage6.ot_plate_a,xstage6.ot_plate_b)\nlet x_g4=v(xstage6.v4_g,v4_k)\nlet x_i4=1000*@b.xstage6.xsk4.xval.bp[i]\nlet x_g5=v(xstage6.v5_g,v5_k)\nlet x_i5=1000*@b.xstage6.xsk5.xval.bp[i]\nlet x_g6=v(xstage6.v6_g,v6_k)\nlet x_i6=1000*@b.xstage6.xsk6.xval.bp[i]\nlet x_g7=v(xstage6.v7_g,v7_k)\nlet x_i7=1000*@b.xstage6.xsk7.xval.bp[i]\nlet x_fet_out=v(fet_out)\nlet const.ms=(time-8.044)*1000\nmeas tran path_dc AVG x_jack from=8.044 to=8.049\nlet const.jack=x_jack-path_dc\nmeas tran path_dc AVG x_speaker from=8.044 to=8.049\nlet const.speaker=x_speaker-path_dc\nmeas tran path_dc AVG x_v1a_plate from=8.044 to=8.049\nlet const.v1a_plate=x_v1a_plate-path_dc\nmeas tran path_dc AVG x_volume_wiper from=8.044 to=8.049\nlet const.volume_wiper=x_volume_wiper-path_dc\nmeas tran path_dc AVG x_v1b_plate from=8.044 to=8.049\nlet const.v1b_plate=x_v1b_plate-path_dc\nmeas tran path_dc AVG x_od_entry from=8.044 to=8.049\nlet const.od_entry=x_od_entry-path_dc\nmeas tran path_dc AVG x_v2a_grid from=8.044 to=8.049\nlet const.v2a_grid=x_v2a_grid-path_dc\nmeas tran path_dc AVG x_v2a_plate from=8.044 to=8.049\nlet const.v2a_plate=x_v2a_plate-path_dc\nmeas tran path_dc AVG x_v2b_grid from=8.044 to=8.049\nlet const.v2b_grid=x_v2b_grid-path_dc\nmeas tran path_dc AVG x_v2b_plate from=8.044 to=8.049\nlet const.v2b_plate=x_v2b_plate-path_dc\nmeas tran path_dc AVG x_od_out from=8.044 to=8.049\nlet const.od_out=x_od_out-path_dc\nmeas tran path_dc AVG x_pi_in from=8.044 to=8.049\nlet const.pi_in=x_pi_in-path_dc\nmeas tran path_dc AVG x_pi_a from=8.044 to=8.049\nlet const.pi_a=x_pi_a-path_dc\nmeas tran path_dc AVG x_pi_b from=8.044 to=8.049\nlet const.pi_b=x_pi_b-path_dc\nmeas tran path_dc AVG x_pi_diff from=8.044 to=8.049\nlet const.pi_diff=x_pi_diff-path_dc\nmeas tran path_dc AVG x_ot_a from=8.044 to=8.049\nlet const.ot_a=x_ot_a-path_dc\nmeas tran path_dc AVG x_ot_b from=8.044 to=8.049\nlet const.ot_b=x_ot_b-path_dc\nmeas tran path_dc AVG x_ot_diff from=8.044 to=8.049\nlet const.ot_diff=x_ot_diff-path_dc\nmeas tran path_dc AVG x_g4 from=8.044 to=8.049\nlet const.g4=x_g4-path_dc\nmeas tran path_dc AVG x_i4 from=8.044 to=8.049\nlet const.i4=x_i4-path_dc\nmeas tran path_dc AVG x_g5 from=8.044 to=8.049\nlet const.g5=x_g5-path_dc\nmeas tran path_dc AVG x_i5 from=8.044 to=8.049\nlet const.i5=x_i5-path_dc\nmeas tran path_dc AVG x_g6 from=8.044 to=8.049\nlet const.g6=x_g6-path_dc\nmeas tran path_dc AVG x_i6 from=8.044 to=8.049\nlet const.i6=x_i6-path_dc\nmeas tran path_dc AVG x_g7 from=8.044 to=8.049\nlet const.g7=x_g7-path_dc\nmeas tran path_dc AVG x_i7 from=8.044 to=8.049\nlet const.i7=x_i7-path_dc\nmeas tran path_dc AVG x_fet_out from=8.044 to=8.049\nlet const.fet_out=x_fet_out-path_dc\nsetplot const\nlet pair45=i4+i5\nlet pair67=i6+i7\nsetscale ms\nwrite custom#path#.plot jack speaker v1a_plate volume_wiper v1b_plate od_entry v2a_grid v2a_plate v2b_grid v2b_plate od_out pi_in pi_a pi_b pi_diff ot_a ot_b ot_diff g4 i4 g5 i5 g6 i6 g7 i7 pair45 pair67 fet_out\nalterparam od_on=$&restore_od\ndestroy all\nreset" 0 "" 0 "custom#path#.plot" 0>
  <.CUSTOMSIM IDLE 1 1550 1120 -20 45 0 0 "set numdgt=12\nalterparam drive_v=0\nreset\nsave v(b1) v(b2) v(b3) v(b4) v(b5) v(bias) v(xstage8.bias_raw) v(relay_12v) v(heater_a) v(heater_b) v(bias_ac) v(xstage1.v1b_p) v(xstage1.v1b_g) v(xstage1.v1b_k) v(v1a_p) v(xstage1.v1a_g) v(xstage1.v1a_k) v(xstage4.v2b_p) v(xstage4.v2b_g) v(xstage4.v2b_k) v(xstage4.v2a_p) v(xstage4.v2a_g) v(xstage4.v2a_k) v(pi_b_p) v(xstage5.pi_b_g) v(xstage5.pi_k) v(pi_a_p) v(xstage5.pi_a_g) v(xstage6.ot_plate_a) v(xstage6.v4_screen) v(xstage6.v4_g) v(v4_k) v(xstage6.v5_screen) v(xstage6.v5_g) v(v5_k) v(xstage6.ot_plate_b) v(xstage6.v6_screen) v(xstage6.v6_g) v(v6_k) v(xstage6.v7_screen) v(xstage6.v7_g) v(v7_k)\ntran .1 60 0 150u\nlet q0=integ(v(b1))\nlet q1=integ(v(b2))\nlet q2=integ(v(b3))\nlet q3=integ(v(b4))\nlet q4=integ(v(b5))\nlet q5=integ(v(bias))\nlet q6=integ(v(xstage8.bias_raw))\nlet q7=integ(v(relay_12v))\nlet q8=integ((v(heater_a))^2)\nlet q9=integ((v(heater_b))^2)\nlet q10=integ((v(heater_a,heater_b))^2)\nlet q11=integ((v(bias_ac))^2)\nlet q12=integ(v(xstage1.v1b_p))\nlet q13=integ(v(xstage1.v1b_g))\nlet q14=integ(v(xstage1.v1b_k))\nlet q15=integ(v(v1a_p))\nlet q16=integ(v(xstage1.v1a_g))\nlet q17=integ(v(xstage1.v1a_k))\nlet q18=integ(v(xstage4.v2b_p))\nlet q19=integ(v(xstage4.v2b_g))\nlet q20=integ(v(xstage4.v2b_k))\nlet q21=integ(v(xstage4.v2a_p))\nlet q22=integ(v(xstage4.v2a_g))\nlet q23=integ(v(xstage4.v2a_k))\nlet q24=integ(v(pi_b_p))\nlet q25=integ(v(xstage5.pi_b_g))\nlet q26=integ(v(xstage5.pi_k))\nlet q27=integ(v(pi_a_p))\nlet q28=integ(v(xstage5.pi_a_g))\nlet q29=integ(v(xstage5.pi_k))\nlet q30=integ(v(xstage6.ot_plate_a))\nlet q31=integ(v(xstage6.v4_screen))\nlet q32=integ(v(xstage6.v4_g))\nlet q33=integ(v(v4_k))\nlet q34=integ(v(xstage6.ot_plate_a))\nlet q35=integ(v(xstage6.v5_screen))\nlet q36=integ(v(xstage6.v5_g))\nlet q37=integ(v(v5_k))\nlet q38=integ(v(xstage6.ot_plate_b))\nlet q39=integ(v(xstage6.v6_screen))\nlet q40=integ(v(xstage6.v6_g))\nlet q41=integ(v(v6_k))\nlet q42=integ(v(xstage6.ot_plate_b))\nlet q43=integ(v(xstage6.v7_screen))\nlet q44=integ(v(xstage6.v7_g))\nlet q45=integ(v(v7_k))\nlinearize q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 q13 q14 q15 q16 q17 q18 q19 q20 q21 q22 q23 q24 q25 q26 q27 q28 q29 q30 q31 q32 q33 q34 q35 q36 q37 q38 q39 q40 q41 q42 q43 q44 q45\nlet blocks=length(time)-1\nset oldlin=$curplot\nsetplot const\ncompose railsidx values 1 2 3 4 5 6 7 8 9 10 11 12\nlet const.supply_v=vector(12)\nlet const.supply_s=vector(12)\ncompose triodesidx values 1 2 3 6 7 8\nlet const.v1_v=vector(6)\nlet const.v1_s=vector(6)\nlet const.v2_v=vector(6)\nlet const.v2_s=vector(6)\nlet const.v3_v=vector(6)\nlet const.v3_s=vector(6)\ncompose poweridx values 3 4 5 8\nlet const.v4_v=vector(4)\nlet const.v4_s=vector(4)\nlet const.v5_v=vector(4)\nlet const.v5_s=vector(4)\nlet const.v6_v=vector(4)\nlet const.v6_s=vector(4)\nlet const.v7_v=vector(4)\nlet const.v7_s=vector(4)\nsetplot $oldlin\nlet idx=0\nforeach q q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 q13 q14 q15 q16 q17 q18 q19 q20 q21 q22 q23 q24 q25 q26 q27 q28 q29 q30 q31 q32 q33 q34 q35 q36 q37 q38 q39 q40 q41 q42 q43 q44 q45\nlet running=$q\nlet final=running[blocks]-running[blocks-10]\nif idx >= 8 and idx <= 11\nlet final=sqrt(abs(final))\nend\nlet tol=0.01*abs(final)\nif tol < .001\nlet tol=.001\nend\nlet when_s=.1\nlet j=1\nwhile j <= blocks\nlet level=10*(running[j]-running[j-1])\nif idx >= 8 and idx <= 11\nlet level=sqrt(abs(level))\nend\nif abs(level-final) > tol\nlet when_s=(j+1)/10\nend\nlet j=j+1\nend\nif when_s > 55\nlet when_s=-1\nend\nif idx = 0\nlet const.supply_v[0]=final\nlet const.supply_s[0]=when_s\nend\nif idx = 1\nlet const.supply_v[1]=final\nlet const.supply_s[1]=when_s\nend\nif idx = 2\nlet const.supply_v[2]=final\nlet const.supply_s[2]=when_s\nend\nif idx = 3\nlet const.supply_v[3]=final\nlet const.supply_s[3]=when_s\nend\nif idx = 4\nlet const.supply_v[4]=final\nlet const.supply_s[4]=when_s\nend\nif idx = 5\nlet const.supply_v[5]=final\nlet const.supply_s[5]=when_s\nend\nif idx = 6\nlet const.supply_v[6]=final\nlet const.supply_s[6]=when_s\nend\nif idx = 7\nlet const.supply_v[7]=final\nlet const.supply_s[7]=when_s\nend\nif idx = 8\nlet const.supply_v[8]=final\nlet const.supply_s[8]=when_s\nend\nif idx = 9\nlet const.supply_v[9]=final\nlet const.supply_s[9]=when_s\nend\nif idx = 10\nlet const.supply_v[10]=final\nlet const.supply_s[10]=when_s\nend\nif idx = 11\nlet const.supply_v[11]=final\nlet const.supply_s[11]=when_s\nend\nif idx = 12\nlet const.v1_v[0]=final\nlet const.v1_s[0]=when_s\nend\nif idx = 13\nlet const.v1_v[1]=final\nlet const.v1_s[1]=when_s\nend\nif idx = 14\nlet const.v1_v[2]=final\nlet const.v1_s[2]=when_s\nend\nif idx = 15\nlet const.v1_v[3]=final\nlet const.v1_s[3]=when_s\nend\nif idx = 16\nlet const.v1_v[4]=final\nlet const.v1_s[4]=when_s\nend\nif idx = 17\nlet const.v1_v[5]=final\nlet const.v1_s[5]=when_s\nend\nif idx = 18\nlet const.v2_v[0]=final\nlet const.v2_s[0]=when_s\nend\nif idx = 19\nlet const.v2_v[1]=final\nlet const.v2_s[1]=when_s\nend\nif idx = 20\nlet const.v2_v[2]=final\nlet const.v2_s[2]=when_s\nend\nif idx = 21\nlet const.v2_v[3]=final\nlet const.v2_s[3]=when_s\nend\nif idx = 22\nlet const.v2_v[4]=final\nlet const.v2_s[4]=when_s\nend\nif idx = 23\nlet const.v2_v[5]=final\nlet const.v2_s[5]=when_s\nend\nif idx = 24\nlet const.v3_v[0]=final\nlet const.v3_s[0]=when_s\nend\nif idx = 25\nlet const.v3_v[1]=final\nlet const.v3_s[1]=when_s\nend\nif idx = 26\nlet const.v3_v[2]=final\nlet const.v3_s[2]=when_s\nend\nif idx = 27\nlet const.v3_v[3]=final\nlet const.v3_s[3]=when_s\nend\nif idx = 28\nlet const.v3_v[4]=final\nlet const.v3_s[4]=when_s\nend\nif idx = 29\nlet const.v3_v[5]=final\nlet const.v3_s[5]=when_s\nend\nif idx = 30\nlet const.v4_v[0]=final\nlet const.v4_s[0]=when_s\nend\nif idx = 31\nlet const.v4_v[1]=final\nlet const.v4_s[1]=when_s\nend\nif idx = 32\nlet const.v4_v[2]=final\nlet const.v4_s[2]=when_s\nend\nif idx = 33\nlet const.v4_v[3]=final\nlet const.v4_s[3]=when_s\nend\nif idx = 34\nlet const.v5_v[0]=final\nlet const.v5_s[0]=when_s\nend\nif idx = 35\nlet const.v5_v[1]=final\nlet const.v5_s[1]=when_s\nend\nif idx = 36\nlet const.v5_v[2]=final\nlet const.v5_s[2]=when_s\nend\nif idx = 37\nlet const.v5_v[3]=final\nlet const.v5_s[3]=when_s\nend\nif idx = 38\nlet const.v6_v[0]=final\nlet const.v6_s[0]=when_s\nend\nif idx = 39\nlet const.v6_v[1]=final\nlet const.v6_s[1]=when_s\nend\nif idx = 40\nlet const.v6_v[2]=final\nlet const.v6_s[2]=when_s\nend\nif idx = 41\nlet const.v6_v[3]=final\nlet const.v6_s[3]=when_s\nend\nif idx = 42\nlet const.v7_v[0]=final\nlet const.v7_s[0]=when_s\nend\nif idx = 43\nlet const.v7_v[1]=final\nlet const.v7_s[1]=when_s\nend\nif idx = 44\nlet const.v7_v[2]=final\nlet const.v7_s[2]=when_s\nend\nif idx = 45\nlet const.v7_v[3]=final\nlet const.v7_s[3]=when_s\nend\nlet idx=idx+1\nend\nsetplot const\nsetscale railsidx\nwrite custom#rails#.plot supply_v supply_s\nsetscale triodesidx\nwrite custom#triodes#.plot v1_v v1_s v2_v v2_s v3_v v3_s\nsetscale poweridx\nwrite custom#power#.plot v4_v v4_s v5_v v5_s v6_v v6_s v7_v v7_s\ndestroy all\nreset" 0 "" 0 "custom#rails#.plot;custom#triodes#.plot;custom#power#.plot" 0>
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
  <Text 50 20 24 #244158 0 "Dumble #124  /  complete amplifier">
  <Text 50 68 12 #244158 0 "TAG v1.4  |  Open a stage to inspect or edit its circuit. Equal net labels connect across this sheet.">
  <Text 55 775 18 #244158 0 "Simulation controls">
  <Text 55 1140 12 #244158 0 "Default test: normal input, clean / Rock, 10 mV peak at 1 kHz into a 4 ohm load. Controls use electrical wiper fractions.">
</Paintings>
