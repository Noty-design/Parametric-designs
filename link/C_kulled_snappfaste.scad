/* ==========================================================================

   Parametric Five-Sided Snap-Fit Ball Joint (C)
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   DESCRIPTION
   -----------
   A configurable link with independent ball (male), socket (female), or unused connectors on four side faces and the top. The link body can be a rounded cube, cylinder, sphere, or truncated pyramid, with optional Swedish-letter or stylized animal-head decoration. 

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */

/* [Preview and layouts] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_preview_and_layouts = false;
// Choose Single to edit ports. Pair views check fit and galleries compare designs.
view_mode = "single"; // [single:Single, gallery:Gallery, shape_gallery:Shape gallery, decoration_gallery:Decoration gallery, alphabet_gallery:Alphabet gallery, pair:Pair, print_pair:Print pair, top_pair:Top pair, top_print_pair:Top print pair]

/* [Connections] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_connections = false;
// Independent port selections for a single link: LEFT (+Y) port of a single link: none, ball (male) or socket (female).
left = "male"; // [none:None, male:Ball, female:Socket]
// FRONT (+X) port. A front decoration needs this connection set to none.
front = "female"; // [none:None, male:Ball, female:Socket]
// RIGHT (-Y) port: none, ball (male) or socket (female).
right = "none"; // [none:None, male:Ball, female:Socket]
// BACK (-X) port: none, ball (male) or socket (female).
back = "male"; // [none:None, male:Ball, female:Socket]
// TOP (+Z) port. Top decorations require this port to be none.
top = "male"; // [none:None, male:Ball, female:Socket]

/* [Body and Decoration] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_body_and_decoration = false;
// Selects a rounded cube, cylindrical, spheroid or truncated-pyramid body.
body_shape = "Cube"; // [Cube, Cylinder, Sphere, Pyramid]
// No decoration, one Swedish letter, or a stylized snake, shark or dragon head.
decoration_mode = "None"; // [None, Letter, Snake Head, Shark Head, Dragon Head]
// Enter one capital letter from A to Z or Å, Ä, Ö.
letter_text = "A";
// Set the port on the chosen face to None before adding a decoration.
decoration_position = "Top"; // [Top, Front]
// Letter extrusion height. Animal heads have fixed dimensions.
decoration_height = 1.1; // [0.6:0.1:2.0]
// Letter size multiplier. Animal heads have fixed dimensions.
decoration_scale = 1.0; // [0.7:0.1:1.4]

/* [Body dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_body_dimensions = false;
// Nominal link-body length along X, excluding the external connectors (mm).
body_length = 14; // 0.1
// Nominal width along Y (mm).
body_width = 12; // 0.01
// Nominal body height along Z (mm).
body_height = 5.6; // 0.1
// Rounding radius used only by the Cube body option.
body_corner_r = 2.0; // 0.1

/* [Joint fit and socket dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_joint_fit_and_socket_dimensions = false;
// Outside radius of the spherical male connector (mm).
ball_radius = 2.8; // 0.01
// Height of the ball centre in mm. Keep below the ball radius.
ball_center_z = 2.3; // 0.1
// Nominal radial fit in mm. Firm -0.05, Loose +0.15, Very Loose +0.35.
joint_fit = "Firm"; // [Firm, Loose, Very Loose]
// Allow more than 1 mm of wall outside the ball and radial clearance.
socket_outer_radius = 4.9; // 0.01
// Z height of the socket (mm).
socket_height = 5.6; // 0.1
// Radius of the opening through the upper and lower socket surfaces.
socket_top_hole_radius = 2.05; // 0.01
// Half the side opening in mm. Keep smaller than the ball radius for retention.
mouth_half_width = 2.30; // 0.01
// Stem radius in mm. Keep below half the socket mouth width.
stem_radius = 1.45; // 0.01

/* [Connector placement] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_connector_placement = false;
// Distance in mm from the body edge. Use more than the outer socket radius.
neighbor_attach = 5.5; // 0.1
// Centre spacing in mm between separated test parts.
print_pitch = 39; // 0.01

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
body_color = "#4682B4";
connector_color = "#9AB8CD";
decoration_color = "#F4A640";

/* [Resolution] */
// Fragment count for rounded surfaces. Higher values increase render cost.
resolution = 64; // [12:1:192]

