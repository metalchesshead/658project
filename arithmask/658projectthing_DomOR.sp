*Custom Compiler Version Y-2026.03-SP2
*Sat Dec 12 14:40:41 2026


********************************************************************************
* Library          : 658projectthing
* Cell             : DomOR
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domor a b y gnd_1 vdd
m12 y net30 gnd_1 net28 n12 w=0.21u l=0.1u nf=1.0 m=1
m2 net18 a gnd_1 net10 n12 w=0.21u l=0.1u nf=1.0 m=1
m1 net18 b gnd_1 net6 n12 w=0.21u l=0.1u nf=1.0 m=1
m11 y net30 vdd net24 p12 w=0.42u l=0.1u nf=1.0 m=1
m3 net30 a vdd net14 p12 w=0.84u l=0.1u nf=1.0 m=1
m9 net18 a net30 net20 p12 w=0.84u l=0.1u nf=1.0 m=1
.ends domor


