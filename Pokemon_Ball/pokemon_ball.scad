/* ==========================================================================

   Parametric pokemon ball.
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   DESCRIPTION
   -----------
  

   This file is deliberately documented for safe parameter and geometry edits.
   ========================================================================== */


/* [View and export] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view_and_export = false;
// Print Bed lays out the ball and selected stand at full size. Split into objects in the slicer for multiple plates.
display_mode = "assembled"; // [assembled:Assembled, print_bed:Print Bed, print_layout:Print Bed - Ball only, section:Section, button_section:Button section, spring_section:Spring section, fit_test:Fit test, retrofit:Replacement rings and spring, spring_test:Spring test, spring_pair_test:Spring pair test, snap_section:Snap section, crown_test:Crown sample,mechanism:Mechanism plate,collection:Collection preview,base_tile:Orbit tile,join_key:Tile keys,nameplate:Nameplate,wall_guide:Wall spacing guide,ring_pair:Ring pair, latch_test:Latch test, button:Button, button_core:Button core, face_collar:Face collar, upper_ring:Upper ring, lower_ring:Lower ring, shell_pair:Shell pair, upper_shell:Upper shell, lower_shell:Lower shell, pin:Pin, keeper:Button keeper, spring_axles:Spring axles, lid_spring:Lid spring, stand:Stand only]
// Spring travel ends at 80 degrees. Compact Vinge displays a closed ball.
lid_open_angle = 0; // [0:1:180]
// Preview the latch from 0% at rest to 100% pressed. Part exports stay relaxed.
button_press = 0; // [0:1:100]
// Separate the assembly in mm to inspect the fit. Use 0 for normal assembly.
exploded_offset = 0; // [0:1:35]

/* [Ball design] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_ball_design = false;
// Pick a series, then use its matching menu. Choose Front to read labels in Assembled view.
ball_series = "original"; // [original:Original 26,special:Pokemon Special,elements:Trainer Elements,sports:Sports,games:Arcade,orbitals:Sky and Nature,treats:Sweet Shop]
// Original 26. The other menus apply only to their own series.
ball_type = "classic"; // [gallery:Gallery - Original 26,classic:Classic - Poke Ball,great:Great Ball,ultra:Ultra Ball,master:Master Ball,premier:Premier Ball,luxury:Luxury Ball,love:Love Ball,quick:Quick Ball,moon:Moon Ball,friend:Friend Ball,level:Level Ball,lure:Lure Ball,heavy:Heavy Ball,fast:Fast Ball,sport:Sport Ball,repeat:Repeat Ball,timer:Timer Ball,nest:Nest Ball,net:Net Ball,dive:Dive Ball,heal:Heal Ball,dusk:Dusk Ball,cherish:Cherish Ball,park:Park Ball,dream:Dream Ball,safari:Safari Ball]
// Pokemon Special
special_design = "gallery"; // [gallery:Gallery - Pokemon Special,hisui:Hisui,feather:Feather,wing:Wing,jet:Jet,leaden:Leaden,gigaton:Gigaton,origin:Origin,strange:Strange,beast:Beast,gs:GS]
// Trainer Elements
elements_design = "gallery"; // [gallery:Gallery - Trainer Elements,flame:Flame,aqua:Aqua,sprout:Leaf,bolt:Volt,ice:Frost,psy:Mind,specter:Ghost,stone:Boulder,steel:Alloy,toxin:Poison]
// Sports
sports_design = "gallery"; // [gallery:Gallery - Sports,football:Football,tennis:Tennis,bandy:Bandy,golf:Golf,basket:Basketball,baseball:Baseball,beach:Beach,bowling:Bowling,volley:Volleyball,eight:Eight]
// Arcade
games_design = "gallery"; // [gallery:Gallery - Arcade,minecraft:Minecraft,creeper:Creeper,tnt:TNT,sonic:Sonic,mario:Mario,luigi:Luigi,fungus:Mushroom,star:Power Star,pixel:Pixel Heart,boo:Arcade Ghost]
// Sky and Nature
orbitals_design = "gallery"; // [gallery:Gallery - Sky and Nature,saturn:Saturn,solar:Sunrise,luna:Eclipse,rocket:Rocket,comet:Comet,alpine:Alpine,pine:Forest,wave:Wave,cloud:Rain,bloom:Blossom]
// Sweet Shop
treats_design = "gallery"; // [gallery:Gallery - Sweet Shop,melon:Watermelon,kiwi:Kiwi,berry:Strawberry,citrus:Orange,ananas:Pineapple,donut:Doughnut,honey:Honey,choco:Chocolate,pepper:Peppermint,cookie:Cookie]
// Use two columns for the ten designs in each new series.
portrait_gallery = false;
// Show the markings on the shells. Use Shell pair and Brepia Color for multicolour 3MF. STL keeps geometry only. Disable for a smooth single-colour print.
show_markings = true;
// Relief follows the shell markings. Classic, Premier and Park have no shell artwork. Recesses stay under 0.6 mm.
marking_finish = "flat"; // [flat:Flat,subtle:Subtle - up to 0.4 mm,sculpted:Sculpted - up to 0.8 mm]
// Use one colour for both shells with Subtle or Sculpted. Keep Show markings on.
monochrome_relief = false;

/* [Stand design] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_stand_design = false;
// Gallery compares all stands. Select Stand only under View and export to print one.
stand_style = "orbit"; // [gallery:Gallery - all stands,none:No stand,orbit:A - Orbit,crown:B - Krona,vortex:C - Virvel,wing:D - Vinge wall shelf]
// Original 26 only. Pick one row for a two-column phone view.
gallery_row = 0; // [0:All rows,1:Row 1,2:Row 2,3:Row 3,4:Row 4,5:Row 5]
// In the stand gallery, turn off to see the cradles on their own.
gallery_balls = true;
// Add a contrasting stripe to Orbit. Turn off for a single colour.
orbit_band = true;
// Full depth clears the opening lid. Lift the ball off the compact shelf before opening.
wall_depth = "full"; // [full:Full opening,compact:Closed display]
// Shank clearance in mm. Choose the anchor to suit your wall.
screw_hole = 4.5; // [3.5:0.5:5.0]
// Standalone plaque or raised lettering on the Orbit tile. Leave blank for the ball name.
collection_name = "";
// Preview a row of Orbit tiles or Vinge shelves. Print each item separately.
collection_count = 3; // [2:1:6]
// Side clearance for the two flat connector keys, in mm.
tile_gap = 0.25; // [0.15:0.05:0.45]

/* [Ball size] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_ball_size = false;
// Nominal shell diameter in mm, excluding the raised button and hinge.
ball_diameter = 77.78; // [60:0.01:140]

/* [Shell printing] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_shell_printing = false;
// Dome and Dome Light avoid the flat bridge. Dome adds weight. Use 0.16 mm for Dome below 75 mm diameter. Near the top use 0.08 mm for Light or Dome Light, 0.10 mm for Fine and 0.20 mm for Standard.
crown_profile = "sphere"; // [sphere:Original sphere,light:Light - variable layers,dome:Dome - 0.20 mm,dome_light:Dome Light - variable layers,fine:Fine - short bridge,coarse:Standard - thicker roof]

/* [Assembly fit] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_assembly_fit = false;
// Adaptive adjusts only the button and spring clips. The rings always use Press Fit.
fit_profile = "adaptive"; // [adaptive:Adaptive - firmer snaps,original:Original]
// Fine adjustment in mm for adaptive button and spring snaps. Positive increases retention. Start at zero and print the test pieces first.
fit_trim = 0.00; // [-0.08:0.02:0.08]

/* [Mechanical locks] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_mechanical_locks = false;
// Seat the button first. Slide the flat keeper down behind BOTH tongues, pads toward the button, until both outside hooks click.
button_lock = true;
// Closed spring eyes use two loose axles. Insert and centre both axles BEFORE fitting the shells. The shells retain them.
spring_lock = true;

/* [Button and catch] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_button_and_catch = false;
// Choose a complete button. Use button_section and button_press to check travel.
button_style = "integrated_ring"; // [separate_collar:Separate collar,one_piece:One piece - moving rim,integrated_ring:Integrated ring - fixed rim]
// Visible gap per side in mm around the centre. Extra clearance at the top allows tilt. One piece uses a decorative groove.
button_face_gap = 0.30; // [0.25:0.05:0.75]
// Gap per side in mm for a 20.8 mm white rim. A smaller moving rim adds clearance. Reprint both black rings after changes.
button_clearance = 0.30; // [0.25:0.05:0.65]
// Integrated ring only. Raised spherical cap, or a flat centre flush with the rim.
domed_button = true;
// Integrated ring with domed_button. Centre height from the fixed rim in mm.
button_standout = 2.45; // [1.00:0.05:4.00]
// Rise of the spherical face from edge to centre in mm. Zero gives a flat top.
button_dome_rise = 0.45; // [0.00:0.05:1.00]
// Hidden vertical gap above the hook and blade on the print bed. Allow at least two print layers.
button_bridge_gap = 0.40; // [0.30:0.05:0.65]
// One piece only. The outer rim moves with the pad.
button_rim_radius = 10.35; // [9.50:0.05:10.4]
// Projection beyond the nominal sphere. For integrated_ring this sets the fixed rim.
button_projection = 0.60; // [0.00:0.05:2.30]
// Separate collar only. Extra radial clearance for the push-fit collar sockets. Adjust after the latch sample.
collar_fit = 0.04; // [-0.04:0.02:0.16]

/* [Latch fit and travel] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_latch_fit_and_travel = false;
// Return blade thickness in mm. A thicker blade resists the button press.
button_filament_thickness = 1.00; // [0.85:0.05:1.20]
// Base side clearance per key in mm. Adaptive reduces this by up to 0.05 mm.
key_clearance = 0.20; // [0.12:0.02:0.32]
// Base overlap per key in mm. Adaptive adds 0.16 to 0.24 mm before trim.
snap_overlap = 0.48; // [0.40:0.02:0.60]
// Key height above its seat in snap_section only (0 = clicked in).
snap_lift = 0; // [0:0.1:11]
// Positive overlap with the black ledge at rest.
hook_engagement = 0.70; // [0.45:0.05:0.85]
// Hook travel at the pad stop. The centre travels less.
button_travel = 1.65; // [1.50:0.05:1.85]

/* [Snap-in opening spring] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_snap_in_opening_spring = false;
// Enable crossbars, travel stops and the separate bow spring.
include_lid_spring = true;
// Both bow directions work with either fitting. Inspect spring_section before export.
spring_direction = "inward"; // [inward:Inward (single arc),outward:Outward (curled ends)]
// Scale by diameter and compensate for Dome or Dome Light. Off uses the reference blade at all sizes and profiles.
auto_spring_strength = true;
// Target spring stiffness in percent. Check the calculated blade thickness in the console.
spring_strength = 100; // [60:5:150]

/* [Spring dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spring_dimensions = false;
// Reference blade in mm at 77.78 mm and 100%. The eyes and mounting bars stay unchanged.
lid_spring_thickness = 0.80; // [0.75:0.05:0.9]
// Changing the width also changes the spacing of both sets of cheeks.
lid_spring_width = 12.0; // [10.0:0.5:12.5]
// Open clips only. Base clip opening in mm. Adaptive narrows it for the 3.70 mm journal. See console for final values.
spring_mouth = 3.40; // [3.3:0.05:3.55]
// Inward only. Increase to reduce preload. The free tip spacing must exceed the widest opening.
free_half_angle = 50; // [46:1:52]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Edit individual colours to override the preset. Enable to apply every swatch, including unchanged defaults.
override_ball_colors = false;
// Preview colour for both shells in monochrome relief mode.
relief_colour = "#D2DCE2";
// Colour in OpenSCAD. The STL is a single solid.
stand_color = "#323640";
// Preview colour of the lid.
top_shell_color = "#E3350D";
// Preview colour of the lower shell.
bottom_shell_color = "#F4F5F7";
// Preview colour of the centre rings.
band_color = "#22252A";
// Preview colour of the push button.
button_color = "#FFFFFF";
// Preview colour of the removable spring.
lid_spring_color = "#E8B130";
// Applies to designs using this marking layer.
marking_1_color = "#FFD32A";
// Applies to designs using this marking layer.
marking_2_color = "#F4F5F7";
pin_color = "#8C96A6";
keeper_color = "#19A695";
spring_axle_color = "#669ABC";
// Collection label lettering.
stand_label_color = "#F4F5F7";

/* [Resolution] */
// Segments per circle. Increase for smoother curves or lower for faster previews.
resolution = 80; // [48:8:160]
// Stand curves. Small gallery previews use fewer facets.
stand_resolution = 128; // [48:8:224]

