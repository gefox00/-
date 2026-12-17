/* SPDX-License-Identifier: MPL-2.0
   This Source Code Form is subject to the terms of the Mozilla Public
   License, v. 2.0. If a copy of the MPL was not distributed with this
   file, You can obtain one at https://mozilla.org/MPL/2.0/.
*/

/* PillMag alpha 0.6 candidate / mechanism test only. mm. Trial shutterless mag-frame guides and retention; physical fit unverified.
   Export: eject_unit, mag_frame_top, mag_frame_bottom, tray, fit_grid, plate, assembly, section.
   Legacy part names pip_case, cartridge_top and cartridge_bottom remain accepted.
   Case uses print coordinates (button face on bed); assembly uses same coordinates.
*/
part="assembly"; // [assembly,section,eject_unit,mag_frame_top,mag_frame_bottom,tray,fit_grid,plate]
cols=2; rows=7;
pitch_x=25; pitch_y=13;
sheet_x=49; sheet_y=99; sheet_t=0.25;
sheet_r=10; // approximate measured corner radius
offset_x=0; offset_y=-2.5; // +Y is upper sheet end; provisional centering from margins
pocket_x=14; pocket_y=7; pocket_h=5.5;
pocket_r=3.4; // planar approximation; measured R6 exceeds half of 7 mm width
slide_gap=0.30; button_gap=0.35; // per side
wall=2; guide_t=1.6;
flange_top=7.35; flange_bottom=8.55;
catch_start=9.55; catch_end=11.55; cage_end=11.75;
foil_z=17.55; // 5.8 mm loading clearance from cage to foil
pusher_x=12.5; pusher_y=5.8; pusher_r=1.5; pusher_fillet=1.0;
// stop is on the 45 degree lower retaining ramp, not on the drug
cavity=[pitch_x-wall,pitch_y-wall];
flange=cavity-[2,2];
guide=[pitch_x-5.5,pitch_y-5.5];
shaft=guide-[2*button_gap,2*button_gap];
exit_hole=[pitch_x-6,pitch_y-5];
stop_down=catch_start-flange_bottom+(catch_end-catch_start)*min([(cavity[0]-flange[0])/(cavity[0]-exit_hole[0]),(cavity[1]-flange[1])/(cavity[1]-exit_hole[1])]);
// Positive overtravel is measured beyond the nominal foil plane at the lower stop.
// Trial +1.0 mm replaces the Alpha 0.4 shortfall of 0.45 mm; adjust only after mock tests.
pusher_overtravel=1.0;
pusher_tip=foil_z+pusher_overtravel-stop_down;
// top face contact of upper guide with sloped flange; nominal square-side calculation
flare_h=max([(flange[0]-shaft[0])/2,(flange[1]-shaft[1])/2]);
stop_up=min([flange_top-flare_h+flare_h*(guide[0]-shaft[0])/(flange[0]-shaft[0]),flange_top-flare_h+flare_h*(guide[1]-shaft[1])/(flange[1]-shaft[1])])-guide_t;
cart_w=sheet_x+5.2; cart_l=sheet_y+4.4;
cart_top_t=1.6; // dome-side main grid
slide_t=1.2; slide_bevel=.8; slide_clear=.30; slide_zclear=.15;
cart_top_z=foil_z-sheet_t-cart_top_t;
cart_bevel=.9; // 45 degree bevel on the outward face of each long edge
cart_rail_gap=slide_gap; // unchanged guide clearance
mag_guide_land=3; // extra bearing width on EACH side, inward in X
mag_guide_bottom_setback=3; // foil-side guide starts farther in along +Y
mag_guide_leadin=1.5; // taper new bearing land at insertion end
mag_guide_pocket_clear=.4; // avoid masking the outermost ejection aperture
foil_recess=1.8; // slide grid outer face; nominal 0.6 mm clearance beneath foil
cart_bottom_z=foil_z+foil_recess;
case_w=cart_w+2*slide_gap+2*wall;
// No separate shutter: the reversible tray front skirt is the hard stop.
// Keep nominal mag frame, cell and rear-stop coordinates fixed.
case_front=-cart_l/2-slide_gap;
case_rear=cart_l/2+slide_gap+wall;
case_l=case_rear-case_front;
case_center_y=(case_front+case_rear)/2;
case_h=cart_bottom_z+1.35;
// Wall-integrated semicircular rail with symmetric 45 degree tangent feet.
rail_r=1.5; rail_z=3.2;
tray_clear=0.20; tray_depth=7; tray_wall=1.8; tray_floor=1.6;
detent_enabled=true; // trial reversible ball detent; disable for plain-fit comparison
detent_r=1; detent_interference=.25; detent_y=case_rear-8;
rail_half=case_w/2;
// Side detent for temporary mag-frame retention when tray is absent.
// Spherical protrusion on eject unit; broad shallow teardrop recess on the
// main mag frame. Long tail faces +Y: de-engagement when pulling toward -Y.
mag_detent_enabled=true;
mag_detent_r=.9;
mag_detent_interference=.20;
mag_detent_clear=.15; // radial clearance at the seated position
mag_detent_recess_y=2.0; // broad rounded head, longitudinal semi-axis
mag_detent_recess_z=1.10; // head vertical semi-axis
mag_detent_ramp=4.0; // distance from seated center toward rear (+Y)
mag_detent_tail_r=.6; // tangent tail, vanishing at the outside wall
mag_detent_from_rear=10;
mag_detent_local_z=1.45;
mag_detent_x=cart_w/2+mag_detent_r-mag_detent_interference;
mag_detent_y=cart_l/2-mag_detent_from_rear;
mag_detent_z=cart_top_z+mag_detent_local_z;
mag_front_clear=-cart_l/2-(case_front-tray_clear);
mag_rear_clear=case_rear-wall-cart_l/2;
// Tray carries the pressing reaction, not the cartridge. Rib tops stop just
// short of the foil-side grid in the unloaded position. No rib for one column.
tray_support_enabled=true;
tray_support_w=3.2; // narrow contact land protruding into body relief
tray_support_web=2.8;
tray_support_root_r=2.2;
tray_support_root_t=.8;
tray_support_head_w=5.2;
tray_support_head_t=.6;
tray_support_gap=.15;
tray_support_clear=.30;
support_reach=case_h-cart_bottom_z-tray_support_gap;
support_relief_depth=support_reach+tray_support_clear;
support_root_w=tray_support_web+2*tray_support_root_r;
eps=.02; $fn=28;
// Symmetric about the case center so both tray orientations use the same ribs.
function support_x(i)=(i-(cols-2)/2)*pitch_x;
module support_positions(sign=1){
 if(tray_support_enabled && cols>1)
  for(i=[0:cols-2])translate([sign*support_x(i),0,0])children();
}
module rr(s,r=0.6){offset(r=r) square([s[0]-2*r,s[1]-2*r],center=true);}
module slab(s,z,h,r=.6){translate([0,0,z]) linear_extrude(h) rr(s,r);}
module taper(a,b,z,h,r=.6){hull(){slab(a,z,eps,r);slab(b,z+h-eps,eps,r);}}
module cells(){for(i=[0:cols-1],j=[0:rows-1])translate([(i-(cols-1)/2)*pitch_x+offset_x,(j-(rows-1)/2)*pitch_y+offset_y,0])children();}
// Extrusion along Y, cross section in X/Z; y0 to y1
module rail(poly,y0,y1){translate([0,y1,0])rotate([90,0,0])linear_extrude(y1-y0)polygon(poly);}
module side_pair(){children();mirror([1,0,0])children();}
// The 45 degree feet remove the unsupported underside of a pure half circle.
function half_rail(r,x,z)=concat(
 [[x-eps,z-sqrt(2)*r]],
 [for(a=[-45:5:45])[x+r*cos(a),z+r*sin(a)]],
 [[x-eps,z+sqrt(2)*r]]);
