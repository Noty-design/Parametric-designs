/* ==========================================================================
   Ball Buddies • 100 mm hinged character prototype
   Designed by Notydesign · Based on the Notydesign Pokemon Ball mechanism
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   Standalone prototype. Squeeze both side buttons together to release the lid in dual mode.
   ========================================================================== */

/* [Character] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_character = false;
character = "pacman"; // [sonic:Sonic,tails:Tails,knuckles:Knuckles,amy:Amy Rose,shadow:Shadow,metal:Metal Sonic,pacman:Pac-Man,wall_e:WALL-E,droid:Astrodroid,crew:Among Us,mouse:Mouse,mario:Mario,luigi:Luigi,kirby:Kirby,blinky:Blinky,boo:Boo,vader:Darth Vader,trooper:Stormtrooper,grogu:Grogu,bb8:BB-8,eve:EVE,bender:Bender,cat:Cat,pup:Dog,panda:Panda,frog:Frog,bunny:Bunny,cyclops:Cyclops,vamp:Vampire,dragon:Dragon,zombie:Zombie,unicorn:Unicorn,viking:Viking]
// Print Plate fits the full figure on a 270 mm U1. Keep the layout when slicing.
display_mode = "assembled"; // [assembled:Assembly,print_plate:Print Plate,gallery:Gallery - current series,gallery_original:Gallery - Original,gallery_sonic:Gallery - Sonic,gallery_arcade:Gallery - Arcade,gallery_space:Gallery - Space,gallery_animals:Gallery - Animals,gallery_legends:Gallery - Legends]
// Assembly only. 0 shows the complete figure. 50 cuts through the centre. 100 reaches the hinge.
section_position = 0; // [0:1:100]
// Use two columns for a narrow screen.
portrait_gallery = false;
// Show names under the gallery figures.
gallery_labels = true;
// Illustration of lid travel. The spring does not hold a selected pose.
lid_open_angle = 19; // [0:1:80]
// Preview button travel on all fitted latches. Press both before lifting in dual mode.
button_press = 0; // [0:5:100]
/* [Accessories] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_accessories = false;
// Auto follows the character. Off also removes the matching sockets.
arms = "auto"; // [auto:Auto,on:On,off:Off]
legs = "auto"; // [auto:Auto,on:On,off:Off]
ears = "auto"; // [auto:Auto,round:Round,pointed:Pointed,quills:Quills,horns:Horns,cap:Cap,off:Off]
// Use one character's silhouette with another character's colours.
arm_style = "auto"; // [auto:Auto,glove:Gloves,claw:Robot claws,spike:Spiked gloves]
// Fixed and Snap pivot share the keyed socket. Cylinder requires a matching lower shell.
shoulder_joint = "fixed"; // [fixed:Fixed,pivot:Snap pivot,cylinder:Cylinder]
// Keyed arm or hub clearance per side. Adjust the arm only. The stock socket stays unchanged.
arm_gap = 0.06; // [0.02:0.01:0.25]
// Radial clearance of the 8 mm rotating peg. Changes the round socket in the lower shell.
cylinder_gap = 0.12; // [0.02:0.01:0.30]
// Move the arm retaining hole inward for more play, or toward the wall for less play.
arm_pin_relief = 0.15; // [0.05:0.05:0.40]
// Use 12 mm of 1.75 mm filament or print two flat tapered keys.
arm_lock = "filament"; // [filament:Filament,printed:Printed wedges]
// Radial play between the rotating arm and its hub in mm. Does not move the hub away from the shell.
shoulder_gap = 0.21; // [0.16:0.01:0.32]
// Nominal gap in mm between the fixed pivot hub and the shell. Use Section Position in Assembly to inspect.
hub_clearance = 0.18; // [0.18:0.01:0.60]
// Arm pose in degrees
arm_angle = 0; // [-30:5:25]
footwear = "auto"; // [auto:Auto,shoe:Shoes,speed:Trainers,tread:Tracks,soft:Soft feet]
// Added behind the heels. Requires legs.
tails_style = "auto"; // [auto:Auto,twin:Twin tails,off:Off]
// Extended soles for display with the lid open.
long_heels = true;
// Side clearance for the legs and head accessories only.
peg_gap = 0.13; // [0:0.01:0.35]
/* [Mechanism] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_mechanism = false;
// Two working latches hold the mouth on both sides. Reprint both shells and rings together. Turn off for the original single-button parts.
dual_buttons = true;
// Radial overlap on the upper ring. Reprint the buttons only. Use the same engagement on both sides.
hook_engagement = 0.85; // [0.70:0.05:0.85]
// Vertical play above the latch shelf. Increase if the hook will not seat. Original 0.30 mm.
hook_gap = 0.18; // [0.15:0.01:0.30]
// Reprint the hinge pin only. Use 2.70 mm if the lid binds.
hinge_pin_diameter = 2.82; // [2.70:0.02:2.84]
include_lid_spring = true;
// Compensate for the crown profile and selected head parts. Off uses a 0.80 mm blade at 100%.
auto_spring_strength = true;
// Combined mass in grams of all removable head parts. Zero estimates it from the design. Ignored with Ears off or Auto Spring Strength off.
head_accessory_grams = 0; // [0:0.1:120]
// Percentage of the calculated stiffness. Use 100 for the automatic estimate.
spring_strength = 100; // [60:5:130]
// Dome avoids the flat bridge at 0.20 mm but adds weight. Use 0.08 mm near the top for Light or Dome Light. Export accessories with the same profile.
crown_profile = "light"; // [light:Light,dome:Dome - 0.20 mm,dome_light:Dome Light - variable layers,fine:Fine,coarse:Standard,sphere:Sphere]

/* [Message sign] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_message_sign = false;
// Select two holders or replace just one standard hand.
sign_enabled = false;
// The side is the viewer's side when looking at the front of the figure.
sign_grip = "both"; // [both:Both hands,left:Left of picture,right:Right of picture]
// Both hands on Cylinder only. Lift the frame to change the notch pair.
sign_height = "middle"; // [low:Low,middle:Middle,high:High]
// Clearance on each face of the removable one-hand stem.
stem_gap = 0.22; // [0.12:0.01:0.40]
// Extra peg radius for one-handed Cylinder grip only. The shell is unchanged.
sign_peg_trim = 0.10; // [0:0.01:0.18]

// Show the removable tray inside the lower shell.
show_sign_storage = false;
/* [Message] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_message = false;
// Full card and individual lines fit the same frame.
message_format = "whole"; // [whole:Whole message,rows:Interchangeable rows]
// Select Custom for your own words. Use | to choose line breaks.
message_choice = "you_can"; // [you_can:You can do it,hero:You are my hero,believe:I believe in you,wow:Wow you look good,day:What a good day,hair:Bad hair day,sv:Du klarar det,custom:Custom]
custom_message = "YOU'VE GOT|THIS!";
// One to three rows. Auto balances long phrases. All rows in one set have the same height.
message_lines = 0; // [0:Auto,1:One,2:Two,3:Three]
message_font = "Liberation Sans:style=Bold";
// Letter height above the card. Choose a multiple of your layer height.
letter_relief = 0.6; // [0.4:0.2:1.0]
letter_scale = 1.0; // [0.70:0.05:1.0]
/* [Sign details] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_sign_details = false;
// Per-side sliding clearance. Increase if parts bind.
slide_gap = 0.25; // [0.15:0.05:0.40]
// Flexible tab at the back. Press it away from the card to release.
card_catch = true;
sign_badge = "spark"; // [spark:Spark,heart:Heart,none:None]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Off follows the selected character except for colours you edit. Reset a colour to follow the character again. On uses the manual palette.
override_character_colors = false;
shell_color = "#FFCC05";
ring_color = "#151521";
button_color = "#EE9120";
arm_color = "#FFCC05";
glove_color = "#FF8A1C";
shoe_color = "#EB3527";
trim_color = "#8D241C";
ivory_color = "#F6F4E9";
ink_color = "#191D31";
skin_color = "#F2B371";
red_detail_color = "#DE273C";
gold_detail_color = "#FFC631";
lid_spring_color = "#E8B130";
// Dark eye and visor details on Pac-Man, Mouse and Crew.
eye_color = "#151521";
// Mouse eye highlights.
highlight_color = "#FFF8E6";
sign_theme = "ocean"; // [ocean:Ocean,sunset:Sunset,forest:Forest,mono:Monochrome]
// Off follows the sign theme except for colours you edit. On uses the manual sign palette.
override_sign_colors = false;
sign_frame_color = "#18365A";
sign_paper_color = "#FFF3D6";
sign_text_color = "#18365A";
sign_accent_color = "#FF9854";
pin_color = "#8C96A6";
keeper_color = "#19A695";
spring_axle_color = "#669ABC";

/* [Resolution] */
// Segments per circle. Increase for smoother curves or lower for faster previews.
resolution = 80; // [48:8:160]
// Rounded accessory details outside the galleries.
accessory_resolution = 36; // [24:4:72]

/* [Hidden] */
gallery_series = "auto";
row_number = 1;
$bb_catalog=false;

ball_diameter = 100;
fit_profile = "adaptive";
fit_trim = 0;
button_lock = true;
spring_lock = true;
button_style = "integrated_ring";
button_face_gap = 0.30;
button_clearance = 0.40;
domed_button = true;
button_standout = 2.45;
button_dome_rise = 0.45;
button_bridge_gap = 0.40;
button_rim_radius = 10.35;
button_projection = 0.1;
collar_fit = 0.04;
button_filament_thickness = 1.00;
key_clearance = 0.20;
snap_overlap = 0.48;
button_travel = 1.88;
spring_direction = "inward";
lid_spring_thickness = 0.80;
lid_spring_width = 12.0;
spring_mouth = 3.40;
free_half_angle = 50;

$fn = resolution;
// Fixed-size mechanisms have their own coordinates. Place the front
// assembly on the same chord of the shell for every diameter.
ref_r=38.89;
ball_r=ball_diameter/2;
dr=ball_r-ref_r;
function chord_y(r,x)=sqrt(r*r-x*x);
front_shift=chord_y(ball_r,13.75)-chord_y(ref_r,13.75);
shell_wall=2.4;
inner_r=ball_r-shell_wall;
split_z=3.29;
band_r=ball_r-0.74;
arch_r=14.05;
rim_h=13.38;
// Hinge and journals move together to keep the spring travel constant.
hinge_y=36.30;
// Allow the broader equator of large shells to clear the hinge ends.
back_shift=max(dr,chord_y(band_r,13.4)+0.30-hinge_y);
axis_y=hinge_y+back_shift;
// The two stations use identical printed parts, each facing outwards.
// Keep the rear hinge and its spring on the original centreline.
module latch_stations() {
    for(a=dual_buttons ? [90,-90] : [90])
        rotate([0,0,a]) translate([0,-front_shift,0]) children();
}
module rear_station() {translate([0,back_shift,0]) children();}
module lug_station() {translate([0,-dr,0]) children();}
pin_r=1.35;
// Approximate closed-lid moment ratios. Samples combine shell and upper ring
// mesh volume times distance of their centroid from the hinge. Interpolate
// cube roots to keep the effective thickness smooth between sample sizes.
// Rectangular blade stiffness is proportional to width * thickness^3 at
// fixed material, length and curvature. This does not predict fatigue or friction.
function diameter_factor(d)=lookup(d,[[60,pow(387161/881970,1/3)],
    [77.78,1],[100,pow(1923369/881970,1/3)],[140,pow(5358769/881970,1/3)]]);
// Estimated closed-lid moment ratios from U1 PETG toolpaths (4 walls,
// 20% infill). Include the upper ring and use the hinge as the moment axis.
// Apply the load to stiffness before the cube root, once per spring.
// The bare Pac-Man lid with upper ring, relative to Light.
function crown_load(d) = crown_profile=="dome" ? 1.31742 :
    crown_profile=="dome_light" ? 1.04279 : 1;
// Key by the geometry emitted by ear(), not the character alone.
// Metal Sonic uses the Sonic crest. Forced caps can also include costume().
function head_key(t) = let(e=ear_type(t))
    e=="quills" ? (is_in(t,["tails","amy","shadow","knuckles"])?t:"sonic") :
    e=="cap" && is_in(t,["mario","luigi"]) ? t :
    e=="cap" && is_in(t,["unicorn","viking"]) ? str(t,"cap") : e;

// [total grams, installed Y centroid in mm] for Light and Dome.
// U1 PETG, four walls, 20% infill. Count both pegs, exclude supports.
// A positive Y is closer to the hinge. Tails and feet stay on the body.
function head_samples(k) =
    k=="amy" ? [[17.84,5.72],[18.52,5.51]] :
    k=="bender" ? [[8.81,2.85],[9.61,2.95]] :
    k=="bunny" ? [[15.57,-1.64],[16.43,-1.62]] :
    k=="cap" ? [[33.36,-7.92],[34.19,-7.92]] :
    k=="frog" ? [[8.99,-4.63],[9.86,-4.79]] :
    k=="grogu" ? [[15.52,-0.72],[16.35,-0.67]] :
    k=="horns" ? [[7.31,0.04],[8.16,0.08]] :
    k=="knuckles" ? [[29.09,4.23],[29.75,4.13]] :
    k=="luigi" ? [[33.92,-7.96],[34.75,-7.97]] :
    k=="mario" ? [[33.97,-7.97],[34.80,-7.97]] :
    k=="pointed" ? [[5.71,-0.57],[6.57,-0.53]] :
    k=="pup" ? [[16.94,-0.02],[17.80,-0.03]] :
    k=="round" ? [[9.06,-0.83],[9.93,-0.84]] :
    k=="shadow" ? [[21.97,7.63],[22.64,7.40]] :
    k=="sonic" ? [[20.39,7.30],[21.06,7.06]] :
    k=="tails" ? [[9.18,0.58],[10.04,0.59]] :
    k=="unicorn" ? [[9.34,0.77],[10.19,0.68]] :
    k=="unicorncap" ? [[34.79,-7.91],[35.62,-7.92]] :
    k=="viking" ? [[30.85,-2.82],[31.67,-2.84]] :
    k=="vikingcap" ? [[37.11,-3.95],[38.00,-3.91]] :
    [[0,0],[0,0]];

// Interpolate between the two measured peg depths for intermediate roofs.
function head_estimate(t) =
    let(samples=head_samples(head_key(t)),
        f=min(1,max(0,(37.6695-inset("ear"))/(37.6695-29.1035))))
    (1-f)*samples[0]+f*samples[1];

head_data=auto_spring_strength && ear_on(character) ? head_estimate(character) : [0,0];
head_mass=auto_spring_strength && ear_on(character) && head_accessory_grams>0 ?
    head_accessory_grams : head_data[0];
// The reference lid and ring contribute 2345.13 g mm at zero opening.
// Add the accessory moment to the lid moment before applying the cube root.
head_load=head_mass*(axis_y-head_data[1])/2345.13;
load_factor=auto_spring_strength ? crown_load(ball_diameter)+head_load : 1;
blade_raw=lid_spring_thickness*(auto_spring_strength?diameter_factor(ball_diameter):1)
    *pow(spring_strength/100*load_factor,1/3);
blade_t=round(100*min(1.60,max(0.60,blade_raw)))/100;
bow_len=23.50;
post_y=30.40;
post_z=7.80;
journal_r=1.85;
stop_angle=80;
knuckle_r=2.68;
loose_collar=button_style=="separate_collar";
fixed_rim=button_style=="integrated_ring";
disc_r=10.4;
bore=disc_r+button_clearance;
ledge_y=-32.55;
nose_y=ledge_y-hook_engagement;
key_x=9.9;
key_w=3.8;
key_back=-30;
stem_face=-31.65;
key_front=-32.2;
pad_r=6.30;
pad_back=-38.15;
blade_root=-10.54;
blade_top=-1.24;
pivot_z=blade_root+(blade_top-blade_root)/3;
pivot_y=key_back-button_filament_thickness/2;
// Keep the keys, stem and crossbars interchangeable. Only the sockets
// and spring eyes change. Limit the correction independently of nozzle size.
adaptive_fit=fit_profile=="adaptive";
function bounded(v,lo,hi)=min(hi,max(lo,v));
function hundredths(v)=round(100*v)/100;
size_bias=bounded((ball_diameter-60)/80,0,1);
grip=adaptive_fit ? bounded(size_bias+fit_trim/0.16,0,1) : 0;
guide_gap=adaptive_fit ? hundredths(bounded(key_clearance-0.03-0.02*grip,0.14,0.30)) : key_clearance;
key_bite=adaptive_fit ? hundredths(bounded(snap_overlap+0.16+0.08*size_bias+fit_trim,0.54,0.76)) : snap_overlap;
eye_mouth=adaptive_fit ? hundredths(bounded(spring_mouth-0.20-0.10*size_bias-fit_trim,3.04,3.30)) : spring_mouth;
eye_radius=adaptive_fit ? 2.48 : 2.53;
eye_side=adaptive_fit ? 0.26 : 0.38;
// The four shell catches need axial clearance even with a line-to-line skirt.
seat_gap=0.06;
grip_pad=0.05; // Four local Press Fit pads per ring.
ring_diameter_gap=0; // Press Fit, nominally line to line.
skirt_gap=ring_diameter_gap/2;
echo(str("Ring fit Press Fit | diameter gap ",ring_diameter_gap," mm | per side ",skirt_gap," mm | grip pads ",grip_pad," mm | axial gap ",seat_gap," mm"));
pivot_gap=adaptive_fit ? 0.17 : 0.22;
snap_floor=adaptive_fit ? -1.99 : -1.95;
step_z=-2.13;
tab_w=adaptive_fit ? 2.06 : 1.8;
tab_t=adaptive_fit ? 0.96 : 0.90;
tab_gap=adaptive_fit ? 0.36 : 0.40;
key_z=-9.85;
key_h=-key_z-0.50;
catch_z=12.25;
lug_angles=[-134,-48,48,134];

module box(x,y,z,dx,dy,dz) { translate([x,y,z]) cube([dx,dy,dz]); }
module both() { children(); mirror([1,0,0]) children(); }
module y_cyl(y,h,r,r2=undef) {
    translate([0,y,0]) rotate([-90,0,0])
        cylinder(h=h,r1=r,r2=is_undef(r2)?r:r2);
}
module axle(x,l,r) {
    translate([x,hinge_y,0]) rotate([0,90,0]) cylinder(h=l,r=r,$fn=40);
}
module profile(w) {
    rotate([90,0,90]) linear_extrude(height=w,center=true,convexity=12) children();
}
module lid(a) {
    translate([0,axis_y,0]) rotate([-a,0,0]) translate([0,-axis_y,0]) children();
}
// Matching shells with four shallow ramped catches. The side latches live on the rings.
// Revolve just the wall, so the two previews never share a full sphere.
function arc_pt(r,i)=let(a=asin(split_z/r)+(90-asin(split_z/r))*i/32)
    i==32 ? [0,r] : [r*cos(a), i==0 ? split_z : r*sin(a)];

// The last unsupported circle becomes a short flat bridge. The inner
// taper starts on an existing vertex to preserve the rim and all seats.
function roof_run() = crown_profile=="coarse" ? 1.50 : crown_profile=="light" ? 2.50 : 2.00;
function roof_plane() = inner_r-0.20;
function roof_start(i=1) =
    let(p=arc_pt(inner_r,i))
    i>=32 || p[0]>5+roof_run()*(roof_plane()-p[1]) ? i-1 : roof_start(i+1);
// Preserve the ring seat through Z=13.38. Blend the original arc into
// a roof with a bounded radial step and no flat central bridge.
function dome_enabled() = crown_profile=="dome" || crown_profile=="dome_light";
function dome_run() = crown_profile=="dome_light" ? 2.5 : max(1.43,sqrt((inner_r+14.6)/(inner_r-14.6)));
function dome_index(i=1) =
    let(p=arc_pt(inner_r,i))
    i>=32 || p[0]>=dome_run()*(inner_r-p[1]) ? i : dome_index(i+1);
