*Custom Compiler Version Y-2026.03-SP2
*Mon Dec 14 17:10:17 2026
*Custom Compiler Version Y-2026.03-SP2
*Thu Dec 10 16:42:02 2026

*.inc doublemuxtest.SPF

.option search='/afs/cad/linux/synopsys/PDKs/SAED90nm_PDK_10222017/SAED_PDK_90'
.option search='/afs/cad/linux/synopsys/PDKs/SAED90nm_PDK_10222017/hspice'
.option search='/afs/cad.njit.edu/linux/synopsys/PDKs/SAED90nm_PDK_10222017'


.option PARHIER = LOCAL
.option PORT_VOLTAGE_SCALE_TO_2X = 1
.option RUNLVL = 3
.option S_ELEM_CACHE_DIR = "/afs/cad.njit.edu/u/e/p/epk6/.synopsys_custom/sparam_dir"
.option PVA_OUTPUT_DIR = "/afs/cad.njit.edu/u/e/p/epk6/.synopsys_custom/pva_dir"

.option WDF=1
.temp 25
*.lib 'hspice/SAED90nm.lib' cap
.lib 'hspice/SAED90nm.lib' TT_12

.global gnd!

v_gnd gnd! 0 dc=0
v_gnd1 gnd_1 0 dc=0


********************************************************************************
* Library          : 658projectthing
* Cell             : dom4And
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt dom4and a b c d clk gnd_1 vdd y
m15 net31 d gnd_1 gnd_1 n12 w=0.84u l=0.1u nf=1.0 m=1
m13 net27 c net31 net31 n12 w=0.84u l=0.1u nf=1.0 m=1
m8 y net7 gnd_1 gnd_1 n12 w=0.12u l=0.1u nf=1.0 m=1
m2 net3 b net27 net27 n12 w=0.84u l=0.1u nf=1.0 m=1
m0 net7 a net3 net3 n12 w=0.84u l=0.1u nf=1.0 m=1
m7 y net7 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m1 net7 clk vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
.ends dom4and

********************************************************************************
* Library          : 658projectthing
* Cell             : DomOR
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domor a b clk gnd_1 vdd y
m12 y net30 gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m2 net30 a gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m1 net30 b gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m11 y net30 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m3 net30 clk vdd vdd p12 w=0.21u l=0.1u nf=1.0 m=1
.ends domor

********************************************************************************
* Library          : 658projectthing
* Cell             : dom3And
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt dom3and a b c clk gnd_1 vdd y
m13 net27 c gnd_1 gnd_1 n12 w=0.63u l=0.1u nf=1.0 m=1
m8 y net7 gnd_1 gnd_1 n12 w=0.12u l=0.1u nf=1.0 m=1
m2 net3 b net27 net27 n12 w=0.63u l=0.1u nf=1.0 m=1
m0 net7 a net3 net3 n12 w=0.63u l=0.1u nf=1.0 m=1
m7 y net7 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m1 net7 clk vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
.ends dom3and

********************************************************************************
* Library          : 658projectthing
* Cell             : domAnd
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt domand a b clk gnd_1 vdd y
m8 y net7 gnd_1 gnd_1 n12 w=0.12u l=0.1u nf=1.0 m=1
m2 net3 a gnd_1 gnd_1 n12 w=0.42u l=0.1u nf=1.0 m=1
m0 net7 b net3 net3 n12 w=0.42u l=0.1u nf=1.0 m=1
m7 y net7 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m1 net7 clk vdd vdd p12 w=0.21u l=0.1u nf=1 m=1
.ends domand

********************************************************************************
* Library          : 658projectthing
* Cell             : Dom3OR
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt dom3or a b c clk gnd_1 vdd y
m12 y net30 gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m2 net30 b gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m1 net30 c gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m15 net30 a gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1.0 m=1
m11 y net30 vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m3 net30 clk vdd vdd p12 w=0.21u l=0.1u nf=1.0 m=1
.ends dom3or

