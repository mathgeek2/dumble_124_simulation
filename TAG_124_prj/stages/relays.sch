<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1970,2380,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=relays.dat>
  <DataDisplay=relays.dpl>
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
  <Text -110 -93 11 #244158 0 "Relays and footswitch">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 1 0>
  <Text -112 -54 8 #244158 0 "mains_sw_line">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 2 0>
  <Text -112 -9 8 #244158 0 "od_coil_low">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 3 180>
  <Text 12 -54 8 #244158 0 "pab_coil_low">
  <Line 120 0 25 0 #34506a 1 1>
  <.PortSym 145 0 4 180>
  <Text 12 -9 8 #244158 0 "relay_12v">
</Symbol>
<Components>
  <C C29 1 250 190 -25 -53 0 0 "0.1u" 1 "" 0 "neutral" 0>
  <GND * 1 395 190 0 0 0 0>
  <C C30 1 900 190 -25 -53 0 0 "0.1u" 1 "" 0 "neutral" 0>
  <C C31 1 1550 190 -25 -53 0 0 "0.1u" 1 "" 0 "neutral" 0>
  <GND * 1 1695 190 0 0 0 0>
  <C C32 1 250 435 -25 -53 0 0 "0.1u" 1 "" 0 "neutral" 0>
  <GND * 1 395 435 0 0 0 0>
  <C C33 1 900 435 -25 -53 0 0 "1000u" 1 "" 0 "neutral" 0>
  <GND * 1 1045 435 0 0 0 0>
  <C C34 1 1550 435 -25 -53 0 0 "1000u" 1 "" 0 "neutral" 0>
  <GND * 1 1695 435 0 0 0 0>
  <SpiceModel ModelD31 1 85 657 -15 20 0 0 "D3 relay_ac_b relay_raw rect" 0>
  <SpiceModel ModelD41 1 735 657 -15 20 0 0 "D4 relay_ac_a relay_raw rect" 0>
  <SpiceModel ModelD51 1 1385 657 -15 20 0 0 "D5 0 relay_ac_b rect" 0>
  <SpiceModel ModelD61 1 85 902 -15 20 0 0 "D6 0 relay_ac_a rect" 0>
  <SpiceModel ModelLED11 1 85 1147 -15 20 0 0 "DLED1 panel_led_a 0 pilot" 0>
  <SpiceModel ModelLED21 1 735 1147 -15 20 0 0 "DLED2 od_led_feed od_return pilot" 0>
  <SpiceModel ModelLED31 1 1385 1147 -15 20 0 0 "DLED3 pab_led_feed pab_return pilot" 0>
  <R R55 1 250 1415 -25 -53 0 0 "1k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R56 1 900 1415 -25 -53 0 0 "1k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <R R57 1 1550 1415 -25 -53 0 0 "1k" 1 "26.85" 0 "0" 0 "0" 0 "26.85" 0 "US" 0>
  <SpiceModel ModelS41 1 85 1637 -15 20 0 0 "RS4 od_coil_low od_return .05" 0>
  <SpiceModel ModelS51 1 735 1637 -15 20 0 0 "RS5 pab_coil_low pab_return .05" 0>
  <SpiceModel ModelS61 1 1385 1637 -15 20 0 0 "RS6 0 od_return {contact(od_on)}" 0>
  <SpiceModel ModelS71 1 85 1882 -15 20 0 0 "RS7 0 pab_return {contact(pab_on)}" 0>
  <SpiceModel ModelT21 1 735 1882 -15 20 0 0 "Et2 ra relay_ac_b mains_sw_line 0 {12/115.9}" 0 "Rt2 ra relay_ac_a 3" 0 "Rt2ref relay_ac_b 0 1g" 0>
  <SpiceModel ModelU11 1 1385 1882 -15 20 0 0 "Bu1 reg 0 V={max(0,min(12,v(relay_raw)-2))}" 0 "Ru1 reg relay_12v 0.15" 0 "Ru1q relay_raw 0 3k" 0>
  <Port P1 1 90 2150 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 2150 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 2150 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <Port P4 1 1020 2150 -35 5 0 0 "4" 1 "analog" 0 "v" 0 "" 0>
