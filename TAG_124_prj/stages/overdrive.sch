<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,2625,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=overdrive.dat>
  <DataDisplay=overdrive.dpl>
  <OpenDisplay=0>
  <RunScript=0>
  <showFrame=0>
</Properties>
<Symbol>
  <.ID -105 74 STAGE>
  <Line -120 -145 240 0 #34506a 2 1>
  <Line -120 70 240 0 #34506a 2 1>
  <Line -120 -145 0 215 #34506a 2 1>
  <Line 120 -145 0 215 #34506a 2 1>
  <Text -110 -138 11 #244158 0 "Overdrive and loop">
  <Line -145 -90 25 0 #34506a 1 1>
  <.PortSym -145 -90 1 0>
  <Text -112 -99 8 #244158 0 "b4">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 2 0>
  <Text -112 -54 8 #244158 0 "clean_out">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 3 0>
  <Text -112 -9 8 #244158 0 "od_coil_low">
  <Line -145 45 25 0 #34506a 1 1>
  <.PortSym -145 45 4 0>
  <Text -112 36 8 #244158 0 "od_out">
  <Line 120 -90 25 0 #34506a 1 1>
  <.PortSym 145 -90 5 180>
  <Text 12 -99 8 #244158 0 "pi_in">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 6 180>
  <Text 12 -54 8 #244158 0 "relay_12v">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 7 180>
  <Text 12 -9 8 #244158 0 "send">
