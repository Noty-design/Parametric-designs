/* Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs */

/* [Mått] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_matt = false;
// Total höjd på båda delarna (mm).
hanger_height = 175; // [60:5:250]
// Bredd på monteringsplattorna (mm).
plate_width = 70; // [40:5:140]
// Tjocklek på varje monteringsplatta (mm).
plate_thickness = 11; // [4:1:20]
// Avstånd mellan han- och hon-del i förhandsvisningen (mm).
part_spacing = 35; // [10:5:80]

/* [Dovetail-profil] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dovetail_profil = false;
// Djup på dovetail-spåret/tappen (mm).
dovetail_depth = 12; // [6:1:30]
// Tappens bredd vid plattan i mm.
male_neck_width = 22; // [10:1:60]
// Tappens största bredd i mm. Välj ett större mått än halsbredden.
male_head_width = 38; // [16:1:90]
// Spel per sida i mm. Öka om tappen kärvar i spåret.
fit_clearance = 0.7; // [0:0.05:1.5]
// Material kvar längst ner i honan som stopp (mm).
bottom_stop_height = 10; // [0:1:30]
// Fri marginal överst på hanens tapp (mm).
male_top_margin = 8; // [2:1:25]

/* [Skruvhål] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_skruvhal = false;
// Aktivera monteringshål.
screw_holes_enabled = true;
// Diameter för skruvens genomgångshål (mm).
screw_clearance_diameter = 5; // [3:0.5:10]
// Diameter för försänkning/skruvskalle (mm).
countersink_diameter = 10; // [6:0.5:18]
// Djup på försänkningen (mm).
countersink_depth = 3; // [1:0.5:8]
// Horisontellt avstånd mellan vänster och höger skruvhål (mm).
screw_spacing_width = 50; // [20:1:110]
// Avstånd från topp/botten till skruvhålen (mm).
screw_vertical_margin = 20; // [10:1:60]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Färg på tappen i förhandsvisningen.
male_color = "SteelBlue"; // 24
// Färg på delen med spåret.
female_color = "DarkOrange"; // 24

/* [Resolution] */
// Antal segment per cirkel. Sänk värdet för snabbare förhandsvisning.
$fn = 45; // [12:1:256]

/* [Hidden] */
cut_preview_color = "LightGray";
male_rail_height = max(10, hanger_height - bottom_stop_height - male_top_margin);
female_body_depth = plate_thickness + dovetail_depth + 2;
model_total_width = plate_width * 2 + part_spacing;

translate([-(plate_width + part_spacing) / 2, 0, 0])
color(male_color)
male_hanger();

translate([(plate_width + part_spacing) / 2, 0, 0])
color(female_color)
female_hanger();

module male_hanger() {
    difference() {
        union() {
            translate([-plate_width / 2, 0, 0])
                cube([plate_width, plate_thickness, hanger_height]);

            translate([0, plate_thickness - 0.02, bottom_stop_height])
                dovetail_prism(
                    profile_neck_width = male_neck_width,
                    profile_head_width = male_head_width,
                    profile_depth = dovetail_depth,
                    prism_height = male_rail_height
                );
        }

        if (screw_holes_enabled) {
            for (hole_x = [-screw_spacing_width / 2, screw_spacing_width / 2]) {
                for (hole_z = [screw_vertical_margin, hanger_height - screw_vertical_margin]) {
                    screw_hole_from_front(
                        hole_x = hole_x,
                        hole_z = hole_z,
                        body_depth = plate_thickness,
                        front_y = plate_thickness,
                        inward_direction = -1
                    );
                }
            }
        }
    }
}

