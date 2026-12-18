*Custom Compiler Version Y-2026.03-SP2
*Mon Dec 14 08:43:22 2026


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
* Cell             : masklogic
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt masklogic gnd_1 m0 m1 m2 clk dirsel in3 vdd x0 x1 x2 x3 y0 y1 y2 y3
xi33 net105 net106 clk gnd_1 vdd net97 domand
xi32 gnd_1 net37 clk gnd_1 vdd net110 domand
xi19 in3 net74 net100 gnd_1 net70 net79 domand
xi18 in3 net68 net100 gnd_1 vdd net91 domand
xi17 in3 net62 net100 gnd_1 vdd net85 domand
xi94 net54 net14 clk gnd_1 vdd net80 domand
xi73 m2 net37 clk gnd_1 vdd net23 domand
xi96 net51 net18 clk gnd_1 vdd net92 domand
xi95 net47 net16 clk gnd_1 vdd net86 domand
xi75 m1 net37 clk gnd_1 vdd net25 domand
xi76 m0 net37 clk gnd_1 net29 net27 domand
xi37 gnd_1 x3 net107 vdd inverter
xi36 gnd_1 net107 net105 vdd inverter
xi34 net108 net101 net106 vdd inverter
xi14 gnd_1 x2 net55 vdd inverter
xi13 gnd_1 net55 net54 vdd inverter
xi10 gnd_1 x0 net52 vdd inverter
xi9 gnd_1 net52 net51 vdd inverter
xi7 gnd_1 x1 net49 vdd inverter
xi5 gnd_1 net49 net47 vdd inverter
xi74 net39 dirsel net37 net38 inverter
xi97 gnd_1 net74 net14 vdd inverter
xi99 gnd_1 net62 net16 vdd inverter
xi101 gnd_1 net68 net18 vdd inverter
xi39 in3 net97 net90 gnd_1 vdd y3 domor
xi35 net110 net111 clk gnd_1 vdd net101 domor
xi25 net91 net92 net90 gnd_1 vdd y0 domor
xi24 net85 net86 net90 gnd_1 vdd y1 domor
xi23 net79 net80 net90 gnd_1 vdd y2 domor
xi87 net27 net28 clk gnd_1 vdd net68 domor
xi86 net25 net26 clk gnd_1 vdd net62 domor
xi85 net23 net24 clk gnd_1 vdd net74 domor
.ends masklogic


