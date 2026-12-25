// 1U power panel for a Mean Well LRS-200-12 or LRS-350-12 supply. Set part to choose what to export.
part="panel"; psu_len=215;psu_w=115;psu_h=30;psu_clr=.4; panel_w=254;panel_h=43.66;panel_t=3;
rack_hole_x=236.525/2;rack_hole_dy=15.875; iec_x=-26;iec_cut_w=27.65;iec_cut_h=31.4;pitch=36;insert_d=3.75;insert_len=10;boss_d=8.5;bclr=.3;
ks_x=[for(i=[0:2])-58.85-i*18.7]; ks_w=14.7;ks_open_h=19.3;ks_ch=1;ks_lip=1.5;ks_pocket=1.35;ks_depth=9.75;ks_rear_t=1.5;ks_rear_h=16.4;ks_ow=ks_w+3;ks_oh=ks_open_h+2*ks_pocket+3;ks_shift=-(ks_rear_h/2-ks_open_h/2);
txr=110;wall_t=2.5;floor_t=3;floor_y0=.5;gap=9;fil=4;bend=17;endw=3;stop_h=4;slotm=10;slotd=15;tie_w=6;tie_g=1.6;lid_t=2.4;lid_o=18;boss=8;
$fn=48;eps=.01; iw=psu_w+2*psu_clr;tw=iw+2*wall_t;tx0=txr-tw;ft=floor_y0+floor_t;ptop=ft+psu_h;wtop=ptop-.5;z0=-panel_t-gap;z1=z0-psu_len;ze=z1-bend-endw;tl=-panel_t-ze;pcy=panel_h/2;ix0=tx0+wall_t;ix1=txr-wall_t;
module ksraw(){ob=-ks_open_h/2;rt=ob+ks_rear_h;difference(){translate([-ks_ow/2,-ks_oh/2,-ks_depth])cube([ks_ow,ks_oh,ks_depth]);
 hull(){translate([-ks_w/2,ob-ks_ch,-eps])cube([ks_w,ks_open_h+2*ks_ch,2*eps]);translate([-ks_w/2,ob,-ks_ch])cube([ks_w,ks_open_h,eps]);}
 translate([-ks_w/2,ob,-ks_lip-eps])cube([ks_w,ks_open_h,ks_lip+2*eps]);translate([-ks_w/2,ob-ks_pocket,-(ks_depth-ks_rear_t)])cube([ks_w,ks_open_h+2*ks_pocket,ks_depth-ks_rear_t-ks_lip]);
 hull(){translate([-ks_w/2,ob,-(ks_depth-ks_rear_t)-eps])cube([ks_w,ks_rear_h+1,eps]);translate([-ks_w/2,ob,-(ks_depth-ks_rear_t)-1])cube([ks_w,ks_rear_h,eps]);}
 translate([-ks_w/2,ob,-ks_depth-1])cube([ks_w,ks_rear_h,ks_rear_t+1]);}}
module ks(){translate([0,ks_shift,-ks_depth])mirror([0,0,1])ksraw();}
module bosses(){bl=insert_len+1.5;for(s=[-1,1])translate([iec_x+s*pitch/2,pcy,0])difference(){translate([0,0,-bl])cylinder(d=boss_d,h=bl-eps);translate([-s*pitch/2-(iec_cut_w/2+bclr),-iec_cut_h/2-5,-bl-1])cube([iec_cut_w+2*bclr,iec_cut_h+10,bl+2]);}}
module front(){difference(){translate([-panel_w/2,0,-panel_t])linear_extrude(panel_t)offset(1)offset(-1)square([panel_w,panel_h]);
 for(sx=[-1,1],sy=[-1,1])translate([sx*rack_hole_x,pcy+sy*rack_hole_dy,-panel_t-1])linear_extrude(panel_t+2)hull(){translate([-1.5,0])circle(d=6.5);translate([1.5,0])circle(d=6.5);}
 translate([iec_x-iec_cut_w/2,pcy-iec_cut_h/2,-panel_t-1])cube([iec_cut_w,iec_cut_h,panel_t+2]);
 for(x=ks_x)translate([x-ks_ow/2,pcy+ks_shift-ks_oh/2,-panel_t-1])cube([ks_ow,ks_oh,panel_t+2]);}
 for(x=ks_x)translate([x,pcy,0])ks();bosses();}