module female_hanger() {
    difference() {
        translate([-plate_width / 2, 0, 0])
            cube([plate_width, female_body_depth, hanger_height]);

        translate([0, -0.05, bottom_stop_height])
            dovetail_prism(
                profile_neck_width = male_neck_width + 2 * fit_clearance,
                profile_head_width = male_head_width + 2 * fit_clearance,
                profile_depth = dovetail_depth + fit_clearance + 0.1,
                prism_height = hanger_height - bottom_stop_height + 0.2
            );

        if (screw_holes_enabled) {
            for (hole_x = [-screw_spacing_width / 2, screw_spacing_width / 2]) {
                for (hole_z = [screw_vertical_margin, hanger_height - screw_vertical_margin]) {
                    screw_hole_from_front(
                        hole_x = hole_x,
                        hole_z = hole_z,
                        body_depth = female_body_depth,
                        front_y = 0,
                        inward_direction = 1
                    );
                }
            }
        }
    }
}

module dovetail_prism(profile_neck_width, profile_head_width, profile_depth, prism_height) {
    linear_extrude(height = prism_height)
        polygon(points = [
            [-profile_neck_width / 2, 0],
            [ profile_neck_width / 2, 0],
            [ profile_head_width / 2, profile_depth],
            [-profile_head_width / 2, profile_depth]
        ]);
}

module screw_hole_from_front(hole_x, hole_z, body_depth, front_y, inward_direction) {
    translate([hole_x, body_depth / 2, hole_z])
        rotate([90, 0, 0])
            cylinder(h = body_depth + 4, d = screw_clearance_diameter, center = true);

    if (inward_direction > 0) {
        translate([hole_x, front_y - 0.01, hole_z])
            rotate([-90, 0, 0])
                cylinder(h = countersink_depth + 0.02, d1 = countersink_diameter, d2 = screw_clearance_diameter, center = false);
    } else {
        translate([hole_x, front_y + 0.01, hole_z])
            rotate([90, 0, 0])
                cylinder(h = countersink_depth + 0.02, d1 = countersink_diameter, d2 = screw_clearance_diameter, center = false);
    }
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
    _x=(plate_width+part_spacing)/2;
    _pg_loc0=[_x+plate_width/2,0,hanger_height];
    _pg_loc1=[-_x,plate_thickness+dovetail_depth,hanger_height/2];
    _pg_loc2=[_x,plate_thickness,bottom_stop_height];
    _pg_loc3=screw_holes_enabled?[-_x+screw_spacing_width/2,0,screw_vertical_margin]:undef;
    _pg_cards=[
        if(Labels_matt) [_pg_loc0,"Plate",[
            _pg_line("hanger_height",hanger_height),
            _pg_line("plate_width",plate_width),
            _pg_line("plate_thickness",plate_thickness)],0],
        if(Labels_matt) [undef,"Mått",[
            _pg_line("part_spacing",part_spacing)],0],
        if(Labels_dovetail_profil) [_pg_loc1,"Rail",[
            _pg_line("dovetail_depth",dovetail_depth),
            _pg_line("male_neck_width",male_neck_width),
            _pg_line("male_head_width",male_head_width),
            _pg_line("male_top_margin",male_top_margin)],1],
        if(Labels_dovetail_profil) [_pg_loc2,"Socket",[
            _pg_line("fit_clearance",fit_clearance),
            _pg_line("bottom_stop_height",bottom_stop_height)],1],
        if(Labels_skruvhal) [_pg_loc3,"Skruvhål",[
            _pg_line("screw_holes_enabled",screw_holes_enabled),
            _pg_line("screw_clearance_diameter",screw_clearance_diameter),
            _pg_line("countersink_diameter",countersink_diameter),
            _pg_line("countersink_depth",countersink_depth),
            _pg_line("screw_spacing_width",screw_spacing_width),
            _pg_line("screw_vertical_margin",screw_vertical_margin)],2],
        if(Labels_color) [_pg_loc1,"Rail",[
            _pg_line("male_color",male_color)],3],
        if(Labels_color) [_pg_loc2,"Socket",[
            _pg_line("female_color",female_color)],3]
    ];
    _pg_layout(_pg_cards,[-model_total_width/2,0,0],[model_total_width/2,female_body_depth,hanger_height]);
}
if($preview && (Labels_matt ||
    Labels_dovetail_profil ||
    Labels_skruvhal ||
    Labels_color)) _pg_annotations();
