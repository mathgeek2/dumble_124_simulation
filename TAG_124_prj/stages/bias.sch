<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,1155,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=bias.dat>
  <DataDisplay=bias.dpl>
  <OpenDisplay=0>
  <RunScript=0>
  <showFrame=0>
</Properties>
<Symbol>
  <.ID -105 29 STAGE>
  <Line -120 -100 240 0 #34506a 2 1>
  <Line -120 25 240 0 #34506a 2 1>
  <Line -120 -100 0 125 #34506a 2 1>
  <Line 120 -100 0 125 #34506a 2 1>
  <Text -110 -93 11 #244158 0 "Bias and heaters">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 1 0>
  <Text -112 -54 8 #244158 0 "bias">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 2 0>
  <Text -112 -9 8 #244158 0 "bias_ac">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 3 180>
  <Text 12 -54 8 #244158 0 "heater_a">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 4 180>
  <Text 12 -9 8 #244158 0 "heater_b">
</Symbol>
<Components>
  <C C35 1 250 190 -25 -53 0 0 "47u" 1 "" 0 "neutral" 0>
  <GND * 1 105 190 0 0 0 0>
  <C C36 1 900 190 -25 -53 0 0 "47u" 1 "" 0 "neutral" 0>
  <GND * 1 755 190 0 0 0 0>
  <SpiceModel ModelD71 1 1385 167 -15 20 0 0 "D7 bias_raw bias_rect_k rect" 0>
  <R R58 1 250 435 -25 -53 0 0 "{r58val}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R59 1 900 435 -25 -53 0 0 "{r59val}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R60 1 1550 435 -25 -53 0 0 "{r60val}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1695 435 0 0 0 0>
  <R R61 1 250 680 -25 -53 0 0 "120" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 395 680 0 0 0 0>
  <R R62 1 900 680 -25 -53 0 0 "120" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1045 680 0 0 0 0>
  <SpiceModel ModelRV121 1 1385 657 -15 20 0 0 "RRV12a bias rv12_slider {max(.001,(biaspot)*(1-(1-biaspos)))}" 0 "RRV12b rv12_slider bias_tail {max(.001,(biaspot)*(1-biaspos))}" 0 "RRV12w rv12_slider bias {contact(1-wiper_open)}" 0>
  <Port P1 1 90 925 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 925 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 925 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 925 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "" 107 165 0 "">
  <280 190 395 190 "bias_raw" 282 165 0 "">
  <755 190 870 190 "" 757 165 0 "">
  <930 190 1045 190 "bias" 932 165 0 "">
  <105 435 220 435 "bias_ac" 107 410 0 "">
  <280 435 395 435 "bias_rect_k" 282 410 0 "">
  <755 435 870 435 "bias_raw" 757 410 0 "">
  <930 435 1045 435 "bias" 932 410 0 "">
  <1405 435 1520 435 "bias_tail" 1407 410 0 "">
  <1580 435 1695 435 "" 1582 410 0 "">
  <105 680 220 680 "heater_b" 107 655 0 "">
  <280 680 395 680 "" 282 655 0 "">
  <755 680 870 680 "heater_a" 757 655 0 "">
  <930 680 1045 680 "" 932 655 0 "">
  <90 925 210 925 "bias" 125 900 0 "">
  <400 925 520 925 "bias_ac" 435 900 0 "">
  <710 925 830 925 "heater_a" 745 900 0 "">
  <1020 925 1140 925 "heater_b" 1055 900 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "Bias and heaters">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 1370 130 13 #244158 0 "D7  1N4007">
  <Text 1375 227 9 #244158 0 "A=bias_raw   K=bias_rect_k">
  <Text 1370 620 13 #244158 0 "RV12  10k">
  <Text 1375 717 9 #244158 0 "A=bias   W=bias   B=bias_tail">
  <Text 50 855 15 #244158 0 "Sheet connections">
</Paintings>