module round_male(z,y0,y1){rail(half_rail(rail_r,rail_half,z),y0,y1);}
module round_socket(z,y0,y1){rail(half_rail(rail_r+tray_clear,rail_half,z),y0,y1);}
module detent_ball(z,clear=0){
 translate([rail_half+rail_r+tray_clear+detent_interference-detent_r,detent_y,z])
 sphere(r=detent_r+clear);
}
module mag_detent_bumps(){
 if(mag_detent_enabled)side_pair()
  translate([mag_detent_x,mag_detent_y,mag_detent_z])sphere(r=mag_detent_r);
}
module mag_detent_recesses(){
 if(mag_detent_enabled)side_pair()hull(){
  // Flattened ellipsoid: retain the original 0.35 mm maximum depth.
  translate([mag_detent_x,mag_detent_y,mag_detent_local_z])
   scale([mag_detent_r+mag_detent_clear,mag_detent_recess_y,mag_detent_recess_z])
    sphere(r=1);
  // Tangential fade at the side face; smooth axial ramp, no square-ended notch.
  translate([cart_w/2+mag_detent_tail_r+eps,mag_detent_y+mag_detent_ramp,mag_detent_local_z])
   sphere(r=mag_detent_tail_r);
 }
}
module validate(){
 assert(cols>=1 && rows>=1 && sheet_x>= (cols-1)*pitch_x+pocket_x+2*abs(offset_x) && sheet_y>=(rows-1)*pitch_y+pocket_y+2*abs(offset_y));
 assert(sheet_r>0 && 2*sheet_r<min([sheet_x,sheet_y]));
 assert(pocket_r>0 && 2*pocket_r<pocket_y);
 assert(foil_recess-slide_t>slide_zclear && slide_bevel<slide_t);
 assert(abs(stop_up-5)<.05 && abs(stop_down-2)<.05,"Current PIP profile targets measured 5 mm up / 2 mm down");
 assert(cart_top_z>cage_end && foil_z-pocket_h>cage_end+0.2,"Dome will hit cage during side loading");
 assert(pusher_tip-stop_up<foil_z-pocket_h-0.3,"Insufficient retraction");
 if(tray_support_enabled && cols>1){
  assert(support_reach>0 && tray_support_gap>=0 && support_relief_depth<guide_t,
    "Rib relief must remain shallower than upper guide");
  assert(tray_support_w+2*tray_support_clear+2*abs(offset_x)<pitch_x-max([flange[0],pocket_x+3.2]),
    "Support rib must fit between button flanges and foil-side grid openings");
  assert(tray_support_head_w+2*abs(offset_x)<pitch_x-shaft[0],
    "Upper flange must fit between fully recovered buttons");
  assert(tray_support_web<=tray_support_w && tray_support_w<tray_support_head_w &&
    tray_support_root_r>0 && tray_support_root_t>0 && tray_support_head_t>0 &&
    tray_depth-tray_support_clear-tray_support_head_t-(tray_support_head_w-tray_support_web)/2
    >tray_support_root_t+tray_support_root_r, "H rib section must have room for fillets");
 }
 assert(shaft[0]>0 && shaft[1]>0 && flange[0]>guide[0] && flange[1]>guide[1]);
 assert(exit_hole[0]>pocket_x && exit_hole[1]>pocket_y && exit_hole[0]<flange[0] && exit_hole[1]<flange[1]);
 assert(pusher_x<exit_hole[0] && pusher_y<exit_hole[1]);
 assert(pusher_fillet>0 && pusher_fillet<pusher_r && 2*pusher_r<min([pusher_x,pusher_y]));
 assert(mag_front_clear>0 && mag_rear_clear>0,"Tray/rear stop require nominal clearance");
 if(mag_detent_enabled){
  assert(mag_detent_r>0 && mag_detent_interference>0 && mag_detent_interference<mag_detent_r &&
    mag_detent_clear>0 && mag_detent_x-mag_detent_r < case_w/2-wall &&
    mag_detent_x+mag_detent_r<case_w/2, "Mag detent must be joined to the side wall");
  assert(cart_w/2-mag_detent_interference-mag_detent_clear >
    max([sheet_x/2+.25,panel_w/2+slide_clear])+.6,
    "Keep detent recess outside the sheet seat / sliding grid slot");
  assert(mag_detent_recess_y>=mag_detent_r+mag_detent_clear &&
    mag_detent_recess_z>=mag_detent_r+mag_detent_clear &&
    mag_detent_ramp>mag_detent_recess_y && mag_detent_tail_r>0 &&
    mag_detent_local_z>cart_bevel && mag_detent_local_z<cart_total-cart_bevel &&
    mag_detent_from_rear>mag_detent_ramp+mag_detent_tail_r+1 &&
    mag_detent_from_rear<cart_l-mag_detent_recess_y-1,
    "Teardrop detent must land on the straight solid side");
 }
 assert(cart_bevel>0 && cart_bevel<min([cart_top_t,foil_recess]));
 assert(cart_rail_gap>=0 && cart_rail_gap+cart_bevel<case_h-cart_bottom_z);
 assert(cart_top_z-cart_bevel-2*cart_rail_gap>cage_end);
 assert(mag_guide_land>=0 && mag_guide_bottom_setback>=0 && mag_guide_leadin>0);
 assert(cart_w/2-cart_bevel-mag_guide_land >
   (cols-1)*pitch_x/2+abs(offset_x)+(pocket_x+3.2)/2+mag_guide_pocket_clear,
   "Guide must stay over the solid frame, outside the foil-side ejection aperture");
 assert(case_front+mag_guide_bottom_setback+mag_guide_leadin<case_rear-wall,
   "Guide entry must be shorter than the available rail");
 children();}