/* [Hidden] */
$fn=resolution;
// Derived distance from the body centre to the connector centre.
joint_offset=body_length/2+neighbor_attach;

/* [Hidden] */
// Radial difference socket radius minus ball radius (mm).
// Firm:       -0.05 mm nominal interference; requires physical PETG fit test.
// Loose:       0.15 mm nominal gap, slight intended resistance.
// Very Loose: +0.35 mm nominal radial clearance.
function fit_radial_clearance(mode) =
    mode=="Firm" ? -0.05 :
    mode=="Loose" ? 0.15 :
    mode=="Very Loose" ? 0.35 : undef;
socket_clearance=fit_radial_clearance(joint_fit);
assert(!is_undef(socket_clearance), "Choose Firm, Loose, or Very Loose");

assert(ball_radius+socket_clearance+1.0 < socket_outer_radius);
assert(mouth_half_width < ball_radius);
assert(socket_top_hole_radius < ball_radius);
assert(ball_center_z < ball_radius);
assert(stem_radius < mouth_half_width);
assert(neighbor_attach > socket_outer_radius);
// Accept only supported port types; a five-port link has independent faces.
function valid_port(v) = v=="none" || v=="male" || v=="female";
function valid_ports(p) = len(p)==5 && valid_port(p[0]) &&
  valid_port(p[1]) && valid_port(p[2]) && valid_port(p[3]) && valid_port(p[4]);

// Rounded rectangular body, extruded to the selected body height.
module rounded_body(){
  linear_extrude(height=body_height)
    offset(r=body_corner_r)
      square([body_length-2*body_corner_r,
              body_width-2*body_corner_r],center=true);
}

// Male ball and connecting stem. The lower ball is clipped to Z=0.
module male_ball(){
  // Connected to the right face of its owning body.
  // Sphere is clipped by the build plane at z=0 to create a footprint.
  intersection(){
    translate([joint_offset,0,ball_center_z]) sphere(r=ball_radius);
    translate([joint_offset-ball_radius-0.1,-ball_radius-0.1,0])
      cube([2*ball_radius+0.2,2*ball_radius+0.2,2*ball_radius+2]);
  }
  // Smooth horizontal neck between body and ball.
  translate([0,0,ball_center_z])
    hull(){
      translate([body_length/2-0.5,0,0]) sphere(r=stem_radius);
      translate([joint_offset-1,0,0]) sphere(r=stem_radius);
    }
}

// Snap-fit female socket with side entry and spherical bearing seat.
module female_socket(){
  translate([-joint_offset,0,0])
    difference(){
      cylinder(h=socket_height,r=socket_outer_radius);
      // Spherical seat, the intended bearing surface.
      translate([0,0,ball_center_z])
        sphere(r=ball_radius+socket_clearance);
      // Leave a top/bottom hole: no closed roof over the ball.
      translate([0,0,-0.05])
        cylinder(h=socket_height+0.1,r=socket_top_hole_radius);
      // Narrow throat, flared outward for additional horizontal swing.
      // Mouth faces left, toward the preceding segment's ball.
      linear_extrude(height=socket_height+0.2)
        translate([0,0,0])
          polygon(points=[
            [-socket_outer_radius-2,-5.5],
            [-socket_outer_radius+0.6,-3.7],
            [-3.1,-mouth_half_width],
            [0.3,-mouth_half_width],
            [0.3,mouth_half_width],
            [-3.1,mouth_half_width],
            [-socket_outer_radius+0.6,3.7],
            [-socket_outer_radius-2,5.5]
          ]);
    }
}

