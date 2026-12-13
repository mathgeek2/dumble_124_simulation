<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,2135,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=high_voltage.dat>
  <DataDisplay=high_voltage.dpl>
  <OpenDisplay=0>
  <RunScript=0>
  <showFrame=0>
</Properties>
<Symbol>
  <.ID -105 119 STAGE>
  <Line -120 -145 240 0 #34506a 2 1>
  <Line -120 115 240 0 #34506a 2 1>
  <Line -120 -145 0 260 #34506a 2 1>
  <Line 120 -145 0 260 #34506a 2 1>
  <Text -110 -138 11 #244158 0 "Mains and high voltage">
  <Line -145 -90 25 0 #34506a 1 1>
  <.PortSym -145 -90 1 0>
  <Text -112 -99 8 #244158 0 "b1">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 2 0>
  <Text -112 -54 8 #244158 0 "b2">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 3 0>
  <Text -112 -9 8 #244158 0 "b3">
  <Line -145 45 25 0 #34506a 1 1>
  <.PortSym -145 45 4 0>
  <Text -112 36 8 #244158 0 "b4">
  <Line -145 90 25 0 #34506a 1 1>
  <.PortSym -145 90 5 0>
  <Text -112 81 8 #244158 0 "b5">
  <Line 120 -90 25 0 #34506a 1 1>
  <.PortSym 145 -90 6 180>
  <Text 12 -99 8 #244158 0 "bias_ac">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 7 180>
  <Text 12 -54 8 #244158 0 "heater_a">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 8 180>
  <Text 12 -9 8 #244158 0 "heater_b">
  <Line 120 45 25 0 #34506a 1 1>
  <.PortSym 145 45 9 180>
  <Text 12 36 8 #244158 0 "mains_sw_line">