********************************************************************************
* Library          : 658projectthing
* Cell             : thermometer
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt thermometer m1 m3 m4 m5 m6 m7 m9 m10 m11 m12 m13 m14 m15 s0 s1 s2 s3 clk
+  gnd vdd
xi19 s0 s1 s2 s3 clk gnd vdd m1 dom4and
xi49 net228 m12 net226 gnd vdd m15 domor
xi48 m12 s1 net226 gnd vdd m14 domor
xi47 net216 m12 net226 gnd vdd m13 domor
xi44 s3 net193 clk gnd vdd m10 domor
xi43 net186 s3 clk gnd vdd m9 domor
xi40 m4 net162 clk gnd vdd m6 domor
xi39 net177 m4 clk gnd vdd m5 domor
xi33 s1 s0 clk gnd vdd net228 domor
xi35 m1 net181 clk gnd vdd m3 domor
xi34 s2 s3 net226 gnd vdd m12 domor
xi28 s0 s1 s2 clk gnd vdd net186 dom3and
xi22 s0 s1 s3 clk gnd vdd net177 dom3and
xi21 s0 s2 s3 clk gnd vdd net181 dom3and
xi20 s3 s2 s1 clk gnd vdd m1 dom3and
xi46 s0 s2 clk gnd vdd net204 domand
xi31 s1 s0 clk gnd vdd net216 domand
xi29 s2 s1 clk gnd vdd net193 domand
xi25 s0 s3 clk gnd vdd net182 domand
xi24 s3 s1 clk gnd vdd net162 domand
xi23 s3 s2 clk gnd vdd m4 domand
xi45 s3 net204 net193 net226 gnd vdd m11 dom3or
xi42 m4 net182 net162 clk gnd vdd m7 dom3or
.ends thermometer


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
* Cell             : masklogic
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt masklogic gnd_1 m0 m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 clk
+ dirsel in15 vdd x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2
+  y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15
xi369 in15 net228 clk gnd_1 vdd net219 domand
xi363 net233 net234 net232 gnd_1 vdd net220 domand
xi362 m3 net258 clk gnd_1 vdd net247 domand
xi358 in15 net229 clk gnd_1 vdd net221 domand
xi357 in15 net231 clk gnd_1 vdd net225 domand
xi356 in15 net230 clk gnd_1 vdd net223 domand
xi342 net235 net236 net232 gnd_1 vdd net222 domand
xi341 m2 net258 clk gnd_1 vdd net249 domand
xi340 net239 net240 net232 gnd_1 vdd net226 domand
xi339 net237 net238 net232 gnd_1 vdd net224 domand
xi338 net293 net258 clk gnd_1 vdd net251 domand
xi337 m0 net258 clk gnd_1 net256 net253 domand
xi336 m14 dirsel clk gnd_1 vdd net254 domand
xi335 m13 dirsel clk gnd_1 vdd net252 domand
xi334 m12 dirsel clk gnd_1 vdd net250 domand
xi333 m11 dirsel clk gnd_1 vdd net255 domand
xi269 in15 net184 clk gnd_1 vdd net175 domand
xi263 net189 net190 net232 gnd_1 vdd net176 domand
xi262 m7 net258 clk gnd_1 vdd net203 domand
xi258 in15 net185 clk gnd_1 vdd net177 domand
xi257 in15 net187 clk gnd_1 vdd net181 domand
xi256 in15 net186 clk gnd_1 vdd net179 domand
xi242 net191 net192 net232 gnd_1 vdd net178 domand
xi241 m6 net258 clk gnd_1 vdd net205 domand
xi240 net195 net196 net232 gnd_1 vdd net182 domand
xi239 net193 net194 net232 gnd_1 vdd net180 domand
xi238 m5 net258 clk gnd_1 vdd net207 domand
xi237 m4 net258 clk gnd_1 net212 net209 domand
xi236 m10 dirsel clk gnd_1 vdd net210 domand
xi235 m9 dirsel clk gnd_1 vdd net208 domand
xi234 m8 dirsel clk gnd_1 vdd net206 domand
xi233 m7 dirsel clk gnd_1 vdd net211 domand
xi230 in15 net152 clk gnd_1 vdd net171 domand
xi155 net139 net140 net232 gnd_1 vdd net129 domand
xi154 m11 net258 clk gnd_1 vdd net153 domand
xi150 in15 net136 clk gnd_1 vdd net130 domand
xi149 in15 net138 clk gnd_1 vdd net134 domand
xi148 in15 net137 clk gnd_1 vdd net132 domand
xi134 net141 net142 net232 gnd_1 vdd net131 domand
xi133 m10 net258 clk gnd_1 vdd net155 domand
xi132 net145 net146 net232 gnd_1 vdd net135 domand
xi131 net143 net144 net232 gnd_1 vdd net133 domand
xi130 m9 net258 clk gnd_1 vdd net157 domand
xi129 m8 net258 clk gnd_1 net162 net159 domand
xi128 m6 dirsel clk gnd_1 vdd net160 domand
xi127 m5 dirsel clk gnd_1 vdd net158 domand
xi126 net164 dirsel clk gnd_1 vdd net156 domand
xi125 m3 dirsel clk gnd_1 vdd net161 domand
xi111 m2 dirsel clk gnd_1 vdd net121 domand
xi108 m1 dirsel clk gnd_1 vdd net119 domand
xi105 net124 dirsel clk gnd_1 vdd net117 domand
xi98 gnd_1 dirsel clk gnd_1 vdd net115 domand
xi33 net105 net106 clk gnd_1 vdd net97 domand
xi32 gnd_1 net258 clk gnd_1 vdd net110 domand
xi19 in15 net74 clk gnd_1 vdd net79 domand
xi18 in15 net68 clk gnd_1 vdd net91 domand
xi17 in15 net62 clk gnd_1 vdd net85 domand
xi94 net54 net14 clk gnd_1 vdd net80 domand
xi73 m14 net258 clk gnd_1 vdd net23 domand
xi96 net51 net18 clk gnd_1 vdd net92 domand
xi95 net47 net16 clk gnd_1 vdd net86 domand
xi75 m13 net258 clk gnd_1 vdd net25 domand
xi76 m12 net258 clk gnd_1 net29 net27 domand
xi367 gnd_1 x3 net241 vdd inverter
xi366 gnd_1 net241 net233 vdd inverter
xi364 net245 net228 net234 vdd inverter
xi355 gnd_1 x2 net242 vdd inverter
xi354 gnd_1 net242 net235 vdd inverter
xi353 gnd_1 x0 net244 vdd inverter
xi352 gnd_1 net244 net239 vdd inverter
xi351 gnd_1 x1 net243 vdd inverter
xi350 gnd_1 net243 net237 vdd inverter
xi345 gnd_1 net229 net236 vdd inverter
xi344 gnd_1 net230 net238 vdd inverter
xi343 gnd_1 net231 net240 vdd inverter
xi267 gnd_1 x7 net197 vdd inverter
xi266 gnd_1 net197 net189 vdd inverter
xi264 net201 net184 net190 vdd inverter
xi255 gnd_1 x6 net198 vdd inverter
xi254 gnd_1 net198 net191 vdd inverter
xi253 gnd_1 x4 net200 vdd inverter
xi252 gnd_1 net200 net195 vdd inverter
xi251 gnd_1 x5 net199 vdd inverter
xi250 gnd_1 net199 net193 vdd inverter
xi245 gnd_1 net185 net192 vdd inverter
xi244 gnd_1 net186 net194 vdd inverter
xi243 gnd_1 net187 net196 vdd inverter
xi159 gnd_1 x11 net147 vdd inverter
xi158 gnd_1 net147 net139 vdd inverter
xi156 net151 net152 net140 vdd inverter
xi147 gnd_1 x10 net148 vdd inverter
xi146 gnd_1 net148 net141 vdd inverter
xi145 gnd_1 x8 net150 vdd inverter
xi144 gnd_1 net150 net145 vdd inverter
xi143 gnd_1 x9 net149 vdd inverter
xi142 gnd_1 net149 net143 vdd inverter
xi137 gnd_1 net136 net142 vdd inverter
xi136 gnd_1 net137 net144 vdd inverter
xi135 gnd_1 net138 net146 vdd inverter
xi37 gnd_1 x15 net107 vdd inverter
xi36 gnd_1 net107 net105 vdd inverter
xi34 net108 net101 net106 vdd inverter
xi14 gnd_1 x14 net55 vdd inverter
xi13 gnd_1 net55 net54 vdd inverter
xi10 gnd_1 x12 net52 vdd inverter
xi9 gnd_1 net52 net51 vdd inverter
xi7 gnd_1 x13 net49 vdd inverter
xi5 gnd_1 net49 net47 vdd inverter
xi74 gnd_1 dirsel net258 vdd inverter
xi97 gnd_1 net74 net14 vdd inverter
xi99 gnd_1 net62 net16 vdd inverter
xi101 gnd_1 net68 net18 vdd inverter
xi368 net219 net220 clk gnd_1 vdd y3 domor
xi365 net247 net248 clk gnd_1 vdd net228 domor
xi361 net225 net226 clk gnd_1 vdd y0 domor
xi360 net223 net224 clk gnd_1 vdd y1 domor
xi359 net221 net222 clk gnd_1 vdd y2 domor
xi348 net253 net254 clk gnd_1 vdd net231 domor
xi347 net251 net252 clk gnd_1 vdd net230 domor
xi346 net249 net250 clk gnd_1 vdd net229 domor
xi268 net175 net176 clk gnd_1 vdd y7 domor
xi265 net203 net204 clk gnd_1 vdd net184 domor
xi261 net181 net182 clk gnd_1 vdd y4 domor
xi260 net179 net180 clk gnd_1 vdd y5 domor
xi259 net177 net178 clk gnd_1 vdd y6 domor
xi248 net209 net210 clk gnd_1 vdd net187 domor
xi247 net207 net208 clk gnd_1 vdd net186 domor
xi246 net205 net206 clk gnd_1 vdd net185 domor
xi160 net171 net129 clk gnd_1 vdd y11 domor
xi157 net153 net154 clk gnd_1 vdd net152 domor
xi153 net134 net135 clk gnd_1 vdd y8 domor
xi152 net132 net133 clk gnd_1 vdd y9 domor
xi151 net130 net131 clk gnd_1 vdd y10 domor
xi140 net159 net160 clk gnd_1 vdd net138 domor
xi139 net157 net158 clk gnd_1 vdd net137 domor
xi138 net155 net156 clk gnd_1 vdd net136 domor
xi39 in15 net97 clk gnd_1 vdd y15 domor
xi35 net110 net111 clk gnd_1 vdd net101 domor
xi25 net91 net92 clk gnd_1 vdd y12 domor
xi24 net85 net86 clk gnd_1 vdd y13 domor
xi23 net79 net80 clk gnd_1 vdd y14 domor
xi87 net27 net121 clk gnd_1 vdd net68 domor
xi86 net25 net119 clk gnd_1 vdd net62 domor
xi85 net23 net117 clk gnd_1 vdd net74 domor
.ends masklogic


