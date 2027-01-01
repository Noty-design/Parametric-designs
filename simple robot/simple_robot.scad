/* Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs */

/* [Utskrift och montering] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_utskrift_och_montering = false;
// Välj ledtest med kulled för att prova passformen. Utskrift lägger ut alla delar.
layout_mode = "utskrift"; // [monterad:Monterad, utskrift:Utskrift, ledtest:Ledtest]
// Avstånd mellan delarna i utskriftsläget i mm.
del_avstand = 16; // [5:1:40]

/* [Leder och passform] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_leder_och_passform = false;
// Välj hur armar och ben ska fästas i kroppen.
joint_style = "kulled"; // [kulled:Kulled, utan_leder:Utan leder, lankled:Länkled, snappled:Snäppled]
// Välj material för kullederna. Manuellt läge använder ditt eget ledspel.
material_profile = "PLA"; // [PLA:PLA, PETG:PETG, Manual:Manuellt]
// Hur hårt kulan hålls kvar i öppningen. Löst gör leden lättare att montera.
joint_fit = "Medium"; // [Loose:Löst, Medium:Medel, Tight:Hårt]
// Radiellt spel i mm för manuella kulleder och övriga ledtyper.
joint_clearance = 0.2; // [0.1:0.05:0.6]

/* [Mått och form] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_matt_och_form = false;
// Skalfaktor för figuren. 1 ger originalstorlek och 0,5 ger halv storlek.
skala = 1; // [0.5:0.1:2.0]
// Rundningsradie i mm före skalning.
kant_avrundning = 3; // [1.0:0.5:6.0]
// Bålens bredd i mm före skalning.
kropps_bredd = 36; // [20:2:60]
// Bålens höjd i mm före skalning.
kropps_hojd = 46; // [30:2:80]
// Bålens djup i mm före skalning.
kropps_djup = 24; // [16:2:40]
// Armens tjocklek i mm. Lämna plats för leden.
arm_tjocklek = 14; // [8:2:24]
// Benets tjocklek i mm. Lämna plats för leden.
ben_tjocklek = 16; // [10:2:30]

/* [Ansikte och detaljer] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_ansikte_och_detaljer = false;
// Välj ansiktet på hjälmen.
face_style = "visir"; // [visir:Visir, vanlig:Vanlig, cyklop:Cyklop, gas_mask:Gasmask]
// Visa emblemet på bröstet.
show_chest_emblem = true;

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Färg på kropp och rustning i förhandsvisningen.
armor_color = "SteelBlue";
// Färg på leder i förhandsvisningen.
joint_color = "DimGray";
// Färg på ansiktet i förhandsvisningen.
face_color = "DeepSkyBlue";

/* [Resolution] */
// Segments on round joints. Small pins and corner fillets use fewer facets.
resolution = 48; // [32:8:128]

/* [Hidden] */
$fn = 100;
// Dynamiska storleksberäkningar
function s(x) = x * skala;
tw = s(kropps_bredd);
th = s(kropps_hojd);
td = s(kropps_djup);
at = s(arm_tjocklek);
bt = s(ben_tjocklek);
br = s(kant_avrundning);

// Del-dimensioner
pelvis_w = tw - s(4);
pelvis_d = td - s(2);
pelvis_h = th * 0.45;

head_w = tw * 0.6;
head_d = td;
head_h = th * 0.5;

uarm_w = at;
uarm_d = at + s(2);
uarm_h = th * 0.7;

larm_w = at - s(2);
larm_d = at;
larm_h = th * 0.6;

thigh_w = bt;
thigh_d = bt + s(2);
thigh_h = th * 0.74;

calf_w = bt + s(2);
calf_d = bt + s(4);
calf_h = th * 0.78;

/* [Hidden] */
// All ball joints use a common size bounded by the narrowest socket land.
ball_c = material_profile == "PLA" ? 0.25 : material_profile == "PETG" ? 0.20 : joint_clearance;
ball_wall = max(0.9, s(1.1));
ball_relief = max(0.65, s(0.85));
ball_slot = max(0.75, s(0.9));
ball_land = min(uarm_w/2, uarm_d/2, thigh_w/2, thigh_d/2, pelvis_w/2-tw/4, pelvis_d/2, td/2);
ball_r = min(s(4.8), ball_land-ball_wall-ball_c);
ball_depth = ball_r*0.62;
ball_center = ball_r*1.38;
ball_gap = joint_style == "kulled" ? ball_center-ball_depth : 0;
ball_flex_depth = ball_depth+ball_r*0.65;
ball_stem = ball_r*0.60;
ball_lead = min(0.55, ball_r*0.12);
eps = 0.025;
function ball_deficit(fit) = min(ball_r*0.10,
    (fit=="Loose" ? 0.20 : fit=="Medium" ? 0.35 : 0.45) + (material_profile=="PETG" ? 0.05 : 0));
