*Custom Compiler Version Y-2026.03-SP2
*Sat Dec 12 14:58:02 2026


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