********************************************************************************
* Library          : test2
* Cell             : cel1
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt cel1 gnd_1 vdd sel seli x1 x2 y
m10 x2 sel y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m0 x1 seli y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m3 y sel x1 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
m11 y seli x2 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
.ends cel1

********************************************************************************
* Library          : test2
* Cell             : cel2
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt cel2 gnd_1 vdd sel seli x1 x2 y
m0 x2 sel y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m10 x1 seli y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m11 y sel x1 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
m3 y seli x2 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
.ends cel2

********************************************************************************
* Library          : test2
* Cell             : inverter
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt inverter_1 gnd_1 inv_in inv_out vdd
m0 inv_out inv_in gnd_1 gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m1 inv_out inv_in vdd vdd p12 w=0.46u l=0.13u nf=1 m=1
.ends inverter_1

********************************************************************************
* Library          : 658projectthing
* Cell             : xorReal
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt xorreal a b gnd_1 vdd y
m10 net26 b vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m2 net24 net26 y vdd p12 w=0.21u l=0.1u nf=1 m=1
m6 net24 a vdd vdd p12 w=0.42u l=0.1u nf=1.0 m=1
m0 a b y vdd p12 w=0.21u l=0.1u nf=1 m=1
m11 net26 b gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m7 net24 a gnd_1 gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m3 net24 b y gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
m1 a net26 y gnd_1 n12 w=0.21u l=0.1u nf=1 m=1
.ends xorreal