function dome_profile() =
    let(i=dome_index(), b=arc_pt(inner_r,i-1), c=arc_pt(inner_r,i),
        apex=[0,inner_r], k=dome_run(),
        corner=b+(c-b)*((k*(inner_r-b[1])-b[0])/(c[0]-b[0]+k*(c[1]-b[1]))),
        z=max(13.7,corner[1]-2.8),
        arc=[for(j=[0:i]) let(p=arc_pt(inner_r,j)) [p[1],p[0]]],
        a=[lookup(z,arc),z],
        finish=corner+(apex-corner)*((corner[1]-z)/(inner_r-corner[1])))
    concat([apex],
        [for(n=[0:10]) let(t=n/10)
            (1-t)*(1-t)*finish+2*t*(1-t)*corner+t*t*a],
        [for(j=[i-1:-1:0]) let(p=arc_pt(inner_r,j)) if(p[1]<z-0.01) p]);
function cavity_profile() = dome_enabled() ? dome_profile() :
    crown_profile=="sphere" ?
    [for(i=[32:-1:0]) arc_pt(inner_r,i)] :
    concat([[0,roof_plane()],[5,roof_plane()]],
           [for(i=[roof_start():-1:0]) arc_pt(inner_r,i)]);
module raw_shell(top=true) {
    difference() {
        rotate_extrude(convexity=6)
            polygon(concat([for(i=[0:32]) arc_pt(ball_r,i)],
                           cavity_profile()));
        latch_stations() {
            // The outer lip overlaps the bezel in front view. Leave the full
            // pocket inside for assembly and relieve the upper catch locally.
            y_cyl(-45,40,12.55);
            if(top) {
                // One revolved cutter avoids coincident walls at the top
                // of the pocket when STL flattens the vertex indices.
                intersection() {
                    rotate([90,0,0]) rotate_extrude(convexity=4)
                        polygon([[0,4.15],[arch_r,4.15],[arch_r,35.34],
                                 [13.75,35.64],[12.50,35.80],[0,35.80]]);
                    union() {
                        box(-16,-35.15,-16,32,32,32);
                        box(-5.1,-36,10,10.2,3,6);
                    }
                }
            } else {
                y_cyl(-35.15,31,arch_r);

            }
        }
    }
    for(a=lug_angles) rotate([0,0,a]) lug_station()
        profile(5.2) polygon([[-36.5,5.1],[-36.0,5.1],[-35.05,6.45],
                              [-35.05,6.95],[-36.5,6.95]]);
}


// Follow the same meridian and facets as the shell, offset horizontally.
// Relieve just the first 0.30 mm on the bed to keep the insertion edge clear.
// Only the four flexible tongues take the extra pressure. Taper each
// pad at both ends and leave the latch windows and entry bevel clear.
module skirt_pads(arc) {
    intersection() {
        union() for(a=lug_angles) rotate([0,0,a]) lug_station()
            box(-1.85,-38,7.40,3.7,5,3.50);
        rotate_extrude(convexity=4)
            polygon(concat([[43,7.45]],
               [for(z=[7.45,7.95,8.45,8.95,9.45,9.95,10.45,10.85])
                  [lookup(z,arc)+(z==7.45 || z==10.85 ? -0.10 : grip_pad),z]],
               [[43,10.85]]));
    }
}
module mating_skirt() {
    edge=0.30;
    arc=[for(i=[0:32]) let(p=arc_pt(inner_r,i)) [p[1],p[0]-skirt_gap]];
    skirt_pads(arc);
    rotate_extrude(convexity=4)
        polygon(concat([[0,0],[arc[0][1],0]],
            [for(p=arc) if(p[0]<rim_h-edge) [p[1],p[0]]],
            [[lookup(rim_h-edge,arc),rim_h-edge],
             [lookup(rim_h,arc)-edge,rim_h],[0,rim_h]]));
}
// Each half has a recessed equator, inner skirt and semicircular bezel.
// Leave an open channel behind the bezel. The ring must sweep past the button.
// Build from the inner skirt towards the equator. The outer step is bevelled.
module ring_blank(top=true) {
    difference() {
        union() {
            intersection() {
                difference() {
                    sphere(r=band_r);
                    sphere(r=inner_r-2.25);
                }
                cylinder(h=split_z,r1=39.05+dr,r2=36.02+dr);
            }
            difference() {
                mating_skirt();
                sphere(r=inner_r-2.25);
            }
            // Web between the hinge and the skirt.
            intersection() {
                rear_station() hull() {
                    box(-13.35,32.25,0.10,26.70,3.8,3.10);
                    box(-13.35,33.85,5.25,26.70,1.8,0.3);
                }
                sphere(r=inner_r-0.32);
            }
            intersection() {
                sphere(r=band_r);
                latch_stations() intersection() {
                    box(-16,-42,0,32,42+ledge_y,rim_h);
                    y_cyl(-42,14,arch_r-0.32);
                    union() {
                        y_cyl(-33.15,5,arch_r-0.32);
                        y_cyl(-39,6,7.88,13.88);
                    }
                }
            }
        }
        // Keep a roof over each bearing on its own side only.
        rear_station() {
            if(top) both() axle(include_lid_spring?4.47:5.76,9,knuckle_r+0.38);
            else axle(include_lid_spring?-6.83:-5.82,include_lid_spring?13.66:11.64,knuckle_r+0.38);
            axle(-20,40,pin_r+0.32);
            axle(-20,8.70,2.46);
            if(include_lid_spring)
                translate([-lid_spring_width/2-0.33,post_y,post_z])
                    rotate([0,90,0]) cylinder(r=3.36,h=lid_spring_width+0.66,$fn=64);
        }
        latch_stations() y_cyl(-44,28,bore);
        for(a=lug_angles) rotate([0,0,a]) lug_station() {
            // Keep the ramp clear but reduce axial and circumferential play.
            slot_x=adaptive_fit ? 2.88 : 3.1;
            box(-slot_x,-38,4.7,2*slot_x,6,6.95+seat_gap-4.7);
            both() box(4.25,-38,3.8,0.95,6,11);
        }
    }
}

module knuckle(x,w) {
    // Chamfer the face growing away from the build plate.
    // A continuous incline must run outside the bore all the way to
    // the crown. The outboard barrels start further in on the sphere.
    outer=x>0;
    slope=outer?1.57:1.04;
    y0=outer?40.10:39.18;
    difference() {
        intersection() {
            union() {
                axle(x,w,knuckle_r);
                translate([x+w/2,0,0]) profile(w)
                    polygon([[32.3,0.18],[38.8,0.18],[38.8,1.10],[36.32,3.27],[33.1,3.27],[32.3,2.62]]);
            }
            profile(60) polygon([[30,-4],[42,-4],[42,-2],[y0,0],[y0-slope*3.3,3.3],[30,3.3]]);
            // At the outer ends start on the narrower part of the spherical skirt.
            if(outer) translate([0,44,0]) rotate([90,0,0]) linear_extrude(18)
                polygon([[0,-4],[14,-4],[14,-1.7],[8.3,4],[0,4]]);
        }
        axle(x-1,w+2,pin_r+pivot_gap);
    }
}
// Two cheeks support a short bridge. The spring snaps around the bridge
// from inside the bowl. Its eyes are free to rotate between the cheeks.
module rear_socket() {
    x=lid_spring_width/2+eye_side;
    both() intersection() {
        translate([0,-back_shift,0]) sphere(r=inner_r-0.35);
        hull() {
            box(x,post_y-0.65,4.15,2.4,5.75,5.20);
            box(x,28.7,rim_h-0.35,2.4,5.15,0.35);
            translate([x,post_y,post_z]) rotate([0,90,0]) cylinder(r=2.68,h=2.4,$fn=48);
        }
    }
    if(!spring_lock) translate([-x-0.4,post_y,post_z]) rotate([0,90,0])
        intersection() {
            cylinder(r=journal_r,h=2*x+0.8,$fn=56);
            box(-1.64,-2,0,3.64,4,2*x+0.8);
        }
}

// Both axles can slide through the bare skirt. The spherical shell blocks
// either exit after assembly, even on the smallest diameter. The chord
// uses the outside of the round stock, with 0.45 mm radial allowance.
pinned=include_lid_spring && spring_lock;
rod_r=1.79;
rod_half=chord_y(inner_r-0.45,norm([post_y+back_shift,post_z])+rod_r);
module rod_hole() {
    translate([-ball_r,post_y,post_z]) rotate([0,90,0])
        cylinder(r=2.02,h=2*ball_r,$fn=48);
}
module eye_rod() {
    // Print lengthwise. A flat and two 45 degree flanks support the rod.
    intersection() {
        translate([-rod_half,0,0]) rotate([0,90,0]) cylinder(r=rod_r,h=2*rod_half,$fn=48);
        profile(2*rod_half+1) polygon([[-0.99,-1.47],[0.99,-1.47],[2.1,-0.36],
            [2.1,2.1],[-2.1,2.1],[-2.1,-0.36]]);
    }
}
module socket_rod() { translate([0,post_y,post_z]) eye_rod(); }
module installed_rods(a) {
    if(pinned) color(spring_axle_color) {
        rear_station() mirror([0,0,1]) socket_rod();
        lid(a) rear_station() socket_rod();
    }
}

// Paired stops occupy the axial clearance between hinge barrels.
// The opposing faces meet at stop_angle with no separate fastener.
module hinge_stop(top=true) {
    a=stop_angle/2;
    module sector() {
        translate([top?5.36:5.94,hinge_y,0]) profile(2.62)
            polygon(concat([for(i=[0:28]) let(t=a+(132-a)*i/28) knuckle_r*[cos(t),sin(t)]],
                           [for(i=[28:-1:0]) let(t=a+(132-a)*i/28) (pin_r+0.25)*[cos(t),sin(t)]]));
    }
    module backed_sector() {
        intersection() {
            sector();
            profile(60) polygon([[30,-1],[40,-1],[40,-0.5],[34,4.5],[30,4.5]]);
        }
        intersection() {
            translate([top?5.36:5.94,0,0]) profile(2.62)
                polygon([[34.50,2.35],[36.3,1.8],[36.80,2.15],[34.5,4.24]]);
            translate([0,-back_shift,0]) union() {
                sphere(r=inner_r-0.32);
                translate([0,0,-0.01]) cylinder(h=split_z-0.05,r1=39.05+dr,r2=36.02+dr);
            }
        }
    }
    if(top) backed_sector(); else mirror([0,0,1]) backed_sector();
}
module raw_upper_ring() {
    difference() {
        union() {
            ring_blank();
            latch_stations() {
                // Flat first-layer brow hides the hook and anchors the shelf.
                hull() {
                    box(-3.02,-35.28,rim_h-0.03,6.04,1.30,0.03);
                    box(-4.65,-35.46,11.67,9.30,1.58,0.08);
                }
                // Flat top resists opening.
                // Keep the bottom of the shelf inside the bezel wall.
                // Exact tangency to the bore collapses edges in binary STL.
                shelf_z=bore+0.02;
                profile(9) polygon([[-35.55,shelf_z],[ledge_y,shelf_z],[ledge_y,catch_z],[-34.30,catch_z]]);
            }
            if(include_lid_spring) rear_station() rear_socket();
        }
        if(pinned) rear_station() rod_hole();
        // A tight front bezel must not narrow the path of the hook as
        // the lid starts to swing. Preserve the old clearance at the back.
        if(button_clearance<0.45) latch_stations() intersection() {
            y_cyl(-33.60,6,disc_r+0.45);
            box(-4.12,-33.70,8,8.24,6.20,3);
        }
        // Clearance above the catch for the nose
        latch_stations() box(-4.20,-34.10,catch_z,8.4,8,4);
        // The steeper skirt of a small ball would bury the locking lip.
        // Trim its inside face back to the fixed shelf, down to the bore.
        if(ball_r<ref_r) latch_stations()
            box(-4.20,ledge_y,bore-1,8.4,8,catch_z-bore+1.1);
    }
    rear_station() {
        if(include_lid_spring) {
            knuckle(-4.3,8.6);
            both() hinge_stop(true);
        } else knuckle(-5.55,11.1);
    }
}

// Two short keyways sit immediately behind the bezel.
module keyway() {
    intersection() {
        sphere(r=inner_r-0.33);
        latch_stations() both() box(6.95,-34.2,-rim_h,6.45,5.65,rim_h);
    }
}
module key_cut() {
    c=guide_gap;
    box(6.45,key_front-c,key_z-0.10,key_x+key_w/2+c-6.45,key_back-key_front+2*c,12);
    box(6.45,-35.65,-4.32,2.86,4.9,5);
    // Space for the diagonal feet on the inner side of each rail.
    box(6.3,-32.43,-14.0,4.45,2.8,6.45);
    // Through-slot, open to the inside. Rigid rails flank the flexible tongue.
    box(key_x-tab_w/2-tab_gap,key_back-0.4,key_z-0.10,
        tab_w+2*tab_gap,4,12);
}

// Each retaining tongue belongs to the lower ring, independent of the
// central return blade. Flat underside blocks withdrawal, top ramp guides entry.
// Offset is a visual approximation of insertion only. Prints use zero offset.
module retaining_tab(offset=0) {
    // Offset the tongue from the guide face to avoid a coincident STL edge.
    y=key_back+guide_gap+(adaptive_fit ? 0.03 : 0);
    z0=key_z-0.1;
    n=offset==0 ? 1 : 14;
    function edge(i,side)=let(t=i/n)
        [y+side*tab_t+offset*t*t*(3-t)/2, z0+(snap_floor-z0-(side==0?0.34:0))*t];
    translate([key_x,0,0]) profile(tab_w)
        polygon(concat([[y,z0-0.45]], [for(i=[0:n]) edge(i,0)],
                [[y-(adaptive_fit?0.24:0.31)+offset,snap_floor],[key_back-key_bite+offset,snap_floor],
                 [key_back-key_bite+offset,snap_floor+0.32],
                 [y+offset,-0.36],[y+tab_t+offset,-0.36]],
                [for(i=[n:-1:0]) edge(i,1)],
                [[y+tab_t+0.46,z0-0.45]]));
}

module snap_key() {
    // Cut the recess into a single key. This leaves both 0.57 mm rails
    // intact without coincident faces at their outer STL edges.
    rail=0.57;
    difference() {
        translate([key_x,0,0]) profile(key_w)
            polygon([[key_front,key_z+0.32],[key_front+0.32,key_z],
                     [key_back-0.45,key_z],[key_back,key_z+0.45],
                     [key_back,key_z+key_h],[key_front,key_z+key_h]]);
        box(key_x-key_w/2+rail,key_back-1.08,step_z,
            key_w-2*rail,1.18,key_z+key_h-step_z+0.1);
    }
}
// A removable keeper backs both tongues. Each shoe slides between the
// side guides. The outer fingers compress toward the middle during entry.
// Squeeze the exposed ends together from inside the bowl to remove it.
shoe_y=key_back+guide_gap+(adaptive_fit?0.03:0)+tab_t+0.14;
module keeper(squeeze=0) {
    function arm(s)=[[8.35,-2.05],[8.35,-6.95],[11.25,-6.95],[11.25,-2.05],
        [12.0,-2.05],[12.0-s,-9.78],[12.78-s,-9.78],[13.56-s,-8.40],
        [13.56-s,-7.97],[12.90-s,-7.97],[12.90,-2.05],[12.90,-0.35]];
    right=arm(squeeze);
    translate([0,-26.71,0]) rotate([90,0,0]) linear_extrude(1.64)
        polygon(concat(right,[for(i=[len(right)-1:-1:0]) [-right[i][0],right[i][1]]]));
    both() box(9.06,shoe_y,-4.75,1.68,-28.21-shoe_y,3.98);
}
module keeper_guides() {
    // Gussets grow from the keyways. A short bridge closes each pocket.
    both() {
        translate([7.57,0,0]) profile(1.16)
            polygon([[-29.33,-12.46],[-28.68,-12.46],[-25.12,-8.61],
                     [-25.12,-2.23],[-29.33,-2.23]]);
        intersection() {
            translate([13.59,0,0]) profile(3.32) polygon([
                [-29.78,-12.55],[-28.72,-12.55],[-25.12,-8.43],
                [-25.12,-2.23],[-29.78,-2.23]]);
            translate([0,-24,0])rotate([90,0,0])linear_extrude(7)
                polygon([[12.14,-12.55],[13.27,-12.55],[15.06,-10.50],
                         [15.06,-2.23],[13.10,-2.23],[13.10,-7.73],
                         [13.85,-7.73],[13.85,-10.38],[12.14,-11.2]]);
        }
        box(7.81,-26.54,-7.61,6.54,1.35,5.27);
    }
}
module installed_keeper() {
    if(button_lock) color(keeper_color) latch_stations() keeper();
}
module raw_lower_ring(tab_offset=0) {
    difference() {
        union() {
            mirror([0,0,1]) ring_blank(false);
            keyway();
            if(include_lid_spring) mirror([0,0,1]) rear_station() rear_socket();
        }
        if(pinned) mirror([0,0,1]) rear_station() rod_hole();
        latch_stations() {
            both() key_cut();
            profile(14.1) polygon([[-32.46,-14.5],[-27,-14.5],[-27,-8.5],[-31.55,-8.5],[-32.46,-9.6]]);
        }
    }
    latch_stations() {
        both() retaining_tab(tab_offset);
        if(button_lock) keeper_guides();
        // The short bridge behind the blade limits pad travel.
        stop_a=asin(button_travel/(catch_z+0.18-pivot_z)); // Keep the stop independent of the replaceable button.
        back=pivot_y+(key_back-pivot_y)*cos(stop_a)+(-0.2-pivot_z)*tan(stop_a)+0.04;
        box(-8.34,back,-2.14,16.68,-28.52-back,1.94);
        both() hull() {
            box(7.12,back,-5.24,1.22,-28.52-back,.2);
            box(4.34,back,-2.14,4,-28.52-back,.18);
        }
    }
    rear_station() {
        if(include_lid_spring) {
            both() mirror([0,0,1]) knuckle(7,4.2);
            both() hinge_stop(false);
        } else both() mirror([0,0,1]) knuckle(6,5.2);
    }
}

module hinge_pin_printable() {
    // Single head so the shaft can actually pass through the three barrels.
    // Keep bearing bores at their original size for existing mouth rings.
    r=hinge_pin_diameter/2;
    axle(-11.55,23.58,r);
    translate([12.01,hinge_y,0]) rotate([0,90,0]) cylinder(h=0.34,r1=r,r2=r-0.18,$fn=40);
    axle(-12.55,1.1,2.15);
}