// Rear connector: solid bridge from the left face of the body to
// the RIGHT side of the female socket. It does not cover the opening.
module female_bridge(){
  translate([0,0,body_height/2])
    hull(){
      translate([-body_length/2+0.6,0,0])
        cube([1.4,4.0,body_height],center=true);
      translate([-joint_offset+socket_outer_radius-0.8,0,0])
        cube([1.2,3.4,body_height],center=true);
    }
}


// Rotate the +X ball and -X socket onto the requested side.
// Port placement preserves the bearing surface and throat geometry.
// Y-side modules are shifted by half the width/length difference so that
// the connector offset from the BODY EDGE equals neighbor_attach.
module placed_port(i,kind) {
  side_angle=[90,0,270,180][i];
  width_correction=(body_width-body_length)/2;
  side_shift= (i==0) ? [0,width_correction,0] :
              (i==2) ? [0,-width_correction,0] : [0,0,0];
  translate(side_shift)
    rotate([0,0,side_angle])
      if(kind=="male") male_ball();
      else if(kind=="female") {
        rotate([0,0,180]) { female_socket(); female_bridge(); }
      }
}

// Position the ball or socket module along the upward Z-axis.
// The +X male and -X female point outward after these rotations.
// The ball's flat lower face is created by the build plane;
// printability and snap insertion on the Z port need physical acceptance.
module placed_top(kind) {
  translate([ball_center_z,0,body_height-body_length/2])
    rotate([0,-90,0])
      if(kind=="male") male_ball();
      else if(kind=="female")
        rotate([0,0,180]) {
          female_socket();
          female_bridge();
        }
}


// Body profiles and decorations around the five-sided joint.
// Shape and decoration predicates used by the Customizer and model assertions.
function valid_shape(s)=s=="Cube"||s=="Cylinder"||s=="Sphere"||s=="Pyramid";
function valid_deco(d)=d=="None"||d=="Letter"||d=="Snake Head"||d=="Shark Head"||d=="Dragon Head";
swedish_alphabet=["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P",
"Q","R","S","T","U","V","W","X","Y","Z","Å","Ä","Ö"];
function valid_letter(c)=len([for(a=swedish_alphabet) if(a==c) 1])==1;
function roof_z(shape)=shape=="Sphere"?body_height+1.0:body_height;

// Builds one of four body envelopes around the joint system.
module body_by_shape(shape) {
  assert(valid_shape(shape));
  if(shape=="Cube") rounded_body();
  else if(shape=="Cylinder")
    scale([body_length/body_width,1,1])
      cylinder(r=body_width/2,h=body_height);
  else if(shape=="Sphere")
    intersection() {
      translate([0,0,body_height*0.48])
        scale([1,body_width/body_length,body_height*0.68/(body_length/2)])
          sphere(r=body_length/2);
      translate([-body_length,-body_width,0])
        cube([2*body_length,2*body_width,body_height*3]);
    }
  else if(shape=="Pyramid")
    hull() {
      translate([0,0,0.12])
        cube([body_length,body_width,0.24],center=true);
      translate([0,0,body_height-0.12])
        cube([body_length*0.38,body_width*0.40,0.24],center=true);
    }
}

// Reinforces connector anchoring where body profiles taper.
module profile_land(i) {
  angle=[90,0,270,180][i];
  delta=(body_width-body_length)/2;
  translate(i==0?[0,delta,0]:i==2?[0,-delta,0]:[0,0,0])
    rotate([0,0,angle])
      hull() {
        translate([body_length/2-3.6,0,body_height/2])
          cube([2.6,3.4,3.3],center=true);
        translate([body_length/2-0.6,0,body_height/2])
          cube([2.3,3.4,3.3],center=true);
      }
}

// Creates an integral attachment land for decorations on the front (+X).
module front_deco_land() {
  hull() {
    translate([body_length/2-4.0,0,body_height/2])
      cube([2.2,3.8,3.5],center=true);
    translate([body_length/2-0.4,0,body_height/2])
      cube([2.4,3.8,3.5],center=true);
  }
}

