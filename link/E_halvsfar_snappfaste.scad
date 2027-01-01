/* ==========================================================================
   Twin hemisphere snap pivot
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Units are mm. 
   ========================================================================== */

/* [View] */
Layout = "Plate"; // [Plate:Print both parts,Assembly:Assembly,Section:Section through pivot,Tongue:Split tongue,Fork:Socket fork]
Angle = 0; // [-90:1:90]

/* [Snap joint] */
// Radius of each lateral hemisphere. The socket follows automatically.
Boss_radius = 1.65; // [1.35:0.05:2.00]
// Radial fit in each socket. Smaller values tighten the fit.
Socket_gap = 0.30; // [0.20:0.01:0.45]
// Running clearance on each side of the tongue.
Side_gap = 0.32; // [0.22:0.01:0.50]
// Clear length from the root of each flexure to the pivot centre.
Spring_length = 22; // [18:1:32]
// Thickness of each flexible finger.
Finger = 2.2; // [1.8:0.1:2.8]
// Extra room between the fingers at full insertion.
Slot_allowance = 0.90; // [0.6:0.1:1.6]
// Width of the solid wall outside the deepest point of the socket.
Wall = 2.45; // [1.8:0.05:3.2]

/* [Mounting pads] */
// Depth of both parts perpendicular to the plate.
Height = 9; // [8:0.5:12]
// Adjust the clearance hole to suit the intended fastener.
Hole_diameter = 3.4; // [2.4:0.1:5.5]
Mounting_holes = true;

/* [Colors] */
Tongue_color = "#E8A240"; // color
Fork_color = "#15596A"; // color

/* [Resolution] */
Facets = 64; // [32:Draft,48:Normal,64:Fine,96:Extra fine]

/* [Hidden] */
$fn=Facets;
r=Boss_radius;
travel=r-Side_gap;
slot=2*travel+Slot_allowance;
arm=slot/2+Finger;
gap=arm+Side_gap;
span=arm+r+Socket_gap+Wall;
tip=Height/2;
lead=r+Socket_gap+.52;
mouth=lead+max(3,travel*2.15);
endwall=tip+1.25;
pad=max(5.5,Hole_diameter/2+3.3);
left=-Spring_length-slot/2-pad-2;
right=endwall+pad+1;
eps=.02;
echo("Pivot to mounting holes", -left,right,"mm. Slot",slot,"mm. Nominal inward deflection per side",travel,"mm");
module barrel(x,rad,h=Height){
    translate([x,0,0])cylinder(r=rad,h=h,center=true);
}
module pad_shape(x,dir){
    hull(){
        barrel(x,pad);
        translate([x+dir*(pad-1.6),0,0])cube([1,2*pad,Height],center=true);
    }
}
module bore(x){
    if(Mounting_holes)barrel(x,Hole_diameter/2,Height+1);
}
module tongue(){
    difference(){
        union(){
            // The flexures have a common round-ended stress relief slot.
            translate([left,-arm,-tip])cube([-left,arm*2,Height]);
            rotate([90,0,0])cylinder(r=tip,h=arm*2,center=true);
            pad_shape(left,1);
            for(s=[-1,1])translate([0,s*arm,0])sphere(r=r);
        }
        barrel(-Spring_length,slot/2,Height+1);
        translate([-Spring_length,-slot/2,-tip-.5])
            cube([Spring_length+tip+1,slot,Height+1]);
        bore(left);
    }
}
module fork(){
    difference(){
        union(){
            translate([-mouth,-span,-tip])cube([mouth+endwall+3,span*2,Height]);
            pad_shape(right,-1);
        }
        linear_extrude(Height+1,center=true)
            polygon([[-mouth-eps,-arm-r-.34],[-lead,-gap],[endwall,-gap],
                     [endwall,gap],[-lead,gap],[-mouth-eps,arm+r+.34]]);
        for(s=[-1,1])translate([0,s*arm,0])sphere(r=r+Socket_gap);
        bore(right);
    }
}
module assembly(a){
    color(Tongue_color)rotate([0,a,0])tongue();
    color(Fork_color)fork();
}
if(Layout=="Plate"){
    translate([-left,0,tip])color(Tongue_color)tongue();
    translate([mouth+pad,span+max(arm+r,pad)+5,tip])color(Fork_color)fork();
}
else if(Layout=="Assembly")assembly(Angle);
else if(Layout=="Section")intersection(){
    assembly(0);
    translate([-90,-30,-24])cube([180,60,24]);
}
else if(Layout=="Tongue")translate([0,0,tip])color(Tongue_color)tongue();
else if(Layout=="Fork")translate([0,0,tip])color(Fork_color)fork();