module tray(){difference(){union(){translate([tx0,floor_y0,ze])cube([tw,floor_t,tl+eps]);for(x=[tx0,ix1])translate([x,floor_y0,ze])cube([wall_t,wtop-floor_y0,tl+eps]);
 translate([tx0,floor_y0,ze])cube([tw,wtop-floor_y0,endw]);
 translate([ix0,ft,-panel_t])rotate([0,90,0])linear_extrude(iw)polygon([[0,0],[0,fil],[fil,0]]);
 for(s=[0,1])translate([s==0?ix0:ix1,ft,-panel_t])rotate([-90,0,0])linear_extrude(psu_h-2)polygon([[0,0],[(s==0?1:-1)*fil,0],[0,fil]]);
 translate([tx0,ptop+.2,-panel_t-10])cube([tw,3,10+eps]);for(x=[tx0,ix1])translate([x,wtop-eps,-panel_t-10])cube([wall_t,ptop+.2-wtop+2*eps,10+eps]);
 for(x=[ix0,ix1-8])translate([x,ft-eps,z1-3])cube([8,stop_h,3]);for(x=[ix0,ix1-boss])translate([x,ft-eps,ze+endw-eps])cube([boss,psu_h+eps,boss]);}
 for(x=[ix0+boss/2,ix1-boss/2])translate([x,ptop-14,ze+endw+boss/2])rotate([-90,0,0])cylinder(d=2.6,h=15);
 for(zf=[32.5,182.5],s=[0,1])translate([s==0?tx0:txr,ft+12.5,z0-zf])rotate([0,(s==0?1:-1)*90,0]){translate([0,0,-1])cylinder(d=4.5,h=wall_t+2);translate([0,0,-eps])cylinder(d1=8.6,d2=4.5,h=2.05);translate([0,0,-1])cylinder(d=8.6,h=1);}
 translate([ix0+slotm,wtop-slotd,ze-1])cube([iw-2*slotm,slotd+5,endw+2]);
 for(f=[.3,.7])translate([tx0-1,floor_y0-eps,z0-f*psu_len-tie_w/2])cube([tw+2,tie_g,tie_w]);
 for(i=[0:floor((psu_len-20)/9)-1]){zc=z0-10-i*9-4.5;if(min(abs(zc-(z0-.3*psu_len)),abs(zc-(z0-.7*psu_len)))>=tie_w)translate([ix0+10,floor_y0-1,zc-2])cube([iw-20,floor_t+2,4]);}}}
module lid(){zf=z1+lid_o;difference(){union(){translate([tx0,ptop,ze])cube([tw,lid_t,zf-ze]);translate([ix0+slotm+.4,ptop-3,ze+endw+.3])cube([iw-2*slotm-.8,3+eps,2]);}
 a=ze+endw+boss+2;for(i=[0:floor((zf-3-a)/5)-1])translate([ix0+4,ptop-1,a+i*5])cube([iw-8,lid_t+2,2.5]);
 for(x=[ix0+boss/2,ix1-boss/2])translate([x,ptop-1,ze+endw+boss/2])rotate([-90,0,0]){cylinder(d=3.4,h=lid_t+2);translate([0,0,1+lid_t-1.6])cylinder(d1=3.4,d2=6.4,h=1.6+eps);}}}
// rack axes: x right as seen from its own front, y into the rack from the rail face, z up from the U
module rk(){translate([0,-panel_t,.395])multmatrix([[1,0,0,0],[0,0,-1,0],[0,1,0,0]])children();}
if(part=="panel")rk()difference(){union(){front();tray();}for(s=[-1,1])translate([iec_x+s*pitch/2,pcy,-insert_len-.5])cylinder(d=insert_d,h=insert_len+1);}
if(part=="lid")rk()lid();
if(part=="psu")rk()translate([ix0+psu_clr,ft,z1])cube([psu_w,psu_h,psu_len]);
