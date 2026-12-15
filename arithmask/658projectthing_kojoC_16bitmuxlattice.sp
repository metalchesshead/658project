*Custom Compiler Version Y-2026.03-SP2
*Mon Dec 14 17:50:13 2026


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
.subckt inverter gnd_1 inv_in inv_out vdd
m0 inv_out inv_in gnd_1 gnd_1 n12 w=0.23u l=0.13u nf=1 m=1
m1 inv_out inv_in vdd vdd p12 w=0.46u l=0.13u nf=1 m=1
.ends inverter

********************************************************************************
* Library          : 658projectthing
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
xi180 gnd_1 net502 net374 vdd inverter
xi179 gnd_1 net503 net370 vdd inverter
xi178 gnd_1 net504 net378 vdd inverter
xi177 gnd_1 net505 net495 vdd inverter
xi214 gnd_1 dirsel net496 vdd inverter_1
xi232 dirsel sel0 gnd_1 vdd net502 xorreal
xi231 dirsel sel1 gnd_1 vdd net503 xorreal
xi107 dirsel sel2 gnd_1 vdd net504 xorreal
xi215 dirsel sel3 gnd_1 vdd net505 xorreal
.ends kojoc_16bitmuxlattice


