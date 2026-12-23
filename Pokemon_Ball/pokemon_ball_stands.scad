/* Display stands for pokemon_ball.scad
   Keep both files together. Pick the diameter of your printed ball.
   F5 shows the assembly. F6 and export produce the stand alone at Z=0.
   The ball lifts out. It is not fastened to the stand.
   Use the selector for each style or choose a saved example.
   The red band on Orbit is optional. Its layer heights appear in the console.
   For a single-colour print no filament changes are needed.
   For the shelf, fit the screws before placing the closed ball.
   Hold the ball while opening it. The preview checks space only. */

/* [Stand] */
// Four designs. The wall version needs two suitable fasteners.
stand_style = "orbit"; // [orbit:A - Orbit, crown:B - Crown, vortex:C - Vortex, wing:D - Wall shelf]
// Outside diameter of the ball in mm.
stand_diameter = 100; // [60:0.01:140]
// Select a design. For the preview only.
preview_type = "classic"; // [classic:Classic - Poke Ball,great:Great Ball,ultra:Ultra Ball,master:Master Ball,premier:Premier Ball,luxury:Luxury Ball,love:Love Ball,quick:Quick Ball,moon:Moon Ball,friend:Friend Ball,level:Level Ball,lure:Lure Ball,heavy:Heavy Ball,fast:Fast Ball,sport:Sport Ball,repeat:Repeat Ball,timer:Timer Ball,nest:Nest Ball,net:Net Ball,dive:Dive Ball,heal:Heal Ball,dusk:Dusk Ball,cherish:Cherish Ball,park:Park Ball,dream:Dream Ball,safari:Safari Ball]
// Show the ball in preview only.
show_ball = true;
// Opening angle for assembly preview. For display, place the ball closed.
preview_angle = 0; // [0:5:80]
// Colour in OpenSCAD. The STL is a single solid.
stand_color = "#323640";
// Preview the optional filament change in Orbit.
orbit_band = true;

/* [Wall shelf] */
// Full depth clears the opening lid. Lift the ball off the compact shelf before opening.
wall_depth = "full"; // [full:Full opening,compact:Closed display]
// Shank clearance in mm. Choose the anchor to suit your wall.
screw_hole = 4.5; // [3.5:0.5:5.0]

/* [Hidden] */
k=stand_diameter/100;
lift=stand_style=="crown"?11:stand_style=="vortex"?25:6;
wall_offset=wall_depth=="full"?99:61;
$fn=128;