// The collar prints face down and presses onto two short posts.
// The button latch and both retaining keys remain a single part.
module face_collar() {
    difference() {
        union() {
            y_cyl(-38.88,1.12,9.3,disc_r);
            y_cyl(-37.82,3.22,disc_r);
        }
        // The small front opening flares into a larger bore. Only the
        // upper edge needs extra room when a tall pad tilts into the rim.
        mouth=pad_r+button_face_gap;
        relief=max(0,min(0.94,0.65*button_projection)-button_face_gap+0.06);
        hull() {
            y_cyl(-39.25,0.37,mouth);
            translate([0,0,relief]) y_cyl(-39.25,0.37,mouth);
            y_cyl(-38.21,0.02,7.26);
        }
        y_cyl(-38.20,4.0,7.26);
        both() translate([8.33,0,-2.32]) y_cyl(-37.68,3.4,0.87+collar_fit);
    }
}
// The back of the fixed rim and both keys sit on the same print plane.
// Blind slots span the blade below and the latch above. Their flat roofs
// bridge across X before the outside grows back to the full circle.
module fixed_button_ring() {
    face=-ref_r-button_projection;
    // Two independent roofs. The blade may be thinner than the latch.
    half_slot=7.2/2+0.40;
    stem_roof=stem_face-button_bridge_gap;
    blade_roof=key_back-button_filament_thickness-button_bridge_gap;
    difference() {
        union() {
            y_cyl(face,0.65,disc_r-0.65,disc_r);
            y_cyl(face+0.63,key_back-face-0.63,disc_r);
        }
        // A 45 degree lip narrows the visible seam. The full bore behind
        // it clears the rising top edge of the pad as the catch releases.
        mouth=6.06+button_face_gap;
        depth=7.20-mouth;
        y_cyl(face-0.25,depth+0.25,mouth-0.25,7.20);
        y_cyl(face+depth,key_back-face+0.40,7.20);
        // The pad moves away from both roofs under pressure. Keep the
        // upper bridge flat. Only the lower end needs a relief for the root.
        profile(2*half_slot) polygon([
            [stem_roof,4],[key_back+2,4],[key_back+2,12],[stem_roof,12]]);
        mirror([0,0,1]) profile(2*half_slot) polygon([
            [blade_roof,4],[key_back+2,4],[key_back+2,12],
            [blade_roof-2.85,12],[blade_roof,9.15]]);
        // Hide the guide pockets inside the bezel. A short diagonal
        // bridge connects each key web to the lower arc. From that chord
        // the outer wall grows at 45 degrees to form a full round shoulder.
        both() {
            box(6.63,-34.48,-12,5.37,6.48,12.32);
            hull() for(d=[0,2]) {
                translate([6.63+d,-34.48-d,-12]) cube([5.37,.02,4.10]);
                translate([9.06+d,-34.48-d,-12]) cube([2.94,.02,8.05]);
            }
            hull() for(d=[0,2]) {
                translate([9.06+d,-34.48-d,-3.95]) cube([2.94,.02,4.27]);
            }
        }
    }
    both() {
        // Join the bed lands to the foot, clear of the flexible blade.
        box(4.20,-31.92,-10.85,2.24,1.92,4.90);
        // Web in the original keyway. Grow diagonally at either end.
        difference() {
            hull() {
                box(8.04,-32.12,-3.95,1.04,.18,3.05);
                box(6.54,-34.55,-3.95,2.52,.25,4.42);
            }
            y_cyl(face-0.5,key_back-face+1.0,7.20);
        }
    }
}
module button_carrier() {
    if(fixed_rim) fixed_button_ring();
    both() {
        snap_key();
        if(loose_collar) hull() {
            box(8.04,-32.12,-3.95,1.04,.18,3.05);
            box(7.59,-34.60,-3.95,1.58,2.05,3.05);
        }

        if(loose_collar) translate([8.33,0,-2.32]) {
            y_cyl(-37.28,.45,.56,.87);
            y_cyl(-36.84,2.4,.87);
            // Compressible longitudinal ribs retain the collar.
            for(angle=[0,120,240]) rotate([0,angle,0])
                translate([0.75,0,0]) y_cyl(-36.75,2.08,.22);
        }
        // Link the key to the foot without intruding into its snap shoulder.
        hull() {
            box(5.4,-32.0,-12.65,1.2,2.0,2.15);
            box(8.15,-32.0,-9.6,2.25,2.0,1.8);
        }
    }
    box(-6.48,-32.0,-12.65,12.96,2.0,2.25);
}

// Approximate bending of the short cantilever. The pad and hook rotate as
// one piece. Travel is measured at the locking lip, not at the pad centre.
function press_angle(d)=asin(d/(catch_z+hook_gap-pivot_z));
module rotate_pad(d) {
    translate([0,pivot_y,pivot_z]) rotate([-press_angle(d),0,0])
        translate([0,-pivot_y,-pivot_z]) children();
}
module button_blade(d) {
    t=button_filament_thickness;
    a=press_angle(d);
    n=d==0?1:24;
    function pt(i,s)=let(u=i/n, z=blade_root+(blade_top-blade_root)*u,
        b=a*u*(2-u), f=u*u*(3-u)/2)
        [pivot_y+f*(blade_top-pivot_z)*sin(a)+s*t/2*cos(b),
         z+f*(blade_top-pivot_z)*(cos(a)-1)-s*t/2*sin(b)];
    profile(7.2) polygon(concat([for(i=[0:n]) pt(i,1)],
                               [for(i=[n:-1:0]) pt(i,-1)]));
    profile(7.2) polygon([[-31.78,-10.65],[key_back-0.18,-10.65],
        [key_back-0.18,-10.46],[key_back-t+0.04,-9.48]]);
}

module separate_pad(d) {
    rotate_pad(d) {
        face=-ref_r-button_projection;
        y_cyl(face,0.35,pad_r-0.35,pad_r);
        y_cyl(face+0.32,pad_back-face-0.32,pad_r);
        y_cyl(pad_back-0.15,1.98,6.24,4.48);
        y_cyl(-36.38,1.25,4.48);
        y_cyl(-35.31,2.44,4.48,2.04);
        // Taper into the back of the pad. The stem stays clear of the collar.
        profile(7.2) polygon([
            [-34.0,-3.06],[-31.92,-1.47],[key_back-button_filament_thickness,-1.47],
            [key_back,-1.47],[key_back,14.85],[-30.95,14.85],
            [nose_y,12.99],[nose_y,catch_z+hook_gap],[stem_face,catch_z+hook_gap],
            [stem_face,3.45],[-34.0,2.3]]);
    }
}
// A continuous taper grows out from the rigid latch stem. Its narrow end
// blends into the upper end of the flexure. The annular groove is blind.
module integrated_face() {
    r=button_rim_radius;
    face=ref_r+button_projection;
    groove=pad_r+button_face_gap;
    // Turn the groove into a solid disc so the taper and rim share
    // a single outer edge after STL export.
    difference() {
        hull() {
            box(-3.55,-31.62,-1.55,7.10,0.78,4.87);
            y_cyl(-38.56,0.26,r);
            y_cyl(-39.00,0.44,r-0.44,r);
        }
        rotate([90,0,0]) rotate_extrude(convexity=6)
            polygon([[0,38.48],[groove,38.48],[groove,39.20],[0,39.20]]);
    }
    rotate([90,0,0]) rotate_extrude(convexity=6)
        polygon([[0,38.40],[pad_r,38.40],[pad_r,face-0.34],
                 [pad_r-0.34,face],[0,face]]);
}
// Keep the lower side straight. The upper side needs clearance for
// the tilt of the latch. A 45 degree flare supports the raised face.
// Trim this envelope at the requested height even for a very low cap.
module domed_pad(front) {
    edge=5.94;
    rise=button_dome_rise;
    peak=button_standout;
    radius=rise>0 ? (edge*edge+rise*rise)/(2*rise) : 0;
    function cap_z(r)=rise>0 ? peak-r*r/(radius+sqrt(radius*radius-r*r)) : peak;
    // Give the neck extra room only when projection increases the tilt.
    shift=0.33+min(0.11,max(0,0.05*button_projection+0.25-button_face_gap));
    flare=1.26+2*shift;
    module waist(z,h) {
        translate([0,-shift,z]) cylinder(h=h,r=edge-shift);
    }
    translate([0,front,0]) rotate([90,0,0]) intersection() {
        union() {
            translate([0,0,-1.36]) cylinder(h=1.24,r=6.06);
            hull() {
                translate([0,0,-0.15]) cylinder(h=0.02,r=6.06);
                waist(0.69,0.04);
            }
            waist(0.70,0.55);
            hull() {
                waist(1.23,0.03);
                translate([0,0,flare]) cylinder(h=0.05,r=edge);
            }
            translate([0,0,flare+0.02]) cylinder(h=max(0.1,peak-flare+0.12),r=edge);
        }
        rotate_extrude(convexity=6)
            polygon(concat([[0,-2],[6.3,-2]],
                     [for(i=[13:-1:0]) let(r=6.3*i/13) [r,cap_z(r)]]));
    }
}
module moving_pad(d) {
    if(loose_collar) separate_pad(d);
    else rotate_pad(d) {
        if(fixed_rim) {
            front=-ref_r-button_projection;
            if(domed_button) domed_pad(front);
            else {
                y_cyl(front,0.12,5.94,6.06);
                y_cyl(front+0.10,1.26,6.06);
            }
            hull() {
                box(-3.55,-31.62,-1.55,7.10,0.78,4.87);
                y_cyl(front+1.26,0.09,6.06);
            }
        } else integrated_face();
        profile(7.2) polygon([
            [stem_face,-1.47],[key_back,-1.47],[key_back,14.85],[-30.95,14.85],
            [nose_y,12.99],[nose_y,catch_z+hook_gap],[stem_face,catch_z+hook_gap]]);
    }
}
module compact_cantilever_button(d=0) {
    if(loose_collar) face_collar();
    button_core(d);
}
module button_core(d=0) {
    button_carrier();
    button_blade(d);
    moving_pad(d);
}

// Preloaded bow spring. Each C eye rotates on a round crossbar.
// Geometry is a constant-length circular-arc approximation, not an FEA model.
// Angle q is the half angle subtended by the centre line between journal axes.
function opening(a)=min(max(a,0),stop_angle);
function half_chord(a)=(hinge_y-post_y)*sin(a/2)+post_z*cos(a/2);
function spring_q(c,lo=0,hi=110,k=24)=
    let(m=(lo+hi)/2, r=bow_len*90/(PI*m))
    k==0 ? m : r*sin(m)>c ? spring_q(c,m,hi,k-1) : spring_q(c,lo,m,k-1);

// The mouth faces the rear. Rounded ends cam over the bar during assembly.
module spring_eye() {
    r=eye_radius;
    tip=0.46;
    g=asin((eye_mouth/2+tip)/r);
    if(pinned) difference() {
        circle(r=2.94,$fn=72);
        circle(r=2.02,$fn=72);
    } else offset(r=tip,$fn=24) polygon(concat(
        [for(i=[0:72]) let(t=g+(360-2*g)*i/72) (r+0.01)*[cos(t),sin(t)]],
        [for(i=[72:-1:0]) let(t=g+(360-2*g)*i/72) (r-0.01)*[cos(t),sin(t)]]));
}
module bow(q) {
    R=bow_len*90/(PI*q);
    function edge(i,side)=let(t=q*(2*i/96-1),r=R+side*blade_t/2)
        [R*cos(q)-r*cos(t),r*sin(t)];
    profile(lid_spring_width) {
        // Trim inside the eyes, leaving an uninterrupted bearing surface.
        difference() {
            polygon(concat([for(i=[0:96]) edge(i,1)],[for(i=[96:-1:0]) edge(i,-1)]));
            for(s=[-1,1]) translate([0,s*R*sin(q)]) circle(r=2.24,$fn=56);
        }
        for(s=[-1,1]) translate([0,s*R*sin(q)]) rotate(s*(90-q-22)) spring_eye();
    }
}
// Outward crown with two curled shoulders. A mirror of the inward bow
// would sweep through the pin. The returns keep the crown inside the hinge.
// Construct half the strip, from its centre to the top journal, in YZ.
// Preserve segment lengths. Only the preview uses the deflection model.
module outward_spring(c=undef) {
    n=36;                         // subdivisions per tangent arc
    crown=34;
    turn=106;
    step1=7.85/n;
    step2=2.94*(crown+turn)*PI/(180*n);
    eye_arm=2.80;
    // Normalised tangent changes from a planar elastic strip calculation
    // with rigid eye ends at the closed and maximum journal spans.
    tight=[0,.0902,.1814,.2744,.3703,.4699,.5738,.6723,.7667,.8500,.9172,.9666,1];
    wide =[0,.0763,.1543,.2357,.3223,.4156,.5170,.6172,.7178,.8114,.8916,.9547,1];
    blend=is_undef(c)?0:max(0,min(1,(c-post_z)/(norm([hinge_y-post_y,post_z])-post_z)));
    weights=(1-blend)*tight+blend*wide;
    function weight(i)=let(u=i*6/n,j=min(floor(u),11))
        weights[j]+(u-j)*(weights[j+1]-weights[j]);
    function tangent(i)=i<n ? -crown*i/n : -crown+(crown+turn)*(i-n)/n;
    function advance(i,k)=let(t=tangent(i+.5)+k*weight(i+.5))
        (i<n?step1:step2)*[sin(t),cos(t)];
    function path(k,i=0,p=[0,0],pts=[[0,0]])=i>=2*n ? pts :
        let(v=p+advance(i,k)) path(k,i+1,v,concat(pts,[v]));
    function axis(k)=path(k)[2*n]+eye_arm*[sin(turn+k),cos(turn+k)];
    function bend(lo=0,hi=48,depth=19)=let(k=(lo+hi)/2)
        depth==0 ? k : axis(k)[1]>c ? bend(k,hi,depth-1) : bend(lo,k,depth-1);
    k=is_undef(c)?0:bend();
    endpt=axis(k);
    pts=path(k);
    // Offset along the normal. End the strip inside the wall of each eye.
    function side(i,s)=let(j=abs(i),t=tangent(j)+k*weight(j),
        v=pts[j]+s*blade_t/2*[cos(t),-sin(t)])
        [v[0]-endpt[0],i<0?-v[1]:v[1]];
    profile(lid_spring_width) {
        polygon(concat([for(i=[-2*n:2*n]) side(i,1)],
                       [for(i=[2*n:-1:-2*n]) side(i,-1)]));
        // At the fitting angle the mouths point in the same direction.
        for(s=[-1,1]) translate([0,s*endpt[1]]) rotate(s*(14.5-k)) spring_eye();
    }
}

module printable_internal_lid_spring(a) {
    c=half_chord(a);
    translate([0,hinge_y,0]) rotate([-a/2,0,0])
        translate([0,-(hinge_y-post_y)*cos(a/2)+post_z*sin(a/2),0]) {
            if(spring_direction=="outward") outward_spring(c);
            else bow(spring_q(c));
        }
}
module spring_on_bed(direction=spring_direction) {
    // Always print the uncompressed profile flat. No support inside either eye.
    translate([0,0,lid_spring_width/2]) rotate([0,90,0]) {
        if(direction=="outward") outward_spring();
        else bow(free_half_angle);
    }
}

module on_bed(part) {
    if(part=="button" || part=="button_core") color(look(character)[2])
        rotate([-90,0,0]) translate([0,-key_back,0]) button_core();
    if((part=="button" && loose_collar) || part=="face_collar") color(look(character)[2])
        translate([part=="button"?26:0,0,0]) rotate([90,0,0]) translate([0,38.88,0]) face_collar();
    if(part=="upper_ring") color(look(character)[1])
        translate([0,0,rim_h-0.01]) rotate([180,0,0]) upper_black_ring();
    if(part=="lower_ring") color(look(character)[1])
        translate([0,0,rim_h-0.01]) lower_black_ring();
    if(part=="upper_shell")
        translate([0,0,-split_z]) upper_red_shell();
    if(part=="lower_shell")
        translate([0,0,-split_z]) rotate([180,0,0]) lower_white_shell();
    if(part=="pin") color(pin_color)
        translate([0,-hinge_y,12.55]) rotate([0,-90,0]) hinge_pin_printable();
    if(part=="lid_spring") color(lid_spring_color)
        spring_on_bed();
    if(part=="keeper") color(keeper_color)
        translate([0,5,-26.71]) rotate([-90,0,0]) keeper();
    if(part=="spring_axles") color(spring_axle_color)
        for(i=[-1,1]) translate([0,i*3.4,1.47]) eye_rod();
}
module ring_pair() {
    translate([-42-back_shift,0,0]) rotate([0,0,-90]) on_bed("lower_ring");
    translate([42+back_shift,0,0]) rotate([0,0,-90]) on_bed("upper_ring");
}


// All local coordinates are millimetres. The body looks towards -Y.
// Character palette: shell, mouth, side pad, limb, hand, shoe, trim.
// The first row contains the automatic swatches. Each table drives both
// the OpenSCAD geometry and the matching colour fields in Brepia.
function palette_row(rows,key) =
    let(i=search([key],rows,1,0)[0]) rows[is_num(i)?i:0][1];
function apply_palette(p,chosen,defaults,manual) =
    [for(j=[0:len(p)-1]) manual || chosen[j]!=defaults[j] ? chosen[j] : p[j]];

// @brepia-palette character override_character_colors shell_color ring_color button_color arm_color glove_color shoe_color trim_color
character_swatches = [
    ["pacman", ["#FFCC05", "#151521", "#EE9120", "#FFCC05", "#FF8A1C", "#EB3527", "#8D241C"]],
    ["sonic", ["#1466DC", "#191D31", "#E82C33", "#F2B371", "#F6F4E9", "#E82C33", "#F6F4E9"]],
    ["tails", ["#FFA627", "#191D31", "#DE3032", "#FFA627", "#F6F4E9", "#DE3032", "#F6F4E9"]],
    ["knuckles", ["#DB2237", "#191D31", "#CF2934", "#DB2237", "#F6F4E9", "#CF2934", "#F6F4E9"]],
    ["amy", ["#F86DAB", "#191D31", "#D8294D", "#F1B880", "#F6F4E9", "#D8294D", "#F6F4E9"]],
    ["shadow", ["#222433", "#191D31", "#BB1630", "#222433", "#F6F4E9", "#BB1630", "#F6F4E9"]],
    ["metal", ["#2050B8", "#191D31", "#BF1B33", "#8496B1", "#B6C5D6", "#BF1B33", "#B6C5D6"]],
    ["mario", ["#F7B678", "#191D31", "#844429", "#E32424", "#F6F4E9", "#844429", "#F6F4E9"]],
    ["luigi", ["#F5BD81", "#191D31", "#724836", "#20A744", "#F6F4E9", "#724836", "#F6F4E9"]],
    ["kirby", ["#FF9ABC", "#191D31", "#E3264C", "#FF9ABC", "#FF9ABC", "#E3264C", "#FF9ABC"]],
    ["blinky", ["#EE283E", "#191D31", "#3034A9", "#EE283E", "#F6F4E9", "#3034A9", "#F6F4E9"]],
    ["boo", ["#F6F4E9", "#191D31", "#DB2552", "#F6F4E9", "#F6F4E9", "#DB2552", "#F6F4E9"]],
    ["vader", ["#262731", "#191D31", "#232631", "#353742", "#808693", "#232631", "#808693"]],
    ["trooper", ["#F4F4EF", "#191D31", "#F6F4E9", "#E8ECF4", "#2F3747", "#F6F4E9", "#2F3747"]],
    ["grogu", ["#8BBE82", "#191D31", "#896840", "#B39575", "#8BBE82", "#896840", "#8BBE82"]],
    ["bb8", ["#E9EDF1", "#191D31", "#F0821C", "#F59123", "#A1A7B2", "#F0821C", "#A1A7B2"]],
    ["eve", ["#F6F4E9", "#191D31", "#68D9E7", "#CCD1DD", "#F6F4E9", "#68D9E7", "#F6F4E9"]],
    ["bender", ["#9DAABB", "#191D31", "#657284", "#697582", "#BDC9D3", "#657284", "#BDC9D3"]],
    ["cat", ["#E89547", "#191D31", "#F6E6CE", "#E89547", "#FFEAD2", "#F6E6CE", "#FFEAD2"]],
    ["pup", ["#BD7649", "#191D31", "#FFD09A", "#9D5639", "#633B2F", "#FFD09A", "#633B2F"]],
    ["panda", ["#F5EFE1", "#191D31", "#303040", "#252538", "#292938", "#303040", "#292938"]],
    ["frog", ["#74BE51", "#191D31", "#77BC54", "#74BE51", "#D7E488", "#77BC54", "#D7E488"]],
    ["bunny", ["#FDF3EE", "#191D31", "#F3C3CF", "#EADDE0", "#F5A0AD", "#F3C3CF", "#F5A0AD"]],
    ["cyclops", ["#94C244", "#191D31", "#69518E", "#94C244", "#F9EEE6", "#69518E", "#F9EEE6"]],
    ["vamp", ["#CEBBDF", "#191D31", "#353244", "#414052", "#F5E5D2", "#353244", "#F5E5D2"]],
    ["dragon", ["#47AE95", "#191D31", "#25596B", "#37957E", "#FAD881", "#25596B", "#FAD881"]],
    ["zombie", ["#86B390", "#191D31", "#715448", "#60577E", "#86B390", "#715448", "#86B390"]],
    ["unicorn", ["#FFF0F1", "#191D31", "#CA96D8", "#EFABDC", "#FFE9AD", "#CA96D8", "#FFE9AD"]],
    ["viking", ["#F0AF72", "#191D31", "#774E2F", "#7C4930", "#F8E8B4", "#774E2F", "#F8E8B4"]],
    ["wall_e", ["#E79C26", "#353942", "#919CA2", "#686F78", "#A1ABB0", "#363944", "#202932"]],
    ["droid", ["#E5EAF1", "#25365A", "#2D72CD", "#F1F4F7", "#4278BD", "#E4EAF4", "#21509E"]],
    ["crew", ["#E0273D", "#510D25", "#AA1C33", "#A51931", "#F3314B", "#DF2940", "#81132C"]],
    ["mouse", ["#8FA6C7", "#293344", "#F59D9B", "#768EAB", "#EAB2A2", "#6D84A4", "#4A607D"]]
];

