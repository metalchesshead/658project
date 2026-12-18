*Custom Compiler Version Y-2026.03-SP2
*Sat Dec 12 15:38:00 2026


********************************************************************************
* Library          : 658projectthing
* Cell             : domAnd
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domand a b gnd_1 vdd y
m8 y net7 gnd_1 gnd_1 n12 w=0.12u l=0.1u nf=1.0 m=1
m2 net3 a gnd_1 gnd_1 n12 w=0.63u l=0.1u nf=1.0 m=1
m0 net7 b net3 net3 n12 w=0.63u l=0.1u nf=1.0 m=1
m7 y net7 net18 net18 p12 w=0.46u l=0.1u nf=1.0 m=1
m1 net7 a vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
.ends domand

********************************************************************************
* Library          : 658projectthing
* Cell             : DomOR
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domor a b gnd_1 vdd y
m12 y net30 gnd_1 net28 n12 w=0.21u l=0.1u nf=1.0 m=1
m2 net30 a gnd_1 net10 n12 w=0.21u l=0.1u nf=1.0 m=1
m1 net30 b gnd_1 net6 n12 w=0.21u l=0.1u nf=1.0 m=1
m11 y net30 vdd net24 p12 w=0.42u l=0.1u nf=1.0 m=1
m3 net32 a vdd net14 p12 w=0.84u l=0.1u nf=1.0 m=1
m9 net30 b net32 net20 p12 w=0.84u l=0.1u nf=1.0 m=1
.ends domor

********************************************************************************
* Library          : 658projectthing
* Cell             : thermometer
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt thermometer m1 m3 s1 s2 gnd_1 vdd
xi0 s2 s1 gnd_1 vdd m1 domand
xi1 s2 s1 gnd_1 vdd m3 domor
.ends thermometer


