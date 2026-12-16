/* SPDX-License-Identifier: MPL-2.0
   This Source Code Form is subject to the terms of the Mozilla Public
   License, v. 2.0. If a copy of the MPL was not distributed with this
   file, You can obtain one at https://mozilla.org/MPL/2.0/.
*/

/* PillMag alpha 0.3 / mechanism test only. mm. All sheet dimensions provisional.
   Export: pip_case, cartridge_top, cartridge_bottom, tray, shutter, plate, assembly, section.
   Case uses print coordinates (button face on bed); assembly uses same coordinates.
*/
part="assembly"; // [assembly,section,pip_case,cartridge_top,cartridge_bottom,tray,shutter,plate]
cols=2; rows=7;
pitch_x=23; pitch_y=15;
sheet_x=48; sheet_y=108; sheet_t=0.35; // provisional 2x7 layout
pocket_x=15; pocket_y=8; pocket_h=5.5;
slide_gap=0.30; button_gap=0.35; // per side
wall=2; guide_t=2.4;
flange_top=9.2; flange_bottom=10.4;
catch_start=10.8; catch_end=12.8; cage_end=13.0;
foil_z=19; // foil reference; cavity points towards z=0
pusher_x=13.5; pusher_y=7; pusher_r=1.5; pusher_fillet=1.0;
// stop is on the 45 degree lower retaining ramp, not on the drug
cavity=[pitch_x-wall,pitch_y-wall];
flange=cavity-[2,2];
guide=[pitch_x-7,pitch_y-6.5];
shaft=guide-[2*button_gap,2*button_gap];
exit_hole=[pitch_x-6,pitch_y-5];
stop_down=catch_start-flange_bottom+(catch_end-catch_start)*min([(cavity[0]-flange[0])/(cavity[0]-exit_hole[0]),(cavity[1]-flange[1])/(cavity[1]-exit_hole[1])]);
pusher_tip=foil_z-0.45-stop_down;
// top face contact of upper guide with sloped flange; nominal square-side calculation
flare_h=max([(flange[0]-shaft[0])/2,(flange[1]-shaft[1])/2]);
stop_up=min([flange_top-flare_h+flare_h*(guide[0]-shaft[0])/(flange[0]-shaft[0]),flange_top-flare_h+flare_h*(guide[1]-shaft[1])/(flange[1]-shaft[1])])-guide_t;
cart_w=sheet_x+3.2; cart_l=sheet_y+3.2;
cart_top_t=1.25;
cart_top_z=foil_z-sheet_t-cart_top_t;
cart_bevel=.9; // 45 degree bevel on the outward face of each long edge
cart_rail_gap=slide_gap; // horizontal clearance at the nominal seated height
foil_recess=2.2; // frame stands proud of the foil face
cart_bottom_z=foil_z+foil_recess;
case_w=cart_w+2*slide_gap+2*wall;
case_l=cart_l+2*slide_gap+2*wall; // open short end, fixed stop at rear
case_h=cart_bottom_z+1.7;
// FAIZ-style round rail, two symmetric levels; preliminary dimensions
rail_r=1.5; rail_offset=1.65; rail_z=3.2; rail_neck=1.3;
tray_clear=0.30; tray_depth=9; tray_wall=1.8; tray_floor=1.6;
rail_half=case_w/2;
shutter_t=1.6; shutter_gap=.30; shutter_groove=1.2;
shutter_slot=shutter_t+2*shutter_gap;
shutter_y=-case_l/2+shutter_slot/2+.05;
shutter_w=case_w-2*wall+2*shutter_groove-2*shutter_gap;
shutter_h=case_h-cage_end-.35;
eps=.02; $fn=28;
module rr(s,r=0.6){offset(r=r) square([s[0]-2*r,s[1]-2*r],center=true);}
module slab(s,z,h,r=.6){translate([0,0,z]) linear_extrude(h) rr(s,r);}
module taper(a,b,z,h,r=.6){hull(){slab(a,z,eps,r);slab(b,z+h-eps,eps,r);}}
module cells(){for(i=[0:cols-1],j=[0:rows-1])translate([(i-(cols-1)/2)*pitch_x,(j-(rows-1)/2)*pitch_y,0])children();}
// Extrusion along Y, cross section in X/Z; y0 to y1
module rail(poly,y0,y1){translate([0,y1,0])rotate([90,0,0])linear_extrude(y1-y0)polygon(poly);}
module side_pair(){children();mirror([1,0,0])children();}
module round_y(r,x,z,y0,y1){translate([x,y1,z])rotate([90,0,0])cylinder(r=r,h=y1-y0);}
module round_male(z,y0,y1){union(){
 round_y(rail_r,rail_half+rail_offset,z,y0,y1);
 translate([rail_half-eps,y0,z-rail_neck/2])cube([rail_offset+eps,y1-y0,rail_neck]);
}}
// Round socket plus open throat to clear the connecting neck.
module round_socket(z,y0,y1){union(){
 round_y(rail_r+tray_clear,rail_half+rail_offset,z,y0,y1);
 translate([rail_half-eps,y0,z-rail_neck/2-tray_clear])cube([rail_offset+eps,y1-y0,rail_neck+2*tray_clear]);
}}
module validate(){
 assert(cols>=1 && rows>=1 && sheet_x>= (cols-1)*pitch_x+pocket_x && sheet_y>=(rows-1)*pitch_y+pocket_y);
 assert(cart_top_z>cage_end && foil_z-pocket_h>cage_end+0.2,"Dome will hit cage during side loading");
 assert(pusher_tip-stop_up<foil_z-pocket_h-0.3,"Insufficient retraction");
 assert(shaft[0]>0 && shaft[1]>0 && flange[0]>guide[0] && flange[1]>guide[1]);
 assert(exit_hole[0]>pocket_x && exit_hole[1]>pocket_y && exit_hole[0]<flange[0] && exit_hole[1]<flange[1]);
 assert(pusher_x<exit_hole[0] && pusher_y<exit_hole[1]);
 assert(pusher_fillet>0 && pusher_fillet<pusher_r && 2*pusher_r<min([pusher_x,pusher_y]));
 assert(shutter_groove<wall-.4 && shutter_slot+.05<=wall+slide_gap);
 assert(cart_bevel>0 && cart_bevel<min([cart_top_t,foil_recess]));
 assert(cart_rail_gap>=0 && cart_rail_gap+cart_bevel<case_h-cart_bottom_z);
 assert(cart_top_z-cart_bevel-2*cart_rail_gap>cage_end);
 children();}