function character_palette(t) = palette_row(character_swatches,t);
function look(t) = apply_palette(character_palette(t),
    [shell_color, ring_color, button_color, arm_color, glove_color, shoe_color, trim_color],
    character_swatches[0][1], override_character_colors);
function arm_on(t)=arms=="on" || (arms=="auto" && !is_in(t,["crew","blinky","bb8"]));
function leg_on(t)=legs!="off";
function is_in(t,group)=is_num(search([t],group)[0]);
function ear_type(t)=ears!="auto"?ears:
    is_in(t,series_items("sonic"))?"quills":
    is_in(t,["mario","luigi"])?"cap":
    is_in(t,["grogu","pup","frog","bunny","bender","viking","unicorn"]) ? t :
    is_in(t,["vamp","cat"])?"pointed":
    is_in(t,["dragon","cyclops"])?"horns":
    is_in(t,["mouse","panda"])?"round":"off";
function one_piece(t)=is_in(ear_type(t),["cap","bender","unicorn","viking"]);
function hand_type(t)=arm_style!="auto"?arm_style:
    is_in(t,["wall_e","droid","metal","bender","eve","trooper"])?"claw":t=="knuckles"?"spike":"glove";
function shoe_type(t)=footwear!="auto"?footwear:
    is_in(t,series_items("sonic"))?"speed":t=="wall_e"?"tread":is_in(t,["crew","panda","pup","cat","bunny","kirby","frog","boo","blinky","grogu","bb8","eve"])?"soft":"shoe";
function twin(t)=tails_style=="auto"?t=="tails":tails_style=="twin";
module head_parts(t){
    if(one_piece(t)) accessory(t,"ear"); else both() accessory(t,"ear");
}


function ear_on(t)=ear_type(t)!="off";
module oval(x,y,rx,ry,angle=0) {
    translate([x,y]) rotate(angle) scale([rx,ry]) circle(1,$fn=$bb_catalog?22:48);
}
module capsule2d(x,y,w,h,r) {
    translate([x,y]) offset(r=r,$fn=$bb_catalog?14:28) square([w-2*r,h-2*r],center=true);
}
// Project the artwork onto the external skin. Every stroke grows out
// of the shell. Successive depths make the details readable in one colour.
module paint(c,tilt,az,d) {
    color(c) intersection() {
        rotate([0,0,az]) rotate([90-tilt,0,0]) translate([0,0,20])
            linear_extrude(40,convexity=8) children();
        rotate_extrude(convexity=4,$fn=$bb_catalog?44:$fn) polygon($bb_catalog ? gallery_profile(ball_r+d) : concat(
            [for(i=[0:32]) arc_pt(ball_r+d,i)],
            [for(i=[32:-1:0]) arc_pt(ball_r-0.20,i)]));
    }
}
module details(t,top) {
    series_art(t,top);
    if(t=="pacman" && top) {
        for(a=[-20,20]) {
            paint(eye_color,28,a,0.68) difference(){
                oval(0,0,5.25,10);
                polygon([[0,1],[7,4.7],[7,-2.3]]);
            }
        }
    }
    if(t=="crew" && top) {
        paint(eye_color,29,0,0.46) capsule2d(0,0,54,30,13);
        paint("#306883",29,0,0.81) capsule2d(0,0,48,24,10.8);
        paint("#81DFF2",29,0,1.14) capsule2d(0,2.4,45,17.4,8.4);
        paint("#F6FFFF",29,0,1.40) capsule2d(-8,6,17,4.7,2.1);
    }
    if(t=="wall_e") {
        if(top){
            paint("#292F36",30,0,0.38) capsule2d(0,-1,22,10,3);
            for(a=[-1,1]) {
                paint("#363841",30,20*a,0.64) rotate(13*a) capsule2d(0,0,27,26,8);
                paint("#B6B6A9",30,20*a,0.98) rotate(13*a) capsule2d(0,0,23,22,7);
                paint("#192332",30,20*a,1.24) circle(9);
                paint("#F3F4DA",30,20*a,1.53) oval(-3,3,2.3,2.3);
            }
        } else {
            paint("#443B30",29,0,0.4) capsule2d(0,0,37,15,2);
            paint("#97A4AA",29,0,0.7) for(x=[-13:5:-3]) translate([x,0])square([2.4,9],center=true);
            paint("#ED4335",29,0,0.8) oval(10,0,4,4);
        }
    }
    if(t=="droid") {
        if(top) {
            for(a=[0:45:315]) if(!ear_on(t) || (a!=90 && a!=270)) paint("#21509E",61,a,0.42) polygon([[-6,-11],[6,-11],[3,8],[-3,8]]);
            paint("#21509E",29,0,0.58) capsule2d(-1,0,32,24,3);
            paint("#172434",29,0,0.94) circle(10);
            paint("#EB5141",29,0,1.26) oval(2,0,3.8,3.8);
            paint("#21509E",21,39,0.56)circle(7);
            paint("#1CD5F2",21,39,0.89)circle(4);
            paint("#21509E",21,-39,0.55)for(y=[-6:4:6]) translate([0,y])square([13,2.4],center=true);
        } else {
            paint("#21509E",28,0,0.55)for(y=[-9,-3,3]) capsule2d(0,y,28,4,1.8);
            for(a=[-39,39]) paint("#21509E",27,a,0.50) capsule2d(0,0,7,23,2);
        }
    }
    if(t=="mouse" && top){
        for(a=[-24,24]){
            paint(eye_color,32,a,0.69) oval(0,0,4.4,6.6);
            paint(highlight_color,32,a,0.99) oval(-1,2.3,1.7,1.9);
            paint("#F6A2AD",18,1.45*a,0.48) oval(0,0,6,3.3);
        }
        paint("#3D3446",17,0,0.85) oval(0,0,6.4,4.3);
    }
}

// Mounts on +X. Mirror the finished part for the other side. The peg
// holes slope outwards. Feed 12 mm of 1.75 mm filament from the inner end.
module mount(kind) {
    if(kind=="arm") translate([0,0,-26]) rotate([0,90,0]) children();
    else if(kind=="leg") translate([18,0,0]) rotate([180,0,0]) children();
    else translate([22,0,0]) children();
}
// Follow the inner surface at the end of a 12 mm retaining pin.
// Position the far end of the inclined 12 mm cross pin against the inner wall.
// These limits include the slope of each roof and the radius of the filament.
function inset(kind)=kind=="arm" ? (crown_profile=="dome"?27.30:crown_profile=="coarse"?33.40:37.12)-arm_pin_relief :
    let(x=kind=="leg"?18:22, at_r=sqrt(x*x+36))
    lookup(at_r,cavity_profile())-2.55;
module pin_path(kind) {
    translate([0,0,inset(kind)]) rotate([kind=="arm" && crown_profile=="dome"?14:12,0,0]) children();
}
module post(kind,socket=false) {
    c=kind=="arm" ? (socket?0.13:0.13-arm_gap) : (socket?peg_gap:0);
    z=inset(kind);
    mount(kind) difference(){
        translate([0,0,z-3.5])linear_extrude(
            socket ? (crown_profile=="dome"?56-z:23) :
            kind=="arm" ? 51.75-z : crown_profile=="dome"?54-z:19)
            offset(delta=c) polygon([[-3,-4],[3,-4],[3,2],[1,4],[-1,4],[-3,2]]);
        if(!socket) pin_path(kind) y_cyl(-6,12,kind=="arm"?1.00:1.04);
    }
}
// A radial axis keeps the shoulder concentric with the ball as it turns.
// The annular bearing gives the cross pin a flat seat even under a steep dome.
arm_tilt=asin(26/ball_r);
round_seat=crown_profile=="dome"?39.35:crown_profile=="coarse"?43.0:46.80;
round_pin=round_seat-2.17-arm_pin_relief;
module radial_mount(a=0) {
    rotate([0,arm_tilt,0]) rotate([a,0,0]) rotate([0,90,0]) children();
}
module arm_bearing() {
    radial_mount() translate([0,0,round_seat]) cylinder(r=6.4,h=49.3-round_seat);
}
module radial_pin_path() {
    translate([0,0,round_pin]) rotate([12,0,0]) children();
}
module round_arm(t) {
    color(look(t)[3]) radial_mount() difference() {
        translate([0,0,round_pin-3.5]) cylinder(r=4,h=56.5-round_pin);
        radial_pin_path() y_cyl(-6,12,1);
    }
    difference(){
        hand(t);
        sphere(r=ball_r+0.18);
    }
}
module turn_arm(a) {
    rotate([0,arm_tilt,0]) rotate([a,0,0]) rotate([0,-arm_tilt,0]) children();
}

// A flat underside for printing and a tapered nose for insertion.
module arm_key(){
    module station(y,r,top=0.855) {
        translate([0,y,0]) rotate([90,0,0]) linear_extrude(0.02)
            polygon([[-0.60,-0.65],[0.60,-0.65],[r,-0.10],[r,0.10],
                     [0.47,top],[-0.47,top],[-r,0.10],[-r,-0.10]]);
    }
    hull(){station(-4.61,0.99);station(4.9,0.89);}
    hull(){station(4.9,0.89);station(6.05,0.67,0.80);}
    box(-2.10,-6.0,-0.65,3.10,1.45,1.35);
}
module arm_keys(){
    for(x=[-4,4]) translate([x,0,0.65]) arm_key();
}
module arm_retainer(a=arm_angle) {
    module key(){
        if(arm_lock=="printed") color(keeper_color) arm_key();
        else color(keeper_color) y_cyl(-6,12,0.875);
    }
    if(shoulder_joint=="cylinder") radial_mount(a) radial_pin_path() key();
    else mount("arm") pin_path("arm") key();
}
module sockets(t,top) {
    if(top && ear_on(t)) both() post("ear",true);
    if(!top && arm_on(t)) both() {
        if(shoulder_joint=="cylinder") radial_mount() translate([0,0,round_seat-1])
            cylinder(r=4+cylinder_gap,h=54-round_seat);
        else post("arm",true);
    }
    if(!top && leg_on(t)) both() post("leg",true);
}
module dressed(t,top) {
    union(){
        color(look(t)[0]) difference(){
            union(){
                raw_shell(top);
                if(!top && arm_on(t) && shoulder_joint=="cylinder") mirror([0,0,1]) both() arm_bearing();
            }
            if(top) sockets(t,true);
            else mirror([0,0,1]) sockets(t,false);
        }
        details(t,top);
    }
}
module upper_red_shell(top=true){dressed(character,top);}
module lower_white_shell(){mirror([0,0,1]) dressed(character,false);}
// Plane off the last 0.01 mm of the common print face. Coincident
// socket and skirt edges otherwise collapse when exported to binary STL.
module flat_seat(){
    intersection(){
        children();
        box(-60,-60,-5,120,120,rim_h+5-0.01);
    }
}
module upper_black_ring(){flat_seat() raw_upper_ring();}
module lower_black_ring(tab_offset=0){
    mirror([0,0,1]) flat_seat() mirror([0,0,1]) raw_lower_ring(tab_offset);
}
module blob(pos,size) {translate(pos) scale(size) sphere(1,$fn=$bb_catalog?20:accessory_resolution);}
module bar(a,b,r,s) {hull(){blob(a,[r,r,r]);blob(b,[s,s,s]);}}
// The outside faces of both jaws and the shoulder share a print plane.
// Jaw profiles are in the YZ plane. The pivot accepts the standard hub.
claw_face = 67;
module robot_claw(p) {
    module pad(y,z,r,depth) {
        translate([claw_face-depth,y,z]) rotate([0,90,0])
            cylinder(h=depth,r=r,$fn=$bb_catalog?24:48);
    }
    module jaw() {
        translate([claw_face-9.6,0,0]) rotate([90,0,90])
            linear_extrude(9.6,convexity=6)
                offset(r=1.1,$fn=20) offset(delta=-1.1)
                    polygon([[1,0],[7,0],[12,-5],[12,-12.5],[5,-18],
                             [2.7,-18],[2.7,-14],[6.8,-10.5],[6.8,-7],[1,-4]]);
    }
    // A bevel separates the wrist disc from the jaw and forearm colours.
    difference() {
        union() {
            color(p[3]) {
                shaft(40,18,6.6);
                hull() {
                    pad(0,-26,7.15,12);
                    pad(-6,-37,5.5,10);
                }
            }
            color(p[4]) translate([0,-6,-37]) rotate([-32,0,0]) {
                jaw();
                mirror([0,1,0]) jaw();
            }
        }
        color(p[6]) translate([claw_face-2,-6,-37]) rotate([0,90,0])
            cylinder(h=2.4,r1=7.45,r2=9.85,$fn=48);
    }
    color(p[6]) difference() {
        pad(-6,-37,7.8,13);
        translate([claw_face-1.6,-6,-37]) rotate([0,90,0])
            cylinder(h=2.2,r=3.9,$fn=6);
    }
}

module spiked_glove(p) {
    color(p[3]) {
        bar([40,0,-26],[56,-1,-26],6.8,5.9);
        bar([56,-1,-26],[62,-12,-29],5.9,5.9);
    }
    color(p[6]) translate([61.2,-9,-28]) rotate([75,0,28])
        rotate_extrude(convexity=4,$fn=44)
            polygon([[0,-3.3],[7.3,-3.3],[8.6,-2],[8.6,2],[7.3,3.3],[0,3.3]]);
    color(p[4]) {
        blob([66,-18.5,-30],[10.8,10.6,10.8]);
        // A curled thumb clears the two knuckles even on the rotating arm.
        bar([59.6,-17,-28],[60.1,-23,-31.5],5,4.7);
        for(i=[-1:1]) bar([66,-24,-31+i*5.2],[71,-22,-31+i*5.2],4.6,4.25);
        for(s=[-1,1]) {
            base=[66+s*4.75,-25,-25.5];
            tip=[66+s*6.2,-36,-20];
            bar(base,tip,4.2,1.15);
        }
    }
}

module hand(t) {
    p=look(t);
    if(hand_type(t)=="claw") robot_claw(p);
    else if(hand_type(t)=="spike") spiked_glove(p);
    else {
        color(p[3]) {
            bar([40,0,-26],[56,-2,-26],6.8,5.6);
            bar([56,-2,-26],[62,-12,-29],5.6,5.6);
        }
        color(p[6]) translate([61,-10,-28]) rotate([75,0,28]) cylinder(h=5,r=8,center=true,$fn=40);
        color(p[4]){
            blob([65,-17,-30],[9.2,10.5,10.3]);
            blob([59,-20,-25],[5.3,6.6,5.9]);
            for(i=[-1:1]) blob([65,-24,-30+i*5],[6.4,4.7,4.2]);
        }
    }
}
module boot(t) {
    p=look(t);
    if(twin(t)) fox_tail(t);
    // Optional heel runners give the open head a wider support polygon.
    if(long_heels || twin(t)) color(shoe_type(t)=="soft"?p[5]:p[6]) hull(){
        translate([shoe_type(t)=="tread"?20:18,4,-75]) cylinder(h=7,r=10);
        translate([shoe_type(t)=="tread"?20:18,is_in(ear_type(t),["cap","viking"])?43:32,-75]) cylinder(h=3.5,r=8);
    }
    if(shoe_type(t)=="tread"){
        color(p[3]) bar([18,0,-42],[20,0,-58],9,10);
        color(p[5]) hull()for(y=[-14,13])blob([20,y,-64],[12.5,11,14]);
        color(p[6]) for(y=[-17:7:18])translate([20,y,-71])cube([26,4.4,10],center=true);
        color(p[3]) for(y=[-14,0,14])translate([31,y,-65])rotate([0,90,0]) cylinder(h=3.6,r=5.1);
    } else if(shoe_type(t)=="soft"){
        color(p[5]) hull(){
            blob([18,0,-42],[12,13,9]);blob([18,-3,-67],[14.5,19,14]);
        }
    } else {
        color(p[3]) bar([18,0,-43],[18,0,-59],7.8,7.6);
        color(p[6]) translate([18,0,-59.5]) cylinder(h=5,r=10.4);
        color(p[5]) hull(){
            blob([18,1,-65],[12.5,14.4,11.8]);
            blob([19,-16,-67],[14.3,16,11]);
        }
        if(shoe_type(t)=="speed") shoe_band(t);
        color(p[6]) hull()for(y=[-16,1])
            translate([y<0?19:18,y,-76]) scale([1,y<0?1.13:1.04,1]) cylinder(h=4,r=y<0?14.1:12.4);
    }
}
module ear(t) {
    p=look(t);
    if(one_piece(t)) crown(t);
    else if(is_in(ear_type(t),["pup","grogu","frog","bunny"])) custom_ears(t);
    else if(ear_type(t)=="quills") speed_crest(t);
    else if(ear_type(t)=="horns") horns(t);
    else if(ear_type(t)=="pointed"){
        color(p[0]) hull(){
            blob([22,0,43],[10,8,7]);blob([32,1,71],[2,2,3]);
        }
        color(p[4]) hull(){
            blob([23,-5,49],[5,3.5,4]);blob([30,-2,64],[1.8,1.8,2]);
        }
    } else {
        color(p[0]) blob([25,0,52],[14,8,16]);
        color(p[4]) blob([25,-5.5,53],[10,3.7,11]);
    }
}
module accessory(t,kind) {
    p=look(t);
    // Keep the peg and both cut faces in the same filament as the soft foot.
    soft_foot=kind=="leg" && shoe_type(t)=="soft";
    mount_color=soft_foot?p[5]:kind=="ear"?p[0]:p[3];
    union(){
        color(mount_color) if(kind=="ear" && one_piece(t)) both() post(kind); else post(kind);
        difference(){
            if(kind=="ear") ear(t);
            if(kind=="arm") translate([0,0,-26]) rotate([arm_angle,0,0]) translate([0,0,26]) hand(t);
            if(kind=="leg") boot(t);
            color(mount_color) sphere(r=50.18);
            if(kind=="ear" && one_piece(t)) color(p[0]) intersection(){sphere(r=52.1);box(-62,-65,0,124,52,80);}
            color((soft_foot || t=="crew")?p[5]:p[6]) box(-95,-65,-105,190,130,30);
        }
    }
}
module on_head(t,a) {
    lid(a){
        color(look(t)[1]) upper_black_ring();
        dressed(t,true);
        if(ear_on(t)) head_parts(t);
    }
}
module on_body(t,d) {
    mirror([0,0,1]) dressed(t,false);
    color(look(t)[1]) lower_black_ring();
    color(look(t)[2]) latch_stations() compact_cantilever_button(d);
    if(ms_active && arm_on(t)){
        ms_mounted();
        both() arm_retainer(ms_arm_a);
    }else if(arm_on(t)) both() {fitted_hand(t);arm_retainer();}
    if(show_sign_storage || display_mode=="sign_storage") ms_stored(5);
    if(leg_on(t)) both() accessory(t,"leg");
    installed_keeper();
}
module buddy(t,a) {
    on_head(t,a);
    on_body(t,button_travel*button_press/100);
    color(pin_color=="#8C96A6" ? "#9397A2" : pin_color) rear_station() hinge_pin_printable();
    if(include_lid_spring) color(lid_spring_color) rear_station() printable_internal_lid_spring(a);
    installed_rods(a);
}
// The gallery is a small display model. Keep the datums, colours and facial
// relief from the printable parts. Leave internal pins and cavities out.
function gallery_group(mode,t) =
    mode=="gallery_original" ? "original" :
    mode=="gallery_sonic" ? "sonic" :
    mode=="gallery_arcade" ? "arcade" :
    mode=="gallery_space" ? "space" :
    mode=="gallery_animals" ? "animals" :
    mode=="gallery_legends" ? "legends" :
    mode!="gallery" ? "" :
    gallery_series!="auto" ? gallery_series :
    is_in(t,series_items("sonic")) ? "sonic" :
    is_in(t,series_items("arcade")) ? "arcade" :
    is_in(t,series_items("space")) ? "space" :
    is_in(t,series_items("animals")) ? "animals" :
    is_in(t,series_items("legends")) ? "legends" : "original";

