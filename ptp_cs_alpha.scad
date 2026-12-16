/* SPDX-License-Identifier: MPL-2.0
   This Source Code Form is subject to the terms of the Mozilla Public
   License, v. 2.0. If a copy of the MPL was not distributed with this
   file, You can obtain one at https://mozilla.org/MPL/2.0/.
*/

/* PTP-CS alpha 0.1 / mechanism test only. mm. All sheet dimensions provisional.
   Export: pip_case, cartridge_top, cartridge_bottom, tray, plate, assembly, section.
   Case uses print coordinates (button face on bed); assembly uses same coordinates.
*/
part="assembly"; // [assembly,section,pip_case,cartridge_top,cartridge_bottom,tray,plate]
cols=2; rows=7;
pitch_x=23; pitch_y=15;
sheet_x=48; sheet_y=108; sheet_t=0.35; // provisional 2x7 layout
pocket_x=15; pocket_y=8; pocket_h=5.5;
slide_gap=0.30; button_gap=0.35; // per side
wall=2; guide_t=2.4;
flange_top=9.2; flange_bottom=10.4;
catch_start=10.8; catch_end=12.8; cage_end=13.0;
foil_z=19; // foil reference; cavity points towards z=0
pusher_x=13.5; pusher_y=7; pusher_r=2.4;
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
cart_top_z=foil_z-sheet_t-1.25;
cart_bottom_z=foil_z+1.8;
case_w=cart_w+2*slide_gap+2*wall;
case_l=cart_l+2*slide_gap+2*wall; // open short end, fixed stop at rear
case_h=cart_bottom_z+1.7;
rail_d=1.35; rail_h=1.5; rail_base=1.0;
tray_clear=0.30; tray_depth=9; tray_wall=1.8; tray_floor=1.6;
// tray uses outside side grooves on case; matching on both faces
rail_half=case_w/2;
eps=.02; $fn=28;
module rr(s,r=0.6){offset(r=r) square([s[0]-2*r,s[1]-2*r],center=true);}
module slab(s,z,h,r=.6){translate([0,0,z]) linear_extrude(h) rr(s,r);}
module taper(a,b,z,h,r=.6){hull(){slab(a,z,eps,r);slab(b,z+h-eps,eps,r);}}
module cells(){for(i=[0:cols-1],j=[0:rows-1])translate([(i-(cols-1)/2)*pitch_x,(j-(rows-1)/2)*pitch_y,0])children();}
// Extrusion along Y, cross section in X/Z; y0 to y1
module rail(poly,y0,y1){translate([0,y1,0])rotate([90,0,0])linear_extrude(y1-y0)polygon(poly);}
module side_pair(){children();mirror([1,0,0])children();}
module validate(){
 assert(cols>=1 && rows>=1 && sheet_x>= (cols-1)*pitch_x+pocket_x && sheet_y>=(rows-1)*pitch_y+pocket_y);
 assert(cart_top_z>cage_end && foil_z-pocket_h>cage_end+0.2,"Dome will hit cage during side loading");
 assert(pusher_tip-stop_up<foil_z-pocket_h-0.3,"Insufficient retraction");
 assert(shaft[0]>0 && shaft[1]>0 && flange[0]>guide[0] && flange[1]>guide[1]);
 assert(exit_hole[0]>pocket_x && exit_hole[1]>pocket_y && exit_hole[0]<flange[0] && exit_hole[1]<flange[1]);
 assert(pusher_x<exit_hole[0] && pusher_y<exit_hole[1]); children();}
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
 slab([pusher_x,pusher_y],flange_bottom-eps,pusher_tip-flange_bottom-.4,pusher_r);
 taper([pusher_x,pusher_y],[pusher_x-.8,pusher_y-.8],pusher_tip-.42,.42,2);
}}
module case_shell(){union(){
 cage();
 // outer side walls and rear stop, front open
 side_pair()translate([case_w/2-wall/2,0,(cage_end+case_h)/2-eps/2])cube([wall,case_l,case_h-cage_end+eps],center=true);
 translate([0,case_l/2-wall/2,(cage_end+case_h)/2-eps/2])cube([case_w,wall,case_h-cage_end+eps],center=true);
 // cartridge seating ceiling rails: only contact outer perimeter, no blister contact
 side_pair()rail([[case_w/2-wall+eps,cart_top_z-1.5],[cart_w/2-1.0,cart_top_z],[case_w/2-wall+eps,cart_top_z]],-cart_l/2-.3,cart_l/2+.3);
 // inward lower capture ledge grows at 45 degrees; bottom edge holds cassette
 side_pair()rail([[case_w/2-wall+eps,cart_bottom_z+.15],[case_w/2-wall-1.5,cart_bottom_z+1.65],[case_w/2-wall+eps,cart_bottom_z+1.65]],-cart_l/2-.3,cart_l/2+.3);
 // external identical dovetail profiles at both ends of Z, one continuous rail per side
 side_pair()for(z0=[0,case_h-2*rail_h-rail_base])rail([[rail_half-eps,z0],[rail_half+rail_d,z0+rail_h],[rail_half+rail_d,z0+rail_h+rail_base],[rail_half-eps,z0+2*rail_h+rail_base]],-case_l/2,case_l/2-1.2);
}}
module pip_case(){validate()union(){case_shell();cells()key();}}
// Cartridge sandwich: printed separately; case captures both halves.
// Bottom has shallow perimeter lip to register top and sheet; split pieces require adequate web.
module cartridge_bottom(){difference(){union(){
 slab([cart_w,cart_l],0,1.8,0.7);
 difference(){slab([cart_w,cart_l],1.8-eps,sheet_t+1.25,0.7);slab([sheet_x+.5,sheet_y+.5],1.8-2*eps,sheet_t+1.25+2*eps,0.4);}
 } cells()slab([pocket_x+1.8,pocket_y+1.8],-eps,1.8+2*eps,2.1);
 // bevel outer bottom edge for insertion (rail is intentionally below the bottom face)
 }}