/* [Hidden] */
// Additional collections. Rows hold ID, label, palette and lower shell ink numbers.
series_keys=["special","elements","sports","games","orbitals","treats"];
series_rows=[
    ["hisui","Hisui",["#C93629","#F2C68B","#453429","#EDB451","#522F21","#F6C054"],[1]],
    ["feather","Feather",["#79CDF1","#ECD197","#20212B","#F4F5F7","#F4F5F7","#214E85"],[1]],
    ["wing","Wing",["#2875BC","#ECD197","#20212B","#F4F5F7","#F4F5F7","#E93B41"],[1]],
    ["jet","Jet",["#1D3056","#ECD197","#20212B","#FFCF22","#65C9FF","#FFCF22"],[1]],
    ["leaden","Leaden",["#697586","#E7BC83","#20212B","#FFCF22","#343E51","#C6CCDB"],[1]],
    ["gigaton","Gigaton",["#323641","#D6A666","#20212B","#FFCF22","#949FB2","#FFCF22"],[1]],
    ["origin","Origin",["#CB1538","#9F1236","#70112C","#FFBC53","#FF6364","#FFD575"],[2]],
    ["strange","Strange",["#58CCAD","#98E6CF","#247D77","#F4F5F7","#227370","#F5EDAC"],[1]],
    ["beast","Beast",["#153697","#153697","#20212B","#F4F5F7","#62E9F9","#FFCF22"],[1,2]],
    ["gs","GS",["#D99C22","#C6CDD9","#20212B","#F4F5F7","#FFD869","#824010"],[1]],
    ["flame","Flame",["#F04320","#FFF3D1","#20212B","#FFCF22","#FF9717","#FFF296"],[1]],
    ["aqua","Aqua",["#006DC9","#CEF8FB","#133A70","#F4F5F7","#39E1FF","#F4F5F7"],[1]],
    ["sprout","Leaf",["#23A859","#FCF2C7","#20212B","#F4F5F7","#B1EB49","#095233"],[1]],
    ["bolt","Volt",["#FFE11E","#282439","#20212B","#FFCF22","#282439","#FF7631"],[2]],
    ["ice","Frost",["#8BE2FF","#EAF9FF","#235694","#F4F5F7","#1351A4","#F4F5F7"],[1]],
    ["psy","Mind",["#C1338D","#FFE5F3","#421449","#F4F5F7","#FFE7E1","#4C175D"],[1]],
    ["specter","Ghost",["#463388","#201732","#20212B","#F4F5F7","#9174F2","#FFD472"],[1]],
    ["stone","Boulder",["#956344","#EDC592","#50382B","#F4F5F7","#583E37","#FFE3AE"],[1]],
    ["steel","Alloy",["#879AAA","#475870","#172B3B","#F4F5F7","#DDECF7","#1C3946"],[1]],
    ["toxin","Poison",["#853FB5","#3B225A","#20212B","#F4F5F7","#E5A3FF","#B5ED35"],[1]],
    ["football","Football",["#F4F5F7","#F4F5F7","#20212B","#F4F5F7","#20212B"],[1]],
    ["tennis","Tennis",["#C2EC23","#C2EC23","#F4F5F7","#C2EC23","#F4F5F7"],[1]],
    ["bandy","Bandy",["#FF5412","#FF5412","#B72C09","#FF5412","#BE300A","#FF9829"],[1,2]],
    ["golf","Golf",["#F4F5F7","#F4F5F7","#DCE3EB","#F4F5F7","#ADC2D5"],[1]],
    ["basket","Basketball",["#E77321","#E77321","#20212B","#E77321","#20212B"],[1]],
    ["baseball","Baseball",["#FFF8ED","#FFF8ED","#E5D6C1","#F4F5F7","#CF2139"],[1]],
    ["beach","Beach",["#F4F5F7","#F4F5F7","#F4F5F7","#FFCF22","#E93743","#158BE7"],[1,2]],
    ["bowling","Bowling",["#6A24A5","#361269","#20212B","#6A24A5","#130C24","#BFA3FF"],[2]],
    ["volley","Volleyball",["#FFE034","#135FD2","#F4F5F7","#FFCF22","#135FD2","#F4F5F7"],[2]],
    ["eight","Eight",["#20212B","#20212B","#20212B","#F4F5F7","#F4F5F7","#20212B"],[]],
    ["minecraft","Minecraft",["#58B534","#955731","#61351E","#9A622F","#734028","#B7E650"],[1]],
    ["creeper","Creeper",["#65CD39","#4BA62D","#27792D","#63BA36","#289438","#112419"],[1]],
    ["tnt","TNT",["#EC3125","#C61F23","#20212B","#F4F5F7","#F4F5F7","#20212B"],[2]],
    ["sonic","Sonic",["#1050DD","#1339A0","#F4F5F7","#E22C29","#FFCF15","#F4F5F7"],[2]],
    ["mario","Mario",["#E92526","#1052B7","#20212B","#FFCF22","#F4F5F7","#E92526"],[1]],
    ["luigi","Luigi",["#15AB43","#153581","#20212B","#FFCF22","#F4F5F7","#15AB43"],[1]],
    ["fungus","Mushroom",["#E42530","#FFE1A7","#20212B","#F4F5F7","#F4F5F7","#20212B"],[2]],
    ["star","Power Star",["#FFCE13","#F19A00","#814518","#F4F5F7","#FFF789","#241938"],[1]],
    ["pixel","Pixel Heart",["#282146","#171731","#5949C9","#F4F5F7","#FF3049","#FFEDE7"],[1]],
    ["boo","Arcade Ghost",["#E82A41","#B91938","#20212B","#F4F5F7","#F4F5F7","#103F9F"],[1]],
    ["saturn","Saturn",["#1B1745","#29215A","#100E31","#F4F5F7","#F49384","#FFD574"],[2]],
    ["solar","Sunrise",["#F77036","#123570","#FFCA35","#FFCF22","#FFE05E","#FFF1B5"],[1]],
    ["luna","Eclipse",["#433990","#191533","#20212B","#F4F5F7","#F5DF97","#FFF7D9"],[2]],
    ["rocket","Rocket",["#172B51","#3156B3","#20212B","#F4F5F7","#F7FAF6","#F04D3E"],[1]],
    ["comet","Comet",["#29246B","#135AAB","#191747","#F4F5F7","#53E5F5","#FFFBAF"],[1]],
    ["alpine","Alpine",["#1C98C8","#103E56","#20212B","#F4F5F7","#103E56","#F4F5F7"],[2]],
    ["pine","Forest",["#9DDA9B","#165F50","#13463C","#F4F5F7","#156148","#FFD760"],[2]],
    ["wave","Wave",["#73DBE9","#1B3FA5","#133467","#F4F5F7","#1B3FA5","#F4F5F7"],[2]],
    ["cloud","Rain",["#558ABC","#263663","#243963","#F4F5F7","#F4F5F7","#76E5F8"],[2]],
    ["bloom","Blossom",["#F089BC","#7D2452","#4A1635","#F4F5F7","#FFD9EB","#FFCC22"],[1]],
    ["melon","Watermelon",["#F34855","#249945","#10562D","#F4F5F7","#22142B","#B4EE55"],[2]],
    ["kiwi","Kiwi",["#9BD443","#89512E","#5C361B","#F4F5F7","#F7F4B9","#3E2818"],[2]],
    ["berry","Strawberry",["#E32546","#C71234","#961027","#FFF0AA","#FFDE7C","#65B630"],[1]],
    ["citrus","Orange",["#FF8C14","#FA620A","#FFD18D","#F4F5F7","#FFFFCE","#FFBE4C"],[2]],
    ["ananas","Pineapple",["#FFC51E","#ED941B","#A05313","#F4F5F7","#BE6509","#20874B"],[1]],
    ["donut","Doughnut",["#FF8AC6","#D5803F","#8A4624","#F4F5F7","#FFF8DF","#773517"],[2]],
    ["honey","Honey",["#FFBC0D","#FF900C","#80411D","#F4F5F7","#8B4619","#FFEBA3"],[1]],
    ["choco","Chocolate",["#643326","#331B19","#B6875A","#F4F5F7","#9F5C3C","#FFC69A"],[1]],
    ["pepper","Peppermint",["#F4F5F7","#F4F5F7","#D8122D","#F4F5F7","#EA1535"],[1]],
    ["cookie","Cookie",["#D89443","#E4AD5F","#92502D","#F4F5F7","#562619","#FFD484"],[1]]
];

function series_find(t)=let(i=search([t],series_rows,1,0)[0]) is_num(i)?i:-1;
series_idx=search([ball_series],series_keys)[0];
new_series=is_num(series_idx);
series_selection=[special_design,elements_design,sports_design,games_design,orbitals_design,treats_design];
selected_type=new_series?series_selection[series_idx]:ball_type;
assert(!new_series || selected_type=="gallery" ||
    floor(series_find(selected_type)/10)==series_idx,"Choose a design from the active series.");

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
module front_station() {translate([0,-front_shift,0]) children();}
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
// Classic lid relative to Sphere. Keep existing settings for legacy profiles.
function crown_load(d) =
    crown_profile=="dome" ? lookup(d,[
        [60,1.12985], [77.78,1.23352], [100,1.36564], [120,1.41590], [140,1.47213]]) :
    crown_profile=="dome_light" ? lookup(d,[
        [60,1.05583], [77.78,1.06417], [100,1.07796], [120,1.08692], [140,1.09632]]) : 1;
load_factor=auto_spring_strength ? crown_load(ball_diameter) : 1;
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
seat_gap=0.10;
ring_diameter_gap=0; // Press Fit, nominally line to line.
skirt_gap=ring_diameter_gap/2;
echo(str("Ring fit Press Fit | diameter gap ",ring_diameter_gap," mm | per side ",skirt_gap," mm | axial gap ",seat_gap," mm"));
pivot_gap=adaptive_fit ? 0.17 : 0.22;
snap_floor=adaptive_fit ? -1.99 : -1.95;
step_z=-2.13;
tab_w=adaptive_fit ? 2.06 : 1.8;
tab_t=adaptive_fit ? 0.96 : 0.90;
tab_gap=adaptive_fit ? 0.36 : 0.40;
key_z=-9.85;
key_h=-key_z-0.50;
catch_z=12.25;
lug_angles=[-134,-67,67,134];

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
// Matching shells with four shallow ramped catches. Front latch lives on the ring.
// Revolve just the wall, so the two previews never share a full sphere.
function arc_pt(r,i)=let(a=asin(split_z/r)+(90-asin(split_z/r))*i/32)
    i==32 ? [0,r] : [r*cos(a), i==0 ? split_z : r*sin(a)];

// Palette order: lid, base, belt, button, then up to two inks.
function ball_colors(p) =
    let(chosen=[top_shell_color, bottom_shell_color, band_color, button_color, marking_1_color, marking_2_color],
        defaults=["#E3350D", "#F4F5F7", "#22252A", "#FFFFFF", "#FFD32A", "#F4F5F7"])
    [for (j=[0:len(p)-1])
        j>=len(chosen) ? p[j] :
        (override_ball_colors || chosen[j]!=defaults[j]) ? chosen[j] : p[j]];