function gallery_profile(r)=concat([[0,split_z]],[for(i=[0:2:32]) arc_pt(r,i)]);
module gallery_dome(r){
    rotate_extrude(convexity=3,$fn=44) polygon(gallery_profile(r));
}

module display_buddy(t,a){
    $fn=28;
    $bb_catalog=true;
    p=look(t);
    module half(top) {
        color(p[0]) gallery_dome(ball_r);
        color(p[1]) cylinder(h=split_z+0.02,r=band_r,$fn=48);
        details(t,top);
    }
    mirror([0,0,1])half(false);
    lid(a){
        half(true);
        if(ear_on(t)) {
            if(one_piece(t)) ear(t); else both() ear(t);
        }
    }
    color(p[2]) latch_stations() translate([0,-47,0]) rotate([90,0,0]){
        cylinder(h=3.5,r=10.4);
        cylinder(h=5,r=6.1);
    }
    if(arm_on(t)) both()
        if(shoulder_joint=="cylinder") turn_arm(arm_angle) hand(t);
        else translate([0,0,-26]) rotate([arm_angle,0,0]) translate([0,0,26]) hand(t);
    if(leg_on(t)) both() boot(t);
}

// Print the mechanical arms face down. Keep the keyed peg or the
// pivot bore upright and the original pose for fixed shoulders.
module arm_on_bed(pivot=false) {
    if(hand_type(character)=="claw")
        translate([-20,0,claw_face]) rotate([0,90,0]) children();
    else
        translate([20,0,pivot?-53.35:3.5-inset("arm")]) rotate([0,-90,0]) children();
}
module pair(kind){
    assert(kind=="leg"?leg_on(character):kind=="ear"?ear_on(character):arm_on(character),"Enable this accessory first.");
    if(kind=="ear" && one_piece(character)) translate([0,0,-(inset(kind)-3.5)]) accessory(character,kind);
    else both() single_part(kind);
}
module single_part(kind){
    if(kind=="leg") translate([2,0,75]) accessory(character,kind);
    else if(kind=="arm" && shoulder_joint=="cylinder") {
        if(hand_type(character)=="claw") arm_on_bed() round_arm(character);
        else translate([48,0,3.5-round_pin]) rotate([0,-90-arm_tilt,0]) round_arm(character);
    }
    else if(kind=="arm") arm_on_bed() accessory(character,kind);
    else if(is_in(ear_type(character),["grogu","pup"])) difference(){
        translate([2,0,character=="grogu"?-24.65:-16.7]) accessory(character,kind);
        color(look(character)[0]) box(-95,-100,-50,190,200,50);
    } else if(ear_type(character)=="quills" && character!="tails") difference(){
        // On the cheeks of the crest the flat contact patch also keeps
        // the transverse pin channel close to vertical during printing.
        translate([2,0,character=="knuckles"?17.2:11.05]) rotate([90,0,0]) accessory(character,kind);
        color(character=="knuckles"?look(character)[0]:character=="metal"?look(character)[4]:skin)
            box(-95,-100,-50,190,200,50);
    } else translate([0,0,-(inset(kind)-3.5)]) accessory(character,kind);
}
// The faces are shallow solids following the skin. Flat colour changes
// are separated in depth to keep the expression in a single-material print.
ivory=ivory_color; ink_blue=ink_color; skin=skin_color; ruby=red_detail_color; gold=gold_detail_color;
module series_art(t,top){
    if(is_in(t,series_items("arcade"))) arcade(t,top);
    if(is_in(t,series_items("legends"))) legends(t,top);
    if(is_in(t,series_items("animals"))) animal(t,top);
    if(is_in(t,series_items("space"))) space(t,top);
    if(is_in(t,series_items("sonic"))) speed_face(t,top);
}
module eye_pair(c,az,y,rx,ry,depth,slant=0,tilt=28){
    paint(c,tilt,0,depth) for(i=[-1,1]) oval(i*az,y,rx,ry,i*slant);
}
module speed_face(t,top){
    bot=t=="metal"; fox=t=="tails"; amy=t=="amy"; red=t=="knuckles"; dark=t=="shadow";
    p=look(t); muzzle=bot?p[4]:fox?ivory:skin;
    if(top){
        // Brow, eye whites, iris and muzzle use four slots including the shell.
        eye_pair(bot?ink_blue:ivory,fox?12:11,3,fox?10:12.4,fox?14:15,0.65,amy?-7:-23);
        eye_pair(bot?ruby:ink_blue,9.4,0,3.8,9,1.08,-7);
        eye_pair(ivory,8.5,4.0,1.55,2.4,1.38);
        paint(muzzle,28,0,1.47) hull() for(i=[-1,1]) oval(10*i,-11.2,12.6,6.35);
        paint(ink_blue,28,0,2.35) oval(0,-6.8,5.1,3.25);
        if(fox) paint(ivory,28,0,0.86) for(i=[-1,1]) scale([i,1]) polygon([[12,-4],[30,1],[26,-5],[32,-6],[19,-13],[14,-12]]);
        if(amy) paint(ink_blue,28,0,1.05)for(i=[-1,1])scale([i,1]) for(a=[0,5])hull(){oval(19,8+a,1.25,1.25);oval(25,11+a,1.2,1.2);}
        if(dark || red || bot) paint(bot?p[4]:dark?ruby:p[0],28,0,1.20)
            for(i=[-1,1])scale([i,1]) polygon([[0.8,6],[24,18],[25,14],[1.7,1]]);
        if(!fox && !red && !bot) paint(dark?ruby:p[0],28,0,1.31)
            polygon([[-9,19],[0,9],[10,19],[6,22],[-7,22]]);
    } else {
        if(bot){
            paint(ink_blue,26,0,0.68)circle(14);
            paint(p[4],26,0,0.95)difference(){circle(12);circle(9);}
            paint(ruby,26,0,1.32)circle(5.5);
        } else if(red) paint(ivory,25,0,0.8)mirror([0,1])difference(){oval(0,6,24,16);oval(0,13,25,16);}
        else if(dark || fox)paint(ivory,27,0,0.8)mirror([0,1]) polygon([[-17,13],[0,9],[17,13],[11,4],[17,4],[7,-9],[5,-5],[0,-16],[-6,-5],[-7,-9],[-17,4],[-11,4]]);
        else if(amy) {
            paint(ruby,27,0,0.73)oval(0,0,21,15);
            paint(ivory,27,0,1.08) for(i=[-1,1])oval(3.2*i,1,5,8,32*i);
        } else paint(skin,28,0,0.7)oval(0,0,15,16);
    }
}
module speed_crest(t){
    p=look(t); fox=t=="tails"; amy=t=="amy"; dark=t=="shadow";
    color(p[0]) blob([24,2,46],[11,10,9]);
    if(t!="knuckles"){
        color(p[0]) hull(){
            blob([25,-1,46],[12,9.4,9]); blob([fox?39:34,0,fox?72:62],[2.5,2.3,3]);
        }
        color(fox?ivory:t=="metal"?p[4]:skin) hull(){
            blob([26,-8.4,48],[7,3.3,5]); blob([fox?36:32,-3,fox?66:58],[1.6,1.8,2]);
        }
    }
    if(amy)color(ruby)bar([16,-7,47],[18,-6,53],3.7,3.8);
    if(!fox) {
        color(p[0]) hull(){
            blob([24,4,46],[10,9,8]);blob([39,6,34],[11,11,11]);
            blob([dark?62:amy?51:65,22,dark?54:amy?21:39],[2,3,3]);
        }
        if(dark) color(ruby) hull(){
            blob([38,-3.6,35],[5,2.8,4]);blob([59,18,53],[1.7,2.4,2]);
        }
        color(p[0]) hull(){
            blob([39,6,33],[11,10,10]);blob([50,10,25],[8,9,8]);
            blob([amy?54:64,t=="knuckles"?23:18,t=="knuckles"?2:dark?30:14],[t=="knuckles"?5:2,3,3]);
        }
        if(t=="knuckles")color(p[0]) hull(){
            blob([35,0,38],[10,10,10]);blob([52,-6,26],[8,8,9]);blob([61,-22,4],[5,6,7]);
        }
    }
}
module fox_tail(t){
    color(look(t)[0]) {
        bar([18,30,-71],[33,48,-53],4.6,10);
        bar([33,48,-53],[50,55,-35],10,13);
    }
    color(ivory)bar([50,55,-35],[64,59,-12],13.15,2.3);
}
module shoe_band(t){
    color(look(t)[4]) hull(){
        blob([19,-15,-65],[14.65,4.1,10.3]);
        blob([19,-11,-65],[14,3,10.9]);
    }
    color(gold) translate([32.4,-12,-64]) rotate([0,90,0]) cylinder(r=3.7,h=2.3,$fn=32);
}
module horns(t){
    color(look(t)[4]){
        bar([22,0,44],[35,0,57],10,6);
        bar([35,0,57],[34,0,71],6,1.8);
    }
}
// Arcade
module badge(c,x,y,rx,ry,z=0.65,a=0){paint(c,28,0,z)oval(x,y,rx,ry,a);}
module stripe(c,w,h,y,d,angle=0){paint(c,28,0,d)rotate(angle)capsule2d(0,y,w,h,min(w,h)*0.43);}
module buttons(c,x,y,r,d){eye_pair(c,x,y,r,r,d);}
module pupils(x,y=1,k=1,slant=0){
    eye_pair(ink_blue,x,y,4.1*k,7.3*k,1.08,slant);
    eye_pair(ivory,x-0.8,y+2,1.45*k,2.1*k,1.42);
}
module arcade(t,top){
    p=look(t); plumber=t=="mario" || t=="luigi";
    if(plumber){
        if(top){
            eye_pair(ivory,10,3,7,10,0.64);
            pupils(9,3,0.93);
            eye_pair("#4A2921",10,14,7,2,0.68,-7);
            paint("#4A2921",28,0,1.46) for(i=[-1,1])scale([i,1]) {
                oval(10,-10,11,4,10);
                for(x=[6:4:16])oval(x,-11+(x-10)/4,4,4);
                polygon([[10,-9],[22,-6],[18,-12]]);
            }
            badge(p[0],0,-6,8.4,6.1,3.8);
        } else {
            paint("#2657B6",28,0,0.8) {
                capsule2d(0,4,44,21,5);
                for(i=[-1,1])translate([i*16,-9])rotate(i*14)square([8,17],center=true);
            }
            buttons(gold,14,-1,3.2,1.18);
        }
    }
    if(t=="kirby" && top){
        eye_pair(ink_blue,10,1,5,12,0.72);
        eye_pair("#485FC8",10,-5,3.45,4.2,1.1);
        eye_pair(ivory,10,6,3,4.1,1.35);
        eye_pair("#ED467C",22,-7,5.5,2.7,0.6);
    }
    if(t=="blinky"){
        if(top){
            eye_pair(ivory,14,1,11,14,0.72);
            paint("#2849BD",28,0,1.28)for(i=[-14,14])translate([i+4,0])square([10,12],center=true);
        } else paint(ink_blue,28,0,0.7)for(i=[-24:12:24]) translate([i,3]) polygon([[-5,4],[0,-4],[5,4]]);
    }
    if(t=="boo"){
        if(top){
            pupils(9,1,0.86);
            eye_pair(ink_blue,10,10,9,1.9,1.42,19);
            eye_pair("#FFA2AD",22,-7,5.5,2.8,0.6);
        } else {
            badge("#851936",0,-4,21,11);
            badge("#EF4181",0,3,10,11,1.08);
            paint(ivory,28,0,1.33) for(i=[-15,-8,8,15])translate([i,-10])polygon([[-3,-1],[3,-1],[0,6]]);
        }
    }
}
module cap(t){
    fabric=t=="mario"?"#E32635":t=="luigi"?"#159348":look(t)[0];
    color(fabric){
        blob([0,1,45],[40,36,17]);
        blob([0,-27,43],[37,25,4.1]);
    }
    if(t=="mario" || t=="luigi"){
        color(ivory) blob([0,-31,52],[10,4.5,9]);
        color(fabric) translate([0,-35.6,52])rotate([90,0,0])translate([0,0,-2.8])linear_extrude(3.2)
          if(t=="mario")polygon([[-6,-5],[-6,5],[-3,5],[0,1],[3,5],[6,5],[6,-5],[3,-5],[3,1],[0,-3],[-3,1],[-3,-5]]);
          else polygon([[-4,5],[-1,5],[-1,-2],[4,-2],[4,-5],[-4,-5]]);
    }
}
module space(t,top){
    p=look(t); steel="#8F9DAF"; navy="#101624";
    if(t=="trooper" || t=="vader"){
        dark=t=="vader";
        if(top){
            stripe(dark?steel:navy,59,3.8,13,0.65);
            eye_pair(dark?steel:navy,14,2,13,6.9,0.76,14);
            if(dark)eye_pair(navy,14,2,11,5.4,1.14,14);
            paint(dark?steel:navy,28,0,1.2)polygon([[-10,-15],[0,-4],[10,-15]]);
            paint(dark?navy:steel,28,0,1.54)for(i=[-1,0,1]) translate([4*i,-12.1])square([1.7,4.4],center=true);
            buttons(steel,23,-10,3.6,0.68);
        } else {
            paint(navy,28,0,0.6)capsule2d(0,0,31,20,3);
            paint(steel,28,0,1.0)for(x=[-10,-5,0,5,10])translate([x,3])square([3,8],center=true);
            stripe(dark?ruby:steel,21,3,-5,1.1);
        }
    }
    if(t=="grogu"){
        if(top){
            eye_pair("#627C52",14,1,10.4,9,0.58,15);
            eye_pair(navy,14,1,9,7.6,0.92,15);
            buttons(ivory,12,4,2.4,1.24);
            badge("#627C52",0,-7,3.3,1.9,0.9);
            for(i=[0:1])stripe("#627C52",15-i*4,1.6,11+i*3,0.58);
        } else {
            paint("#937050",28,0,0.65)capsule2d(0,1,56,28,12);
            eye_pair("#F0D8B1",14,-7,16,6.8,1.13,-14);
            stripe("#F0D8B1",6,23,4,1.35);
        }
    }
    if(t=="bb8"){
        if(top){
            stripe(p[2],51,4,12,0.72);
            badge(steel,-5,0,14,14,0.91);
            badge(navy,-5,0,11.8,11.8,1.28);
            badge(ivory,-8,3,3,3,1.63);
            badge(navy,17,-6,5.3,5.3);
            badge(steel,17,-6,3,3,0.95);
        } else for(a=[-80,0,80]){
            paint(p[2],30,a,0.7)difference(){circle(19);circle(14);}
            paint(steel,30,a,0.8)circle(8);
            paint(p[2],30,a,1.05)for(b=[0:90:270])rotate(b)translate([13,0])square([8,5],center=true);
        }
    }
    if(t=="eve" && top){
        badge(navy,0,1,29,16,0.8);
        eye_pair("#65E2FF",11,1,6.3,9,1.33,13);
    }
    if(t=="bender"){
        if(top){
            stripe("#697582",54,24,0,0.7);stripe(navy,49,20,0,1.0);
            buttons("#FFE3AD",10.4,0,9.5,1.36);
            paint(navy,28,0,1.75)for(i=[-9,9])translate([i,0])square([5,5],center=true);
        } else {
            stripe("#FFE3AD",43,16,-3,0.75);
            paint(navy,28,0,1.14){
                for(x=[-15:6:15]) translate([x,-3])square([1.4,14],center=true);
                translate([0,-3])square([41,1.3],center=true);
            }
        }
    }
}
module animal(t,top){
    p=look(t); pink="#FC91A5"; panda=t=="panda"; cat=t=="cat";
    if(top){
        if(panda)eye_pair(ink_blue,15,2,9,12,0.65,29);
        if(t=="frog"){
            badge("#DAE984",0,-10,22,6,0.61);
            buttons(ink_blue,5,-8,1.9,1.13);
        } else {
            if(panda)eye_pair(ivory,14,2,5.8,7.3,0.92,10);
            if(t=="pup")badge("#784733",14,3,10,12,0.73);
            pupils(14,2,panda?0.76:1);
            eye_pair(panda?"#E8DBD0":ivory,5,-9,7.1,5,1.02);
            badge(t=="bunny" || cat?pink:ink_blue,0,-6,4.6,2.9,1.54);
        }
        if(cat || t=="bunny")paint(ink_blue,28,0,1.22)for(i=[-1,1])scale([i,1])for(a=[-10,8])translate([21,-9])rotate(a)translate([2,0])square([14,1.4],center=true);
        if(t=="frog" || t=="bunny")eye_pair(pink,22,-4,4.5,2.5,0.72);
        if(cat)paint("#964127",28,0,0.82)for(i=[-1,0,1])translate([i*6,16])rotate(i*14)oval(0,0,1.8,5);
    } else {
        badge(t=="frog"?"#DAE984":panda?ink_blue:ivory,0,0,18,14);
        if(cat || t=="pup"){
            stripe(ruby,49,5,-11,0.96);
            badge(gold,0,-7,5,5,1.36);
        }
    }
}
module custom_ears(t){
    p=look(t);
    if(t=="grogu"){
        color(p[0])hull(){blob([23,1,46],[9,9,8]);blob([41,0,36],[11,8,12]);blob([79,3,46],[3,3,2]);}
        color("#E3A490")hull(){blob([42,-6,36],[9,4,7]);blob([73,0,45],[3,2,1.6]);}
    }
    if(t=="pup"){
        color(p[4])hull(){blob([22,0,47],[10,9,9]);blob([46,0,36],[9,10,9]);blob([55,0,23],[9,12,7]);}
    }
    if(t=="bunny"){
        color(p[0])bar([22,0,46],[29,2,80],10,9);
        color(p[4])bar([23,-7.2,51],[29,-5.8,80],5.3,5);
    }
    if(t=="frog"){
        color(p[0])blob([22,-1,46],[14,12,14]);
        color(ivory)blob([22,-8,47],[11,7,11]);
        color(ink_blue)blob([21,-13,48],[6,4,7]);
        color(ivory)blob([20,-16.3,51],[2,1.5,2]);
    }
}

module crown(t){
    costume(t);
    if(ear_type(t)=="cap")cap(t);
    if(ear_type(t)=="bender"){
        color("#697582")blob([0,1,46],[34,16,9]);
        color(look(t)[0])bar([0,0,51],[0,0,74],5,2.7);
        color("#697582")blob([0,0,75],[6,6,6]);
    }
}

