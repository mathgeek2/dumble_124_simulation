<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,2380,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=tone.dat>
  <DataDisplay=tone.dpl>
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
  <Text -110 -93 11 #244158 0 "Tone stack and PAB">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 1 0>
  <Text -112 -54 8 #244158 0 "pab_coil_low">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 2 0>
  <Text -112 -9 8 #244158 0 "relay_12v">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 3 180>
  <Text 12 -54 8 #244158 0 "v1a_p">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 4 180>
  <Text 12 -9 8 #244158 0 "volume_w">
</Symbol>
<Components>
  <C C2 1 250 190 -25 -53 0 0 "300p" 1 "" 0 "neutral" 0>
  <C C3 1 900 190 -25 -53 0 0 "0.002u" 1 "" 0 "neutral" 0>
  <C C4 1 1550 190 -25 -53 0 0 "0.1u" 1 "" 0 "neutral" 0>
  <C C5 1 250 435 -25 -53 0 0 "0.01u" 1 "" 0 "neutral" 0>
  <C C6 1 900 435 -25 -53 0 0 "0.001u" 1 "" 0 "neutral" 0>
  <C C7 1 1550 435 -25 -53 0 0 "0.005u" 1 "" 0 "neutral" 0>
  <GND * 1 1695 435 0 0 0 0>
  <C C8 1 250 680 -25 -53 0 0 "300p" 1 "" 0 "neutral" 0>
  <SpiceModel ModelD11 1 735 657 -15 20 0 0 "D1 pab_coil_low relay_12v rect" 0>
  <SpiceModel ModelK11 1 1385 657 -15 20 0 0 "RK1coil relay_12v pab_coil_low 960" 0 "SK1AUP treble_bottom rj_b_common ctl_rest 0 relay_sw" 0 "SK1BUP bass_w rj_a_common ctl_rest 0 relay_sw" 0 "BK1rest ctl_rest 0 V={12-v(relay_12v,pab_coil_low)}" 0>
  <R R5 1 250 925 -25 -53 0 0 "150k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R6 1 900 925 -25 -53 0 0 "4.7Meg" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1045 925 0 0 0 0>
  <R R7 1 1550 925 -25 -53 0 0 "100k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R8 1 250 1170 -25 -53 0 0 "22Meg" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R9 1 900 1170 -25 -53 0 0 "10k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <GND * 1 1045 1170 0 0 0 0>
  <R R10 1 1550 1170 -25 -53 0 0 "22Meg" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <SpiceModel ModelRV11 1 85 1392 -15 20 0 0 "RRV1a treble_top volume_in {max(.001,(250k)*(1-(treble)))}" 0 "RRV1b volume_in treble_bottom {max(.001,(250k)*(treble))}" 0>
  <SpiceModel ModelRV21 1 735 1392 -15 20 0 0 "RRV2a volume_in volume_w {max(.001,(1Meg)*(1-(volume)))}" 0 "RRV2b volume_w 0 {max(.001,(1Meg)*(volume))}" 0>
  <SpiceModel ModelRV31 1 1385 1392 -15 20 0 0 "RRV3a unconnected__rv3_pada_ mid_w {max(.001,(250k)*(1-(middle)))}" 0 "RRV3b mid_w 0 {max(.001,(250k)*(middle))}" 0>
  <SpiceModel ModelRV41 1 85 1637 -15 20 0 0 "RRV4a bass_top bass_w {max(.001,(500k)*(1-(bass)))}" 0 "RRV4b bass_w bass_bottom {max(.001,(500k)*(bass))}" 0>
  <SpiceModel ModelS11 1 735 1637 -15 20 0 0 "RS1 treble_top mid_cap_in {contact(midboost)}" 0>
  <SpiceModel ModelS21 1 1385 1637 -15 20 0 0 "RS2 bright_c8_s2 volume_w {contact(bright)}" 0>
  <SpiceModel ModelS31 1 85 1882 -15 20 0 0 "RS3AUP rj_a_common bass_top {contact(rock==1)}" 0 "RS3ADOWN rj_a_common rj_r7 {contact(rock==0)}" 0 "RS3BUP rj_b_common bass_top {contact(rock==1)}" 0 "RS3BDOWN rj_b_common c7_top {contact(rock==0)}" 0>
  <Port P1 1 90 2150 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 2150 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 2150 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 2150 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "mid_cap_in" 107 165 0 "">
  <280 190 395 190 "treble_top" 282 165 0 "">
  <755 190 870 190 "v1a_p" 757 165 0 "">
  <930 190 1045 190 "mid_cap_in" 932 165 0 "">
  <1405 190 1520 190 "tone_low" 1407 165 0 "">
  <1580 190 1695 190 "bass_top" 1582 165 0 "">
  <105 435 220 435 "tone_low" 107 410 0 "">
  <280 435 395 435 "mid_w" 282 410 0 "">
  <755 435 870 435 "bass_top" 757 410 0 "">
  <930 435 1045 435 "bass_bottom" 932 410 0 "">
  <1405 435 1520 435 "c7_top" 1407 410 0 "">
  <1580 435 1695 435 "" 1582 410 0 "">
  <105 680 220 680 "volume_in" 107 655 0 "">
  <280 680 395 680 "bright_c8_s2" 282 655 0 "">
  <105 925 220 925 "v1a_p" 107 900 0 "">
  <280 925 395 925 "tone_low" 282 900 0 "">
  <755 925 870 925 "mid_cap_in" 757 900 0 "">
  <930 925 1045 925 "" 932 900 0 "">
  <1405 925 1520 925 "rj_r7" 1407 900 0 "">
  <1580 925 1695 925 "volume_in" 1582 900 0 "">
  <105 1170 220 1170 "bass_w" 107 1145 0 "">
  <280 1170 395 1170 "rj_a_common" 282 1145 0 "">
  <755 1170 870 1170 "bass_bottom" 757 1145 0 "">
  <930 1170 1045 1170 "" 932 1145 0 "">
  <1405 1170 1520 1170 "rj_b_common" 1407 1145 0 "">
  <1580 1170 1695 1170 "treble_bottom" 1582 1145 0 "">
  <90 2150 210 2150 "pab_coil_low" 125 2125 0 "">
  <400 2150 520 2150 "relay_12v" 435 2125 0 "">
  <710 2150 830 2150 "v1a_p" 745 2125 0 "">
  <1020 2150 1140 2150 "volume_w" 1055 2125 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "Tone stack and PAB">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 720 620 13 #244158 0 "D1  Type not stated">
  <Text 725 717 9 #244158 0 "A=pab_coil_low   K=relay_12v">
  <Text 1370 620 13 #244158 0 "K1  Omron G5V-2-H1-DC12">
  <Text 1375 717 9 #244158 0 "B_C=bass_w   COIL_M=pab_coil_low   COIL_P=relay_12v   B_UP=rj_a_common">
  <Text 1375 737 9 #244158 0 "A_UP=rj_b_common   A_C=treble_bottom">
  <Text 70 1355 13 #244158 0 "RV1  250k Alpha">
  <Text 75 1452 9 #244158 0 "B=treble_bottom   A=treble_top   W=volume_in">
  <Text 720 1355 13 #244158 0 "RV2  1M A">
  <Text 725 1452 9 #244158 0 "B=0   A=volume_in   W=volume_w">
  <Text 1370 1355 13 #244158 0 "RV3  250k A CTS">
  <Text 1375 1452 9 #244158 0 "B=0   W=mid_w">
  <Text 70 1600 13 #244158 0 "RV4  500k A">
  <Text 75 1697 9 #244158 0 "B=bass_bottom   A=bass_top   W=bass_w">
  <Text 720 1600 13 #244158 0 "S1  Two-pole Mid Boost switch">
  <Text 725 1697 9 #244158 0 "A_LEFT=mid_cap_in   B_LEFT=mid_cap_in   A_C=treble_top">
  <Text 725 1717 9 #244158 0 "A_RIGHT=treble_top   B_C=treble_top   B_RIGHT=treble_top">
  <Text 1370 1600 13 #244158 0 "S2  Bright switch">
  <Text 1375 1697 9 #244158 0 "1=bright_c8_s2   2=volume_w">
  <Text 70 1845 13 #244158 0 "S3  On-Off-On Rock/Jazz; center is PAB">
  <Text 75 1942 9 #244158 0 "A_UP=bass_top   B_UP=bass_top   B_DOWN=c7_top   A_C=rj_a_common">
  <Text 75 1962 9 #244158 0 "B_C=rj_b_common   A_DOWN=rj_r7">
  <Text 50 2080 15 #244158 0 "Sheet connections">
</Paintings>