</Symbol>
<Components>
  <C C37 1 250 190 -25 -53 0 0 "220u" 1 "" 0 "neutral" 0>
  <C C38 1 900 190 -25 -53 0 0 "220u" 1 "" 0 "neutral" 0>
  <GND * 1 1045 190 0 0 0 0>
  <C C39 1 1550 190 -25 -53 0 0 "22u" 1 "" 0 "neutral" 0>
  <GND * 1 1695 190 0 0 0 0>
  <C C40 1 250 435 -25 -53 0 0 "22u" 1 "" 0 "neutral" 0>
  <GND * 1 395 435 0 0 0 0>
  <C C41 1 900 435 -25 -53 0 0 "22u" 1 "" 0 "neutral" 0>
  <GND * 1 1045 435 0 0 0 0>
  <C C42 1 1550 435 -25 -53 0 0 "22u" 1 "" 0 "neutral" 0>
  <GND * 1 1695 435 0 0 0 0>
  <SpiceModel ModelD81 1 85 657 -15 20 0 0 "D8 hv_ac_a hv_a_series fastrect" 0>
  <SpiceModel ModelD91 1 735 657 -15 20 0 0 "D9 hv_a_series hv_raw fastrect" 0>
  <SpiceModel ModelD101 1 1385 657 -15 20 0 0 "D10 hv_ac_b hv_b_series fastrect" 0>
  <SpiceModel ModelD111 1 85 902 -15 20 0 0 "D11 hv_b_series hv_raw fastrect" 0>
  <SpiceModel ModelF11 1 735 902 -15 20 0 0 "RF1 mains_l mains_fused .01" 0>
  <SpiceModel ModelL11 1 1385 902 -15 20 0 0 "L1 b1 choke 4" 0 "Rchoke choke b2 108" 0>
  <SpiceModel ModelP11 1 85 1147 -15 20 0 0 "Vline mains_l 0 SIN(0 {mains_rms*sqrt(2)} 60 0 0 0 3600)" 0>
  <R R63 1 900 1170 -25 -53 0 0 "270k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R64 1 1550 1170 -25 -53 0 0 "270k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1695 1170 0 0 0 0>
  <R R65 1 250 1415 -25 -53 0 0 "2.2k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R66 1 900 1415 -25 -53 0 0 "22k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R67 1 1550 1415 -25 -53 0 0 "2.2k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <SpiceModel ModelS81 1 85 1637 -15 20 0 0 "SS8 mains_fused mains_sw_line ctl_s8 0 mains_switch" 0 "Vctl ctl_s8 0 PWL(0 1 59.999999 1 60 0)" 0 ".model mains_switch sw(ron=.01 roff=1e12 vt=.5 vh=.05)" 0 "Rprimary_ref mains_sw_line 0 100k" 0>
  <SpiceModel ModelS91 1 735 1637 -15 20 0 0 "RS9 hv_raw b1 {contact(standby_run)}" 0>
  <SpiceModel ModelT11 1 1385 1637 -15 20 0 0 "EhtA ht_a_src 0 mains_sw_line 0 {ht_half/115.9}" 0 "EhtB ht_b_src 0 mains_sw_line 0 {-ht_half/115.9}" 0 "RhtA ht_a_src hv_ac_a 30" 0 "RhtB ht_b_src hv_ac_b 30" 0>
  <SpiceModel ModelT12 1 1560 1637 -15 20 0 0 "Ebias bias_ac 0 mains_sw_line 0 {bias_vac/115.9}" 0 "Ehtr heater_a heater_b mains_sw_line 0 {6.3/115.9}" 0 "Rhtr heater_a heater_b .9" 0>
  <Port P1 1 90 1905 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 1905 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 1905 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 1905 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
  <Port P5 1 1330 1905 -35 5 0 0 "5" 1 "analog" 0 "v" 0 "" 0>
  <Port P6 1 90 1960 -35 5 0 0 "6" 1 "analog" 0 "v" 0 "" 0>
  <Port P7 1 400 1960 -35 5 0 0 "7" 1 "analog" 0 "v" 0 "" 0>
  <Port P8 1 710 1960 -35 5 0 0 "8" 1 "analog" 0 "v" 0 "" 0>
  <Port P9 1 1020 1960 -35 5 0 0 "9" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "hv_raw" 107 165 0 "">
  <280 190 395 190 "reservoir_mid" 282 165 0 "">
  <755 190 870 190 "reservoir_mid" 757 165 0 "">
  <930 190 1045 190 "" 932 165 0 "">
  <1405 190 1520 190 "b2" 1407 165 0 "">
  <1580 190 1695 190 "" 1582 165 0 "">
  <105 435 220 435 "b3" 107 410 0 "">
  <280 435 395 435 "" 282 410 0 "">
  <755 435 870 435 "b4" 757 410 0 "">
  <930 435 1045 435 "" 932 410 0 "">
  <1405 435 1520 435 "b5" 1407 410 0 "">
  <1580 435 1695 435 "" 1582 410 0 "">
  <755 1170 870 1170 "hv_raw" 757 1145 0 "">
  <930 1170 1045 1170 "reservoir_mid" 932 1145 0 "">
  <1405 1170 1520 1170 "reservoir_mid" 1407 1145 0 "">
  <1580 1170 1695 1170 "" 1582 1145 0 "">
  <105 1415 220 1415 "b2" 107 1390 0 "">
  <280 1415 395 1415 "b3" 282 1390 0 "">
  <755 1415 870 1415 "b3" 757 1390 0 "">
  <930 1415 1045 1415 "b4" 932 1390 0 "">
  <1405 1415 1520 1415 "b4" 1407 1390 0 "">
  <1580 1415 1695 1415 "b5" 1582 1390 0 "">
  <90 1905 210 1905 "b1" 125 1880 0 "">
  <400 1905 520 1905 "b2" 435 1880 0 "">
  <710 1905 830 1905 "b3" 745 1880 0 "">
  <1020 1905 1140 1905 "b4" 1055 1880 0 "">
  <1330 1905 1450 1905 "b5" 1365 1880 0 "">
  <90 1960 210 1960 "bias_ac" 125 1935 0 "">
  <400 1960 520 1960 "heater_a" 435 1935 0 "">
  <710 1960 830 1960 "heater_b" 745 1935 0 "">
  <1020 1960 1140 1960 "mains_sw_line" 1055 1935 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "Mains and high voltage">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 70 620 13 #244158 0 "D8  UF4007">
  <Text 75 717 9 #244158 0 "A=hv_ac_a   K=hv_a_series">
  <Text 720 620 13 #244158 0 "D9  UF4007">
  <Text 725 717 9 #244158 0 "A=hv_a_series   K=hv_raw">
  <Text 1370 620 13 #244158 0 "D10  UF4007">
  <Text 1375 717 9 #244158 0 "A=hv_ac_b   K=hv_b_series">
  <Text 70 865 13 #244158 0 "D11  UF4007">
  <Text 75 962 9 #244158 0 "A=hv_b_series   K=hv_raw">
  <Text 720 865 13 #244158 0 "F1  3A Slow Blow">
  <Text 725 962 9 #244158 0 "2=mains_fused   1=mains_l">
  <Text 1370 865 13 #244158 0 "L1  022699">
  <Text 1375 962 9 #244158 0 "1=b1   2=b2">
  <Text 70 1110 13 #244158 0 "P1  Mains plug">
  <Text 75 1207 9 #244158 0 "PE=0   L=mains_l   N=0">
  <Text 70 1600 13 #244158 0 "S8  Opens at 60 s">
  <Text 75 1697 9 #244158 0 "1=mains_fused   2=mains_sw_line">
  <Text 720 1600 13 #244158 0 "S9  Standby">
  <Text 725 1697 9 #244158 0 "2=b1   1=hv_raw">
  <Text 1370 1600 13 #244158 0 "T1  Fender Twin PT 022756">
  <Text 1375 1697 9 #244158 0 "R_B=bias_ac   OR=0   R_Y=0   GRN_U=heater_a   GRN_L=heater_b">
  <Text 1375 1717 9 #244158 0 "RED_U=hv_ac_a   RED_L=hv_ac_b   WHT=0   BLK=mains_sw_line">
  <Text 50 1835 15 #244158 0 "Sheet connections">
</Paintings>