module legends(t,top){
    p=look(t); red="#D9314E";
    if(top){
        if(t=="cyclops"){
            badge(ink_blue,0,0,17,17);
            badge(ivory,0,0,15,15,1);
            badge("#446FA1",0,-1,9,10,1.35);
            badge(ink_blue,0,-1,5,6,1.64);
            badge(ivory,-3,3,2.4,2.4,1.9);
        }
        if(t=="vamp"){
            paint(ink_blue,28,0,0.68)polygon([[-27,17],[27,17],[19,12],[12,14],[0,6],[-12,14],[-20,11]]);
            eye_pair(red,13,0,6.8,5.5,0.68);
            pupils(13,0,0.68);
            eye_pair(ink_blue,14,6,10,2,1.48,20);
            paint(ivory,28,0,0.72)for(i=[-13,13])translate([i,-10])polygon([[-4,3],[4,3],[0,-8]]);
        }
        if(t=="dragon"){
            eye_pair(gold,14,4,8.2,8.5,0.72);
            eye_pair(ink_blue,14,4,2.4,7.1,1.07);
            eye_pair("#205869",14,11,11,2.4,1.31,23);
            badge("#94D190",0,-9,16,7,1.02);
            buttons("#205869",7,-8,2.3,1.54);
        }
        if(t=="zombie"){
            badge("#476458",-13,1,11,10);
            badge(ivory,-13,1,8.6,8.4,1.1);
            badge(ink_blue,-11,-1,3.8,4,1.5);
            paint(ink_blue,28,0,0.84)translate([13,1])for(a=[-45,45])rotate(a)capsule2d(0,0,18,4,1.7);
            paint("#476458",28,0,0.96)translate([8,15])rotate(-13){
                square([17,1.5],center=true);
                for(x=[-6,-2,2,6])translate([x,0])square([1.5,6],center=true);
            }
        }
        if(t=="unicorn"){
            eye_pair(ink_blue,14,3,5,8,0.72);
            buttons(ivory,13,6,2,1.16);
            badge("#F3ACC7",0,-10,12,6,0.76);
            buttons("#BD598E",5,-9,1.6,1.1);
            eye_pair("#F3ACC7",23,-5,4,2.6,0.6);
            paint(ink_blue,28,0,0.94)for(i=[-1,1])scale([i,1])for(a=[0,5])hull(){oval(17,4+a,1,1);oval(21,6+a,1,1);}
        }
        if(t=="viking"){
            pupils(12,2,0.92);
            eye_pair("#7A3F2B",13,11,10,2.3,0.74,13);
            eye_pair("#A34421",11,-10,13,4.4,0.72,-15);
            badge(p[0],0,-6,6,6,2.21);
        }
    } else {
        if(t=="viking")paint("#A34421",28,0,0.84)polygon([[-23,-13],[23,-13],[14,9],[10,5],[0,17],[-10,5],[-14,9]]);
        if(t=="unicorn")paint("#CA96D8",28,0,0.75)polygon([for(i=[0:9]) let(r=i%2==0?15:7)[r*sin(i*36),-r*cos(i*36)]]);
        if(t=="vamp"){
            paint(ink_blue,28,0,0.7)for(i=[-1,1])scale([i,1])polygon([[3,0],[17,9],[17,-9]]);
            badge(red,0,0,5,5,1.12);
        }
        if(t=="dragon")for(y=[-9,-3,3,9])stripe(p[4],y==9?21:30,4.8,y,0.74);
        if(t=="cyclops")badge(ivory,0,0,16,12);
        if(t=="zombie")paint(ink_blue,28,0,0.64)rotate(10) {
            square([37,1.7],center=true);
            for(x=[-15:5:15])translate([x,0])square([2,7],center=true);
        }
    }
}
module costume(t){
    if(t=="unicorn"){
        color("#EFABDC")blob([0,2,46],[33,13,10]);
        color(gold)translate([0,-3,53])cylinder(h=28,r1=8,r2=1.6);
        for(i=[0:3])color(ivory)translate([0,-3,56+i*5])rotate([7,0,0])cylinder(h=2,r1=8-i*1.1,r2=7.6-i*1.1);
        both()color(look(t)[0])bar([22,0,46],[31,2,64],8,2);
    }
    if(t=="viking"){
        color("#5D7589")blob([0,0,43],[40,36,16]);
        color(gold)blob([0,-5,42],[41,36,4]);
        both()color(ivory){
            bar([30,0,46],[48,0,51],8,6);
            bar([48,0,51],[51,0,68],6,1.7);
        }
    }
}

// Optional pivot fits the existing keyed socket. The split peg is printed
// upright, then snaps into a recessed annular groove in the rotating arm.
module shaft(x,l,r,end=undef){
    translate([x,0,-26]) rotate([0,90,0]) cylinder(h=l,r1=r,r2=is_undef(end)?r:end,$fn=56);
}
module shoulder_hub(t){
    color(look(t)[3]) union(){
        post("arm");
        difference(){
            union(){
                shaft(42,11,7.3);
                shaft(52.9,6.2,3.75);
                shaft(59.04,0.64,3.75,4.35);
                shaft(59.66,0.8,4.35);
                shaft(60.44,1.35,4.35,3.05);
            }
            sphere(r=ball_r+hub_clearance);
            box(52.55,-0.9,-33,12,1.8,14);
        }
    }
}
module swivel_hand(t,a=0){
    p=look(t);
    translate([0,0,-26]) rotate([a,0,0]) translate([0,0,26]) difference(){
        union(){
            hand(t);
            color(p[3]) shaft(53.35,11.1,7.35);
        }
        color(p[3]){
            box(0,-60,-85,53.35,120,115);
            shaft(52.8,6.0,3.75+shoulder_gap);
            shaft(53.30,0.84,4.78,3.75+shoulder_gap);
            shaft(58.69,0.76,3.75+shoulder_gap,4.7);
            shaft(59.43,2.95,4.7);
        }
    }
}
module fitted_hand(t){
    if(shoulder_joint=="pivot"){
        shoulder_hub(t);
        swivel_hand(t,arm_angle);
    }else if(shoulder_joint=="cylinder") turn_arm(arm_angle) round_arm(t);
    else accessory(t,"arm");
}
// Follow the cross pin when the cylindrical joint turns.
// Colours identify the parts even when the character uses one colour.
module shoulder_section(t) {
    assert(arm_on(t),"Enable arms first.");
    module slice_part(tint) {
        color(tint) linear_extrude(0.7,convexity=6)
            intersection() {
                translate([20,-15]) square([60,30]);
                projection(cut=true) if(shoulder_joint=="cylinder")
                    rotate([-(ms_active?ms_arm_a:arm_angle),0,0]) rotate([0,-arm_tilt,0]) children();
                else translate([0,0,26]) children();
            }
    }
    translate([-49,0,0]) {
        slice_part("#E9B632") mirror([0,0,1]) dressed(t,false);
        if(ms_active) slice_part("#E46B37") ms_fitted();
        else if(shoulder_joint=="pivot") {
            slice_part("#008D88") shoulder_hub(t);
            slice_part("#E46B37") swivel_hand(t,arm_angle);
        } else slice_part("#E46B37") fitted_hand(t);
        slice_part("#AA2266") arm_retainer(ms_active?ms_arm_a:arm_angle);
    }
}

module pivot_plate(hubs){
    assert(arm_on(character),"Enable arms first.");
    both() if(hubs) translate([0,0,3.5-inset("arm")]) rotate([0,-90,0]) shoulder_hub(character);
    else arm_on_bed(true) swivel_hand(character);
}


function series_items(g)=
    g=="sonic"? ["sonic", "tails", "knuckles", "amy", "shadow", "metal"]:
    g=="original"? ["pacman", "wall_e", "droid", "crew", "mouse"]:
    g=="arcade"? ["mario", "luigi", "kirby", "blinky", "boo"]:
    g=="space"? ["vader", "trooper", "grogu", "bb8", "eve", "bender"]:
    g=="animals"? ["cat", "pup", "panda", "frog", "bunny"]:
    g=="legends"? ["cyclops", "vamp", "dragon", "zombie", "unicorn", "viking"]:
    ["pacman"];

function gallery_name(id) =
    id=="sonic" ? "Sonic" :
    id=="tails" ? "Tails" :
    id=="knuckles" ? "Knuckles" :
    id=="amy" ? "Amy Rose" :
    id=="shadow" ? "Shadow" :
    id=="metal" ? "Metal Sonic" :
    id=="pacman" ? "Pac-Man" :
    id=="wall_e" ? "WALL-E" :
    id=="droid" ? "Astrodroid" :
    id=="crew" ? "Among Us" :
    id=="mouse" ? "Mouse" :
    id=="mario" ? "Mario" :
    id=="luigi" ? "Luigi" :
    id=="kirby" ? "Kirby" :
    id=="blinky" ? "Blinky" :
    id=="boo" ? "Boo" :
    id=="vader" ? "Darth Vader" :
    id=="trooper" ? "Stormtrooper" :
    id=="grogu" ? "Grogu" :
    id=="bb8" ? "BB-8" :
    id=="eve" ? "EVE" :
    id=="bender" ? "Bender" :
    id=="cat" ? "Cat" :
    id=="pup" ? "Dog" :
    id=="panda" ? "Panda" :
    id=="frog" ? "Frog" :
    id=="bunny" ? "Bunny" :
    id=="cyclops" ? "Cyclops" :
    id=="vamp" ? "Vampire" :
    id=="dragon" ? "Dragon" :
    id=="zombie" ? "Zombie" :
    id=="unicorn" ? "Unicorn" :
    id=="viking" ? "Viking" :
    id;
module gallery(group){
    designs=series_items(group);
    n=len(designs);
    cols=portrait_gallery?2:3;
    rows=ceil(n/cols);
    // Keep the entire grid close to the size of one figurine when
    // switching from a single character without resetting the camera.
    scale(166/max(cols*174,rows*214))
        for(i=[0:n-1]) let(row=floor(i/cols),count=min(cols,n-cols*row))
            translate([((i%cols)-(count-1)/2)*174,0,((rows-1)/2-row)*214+14]){
                rotate([8,0,-10]) display_buddy(designs[i],designs[i]=="pacman"?16:6);
                if(gallery_labels)translate([0,-3,-100]) rotate([90,0,0]){
                    label=gallery_name(designs[i]);
                    color("#223349") linear_extrude(1.3) offset(r=6,$fn=16)
                        square([126,12],center=true);
                    color("#FCF9EF") translate([0,0,1.25]) linear_extrude(0.7,convexity=8)
                        text(label,size=len(label)>10?11.2:13.6,halign="center",valign="center",$fn=12);
                }
            }
}
// U1, 270 x 270 mm. Each [x,y,angle] moves a full-size, print-oriented
// part. Poses come from packing projected hulls, not scaling the design.
// Each family has plain, one-hand and two-hand layouts. Slot order:
// rings, shells, legs, arms, head (one or two), optional frame and button.
// Reuse each ring's opening for the small parts on that side.
function u1_layout(family,fox,sign) = let(poses=[
    // Small or no head parts
    [
        [[-79,-79,0],[79,-79,0],[-79,79,0],[79,79,0],[-21,-86,180],[-21,86,0],[-94,0,0],[94,0,0],[0,0,0]],
        [[-79.09,-77.85,0],[78.71,-77.91,0],[-79.1,79.1,0],[79.1,79.1,0],[-11.93,-113.34,225.7],[-12.88,62.52,18.01],[-109.46,0.63,0],[109.48,0.55,0],[22.28,8.85,7.58],[0.78,-40.57,-0.33],[-15.65,39.27,27.16]],
        [[-80.64,-80.65,0],[80.63,-80.64,0],[-79,79,0],[79.65,80.65,0],[-17.4,-88.53,173.98],[-21.25,83.05,0],[-57.15,-41.45,-90],[48.84,-28.58,77.74],[1.01,21.65,-15.31],[17.26,-39.58,13.9],[-33.94,-8.99,-2.43]]
    ],
    // Small or no head parts with twin tails
    [
        [[-79,-79,0],[79,-79,0],[-79,79,0],[79,79,0],[-26.73,-54.32,170.84],[-23.14,49.05,16.29],[-95,0,0],[95,0,0],[-22.25,-1.01,7.68]],
        [[-78.97,-79.1,0],[79.08,-79.1,0],[-78.83,78.7,0],[76.77,79.1,0],[-16.95,-44.57,155.59],[-26.87,52.32,11.95],[-105.98,-0.2,0],[102.48,0.09,0],[33.83,-2.25,-12.93],[-41.45,6.98,23.81],[-26.36,-30.05,-45.53]],
        [[-80.65,-80.62,0],[58.15,-80.6,0],[-80.51,76.66,0],[80.62,80.65,0],[101.01,33.52,85.84],[-51.16,20.06,-18.05],[0.83,54.34,-118.34],[38.08,-43.95,152.43],[-91.92,-1.13,18.41],[-2.54,-75.09,96.79],[119.3,-118.4,-0]]
    ],
    // Wide ears
    [
        [[-79,-79,0],[79,-79,0],[-79,79,0],[79,79,0],[-21,-86,180],[-21,86,0],[-94,0,0],[94,0,0],[50,-16,0],[-50,16,0]],
        [[-80.65,-80.65,0],[79,-79,0],[-80.65,80.64,0],[80.4,79.8,0],[-21.25,-83.05,180],[-13.69,87.57,10.54],[-98,0,0],[98,0,0],[68.81,-22.1,-0.1],[-46.14,2.18,2.37],[-7.47,35.81,-19.77],[-33.15,-26.72,4.31]],
        [[-80.65,-80.65,0],[80.65,-80.62,0],[-80.64,80.65,0],[80.41,80.38,0],[-21.25,-83.05,180],[-21.28,85.28,-0.09],[-58.9,-41.84,-90.9],[57.15,-41.45,90],[66.75,-32.84,-2.4],[-40.31,-0.31,-3.79],[0.04,16.94,-0.31],[-32.6,-27.39,4.35]]
    ],
    // Wide ears with twin tails
    [
        [[-77.44,-77.72,0],[79,-79,0],[-78.11,77.47,0],[79,79,0],[-22.17,-50.03,162.21],[-31.1,57.95,3.5],[-95,0,0],[95,0,0],[45.2,-13.54,-1.88],[-44.98,12.18,0.66]],
        [[-80.65,-80.42,0],[80.64,-73.87,0],[-79.49,79.52,0],[80.63,80.65,0],[-32.69,-73.44,190.37],[-9.24,40.81,32.99],[-98,0,0],[98.08,3.39,0],[60.49,-34.45,-9.54],[-8.4,-7.33,7.41],[-21.9,18.21,-44.02],[-42.19,-19.01,14.9]],
        [[-80.59,-80.61,0],[80.42,-80.6,0],[-80.11,80.65,0],[80.61,80.54,0],[-33.73,-68.41,185.45],[-33.45,67.38,-4.8],[-105.59,-41.15,-132.42],[9.14,-23.14,88],[-16.1,47.34,55.27],[-36.04,-48.01,67.2],[77.44,-21,6.11],[24.12,-40.1,69.36]]
    ],
    // Sideways quills
    [
        [[-79,-79,0],[79,-79,0],[-79,79,0],[79,79,0],[-21,-86,180],[-21,86,0],[-94,0,0],[94,0,0],[12.55,26,0],[-12.55,26,0]],
        [[-78.61,-78.84,0],[74.04,-76.14,0],[-78.88,78.99,0],[72.69,78.57,0],[-18.67,-103.83,209.25],[-20.87,81.36,6.1],[-109.48,0.33,0],[109.5,1.42,0],[-23.14,53.4,29.76],[-53.33,-5.84,14.47],[54.34,-1.58,0.07],[-11.27,30.57,28.51]],
        [[-80.65,-80.65,0],[80.65,-80.61,0],[-80.62,80.62,0],[80.64,80.63,0],[-16.96,-85.61,174.66],[-21.22,87.45,0],[-68.9,-51.28,-99.21],[66.35,-51.57,96.25],[-7.15,58.1,27.84],[-14.22,20.17,-13.78],[13.26,21.4,-14.5],[-26.24,-41.72,27.61]]
    ],
    // Sideways quills with twin tails
    [
        [[-77.49,-78.6,0],[79,-79,0],[-79.78,79.84,0],[79.51,79.49,0],[-26.03,-53.38,168.48],[-24.1,48.33,14.62],[-95,0.85,0],[95,0,0],[1.75,40.4,12.3],[-3.94,37.48,-9.93]],
        [[-80,-80,0],[79.86,-79.99,0],[-79.51,79.08,0],[79.41,75.13,0],[-14.04,-44.5,151.06],[-31.78,66.21,-3.55],[-110.32,-1.26,0],[110.4,-2.36,0],[-0.43,-21.63,-64.91],[-48.1,41.36,0.98],[56.02,-6.05,0.19],[-26.56,-38.36,45.84]],
        [[-76.95,-80.64,0],[78.08,-80.44,0],[-77.31,80.65,0],[79.88,80.51,0],[-30.11,-60.84,177.22],[-30.6,63.79,-0.57],[-137.38,-39.94,-158.3],[66.57,16.81,13.01],[-51.33,71.46,54.11],[50.96,42.34,-82.15],[48.75,4.18,-40.63],[-34.09,-27.87,-48.57]]
    ],
    // Cap or helmet
    [
        [[-79,-79,0],[79,-79,0],[-79,79,0],[79,79,0],[-21,-79.5,180],[-21,79.5,0],[-94,0,0],[94,0,0],[0,7.5,0]],
        [[-80.65,-80.46,0],[80.65,-80.65,0],[-80.65,78.72,0],[80.62,80.63,0],[-13.43,-109.74,228.28],[-15.8,78.69,49.74],[-100.29,0,0],[102.1,0,0],[3.54,-13.32,-17.39],[-4.07,44.69,-22.25],[-62.02,-9.89,11.02]],
        [[-59.96,-80.65,0],[80.55,-80.62,0],[-80.6,80.53,0],[75.29,80.65,0],[-11.37,-77.55,171.61],[-17.77,88.3,-17.58],[-67.33,17.04,-12.28],[67.31,19.03,12.3],[14.09,6.62,18.44],[-54.29,-2.02,44.41],[82.66,-8.76,31.05]]
    ],
    // Cap or helmet with twin tails
    [
        [[-80.65,-80.65,0],[80.6,-77.09,0],[-80.6,30.04,0],[80.65,80.65,0],[-33.26,-70.93,187.95],[-36.86,89.52,111.64],[-8.75,72.34,0],[108.95,-0.34,0],[19.56,9.66,10.87]],
        [[-80.84,-80.7,0],[80.9,-80.78,0],[-80.91,80.71,0],[80.87,80.33,0],[-33.92,-69.78,186.69],[-33.92,70.4,-7.19],[-111.33,-4.59,0],[105.06,-0.5,0],[26.66,6.93,-17.93],[-57.27,3.68,3.05],[-37.09,-27.61,32.82]],
        [[-81.62,-81.65,0],[80.88,-81.65,0],[-81.65,81.65,0],[81.63,81.62,0],[-36,-65.66,183.21],[-34.42,72.27,-8.83],[-24.06,-25.99,-90.33],[64.37,14.14,15.73],[20.72,-0.12,91.34],[-75.52,-23.17,-8.24],[85.17,-13.61,11.24]]
    ]
]) poses[family*2+(fox?1:0)][sign];

module u1_hand(t,holder) {
    // Undo the pose around the peg in the bed plane. A claw prints face down.
    claw=hand_type(t)=="claw";
    angle=shoulder_joint=="fixed" ? arm_angle : 0;
    datum=claw?-46:46;
    u=claw?-56:ms_round_joint?41:49;
    translate([-u,claw?8:15,0])
        translate([datum,0,0]) rotate([0,0,claw?angle:-angle])
        translate([-datum,0,0])
        if(holder) ms_one_bed() ms_one_raw();
        else if(shoulder_joint=="pivot") arm_on_bed(true) swivel_hand(t,0);
        else single_part("arm");
}
module u1_grip(){
    translate([0,0,-ms_floor])
        if(ms_indexed) ms_reach(); else ms_gripper();
}
module u1_plate(t){
    e=ear_type(t);
    family=is_in(e,["cap","viking"])?3:e=="quills" && t!="tails"?2:
           is_in(e,["grogu","pup"])?1:0;
    sign=!ms_active?0:ms_single?1:2;
    handed=sign==1?ms_side_sign:1;
    poses=u1_layout(family,leg_on(t) && twin(t),sign);
    frame=family==1 || family==2 ? 10 : 9;
    hubs=arm_on(t) && shoulder_joint=="pivot" && sign!=2;
    wedges=arm_on(t) && (arm_lock=="printed" || ms_active);