// The cone is tangent to the lower hemisphere at r=30, z=lift+10.
// Lower the bearing by 0.2 mm for the preview. The ball settles by that
// amount, with minor variation from the facets of the two prints.
function seat(r)=lift-12.5+0.75*r-0.20/k;
module turn(points) {rotate_extrude(convexity=10)polygon(points);}
module orbit() {
    turn([[21.3,0],[36.9,0],[38.8,1.9],[38.8,3.8],[38.0,4.6],
          [38.0,6.6],[38.8,7.4],[38.8,10.4],[35.8,13.4],[34.6,13.4],
          [34.6,seat(32.3)-1.0],[33.6,seat(32.3)],[32.3,seat(32.3)],
          [20.4,seat(20.4)],[20.4,0.9]]);
}
// Horizontal sections wound anticlockwise when viewed from above.
// Triangulate each quad deliberately so twisting profiles stay planar.
module loft(rows) {
    n=len(rows[0]); m=len(rows);
    polyhedron(points=[for(row=rows) each row],faces=concat(
        [[for(j=[0:n-1])j]],
        [for(i=[0:m-2],j=[0:n-1])let(a=i*n+j,b=i*n+(j+1)%n)
            each [[a,a+n,b+n],[a,b+n,b]]],
        [[for(j=[n-1:-1:0])(m-1)*n+j]]),convexity=12);
}
function spin(x,y,z,a)=[x*cos(a)-y*sin(a),x*sin(a)+y*cos(a),z];
module crown() {
    turn([[24,0],[33.5,0],[34.6,1.1],[34.6,3.1],[33.2,4.5],[24.4,4.5],[23,3.1],[23,1]]);
    for(a=[90,210,330])rotate([0,0,a])difference(){
        loft([for(i=[0:40])let(t=i/40,h=36*t,
             round_tip=pow(max(0,(h-33)/3),3),
             d=29+15.2*t+1.15*sin(180*t)-0.6*round_tip, w=7.8-2.5*t-1.6*round_tip,
             b=17-10*t+1.2*sin(180*t)-2.4*round_tip,q=12*t-6)
             [for(j=[0:47])let(u=j*7.5)
                 spin(d+w*cos(u),b*sin(u),h,q)]]);
        translate([0,0,61])sphere(r=50+0.2/k,$fn=128);
    }
}
// The flutes are part of the continuous outer wall. The centre is hollow.
module vortex() {
    ribs=18;
    module fluted() {
        loft([for(i=[0:40])let(t=i/40,h=3.0+33*t,
              d=27+8.9*pow(abs(2*t-1),1.55),q=26*t*t*(3-2*t))
              [for(j=[0:ribs*10-1])let(u=360*j/(ribs*10),
               r=d+(1.45-0.45*t)*cos(ribs*u))
               spin(r,0,h,u+q)]]);
    }
    difference(){
        union(){
            fluted();
            turn([[0,0],[38,0],[39.6,1.6],[39.6,3.5],[38.2,4.9],[0,4.9]]);
        }
        turn([[0,-1],[31,-1],[31,2.4],[21.5,15.4],[21.5,24],
              [24,seat(24)],[36,seat(36)],[36,41],[0,41]]);
    }
}
module wing() {
    h=wall_offset;
    pw=max(25,18/k);
    thick=max(6,4.5/k);
    screw_x=pw-8/k;
    screw_z=27;
    difference(){
        union(){
            turn([[21.2,0],[34.3,0],[36.5,2.2],[36.5,8],[34.3,10.2],
                  [34.3,seat(32.0)-1.0],[33.3,seat(32.0)],[32.0,seat(32.0)],
                  [20.2,seat(20.2)],[20.2,1]]);
            // Rounded backplate. Both heads are accessible with the ball off.
            translate([0,h,0])rotate([90,0,0])linear_extrude(thick)
                offset(r=6,$fn=48)translate([-pw+6,6])square([2*pw-12,26]);
            translate([-pw,h-thick,0])cube([2*pw,thick,12]);
            for(side=[-1,1]) {
                // Two tapered struts leave an open centre under the ball.
                hull(){
                    translate([side*20,24,0])cylinder(h=6,r=4.8,$fn=40);
                    translate([side*8,h-thick+1,0])cylinder(h=21,r=4.1,$fn=40);
                }
            }
        }
        translate([0,0,56])sphere(r=50+0.33/k,$fn=128);
        for(side=[-1,1]) translate([side*screw_x,h-thick-0.1,screw_z])
            rotate([-90,0,0]){
                cylinder(h=thick+1,d=screw_hole/k,$fn=48);
                cylinder(h=2.4/k,d1=(screw_hole+5)/k,d2=screw_hole/k,$fn=48);
            }
    }
}
module solid_stand(){
    if(stand_style=="orbit") orbit();
    else if(stand_style=="crown") crown();
    else if(stand_style=="vortex") vortex();
    else if(stand_style=="wing") wing();
    else assert(false,"Choose a stand style.");
}
// Coordinate the optional Orbit accent with the selected ball.
function accent_colour(t)=
    t=="great" ? "#0077DF" :
    t=="ultra" ? "#FFD32A" :
    t=="master" ? "#5023A2" :
    t=="premier" ? "#D32634" :
    t=="luxury" ? "#F6C758" :
    t=="love" ? "#EC409C" :
    t=="quick" ? "#1964CC" :
    t=="moon" ? "#009AAE" :
    t=="friend" ? "#19AE57" :
    t=="level" ? "#FFC51E" :
    t=="lure" ? "#0396C3" :
    t=="heavy" ? "#777481" :
    t=="fast" ? "#EB342A" :
    t=="sport" ? "#F66914" :
    t=="repeat" ? "#DC2630" :
    t=="timer" ? "#F4F5F7" :
    t=="nest" ? "#41864A" :
    t=="net" ? "#01A7A9" :
    t=="dive" ? "#51BFF5" :
    t=="heal" ? "#F6ABCE" :
    t=="dusk" ? "#36913D" :
    t=="cherish" ? "#E93231" :
    t=="park" ? "#FFC61D" :
    t=="dream" ? "#F787C8" :
    t=="safari" ? "#E8CD8B" :
    "#df3022";
module preview_ball(d,opening_angle){
    include <pokemon_ball.scad>
    ball_type=preview_type;
    ball_diameter=d;
    display_mode="assembled";
    include_mount=false;
    button_style="integrated_ring";
    lid_open_angle=opening_angle;
    button_projection=0.1;
}
assert(stand_diameter>=60 && stand_diameter<=140);
if(stand_style=="orbit") echo(str("Optional accent from Z=",4.6*k," to ",6.6*k," mm."));
if(stand_style=="wing") echo(str("Hole spacing ",2*k*(max(25,18/k)-8/k)," mm. Centre to wall ",wall_offset*k," mm."));
scale([k,k,k]){
    color(stand_color)solid_stand();
    if($preview && orbit_band && stand_style=="orbit")
        color(accent_colour(preview_type))turn([[37.9,4.6],[38.035,4.6],[38.035,6.6],[37.9,6.6]]);
}
if($preview && show_ball)translate([0,0,(50+lift)*k])
    preview_ball(stand_diameter,stand_style=="wing" && wall_depth=="compact"?0:preview_angle);