// Adds a small round mounting platform for top/front decorations.
module decoration_badge(shape,pos) {
  if(pos=="Top")
    translate([0,0,roof_z(shape)-0.90])
      cylinder(r=4.35,h=1.12);
  else {
    front_deco_land();
    translate([body_length/2-0.85,0,body_height/2])
      rotate([0,90,0])
        cylinder(r=body_height/2-0.40,h=1.35);
  }
}

// Stylized snake head constructed from overlapping rounded volumes.
module animal_snake() {
  hull() {
    scale([1,1,0.77]) sphere(r=2.65);
    translate([5.2,0,-0.45])
      scale([1.15,0.78,0.55]) sphere(r=2.10);
  }
  for(s=[-1,1]) {
    translate([2.1,s*1.62,0.85]) sphere(r=0.58);
    translate([6.7,s*0.79,-0.20]) sphere(r=0.27);
  }
}

// Stylized shark head with dorsal fin and eyes.
module animal_shark() {
  hull() {
    scale([1.15,1.08,0.65]) sphere(r=2.80);
    translate([5.8,0,-0.60]) sphere(r=0.80);
  }
  hull() {
    translate([-0.5,0,1.55]) cube([2.7,1.3,0.85],center=true);
    translate([-1.3,0,3.95]) cube([0.36,0.40,0.35],center=true);
  }
  for(s=[-1,1]) translate([2.1,s*2.15,0.38]) sphere(r=0.41);
}

// Stylized dragon head with integrated horns and facial details.
module animal_dragon() {
  hull() {
    scale([1.05,1.10,0.86]) sphere(r=2.80);
    translate([5.35,0,-0.44])
      scale([1.10,0.77,0.62]) sphere(r=2.00);
  }
  for(s=[-1,1]) {
    hull() {
      translate([-0.7,s*1.95,1.05]) sphere(r=0.85);
      translate([-1.5,s*2.55,4.05]) sphere(r=0.20);
    }
    translate([2.30,s*1.73,0.75]) sphere(r=0.46);
    translate([6.32,s*0.75,-0.10]) sphere(r=0.28);
  }
}

// Dispatches the selected animal-head geometry.
module animal_head(kind) {
  if(kind=="Snake Head") animal_snake();
  else if(kind=="Shark Head") animal_shark();
  else if(kind=="Dragon Head") animal_dragon();
}

// Adds letters or animal heads to the body; height/scale control letters only.
module body_decoration(kind,letter,pos,shape) {
  assert(valid_deco(kind));
  assert(pos=="Top" || pos=="Front");
  if(kind=="Letter")
    assert(valid_letter(letter),"Letter: uppercase A-Z, Å, Ä, or Ö.");
  if(kind!="None") {
    if(kind=="Letter") {
      decoration_badge(shape,pos);
      if(pos=="Top")
        translate([0,0,roof_z(shape)+0.12])
          linear_extrude(height=decoration_height)
            scale([decoration_scale,decoration_scale,1])
              text(letter,size=4.7,font="DejaVu Sans:style=Bold",
                halign="center",valign="center");
      else
        translate([body_length/2+0.40,0,body_height/2])
          rotate([90,0,90])
            linear_extrude(height=decoration_height)
              scale([decoration_scale*0.70,decoration_scale*0.70,1])
                text(letter,size=4.7,font="DejaVu Sans:style=Bold",
                  halign="center",valign="center");
    } else if(pos=="Front") {
      front_deco_land();
      translate([body_length/2-1.5,0,body_height/2+0.1])
        animal_head(kind);
    } else {
      decoration_badge(shape,"Top");
      translate([0,0,roof_z(shape)+0.5])
        animal_head(kind);
    }
  }
}

