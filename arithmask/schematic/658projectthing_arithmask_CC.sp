*Custom Compiler Version Y-2026.03-SP2
*Sun Dec 13 11:54:41 2026


********************************************************************************
* Library          : 658projectthing
* Cell             : domAnd
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domand a b clk gnd_1 vdd y
m8 y net7 gnd_1 gnd_1 n12 w=0.12u l=0.1u nf=1.0 m=1
m2 net3 a gnd_1 gnd_1 n12 w=0.63u l=0.1u nf=1.0 m=1
m0 net7 b net3 net3 n12 w=0.63u l=0.1u nf=1.0 m=1
m7 y net7 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m1 net7 clk vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
.ends domand

********************************************************************************
* Library          : 658projectthing
* Cell             : DomOR
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domor a b clk gnd_1 vdd y
m12 y net30 gnd_1 net28 n12 w=0.21u l=0.1u nf=1.0 m=1
m2 net30 a gnd_1 net10 n12 w=0.21u l=0.1u nf=1.0 m=1
m1 net30 b gnd_1 net6 n12 w=0.21u l=0.1u nf=1.0 m=1
m11 y net30 vdd net24 p12 w=0.42u l=0.1u nf=1.0 m=1
m3 net30 clk vdd net14 p12 w=0.21u l=0.1u nf=1.0 m=1
.ends domor

********************************************************************************
* Library          : 658projectthing
* Cell             : thermometer
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt thermometer m1 m3 s1 s2 clk gnd_1 vdd
xi0 s1 s2 clk gnd_1 vdd m1 domand
xi1 s2 s1 clk gnd_1 vdd m3 domor
.ends thermometer

********************************************************************************
* Library          : 658projectthing
* Cell             : staticor
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt staticor a b gnd_1 vdd y
m16 net42 a gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m17 net42 b gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m25 y net42 gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m14 net23 a vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m15 net42 b net23 net23 p12 w=0.42u l=0.1u nf=1.0 m=1
m24 y net42 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
.ends staticor

********************************************************************************
* Library          : 658projectthing
* Cell             : inverter
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt inverter gnd_1 inv_in inv_out vdd
m0 inv_out inv_in gnd_1 gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m1 inv_out inv_in vdd vdd p12 w=0.46u l=0.13u nf=1 m=1
.ends inverter

********************************************************************************
* Library          : 658projectthing
* Cell             : realAnd
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt realand a b gnd_1 vdd y
m0 net1 b net2 net2 n12 w=0.63u l=0.1u nf=1.0 m=1
m2 net2 a gnd_1 gnd_1 n12 w=0.63u l=0.1u nf=1.0 m=1
m8 y net1 gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m3 net1 b vdd net4 p12 w=0.21u l=0.1u nf=1 m=1
m1 net1 a vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
m7 y net1 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
.ends realand

********************************************************************************
* Library          : 658projectthing
* Cell             : arithmask
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt arithmask gnd_1 vdd
xi12 net42 net44 net122 net97 net113 gnd_1 vdd thermometer
v3 net97 gnd_1 dc=0 pulse ( 0 1 5n 0.1n 0.1n 5n 10n )
v8 net122 gnd_1 dc=0 pulse ( 0 1 5n 0.1n 0.1n 10n 20n )
v2 vdd gnd_1 dc=1
xi43 net91 net124 net115 net114 net113 staticor
xi49 gnd_1 net122 net125 vdd inverter
xi47 gnd_1 net119 net120 vdd inverter
xi46 gnd_1 net120 net123 vdd inverter
xi45 gnd_1 net121 net119 vdd inverter
xi44 gnd_1 net122 net121 vdd inverter
xi38 gnd_1 net97 net61 vdd inverter
xi18 gnd_1 net107 net83 vdd inverter
xi17 gnd_1 net83 net94 vdd inverter
xi16 gnd_1 net73 net107 vdd inverter
xi15 gnd_1 net97 net73 vdd inverter
xi48 net123 net125 gnd_1 vdd net124 realand
xi30 net94 net61 gnd_1 vdd net91 realand
.ends arithmask