assert(joint_style!="kulled" || ball_r>=2.0, "Ball joint is too small for the selected dimensions and nozzle; increase scale or limb width.");
assert(joint_style!="kulled" || ball_depth+ball_r+ball_c < min(uarm_h,thigh_h,pelvis_h), "Ball socket exceeds the available part length.");

if (layout_mode == "ledtest") {
    assert(joint_style=="kulled", "Select kulled for the calibration plate.");
    joint_test_plate();
} else if (layout_mode == "utskrift") {
    print_robot();
} else {
    color(armor_color) assembled_robot();
}

// Face-up anatomical layout: every part has its top toward +Y.
// The front view reverses X, so the right limb is on the left of the plate.
// Use connector envelopes, not just nominal body widths, when spacing rows.
module print_pose(x,y,d) {
    translate([x,y,d/2]) rotate([0,0,180]) rotate([90,0,0]) children();
}
module print_robot() {
    protrusion = joint_style=="kulled" ? ball_center+ball_r :
        joint_style=="lankled" ? s(12) : s(8);
    pad = max(s(del_avstand), protrusion+s(3));
    arm_x = tw/2 + uarm_w/2 + pad;
    arm_outer = max(uarm_w*0.8, larm_w/2);
    foot_offset = max(0,(calf_w*1.1-tw/2+0.8)/2);
    leg_outer = max(thigh_w/2,calf_w/2,calf_w*0.55+foot_offset);
    leg_x = arm_x + arm_outer + leg_outer + max(s(3),s(del_avstand)/2);
    larm_y = -(uarm_h/2+larm_h/2+pad);
    calf_y = -(thigh_h/2+calf_h/2+pad);
    color(armor_color) {
        print_pose(0,0,td) part_torso();
        print_pose(0,th/2+head_h/2+pad,head_d) part_head();
        print_pose(0,-th/2-pelvis_h/2-pad,pelvis_d) part_pelvis();
        for(side=[-1,1]) {
            print_pose(-side*arm_x,0,uarm_d) part_upper_arm(side);
            print_pose(-side*arm_x,larm_y,larm_d) part_lower_arm(side);
            print_pose(-side*leg_x,0,thigh_d) part_thigh(side);
            print_pose(-side*leg_x,calf_y,calf_d) part_calf(side);
        }
    }
}

module assembled_robot() {
    part_torso();
    
    translate([0, 0, th/2 + head_h/2 + ball_gap]) part_head();
    
    translate([0, 0, -th/2 - pelvis_h/2 - ball_gap]) {
        part_pelvis();
        // Höger ben
        translate([tw/4, 0, -pelvis_h/2 - thigh_h/2 - ball_gap]) { 
            part_thigh(1);
            translate([0, 0, -thigh_h/2 - calf_h/2 - ball_gap]) part_calf(1);
        }
        // Vänster ben
        translate([-tw/4, 0, -pelvis_h/2 - thigh_h/2 - ball_gap]) {
            part_thigh(-1);
            translate([0, 0, -thigh_h/2 - calf_h/2 - ball_gap]) part_calf(-1);
        }
    }
    
    // Höger Arm
    translate([tw/2 + uarm_w/2 + ball_gap, 0, th*0.25 - uarm_h*0.3]) {
        part_upper_arm(1);
        translate([0, 0, -uarm_h/2 - larm_h/2 - ball_gap]) part_lower_arm(1);
    }
    // Vänster Arm
    translate([-tw/2 - uarm_w/2 - ball_gap, 0, th*0.25 - uarm_h*0.3]) {
        part_upper_arm(-1);
        translate([0, 0, -uarm_h/2 - larm_h/2 - ball_gap]) part_lower_arm(-1);
    }
}

