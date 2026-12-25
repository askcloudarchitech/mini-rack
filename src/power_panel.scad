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
module front0(){difference(){translate([-panel_w/2,0,-panel_t])linear_extrude(panel_t)offset(1)offset(-1)square([panel_w,panel_h]);
 for(sx=[-1,1],sy=[-1,1])translate([sx*rack_hole_x,pcy+sy*rack_hole_dy,-panel_t-1])linear_extrude(panel_t+2)hull(){translate([-1.5,0])circle(d=6.5);translate([1.5,0])circle(d=6.5);}
 translate([iec_x-iec_cut_w/2,pcy-iec_cut_h/2,-panel_t-1])cube([iec_cut_w,iec_cut_h,panel_t+2]);
 for(x=ks_x)translate([x-ks_ow/2+.02,pcy+ks_shift-ks_oh/2+.02,-panel_t-1])cube([ks_ow-.04,ks_oh-.04,panel_t+2]);}
 for(x=ks_x)translate([x,pcy,0])ks();bosses();}

// ---- v2: covered inlet, covered mains channel, split cable exits, cord clamp, fuse shelf ----
// rack axes: x right seen from its own front, y into the rack, z up
zf=3.895; zb=.895; zt=33.895; tpl=2.4;       // floor top, floor bottom, wall top, cover thickness
TL=-10.8; TR=110; IL=-8.3; IR=107.5;         // tray outer / inner sides
pe=224;                                      // terminal end of the supply
s0=241; s1=243; r1=254; ye=256.5;            // separator, mains channel, end wall
gx=-33.3; gi=-31;                            // mains trough, outer and inner face
bx0=-51; bxi=-48.7; bye=74.3; bz=41.2;       // inlet box
zd=16.5; cy=248.5; cz=10;                    // divider underside, cord axis
shx=-108; shy=260.5;
dc=[35,50,65];
module B(x0,x1,y0,y1,z0,z1){translate([x0,y0,z0])cube([x1-x0,y1-y0,z1-z0]);}
module pil(x,y,z0,z1,d=2.6){translate([x,y,z0])cylinder(d=d,h=z1-z0,$fn=24);}
// post whose lower side in the print (toward the panel) slopes at 45 degrees
module post(x0,x1,y0,y1,z0,z1){hull(){B(x0,x1,y0,y1,z0,z1);B(gx-.01,gx,y0-8,y1,z0,z1);}}
P=[[-37.3,90],[-37.3,155],[-37.3,222]]; PR=[103.5,250];
Q=[[-44.7,68],[-55,64],[-54.7,20]];
module panel(){difference(){union(){
  rk()front0();
  B(shx,TR,-eps,ye,zb,zf); B(shx,gx+.1,ye-1,shy,zb,zf);          // floor and shelf
  B(shx,shx+2.5,-eps,shy,zf-.1,zf+7);
  B(TL,IL,-eps,ye,zf-.1,zt); B(IR,TR,-eps,ye,zf-.1,zt);         // tray sides
  B(TL,IL,-eps,bye,zt-.1,bz);                                      // inlet box
  B(bx0,bxi,-eps,bye,zf-.1,bz); B(bx0,gi,bye-2.3,bye,zf-.1,bz);
  B(gx,gi,bye-1,ye,zf-.1,zt);                                      // mains trough
  B(gx,TR,r1,ye,zf-.1,zt);                                         // end wall
  B(34,65,s0,s1,zf-.1,zd);                                         // separator
  B(IL,IR,r1-1.5,r1+.1,zd-2,zd);                                   // ledges for the divider
  B(TL,TR,-eps,10,33.895+.2,33.895+3.2); for(x=[TL,IR])B(x,x+2.5,-eps,10,zt-.1,34.2);
  for(x=[IL,IR-8])B(x,x+8,pe,pe+3,zf-.1,zf+4);                     // stops behind the supply
  for(p=P)post(p[0]-4,gx+.1,p[1]-4,p[1]+4,zf-.1,zt);
  B(PR[0]-4,IR+.1,PR[1]-4,r1+.1,zf-.1,zt);
  B(bxi-.1,-40.7,64,bye-1,zf-.1,bz);
  hull(){B(-59,bx0+.1,60,68,zf-.1,bz);B(bx0,bx0+.1,52,68,zf-.1,bz);}
  hull(){B(-58.7,bx0+.1,16,24,36,bz);B(bx0,bx0+.1,8,24,36,bz);}
  // cord clamp seat
  hull(){B(gx-17,gx-3,cy-12,cy+12,zf-.1,9.6);B(gx-17,gx-3,cy-18,cy+12,zf-.1,zf);}
 }
  for(s=[-1,1])translate([-26+s*18,insert_len-2.5+.0,.395+pcy])rotate([90,0,0])cylinder(d=insert_d,h=insert_len+1.5);
  // supply screws: two on the right, one on the left through the trough
  for(y=[41.5,191.5])translate([TR,y,zf+12.5])rotate([0,-90,0]){translate([0,0,-1])cylinder(d=4.5,h=5);translate([0,0,-eps])cylinder(d1=8.6,d2=4.5,h=2.05);}
  translate([TL,191.5,zf+12.5])rotate([0,90,0]){translate([0,0,-1])cylinder(d=4.5,h=5);translate([0,0,-eps])cylinder(d1=8.6,d2=4.5,h=2.05);}
  translate([gx-1,191.5,zf+12.5])rotate([0,90,0])cylinder(d=7,h=5);
  // mains passes from the trough into the channel, under the divider only
  B(TL-1,IL+1,s1,r1,zf,zd-2.2);
  // divider sits in the side walls' height; 12 V slots above it
  for(x=dc)B(x-4,x+4,r1-1,ye+1,19,zt+1);
  for(x=[-2:6:26],k=[0])B(x,x+3,r1-1,ye+1,20.5,31); for(x=[72:6:97])B(x,x+3,r1-1,ye+1,20.5,31);
  B(gx-1,gi+1,cy-4.4,cy+4.4,cz-4.4,zt+1);                          // cord slot
  translate([gx-20,cy,cz])rotate([0,90,0])cylinder(d=8.4,h=18);
  for(s=[-1,1])pil(gx-10,cy+s*8.5,1.6,12);
  for(p=P)pil(p[0],p[1],zt-14,zt+1); pil(PR[0],PR[1],zt-14,zt+1);
  pil(Q[0][0],Q[0][1],bz-14,bz+1); pil(Q[1][0],Q[1][1],bz-14,bz+1); pil(Q[2][0],Q[2][1],35,bz+1);
  // cooling under the supply, and slots for the fuse block or straps
  for(i=[0:21]){y=18+i*9; B(2,97,y,y+4,0,zf+1);}
  for(i=[0:11],x=[-101,-71]){y=84+i*12; hull(){pil(x,y,0,zf+1,4.5);pil(x+24,y,0,zf+1,4.5);}}
}}
module scr(x,y,z){pil(x,y,z-1,z+tpl+1,3.4); translate([x,y,z+tpl-1.6])cylinder(d1=3.4,d2=6.4,h=1.61,$fn=32);}
module tlid(){difference(){union(){
  B(gx,TR,206,ye,zt,zt+tpl); B(gx,TL,bye+.4,206.1,zt,zt+tpl); B(gi+.3,TL-.2,69,bye+1,zt,zt+tpl);
  for(p=P)B(p[0]-4,gx+.1,p[1]-4,p[1]+4,zt,zt+tpl);
  for(x=dc)B(x-3.7,x+3.7,r1+.2,ye,27,zt+.1);
  B(gx,gi-.1,cy-4.1,cy+4.1,cz+4.4,zt+.1);
  for(x=[22,78])B(x,x+6,s1+2,s1+5,zd+2.2,zt+.1);
 }
  for(p=P)scr(p[0],p[1],zt); scr(PR[0],PR[1],zt);
  for(i=[0:5]){y=209+i*5; B(IL+5,IR-6,y,y+2.5,zt-1,zt+4);}
}}
module icov(){difference(){union(){
  B(bx0,IL,.4,bye,bz,bz+tpl); B(-59,bx0+.1,60,68,bz,bz+tpl); B(-58.7,bx0+.1,16,24,bz,bz+tpl);
  B(gi+.3,TL-.3,bye-2.3,bye,zt+tpl+.2,bz+.1);
 } for(q=Q)scr(q[0],q[1],bz);
 for(i=[0:6])B(-38,-16,14+i*6,16.5+i*6,bz-1,bz+4);
}}
module divider(){difference(){B(IL+.25,IR-.25,s0,r1-.25,zd,zd+2);B(PR[0]-4.3,IR,PR[1]-4.3,r1,zd-1,zd+3);}}
module bar(){difference(){B(gx-16,gx-4,cy-12,cy+12,11.3,17.3);translate([gx-20,cy,9.4])rotate([0,90,0])cylinder(d=8.4,h=18,$fn=48);for(s=[-1,1])pil(gx-10,cy+s*8.5,10,18,3.4);}}
if(part=="panel")panel(); if(part=="tlid")tlid(); if(part=="icov")icov(); if(part=="divider")divider(); if(part=="bar")bar();
module rk(){translate([0,-panel_t,.395])multmatrix([[1,0,0,0],[0,0,-1,0],[0,1,0,0]])children();}