    // Mirror positions for a left grip. The letters and latch stay right-reading.
    module place(k) {
        p=poses[k];
        translate([handed*p.x,p.y,0]) rotate([0,0,handed*p.z]) children();
    }
    module hub_at(x,y){
        // Turning the post upright moves its centre to X=26.
        translate([x-26,y,3.5-inset("arm")]) rotate([0,-90,0]) shoulder_hub(t);
    }
    place(2) on_bed("lower_shell");
    place(3) on_bed("upper_shell");
    tray=ms_active || show_sign_storage;
    place(0){
        on_bed("lower_ring");
        if(!dual_buttons){
            if(tray) ms_tray();
            else translate([-9,0,0]) on_bed("button");
            if(button_lock) translate([0,22.5,0]) on_bed("keeper");
            if(pinned) translate([0,-23,0]) on_bed("spring_axles");
            translate([-34,0,0]) on_bed("pin");
        } else if(tray){
            // The first button goes beside the sign or in the upper ring. Nest the extra
            // button and both keepers beside the tray, away from the guides.
            translate([0,14,0]) ms_tray();
            translate([0,-17,0]) rotate([0,0,180]) on_bed("button");
            if(button_lock) for(s=[-1,1])
                translate([s*21,-17.5,0]) rotate([0,0,90]) on_bed("keeper");
        } else {
            for(s=[-1,1]){
                translate([s*14,0,0]) on_bed("button");
                if(button_lock) translate([s*15.5,22,0]) on_bed("keeper");
            }
            if(pinned) translate([0,-23,0]) on_bed("spring_axles");
            translate([24,-23,0]) on_bed("pin");
        }
    }
    place(1){
        on_bed("upper_ring");
        if(dual_buttons && tray){
            translate([-33,0,0]) on_bed("pin");
            if(pinned) translate([33,0,0]) rotate([0,0,90]) on_bed("spring_axles");
        }
        if(ms_active) translate([0,-(ms_h+(ms_rows?4*(ms_n-1):0))/2,0]) ms_cards(ms_text,true);
        else if(show_sign_storage) on_bed("button");
        if(include_lid_spring) translate([-8,25.8,0]) on_bed("lid_spring");
        if(wedges) translate([17,24.5,0]) color(keeper_color) arm_keys();
        if(hubs) for(s=[-1,1]) hub_at(s*10,-26.8);
    }
    for(j=[0,1]){
        s=(2*j-1)*handed;
        if(leg_on(t)) place(4+j) scale([s,1,1]) single_part("leg");
        if(arm_on(t)) place(6+j) scale([s,1,1])
            if(sign==2) u1_grip(); else u1_hand(t,sign==1 && j==1);
        if(ear_on(t) && (family==1 || family==2))
            place(8+j) scale([s,1,1]) translate([e=="pup"?10:0,0,0]) single_part("ear");
    }
    if(ear_on(t) && (family==0 || family==3)) place(8) pair("ear");
    if(ms_active){
        place(frame) ms_frame();
        place(frame+1) on_bed("button");
    }
}

module assembly_view(t,a){
    // Sweep from the front towards the hinge. Do not cut the print layout.
    front=ms_active?80:ball_r;
    cut_y=(section_position-50)*(section_position<=50?front:axis_y)/50;
    if(section_position==0) buddy(t,a);
    else difference(){
        buddy(t,a);
        box(-180,-200,-160,360,200+cut_y,360);
    }
}

// Print layout in millimetres. Use the same part modules and orientations
// as single-part exports. No platform, labels or preview geometry in the mesh.
module shell_pair(){
    translate([-54,0,0]) on_bed("lower_shell");
    translate([54,0,0]) on_bed("upper_shell");
}
module body_plate(){
    translate([0,72,0]) shell_pair();
    translate([0,-36,0]) ring_pair();
    if(dual_buttons){
        translate([108,-106,0]) on_bed("button");
        if(button_lock) translate([-116,-106,0]) on_bed("keeper");
    }
    translate([-81,-106,0]) on_bed("button");
    if(button_lock) translate([-36,-106,0]) on_bed("keeper");
    translate([-6,-106,0]) on_bed("pin");
    if(include_lid_spring){
        translate([25,-106,0]) on_bed("lid_spring");
        if(pinned) translate([74,-106,0]) on_bed("spring_axles");
    }
}
function has_parts(t) = arm_on(t) || leg_on(t) || ear_on(t);
module accessory_plate(t){
    arm=arm_on(t) && !ms_active;
    legs_active=leg_on(t);
    head=ear_on(t);
    hubs=arm && shoulder_joint=="pivot";
    crest=ear_type(t)=="quills" && t!="tails";
    // The quills print on their cheeks. The origin lies beyond the part.
    // Each slot includes a gap. Arms use a larger slot for rotated claws.
    legs_h=!legs_active?0:twin(t)?109:is_in(ear_type(t),["cap","viking"])?92:81;
    hub_h=hubs?23:0;
    arm_h=!arm?0:hand_type(t)=="glove" && arm_angle==0?44:68;
    head_h=!head?0:crest?65:one_piece(t)?98:44;
    start=-(legs_h+hub_h+arm_h+head_h)/2;
    if(arm && arm_lock=="printed") color(keeper_color) translate([0,start-11,0]) arm_keys();
    if(legs_active)translate([0,start+36,0]) pair("leg");
    if(hubs)translate([0,start+legs_h+hub_h/2,0]) pivot_plate(true);
    if(arm)translate([0,start+legs_h+hub_h+(arm_h==44?33:43),0]){
        if(hubs) pivot_plate(false); else pair("arm");
    }
    if(head)translate([0,-start-head_h/2+(crest?(t=="knuckles"?27:38):one_piece(t)?7:0),0])
        pair("ear");
}
// Individual part targets remain callable from the command line.
module print_plate(mode){
    if(mode=="print_body") body_plate();
    else {
        assert(has_parts(character),"Enable an accessory first.");
        accessory_plate(character);
        if(ms_active) translate([215,0,0]){
            ms_kit();
            if(ms_single) translate([0,128,0]){
                scale([-ms_side_sign,1,1]) ms_one_bed()
                    if(shoulder_joint=="pivot") swivel_hand(character,0);else fitted_hand_zero();
                if(shoulder_joint=="pivot") translate([0,40,0]) pivot_plate(true);
            }
        }
    }
}

// Message Signs - included inline so the model can run from a single file.
ms_active=sign_enabled || display_mode=="sign_storage";
ms_arm_color=look(character)[3];
ms_glove_color=look(character)[4];
ms_tray_z=max(-lookup(30.25,cavity_profile())+0.12,leg_on(character)?3.55-inset("leg"):-100);
module ms_mount(){post("arm");}
module fitted_hand_zero(){
    if(shoulder_joint=="cylinder") round_arm(character);
    else accessory(character,"arm");
}
module ms_print_keys(){color(ms_accent) arm_keys();}
// The printable sign lies face up. In its frame +Y is up and +Z faces the reader.
ms_w=50;
ms_h=24;
ms_t=1.6;
ms_back=2.6;
ms_side=4.6;
ms_low=5.4;
ms_outer=ms_w+2*ms_side;
ms_edge=ms_w/2+slide_gap;
ms_face=ms_back+ms_t+0.6;
// @brepia-palette sign_theme override_sign_colors sign_frame_color sign_paper_color sign_text_color sign_accent_color
sign_swatches = [
    ["ocean", ["#18365A", "#FFF3D6", "#18365A", "#FF9854"]],
    ["sunset", ["#7B2642", "#FFF0CF", "#512040", "#FF8E53"]],
    ["forest", ["#155149", "#FFFAE3", "#16493E", "#F6BD43"]],
    ["mono", ["#343845", "#F2F1EE", "#343845", "#F2F1EE"]]
];
ms_tilt=apply_palette(palette_row(sign_swatches,sign_theme),
    [sign_frame_color, sign_paper_color, sign_text_color, sign_accent_color],
    sign_swatches[0][1], override_sign_colors);
ms_body=ms_tilt[0]; ms_paper=ms_tilt[1]; ms_ink=ms_tilt[2]; ms_accent=ms_tilt[3];
ms_phrases=["YOU CAN|DO IT!","YOU'RE MY|HERO","I BELIEVE|IN YOU","WOW, YOU|LOOK GOOD!","WHAT A|GOOD DAY!","STILL FAB ON A|BAD HAIR DAY!","DU KLARAR|DET!"];
function ms_phrase(c)=c=="custom"?custom_message:c=="hero"?ms_phrases[1]:
    c=="believe"?ms_phrases[2]:c=="wow"?ms_phrases[3]:c=="day"?ms_phrases[4]:
    c=="hair"?ms_phrases[5]:c=="sv"?ms_phrases[6]:ms_phrases[0];
function ms_split(s,sep,i=0,t="",a=[])=i>=len(s)?(t==""?a:concat(a,[t])):
    s[i]==sep?ms_split(s,sep,i+1,"",t==""?a:concat(a,[t])):ms_split(s,sep,i+1,str(t,s[i]),a);
function ms_join(a,i,k,v="")=i>=k?v:ms_join(a,i+1,k,str(v,v==""?"":" ",a[i]));
function ms_char(c)=len(search(c," .,:;!il'|I"))?0.36:len(search(c,"WwMmÅÄÖ@"))?0.96:len(search(c,"abcdefghknopqrstuvxyz0123456789"))?0.58:0.72;
function ms_units(s,i=0,v=0)=i>=len(s)?v:ms_units(s,i+1,v+ms_char(s[i]));
function ms_score(t)=let(u=[for(s=t)ms_units(s)]) max(u)+0.12*(max(u)-min(u));
function ms_best(choices)=let(scores=[for(c=choices) ms_score(c)]) choices[search(min(scores),scores)[0]];
function ms_wrap(s)=
    let(explicit=ms_split(s,"|"), words=ms_split(ms_join(explicit,0,len(explicit))," "),n=len(words),
        count=message_lines>0?message_lines:ms_units(s)>17?3:ms_units(s)>6?2:1,
        k=min(count,n))
    assert(n>0 && n<=20 && len(s)<=95,"Use a short message with 1 to 20 words, up to 95 characters.")
    message_lines==0 && len(explicit)>1 ? assert(len(explicit)<=3,"Use at most three lines.") explicit :
    k==1?[ms_join(words,0,n)]:
    k==2?ms_best([for(i=[1:n-1])[ms_join(words,0,i),ms_join(words,i,n)]]):
    ms_best([for(i=[1:n-2],j=[i+1:n-1])[ms_join(words,0,i),ms_join(words,i,j),ms_join(words,j,n)]]);
ms_text=ms_wrap(ms_phrase(message_choice));
ms_n=len(ms_text);
ms_rows=message_format=="rows";
module ms_round(w,h,r) {
    offset(r=r,$fn=32) square([w-2*r,h-2*r],center=true);
}
module ms_slab(w,h,r,z,t){
    translate([0,0,z]) linear_extrude(t) ms_round(w,h,r);
}
module ms_tile(lines,idx=-1){
    n=len(lines);
    h=idx<0?ms_h:ms_h/n;
    pitch=ms_h/n;
    usable=ms_w-6;
    r=1.25;
    color(ms_paper) difference(){
        intersection(){
            translate([0,h/2,0]) ms_slab(ms_w,h,r,0,ms_t);
            translate([0,h+1,0]) rotate([90,0,0]) linear_extrude(h+2)
                polygon([[-ms_w/2,0],[ms_w/2,0],[ms_w/2,0.4],
                    [ms_w/2-ms_t+0.4,ms_t],[-ms_w/2+ms_t-0.4,ms_t],[-ms_w/2,0.4]]);
        }
        // Short bridge on the hidden side receives the spring nose.
        translate([-2.6,h-5.8,-0.1]) cube([5.2,3.6,0.88]);
    }
    for(i=[0:n-1]) if(idx<0 || idx==i) {
        word=lines[i];
        u=ms_units(word);
        cap=min(pitch*0.68,usable*0.72/max(0.5,u))*letter_scale;
        wid=min(usable,u*cap/0.72);
        if(cap<3.2) echo(str("Small lettering on row ",i+1,". Shorten text, use another line or a finer nozzle."));
        color(ms_ink) translate([0,idx<0?ms_h-(i+0.5)*pitch:h/2,ms_t-0.03])
            linear_extrude(letter_relief+0.03,convexity=12)
                resize([wid,cap]) text(word,size=10,font=message_font,halign="center",valign="center",$fn=32);
    }
}
module ms_cards(lines=ms_text,flat=false,lift=0){
    n=len(lines);pitch=ms_h/n;
    if(ms_rows) for(i=[0:n-1])
        translate([0,(n-1-i)*(pitch+(flat?4:0))+lift,0]) ms_tile(lines,i);
    else translate([0,lift,0]) ms_tile(lines);
}
module ms_badge(){
    q=sign_badge=="heart"?1:0;
    if(sign_badge!="none")color(ms_accent)
        translate([0,-ms_low/2,ms_face-0.08]) linear_extrude(0.68)
        scale(0.64) union(){
            if(q==1) union(){
                for(s=[-1,1]) translate([s*1.1,0.75]) circle(r=1.38,$fn=32);
                polygon([[-2.25,0],[0,-2.35],[2.25,0],[0,1.1]]);
            } else offset(r=0.32,$fn=20)
                polygon([[0,2.4],[0.68,0.72],[2.5,0],[0.68,-0.72],[0,-2.4],[-0.68,-0.72],[-2.5,0],[-0.68,0.72]]);
            for(s=[-1,1]) translate([s*8,0]) ms_round(6,1.08,0.52);
        }
}
module ms_frame(){
    h=ms_h+ms_low;
    hw=ms_outer/2;
    e=ms_edge;
    a=ms_back+0.52;
    // The thin tongue is cut from the back and bends away from the message.
    color(ms_body) union(){
        difference(){
            translate([0,(ms_h-ms_low)/2,0]) ms_slab(ms_outer,h,ms_side-0.55,0,ms_face);
            translate([-e,0,ms_back]) cube([2*e,ms_h+2,ms_face]);
            translate([12,ms_h+0.5,-1]) cylinder(r=4.2,h=ms_face+2,$fn=48);
            if(card_catch){
                for(x=[-4.1,3.1]) translate([x,ms_h-20,-1]) cube([1,22,ms_back+2]);
                translate([-4.1,ms_h-2.0,-1]) cube([8.2,5,ms_back+2]);
                translate([-3.12,ms_h-19,1.6]) cube([6.24,21,ms_back]);
            }
        }
        // Both guide lips rise at 45 degrees from the side walls.
        for(s=[-1,1]) scale([s,1,1]) translate([0,ms_h-1.6,0]) rotate([90,0,0])
            linear_extrude(ms_h-1.5) polygon([[e+0.5,a],[e,a],[e-ms_face+a,ms_face],[e+0.5,ms_face]]);
        if(card_catch) translate([0,ms_h-4,ms_back-0.02]) rotate([0,90,0])
            hull(){cylinder(h=4,center=true,r=0.74,$fn=28);translate([ms_back-1.65,0,0]) cylinder(h=4,center=true,r=0.74,$fn=28);}
        if(ms_single) ms_stick();
        else if(ms_indexed) for(s=[-1,1]) scale([s,1,1]) ms_wing();
        else for(s=[-1,1])
            translate([s*34,10.8,0]) ms_slab(13,11.6,1.25,0,ms_back);
    }
    ms_badge();
}

// Six interchangeable messages. Every preset here has two lines by default.
module ms_refills(){
    for(i=[0:5]) translate([((i%2)-0.5)*(ms_w+6),(1-floor(i/2))*(ms_h+14)-ms_h/2,0])
        ms_cards(ms_wrap(ms_phrases[i]),true);
}
module ms_single_row(){
    if(message_choice=="custom" && message_lines>=2 && len(ms_split(custom_message,"|"))==1)
        ms_tile([for(i=[1:message_lines])custom_message],0);
    else {
        assert(row_number<=ms_n,"Choose a row that exists in this message.");
        ms_tile(ms_text,row_number-1);
    }
}
ms_cuff_color=ms_accent;
// The sign assembly has its own pair of bent arms. They use the same
// mounting points as the keyed shoulder. Slide the two ears into the mitts.
// The axes diverge. Paired notches on the two wings match three actual
// distances between the hands. The grips will support the frame by gravity.
ms_single=sign_grip!="both";
ms_side_sign=sign_grip=="left"?-1:1;
ms_round_joint=shoulder_joint=="cylinder";
ms_indexed=ms_round_joint && !ms_single;
ms_a=sign_height=="high"?-12:sign_height=="low"?12:0;
ms_arm_a=ms_indexed?ms_a:ms_single?arm_angle:0;
ms_palm=[44.5,-61,-26];
ms_axis=[cos(arm_tilt),0,-sin(arm_tilt)];
function ms_turn(p,a)=p*cos(a)+cross(ms_axis,p)*sin(a)+ms_axis*(ms_axis*p)*(1-cos(a));
ms_center=ms_turn(ms_palm,ms_a);
ms_lean=atan2(sin(ms_a)*cos(arm_tilt),cos(ms_a));
ms_shift=22;
ms_socket=hand_type(character)=="claw"?[62,-13.7,-28]:[67.2,-19.4,-18];
ms_sleeve=hand_type(character)=="claw"?17:10;
ms_stem=16;
// Flat on the back of the frame. The wide shoulder seats on the hand.
module ms_stick(){
    translate([-ms_side_sign*ms_shift,-ms_low-7,0]){
        linear_extrude(4) polygon([[-2.5,1.5],[-2.5,-ms_stem+1],[-1.85,-ms_stem],
            [1.85,-ms_stem],[2.5,-ms_stem+1],[2.5,1.5]]);
        linear_extrude(4.0) polygon([[-4.7,0],[4.7,0],[4.7,2],[6.5,7.8],[-6.5,7.8],[-4.7,2]]);
    }
}
module ms_wing(){
    difference(){
        translate([40.8,10,0]) ms_slab(27.5,12,1.45,0,ms_back);
        for(a=[-12,0,12]) translate([ms_turn(ms_palm,a).x,4,-0.5])
            linear_extrude(ms_back+1)
                polygon([[-2.15,-1],[-1.66,0.65],[-1.66,3.55],[1.66,3.55],[1.66,0.65],[2.15,-1]]);
    }
}
module ms_round_post(trim=0){
    radial_mount() difference(){
        union(){
            translate([0,0,round_pin-3.5]) cylinder(r=4,h=56.5-round_pin);
            if(trim>0) translate([0,0,round_seat+0.25]){
                cylinder(r1=4,r2=4+trim,h=0.6);
                translate([0,0,0.58]) cylinder(r=4+trim,h=2.3);
            }
        }
        radial_pin_path() y_cyl(-6,12,1);
    }
}
module ms_reach(){
    // Slot flares towards both sides to clear the skewed grip at high and low.
    color(ms_arm_color) ms_round_post();
    difference(){
        union(){
            color(ms_arm_color) difference(){
                union(){
                    ms_bar([44,0],[54,-7],6.1,5.1,10);
                    ms_bar([54,-7],[55,-26],5.1,4.7,10);
                    ms_bar([55,-26],[49,-45],4.7,4.6,10);
                    ms_bar([49,-45],[44.5,-56],4.6,4.4,10);
                }
                sphere(r=50.32,$fn=96);
            }
            color(ms_cuff_color) translate([47,-50,0]) rotate([0,0,-22])
                ms_slab(12.8,6.6,2.4,ms_floor,11.4);
            color(ms_glove_color) translate([ms_palm.x,ms_palm.y,ms_floor]){
                ms_slab(13,15.2,3.2,0,13.2);
                for(i=[-1:1]) translate([3.95*i,-6,0]) ms_slab(4.55,5.4,2.2,0,i==0?14.1:13);
                translate([-2.3,4.1,0]) ms_slab(7.6,6.6,3,0,14.4);
            }
        }
        color(ms_glove_color) translate(ms_palm) linear_extrude(16) {
            g=ms_back/2+slide_gap;
            polygon([[-10,-g-1.22],[0,-g],[10,-g-1.22],[10,g+1.22],[0,g],[-10,g+1.22]]);
        }
    }
    color(ms_glove_color) translate(ms_palm) translate([0,0,-0.3]) linear_extrude(3.35)
        ms_round(2.4,5.4,0.46);
}
module ms_sign_world(){
    if(ms_indexed) translate([0,ms_center.y,ms_center.z]) rotate([ms_lean,0,0])
        translate([0,ms_back/2,0.17-4]) rotate([90,0,0]) children();
    else if(ms_single)
        scale([ms_side_sign,1,1]) ms_hand_pose()
            translate(ms_socket) translate([ms_shift,2,ms_low+7])
            rotate([90,0,0]) scale([ms_side_sign,1,1]) children();
    else ms_world() children();
}
module ms_hand_pose(){
    if(ms_round_joint) turn_arm(arm_angle) children();
    else translate([0,0,-26]) rotate([arm_angle,0,0]) translate([0,0,26]) children();
}
// A collar reinforces the jaw and levels the top of either glove.
// The socket is rectangular to prevent the sign turning inside the hand.
module ms_socket_hand(){
    difference(){
        union(){
            children();
            color(ms_glove_color) translate(ms_socket) ms_slab(9.4,8.4,2,-ms_sleeve,ms_sleeve);
        }
        color(ms_glove_color) translate(ms_socket){
            translate([-2.5-stem_gap,-2-stem_gap,-ms_stem-0.65])
                cube([5+2*stem_gap,4+2*stem_gap,ms_stem+1.65]);
            hull() for(i=[0,1]) translate([0,0,-0.63+0.7*i])
                linear_extrude(0.1) square([5+2*stem_gap+1.2*i,4+2*stem_gap+1.2*i],center=true);
        }
    }
}
module ms_one_raw(){
    if(ms_round_joint) {
        color(ms_arm_color) ms_round_post(sign_peg_trim);
        ms_socket_hand() difference(){hand(character);color(ms_arm_color) sphere(r=50.18);}
    } else if(shoulder_joint=="pivot") ms_socket_hand() swivel_hand(character,0);
    else {
        color(ms_arm_color) ms_mount();
        difference(){ms_hand_pose() ms_socket_hand() hand(character);color(ms_arm_color) sphere(r=50.18);}
    }
}
module ms_fitted(){
    if(ms_single){
        if(shoulder_joint=="pivot") shoulder_hub(character);
        if(shoulder_joint=="fixed") ms_one_raw();
        else ms_hand_pose() ms_one_raw();
    } else if(ms_indexed) turn_arm(ms_a) ms_reach();
    else ms_gripper();
}
module ms_arms_live(){
    if(ms_single) {
        scale([ms_side_sign,1,1]) ms_fitted();
        scale([-ms_side_sign,1,1]) fitted_hand(character);
    }else for(s=[1,-1]) scale([s,1,1]) ms_fitted();
}
module ms_one_bed(){
    if(ms_round_joint && hand_type(character)!="claw")
        translate([48,0,3.5-round_pin]) rotate([0,-90-arm_tilt,0]) children();
    else arm_on_bed(shoulder_joint=="pivot") children();
}
module ms_arms_bed(pair_too=false){
    if(ms_single){
        scale([ms_side_sign,1,1]) ms_one_bed() ms_one_raw();
        if(pair_too) scale([-ms_side_sign,1,1]) ms_one_bed()
            if(shoulder_joint=="pivot") swivel_hand(character,0);else fitted_hand_zero();
    } else translate([0,0,-ms_floor]) for(s=[-1,1]) scale([s,1,1])
        if(ms_indexed) ms_reach(); else ms_gripper();
}
module ms_mounted(){
    ms_arms_live();
    ms_sign_world(){
        ms_frame();
        translate([0,0,ms_back+0.08]) ms_cards();
    }
}

