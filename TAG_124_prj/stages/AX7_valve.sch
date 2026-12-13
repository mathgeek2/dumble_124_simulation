<Qucs Schematic 26.2.0>
<Properties>
  <View=0,0,1580,500,0.75,0,0>
  <Grid=5,5,1>
  <DataSet=AX7_valve.dat>
  <DataDisplay=AX7_valve.dpl>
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
  <Text -110 -93 11 #244158 0 "AX7">
  <Line -145 -45 25 0 #34506a 1 1>
  <.PortSym -145 -45 1 0>
  <Text -112 -54 8 #244158 0 "plate">
  <Line -145 0 25 0 #34506a 1 1>
  <.PortSym -145 0 2 0>
  <Text -112 -9 8 #244158 0 "grid">
  <Line 120 -45 25 0 #34506a 1 1>
  <.PortSym 145 -45 3 180>
  <Text 12 -54 8 #244158 0 "cathode">
</Symbol>
<Components>
  <Port P1 1 90 120 -35 5 0 0 "1" 1 "analog" 0 "v" 0 "" 0>
  <Port P2 1 400 120 -35 5 0 0 "2" 1 "analog" 0 "v" 0 "" 0>
  <Port P3 1 710 120 -35 5 0 0 "3" 1 "analog" 0 "v" 0 "" 0>
  <SpiceModel Device 1 80 270 -15 20 0 0 "Xval plate grid cathode AX7" 0>
</Components>
<Wires>
  <90 120 210 120 "plate" 125 95 0 "">
  <400 120 520 120 "grid" 435 95 0 "">
  <710 120 830 120 "cathode" 745 95 0 "">
</Wires>
<Diagrams>

</Diagrams>
<Paintings>
  <Text 40 20 18 #244158 0 "AX7 electrode model">
</Paintings>