module cartridge_top(){difference(){slab([sheet_x+.1,sheet_y+.1],0,1.25,0.4);cells()slab([pocket_x+.8,pocket_y+.8],-eps,1.25+2*eps,2.2);}}
// Tray printed bowl-up, open short edge only at the rail channels; bowl stays enclosed.
// Mating channels are hooked using a 45-degree profile. Outer wall is supported by tray floor.
tray_inner_w=case_w+2*(rail_d+tray_clear);
tray_w=tray_inner_w+2*tray_wall;
tray_l=case_l+5.0;
module tray(){union(){
 difference(){slab([tray_w,tray_l],0,tray_depth+tray_floor,0.8);slab([tray_inner_w,tray_l-2*tray_wall],tray_floor,tray_depth+eps,0.6);}
 // rail hooks above walls: wide clearance below, narrow throat at free edge
 // roof stays out of button travel; rail channel starts after the inner bowl depth
 side_pair()rail([[tray_inner_w/2-eps,tray_depth+tray_floor-eps],[case_w/2+tray_clear,tray_depth+tray_floor+rail_h],[case_w/2+tray_clear,tray_depth+tray_floor+rail_h+.55],[tray_inner_w/2+tray_wall,tray_depth+tray_floor+rail_h+.55],[tray_inner_w/2+tray_wall,tray_depth+tray_floor-eps]],-tray_l/2,tray_l/2);
 // rear rail stop, front open for insertion
 translate([0,tray_l/2-.65,tray_depth+tray_floor+.4])cube([tray_w,1.0,.8],center=true);
}}
module dummy_ptp(){color("silver",.75)slab([sheet_x,sheet_y],foil_z-sheet_t,sheet_t,.4);cells()color("#e4d5a2",.7) taper([pocket_x-1,pocket_y-1],[pocket_x,pocket_y],foil_z-pocket_h,pocket_h-sheet_t,2.5);}
module assembly(){color("#627583",.7)case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#9aabb6")translate([0,0,foil_z+1.8])rotate([180,0,0])cartridge_bottom();color("#b1c0c8")translate([0,0,cart_top_z])cartridge_top();dummy_ptp();color("#4e6574")translate([0,0,case_h-rail_h-rail_base+tray_depth+tray_floor])rotate([180,0,0])tray();}
module plate(){pip_case();translate([case_w/2+tray_w/2+5,0,0])tray();translate([-case_w/2-cart_w/2-5,0,0])cartridge_bottom();translate([0,case_l/2+cart_l/2+5,0])cartridge_top();}
echo(stop_up=stop_up,stop_down=stop_down,pusher_tip=pusher_tip,case=[case_w,case_l,case_h]);
if(part=="check_tray_top")intersection(){case_shell();translate([0,0,rail_h+rail_base-tray_depth-tray_floor])tray();}
else if(part=="check_tray_bottom")intersection(){case_shell();translate([0,0,case_h-rail_h-rail_base+tray_depth+tray_floor])rotate([180,0,0])tray();}
else if(part=="check_cartridge")intersection(){case_shell();union(){translate([0,0,foil_z+1.8])rotate([180,0,0])cartridge_bottom();translate([0,0,cart_top_z])cartridge_top();}}
else if(part=="preview")rotate([180,0,0])assembly();
else if(part=="exploded")rotate([180,0,0]){color("#627583")case_shell();cells()color("#e38a36")translate([0,0,-(pusher_tip-(foil_z-pocket_h))])key();color("#b1c0c8")translate([0,0,cart_top_z+12])cartridge_top();translate([0,0,24])dummy_ptp();color("#9aabb6")translate([0,0,foil_z+1.8+36])rotate([180,0,0])cartridge_bottom();color("#4e6574")translate([0,0,case_h-rail_h-rail_base+tray_depth+tray_floor+52])rotate([180,0,0])tray();}
else if(part=="pip_case")pip_case();else if(part=="cartridge_top")cartridge_top();else if(part=="cartridge_bottom")cartridge_bottom();else if(part=="tray")tray();else if(part=="plate")plate();else if(part=="section")intersection(){assembly();translate([-100,-100,-100])cube([200,100+pitch_y/2,200]);}else assembly();