// ==========================================
// Mekaniska Leder (Skalade och Optimerade)
// ==========================================
module socket_cut(fit=joint_fit) {
    js = skala;
    c = joint_clearance;
    if (joint_style == "kulled") {
        // Independent flexible petals: a spherical bearing, a shallow retaining
        // throat, a lead-in, an annular isolation groove and four radial slots.
        seat = ball_r+ball_c;
        throat = ball_r-ball_deficit(fit);
        collar = seat+ball_wall;
        // Spherical seat and straight entry.
        translate([0,0,-ball_depth]) sphere(r=seat, $fn=resolution);
        translate([0,0,-ball_depth]) cylinder(h=ball_depth+eps, r=throat, $fn=resolution);
        translate([0,0,-ball_lead]) cylinder(h=ball_lead+eps, r1=throat, r2=ball_r+0.20, $fn=resolution);
        // The moat isolates the spring fingers from the surrounding armour.
        // Stop above the seat bottom to retain a continuous anchored root.
        translate([0,0,-ball_flex_depth]) difference() {
            cylinder(h=ball_flex_depth+eps,r=collar+ball_relief,$fn=resolution);
            translate([0,0,-eps]) cylinder(h=ball_flex_depth+3*eps,r=collar,$fn=resolution);
        }
        for(a=[0,90,180,270]) rotate([0,0,a])
            translate([0,-ball_slot/2,-ball_flex_depth+ball_slot/2])
                cube([collar+ball_relief+eps,ball_slot,ball_flex_depth-ball_slot/2+eps]);
    } else if (joint_style == "utan_leder") {
        translate([0,0,-9*js]) cylinder(h=10*js, r=4.5*js+c, $fn=6);
    } else if (joint_style == "lankled") {
        translate([0,0,-5*js]) cube([10*js+c, 20*js, 14*js], center=true);
        translate([0,0,-6*js]) rotate([90,0,0]) cylinder(h=20*js, r=2*js+c, center=true, $fn=round(16*resolution/48));
        translate([0,0,-1*js]) cube([10*js+c, 4*js, 4*js], center=true);
    } else if (joint_style == "snappled") {
        translate([0,0,-9*js]) linear_extrude(10*js) ratchet_gear(4.2*js+c, 5.7*js+c, 8);
    }
}

module plug_add() {
    js = skala;
    if (joint_style == "kulled") {
        // A narrower neck allows articulation; the ball stays solid.
        // Positive overlap anchors the stem inside the rounded body.
        anchor = max(0.8, s(0.8));
        translate([0,0,-anchor]) cylinder(h=ball_center+anchor, r=ball_stem, $fn=resolution);
        translate([0,0,ball_center]) sphere(r=ball_r, $fn=resolution);
    } else if (joint_style == "utan_leder") {
        cylinder(h=8*js, r=4.5*js, $fn=6);
    } else if (joint_style == "lankled") {
        translate([0,0,6*js]) cube([9*js, 10*js, 12*js], center=true);
        translate([0,0,6*js]) rotate([90,0,0]) cylinder(h=14*js, r=2*js, center=true, $fn=round(16*resolution/48));
        translate([0,0,11.5*js]) rotate([90,0,0]) cylinder(h=14*js, r1=2*js, r2=0.5*js, center=true, $fn=round(16*resolution/48));
    } else if (joint_style == "snappled") {
        linear_extrude(8*js) ratchet_gear(4*js, 5.5*js, 8);
    }
}

// Three independent socket/ball pairs printed in the same sideways orientation
// as the actual robot. Left to right: Loose, Medium, Tight.
module joint_test_plate() {
    w=2*(ball_r+ball_c+ball_wall+ball_relief+1.2);
    h=max(2*ball_r+4,ball_depth+ball_r+ball_c+2);
    pitch=w+8;
    for(i=[0:2]) {
        fit=["Loose","Medium","Tight"][i];
        translate([i*pitch,0,w/2]) rotate([90,0,0]) difference() {
            translate([0,0,-h/2]) body_block(w,w,h,min(s(1),w/8));
            socket_cut(fit);
        }
        translate([i*pitch,-h-ball_center-ball_r-5,w/2]) rotate([90,0,0]) union() {
            translate([0,0,-h/2]) body_block(w,w,h,min(s(1),w/8));
            plug_add();
        }
    }
}

module ratchet_gear(r_in, r_out, teeth) {
    polygon([
        for (i = [0 : teeth-1])
            for (pt = [
                [r_out * cos(i * 360 / teeth), r_out * sin(i * 360 / teeth)],
                [r_in * cos((i + 0.8) * 360 / teeth), r_in * sin((i + 0.8) * 360 / teeth)]
            ]) pt
    ]);
}