module cage(){difference(){
 translate([0,case_center_y,0])slab([case_w,case_l],0,cage_end,0.8);
 cells(){
 slab(guide,-eps,guide_t+2*eps);
 slab(cavity,guide_t,catch_start-guide_t+eps);
 taper(cavity,exit_hole,catch_start,catch_end-catch_start);
 slab(exit_hole,catch_end-eps,cage_end-catch_end+2*eps);
 }
}}
module key(){union(){
 slab(shaft,0,flange_top-flare_h+eps);
 taper(shaft,flange,flange_top-flare_h,flare_h+eps);
 slab(flange,flange_top-eps,flange_bottom-flange_top+eps);
 slab([pusher_x,pusher_y],flange_bottom-eps,pusher_tip-flange_bottom-pusher_fillet+eps,pusher_r);
 // True quarter-round approximation at tip, leaving a flat pressure face.
 for(a=[0:15:75])hull()for(b=[a,a+15]){
   d=pusher_fillet*(1-cos(b));
   slab([pusher_x-2*d,pusher_y-2*d],
        pusher_tip-pusher_fillet+pusher_fillet*sin(b)-eps,eps,pusher_r-d);
 }
}}
// Guide profiles preserve the Alpha 0.5 bevel interface, with a wider
// flat bearing land over the already-solid mag frame. Only the eject unit changes.
// The upper land gains a 45-degree printed underside; the bottom horizontal
// land is a trial overhang, requiring a slicer/print check (or local support).
function mag_guide_profile(bottom,land)=
 let(xw=case_w/2-wall+eps,
     xl=cart_w/2-cart_bevel,
     dx=xw-xl,
     zt=cart_top_z-cart_rail_gap,
     zb=cart_bottom_z+cart_rail_gap)
 bottom ?
   (land>0 ? [[xw,zb-dx],[xl,zb],[xl-land,zb],[xl-land,case_h],[xw,case_h]]
           : [[xw,zb-dx],[xl,zb],[xw,case_h]]) :
   (land>0 ? [[xw,zt-dx-land],[xl-land,zt],[xl,zt],[xw,zt+dx]]
           : [[xw,zt-dx],[xl,zt],[xw,zt+dx]]);