********************************************************************************
* Library          : 658projectthing
* Cell             : kojoC_16bitmuxlattice
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt kojoc_16bitmuxlattice dirsel gnd_1 in0 in1 in2 in3 in4 in5 in6 in7 in8
+ in9 in10 in11 in12 in13 in14 in15 sel0 sel1 sel2 sel3 vdd y0 y1 y2 y3 y4 y5 y6
+  y7 y8 y9 y10 y11 y12 y13 y14 y15
xi203 gnd_1 vdd net448 net496 in6 in5 net395 cel1
xi205 gnd_1 vdd net444 net496 in8 in7 net393 cel1
xi207 gnd_1 vdd net440 net496 in10 in9 net391 cel1
xi197 gnd_1 vdd dirsel net496 in0 in15 net387 cel1
xi209 gnd_1 vdd net436 net496 in12 in11 net389 cel1
xi199 gnd_1 vdd net456 net496 in2 in1 net385 cel1
xi211 gnd_1 vdd net432 net496 in14 in13 net381 cel1
xi201 gnd_1 vdd net452 net496 in4 in3 net383 cel1
xi104 gnd_1 vdd net502 net374 net331 net330 y14 cel1
xi102 gnd_1 vdd net503 net370 net328 net314 net331 cel1
xi100 gnd_1 vdd net504 net378 net299 net311 net328 cel1
xi98 gnd_1 vdd net505 net495 net381 net395 net299 cel1
xi96 gnd_1 vdd net502 net374 net333 net332 y12 cel1
xi94 gnd_1 vdd net503 net370 net326 net328 net333 cel1
xi92 gnd_1 vdd net504 net378 net350 net313 net326 cel1
xi90 gnd_1 vdd net505 net495 net389 net383 net350 cel1
xi88 gnd_1 vdd net502 net374 net334 net346 y10 cel1
xi86 gnd_1 vdd net503 net370 net324 net326 net334 cel1
xi84 gnd_1 vdd net504 net378 net352 net299 net324 cel1
xi82 gnd_1 vdd net505 net495 net391 net385 net352 cel1
xi80 gnd_1 vdd net502 net374 net361 net335 y8 cel1
xi78 gnd_1 vdd net503 net370 net322 net324 net361 cel1
xi76 gnd_1 vdd net504 net378 net359 net350 net322 cel1
xi74 gnd_1 vdd net505 net313 net393 net387 net359 cel1
xi56 gnd_1 vdd net502 net374 net338 net337 y6 cel1
xi54 gnd_1 vdd net503 net370 net320 net322 net338 cel1
xi52 gnd_1 vdd net504 net378 net356 net352 net320 cel1
xi50 gnd_1 vdd net505 net495 net395 net381 net356 cel1
xi48 gnd_1 vdd net502 net374 net340 net339 y4 cel1
xi46 gnd_1 vdd net503 net370 net318 net320 net340 cel1
xi44 gnd_1 vdd net504 net378 net309 net359 net318 cel1
xi42 gnd_1 vdd net505 net495 net383 net389 net309 cel1
xi32 gnd_1 vdd net502 net374 net342 net341 y2 cel1
xi30 gnd_1 vdd net503 net370 net316 net318 net342 cel1
xi28 gnd_1 vdd net504 net378 net311 net356 net316 cel1
xi26 gnd_1 vdd net505 net495 net385 net391 net311 cel1
xi20 gnd_1 vdd net502 net374 net344 net343 y0 cel1
xi18 gnd_1 vdd net503 net370 net314 net316 net344 cel1
xi14 gnd_1 vdd net504 net378 net313 net309 net314 cel1
xi9 gnd_1 vdd net505 net495 net387 net393 net313 cel1
xi204 gnd_1 vdd net444 net496 in7 in6 net394 cel2
xi206 gnd_1 vdd net440 net496 in9 in8 net392 cel2
xi208 gnd_1 vdd net436 net496 in11 in10 net390 cel2
xi198 gnd_1 vdd net456 net496 in1 in0 net386 cel2
xi210 gnd_1 vdd net432 net496 in13 in12 net388 cel2
xi200 gnd_1 vdd net452 net496 in3 in2 net384 cel2
xi212 gnd_1 vdd dirsel net496 in15 in14 net380 cel2
xi202 gnd_1 vdd net448 net496 in5 in4 net382 cel2
xi105 gnd_1 vdd net502 net374 net330 net344 y15 cel2
xi103 gnd_1 vdd net503 net370 net329 net315 net330 cel2
xi101 gnd_1 vdd net504 net378 net298 net310 net329 cel2
xi99 gnd_1 vdd net505 net495 net380 net394 net298 cel2
xi97 gnd_1 vdd net502 net374 net332 net331 y13 cel2
xi95 gnd_1 vdd net503 net370 net327 net329 net332 cel2
xi93 gnd_1 vdd net504 net378 net349 net312 net327 cel2
xi91 gnd_1 vdd net505 net495 net388 net382 net349 cel2
xi89 gnd_1 vdd net502 net374 net346 net333 y11 cel2
xi87 gnd_1 vdd net503 net370 net325 net327 net346 cel2
xi85 gnd_1 vdd net504 net378 net351 net298 net325 cel2
xi83 gnd_1 vdd net505 net495 net390 net384 net351 cel2
xi81 gnd_1 vdd net502 net374 net335 net334 y9 cel2
xi79 gnd_1 vdd net503 net370 net323 net325 net335 cel2
xi77 gnd_1 vdd net504 net378 net353 net349 net323 cel2
xi75 gnd_1 vdd net505 net313 net392 net386 net353 cel2
xi57 gnd_1 vdd net502 net374 net337 net361 y7 cel2
xi55 gnd_1 vdd net503 net370 net321 net323 net337 cel2
xi53 gnd_1 vdd net504 net378 net360 net351 net321 cel2
xi51 gnd_1 vdd net505 net495 net394 net380 net360 cel2
xi49 gnd_1 vdd net502 net374 net339 net338 y5 cel2
xi47 gnd_1 vdd net503 net370 net319 net321 net339 cel2
xi45 gnd_1 vdd net504 net378 net357 net353 net319 cel2
xi43 gnd_1 vdd net505 net495 net382 net388 net357 cel2
xi33 gnd_1 vdd net502 net374 net341 net340 y3 cel2
xi31 gnd_1 vdd net503 net370 net317 net319 net341 cel2
xi29 gnd_1 vdd net504 net378 net310 net360 net317 cel2
xi27 gnd_1 vdd net505 net495 net384 net390 net310 cel2
xi21 gnd_1 vdd net502 net374 net343 net342 y1 cel2
xi19 gnd_1 vdd net503 net370 net315 net317 net343 cel2
xi15 gnd_1 vdd net504 net378 net312 net357 net315 cel2
xi8 gnd_1 vdd net505 net495 net386 net392 net312 cel2
xi180 gnd_1 net502 net374 vdd inverter_1
xi179 gnd_1 net503 net370 vdd inverter_1
xi178 gnd_1 net504 net378 vdd inverter_1
xi177 gnd_1 net505 net495 vdd inverter_1
xi214 gnd_1 dirsel net496 vdd inverter
xi232 dirsel sel0 gnd_1 vdd net502 xorreal
xi231 dirsel sel1 gnd_1 vdd net503 xorreal
xi107 dirsel sel2 gnd_1 vdd net504 xorreal
xi215 dirsel sel3 gnd_1 vdd net505 xorreal
.ends kojoc_16bitmuxlattice