// Port order NORTH, EAST, SOUTH, WEST, TOP.
// Combines one body, selected five connectors and optional decoration.
// Port order: LEFT(+Y), FRONT(+X), RIGHT(-Y), BACK(-X), TOP(+Z).
module C_five_side(ports=["none","male","none","female","none"],
    shape=body_shape,deco=decoration_mode,letter=letter_text,
    deco_position=decoration_position) {
  assert(valid_ports(ports), "Expected five none/male/female ports.");
  assert(valid_shape(shape) && valid_deco(deco));
  assert(deco=="None" || deco_position!="Top" || ports[4]=="none",
    "Top decoration requires top port = none.");
  assert(deco=="None" || deco_position!="Front" || ports[1]=="none",
    "Front decoration requires front port = none.");
  union() {
    color(body_color) body_by_shape(shape);
    if(shape!="Cube")
      for(i=[0:3]) if(ports[i]!="none") color(body_color) profile_land(i);
    for(i=[0:3]) if(ports[i]!="none") color(connector_color) placed_port(i,ports[i]);
    if(ports[4]!="none") color(connector_color) placed_top(ports[4]);
    color(decoration_color) body_decoration(deco,letter,deco_position,shape);
  }
}

// Exemplars: one, two, three, four or five independent ports.
// Examples of different male/female port combinations used by gallery mode.
gallery_ports=[
  ["none","none","none","none","male"],
  ["none","none","none","none","female"],
  ["male","female","male","female","male"],
  ["female","female","female","female","female"],
  ["female","male","none","male","female"],
  ["none","female","male","none","male"]
];

top_ball_z=body_height-body_length/2+joint_offset;