// ==========================================
// Kroppsdelar (Avrundad baksida för bädden)
// ==========================================
module body_block(w, d, h, r) {
    safe_r = min(r, w/2-0.01, d/2-0.01, h/2-0.01);
    minkowski() {
        cube([w-2*safe_r,d-2*safe_r,h-2*safe_r],center=true);
        sphere(r=safe_r,$fn=round(24*resolution/48));
    }
}

module part_torso() {
    difference() {
        union() {
            body_block(tw, td, th, br);
            // Bröstplatta
            translate([0, td/2, th*0.1]) body_block(tw*0.7, s(4), th*0.45, br*0.7);
            // Mage
            translate([0, td/2-s(1), -th*0.25]) body_block(tw*0.5, s(4), th*0.3, br*0.5);
            if (show_chest_emblem) {
                translate([0, td/2+s(2), th*0.17]) rotate([90,0,0]) cylinder(h=s(3), r=tw*0.15, center=true, $fn=6);
            }
        }
        translate([0, 0, th/2]) socket_cut(); // Nacke
        translate([0, 0, -th/2]) rotate([180,0,0]) socket_cut(); // Midja
        translate([tw/2, 0, th*0.25]) rotate([0, 90, 0]) socket_cut(); // Höger axel
        translate([-tw/2, 0, th*0.25]) rotate([0, -90, 0]) socket_cut(); // Vänster axel
    }
}

module part_pelvis() {
    difference() {
        union() {
            body_block(pelvis_w, pelvis_d, pelvis_h, br);
            // Bälte
            translate([0, pelvis_d/2, pelvis_h*0.1]) body_block(pelvis_w*0.4, s(4), pelvis_h*0.5, br*0.5);
            // Plugg till midja
            translate([0, 0, pelvis_h/2]) color(joint_color) plug_add();
        }
        translate([tw/4, 0, -pelvis_h/2]) rotate([180,0,0]) socket_cut();
        translate([-tw/4, 0, -pelvis_h/2]) rotate([180,0,0]) socket_cut();
    }
}

module part_head() {
    union() {
        body_block(head_w, head_d, head_h, br);
        // Ansiktsdetaljer
        color(face_color) {
            if (face_style == "visir") {
                translate([0, head_d/2, head_h*0.1]) body_block(head_w*0.8, s(4), head_h*0.3, br*0.5);
            } else if (face_style == "cyklop") {
                translate([0, head_d/2, head_h*0.1]) rotate([90,0,0]) cylinder(h=s(4), r=head_w*0.2, center=true);
            } else if (face_style == "gas_mask") {
                translate([0, head_d/2, -head_h*0.15]) body_block(head_w*0.55, s(6), head_h*0.3, br*0.7);
                for(x=[-head_w*0.2, head_w*0.2]) translate([x, head_d/2, head_h*0.15]) rotate([90,0,0]) cylinder(h=s(4), r=head_w*0.12, center=true);
            } else {
                for(x=[-head_w*0.2, head_w*0.2]) translate([x, head_d/2, head_h*0.1]) rotate([90,0,0]) cylinder(h=s(4), r=head_w*0.12, center=true);
            }
        }
        // Plugg till nacke
        translate([0, 0, -head_h/2]) rotate([180,0,0]) color(joint_color) plug_add();
    }
}

module part_upper_arm(side) {
    difference() {
        union() {
            body_block(uarm_w, uarm_d, uarm_h, br);
            // Axelskydd
            translate([side*uarm_w*0.15, uarm_d*0.1, uarm_h*0.3]) body_block(uarm_w*1.3, uarm_d*1.1, uarm_h*0.5, br);
            // Plugg till axel
            translate([-side*uarm_w/2, 0, uarm_h*0.3]) rotate([0, -side*90, 0]) color(joint_color) plug_add();
        }
        translate([0, 0, -uarm_h/2]) rotate([180,0,0]) socket_cut();
    }
}

module part_lower_arm(side) {
    union() {
        body_block(larm_w, larm_d, larm_h, br);
        // Hand
        // Keep the hand and forearm rear surfaces coplanar on the print bed.
        translate([0, larm_d*0.05, -larm_h/2]) body_block(larm_w*0.8, larm_d*1.1, larm_h*0.35, br*0.8);
        translate([0, 0, larm_h/2]) color(joint_color) plug_add();
    }
}