********************************************************************************
* Library          : 658projectthing
* Cell             : cel1
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt cel1_1 gnd_1 vdd sel seli x1 x2 y
m10 x2 sel y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m0 x1 seli y gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m3 y sel x1 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
m11 y seli x2 vdd p12 w=0.92u l=0.13u nf=1.0 m=1
.ends cel1_1

********************************************************************************
* Library          : 658projectthing
* Cell             : inverterWide
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt inverterwide gnd_1 inv_in inv_out vdd
m0 inv_out inv_in gnd_1 gnd_1 n12 w=0.33u l=0.67u nf=1.0 m=1
m1 inv_out inv_in vdd vdd p12 w=0.67u l=0.67u nf=1 m=1
.ends inverterwide

********************************************************************************
* Library          : 658projectthing
* Cell             : clockthingy
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt clockthingy gnd_1 in3 s1 s2 vdd y
xi41 gnd_1 vdd net48 net46 net50 vdd net22 cel1_1
xi65 gnd_1 vdd net22 net1 net15 vdd net40 cel1_1
xi42 gnd_1 net48 net46 vdd inverter
xi15 gnd_1 net40 y vdd inverter
xi66 gnd_1 net22 net1 vdd inverter
xi21 net44 in3 gnd_1 vdd net45 xorreal
xi64 net21 s2 gnd_1 vdd net50 xorreal
xi63 net13 s1 gnd_1 vdd net15 xorreal
xi20 gnd_1 net43 net44 vdd inverterwide
xi19 gnd_1 in3 net42 vdd inverterwide
xi18 gnd_1 net42 net48 vdd inverterwide
xi17 gnd_1 net48 net43 vdd inverterwide
xi11 gnd_1 net18 net21 vdd inverterwide
xi12 gnd_1 s2 net19 vdd inverterwide
xi13 gnd_1 net19 net17 vdd inverterwide
xi14 gnd_1 net17 net18 vdd inverterwide
xi9 gnd_1 net7 net11 vdd inverterwide
xi8 gnd_1 net12 net7 vdd inverterwide
xi7 gnd_1 s1 net12 vdd inverterwide
xi10 gnd_1 net11 net13 vdd inverterwide
.ends clockthingy

