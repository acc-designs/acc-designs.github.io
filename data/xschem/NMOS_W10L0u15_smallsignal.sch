v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 660 -520 1460 -120 {flags=graph
y1=4e-09
y2=0.0053
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.6993803e-08
x2=1.249552
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
unitx=1
logx=0
logy=0
sim_type=dc
hilight_wave=-1
mode=Line
dataset=18
color=4
node="gm; @m.xm1.msky130_fd_pr__nfet_01v8_lvt[gm]"
}
B 2 660 -940 1460 -540 {flags=graph
y1=9.3
y2=16
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.6993803e-08
x2=1.249552
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="gain; @m.xm1.msky130_fd_pr__nfet_01v8_lvt[gm] @m.xm1.msky130_fd_pr__nfet_01v8_lvt[gds] /"
color=4
dataset=18
unitx=1
logx=0
logy=0
}
N 470 -200 470 -170 {lab=GND}
N 370 -190 370 -170 {lab=GND}
N 370 -260 370 -250 {lab=G}
N 370 -270 430 -270 {lab=G}
N 470 -240 470 -200 {lab=GND}
N 370 -270 370 -260 {lab=G}
N 600 -240 600 -220 {lab=GND}
N 600 -320 600 -300 {lab=D}
N 470 -320 600 -320 {lab=D}
N 470 -320 470 -300 {lab=D}
C {title.sym} 160 -40 0 0 {name=l1 author="Amin Chegeni"}
C {gnd.sym} 470 -170 0 0 {name=l2 lab=GND}
C {vsource.sym} 370 -220 0 0 {name=V1 value=0 savecurrent=false}
C {gnd.sym} 370 -170 0 0 {name=l3 lab=GND}
C {vsource.sym} 600 -270 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} 600 -220 0 0 {name=l4 lab=GND}
C {devices/code.sym} 130 -250 0 0 {corner=tt
name="Corner @corner"
only_toplevel=true
format="tcleval( @value )"
value="

.lib $::SKYWATER_MODELS/sky130.lib.spice.red @corner

"
spice_ignore=false}
C {code.sym} 130 -430 0 0 {name=spice only_toplevel=false value="

.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[gm]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[gds]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[vth]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[vdsat]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[cgg]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[cgso]
.save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[cgdo]
 

.control
save all
save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[vgsteff]
save @m.xm1.msky130_fd_pr__nfet_01v8_lvt[id]

dc v1 0 1.8 0.01 v2 0 1.8 0.1
write @schname\\\\.raw


*quit 0
.endc


"}
C {sky130_fd_pr/nfet3_01v8_lvt.sym} 450 -270 0 0 {name=M1
W=10
L=0.15
body=GND
nf=1
mult=1
ad="'int((@nf + 1)/2) * @W / @nf * 0.29'" 
pd="'2*int((@nf + 1)/2) * (@W / @nf + 0.29)'"
as="'int((@nf + 2)/2) * @W / @nf * 0.29'" 
ps="'2*int((@nf + 2)/2) * (@W / @nf + 0.29)'"
nrd="'0.29 / @W '" nrs="'0.29 / @W '"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {lab_wire.sym} 390 -270 0 0 {name=p1 sig_type=std_logic lab=G}
C {lab_wire.sym} 520 -320 0 0 {name=p2 sig_type=std_logic lab=D}
C {devices/launcher.sym} 720 -80 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw dc
"
}
C {sky130_fd_pr/annotate_fet_params.sym} 460 -500 0 0 {name=annot1 ref=M1}