ms_hand_y=-56.3;
ms_seat=-26.9;
ms_bottom=ms_seat-5;
ms_floor=ms_indexed?-31.1:-29.13+arm_gap;
module ms_world(){
    translate([0,ms_hand_y+ms_back/2,ms_bottom]) rotate([90,0,0]) children();
}
module ms_mitt(){
    difference(){
        union(){
            translate([39,ms_hand_y,0]) ms_slab(14,15,4,ms_floor,10.7);
            // The fingers curl over the front edge of the grip.
            for(i=[0:2]) translate([34+3.9*i,ms_hand_y-6.1,0])
                ms_slab(4.7,5.1,2.23,ms_floor,10.9+(i==1?1.15:0));
            translate([36.3,ms_hand_y+4.4,0]) ms_slab(8.1,6.1,2.9,ms_floor,12.1);
        }
        translate([25,ms_hand_y-ms_back/2-slide_gap,ms_seat]) cube([16.45,ms_back+2*slide_gap,20]);
    }
}
module ms_bar(a,b,r,s,h) {
    hull(){
        translate([a[0],a[1],ms_floor]) cylinder(r=r,h=h,$fn=36);
        translate([b[0],b[1],ms_floor]) cylinder(r=s,h=h,$fn=36);
    }
}
module ms_gripper(){
    color(ms_arm_color) union(){
        ms_mount();
        difference(){
            union(){
                ms_bar([44,0],[54,-7],5.35,5.1,8.0);
                ms_bar([54,-7],[55,-26],5.1,4.7,8.0);
                ms_bar([55,-26],[47,-43],4.7,4.6,8.0);
                ms_bar([47,-43],[39,-50],4.6,4.4,8.0);
            }
            sphere(r=50.32,$fn=80);
        }
    }
    color(ms_glove_color) ms_mitt();
    color(ms_cuff_color) translate([44.3,-46.25,0]) rotate([0,0,-38])
        ms_slab(12.5,6.8,2.3,ms_floor,9.5);
}
ms_tray_h=1.6+5*(ms_t+letter_relief+0.12);
module ms_tray(){
    color(ms_body) difference(){
        ms_slab(55.2,29.2,3.2,0,ms_tray_h);
        ms_slab(51.6,25.6,1.4,1.6,ms_tray_h+1);
        for(s=[-1,1]) translate([s*26,0,ms_tray_h/2+1.6])
            cube([8,13,ms_tray_h],center=true);
    }
}
module ms_stored(n=3,z=ms_tray_z){
    translate([0,0,z]) rotate([0,0,crown_profile=="dome"?90:0]){
        ms_tray();
        if(n>0)for(i=[0:n-1]) translate([0,-ms_h/2,1.6+i*(ms_t+letter_relief+0.12)])
            ms_cards(ms_wrap(ms_phrases[(i+1)%7]));
    }
}
module ms_kit(){
    if(ms_single)
        translate([ms_side_sign*(hand_type(character)=="claw"?-34:42),10,0]) ms_arms_bed();
    else translate([0,12,0]) ms_arms_bed();
    translate([0,ms_single?52:39,0]) ms_frame();
    translate([0,-24,0]) ms_cards(ms_text,true);
    translate([0,-65,0]) ms_tray();
    translate([ms_single?0:-12,19,0]) ms_print_keys();
}


if(ms_active || display_mode=="sign_only" || display_mode=="sign_kit" || display_mode=="sign_arms")
    assert(arm_on(character),"Enable arms first.");
if(ms_active && shoulder_joint=="pivot" && !ms_single)
    echo("Remove both pivot hubs. The two-handed fixed frame fits their keyed sockets.");
if(include_lid_spring && (display_mode=="assembled" || display_mode=="print_plate" ||
    display_mode=="print_body" || display_mode=="lid_spring"))
    echo(str("Spring blade = ",blade_t," mm; ",auto_spring_strength?"auto":"manual",
        ", target ",spring_strength,"%, lid factor ",load_factor,
        ", head parts ",round(head_mass*100)/100," g",
        (blade_raw<0.60 || blade_raw>1.60)?" (limited to 0.60-1.60 mm)":""));
active_gallery=gallery_group(display_mode,character);
if(active_gallery!="") gallery(active_gallery);

else if(display_mode=="sign_kit") ms_kit();
else if(display_mode=="sign_only") ms_mounted();
else if(display_mode=="sign_loaded") ms_stored(5,0);
else if(display_mode=="sign_frame") ms_frame();
else if(display_mode=="sign_insert") ms_cards(ms_text,true);
else if(display_mode=="sign_row") ms_single_row();
else if(display_mode=="sign_refills") ms_refills();
else if(display_mode=="sign_tray") ms_tray();
else if(display_mode=="sign_arms") ms_arms_bed();
else if(display_mode=="arms" && ms_active) ms_arms_bed(true);
else if(display_mode=="sign_storage") buddy(character,opening(80));
else if(display_mode=="assembled") assembly_view(character,opening(lid_open_angle));
else if(display_mode=="print_plate") u1_plate(character);
else if(display_mode=="shell_pair") shell_pair();
else if(display_mode=="ring_pair") ring_pair();
else if(display_mode=="shoulder_section") shoulder_section(character);
else if(display_mode=="arm_keys") color(keeper_color) arm_keys();
else if(display_mode=="shoulders"){
    assert(shoulder_joint=="pivot","Select pivot first.");
    pivot_plate(true);
}
else if(display_mode=="arms" && shoulder_joint=="pivot")pivot_plate(false);
else if(display_mode=="arms") pair("arm");
else if(display_mode=="legs") pair("leg");
else if(display_mode=="ears") pair("ear");
else if(display_mode=="lid_spring" || display_mode=="spring_axles") {
    assert(include_lid_spring,"Enable the lid spring first.");
    on_bed(display_mode);
}
else if(display_mode=="print_body" || display_mode=="print_accessories")
    print_plate(display_mode);
else on_bed(display_mode);

// Parameter guides for the preview. Each card groups controls for one feature.
// A card without a leader refers to the view or to an unavailable feature.
function _pg_x(p,t)=[p.x,p.y*cos(t)-p.z*sin(t),p.y*sin(t)+p.z*cos(t)];
function _pg_y(p,t)=[p.x*cos(t)+p.z*sin(t),p.y,p.z*cos(t)-p.x*sin(t)];
function _pg_z(p,t)=[p.x*cos(t)-p.y*sin(t),p.x*sin(t)+p.y*cos(t),p.z];
function _pg_screen(p)=_pg_x(_pg_y(_pg_z(p,-$vpr.z),-$vpr.y),-$vpr.x);
function _pg_rot(p,v)=_pg_z(_pg_y(_pg_x(p,v.x),v.y),v.z);
function _pg_clip(s,n=38)=len(s)<=n?s:str(_pg_clip_tail(s,n-3),"...");
function _pg_clip_tail(s,n)=n<1?"":str(_pg_clip_tail(s,n-1),s[n-1]);
function _pg_line(name,v)=str(name,"  ",_pg_clip(str(v),max(9,43-len(name))));
function _pg_h(card)=2.8+1.79*len(card[2]);
function _pg_sum(a,i=0)=i==len(a)?0:a[i]+_pg_sum(a,i+1);
function _pg_yp(c,mid)=is_undef(c[0])?mid:_pg_screen(c[0]).y;
module _pg_draw(c,side,at,sz){
    hue=["#126987","#873E83","#1E7761","#B54425","#39509A","#9C395D","#675028"][c[3]%7];
    lines=c[2];
    w=(max([for(t=concat([c[1]],lines)) len(t)])*.88+2.25)*sz;
    h=(_pg_h(c)-.52)*sz;
    translate(at) {
        color("#F3F7FC") translate([side<0?-w:0,-h/2,0]) cube([w,h,.08*sz]);
        color(hue) translate([side<0?-.3*sz:0,-h/2,.08*sz]) cube([.3*sz,h,.10*sz]);
        for(i=[-1:len(lines)-1])
            color(i<0?hue:"#112D44")
                translate([side*.87*sz,h/2-sz*(1.16+(i+1)*1.79),.13*sz])
                    linear_extrude(.09*sz)
                        text(i<0?c[1]:lines[i],size=sz,font="Liberation Mono:style=Bold",
                            halign=side<0?"right":"left",valign="center",$fn=10);
    }
    if(!is_undef(c[0])){
        p=_pg_screen(c[0]);
        tip=p+[0,0,.62*sz];
        src=at+[0,0,.13*sz]; v=tip-src;
        az=atan2(v.y,v.x); el=atan2(v.z,norm([v.x,v.y]));
        color(hue) translate(p) cylinder(h=.62*sz,r=.09*sz,$fn=8);
        for(edge=[1,0]) color(edge?"#FFFFFF":hue) translate([0,0,-edge*.18*sz]){
            translate(src) rotate([0,90-el,az]) cylinder(h=norm(v),r=(edge?.16:.09)*sz,$fn=8);
            translate(tip) rotate([0,-el,az]) scale(edge?[1.17,1.34,1]:[1,1,1])
                linear_extrude(.14*sz) polygon([[0,0],[-1.45*sz,.54*sz],[-1.45*sz,-.54*sz]]);
        }
    }
}
module _pg_layout(cards,lo,hi){
    pts=concat([for(x=[lo.x,hi.x],y=[lo.y,hi.y],z=[lo.z,hi.z]) _pg_screen([x,y,z])],
               [for(c=cards) if(!is_undef(c[0])) _pg_screen(c[0])]);
    x0=min([for(p=pts)p.x]); x1=max([for(p=pts)p.x]);
    y0=min([for(p=pts)p.y]); y1=max([for(p=pts)p.y]); ym=(y0+y1)/2;
    sz=max(.08,max(x1-x0,y1-y0)*.023);
    front=max([for(p=pts)p.z])+sz;
    for(side=[-1,1]){
        col=[for(i=[0:len(cards)-1]) let(q=cards[i][0])
             if(is_undef(q)?(i%2==0?1:-1)==side:(_pg_screen(q).x<(x0+x1)/2?-1:1)==side) cards[i]];
        total=_pg_sum([for(c=col)_pg_h(c)])*sz;
        space=max(0,y1-y0-total);
        if(len(col)) for(i=[0:len(col)-1]){
            y=_pg_yp(col[i],ym);
            before=_pg_sum([for(j=[0:len(col)-1]) let(yj=_pg_yp(col[j],ym))
                if(yj<y || (yj==y && j<i)) _pg_h(col[j])]);
            cy=ym-total/2+(before+_pg_h(col[i])/2)*sz+space*(y-ym)/max(.001,y1-y0);
            rotate($vpr) _pg_draw(col[i],side,[side<0?x0-3.5*sz:x1+3.5*sz,cy,front],sz);
        }
    }
}
module _pg_annotations(){
    _a=display_mode=="assembled"; _b=display_mode=="print_plate"; _r=_b?135:ball_r*1.6;
        _e=ear_type(character); _family=is_in(_e,["cap","viking"])?3:_e=="quills" && character!="tails"?2:is_in(_e,["grogu","pup"])?1:0;
        _sign=!ms_active?0:ms_single?1:2;
        _poses=_b?u1_layout(_family,leg_on(character) && twin(character),_sign):[];
        function _slot(i,z,dx=0,dy=0)=let(t=_poses[i],hand=_sign==1?ms_side_sign:1) [hand*t.x,t.y,z]+_pg_z([dx,dy,0],hand*t.z);
        function _cap(q)=[0,axis_y,0]+_pg_x(q-[0,axis_y,0],-opening(lid_open_angle));
    _pg_loc0=_b?_slot(3,ball_r):_a?_cap([0,0,ball_r]):undef;
    _pg_loc1=_a?[ball_r,0,0]:_b?_slot(0,3,dual_buttons?14:-9):undef;
    _pg_loc2=!arm_on(character)?undef:_b?_slot(6,5):_a?[44,0,-26]:undef;
    _pg_loc3=!leg_on(character)?undef:_b?_slot(4,4):_a?[18,0,-53]:undef;
    _pg_loc4=!ear_on(character)?undef:_b?_slot(8,5):_a?_cap([22,0,48]):undef;
    _pg_loc5=_b?_slot(0,4,0,-ball_r):_a?[0,-ball_r,0]:undef;
    _pg_loc6=_a?[0,axis_y,0]:_b && include_lid_spring?_slot(1,3,-8,25.8):undef;
    _pg_loc7=!ms_active?undef:_a?[0,ms_hand_y,ms_bottom+ms_h/2]:_b?_slot(_family==1 || _family==2?10:9,2):undef;
    _pg_cards=[
        if(Labels_character) [undef,"Character",[
            _pg_line("character",character),
            _pg_line("display_mode",display_mode),
            _pg_line("section_position",section_position),
            _pg_line("portrait_gallery",portrait_gallery),
            _pg_line("gallery_labels",gallery_labels)],0],
        if(Labels_character) [_pg_loc0,"Shell",[
            _pg_line("lid_open_angle",lid_open_angle)],0],
        if(Labels_character) [_pg_loc1,"Button",[
            _pg_line("button_press",button_press)],0],
        if(Labels_accessories) [_pg_loc2,"Arm",[
            _pg_line("arms",arms),
            _pg_line("arm_style",arm_style),
            _pg_line("shoulder_joint",shoulder_joint),
            _pg_line("arm_gap",arm_gap),
            _pg_line("cylinder_gap",cylinder_gap),
            _pg_line("arm_pin_relief",arm_pin_relief),
            _pg_line("arm_lock",arm_lock)],1],
        if(Labels_accessories) [undef,"Arm +",[
            _pg_line("shoulder_gap",shoulder_gap),
            _pg_line("hub_clearance",hub_clearance),
            _pg_line("arm_angle",arm_angle)],1],
        if(Labels_accessories) [_pg_loc3,"Feet",[
            _pg_line("legs",legs),
            _pg_line("footwear",footwear),
            _pg_line("long_heels",long_heels)],1],
        if(Labels_accessories) [_pg_loc4,"Head",[
            _pg_line("ears",ears),
            _pg_line("tails_style",tails_style)],1],
        if(Labels_accessories) [undef,"Accessories",[
            _pg_line("peg_gap",peg_gap)],1],
        if(Labels_mechanism) [_pg_loc1,"Button",[
            _pg_line("dual_buttons",dual_buttons),
            _pg_line("hook_engagement",hook_engagement),
            _pg_line("hook_gap",hook_gap)],2],
        if(Labels_mechanism) [_pg_loc5,"Ring",[
            _pg_line("Ring fit","Press Fit")],2],
        if(Labels_mechanism) [_pg_loc6,"Hinge",[
            _pg_line("hinge_pin_diameter",hinge_pin_diameter),
            _pg_line("include_lid_spring",include_lid_spring),
            _pg_line("auto_spring_strength",auto_spring_strength),
            _pg_line("spring_strength",spring_strength)],2],
        if(Labels_mechanism) [undef,"Mechanism",[
            _pg_line("head_accessory_grams",head_accessory_grams)],2],
        if(Labels_mechanism) [_pg_loc0,"Shell",[
            _pg_line("crown_profile",crown_profile)],2],
        if(Labels_message_sign) [_pg_loc7,"Message sign",[
            _pg_line("sign_enabled",sign_enabled),
            _pg_line("sign_grip",sign_grip),
            _pg_line("sign_height",sign_height),
            _pg_line("stem_gap",stem_gap),
            _pg_line("sign_peg_trim",sign_peg_trim),
            _pg_line("show_sign_storage",show_sign_storage)],3],
        if(Labels_message) [_pg_loc7,"Message",[
            _pg_line("message_format",message_format),
            _pg_line("message_choice",message_choice),
            _pg_line("custom_message",custom_message),
            _pg_line("message_lines",message_lines),
            _pg_line("message_font",message_font),
            _pg_line("letter_relief",letter_relief),
            _pg_line("letter_scale",letter_scale)],4],
        if(Labels_sign_details) [_pg_loc7,"Sign details",[
            _pg_line("slide_gap",slide_gap),
            _pg_line("card_catch",card_catch),
            _pg_line("sign_badge",sign_badge)],5],
        if(Labels_color) [undef,"Color",[
            _pg_line("override_character_colors",override_character_colors),
            _pg_line("trim_color",trim_color),
            _pg_line("ivory_color",ivory_color),
            _pg_line("skin_color",skin_color),
            _pg_line("red_detail_color",red_detail_color),
            _pg_line("gold_detail_color",gold_detail_color),
            _pg_line("highlight_color",highlight_color)],6],
        if(Labels_color) [undef,"Color +",[
            _pg_line("keeper_color",keeper_color)],6],
        if(Labels_color) [_pg_loc0,"Shell",[
            _pg_line("shell_color",shell_color),
            _pg_line("ink_color",ink_color),
            _pg_line("eye_color",eye_color)],6],
        if(Labels_color) [_pg_loc5,"Ring",[
            _pg_line("ring_color",ring_color)],6],
        if(Labels_color) [_pg_loc1,"Button",[
            _pg_line("button_color",button_color)],6],
        if(Labels_color) [_pg_loc2,"Arm",[
            _pg_line("arm_color",arm_color),
            _pg_line("glove_color",glove_color)],6],
        if(Labels_color) [_pg_loc3,"Feet",[
            _pg_line("shoe_color",shoe_color)],6],
        if(Labels_color) [_pg_loc6,"Hinge",[
            _pg_line("lid_spring_color",lid_spring_color),
            _pg_line("pin_color",pin_color),
            _pg_line("spring_axle_color",spring_axle_color)],6],
        if(Labels_color) [_pg_loc7,"Sign",[
            _pg_line("sign_theme",sign_theme),
            _pg_line("override_sign_colors",override_sign_colors),
            _pg_line("sign_frame_color",sign_frame_color),
            _pg_line("sign_paper_color",sign_paper_color),
            _pg_line("sign_text_color",sign_text_color),
            _pg_line("sign_accent_color",sign_accent_color)],6]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,-_r],[_r,_r,_r]);
}
if($preview && (Labels_character ||
    Labels_accessories ||
    Labels_mechanism ||
    Labels_message_sign ||
    Labels_message ||
    Labels_sign_details ||
    Labels_color)) _pg_annotations();