********************************************************************************
* Library          : 658projectthing
* Cell             : arithmask
* View             : schematic
* View Search List : hspice hspiceD cmos.sch cmos_sch schematic veriloga
* View Stop List   : hspice hspiceD veriloga
********************************************************************************
.subckt arithmask gnd_1 s0 vdd
xi12 net335 net334 net329 net333 net328 net332 net321 net317 net320 net308
+ net319 net306 net318 s0 gnd_1 gnd_1 gnd_1 net208 gnd_1 vdd thermometer
v118 s0 gnd_1 dc=0 pulse ( 0 1 5n 0.1n 0.1n 10n 20n )
v116 net420 gnd_1 dc=0 pulse ( 0 1 5n 0.1n 0.1n 3n 5n )
v2 vdd gnd_1 dc=1
xi103 gnd_1 gnd_1 net335 net331 net334 net329 net333 net328 net332 gnd_1 net321
+ net317 net320 net308 net319 net306 net208 gnd_1 net420 vdd net391 net390
+ net389 net388 net387 net386 net385 net384 net383 net382 net381 net380 net379
+ net378 net418 net355 net371 net370 net369 net368 net367 net366 net365 net364
+ net363 net362 net361 net360 net359 net358 net357 net356 masklogic
xi120 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1 gnd_1
+ gnd_1 gnd_1 gnd_1 gnd_1 net420 net420 s0 gnd_1 gnd_1 gnd_1 vdd net391 net390
+ net389 net388 net387 net386 net385 net384 net383 net382 net381 net380 net379
+ net378 net418 net376 kojoc_16bitmuxlattice
xi67 gnd_1 net420 s0 gnd_1 vdd net208 clockthingy
.ends arithmask




x_tb gnd_1 s0 vdd arithmask

.tran 10n 100n start=0
.PRINT TRAN P(x_tb.xi103) POWER
.PRINT TRAN P(x_tb.xi120) POWER
.PRINT TRAN P(x_tb.xi67) POWER
.PRINT TRAN P(x_tb.xi12) POWER