</Symbol>
<Components>
  <C C17 1 250 190 -25 -53 0 0 "15p" 1 "" 0 "neutral" 0>
  <C C18 1 900 190 -25 -53 0 0 "0.01u" 1 "" 0 "neutral" 0>
  <C C19 1 1550 190 -25 -53 0 0 "270p" 1 "" 0 "neutral" 0>
  <C C20 1 250 435 -25 -53 0 0 "4.7u" 1 "" 0 "neutral" 0>
  <GND * 1 395 435 0 0 0 0>
  <C C21 1 900 435 -25 -53 0 0 "0.005u" 1 "" 0 "neutral" 0>
  <C C22 1 1550 435 -25 -53 0 0 "270p" 1 "" 0 "neutral" 0>
  <C C23 1 250 680 -25 -53 0 0 "4.7u" 1 "" 0 "neutral" 0>
  <GND * 1 395 680 0 0 0 0>
  <SpiceModel ModelD21 1 735 657 -15 20 0 0 "D2 od_coil_low relay_12v rect" 0>
  <SpiceModel ModelJ41 1 85 902 -15 20 0 0 "RJ4 pi_in send .05" 0>
  <SpiceModel ModelK21 1 735 902 -15 20 0 0 "RK2coil relay_12v od_coil_low 960" 0 "SK2AUP master_in clean_out ctl_rest 0 relay_sw" 0 "SK2ADOWN master_in od_out relay_12v od_coil_low relay_sw" 0 "SK2BUP od_in 0 ctl_rest 0 relay_sw" 0>
  <SpiceModel ModelK22 1 910 902 -15 20 0 0 "SK2BDOWN od_in clean_out relay_12v od_coil_low relay_sw" 0 "BK2rest ctl_rest 0 V={12-v(relay_12v,od_coil_low)}" 0>
  <R R24 1 1550 925 -25 -53 0 0 "{od_entry}" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R25 1 250 1170 -25 -53 0 0 "68k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R26 1 900 1170 -25 -53 0 0 "100k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R27 1 1550 1170 -25 -53 0 0 "1.5k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1695 1170 0 0 0 0>
  <R R28 1 250 1415 -25 -53 0 0 "100k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R29 1 900 1415 -25 -53 0 0 "180k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R30 1 1550 1415 -25 -53 0 0 "100k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R31 1 250 1660 -25 -53 0 0 "1.5k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 395 1660 0 0 0 0>
  <R R32 1 900 1660 -25 -53 0 0 "150k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <SpiceModel ModelRV61 1 1385 1637 -15 20 0 0 "RRV6a master_in send {max(.001,(1Meg)*(1-(master)))}" 0 "RRV6b send 0 {max(.001,(1Meg)*(master))}" 0>
  <SpiceModel ModelRV71 1 85 1882 -15 20 0 0 "RRV7a od_trim_top od_trim_w {max(.001,(100k)*(1-(od_trim)))}" 0 "RRV7b od_trim_w 0 {max(.001,(100k)*(od_trim))}" 0>
  <SpiceModel ModelRV81 1 735 1882 -15 20 0 0 "RRV8a od_level_top od_level_w {max(.001,(250k)*(1-(od_level)))}" 0 "RRV8b od_level_w 0 {max(.001,(250k)*(od_level))}" 0>
  <SpiceModel ModelRV91 1 1385 1882 -15 20 0 0 "RRV9a od_ratio_top od_out {max(.001,(100k)*(1-(od_ratio)))}" 0 "RRV9b od_out 0 {max(.001,(100k)*(od_ratio))}" 0>
  <Sub SK2A 1 250 2140 15 29 0 0 "AX7_valve.sch" 0>
  <Sub SK2B 1 250 2242 15 29 0 0 "AX7_valve.sch" 0>
  <Port P1 1 90 2395 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 2395 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 2395 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 2395 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
  <Port P5 1 1330 2395 -35 5 0 0 "5" 1 "analog" 0 "v" 0 "" 0>
  <Port P6 1 90 2450 -35 5 0 0 "6" 1 "analog" 0 "v" 0 "" 0>
  <Port P7 1 400 2450 -35 5 0 0 "7" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "master_in" 107 165 0 "">
  <280 190 395 190 "send" 282 165 0 "">
  <755 190 870 190 "v2a_p" 757 165 0 "">
  <930 190 1045 190 "od1_coupled" 932 165 0 "">
  <1405 190 1520 190 "v2a_p" 1407 165 0 "">
  <1580 190 1695 190 "v2a_k" 1582 165 0 "">
  <105 435 220 435 "v2a_k" 107 410 0 "">
  <280 435 395 435 "" 282 410 0 "">
  <755 435 870 435 "v2b_p" 757 410 0 "">
  <930 435 1045 435 "od2_coupled" 932 410 0 "">
  <1405 435 1520 435 "v2b_p" 1407 410 0 "">
  <1580 435 1695 435 "v2b_k" 1582 410 0 "">
  <105 680 220 680 "v2b_k" 107 655 0 "">
  <280 680 395 680 "" 282 655 0 "">
  <1405 925 1520 925 "od_in" 1407 900 0 "">
  <1580 925 1695 925 "od_trim_top" 1582 900 0 "">
  <105 1170 220 1170 "od_trim_w" 107 1145 0 "">
  <280 1170 395 1170 "v2a_g" 282 1145 0 "">
  <755 1170 870 1170 "b4" 757 1145 0 "">
  <930 1170 1045 1170 "v2a_p" 932 1145 0 "">
  <1405 1170 1520 1170 "v2a_k" 1407 1145 0 "">
  <1580 1170 1695 1170 "" 1582 1145 0 "">
  <105 1415 220 1415 "od1_coupled" 107 1390 0 "">
  <280 1415 395 1415 "od_level_top" 282 1390 0 "">
  <755 1415 870 1415 "od_level_w" 757 1390 0 "">
  <930 1415 1045 1415 "v2b_g" 932 1390 0 "">
  <1405 1415 1520 1415 "b4" 1407 1390 0 "">
  <1580 1415 1695 1415 "v2b_p" 1582 1390 0 "">
  <105 1660 220 1660 "v2b_k" 107 1635 0 "">
  <280 1660 395 1660 "" 282 1635 0 "">
  <755 1660 870 1660 "od2_coupled" 757 1635 0 "">
  <930 1660 1045 1660 "od_ratio_top" 932 1635 0 "">
  <23 2095 105 2095 "v2a_p" 25 2070 0 "">
  <23 2140 105 2140 "v2a_g" 25 2115 0 "">
  <395 2095 477 2095 "v2a_k" 397 2070 0 "">
  <23 2197 105 2197 "v2b_p" 25 2172 0 "">
  <23 2242 105 2242 "v2b_g" 25 2217 0 "">
  <395 2197 477 2197 "v2b_k" 397 2172 0 "">
  <90 2395 210 2395 "b4" 125 2370 0 "">
  <400 2395 520 2395 "clean_out" 435 2370 0 "">
  <710 2395 830 2395 "od_coil_low" 745 2370 0 "">
  <1020 2395 1140 2395 "od_out" 1055 2370 0 "">
  <1330 2395 1450 2395 "pi_in" 1365 2370 0 "">
  <90 2450 210 2450 "relay_12v" 125 2425 0 "">
  <400 2450 520 2450 "send" 435 2425 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "Overdrive and loop">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 720 620 13 #244158 0 "D2  Type not stated">
  <Text 725 717 9 #244158 0 "A=od_coil_low   K=relay_12v">
  <Text 1370 620 13 #244158 0 "J3  Switchcraft 11">
  <Text 1375 717 9 #244158 0 "SLEEVE=0   TIP=send">
  <Text 70 865 13 #244158 0 "J4  Switchcraft 12A">
  <Text 75 962 9 #244158 0 "SLEEVE=0   TIP=pi_in   NORMAL=send">
  <Text 720 865 13 #244158 0 "K2  Omron G5V-2-H1-DC12">
  <Text 725 962 9 #244158 0 "A_UP=clean_out   B_DOWN=clean_out   B_UP=0   A_C=master_in">
  <Text 725 982 9 #244158 0 "COIL_M=od_coil_low   B_C=od_in   A_DOWN=od_out   COIL_P=relay_12v">
  <Text 1370 1600 13 #244158 0 "RV6  1M A">
  <Text 1375 1697 9 #244158 0 "B=0   A=master_in   W=send">
  <Text 70 1845 13 #244158 0 "RV7  100k">
  <Text 75 1942 9 #244158 0 "B=0   A=od_trim_top   W=od_trim_w">
  <Text 720 1845 13 #244158 0 "RV8  250k A">
  <Text 725 1942 9 #244158 0 "B=0   A=od_level_top   W=od_level_w">
  <Text 1370 1845 13 #244158 0 "RV9  100k B">
  <Text 1375 1942 9 #244158 0 "B=0   W=od_out   A=od_ratio_top">
  <Text 50 2325 15 #244158 0 "Sheet connections">
</Paintings>