</Components>
<Wires>
  <105 190 220 190 "od_coil_low" 107 165 0 "">
  <280 190 395 190 "" 282 165 0 "">
  <755 190 870 190 "pab_coil_low" 757 165 0 "">
  <930 190 1045 190 "pab_return" 932 165 0 "">
  <1405 190 1520 190 "od_return" 1407 165 0 "">
  <1580 190 1695 190 "" 1582 165 0 "">
  <105 435 220 435 "pab_return" 107 410 0 "">
  <280 435 395 435 "" 282 410 0 "">
  <755 435 870 435 "relay_raw" 757 410 0 "">
  <930 435 1045 435 "" 932 410 0 "">
  <1405 435 1520 435 "relay_12v" 1407 410 0 "">
  <1580 435 1695 435 "" 1582 410 0 "">
  <105 1415 220 1415 "relay_12v" 107 1390 0 "">
  <280 1415 395 1415 "od_led_feed" 282 1390 0 "">
  <755 1415 870 1415 "relay_12v" 757 1390 0 "">
  <930 1415 1045 1415 "pab_led_feed" 932 1390 0 "">
  <1405 1415 1520 1415 "relay_12v" 1407 1390 0 "">
  <1580 1415 1695 1415 "panel_led_a" 1582 1390 0 "">
  <90 2150 210 2150 "mains_sw_line" 125 2125 0 "">
  <400 2150 520 2150 "od_coil_low" 435 2125 0 "">
  <710 2150 830 2150 "pab_coil_low" 745 2125 0 "">
  <1020 2150 1140 2150 "relay_12v" 1055 2125 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 50 20 22 #244158 0 "Relays and footswitch">
  <Text 50 62 11 #244158 0 "Matching node labels connect electrically. Double-click a value or model block to edit.">
  <Text 70 620 13 #244158 0 "D3  1N4007">
  <Text 75 717 9 #244158 0 "A=relay_ac_b   K=relay_raw">
  <Text 720 620 13 #244158 0 "D4  1N4007">
  <Text 725 717 9 #244158 0 "A=relay_ac_a   K=relay_raw">
  <Text 1370 620 13 #244158 0 "D5  1N4007">
  <Text 1375 717 9 #244158 0 "A=0   K=relay_ac_b">
  <Text 70 865 13 #244158 0 "D6  1N4007">
  <Text 75 962 9 #244158 0 "A=0   K=relay_ac_a">
  <Text 720 865 13 #244158 0 "J7  Switchcraft A5F, 5-pin XLR">
  <Text 725 962 9 #244158 0 "3=0   5=od_led_feed   4=od_return   1=pab_led_feed   2=pab_return">
  <Text 1370 865 13 #244158 0 "J8  Switchcraft, 5-pin XLR">
  <Text 1375 962 9 #244158 0 "3=0   5=od_led_feed   4=od_return   1=pab_led_feed   2=pab_return">
  <Text 70 1110 13 #244158 0 "LED1  Panel LED">
  <Text 75 1207 9 #244158 0 "K=0   A=panel_led_a">
  <Text 720 1110 13 #244158 0 "LED2  Red">
  <Text 725 1207 9 #244158 0 "A=od_led_feed   K=od_return">
  <Text 1370 1110 13 #244158 0 "LED3  Green">
  <Text 1375 1207 9 #244158 0 "A=pab_led_feed   K=pab_return">
  <Text 70 1600 13 #244158 0 "S4  OD Switch">
  <Text 75 1697 9 #244158 0 "DOWN=0   C=od_coil_low   UP=od_return">
  <Text 720 1600 13 #244158 0 "S5  PAB Switch">
  <Text 725 1697 9 #244158 0 "C=pab_coil_low   UP=pab_return">
  <Text 1370 1600 13 #244158 0 "S6  OD Foot Switch">
  <Text 1375 1697 9 #244158 0 "C=0   UP=od_return">
  <Text 70 1845 13 #244158 0 "S7  PAB Foot Switch">
  <Text 75 1942 9 #244158 0 "C=0   UP=pab_return">
  <Text 720 1845 13 #244158 0 "T2  12VAC PT">
  <Text 725 1942 9 #244158 0 "BLK_U=0   BLK_L=mains_sw_line   RED_U=relay_ac_a   RED_L=relay_ac_b">
  <Text 1370 1845 13 #244158 0 "U1  LM7812">
  <Text 1375 1942 9 #244158 0 "2=0   3=relay_12v   1=relay_raw">
  <Text 50 2080 15 #244158 0 "Sheet connections">
</Paintings>
