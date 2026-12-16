// SPDX-License-Identifier: MPL-2.0
// PillMag Alpha 0.4: reusable mechanical mock only, never for ingestion.
// Match sheet dimensions to ptp_cs_alpha.scad before exporting.
part="mock_ptp"; // [mock_ptp,test_slug]
cols=2; rows=7;
pitch_x=25; pitch_y=13;
sheet_x=49; sheet_y=99;
sheet_r=10;
offset_x=0; offset_y=-2.5;
pocket_x=14; pocket_y=7; pocket_h=5.5;
pocket_r=3.4;
flange_t=.4; dome_wall=.6; crown_t=.6;
shoulder=.8; eps=.02; $fn=32;
module rr(w,l,r){offset(r=r) square([w-2*r,l-2*r],center=true);}
module slab(w,l,r,z,h){translate([0,0,z])linear_extrude(h)rr(w,l,r);}
module cells(){for(i=[0:cols-1],j=[0:rows-1])translate([(i-(cols-1)/2)*pitch_x+offset_x,(j-(rows-1)/2)*pitch_y+offset_y,0])children();}
module dome_profile(z0,z1,inset){hull(){
 slab(pocket_x-2*inset,pocket_y-2*inset,pocket_r-inset,z0,eps);
 slab(pocket_x-2*(shoulder+inset),pocket_y-2*(shoulder+inset),pocket_r-shoulder-inset,z1-eps,eps);
}}
module mock_ptp(){
 assert(cols>=1 && rows>=1 && sheet_x>=(cols-1)*pitch_x+pocket_x+2*abs(offset_x) && sheet_y>=(rows-1)*pitch_y+pocket_y+2*abs(offset_y));
 assert(dome_wall>0 && crown_t>0 && 2*(shoulder+dome_wall)<pocket_y && shoulder+dome_wall<pocket_r && pocket_h>flange_t+crown_t);
 difference(){union(){
  slab(sheet_x,sheet_y,sheet_r,0,flange_t);
  cells()dome_profile(flange_t-eps,pocket_h,0);
 }cells()union(){
  slab(pocket_x-2*dome_wall,pocket_y-2*dome_wall,pocket_r-dome_wall,-eps,flange_t+2*eps);
  dome_profile(flange_t-eps,pocket_h-crown_t,dome_wall);
 }}
}
// Rigid, visibly non-pill-shaped, perforated test token. Print in bright PETG.
module test_slug(){difference(){slab(11,5,1,0,3.2);translate([0,0,-eps])cylinder(d=2.5,h=3.2+2*eps);}}
if(part=="mock_ptp")mock_ptp();else if(part=="test_slug")test_slug();