function ball_palette(t) = ball_colors(design_palette(t));
function design_palette(t)=
    series_find(t)>=0 ? series_rows[series_find(t)][2] :
    t=="great" ? ["#0077DF", "#F4F5F7", "#22252A", "#F4F5F7", "#E82737"] :
    t=="ultra" ? ["#1F222B", "#F4F5F7", "#22252A", "#F4F5F7", "#FFD32A"] :
    t=="master" ? ["#5023A2", "#F4F5F7", "#22252A", "#F4F5F7", "#EC3696", "#F4F5F7"] :
    t=="premier" ? ["#F4F5F7", "#F4F5F7", "#D32634", "#F4F5F7"] :
    t=="luxury" ? ["#18191F", "#18191F", "#E2AA31", "#FFE290", "#F6C758", "#D32237"] :
    t=="love" ? ["#EC409C", "#F4F5F7", "#22252A", "#F4F5F7", "#F4F5F7", "#FF9DAF"] :
    t=="quick" ? ["#1964CC", "#1964CC", "#22252A", "#F4F5F7", "#FFDB25"] :
    t=="moon" ? ["#171B29", "#F4F5F7", "#22252A", "#F4F5F7", "#009AAE", "#FFDB37"] :
    t=="friend" ? ["#19AE57", "#F4F5F7", "#22252A", "#F4F5F7", "#ED3726", "#FFDA33"] :
    t=="level" ? ["#FFC51E", "#F4F5F7", "#22252A", "#F4F5F7", "#242435", "#E43038"] :
    t=="lure" ? ["#0396C3", "#F4F5F7", "#22252A", "#F4F5F7", "#D92C39", "#FFA436"] :
    t=="heavy" ? ["#777481", "#F4F5F7", "#22252A", "#F4F5F7", "#1653A8"] :
    t=="fast" ? ["#EB342A", "#F4F5F7", "#22252A", "#F4F5F7", "#FFCE1C"] :
    t=="sport" ? ["#F66914", "#F4F5F7", "#22252A", "#F4F5F7", "#FFE25E"] :
    t=="repeat" ? ["#DC2630", "#F4F5F7", "#22252A", "#F4F5F7", "#FFCA21", "#242431"] :
    t=="timer" ? ["#F4F5F7", "#F4F5F7", "#22252A", "#F4F5F7", "#393C48", "#E52B3B"] :
    t=="nest" ? ["#41864A", "#F4F5F7", "#22252A", "#F4F5F7", "#D49348"] :
    t=="net" ? ["#01A7A9", "#F4F5F7", "#22252A", "#F4F5F7", "#1E2436"] :
    t=="dive" ? ["#51BFF5", "#51BFF5", "#22252A", "#F4F5F7", "#F4F5F7", "#1066BD"] :
    t=="heal" ? ["#F6ABCE", "#F6ABCE", "#656EB5", "#A4B7F9", "#FFF1B3"] :
    t=="dusk" ? ["#1F2431", "#1F2431", "#E45A24", "#FF8431", "#36913D"] :
    t=="cherish" ? ["#E93231", "#E93231", "#352D39", "#C62929", "#443C49"] :
    t=="park" ? ["#FFC61D", "#F4F5F7", "#1688B1", "#FFD642"] :
    t=="dream" ? ["#F787C8", "#8C36AF", "#22252A", "#F4F5F7", "#EC1C97", "#D795F8"] :
    t=="safari" ? ["#E8CD8B", "#F4F5F7", "#22252A", "#F4F5F7", "#597843", "#BF7139"] :
    [top_shell_color,bottom_shell_color,band_color,button_color];
ink=ball_palette(selected_type);
// Artwork in a 100 mm master space. The second ink takes priority.
// Project from a tangent plane onto the shell. Local +Y points up the dome.
module badge(tilt=0,az=0) {
    rotate([0,0,az]) rotate([90-tilt,0,0]) translate([0,0,9])
        linear_extrude(55,convexity=12) children();
}
module oval(x,y,rx,ry,a=0) {
    translate([x,y]) rotate(a) scale([rx,ry]) circle(1,$fn=56);
}
module radial_band(a,b) { translate([0,0,a]) cylinder(r=60,h=b-a); }
module heart(s) {
    // Smooth lobes, one point, no font dependency.
    scale(s) polygon([for(i=[0:3:357])
        [16*pow(sin(i),3),13*cos(i)-5*cos(2*i)-2*cos(3*i)-cos(4*i)+2]]);
}
// Original designs with individually shaped relief tools.
function raised(t) = show_markings && marking_finish!="flat" &&
    (t=="great" || t=="master" || t=="quick" || t=="timer" || t=="net");
function relief_h(t,j)= !raised(t) ? 0 :
    (marking_finish=="subtle" ? 0.4 : 0.8) *
    ((t=="timer" && j==1) || (t=="master" && j==2) ? 0.5 : 1);