module mag_guide(bottom=false){
 y0=case_front+(bottom?mag_guide_bottom_setback:0);
 y1=case_rear-wall+eps;
 // Introduce the bearing land gradually in Y; the existing bevel engages first.
 intersection(){
  // Hull alone convexifies the concave mating profile: clip it back to
  // the full permitted section to preserve the bevel and flat-land clearance.
  rail(mag_guide_profile(bottom,mag_guide_land),y0,y0+mag_guide_leadin);
  hull(){
   rail(mag_guide_profile(bottom,0),y0,y0+eps);
   rail(mag_guide_profile(bottom,mag_guide_land),y0+mag_guide_leadin-eps,y0+mag_guide_leadin);
  }
 }
 rail(mag_guide_profile(bottom,mag_guide_land),y0+mag_guide_leadin-eps,y1);
}
module cartridge_guides(){
 side_pair(){
  mag_guide(false);
  mag_guide(true);
 }
}
// Open-ended reliefs let the same ribbed tray slide on both faces. The
// catch-side relief includes the rear stop; it does not cut the cartridge grid.
module support_case_reliefs(){
 support_positions(-1)translate([-tray_support_w/2-tray_support_clear,case_front-eps,-eps])
  cube([tray_support_w+2*tray_support_clear,case_l+2*eps,support_relief_depth+eps]);
 support_positions()translate([-tray_support_w/2-tray_support_clear,case_front-eps,case_h-support_relief_depth])
  cube([tray_support_w+2*tray_support_clear,case_l+2*eps,support_relief_depth+eps]);
}
module case_shell(){difference(){union(){
 cage();
 // outer side walls and rear stop, front open
 side_pair()translate([case_w/2-wall/2,case_center_y,(cage_end+case_h)/2-eps/2])cube([wall,case_l,case_h-cage_end+eps],center=true);
 translate([0,case_rear-wall/2,(cage_end+case_h)/2-eps/2])cube([case_w,wall,case_h-cage_end+eps],center=true);
 // Matching 45 degree trapezoid guides on both long edges.
 // The mag-frame grids retain the original captured profile; guides have staggered entry.
 // Only the frame is contacted, never the sheet or foil.
 cartridge_guides();
 mag_detent_bumps();
 // Round rails; cap-side and catch-side at symmetric Z offsets.
 side_pair()for(z=[rail_z,case_h-rail_z]){
  round_male(z,case_front+.3,case_rear-.3);
  if(detent_enabled)detent_ball(z);
 }
 }
 // No shutter slots. The full front skirt of the tray retains the mag frame.
 support_case_reliefs();
}}
module pip_case(){validate()union(){case_shell();cells()key();}}
// Main frame on dome side; foil-side thin grid slides into two captive long-edge grooves.
// Main exterior remains trapezoidal, captured by the case guide.
cart_total=cart_top_t+sheet_t+foil_recess;
slot_floor=cart_total-slide_t;
panel_w=sheet_x+2;
panel_narrow=panel_w-2*slide_bevel;
slot_y0=-cart_l/2-eps;
slot_y1=cart_l/2-1.4;
panel_y0=-cart_l/2+.2;
panel_y1=slot_y1-.3;
panel_l=panel_y1-panel_y0;
panel_y=(panel_y0+panel_y1)/2;
module cartridge_outer(t){
 union(){
  taper([cart_w-2*cart_bevel,cart_l],[cart_w,cart_l],0,cart_bevel,.7);
  slab([cart_w,cart_l],cart_bevel-eps,t-2*cart_bevel+2*eps,.7);
  taper([cart_w,cart_l],[cart_w-2*cart_bevel,cart_l],t-cart_bevel,cart_bevel,.7);
 }
}
module cartridge_slot(){
 w0=panel_w/2+slide_clear;
 w1=panel_narrow/2+slide_clear;
 rail([[-w0,slot_floor-slide_zclear],[w0,slot_floor-slide_zclear],
 [w1,cart_total],[w1,cart_total+eps],[-w1,cart_total+eps],[-w1,cart_total]],slot_y0,slot_y1);
}
module cartridge_top(){difference(){
 cartridge_outer(cart_total);
 // Rounded sheet seat below the sliding grid; grid runs clear of foil.
 slab([sheet_x+.5,sheet_y+.5],cart_top_t-eps,slot_floor-slide_zclear-cart_top_t+2*eps,sheet_r+.25);
 cartridge_slot();
 mag_detent_recesses();
 cells()slab([pocket_x+.8,pocket_y+.8],-eps,cart_top_t+2*eps,pocket_r+.4);
}}
module cartridge_bottom(){difference(){
 translate([0,panel_y,0])taper([panel_narrow,panel_l],[panel_w,panel_l],0,slide_t,.4);
 cells()taper([pocket_x+3.2,pocket_y+3.2],[pocket_x+1.8,pocket_y+1.8],-eps,slide_t+2*eps,pocket_r+.4);
}}
module fit_grid(){difference(){
 slab([sheet_x,sheet_y],0,.8,sheet_r);
 cells()slab([pocket_x+.4,pocket_y+.4],-eps,.8+2*eps,pocket_r+.2);
}}
// One open short end (+Y). Closed front (-Y) overlaps the loading opening.
// Tray is printed floor-down; rotate around Y (not X) for lower attachment.
tray_inner_w=case_w+2*tray_clear;
tray_w=2*(rail_half+rail_r+tray_clear+tray_wall);
tray_y0=case_front-tray_clear-tray_wall;
tray_y1=case_rear+tray_clear;
tray_l=tray_y1-tray_y0;
tray_face=tray_floor+tray_depth;
tray_groove_z=tray_face+rail_z;
tray_side_h=tray_groove_z+sqrt(2)*(rail_r+tray_clear)+1.0;
module tray_support(){
 // H/I-section: broad foot, concave root fillets, thick web, 45-degree
 // shoulder, broad head and a narrow contact land above the head.
 // The broad head stays below the case face; only the land enters the relief.
 root_z=tray_floor+tray_support_root_t;
 head_z=tray_face-tray_support_clear;
 shoulder_z=head_z-tray_support_head_t-(tray_support_head_w-tray_support_web)/2;
 right=concat(
  [[support_root_w/2,tray_floor-eps],
   [support_root_w/2,root_z]],
  [for(a=[10:10:90])[
   tray_support_web/2+tray_support_root_r*(1-sin(a)),
   root_z+tray_support_root_r*(1-cos(a))]],
  [[tray_support_web/2,shoulder_z],
   [tray_support_head_w/2,head_z-tray_support_head_t],
   [tray_support_head_w/2,head_z],
   [tray_support_w/2,head_z],
   [tray_support_w/2,tray_face+support_reach]]);
 profile=concat(right,[for(i=[len(right)-1:-1:0])[-right[i][0],right[i][1]]]);
 // Tray rotates around Y when moved to catch side. Chamfer its open-end
 // entry so the narrow contact land can slide smoothly through the relief.
 support_positions(-1)intersection(){
  rail(profile,tray_y0,tray_y1);
  hull(){
   translate([-support_root_w/2-eps,tray_y0,tray_floor-2*eps])
    cube([support_root_w+2*eps,tray_l-1.2,tray_face+support_reach-tray_floor+2*eps]);
   translate([-support_root_w/2-eps,tray_y1-eps,tray_floor-2*eps])
    cube([support_root_w+2*eps,eps,tray_face+support_reach-tray_floor-1+2*eps]);
  }
 }
}
module tray(){difference(){union(){
 translate([-tray_w/2,tray_y0,0])cube([tray_w,tray_l,tray_floor]);
 side_pair()translate([tray_inner_w/2,tray_y0,tray_floor-eps])
 cube([(tray_w-tray_inner_w)/2,tray_l,tray_side_h-tray_floor+eps]);
 // Full front skirt shields magazine opening when attached.
 translate([-tray_w/2,tray_y0,0])cube([tray_w,tray_wall,tray_face+case_h]);
 // Low lip at open end retains small contents without blocking case insertion.
 translate([-tray_inner_w/2,tray_y1-.8,tray_floor-eps])cube([tray_inner_w,.8,1.2+eps]);
 tray_support();
 }
 side_pair(){
 round_socket(tray_groove_z,tray_y0-eps,tray_y1+eps);
 if(detent_enabled)detent_ball(tray_groove_z,.15);
 }
}}
module tray_top(){translate([0,0,-tray_face])tray();}
module tray_bottom(){translate([0,0,case_h+tray_face])rotate([0,180,0])tray();}
module cartridge_installed(){
 translate([0,0,cart_bottom_z])mirror([0,0,1])cartridge_bottom();
 translate([0,0,cart_top_z])cartridge_top();
}
module dummy_ptp(){color("silver",.75)slab([sheet_x,sheet_y],foil_z-sheet_t,sheet_t,sheet_r);cells()color("#e4d5a2",.7) taper([pocket_x-1,pocket_y-1],[pocket_x,pocket_y],foil_z-pocket_h,pocket_h-sheet_t,min([pocket_r-.5,(pocket_y-1)/2-.01]));}
module assembly(){color("#627583",.7)case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#9aabb6")cartridge_installed();dummy_ptp();color("#4e6574")tray_bottom();}
module plate(){pip_case();translate([case_w/2+tray_w/2+5,0,0])tray();translate([-case_w/2-cart_w/2-5,0,0])cartridge_bottom();translate([0,case_rear+cart_l/2+5,0])cartridge_top();}
echo(stop_up=stop_up,stop_down=stop_down,stroke=stop_up+stop_down,pusher_tip=pusher_tip,pusher_overtravel=pusher_overtravel,support_reach=support_reach,case=[case_w+2*rail_r,case_l,case_h],mag_front_clear=mag_front_clear,mag_rear_clear=mag_rear_clear,mag_detent_interference=mag_detent_interference,mag_guide_land=mag_guide_land,mag_guide_bottom_setback=mag_guide_bottom_setback);
// Nominal checks; deliberately disable detents when checking the sliding path.
slide_test_y=-25;
mag_insert_test_y=-25;
mag_stop_test_y=-.6;
// Detent interference is deliberate when the frame is moving. For static
// insertion/sweep checks, disable mag_detent_enabled to isolate other geometry.
if(part=="check_mag_stop_top")intersection(){
 tray_top();translate([0,mag_stop_test_y,0])cartridge_installed();
}
else if(part=="check_mag_stop_bottom")intersection(){
 tray_bottom();translate([0,mag_stop_test_y,0])cartridge_installed();
}
else if(part=="check_mag_rear_stop")intersection(){
 case_shell();translate([0,mag_stop_test_y,0])cartridge_installed();
}
else if(part=="check_mag_detent_engagement")intersection(){
 mag_detent_bumps();translate([0,mag_insert_test_y,0])cartridge_installed();
}
else if(part=="check_mag_insert")intersection(){
 union(){case_shell();cells()translate([0,0,-stop_up])key();}
 translate([0,mag_insert_test_y,0]) union(){cartridge_installed();dummy_ptp();}
}
else if(part=="check_mag_insert_frame")intersection(){
 case_shell();translate([0,mag_insert_test_y,0])cartridge_installed();
}
else if(part=="check_mag_pocket_clear")intersection(){
 cartridge_guides();dummy_ptp();
}
else if(part=="check_key_cart_down")intersection(){cartridge_installed();cells()translate([0,0,stop_down])key();}
else if(part=="check_slide_bottom")intersection(){
 union(){case_shell();cartridge_installed();}
 translate([0,slide_test_y,0])tray_bottom();
}
else if(part=="check_slide_top")intersection(){
 union(){case_shell();cells()translate([0,0,-stop_up])key();}
 translate([0,slide_test_y,0])tray_top();
}
else if(part=="check_support_cart")intersection(){tray_bottom();cartridge_installed();}
else if(part=="check_support_top_keys")intersection(){tray_top();cells()translate([0,0,-stop_up])key();}
else if(part=="check_tray_top")intersection(){case_shell();tray_top();}
else if(part=="check_tray_bottom")intersection(){case_shell();tray_bottom();}
else if(part=="check_cartridge")intersection(){case_shell();cartridge_installed();}
else if(part=="check_cartridge_halves")intersection(){
 translate([0,0,cart_bottom_z])mirror([0,0,1])cartridge_bottom();
 translate([0,0,cart_top_z])cartridge_top();
}
else if(part=="preview")rotate([180,0,0])assembly();
else if(part=="exploded")rotate([180,0,0]){color("#627583")case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#b1c0c8")translate([0,0,cart_top_z+12])cartridge_top();translate([0,0,24])dummy_ptp();color("#9aabb6")translate([0,0,cart_bottom_z+36])mirror([0,0,1])cartridge_bottom();color("#4e6574")translate([0,0,52])tray_bottom();}
else if(part=="eject_unit" || part=="pip_case")pip_case();else if(part=="mag_frame_top" || part=="cartridge_top")cartridge_top();else if(part=="mag_frame_bottom" || part=="cartridge_bottom")cartridge_bottom();else if(part=="tray")tray();else if(part=="shutter")assert(false,"Shutter removed in Alpha 0.6; use Alpha 0.5 for the legacy part.");else if(part=="fit_grid")fit_grid();else if(part=="plate")plate();else if(part=="section")intersection(){assembly();translate([-100,-100,-100])cube([200,100+pitch_y/2,200]);}else assembly();