module cage(){difference(){
 slab([case_w,case_l],0,cage_end,0.8);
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
module cartridge_guides(){
 xwall=case_w/2-wall+eps;
 xlip=cart_w/2-cart_bevel;
 dx=xwall-xlip;
 ztop=cart_top_z-cart_rail_gap;
 zbottom=cart_bottom_z+cart_rail_gap;
 y0=-case_l/2+shutter_slot+.05;
 y1=case_l/2-wall+eps;
 // 45 degree entry/exit faces. Both lips are continuously attached to the wall.
 side_pair(){
  rail([[xwall,ztop-dx],[xlip,ztop],[xwall,ztop+dx]],y0,y1);
  rail([[xwall,zbottom-dx],[xlip,zbottom],[xwall,case_h]],y0,y1);
 }
}
module case_shell(){difference(){union(){
 cage();
 // outer side walls and rear stop, front open
 side_pair()translate([case_w/2-wall/2,0,(cage_end+case_h)/2-eps/2])cube([wall,case_l,case_h-cage_end+eps],center=true);
 translate([0,case_l/2-wall/2,(cage_end+case_h)/2-eps/2])cube([case_w,wall,case_h-cage_end+eps],center=true);
 // Matching 45 degree trapezoid guides on both long edges.
 // The assembled upper and lower grids form a symmetric, captured profile.
 // Only the frame is contacted, never the sheet or foil.
 cartridge_guides();
 // Round rails; cap-side and catch-side at symmetric Z offsets.
 side_pair()for(z=[rail_z,case_h-rail_z])round_male(z,-case_l/2+.3,case_l/2-.3);
 }
 // Open-ended, vertical slots for a separately printed flat shutter.
 side_pair()translate([case_w/2-wall-1.65,shutter_y-shutter_slot/2,cage_end+eps])
 cube([1.65+shutter_groove,shutter_slot,case_h-cage_end+eps]);
}}
module shutter(){difference(){
 slab([shutter_w,shutter_h],0,shutter_t,.35);
 translate([0,shutter_h/2-2.0,0])slab([9,2.2],-eps,shutter_t+2*eps,.7);
}}
module shutter_installed(){
 translate([0,shutter_y+shutter_t/2,cage_end+.2+shutter_h/2])rotate([90,0,0])shutter();
}
module pip_case(){validate()union(){case_shell();cells()key();}}
// Cartridge sandwich: both grids have a 45 degree long-edge bevel.
// Assembled profile is captured in the case, without additional fasteners.
// The bottom locating rim registers the sheet; the case constrains the upper grid.
// Pocket apertures locate each dome even if the original sheet is in several pieces.
// Adequate sealed edge margins and physical retention of split pieces must be verified.
module cartridge_outer(t){
 union(){
  taper([cart_w-2*cart_bevel,cart_l],[cart_w,cart_l],0,cart_bevel,.7);
  slab([cart_w,cart_l],cart_bevel-eps,t-cart_bevel+eps,.7);
 }
}
module cartridge_bottom(){difference(){union(){
 cartridge_outer(foil_recess);
 difference(){
  slab([cart_w,cart_l],foil_recess-eps,sheet_t+eps,.7);
  slab([sheet_x+.5,sheet_y+.5],foil_recess-2*eps,sheet_t+3*eps,.4);
 }
 } cells()taper([pocket_x+3.2,pocket_y+3.2],[pocket_x+1.8,pocket_y+1.8],-eps,foil_recess+2*eps,2.1);
}}
module cartridge_top(){difference(){
 cartridge_outer(cart_top_t);
 cells()slab([pocket_x+.8,pocket_y+.8],-eps,cart_top_t+2*eps,2.2);
}}
// One open short end (+Y). Closed front (-Y) overlaps the loading opening.
// Tray is printed floor-down; rotate around Y (not X) for lower attachment.
tray_inner_w=case_w+2*tray_clear;
tray_w=2*(rail_half+rail_offset+rail_r+tray_clear+tray_wall);
tray_y0=-case_l/2-tray_clear-tray_wall;
tray_y1=case_l/2+tray_clear;
tray_l=tray_y1-tray_y0;
tray_face=tray_floor+tray_depth;
tray_groove_z=tray_face+rail_z;
tray_side_h=tray_groove_z+rail_r+tray_clear+1.0;
module tray(){difference(){union(){
 translate([-tray_w/2,tray_y0,0])cube([tray_w,tray_l,tray_floor]);
 side_pair()translate([tray_inner_w/2,tray_y0,tray_floor-eps])
 cube([(tray_w-tray_inner_w)/2,tray_l,tray_side_h-tray_floor+eps]);
 // Full front skirt shields magazine opening when attached.
 translate([-tray_w/2,tray_y0,0])cube([tray_w,tray_wall,tray_face+case_h]);
 // Low lip at open end retains small contents without blocking case insertion.
 translate([-tray_inner_w/2,tray_y1-.8,tray_floor-eps])cube([tray_inner_w,.8,1.2+eps]);
 }
 side_pair()round_socket(tray_groove_z,tray_y0-eps,tray_y1+eps);
}}
module tray_top(){translate([0,0,-tray_face])tray();}
module tray_bottom(){translate([0,0,case_h+tray_face])rotate([0,180,0])tray();}
module cartridge_installed(){
 translate([0,0,cart_bottom_z])rotate([180,0,0])cartridge_bottom();
 translate([0,0,cart_top_z])cartridge_top();
}
module dummy_ptp(){color("silver",.75)slab([sheet_x,sheet_y],foil_z-sheet_t,sheet_t,.4);cells()color("#e4d5a2",.7) taper([pocket_x-1,pocket_y-1],[pocket_x,pocket_y],foil_z-pocket_h,pocket_h-sheet_t,2.5);}
module assembly(){color("#627583",.7)case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#9aabb6")cartridge_installed();dummy_ptp();color("#e3a35d")shutter_installed();color("#4e6574")tray_bottom();}
module plate(){pip_case();translate([case_w/2+tray_w/2+5,0,0])tray();translate([-case_w/2-cart_w/2-5,0,0])cartridge_bottom();translate([0,case_l/2+cart_l/2+5,0])cartridge_top();translate([0,-case_l/2-shutter_h/2-5,0])shutter();}
echo(stop_up=stop_up,stop_down=stop_down,pusher_tip=pusher_tip,case=[case_w,case_l,case_h]);
if(part=="check_tray_top")intersection(){case_shell();tray_top();}
else if(part=="check_tray_bottom")intersection(){case_shell();tray_bottom();}
else if(part=="check_cartridge")intersection(){case_shell();cartridge_installed();}
else if(part=="check_cartridge_halves")intersection(){
 translate([0,0,cart_bottom_z])rotate([180,0,0])cartridge_bottom();
 translate([0,0,cart_top_z])cartridge_top();
}
else if(part=="check_shutter")intersection(){case_shell();shutter_installed();}
else if(part=="check_shutter_cartridge")intersection(){shutter_installed();cartridge_installed();}
else if(part=="preview")rotate([180,0,0])assembly();
else if(part=="exploded")rotate([180,0,0]){color("#627583")case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#b1c0c8")translate([0,0,cart_top_z+12])cartridge_top();translate([0,0,24])dummy_ptp();color("#9aabb6")translate([0,0,cart_bottom_z+36])rotate([180,0,0])cartridge_bottom();color("#e3a35d")translate([0,-15,0])shutter_installed();color("#4e6574")translate([0,0,52])tray_bottom();}
else if(part=="pip_case")pip_case();else if(part=="cartridge_top")cartridge_top();else if(part=="cartridge_bottom")cartridge_bottom();else if(part=="tray")tray();else if(part=="shutter")shutter();else if(part=="plate")plate();else if(part=="section")intersection(){assembly();translate([-100,-100,-100])cube([200,100+pitch_y/2,200]);}else assembly();