// Shared motifs in the same tangent planes as the original markings.
module medallion(tilt=40) {
    for(a=[0,180]) badge(tilt,a) children();
}
module rosette(n) {
    for(i=[0:n-1]) rotate(i*360/n) children();
}
module flare(r=16,n=5,q=0.49) {
    polygon([for(i=[0:2*n-1]) let(a=90+i*180/n,b=i%2?r*q:r) [b*cos(a),b*sin(a)]]);
}
module hoop(r,w,n=48) {
    difference(){circle(r,$fn=n); circle(r-w,$fn=n);}
}
module trace(path,w=3) {
    for(i=[1:len(path)-1]) hull()
        for(k=[i-1,i]) translate(path[k]) circle(w/2,$fn=12);
}
module specks(tilt,n,r,phase=0) {
    for(i=[0:n-1]) badge(tilt,i*360/n+phase) circle(r,$fn=14);
}
module themed_art(t,top,j,small_lid=false) {
    // Historical and special capture balls
    if(t=="hisui") {
        if(j==1) {
            radial_band(6,9);
            if(top) medallion(36) polygon([[-15,5],[-5,5],[0,13],[5,5],[15,5],[0,-12]]);
        } else {
            medallion(37) rotate(45) square(9,center=true);
            radial_band(43,48);
        }
    } else if(t=="feather" || t=="wing" || t=="jet") {
        n=t=="jet"?4:t=="wing"?3:2;
        if(!top) radial_band(8,12);
        else if(j==1) for(a=[0,180]) rotate([0,0,a]) both() badge(35,30)
            for(i=[0:n-1]) translate([i*2-3,10-i*7])
                polygon([[-13,-5],[17-i*2,5],[10-i*2,-2],[-12,-10]]);
        else {
            medallion(38) scale([0.6,1]) flare(14,n==2?4:n==3?5:6,0.55);
            if(n>=3) radial_band(6,9);
            if(n==4) radial_band(12,14);
        }
    } else if(t=="leaden" || t=="gigaton") {
        big=t=="gigaton";
        if(j==1) {
            radial_band(6,big?16:12);
            if(top) for(a=[0:60:300]) badge(41,a)
                if(big) rotate(30) circle(15,$fn=6);
                else scale([1,1.3]) rotate(45) square(14,center=true);
        } else {
            specks(big?11:10,12,2.4,15);
            if(big) for(a=[0:60:300]) badge(41,a) rotate(30) hoop(10,4,6);
            else radial_band(42,45);
        }
    } else if(t=="origin") {
        if(j==1) for(a=[0:45:315]) badge(48,a) scale([0.49,1]) flare(25,4,0.48);
        else {
            radial_band(6,8.5);
            for(a=[0:90:270]) badge(38,a) scale([0.6,1]) difference(){
                flare(19,4,0.6); flare(11,4,0.6);
            }
        }
    } else if(t=="strange") {
        if(j==1) {
            radial_band(9,12);
            if(top) for(a=[0:60:300]) badge(42,a) hoop(13,4);
        } else {
            specks(42,6,6); specks(27,6,3,30);
        }
    } else if(t=="beast") {
        if(j==1) for(a=[0:60:300]) badge(40,a+(top?0:30))
            // Stagger the meeting edges of neighbouring hexagons in relief.
            scale([1,1.45]) rotate(textured(t)?30.09:30) hoop(18,3.8,6);
        else for(a=[0:90:270]) badge(34,a)
            polygon([[-20,18],[0,-1],[20,18],[8,-6],[0,-19],[-8,-6]]);
    } else if(t=="gs") {
        if(j==1) {radial_band(5,9); if(top) radial_band(42,46);}
        else medallion(37) {
            translate([-10,0]) difference(){
                scale([0.83,1]) hoop(11,4);
                translate([0,1]) square(13);
            }
            translate([-10,-2]) square([9,4]);
            trace([[17,9],[6,9],[3,6],[3,3],[6,0],[14,0],[17,-3],[17,-6],[14,-9],[3,-9]],4);
        }
    // Elemental trainer emblems
    } else if(t=="flame") {
        for(a=[0:60:300]) badge(top?34:20,a) scale(j==1?[1,1]:[0.48,0.53])
            translate([0,j==1?0:-11]) polygon([[-14,-3],[-13,10],[-8,4],[0,21],[4,2],
                [12,12],[15,-4],[10,-13],[0,-17],[-10,-13]]);
    } else if(t=="aqua") {
        if(!top) specks(24,12,5,15);
        else if(j==1) for(a=[0:60:300]) badge(39,a) {
            circle(12);polygon([[-11,4],[0,20],[11,4]]);
        } else for(a=[0:60:300]) badge(39,a) oval(-5,-1,2.7,5,-18);
    } else if(t=="sprout") {
        if(!top) radial_band(9,14);
        else for(a=[0:72:288]) badge(39,a) rotate(-35)
            if(j==1) hull(){oval(0,-3,11,13);oval(0,20,1,1);}
            else {trace([[0,-19],[0,12]],2.8);both() trace([[0,-5],[7,2]],2.2);}
    } else if(t=="bolt") {
        if(!top) radial_band(6,11);
        else if(j==1) medallion(39) polygon([[1,19],[-14,-3],[-2,-3],[-8,-19],[15,5],[3,5],[11,19]]);
        else both() badge(32,55) circle(10);
    } else if(t=="ice") {
        if(!top) specks(19,10,3.5);
        else for(a=[0:72:288]) badge(40,a)
            if(j==1) rosette(6) {translate([-1.5,-1]) square([3,18]);both() trace([[0,8],[5,12]],2.6);}
            else circle(5,$fn=6);
    } else if(t=="psy") {
        if(!top) radial_band(7,11);
        else for(a=[0:90:270]) badge(38,a)
            if(j==1) intersection(){oval(0,11,23,23);oval(0,-11,23,23);}
            else {hoop(8,3);circle(2.7);}
    } else if(t=="specter") {
        if(!top) for(a=[0:36:324]) badge(13,a) flare(9,4);
        else medallion(37) both()
            if(j==1) oval(13,0,11,7,30);
            else oval(11,0,3.3,5);
    } else if(t=="stone") {
        if(!top) radial_band(5,12);
        else for(a=[0:72:288]) badge(39,a)
            if(j==1) polygon([[-18,4],[-8,13],[10,13],[18,4],[0,-15]]);
            else {trace([[-14,4],[14,4]],2.6);both()trace([[0,-11],[6,4],[3,10]],2);}
    } else if(t=="steel") {
        if(!top) specks(18,12,4,15);
        else for(a=[0:90:270]) badge(39,a)
            if(j==1) {circle(14);rosette(8) translate([-3,12])square([6,6]);}
            else circle(8,$fn=6);
    } else if(t=="toxin") {
        if(!top) specks(20,9,4);
        else for(a=[0:90:270]) badge(39,a)
            if(j==1) {oval(0,3,15,12);translate([-9,-13])square([18,11]);}
            else both(){oval(6,3,4,5,20); translate([2,-15]) square([2.5,7]);}
    }
    // Sports. The same seam paths drive flat colour and sculpted detail.
    else if(t=="football") {
        for(a=[0:72:288]) badge(26.565,a+(top?0:36)) rotate(90) circle(17.5,$fn=5);
        badge(90,top?0:36) rotate(-90) circle(17.5,$fn=5);
    } else if(t=="tennis" || t=="baseball") {
        both() rotate([90,0,0]) linear_extrude(112,center=true) translate([69,0]) {
            hoop(51,t=="tennis"?4.8:1.75,100);
            if(t=="baseball") for(a=[126:7:180]) rotate(a)
                translate([50,0]) rotate(26) square([9,2.1],center=true);
        }
    } else if(t=="bandy") {
        if(j==1) {
            for(a=[0:30:150]) rotate([0,0,a]) cube([110,1.8,96],center=true);
            radial_band(46.5,50.5);
        } else for(z=[12,24,34,41]) radial_band(z,z+1.5);
    } else if(t=="golf") {
        for(row=[[10,20,0],[26,18,10],[42,15,0],[58,11,16],[74,6,0],[90,1,0]])
            specks(row[0],row[1],5.26,row[2]);
    } else if(t=="basket") {
        cube([110,3.8,110],center=true);
        cube([3.8,110,110],center=true);
        both() rotate([90,0,0]) linear_extrude(112,center=true) translate([74,0]) hoop(53,3.6,100);
    } else if(t=="beach" || t=="pepper" || t=="volley") {
        stripe=t=="pepper";
        for(a=[0:(stripe?60:120):(stripe?300:240)])
            rotate([0,0,a+(j-1)*40]) linear_extrude(height=53,twist=(top?1:-1)*(stripe?58:t=="volley"?72:0),slices=22)
                // Leave a clear hub. Twisted wedges meeting on the pole can split the mesh.
                polygon([[4,0],[65,0],[65,31],[54,stripe?31:45],[4,stripe?2.3:3.3]]);
        if(t=="beach" && j==2) radial_band(48,51);
    } else if(t=="bowling") {
        if(j==1) medallion(38) for(p=[[-9,7],[9,7],[0,-9]]) translate(p) circle(6);
        else rotate([0,0,32]) rotate([0,46,0]) cube([5,110,110],center=true);
    } else if(t=="eight") {
        medallion(41) if(j==1) circle(17);
            else {translate([0,5]) hoop(6.6,3.6);translate([0,-5]) hoop(7.4,3.6);}
    // Arcade and pixel art
    } else if(t=="minecraft") {
        if(j==1 && top) {
            radial_band(2,12);
            for(a=[0:15:345]) badge(0,a)
                translate([-6.8,0]) square([13.6,14+floor((a*0.71)%4)*3]);
        } else for(a=[0:30:330]) badge(38,a) {
            translate([-9,3])square([8,7]);translate([3,-6])square([7,7]);
        }
    } else if(t=="creeper") {
        if(j==1) for(a=[0:45:315]) badge(34,a+22.5)
            for(p=[[-11,11],[4,3],[8,-13],[-4,-13]]) translate(p) square(7);
        else medallion(40) {
            both() translate([5,4]) square(10);
            polygon([[-10,-16],[-10,-4],[-5,-4],[-5,1],[5,1],[5,-4],[10,-4],[10,-16],
                     [5,-16],[5,-11],[-5,-11],[-5,-16]]);
        }
    } else if(t=="tnt") {
        if(j==1) radial_band(18,39);
        else if(top) for(a=[0:90:270]) badge(35,a) {
            both(){translate([7,5])square([12,4]);translate([11,-8])square([4,16]);}
            trace([[-4,-7],[-4,7],[4,-7],[4,7]],3.4);
        } else for(a=[0:30:330]) badge(34,a) square([3,50],center=true);
    } else if(t=="sonic") {
        if(j==1) medallion(40) hoop(16,5.6);
        else if(top) for(a=[0,180]) rotate([0,0,a]) both() badge(36,49)
            for(i=[-1:1]) translate([0,9*i]) polygon([[-12,-3],[17-abs(i)*6,5],[-12,2]]);
        else for(a=[0:90:270]) badge(26,a) rotate(28) square([8,33],center=true);
    } else if(t=="mario" || t=="luigi") {
        if(!top) both() badge(23,39) rotate(-20) square([9,34],center=true);
        else medallion(39)
            if(j==1) oval(0,0,19,16);
            else if(t=="mario") polygon([[-14,-8],[-9,10],[0,2],[9,10],[14,-8],[8,-8],
                                         [6,1],[0,-5],[-6,1],[-8,-8]]);
            else polygon([[-6,10],[0,10],[0,-4],[9,-4],[9,-9],[-6,-9]]);
    } else if(t=="fungus") {
        if(!top) medallion(31) both() oval(8,0,3.3,8.5);
        else if(j==1) {specks(34,5,14);radial_band(47,51);}
        else radial_band(5,8);
    } else if(t=="star") {
        if(!top) specks(20,12,3);
        else medallion(39) if(j==1) flare(21,5,0.57);else both() oval(4.5,2,1.9,5.6);
    } else if(t=="pixel") {
        if(!top) for(a=[0:60:300]) badge(26,a) flare(9,4);
        else medallion(39) if(j==1) both() polygon([[0,8],[4,8],[4,12],[12,12],[12,8],[16,8],[16,0],[12,0],
            [12,-4],[8,-4],[8,-8],[4,-8],[4,-12],[0,-12]]);
            else translate([-11,3]) square(4.5);
    } else if(t=="boo") {
        if(!top) for(a=[0:20:340]) badge(16,a) rotate(45) square(9,center=true);
        else medallion(36) if(j==1) both() oval(10,0,7.6,10);
            else for(x=[-7,13]) translate([x,0]) square([6,8],center=true);
    }
    // Sky and nature
    else if(t=="saturn") {
        if(j==1) medallion(40) circle(13);
        else if(top) medallion(40) rotate(23) {
            difference() {
                scale([1,0.32]) hoop(24,7);
                translate([-13,0]) square([26,10]);
            }
            translate([-13,9]) flare(4,4);
        } else specks(25,11,2.4);
    } else if(t=="solar") {
        if(!top) for(z=[8,17,25]) radial_band(z,z+2);
        else medallion(39) if(j==1) flare(20,12,0.68);else circle(10);
    } else if(t=="luna") {
        if(j==1) medallion(38) difference(){circle(16);translate([7,5])circle(14);}
        else for(a=[0:60:300]) badge(top?38:24,a+12) flare(top?7:5,5);
    } else if(t=="rocket") {
        if(!top) for(a=[0:72:288]) badge(24,a) flare(7,4);
        else medallion(41) rotate(-35) if(j==1) {
            intersection(){oval(-19,0,27,24);oval(19,0,27,24);}
            both() polygon([[3,-11],[13,-16],[11,-6],[5,1]]);
        } else {
            circle(4.5);polygon([[-6,9],[6,9],[0,19]]);
            polygon([[-4,-13],[4,-13],[0,-21]]);
        }
    } else if(t=="comet") {
        if(!top) radial_band(12,15);
        else medallion(39) rotate(28)
            if(j==1) for(i=[-1:1]) translate([0,5*i]) polygon([[-9,-2],[23-abs(i)*6,0],[-9,2]]);
            else translate([-9,0]) flare(12);
    } else if(t=="alpine") {
        if(!top) for(a=[0:90:270]) badge(24,a) trace([[-17,0],[-9,-4],[0,0],[9,-4],[17,0]]);
        else for(a=[0:36:324]) badge(a%72==0?34:22,a)
            if(j==1) polygon([[-24,-22],[0,17],[24,-22]]);
            else polygon([[-8,4],[0,textured(t)?17.008:17],[8,4],[3,7],[0,3],[-4,7]]);
    } else if(t=="pine") {
        if(!top) radial_band(8,10);
        else if(j==1) for(a=[0:36:324]) badge(31,a) scale(a%72==0?1:0.72) {
            for(y=[-13,-5,3]) translate([0,y]) polygon([[-13,0],[0,16],[13,0]]);
            translate([-3,-20])square([6,10]);
        } else badge(58,36) circle(9);
    } else if(t=="wave") {
        for(a=[0:60:300]) badge(top?35:22,a)
            if(j==1) difference(){circle(16);translate([5,2])circle(12);}
            else trace([[-14,-3],[-8,4],[-1,7],[5,6],[9,3],[8,-1],[5,-2]],3.5);
    } else if(t=="cloud") {
        if(j==1) for(a=[0:90:270]) badge(44,a) {
            circle(10); both() oval(10,-4,8,6); oval(0,-6,14,5);
        } else for(a=[0:30:330])
            // Keep small drops clear of the fixed hinge and bezel on small lids.
            if(!small_lid || (a!=0 && abs(a-180)>30)) badge(20,a) oval(0,0,2,5,-21);
    } else if(t=="bloom") {
        for(a=[0:72:288]) badge(top?40:27,a+(top?0:36))
            if(j==1) rosette(5) oval(0,9,5.6,8);else circle(5.5);
    // Sweet shop
    } else if(t=="melon") {
        if(top && j==1) for(a=[0:30:330]) badge(31,a) oval(0,0,2.5,5,a%60?25:-25);
        else if(top) radial_band(5,10);
        else for(a=[0:36:324]) badge(36,a) trace([[0,-25],[3,-12],[-2,1],[3,15],[0,24]],6);
    } else if(t=="kiwi" || t=="citrus") {
        if(!top) specks(22,16,t=="kiwi"?2:4);
        else medallion(40) {
            if(j==1) {circle(7);rosette(10) translate([-1.2,0]) square([2.4,18]);hoop(19,2);}
            else rosette(10) rotate(18) if(t=="kiwi") oval(0,12,1.8,3.2);
                else polygon([[0,5],[-3.4,15],[3.4,15]]);
        }
    } else if(t=="berry") {
        if(j==1) for(r=[0:2]) for(a=[0:36:324]) badge(14+17*r,a+18*(r%2)) oval(0,0,1.9,3.5);
        else {radial_band(44,51);for(a=[0:45:315]) badge(57,a) polygon([[-11,10],[0,-12],[11,10]]);}
    } else if(t=="ananas") {
        if(j==1) for(a=[0:45:315]) badge(31,a) both() rotate(32) square([3,73],center=true);
        else {radial_band(45,51);for(a=[0:60:300]) badge(61,a) flare(17,4);}
    } else if(t=="donut") {
        if(j==1) for(a=[0:24:336]) badge(32,a) rotate(a*5+23) square([3,10],center=true);
        else if(top) {
            radial_band(45,51);
            for(a=[0:36:324]) badge(14,a) oval(0,0,4,2,a*3);
        } else radial_band(5,10);
    } else if(t=="honey") {
        if(j==1) for(r=[0:2]) for(a=[0:45:315]) badge(14+19*r,a+22.5*(r%2))
            rotate(30) hoop(10,2.7,6);
        else specks(33,8,4,22.5);
    } else if(t=="choco") {
        if(j==1) for(a=[0:36:324]) badge(30,a) for(y=[-9,11]) translate([0,y]) square(17,center=true);
        else for(a=[0:36:324]) badge(30,a) for(y=[-9,11]) translate([0,y]) trace([[-5,-4],[-5,5],[4,5]],2.5);
    } else if(t=="cookie") {
        if(j==1) {
            for(r=[0:2]) for(a=[0:45:315])
                if(!small_lid || r>0 || a!=180)
                badge(15+19*r,a+19*r+5*sin(7*a))
                rotate(a*3) scale([1,0.9]) circle(4.9+1.3*sin(3*a+r*97),$fn=6);
        } else specks(34,8,2.5);
    }
}