module part_thigh(side) {
    difference() {
        union() {
            body_block(thigh_w, thigh_d, thigh_h, br);
            // Knäskydd
            translate([0, thigh_d/2, -thigh_h*0.35]) body_block(thigh_w*0.85, s(4), thigh_h*0.35, br*0.7);
            // Plugg till höft
            translate([0, 0, thigh_h/2]) color(joint_color) plug_add();
        }
        translate([0, 0, -thigh_h/2]) rotate([180,0,0]) socket_cut();
    }
}

module part_calf(side) {
    union() {
        body_block(calf_w, calf_d, calf_h, br);
        // Fot
        // Shift each foot outward only as much as required for a 0.8 mm gap.
        foot_offset = max(0, (calf_w*1.1-tw/2+0.8)/2);
        translate([side*foot_offset, calf_d*0.4, -calf_h*0.4]) body_block(calf_w*1.1, calf_d*1.3, calf_h*0.22, br*0.8);
        translate([0, 0, calf_h/2]) color(joint_color) plug_add();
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
    _p=layout_mode=="utskrift"; _t=layout_mode=="ledtest"; _w=th*2.35; _pad=max(s(del_avstand),(joint_style=="kulled"?ball_center+ball_r:joint_style=="lankled"?s(12):s(8))+s(3)); _x=tw/2+uarm_w/2+_pad;
    _pg_loc0=_t?undef:_p?[tw/2,th/2-uarm_w/2,td/2]:[tw/2,0,th/2-uarm_w/2];
    _pg_loc1=_t?undef:_p?[0,0,td]:[0,td/2,0];
    _pg_loc2=_t?undef:_p?[_x,0,uarm_d]:[tw/2+uarm_w/2,0,0];
    _pg_loc3=_t?undef:_p?[_x+max(uarm_w*.8,larm_w/2)+max(thigh_w/2,calf_w/2,calf_w*.55+max(0,(calf_w*1.1-tw/2+.8)/2))+max(s(3),s(del_avstand)/2),0,thigh_d]:[tw/4,0,-th/2-pelvis_h-thigh_h/2-2*ball_gap];
    _pg_loc4=_t?undef:_p?[0,th/2+head_h/2+_pad,head_d]:[0,head_d/2,th/2+head_h/2+ball_gap];
    _pg_cards=[
        if(Labels_utskrift_och_montering) [undef,"Utskrift och montering",[
            _pg_line("layout_mode",layout_mode),
            _pg_line("del_avstand",del_avstand)],0],
        if(Labels_leder_och_passform) [_pg_loc0,"Shoulder",[
            _pg_line("joint_style",joint_style),
            _pg_line("joint_fit",joint_fit),
            _pg_line("joint_clearance",joint_clearance)],1],
        if(Labels_leder_och_passform) [undef,"Leder och passform",[
            _pg_line("material_profile",material_profile)],1],
        if(Labels_matt_och_form) [_pg_loc1,"Body",[
            _pg_line("skala",skala),
            _pg_line("kant_avrundning",kant_avrundning),
            _pg_line("kropps_bredd",kropps_bredd),
            _pg_line("kropps_hojd",kropps_hojd),
            _pg_line("kropps_djup",kropps_djup)],2],
        if(Labels_matt_och_form) [_pg_loc2,"Arm",[
            _pg_line("arm_tjocklek",arm_tjocklek)],2],
        if(Labels_matt_och_form) [_pg_loc3,"Leg",[
            _pg_line("ben_tjocklek",ben_tjocklek)],2],
        if(Labels_ansikte_och_detaljer) [_pg_loc4,"Face",[
            _pg_line("face_style",face_style)],3],
        if(Labels_ansikte_och_detaljer) [_pg_loc1,"Body",[
            _pg_line("show_chest_emblem",show_chest_emblem)],3],
        if(Labels_color) [_pg_loc1,"Body",[
            _pg_line("armor_color",armor_color)],4],
        if(Labels_color) [_pg_loc0,"Shoulder",[
            _pg_line("joint_color",joint_color)],4],
        if(Labels_color) [_pg_loc4,"Face",[
            _pg_line("face_color",face_color)],4]
    ];
    _pg_layout(_pg_cards,[-_w,-_w,-_w],[_w,_w,_w]);
}
if($preview && (Labels_utskrift_och_montering ||
    Labels_leder_och_passform ||
    Labels_matt_och_form ||
    Labels_ansikte_och_detaljer ||
    Labels_color)) _pg_annotations();