// Top-level preview dispatcher: displays the requested test arrangement.
if(view_mode=="single") {
  C_five_side([left,front,right,back,top]);
} else if(view_mode=="shape_gallery") {
  for(i=[0:3]) translate([(i%2)*print_pitch,floor(i/2)*print_pitch,0])
    C_five_side(["none","male","none","female","none"],
      shape=["Cube","Cylinder","Sphere","Pyramid"][i],deco="None");
} else if(view_mode=="decoration_gallery") {
  kinds=["None","Letter","Snake Head","Shark Head","Dragon Head"];
  for(i=[0:4]) translate([(i%3)*print_pitch,floor(i/3)*print_pitch,0])
    C_five_side(["none","none","none","female","none"],
      shape="Cube",deco=kinds[i],letter="Å",
      deco_position=i==1?"Top":"Front");
} else if(view_mode=="alphabet_gallery") {
  for(i=[0:len(swedish_alphabet)-1])
    translate([(i%5)*20,floor(i/5)*20,0])
      C_five_side(["none","none","none","none","none"],
        shape="Cube",deco="Letter",letter=swedish_alphabet[i],
        deco_position="Top");
} else if(view_mode=="gallery") {
  for(i=[0:len(gallery_ports)-1])
    translate([(i%3)*print_pitch,floor(i/3)*print_pitch,0])
      C_five_side(gallery_ports[i],shape="Cube",deco="None");
} else if(view_mode=="pair") {
  C_five_side(["none","male","none","none","none"],shape="Cube",deco="None");
  translate([2*joint_offset,0,0])
    C_five_side(["none","none","none","female","none"],shape="Cube",deco="None");
} else if(view_mode=="print_pair") {
  C_five_side(["none","male","none","none","none"],shape="Cube",deco="None");
  translate([print_pitch,0,0])
    C_five_side(["none","none","none","female","none"],shape="Cube",deco="None");
} else if(view_mode=="top_pair") {
  // Two separate parts facing each other. Mirrored top socket faces down;
  // the two joint center points coincide in this assembly preview.
  C_five_side(["none","none","none","none","male"],shape="Cube",deco="None");
  translate([0,0,2*top_ball_z])
    rotate([0,180,0])
      C_five_side(["none","none","none","none","female"],shape="Cube",deco="None");
} else if(view_mode=="top_print_pair") {
  // Bed layout. Separate parts with both build planes downward.
  C_five_side(["none","none","none","none","male"],shape="Cube",deco="None");
  translate([print_pitch,0,0])
    C_five_side(["none","none","none","none","female"],shape="Cube",deco="None");
}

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
    _r=max(body_length,body_width)+neighbor_attach; _single=view_mode=="single"; _xc=joint_offset; _yc=body_width/2+neighbor_attach; _zc=ball_center_z; _top=top_ball_z; _z=body_height;
    _pg_loc0=_single && left!="none"?[0,_yc,_zc]:undef;
    _pg_loc1=_single && front!="none"?[_xc,0,_zc]:undef;
    _pg_loc2=_single && right!="none"?[0,-_yc,_zc]:undef;
    _pg_loc3=_single && back!="none"?[-_xc,0,_zc]:undef;
    _pg_loc4=_single && top!="none"?[0,0,_top]:undef;
    _pg_loc5=_single?[0,0,_z]:undef;
    _pg_loc6=_single?(front!="none"?[_xc,0,_zc]:left!="none"?[0,_yc,_zc]:back!="none"?[-_xc,0,_zc]:right!="none"?[0,-_yc,_zc]:top!="none"?[0,0,_top]:undef):undef;
    _pg_cards=[
        if(Labels_preview_and_layouts) [undef,"Preview and layouts",[
            _pg_line("view_mode",view_mode)],0],
        if(Labels_connections) [_pg_loc0,"Left",[
            _pg_line("left",left)],1],
        if(Labels_connections) [_pg_loc1,"Front",[
            _pg_line("front",front)],1],
        if(Labels_connections) [_pg_loc2,"Right",[
            _pg_line("right",right)],1],
        if(Labels_connections) [_pg_loc3,"Back",[
            _pg_line("back",back)],1],
        if(Labels_connections) [_pg_loc4,"Top",[
            _pg_line("top",top)],1],
        if(Labels_body_and_decoration) [_pg_loc5,"Body and Decoration",[
            _pg_line("body_shape",body_shape),
            _pg_line("decoration_mode",decoration_mode),
            _pg_line("letter_text",letter_text),
            _pg_line("decoration_position",decoration_position),
            _pg_line("decoration_height",decoration_height),
            _pg_line("decoration_scale",decoration_scale)],2],
        if(Labels_body_dimensions) [_pg_loc5,"Body dimensions",[
            _pg_line("body_length",body_length),
            _pg_line("body_width",body_width),
            _pg_line("body_height",body_height),
            _pg_line("body_corner_r",body_corner_r)],3],
        if(Labels_joint_fit_and_socket_dimensions) [_pg_loc6,"Joint fit and socket dimensions",[
            _pg_line("ball_radius",ball_radius),
            _pg_line("ball_center_z",ball_center_z),
            _pg_line("joint_fit",joint_fit),
            _pg_line("socket_outer_radius",socket_outer_radius),
            _pg_line("socket_height",socket_height),
            _pg_line("socket_top_hole_radius",socket_top_hole_radius),
            _pg_line("mouth_half_width",mouth_half_width)],4],
        if(Labels_joint_fit_and_socket_dimensions) [undef,"Joint fit and socket dimensions +",[
            _pg_line("stem_radius",stem_radius)],4],
        if(Labels_connector_placement) [_pg_loc6,"Connector",[
            _pg_line("neighbor_attach",neighbor_attach)],5],
        if(Labels_connector_placement) [undef,"Connector placement",[
            _pg_line("print_pitch",print_pitch)],5],
        if(Labels_color) [_pg_loc5,"Body",[
            _pg_line("body_color",body_color),
            _pg_line("decoration_color",decoration_color)],6],
        if(Labels_color) [_pg_loc6,"Connector",[
            _pg_line("connector_color",connector_color)],6]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,-_r/2],[_r,_r,_r]);
}
if($preview && (Labels_preview_and_layouts ||
    Labels_connections ||
    Labels_body_and_decoration ||
    Labels_body_dimensions ||
    Labels_joint_fit_and_socket_dimensions ||
    Labels_connector_placement ||
    Labels_color)) _pg_annotations();