module artwork(t,top,j,r=50) {
    if(series_find(t)>=0) themed_art(t,top,j);
    else if(t=="great") {
        // Two swept, round-ended stripes running over the shoulders.
        if(raised(t)) both() badge(31,55)
            hull(){oval(-20,-2,4.0,5.1);oval(2,1.4,8,7.3);oval(20,1.1,5,5.5);}
        else both() rotate([0,0,54]) rotate([90,0,0]) linear_extrude(63)
            hull() {oval(-21,17,4.4,4.4);oval(9,29,7,7);oval(21,34,6,6);}
    } else if(t=="ultra") {
        // Continuous H over the pole.
        both() box(18,-60,-5,13,120,67);
        box(-27,-7.5,23,54,15,40);
    } else if(t=="master") {
        if(j==1) both() badge(39,53) oval(0,0,17.4,19.5);
        else badge(32) scale(raised(t)?[1.13,1.11]:[1,1]) polygon([[-13,-7],[-7,9],[0,0],[7,9],[13,-7],
          [9,-7],[6,2],[0,-6],[-6,2],[-9,-7]]);
    } else if(t=="luxury") {
        radial_band(j==1?34:35.8,j==1?42:40.2);
        if(j==1) radial_band(4.5,5.9);
    } else if(t=="love") {
        badge(40) difference(){heart(j==1?1.28:1.07);if(j==2)oval(0,-1,1.8,6);}
    } else if(t=="quick") {
        both() rotate([90,0,0]) linear_extrude(120,center=true)
            if(raised(t)) polygon([[-.7,-3],[24,-3],[20,5],[53,35],[39,48],[9,17],[0,30],[-.7,28.99]]);
            else polygon([[-.7,-3],[31,-3],[25,4],[36,5],[29,10],[55,38],[42,49],
                     [12,16],[9,27],[-.7,16]]);
    } else if(t=="moon") {
        if(j==1) rotate([90,0,0]) linear_extrude(120,center=true)
            polygon([[-60,-3],[-1,-3],[4,10],[-3,16],[4,22],[-4,28],
                     [4,35],[-2,42],[4,60],[-60,60]]);
        else badge(46) difference(){oval(0,0,19,16);oval(7,4,15,11);}
    } else if(t=="friend") {
        if(j==1) both() for(i=[0,1]) badge(17+15*i,36-7*i)
            hull(){oval(2,1.6,3.8,4.1);oval(-6,-4,1.05,1.05);}
        else badge(48) circle(r=5.8);
    } else if(t=="level") {
        if(j==1) radial_band(28,60);
        else badge(38) polygon([[-19,11],[-12,14],[0,-3],[12,14],
                                [19,11],[0,-15]]);
    } else if(t=="lure") {
        if(j==1) badge(39) polygon([[-36,39],[36,39],[15,15],[24,3],
                                    [0,-25],[-24,3],[-15,15]]);
        else badge(38) for(x=[-8,0,8]) translate([x,0])
            hull(){oval(0,-9,1.9,1.9);oval(0,9,1.9,1.9);}
    } else if(t=="heavy") {
        both() {badge(32,73) circle(15);badge(19,31) circle(5.5);}
    } else if(t=="fast") {
        both() badge(0,90) oval(0,0,13,22);
        if(top) badge(41) polygon([[-14,-9],[-3,-1],[-12,5],[12,24],[19,16],
                                [3,7],[12,0],[-10,-16]]);
    } else if(t=="sport") {
        // Keep the narrow tips clear of the latch on small textured lids.
        badge(textured(t) && r<37 ? 46 : 38) {
            circle(4.8);
            for(a=[0,180]) rotate(a) intersection() {
                difference(){circle(15);circle(10);}
                polygon([[-23,20],[0,0],[23,20]]);
            }
        }
    } else if(t=="repeat") {
        for(a=[9,39,69,99,129,159]) badge(a) circle(j==1?13.4:8.1);
    } else if(t=="timer") {
        if(j==1) radial_band(28,60);
        else {
            both() badge(12,75) oval(0,0,5,21,-24);
            badge(60) hull(){oval(0,-30,3,3);oval(0,17,7,9);}
        }
    } else if(t=="nest") {
        for(a=[0,180]) rotate([0,0,a]) badge(67)
            difference(){circle(37);circle(26);}
    } else if(t=="net") {
        for(a=[-45,45]) rotate([0,a,0]) for(x=[-34,0,34])
            translate([x,0,0]) cube([6.5,120,120],center=true);
        box(-60,-3.25,-2,120,6.5,63);
    } else if(t=="dive") {
        if(j==1 || !top) {
            // A continuous wave with six crests.
            for(i=[0:5]) rotate([0,0,60*i-90])
              for(n=[0:9]) hull() for(m=[n,n+1])
                rotate([0,0,6*m]) translate([0,0,(top?25:14)+5*cos(36*m)])
                    cube([56,.1,46]);
        } else badge(55) oval(0,0,5.4,8.5);
    } else if(t=="heal") {
        both() badge(0,37) difference(){
            oval(0,0,16,34,-9);oval(-12,0,16,35,-9);
        }
    } else if(t=="dusk") {
        for(a=[0:90:270]) badge(0,a) oval(0,0,31,34);
        radial_band(38,63);
    } else if(t=="cherish") {
        both() badge(0,90) difference(){oval(0,0,40,16);oval(3,0,36,9);}
    } else if(t=="dream") {
        if(top) badge(64,20) hull(){oval(0,0,16,15);oval(-9,-17,4,5);}
        else for(a=[0:120:240]) badge(19,a) oval(0,0,14,18,24);
    } else if(t=="safari") {
        for(i=[0:6]) badge(15+(i*19+11*j)%39,51*i+j*29)
          rotate(38*i+71*j) union(){
            oval(0,0,14,7);oval(9,4,9,6,36);oval(-10,-2,8,8);
          }
        if(j==1) badge(82) oval(1,2,14,9,24);
    }
}

// In F5 the shell is partitioned for OpenCSG. In F6, trim the outer
// surface once for each ink so the exported shell remains a single solid.
// The 0.025 / 0.050 mm recess is radial. All attachment features stay put.
function inks(t,top)=ink_ids(t,top,ink);
module paint_mask(top,j) {
    scale(ball_diameter/100) union() artwork(selected_type,top,j);
}
module preview_region(top,j) {
    if(j==0) difference() {
        plain_shell(top);
        for(i=inks(selected_type,top)) paint_mask(top,i);
    } else difference() {
        intersection(){plain_shell(top);paint_mask(top,j);}
        if(j==1 && len(inks(selected_type,top))==2) paint_mask(top,2);
    }
}
// Grow only the decorated outer skin. Leave the bezel, seam and inner face free.
module raised_ink(top,j) {
    h=relief_h(selected_type,j);
    color(surface_tint(ink[j+3])) difference() {
        intersection() {
            paint_mask(top,j);
            rotate_extrude(convexity=6) polygon(concat(
                [for(i=[0:32]) arc_pt(ball_r+h,i)],
                [for(i=[32:-1:0]) arc_pt(ball_r-0.18,i)]));
        }
        front_station() y_cyl(-46,38,12.85);
        // The taller Timer stripe overlaps the cap. A coincident cut would split the seam.
        if(j==1 && selected_type!="timer" && len(inks(selected_type,top))==2) paint_mask(top,2);
    }
}
// All other painted designs use the same masks for flat and textured modes.
// The Fast Ball side ovals stay above the cradle on both halves.
function textured(t)=show_markings && marking_finish!="flat" && !raised(t) &&
    (series_find(t)>=0 || len(ball_palette(t))>4);
function recessed(t,top)=(!top && t!="fast") || t=="golf" || t=="football" || t=="tennis" ||
    t=="basket" || t=="bandy" || t=="bowling" || t=="volley" || t=="baseball";
function surface_tint(c)=monochrome_relief ? relief_colour : c;
function detail_depth(t,top,j,n)=
    (recessed(t,top) ? (marking_finish=="subtle"?0.30:0.55) :
                       (marking_finish=="subtle"?0.40:0.80)) *
    (n==2 && j==1 && t!="bowling" ? 0.55 : 1);

// Keep a smooth strip at the split, around the button and next to the hinge.
module protected_zones(r,pad=0) {
    translate([0,-r-3,0]) rotate([-90,0,0]) cylinder(h=r*0.55,r=16.1+pad,$fn=64);
    box(-16-pad,r*0.55,0,32+2*pad,r*0.5+3,10+pad);
    box(-r-3,-r-3,-1,2*r+6,2*r+6,split_z+1.65+pad);
}
// Spherical reference plus a parabolic bowl. The centre is the deepest point.
// A short vertical lip gives the boolean a clean edge on the faceted sphere.
module dimple_tools(r,d) {
    w=5.26*r/50;
    for(row=[[10,20,0],[26,18,10],[42,15,0],[58,11,16],[74,6,0],[90,1,0]])
        for(a=[0:row[1]-1])
            rotate([0,0,a*360/row[1]+row[2]]) rotate([90-row[0],0,0])
                rotate_extrude($fn=20,convexity=4)
                    polygon(concat([for(i=[0:5]) let(u=i/5,x=u*w)
                        [x,sqrt(r*r-x*x)-d+(d-0.11)*u*u]],[[w,r+1],[0,r+1]]));
}
module detail_tool(t,top,j,r,n,extra=0) {
    d=detail_depth(t,top,j,n)+extra;
    cut=recessed(t,top);
    difference() {
        if(t=="golf") dimple_tools(r,d);
        else intersection() {
            // Offset symmetry axes from mesh meridians. Avoid pairs of
            // vertices that collapse to the same point in a binary STL.
            phase=t=="choco" || t=="eight" || t=="flame" ? 0.111 :
                t=="jet" ? 0.023 :
                t=="honey" || t=="beast" || t=="gigaton" ||
                t=="leaden" || t=="alpine" ? 0.057 : 0;
            rotate([0,0,phase]) scale(r/50) union() {
                if(series_find(t)>=0) themed_art(t,top,j,top && r<40);
                else artwork(t,top,j,r);
            }
            // The outer tool overlaps the shell. Its first millimetre ramps
            // out from the rim so that the initial layer remains unchanged.
            rotate_extrude(convexity=6) polygon(concat(
                [for(i=[0:32]) let(v=arc_pt(r+(cut?1.4:d),i))
                    cut ? v : [min(v[0],arc_pt(r,0)[0]-0.88+v[1]-split_z),v[1]]],
                [for(i=[32:-1:0]) arc_pt(r-(cut?d:0.22),i)]));
        }
        // Avoid coincident edges where rivets overlap the front band.
        protected_zones(r,j==2 ? (t=="leaden" ? 0.056 : t=="gigaton" || t=="repeat" ? 0.05 : 0) : 0);
    }
}
module textured_shell(t,top,r,p) {
    ids=ink_ids(t,top,p);
    base=surface_tint(p[top?0:1]);
    if(len(ids)==0) color(base) children();
    else if($preview && recessed(t,top)) {
        // OpenCSG colours the positive volume. Partition the base and show
        // a thin coloured floor in each recess. F6 uses a single subtraction.
        color(base) difference() {
            children();
            for(j=ids) detail_tool(t,top,j,r,len(ids),0.14);
        }
        for(j=ids) color(surface_tint(p[j+3])) difference() {
            intersection(){children();detail_tool(t,top,j,r,len(ids),0.14);}
            for(h=ids) detail_tool(t,top,h,r,len(ids),h>j?0.14:0);
        }
    }
    else if(recessed(t,top)) difference() {
        color(base) children();
        for(j=ids) color(surface_tint(p[j+3])) detail_tool(t,top,j,r,len(ids));
    } else union() {
        color(base) children();
        for(j=ids) color(surface_tint(p[j+3])) detail_tool(t,top,j,r,len(ids));
    }
}
module upper_red_shell(top=true) {
    base=raised(selected_type)?surface_tint(ink[top?0:1]):ink[top?0:1];
    if(textured(selected_type)) textured_shell(selected_type,top,ball_r,ink) plain_shell(top);
    else if(len(inks(selected_type,top))==0) color(base) plain_shell(top);
    else if(raised(selected_type)) union() {
        color(base) plain_shell(top);
        for(j=inks(selected_type,top)) raised_ink(top,j);
    }
    else if(!$preview) difference() {
        color(base) plain_shell(top);
        for(j=inks(selected_type,top)) color(ink[j+3]) intersection() {
            paint_mask(top,j);
            rr=ball_r-0.025*j;
            rotate_extrude(convexity=6) polygon(concat(
                [[ball_r+2,0],[ball_r+2,ball_r+2],[0,ball_r+2]],
                [for(i=[32:-1:0]) arc_pt(rr,i)],[[rr,0]]));
        }
    } else {
        color(base) preview_region(top,0);
        for(j=inks(selected_type,top)) color(ink[j+3]) preview_region(top,j);
    }
}
module shell_pair() {
    // A diagonal pair leaves room for both 140 mm shells.
    rotate([0,0,ball_diameter>122?45:0]) {
    translate([-ball_r-3,0,0]) on_bed("lower_shell");
    translate([ ball_r+3,0,0]) on_bed("upper_shell");
    }
}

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
module crown_sample() {
    // Match the full shell layer grid. Print only the crown.
    z0=split_z+floor((arc_pt(inner_r,dome_enabled()?dome_index()-3:roof_start())[1]-split_z-2)/0.2)*0.2;
    translate([0,0,-z0]) intersection() {
        upper_red_shell();
        color(ink[0]) box(-ball_r-2,-ball_r-2,z0,2*ball_r+4,2*ball_r+4,ball_r+4);
    }
}
module plain_shell(top=true) {
    difference() {
        rotate_extrude(convexity=6)
            polygon(concat([for(i=[0:32]) arc_pt(ball_r,i)],
                           cavity_profile()));
        front_station() {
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
            } else y_cyl(-35.15,31,arch_r);
        }
    }
    for(a=lug_angles) rotate([0,0,a]) lug_station()
        profile(5.2) polygon([[-36.5,5.1],[-36.0,5.1],[-35.05,6.45],
                              [-35.05,6.95],[-36.5,6.95]]);
}
module lower_white_shell() { mirror([0,0,1]) upper_red_shell(false); }

