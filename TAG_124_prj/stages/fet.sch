<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,1645,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=fet.dat>
  <DataDisplay=fet.dpl>
  <OpenDisplay=0>
  <RunScript=0>
  <showFrame=0>
</Properties>
<Symbol>
  <.ID -105 74 STAGE>
  <Line -120 -100 240 0 #34506a 2 1>
  <Line -120 70 240 0 #34506a 2 1>
  <Line -120 -100 0 170 #34506a 2 1>
  <Line 120 -100 0 170 #34506a 2 1>
  <Text -110 -93 11 #244158 0 "FET input">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 1 0>
  <Text -112 -54 8 #244158 0 "b5">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 2 0>
  <Text -112 -9 8 #244158 0 "fet_d">
  <Line -145 45 25 0 #34506a 1 1>
  <.PortSym -145 45 3 0>
  <Text -112 36 8 #244158 0 "fet_in">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 4 180>
  <Text 12 -54 8 #244158 0 "fet_out">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 5 180>
  <Text 12 -9 8 #244158 0 "fet_vdd">
</Symbol>
<Components>
  <C C13 1 250 190 -25 -53 0 0 "100u" 1 "" 0 "neutral" 0>
  <GND * 1 395 190 0 0 0 0>
  <C C14 1 900 190 -25 -53 0 0 "100p" 1 "" 0 "neutral" 0>
  <C C15 1 1550 190 -25 -53 0 0 "4.7u" 1 "" 0 "neutral" 0>
  <C C16 1 250 435 -25 -53 0 0 "4.7u" 1 "" 0 "neutral" 0>
  <GND * 1 395 435 0 0 0 0>
  <SpiceModel ModelJ21 1 735 412 -15 20 0 0 "RJ2in fet_in 0 {contact(1-fet_input)}" 0 "RJ2out 0 fet_out {contact(1-fet_input)}" 0>
  <SpiceModel ModelQ11 1 1385 412 -15 20 0 0 "JQ1 fet_d fet_g fet_s fet4416" 0>
  <R R18 1 250 680 -25 -53 0 0 "150k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R19 1 900 680 -25 -53 0 0 "{fet_r19}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1045 680 0 0 0 0>
  <R R20 1 1550 680 -25 -53 0 0 "10k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R21 1 250 925 -25 -53 0 0 "3.3Meg" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 395 925 0 0 0 0>
  <R R22 1 900 925 -25 -53 0 0 "1Meg" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R23 1 1550 925 -25 -53 0 0 "{fet_rs}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1695 925 0 0 0 0>
  <SpiceModel ModelRV51 1 85 1147 -15 20 0 0 "RRV5a fet_trim_top fet_out {max(.001,(10k)*(1-(fet_trim)))}" 0 "RRV5b fet_out 0 {max(.001,(10k)*(fet_trim))}" 0>
  <Port P1 1 90 1415 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 1415 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 1415 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 1415 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
  <Port P5 1 1330 1415 -35 5 0 0 "5" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "fet_vdd" 107 165 0 "">
  <280 190 395 190 "" 282 165 0 "">
  <755 190 870 190 "fet_in" 757 165 0 "">
  <930 190 1045 190 "fet_g" 932 165 0 "">
  <1405 190 1520 190 "fet_d" 1407 165 0 "">
  <1580 190 1695 190 "fet_trim_top" 1582 165 0 "">
  <105 435 220 435 "fet_s" 107 410 0 "">
  <280 435 395 435 "" 282 410 0 "">
  <105 680 220 680 "b5" 107 655 0 "">
  <280 680 395 680 "fet_vdd" 282 655 0 "">
  <755 680 870 680 "fet_vdd" 757 655 0 "">
  <930 680 1045 680 "" 932 655 0 "">
  <1405 680 1520 680 "fet_vdd" 1407 655 0 "">
  <1580 680 1695 680 "fet_d" 1582 655 0 "">
  <105 925 220 925 "fet_in" 107 900 0 "">
  <280 925 395 925 "" 282 900 0 "">
  <755 925 870 925 "fet_in" 757 900 0 "">
  <930 925 1045 925 "fet_g" 932 900 0 "">
  <1405 925 1520 925 "fet_s" 1407 900 0 "">
  <1580 925 1695 925 "" 1582 900 0 "">
  <90 1415 210 1415 "b5" 125 1390 0 "">
  <400 1415 520 1415 "fet_d" 435 1390 0 "">
  <710 1415 830 1415 "fet_in" 745 1390 0 "">
  <1020 1415 1140 1415 "fet_out" 1055 1390 0 "">
  <1330 1415 1450 1415 "fet_vdd" 1365 1390 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "FET input">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 720 375 13 #244158 0 "J2  Switchcraft 14B">
  <Text 725 472 9 #244158 0 "LOWER_NORMAL=0   SLEEVE=0   UPPER=0   LOWER=fet_in">
  <Text 725 492 9 #244158 0 "UPPER_NORMAL=fet_out">
  <Text 1370 375 13 #244158 0 "Q1  2N4416A">
  <Text 1375 472 9 #244158 0 "D=fet_d   G=fet_g   S=fet_s   CASE=0">
  <Text 70 1110 13 #244158 0 "RV5  10k">
  <Text 75 1207 9 #244158 0 "W=fet_out   A=fet_trim_top   B=0">
  <Text 50 1345 15 #244158 0 "Sheet connections">
</Paintings>