// Follow the same meridian and facets as the shell, offset horizontally.
// Relieve just the first 0.30 mm on the bed to keep the insertion edge clear.
module mating_skirt() {
    edge=0.30;
    arc=[for(i=[0:32]) let(p=arc_pt(inner_r,i)) [p[1],p[0]-skirt_gap]];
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
                front_station() intersection() {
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
        front_station() y_cyl(-44,28,bore);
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
module upper_black_ring() {
    difference() {
        union() {
            ring_blank();
            front_station() {
                // Flat first-layer brow hides the hook and anchors the shelf.
                hull() {
                    box(-3.02,-35.28,rim_h-0.03,6.04,1.30,0.03);
                    box(-4.65,-35.46,11.67,9.30,1.58,0.08);
                }
                // Flat top resists opening.
                profile(9) polygon([[-35.55,bore],[ledge_y,bore],[ledge_y,catch_z],[-34.30,catch_z]]);
            }
            if(include_lid_spring) rear_station() rear_socket();
        }
        if(pinned) rear_station() rod_hole();
        // A tight front bezel must not narrow the path of the hook as
        // the lid starts to swing. Preserve the old clearance at the back.
        if(button_clearance<0.45) front_station() intersection() {
            y_cyl(-33.60,6,disc_r+0.45);
            box(-4.12,-33.70,8,8.24,6.20,3);
        }
        // Clearance above the catch for the nose
        front_station() box(-4.20,-34.10,catch_z,8.4,8,4);
        // The steeper skirt of a small ball would bury the locking lip.
        // Trim its inside face back to the fixed shelf, down to the bore.
        if(ball_r<ref_r) front_station()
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
        front_station() box(6.95,-34.2,-rim_h,6.45,5.65,rim_h);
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
    if(button_lock) color(keeper_color) front_station() keeper();
}
module lower_black_ring(tab_offset=0) {
    difference() {
        union() {
            mirror([0,0,1]) ring_blank(false);
            both() keyway();
            if(include_lid_spring) mirror([0,0,1]) rear_station() rear_socket();
        }
        if(pinned) mirror([0,0,1]) rear_station() rod_hole();
        front_station() {
            both() key_cut();
            profile(14.1) polygon([[-32.46,-14.5],[-27,-14.5],[-27,-8.5],[-31.55,-8.5],[-32.46,-9.6]]);
        }
    }
    front_station() {
        both() retaining_tab(tab_offset);
        if(button_lock) keeper_guides();
        // The short bridge behind the blade limits pad travel.
        stop_a=press_angle(button_travel);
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
    axle(-11.55,23.9,pin_r);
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
function press_angle(d)=asin(d/(catch_z+0.30-pivot_z));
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
            [nose_y,12.99],[nose_y,catch_z+0.30],[stem_face,catch_z+0.30],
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
            [nose_y,12.99],[nose_y,catch_z+0.30],[stem_face,catch_z+0.30]]);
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
function opening(a)=stand_style=="wing" && wall_depth=="compact" &&
    (display_mode=="assembled" || display_mode=="section") ? 0 :
    include_lid_spring ? min(a,stop_angle) : a;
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

// Display stands. Keep the 100 mm master geometry local to each instance.
function stand_lift(style)=style=="crown"?11:style=="vortex"?25:6;
function stand_drop(style)=ball_r+stand_lift(style)*ball_diameter/100;
function accent_colour(t)=let(p=ball_palette(t))
    t=="classic" ? "#df3022" : t=="premier" ? p[2] :
    (t=="ultra" || t=="luxury" || t=="moon" || t=="dusk") ? p[4] : p[0];

module display_stand(style,depth,t,diameter,small=false) {
    k=diameter/100;
    lift=stand_lift(style);
    wall_offset=depth=="full"?99:61;
    $fn=small?48:stand_resolution;
    // The cone is tangent to the lower hemisphere at r=30, z=lift+10.
    // Lower the bearing by 0.2 mm for the preview. The ball settles by that
    // amount, with minor variation from the facets of the two prints.
    function seat(r)=lift-12.5+0.75*r-0.20/k;
    module turn(points) {rotate_extrude(convexity=10)polygon(points);}
    module orbit_plain() {
        turn([[21.3,0],[36.9,0],[38.8,1.9],[38.8,3.8],[38.0,4.6],
              [38.0,6.6],[38.8,7.4],[38.8,10.4],[35.8,13.4],[34.6,13.4],
              [34.6,seat(32.3)-1.0],[33.6,seat(32.3)],[32.3,seat(32.3)],
              [20.4,seat(20.4)],[20.4,0.9]]);
    }
    // A coloured outer wall with the same profile as the plain stand.
    // With lazy union enabled, keep the three axial sections in one solid.
    module orbit_coloured() {
        union() {
            color(stand_color) turn([[21.3,0],[36.9,0],[38.8,1.9],
                [38.8,3.8],[38,4.6],[20.4,4.6],[20.4,0.9]]);
            color(accent_colour(t)) turn([[20.4,4.6],[38,4.6],
                [38,6.6],[20.4,6.6]]);
            color(stand_color) turn([[20.4,6.6],[38,6.6],[38.8,7.4],
                [38.8,10.4],[35.8,13.4],[34.6,13.4],[34.6,seat(32.3)-1.0],
                [33.6,seat(32.3)],[32.3,seat(32.3)],[20.4,seat(20.4)]]);
        }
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
            translate([0,0,61])sphere(r=50+0.2/k,$fn=small?48:stand_resolution);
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
            translate([0,0,56])sphere(r=50+0.33/k,$fn=small?48:stand_resolution);
            for(side=[-1,1]) translate([side*screw_x,h-thick-0.1,screw_z])
                rotate([-90,0,0]){
                    cylinder(h=thick+1,d=screw_hole/k,$fn=48);
                    cylinder(h=2.4/k,d1=(screw_hole+5)/k,d2=screw_hole/k,$fn=48);
                }
        }
    }
    module solid_stand(){
        if(style=="orbit") orbit_plain();
        else if(style=="crown") crown();
        else if(style=="vortex") vortex();
        else if(style=="wing") wing();
        else assert(false,"Choose a stand style.");
    }

    if(!small && style=="orbit" && orbit_band)
        echo(str("Optional accent from Z=",4.6*k," to ",6.6*k," mm."));
    if(!small && style=="wing")
        echo(str("Hole spacing ",2*k*(max(25,18/k)-8/k)," mm. Centre to wall ",wall_offset*k," mm."));
    scale([k,k,k]) {
        if(style=="orbit" && orbit_band) orbit_coloured();
        else color(stand_color) solid_stand();
    }
}

// Full-size spacing for display rows. The wall guide marks pilot centres only.
function pitch()=ball_diameter+12;
function wing_pitch()=2*(max(0.25*ball_diameter,18)-8);
module drill_guide() {
    span=pitch()+wing_pitch();
    difference(){
        translate([0,0,1.2]) cube([span+14,14,2.4],center=true);
        for(i=[-1,1],j=[-1,1])
            translate([(i*pitch()+j*wing_pitch())/2,0,-1]) cylinder(h=5,d=2.4,$fn=32);
        translate([0,7,-1]) cylinder(h=5,r=2,$fn=24);
    }
}
module key_outline() {
    square([16,4],center=true);
    for(x=[-8,8]) translate([x,0]) circle(r=4,$fn=32);
}
module keys() {
    color(stand_color) for(y=[-6,6])
        translate([0,y,0]) linear_extrude(3) key_outline();
}
module inscription(width) {
    title=collection_name!=""?collection_name:
        series_find(selected_type)>=0?series_rows[series_find(selected_type)][1]:
        let(idx=search([selected_type],gallery_types)[0]) is_num(idx)?gallery_names[idx]:"Orbit";
    color(stand_label_color) linear_extrude(0.65,convexity=8)
        text(title,size=min(6,width/max(1,len(title)*1.25)),halign="center",valign="center",$fn=24);
}
module plaque(){
    color(stand_color) linear_extrude(2) offset(r=2) square([76,11],center=true);
    translate([0,0,1.98]) inscription(73);
}
module orbit_tile() {
    p=pitch();k=ball_diameter/100;
    color(stand_color) difference() {
        union(){
            linear_extrude(3.2) offset(r=4) square([p-8,p+6],center=true);
            translate([0,0,3.18]) difference(){
                cylinder(r=38.8*k+2.5,h=2.02,$fn=stand_resolution);
                translate([0,0,-1]) cylinder(r=38.8*k+0.4,h=4,$fn=stand_resolution);
            }
        }
        // Open centre saves material under the empty middle of Orbit.
        translate([0,0,-1]) cylinder(r=19*k,h=6);
        for(side=[-1,1],end=[-1,1])
            translate([side*p/2,end*0.29*p,-1])
                linear_extrude(6) offset(delta=tile_gap) key_outline();
    }
    translate([0,-p/2+0.3,3.18]) inscription(p-10);
}
module collection_view() {
    assert(stand_style=="orbit" || stand_style=="wing","Select Orbit or Vinge for a row.");
    for(i=[0:collection_count-1]) translate([(i-(collection_count-1)/2)*pitch(),0,0]) {
        base=stand_style=="orbit"?3.2:0;
        if(base>0) orbit_tile();
        translate([0,0,base]){
            display_stand(stand_style,wall_depth,selected_type,ball_diameter,true);
            if(gallery_balls) translate([0,0,stand_drop(stand_style)])
                scale(ball_diameter/100) gallery_ball(selected_type);
        }
    }
}
module installed_stand() {
    if(stand_style!="none" && stand_style!="gallery")
        translate([0,0,-stand_drop(stand_style)-exploded_offset*1.1])
            display_stand(stand_style,wall_depth,selected_type=="gallery"?"classic":selected_type,ball_diameter);
}

// Catalogues use display models without internal fittings. Artwork and
// palettes come from the printable model. Use Front view to read the names.
gallery_names = ["Classic", "Great", "Ultra", "Master", "Premier", "Luxury", "Love", "Quick", "Moon", "Friend", "Level", "Lure", "Heavy", "Fast", "Sport", "Repeat", "Timer", "Nest", "Net", "Dive", "Heal", "Dusk", "Cherish", "Park", "Dream", "Safari"];
gallery_types = ["classic", "great", "ultra", "master", "premier", "luxury", "love", "quick", "moon", "friend", "level", "lure", "heavy", "fast", "sport", "repeat", "timer", "nest", "net", "dive", "heal", "dusk", "cherish", "park", "dream", "safari"];
function ink_ids(t,top,p)= !show_markings ? [] :
    !top && series_find(t)>=0 ? series_rows[series_find(t)][3] :
    top ? (t=="dream" ? [1] : len(p)==6 ? [1,2] : len(p)==5 ? [1] : []) :
    t=="dive" || t=="dream" ? [2] :
    t=="quick" || t=="fast" || t=="dusk" || t=="heal" || t=="cherish" ? [1] : [];

module gallery_ball(t) {
    p=ball_palette(t);
    $fn=resolution/2;
    module dome(r) {
        rotate_extrude(convexity=4)
            polygon(concat([[0,3.3]], [for(i=[0:10])
                let(a=asin(3.3/r)+(90-asin(3.3/r))*i/10)
                i==10 ? [0,r] : [r*cos(a),r*sin(a)]]));
    }
    module cap(top) {
        if(textured(t)) textured_shell(t,top,50,p)
            rotate_extrude(convexity=4)
                polygon(concat([[0,split_z]], [for(i=[0:32]) arc_pt(50,i)]));
        else {
            color(raised(t)?surface_tint(p[top?0:1]):p[top?0:1]) dome(50);
            for(j=ink_ids(t,top,p)) color(raised(t)?surface_tint(p[j+3]):p[j+3]) intersection() {
                dome(50+0.12*j+relief_h(t,j));
                union() artwork(t,top,j);
            }
        }
    }
    cap(true);
    mirror([0,0,1]) cap(false);
    color(p[2]) {
        cylinder(h=6.6,r=49.25,center=true);
        y_cyl(-50,4,13.2);
    }
    color(p[3]) {
        y_cyl(-51.5,2.1,10.6);
        y_cyl(-52.5,1.3,6.3);
    }
}
module gallery_caption(label) {
    rotate([90,0,0]) {
        color("#202A39") linear_extrude(1.2) offset(r=6,$fn=20)
            square([88,6],center=true);
        color("#FAFAFC") translate([0,0,1.1]) linear_extrude(0.65,convexity=6)
            text(label,size=len(label)>10?7:8.5,halign="center",valign="center",$fn=12);
    }
}
module ball_gallery() {
    if(new_series) {
        cols=portrait_gallery?2:5;
        for(i=[0:9]) let(entry=series_rows[10*series_idx+i])
            translate([(i%cols-(cols-1)/2)*116,0,((10/cols-1)/2-floor(i/cols))*135]) {
                translate([0,0,10]) rotate([14,0,-8]) gallery_ball(entry[0]);
                translate([0,0,-53]) gallery_caption(entry[1]);
            }
    } else for(i=[0:len(gallery_types)-1]) {
        // Six classics in the first row and four rows of five.
        row=i<6 ? 0 : 1+floor((i-6)/5);
        col=i<6 ? i-2.5 : (i-6)%5-2;
        // A selected row becomes a two-column catalogue for portrait screens.
        item=row==0 ? i : (i-6)%5;
        phone_x=(row>0 && item==4) ? 0 : (item%2-0.5)*116;
        if(!gallery_row || row+1==gallery_row)
        translate([gallery_row?phone_x:col*116,0,gallery_row?(1-floor(item/2))*135:(2-row)*135]) {
            translate([0,0,10]) rotate([14,0,-8]) gallery_ball(gallery_types[i]);
            translate([0,0,-53]) gallery_caption(gallery_names[i]);
        }
    }
}
module stand_gallery(with_ball=true,combined=false) {
    styles=["orbit","crown","vortex","wing","wing"];
    labels=["Orbit","Krona","Virvel","Vinge","Vinge kompakt"];
    t=selected_type=="gallery"?"classic":selected_type;
    for(i=[0:4]) {
        wall=i>2;
        x=combined ? (i-2)*144 : (wall ? (i-3.5)*191 : (i-1)*147);
        z=combined ? 0 : (wall?-1:1)*(with_ball?94:66);
        translate([x,0,z]) {
            translate([wall?(i==3?-35:-20):0,0,with_ball?-48:-18])
                rotate([with_ball?10:24,0,wall?-57:-16]) {
                    display_stand(styles[i],i==4?"compact":"full",t,100,true);
                    if(with_ball) translate([0,0,50+stand_lift(styles[i])]) gallery_ball(t);
                }
            translate([0,0,with_ball?-68:-48]) gallery_caption(labels[i]);
        }
    }
}
module gallery_view(with_ball) {
    balls=selected_type=="gallery";
    stands=stand_style=="gallery";
    echo("Gallery for comparison. Choose a single design before printing.");
    short_row=!new_series && gallery_row!=0;
    wide=new_series && !portrait_gallery;
    if(balls) translate([0,0,stands && !short_row?82:0]) ball_gallery();
    if(stands) translate([0,0,balls?(wide?-136:short_row?-337:-338):0]) stand_gallery(with_ball && !balls,balls && !short_row);
}

module maybe_color(c) {
    if(is_undef(c)) children();
    else color(c) children();
}
// Inspection and export. Keep the bed independent of assembly animation.
module assembled_pokeball(a=opening(lid_open_angle),d=button_travel*button_press/100) {
    e=exploded_offset;
    translate([0,0,-e*0.5]) lower_white_shell();
    color(ink[2]) lower_black_ring();
    lid(a) {
        color(ink[2]) upper_black_ring();
        translate([0,0,e*0.8]) upper_red_shell();
    }
    color(pin_color) translate([-e,0,0]) rear_station() hinge_pin_printable();
    if(include_lid_spring) color(lid_spring_color) rear_station() printable_internal_lid_spring(a);
    color(ink[3]) translate([0,-e*0.85,e*0.45]) front_station() compact_cantilever_button(d);
    translate([0,0,e]) installed_keeper();
    installed_rods(a);
    installed_stand();
}
module on_bed(part) {
    if(part=="button" || part=="button_core") color(ink[3])
        rotate([-90,0,0]) translate([0,-key_back,0]) button_core();
    if((part=="button" && loose_collar) || part=="face_collar") color(ink[3])
        translate([part=="button"?26:0,0,0]) rotate([90,0,0]) translate([0,38.88,0]) face_collar();
    if(part=="upper_ring") color(ink[2])
        translate([0,0,rim_h]) rotate([180,0,0]) upper_black_ring();
    if(part=="lower_ring") color(ink[2])
        translate([0,0,rim_h]) lower_black_ring();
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
    if(part=="stand") {
        assert(stand_style!="none","Select a stand design first.");
        display_stand(stand_style,wall_depth,selected_type=="gallery"?"classic":selected_type,ball_diameter);
    }
}
// Open book layout. Each ring sits on its skirt. Assemble after printing.
module ring_pair() {
    translate([-42-back_shift,0,0]) rotate([0,0,-90]) on_bed("lower_ring");
    translate([42+back_shift,0,0]) rotate([0,0,-90]) on_bed("upper_ring");
}
module mechanism_plate() {
    rotate([0,0,45]) ring_pair();
    translate([-88,86,0]) on_bed("button");
    translate([-88,58,0]) on_bed("pin");
    if(button_lock) translate([-82,110,0]) on_bed("keeper");
    if(include_lid_spring) translate([82,-88,0]) on_bed("lid_spring");
    if(pinned) translate([82,-60,0]) on_bed("spring_axles");
}
// All selected parts in their print orientations. Keep each row clear so
// the slicer can split the layout into objects and redistribute large sets.
module print_bed(with_stand=true) {
    add_stand=with_stand && stand_style!="none" && stand_style!="gallery";
    if(with_stand && stand_style=="gallery")
        echo("Choose one stand to include it on the print bed.");
    r=ball_r;
    pitch=r+5;
    extra=add_stand ? 0.84*ball_diameter+8 : 0;
    translate([-extra/2,-20,0]) {
        translate([-pitch,-pitch,0]) on_bed("lower_shell");
        translate([ pitch,-pitch,0]) on_bed("upper_shell");
        translate([0,pitch,0]) ring_pair();
        if(add_stand) translate([2*pitch+extra/2,-pitch,0]) on_bed("stand");

        // The small parts retain their mechanical dimensions at all diameters.
        translate([0,2*pitch+20,0]) {
            translate([-55,0,0]) on_bed("button_core");
            if(loose_collar) translate([-27,0,0]) on_bed("face_collar");
            translate([0,-6,0]) on_bed("pin");
            if(button_lock) translate([0,18,0]) on_bed("keeper");
            if(include_lid_spring) translate([26,0,0]) on_bed("lid_spring");
            if(pinned) translate([51,0,0]) rotate([0,0,90]) on_bed("spring_axles");
        }
    }
}
// Partial ring prints lack the rear hinge. Use the same keys, shelf and stop.
module latch_test() {
    if(button_lock) translate([0,30,0]) on_bed("keeper");
    translate([loose_collar?-13:0,-32,0]) on_bed("button");
    color(ink[2]) translate([0,29,rim_h]) intersection() {
        translate([0,front_shift,0]) lower_black_ring();
        box(-17,-43,-16,34,19,17);
    }
    color(ink[2]) translate([0,-22,rim_h]) rotate([180,0,0]) intersection() {
        translate([0,front_shift,0]) upper_black_ring();
        box(-19,-43,-1,38,16,17);
    }
}
// Clip each component individually to keep the part colours visible.
module cut_part(c) {
    maybe_color(c) intersection() {
        children();
        box(-2*ball_r-25,-3*ball_r-45,-2*ball_r-45,2*ball_r+25,7*ball_r+90,6*ball_r+110);
    }
}
// Close-up of the central blade, the rim stop and the upper catch.
module button_section() {
    d=button_press*button_travel/100;
    module clip(c) {
        maybe_color(c) intersection() {
            box(-0.75,-44,-14,0.75,20,31);
            children();
        }
    }
    rotate([0,0,-90]) translate([0,34,0]) {
        clip(ink[2]) translate([0,front_shift,0]) lower_black_ring();
        clip(ink[2]) translate([0,front_shift,0]) lid(opening(lid_open_angle)) upper_black_ring();
        if(button_lock) clip("#19A695") keeper();
        clip(ink[3]) button_carrier();
        if(loose_collar) clip(ink[3]) face_collar();
        clip("#079784") union() {
            button_blade(d);
            moving_pad(d);
        }
    }
}
module section_view() {
    cut_part("#19A695") installed_keeper();
    cut_part("#669ABC") installed_rods(opening(lid_open_angle));
    cut_part(undef) lower_white_shell();
    cut_part(ink[2]) lower_black_ring();
    cut_part(ink[2]) lid(opening(lid_open_angle)) upper_black_ring();
    cut_part(undef) lid(opening(lid_open_angle)) upper_red_shell();
    cut_part(ink[3]) front_station() compact_cantilever_button(button_press*button_travel/100);
    cut_part("#8C96A6") rear_station() hinge_pin_printable();
    if(include_lid_spring)
        cut_part(lid_spring_color) rear_station() printable_internal_lid_spring(opening(lid_open_angle));
    cut_part(undef) installed_stand();
}
// Section through the right-hand key. The left one is mirrored.
function tab_shift(h)=
    // Allow for the sloping foot below the leading corner of the key.
    let(rise=max(0,h-11.05-(snap_floor+0.32)),
        push=key_bite+0.04-(key_bite+guide_gap)*rise/1.27)
    h<=snap_floor-step_z ? 0 : max(0,push);
module snap_section(h=snap_lift) {
    shift=tab_shift(h);
    module slice(c) {
        maybe_color(c) intersection() {
            box(key_x-0.65,-36,-13,0.65,10,26);
            children();
        }
    }
    slice(ink[2]) translate([0,front_shift,0]) lower_black_ring(shift);
    if(button_lock && h==0) slice("#19A695") keeper();
    slice(ink[3]) translate([0,0,h]) compact_cantilever_button();
}
// Cut out just the hinge, both sockets and their connecting rim for a trial.
module rear_sample(upper) {
    intersection() {
        box(-17,25,-17,34,19,34);
        translate([0,-back_shift,0]) if(upper) upper_black_ring(); else lower_black_ring();
    }
}
module spring_test(pair=false) {
    assert(include_lid_spring,"Enable include_lid_spring to print the hinge test.");
    color(ink[2]) {
        translate([-19,32,rim_h]) rotate([180,0,0]) rear_sample(true);
        translate([19,-32,rim_h]) rear_sample(false);
    }
    if(pair) color(lid_spring_color) {
        translate([-19,24,0]) spring_on_bed("inward");
        translate([19,24,0]) spring_on_bed("outward");
    } else translate([0,24,0]) on_bed("lid_spring");
    translate([0,-16,0]) on_bed("pin");
    if(pinned) translate([0,-27,0]) on_bed("spring_axles");
}
// Print a front catch, a hinge and one window with the matching shell lug.
// Centre the lug before clipping so the sample follows the sphere at every size.
module fit_test() {
    translate([-51,12,0]) latch_test();
    if(include_lid_spring) translate([49,-5,0]) spring_test();
    module coupon() {
        intersection() {
            box(-9,-ball_r-1,0,18,12,14.5);
            rotate([0,0,-lug_angles[0]]) children();
        }
    }
    color(ink[2]) translate([0,-ball_r+24,rim_h]) rotate([180,0,0])
        coupon() upper_black_ring();
    translate([0,ball_r-25,-split_z]) coupon() upper_red_shell();
}
// The fixed key dimensions allow an existing button and shells to be reused.
// For large sizes export individual parts to suit the build plate.
module retrofit() {
    ring_pair();
    if(include_lid_spring) translate([-17,ball_r+21,0]) on_bed("lid_spring");
    translate([15,ball_r+21,0]) on_bed("pin");
    if(button_lock) translate([-21,ball_r+39,0]) on_bed("keeper");
    if(pinned) translate([21,ball_r+39,0]) on_bed("spring_axles");
}
module spring_section() {
    assert(include_lid_spring,"Enable include_lid_spring for the spring section.");
    a=opening(lid_open_angle);
    module clip(c) {
        maybe_color(c) intersection() {
            rear_station() box(-3,12,-22,3,55,60);
            children();
        }
    }
    rotate([0,0,-90]) translate([0,-32-back_shift,0]) {
        clip(ink[2]) lower_black_ring();
        clip(ink[2]) lid(a) upper_black_ring();
        clip(undef) lower_white_shell();
        clip(undef) lid(a) upper_red_shell();
        clip("#8C96A6") rear_station() hinge_pin_printable();
        clip("#669ABC") installed_rods(a);
        clip(lid_spring_color) rear_station() printable_internal_lid_spring(a);
    }
}
// A gallery can stay selected when exporting an empty stand.
if(selected_type=="gallery" && display_mode!="assembled" && display_mode!="stand")
    assert(false,"Select one Ball design before exporting parts.");
if(display_mode=="face_collar") assert(loose_collar,"Choose Separate collar or export Button.");
if(display_mode=="keeper") assert(button_lock,"Enable Button lock before exporting the keeper.");
if(display_mode=="spring_axles") assert(pinned,"Enable the lid spring and Spring lock first.");
if(display_mode=="lid_spring") assert(include_lid_spring,"Enable the lid spring first.");
if(stand_style=="wing" && wall_depth=="compact" && lid_open_angle>0)
    echo("Compact Vinge holds a closed ball. Lift off the ball to open it.");
if(crown_profile=="dome_light") echo(str("Dome Light: use 0.08 mm layers before bed Z=",arc_pt(inner_r,dome_index()-3)[1]-split_z," mm."));
else if(crown_profile=="dome") echo(str("Dome: use ",ball_diameter<75?0.16:0.20," mm layers, radial step up to ",(ball_diameter<75?0.16:0.20)*dome_run()," mm."));
else if(crown_profile!="sphere") echo(str("Inside taper starts at bed Z=",arc_pt(inner_r,roof_start())[1]-split_z,
    " mm. Bridge 10 mm. Use ",crown_profile=="light"?"0.08 mm near the top.":crown_profile=="fine"?"0.10 mm near the top.":"0.20 mm or finer."));
if(display_mode=="spring_section" && include_lid_spring) {
    a=opening(lid_open_angle);
    echo(str("Eye spacing ",hundredths(2*half_chord(a))," mm. Widest at ",
        hundredths(2*atan((hinge_y-post_y)/post_z))," degrees. Stop at ",stop_angle," degrees."));
}
if(crown_profile!="sphere" && !dome_enabled() && include_lid_spring &&
    (display_mode=="assembled" || display_mode=="mechanism" || display_mode=="spring_section"))
    echo("This profile uses the original spring calibration. Check opening with the printed lid.");
if(button_lock) echo("Seat button first. Slide keeper down, pads towards button. Pinch both tips to release.");
if(pinned) {
    // At full lateral travel the shell must still stop the shaft before it
    // can clear the opposite bearing, even with its printing flat turned out.
    max_end=chord_y(inner_r,norm([post_y+back_shift,post_z])+1.47);
    assert(2*rod_half-max_end>lid_spring_width/2+eye_side+2.4,"Axle no longer spans both cheeks.");
    echo("Centre the spring axles before installing shells. Bare test pieces do not retain the axles.");
}
assert(fit_profile=="adaptive" || fit_profile=="original","Choose a valid assembly fit.");
echo(str("Fit ",fit_profile," at D=",ball_diameter," mm | key overlap ",key_bite,
         " | guide gap ",guide_gap," | button trim ",fit_trim,
         pinned ? str(" | closed eyes, axle length ",hundredths(2*rod_half)) : include_lid_spring ? str(" | spring mouth ",eye_mouth) : ""," mm"));
assert(ball_diameter>=60 && ball_diameter<=140,"Choose a shell diameter from 60 to 140 mm.");
if((include_lid_spring && (display_mode=="fit_test" || display_mode=="retrofit" || display_mode=="assembled" || display_mode=="section" ||
    display_mode=="print_bed" || display_mode=="print_layout")) || display_mode=="lid_spring" || display_mode=="spring_test"
    || display_mode=="spring_pair_test" || display_mode=="spring_section") {
    echo(str("Spring blade = ",blade_t," mm; ",auto_spring_strength?"auto":"manual",
        ", target ",spring_strength,"% at D=",ball_diameter," mm, lid factor ",load_factor,
        (blade_raw<0.60 || blade_raw>1.60)?" (limited to 0.60-1.60 mm)":""));
    if(blade_t<0.75) echo("Thin blade: check continuous paths in the slicer, use variable line width.");
    if(blade_t>1.2) echo("Thick blade: test flex and latch return on a sample before use.");
}
if(display_mode=="assembled" && (selected_type=="gallery" || stand_style=="gallery"))
    gallery_view(gallery_balls);
else if(display_mode=="stand" && stand_style=="gallery") stand_gallery(false);
else if(display_mode=="mechanism") mechanism_plate();
else if(display_mode=="crown_test") crown_sample();
else if(display_mode=="collection") collection_view();
else if(display_mode=="base_tile") orbit_tile();
else if(display_mode=="join_key") keys();
else if(display_mode=="nameplate") plaque();
else if(display_mode=="wall_guide") color(stand_color) drill_guide();
else if(display_mode=="fit_test") fit_test();
else if(display_mode=="retrofit") retrofit();
else if(display_mode=="spring_test") spring_test();
else if(display_mode=="spring_pair_test") spring_test(true);
else if(display_mode=="spring_section") spring_section();
else if(display_mode=="assembled") assembled_pokeball();
else if(display_mode=="snap_section") rotate([0,0,-90]) translate([-key_x,-key_back,5]) snap_section();
else if(display_mode=="button_section") button_section();
else if(display_mode=="section") section_view();
else if(display_mode=="shell_pair") shell_pair();
else if(display_mode=="ring_pair") ring_pair();
else if(display_mode=="print_bed") print_bed();
else if(display_mode=="print_layout") print_bed(false);
else if(display_mode=="latch_test") latch_test();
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
    _p=display_mode=="print_bed" || display_mode=="print_layout"; _r=ball_r;
        _a=(display_mode=="assembled" || display_mode=="section") && selected_type!="gallery" && stand_style!="gallery";
        _stand=stand_style!="none" && stand_style!="gallery"; _d=_r+5;
        _x=display_mode=="print_bed" && _stand?-.42*ball_diameter-4:0;
        _w=_p?max(122,3*_d+abs(_x)):_r*1.5+exploded_offset;
        _lid=[0,axis_y,0]+_pg_x([0,-axis_y,_r+exploded_offset*.8],-opening(lid_open_angle));
    _pg_loc0=_p?[_x+_d,-_d-20,_r]:_a?_lid:undef;
    _pg_loc1=_p?[_x-55,2*_d,3]:_a?[0,-_r-.85*exploded_offset,0]:display_mode=="button"?[0,0,0]:undef;
    _pg_loc2=!_stand?undef:display_mode=="stand"?[0,0,0]:_a?[0,0,-stand_drop(stand_style)-exploded_offset*1.1]:_p && _x!=0?[2*_d,-_d-20,2]:undef;
    _pg_loc3=_p?[_x-_d-_r,-_d-20,0]:_a?[-_r,0,0]:undef;
    _pg_loc4=_p?[_x+42+back_shift,_d-20-_r,2]:_a?[_r,0,0]:undef;
    _pg_loc5=!include_lid_spring?undef:_p?[_x+26,2*_d,2]:_a?[0,axis_y-5,0]:display_mode=="lid_spring"?[0,0,0]:undef;
    _pg_loc6=_p?[_x-_d,-_d-20,_r]:_a?[0,0,-_r-.5*exploded_offset]:undef;
    _pg_loc7=_p?[_x,2*_d-6,2]:_a?[0,axis_y,0]:_b && include_lid_spring?_slot(1,3,-8,25.8):undef;
    _pg_cards=[
        if(Labels_view_and_export) [undef,"View and export",[
            _pg_line("display_mode",display_mode),
            _pg_line("exploded_offset",exploded_offset)],0],
        if(Labels_view_and_export) [_pg_loc0,"Lid",[
            _pg_line("lid_open_angle",lid_open_angle)],0],
        if(Labels_view_and_export) [_pg_loc1,"Button",[
            _pg_line("button_press",button_press)],0],
        if(Labels_ball_design) [undef,"Ball design",[
            _pg_line("ball_series",ball_series),
            _pg_line("ball_type",ball_type),
            _pg_line("special_design",special_design),
            _pg_line("elements_design",elements_design),
            _pg_line("sports_design",sports_design),
            _pg_line("games_design",games_design),
            _pg_line("orbitals_design",orbitals_design)],1],
        if(Labels_ball_design) [undef,"Ball design +",[
            _pg_line("treats_design",treats_design),
            _pg_line("portrait_gallery",portrait_gallery)],1],
        if(Labels_ball_design) [_pg_loc0,"Lid",[
            _pg_line("show_markings",show_markings),
            _pg_line("marking_finish",marking_finish),
            _pg_line("monochrome_relief",monochrome_relief)],1],
        if(Labels_stand_design) [_pg_loc2,"Stand",[
            _pg_line("stand_style",stand_style),
            _pg_line("orbit_band",orbit_band),
            _pg_line("wall_depth",wall_depth),
            _pg_line("screw_hole",screw_hole),
            _pg_line("collection_name",collection_name),
            _pg_line("collection_count",collection_count),
            _pg_line("tile_gap",tile_gap)],2],
        if(Labels_stand_design) [undef,"Stand design",[
            _pg_line("gallery_row",gallery_row),
            _pg_line("gallery_balls",gallery_balls)],2],
        if(Labels_ball_size) [_pg_loc3,"Ball size",[
            _pg_line("ball_diameter",ball_diameter)],3],
        if(Labels_shell_printing) [_pg_loc0,"Shell printing",[
            _pg_line("crown_profile",crown_profile)],4],
        if(Labels_assembly_fit) [_pg_loc4,"Assembly fit",[
            _pg_line("Ring fit","Press Fit"),
            _pg_line("fit_profile",fit_profile),
            _pg_line("fit_trim",fit_trim)],5],
        if(Labels_mechanical_locks) [_pg_loc1,"Button",[
            _pg_line("button_lock",button_lock)],6],
        if(Labels_mechanical_locks) [_pg_loc5,"Spring",[
            _pg_line("spring_lock",spring_lock)],6],
        if(Labels_button_and_catch) [_pg_loc1,"Button",[
            _pg_line("button_style",button_style),
            _pg_line("button_face_gap",button_face_gap),
            _pg_line("button_clearance",button_clearance),
            _pg_line("domed_button",domed_button),
            _pg_line("button_dome_rise",button_dome_rise),
            _pg_line("button_bridge_gap",button_bridge_gap),
            _pg_line("button_rim_radius",button_rim_radius)],7],
        if(Labels_button_and_catch) [undef,"Button +",[
            _pg_line("button_projection",button_projection),
            _pg_line("collar_fit",collar_fit)],7],
        if(Labels_button_and_catch) [_pg_loc2,"Stand",[
            _pg_line("button_standout",button_standout)],7],
        if(Labels_latch_fit_and_travel) [_pg_loc1,"Latch fit and travel",[
            _pg_line("button_filament_thickness",button_filament_thickness),
            _pg_line("key_clearance",key_clearance),
            _pg_line("snap_overlap",snap_overlap),
            _pg_line("snap_lift",snap_lift),
            _pg_line("hook_engagement",hook_engagement),
            _pg_line("button_travel",button_travel)],8],
        if(Labels_snap_in_opening_spring) [_pg_loc5,"Snap-in opening spring",[
            _pg_line("include_lid_spring",include_lid_spring),
            _pg_line("spring_direction",spring_direction),
            _pg_line("auto_spring_strength",auto_spring_strength),
            _pg_line("spring_strength",spring_strength)],9],
        if(Labels_spring_dimensions) [_pg_loc5,"Spring dimensions",[
            _pg_line("lid_spring_thickness",lid_spring_thickness),
            _pg_line("lid_spring_width",lid_spring_width),
            _pg_line("spring_mouth",spring_mouth),
            _pg_line("free_half_angle",free_half_angle)],10],
        if(Labels_color) [undef,"Color",[
            _pg_line("override_ball_colors",override_ball_colors)],11],
        if(Labels_color) [_pg_loc0,"Lid",[
            _pg_line("relief_colour",relief_colour),
            _pg_line("top_shell_color",top_shell_color),
            _pg_line("marking_1_color",marking_1_color),
            _pg_line("marking_2_color",marking_2_color)],11],
        if(Labels_color) [_pg_loc2,"Stand",[
            _pg_line("stand_color",stand_color),
            _pg_line("stand_label_color",stand_label_color)],11],
        if(Labels_color) [_pg_loc6,"Base",[
            _pg_line("bottom_shell_color",bottom_shell_color)],11],
        if(Labels_color) [_pg_loc4,"Ring",[
            _pg_line("band_color",band_color)],11],
        if(Labels_color) [_pg_loc1,"Button",[
            _pg_line("button_color",button_color),
            _pg_line("keeper_color",keeper_color)],11],
        if(Labels_color) [_pg_loc5,"Spring",[
            _pg_line("lid_spring_color",lid_spring_color),
            _pg_line("spring_axle_color",spring_axle_color)],11],
        if(Labels_color) [_pg_loc7,"Hinge",[
            _pg_line("pin_color",pin_color)],11]
    ];
    _pg_layout(_pg_cards,[-_w,-_w,_p?0:-_w],[_w,_w,_p?_r+6:_r*2]);
}
if($preview && (Labels_view_and_export ||
    Labels_ball_design ||
    Labels_stand_design ||
    Labels_ball_size ||
    Labels_shell_printing ||
    Labels_assembly_fit ||
    Labels_mechanical_locks ||
    Labels_button_and_catch ||
    Labels_latch_fit_and_travel ||
    Labels_snap_in_opening_spring ||
    Labels_spring_dimensions ||
    Labels_color)) _pg_annotations();
