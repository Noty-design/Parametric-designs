/* Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs */

/* [Visning och utskrift] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_visning_och_utskrift = false;
// Visa hela montaget, välj en provbit eller lägg ut alla delar för utskrift.
view_mode = "print_layout"; // [assembly: Komplett fodermontage, print_layout: Utskriftslayout alla delar, corner: Enskild hörnbit, straight: Enskild rak sektion, splice_key: Enskilt skarvkex]

/* [Uppdelningsmetod] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_uppdelningsmetod = false;
// Välj lika långa delar eller maximala längder med en kortare passbit.
split_mode = "max_plus_passbit"; // [max_plus_passbit: Maxlängd med passbit, jamn_fordelning: Jämnt fördelade bitar]

/* [Val av sidor] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_val_av_sidor = false;
// Ta med det övre fodret.
include_top = true;
// Ta med det nedre fodret.
include_bottom = false;
// Ta med vänster sida.
include_left = true;
// Ta med höger sida.
include_right = true;

/* [Fönstermått och delning] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_fonstermatt_och_delning = false;
// Öppningens fria bredd i mm. Mät mellan karmens insidor.
window_width = 900; // [300:1:2000]
// Öppningens fria höjd i mm.
window_height = 830; // [300:1:2200]
// Längsta raka del i mm. Anpassa till skrivarens byggplatta.
max_piece_length = 260; // [100:1:300]
// Längd i mm på varje hörnben. Kontrollera att hörnet ryms på byggplattan.
corner_arm_length = 130; // [70:5:200]

/* [Profilmått] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_profilmatt = false;
// Välj tvärsnitt. Klackens mått gäller endast klackfoder.
profile_style = "klackfoder"; // [klackfoder: Klackfoder med ren 90 graders fals, slat_single: Slät med en rundad ytterkant, slat_double: Slät med två rundade kanter, allmoge: Klassisk allmogeprofil]
// Fodrets totala bredd på väggen mm.
casing_width = 60; // [40:1:120]
// Fodrets tjocklek mm.
casing_thickness = 8; // [8:1:25]
// Avrundningsradie på ytterkant framsida mm.
edge_radius = 4; // [0.5:0.5:10]
// Hur långt klacken går in i smygen i mm.
klack_depth = 30; // [4:1:35]
// Klackens bredd i mm.
klack_thickness = 5; // [4:1:25]
// Innerhörnets radie i falsen mm.
inner_corner_radius = 0; // [0.0:0.5:3.0]

/* [Avfasning av klacken] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_avfasning_av_klacken = false;
// Fasa av klackens kant på klackfoder.
enable_klack_chamfer = true;
// Avfasningens bredd i botten mm.
klack_chamfer_width = 15; // [1:0.5:15]
// Avfasningens höjd på sidan mm.
klack_chamfer_depth = 25; // [1:0.5:25]
// Mjuk övergångsradie mm.
chamfer_blend_radius = 1.5; // [0.5:0.5:4]

/* [Skarvning och montering] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_skarvning_och_montering = false;
// Gör fickor för att sammanfoga delarna med skarvkex.
enable_splice_slots = true;
// Öka om kexet kärvar. Måttet i mm vidgar fickan och minskar skarvkexet på varje sida.
joint_clearance = 0.25; // [0.1:0.05:0.5]
// Dekorativ 45 graders geringslinje på hörnet.
decorative_miter_line = false;
// Försänkta monteringshål.
enable_screw_holes = false;
// Genomgående håldiameter i mm när monteringshål är aktiverade.
screw_diameter = 4; // [3.0:0.5:6.0]
// Fickans djup i mm från varje skarv. Ett 38 mm långt skarvkex behöver minst 19 mm per ände.
pocket_depth = 270; // 0.01

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Fodrets färg i förhandsvisningen.
casing_color = "#F4F5F7";
// Skarvkexets färg i förhandsvisningen.
key_color = "#C88A4A";

/* [Resolution] */
// Antal segment per cirkel. Sänk värdet för snabbare förhandsvisning.
$fn = 64; // [12:1:256]

/* [Hidden] */
// Bredd på den plana raka delen av fodret
flat_portion_width = (profile_style == "klackfoder") ? (casing_width - klack_thickness) : casing_width;

// Skarvens centrering mitt i den raka delen
slot_center_pos = flat_portion_width / 2;

// Kexets dimensioner
pocket_w = 14 + joint_clearance * 2;
pocket_h = 5 + joint_clearance * 2;

//-------------------------------------------------------------
// LOGIK FÖR HÖRN OCH SIDOR
//-------------------------------------------------------------

has_tl = include_top && include_left;
has_tr = include_top && include_right;
has_bl = include_bottom && include_left;
has_br = include_bottom && include_right;

total_corners = (has_tl ? 1 : 0) + (has_tr ? 1 : 0) + (has_bl ? 1 : 0) + (has_br ? 1 : 0);

corner_reach = corner_arm_length - casing_width;

// Beräkna total rak sträcka för varje sida
top_start_x = has_tl ? corner_reach : 0;
top_end_x = has_tr ? (window_width - corner_reach) : window_width;
top_span = include_top ? max(0, top_end_x - top_start_x) : 0;

bot_start_x = has_bl ? corner_reach : 0;
bot_end_x = has_br ? (window_width - corner_reach) : window_width;
bot_span = include_bottom ? max(0, bot_end_x - bot_start_x) : 0;

left_start_y = has_bl ? corner_reach : 0;
left_end_y = has_tl ? (window_height - corner_reach) : window_height;
left_span = include_left ? max(0, left_end_y - left_start_y) : 0;

right_start_y = has_br ? corner_reach : 0;
right_end_y = has_tr ? (window_height - corner_reach) : window_height;
right_span = include_right ? max(0, right_end_y - right_start_y) : 0;

// Funktioner för exakta bitlängder
function calc_num_pieces(span, max_len, mode) =
    (span <= 0) ? 0 :
    (mode == "jamn_fordelning") ? ceil(span / max_len) :
    let(
        n_full = floor(span / max_len),
        rem = span - n_full * max_len
    )
    (rem > 0) ? (n_full + 1) : max(1, n_full);

function calc_piece_len(i, span, max_len, mode) =
    (mode == "jamn_fordelning") ?
        (span / ceil(span / max_len)) :
        let(
            n_full = floor(span / max_len),
            rem = span - n_full * max_len,
            has_rem = (rem > 0),
            need_adj = (has_rem && rem < 45 && n_full >= 1),
            adj_full = need_adj ? (max_len - (45 - rem)) : max_len,
            adj_rem = need_adj ? 45 : rem
        )
        (i < n_full - (need_adj ? 1 : 0)) ? max_len :
        (need_adj && i == n_full - 1) ? adj_full :
        adj_rem;

function calc_offset(i, span, max_len, mode) =
    (i <= 0) ? 0 :
    calc_offset(i - 1, span, max_len, mode) + calc_piece_len(i - 1, span, max_len, mode);

num_top_pieces = calc_num_pieces(top_span, max_piece_length, split_mode);
num_bot_pieces = calc_num_pieces(bot_span, max_piece_length, split_mode);
num_left_pieces = calc_num_pieces(left_span, max_piece_length, split_mode);
num_right_pieces = calc_num_pieces(right_span, max_piece_length, split_mode);

total_straights = num_top_pieces + num_bot_pieces + num_left_pieces + num_right_pieces;

keys_from_corners = (has_tl ? 2 : 0) + (has_tr ? 2 : 0) + (has_bl ? 2 : 0) + (has_br ? 2 : 0);
keys_from_top = (num_top_pieces > 1) ? (num_top_pieces - 1) : 0;
keys_from_bot = (num_bot_pieces > 1) ? (num_bot_pieces - 1) : 0;
keys_from_left = (num_left_pieces > 1) ? (num_left_pieces - 1) : 0;
keys_from_right = (num_right_pieces > 1) ? (num_right_pieces - 1) : 0;
total_keys = keys_from_corners + keys_from_top + keys_from_bot + keys_from_left + keys_from_right;

//-------------------------------------------------------------
// HUVUDLOGIK
//-------------------------------------------------------------

if (view_mode == "assembly") {
    foder_only_assembly();
} else if (view_mode == "print_layout") {
    full_kit_print_layout();
} else if (view_mode == "corner") {
    color(casing_color)
        mitered_corner_part(corner_arm_length);
} else if (view_mode == "straight") {
    sample_len = (num_top_pieces > 0) ? calc_piece_len(0, top_span, max_piece_length, split_mode) : max_piece_length;
    color(casing_color)
        straight_piece_part(sample_len);
} else if (view_mode == "splice_key") {
    color(key_color)
        splice_key_part();
}

//-------------------------------------------------------------
// 2D PROFIL
//-------------------------------------------------------------
module foder_profile_2d() {
    if (profile_style == "klackfoder") {
        difference() {
            union() {
                hull() {
                    translate([edge_radius, edge_radius]) circle(r=edge_radius);
                    translate([edge_radius, casing_thickness - edge_radius]) circle(r=edge_radius);
                    translate([casing_width - 0.5, 0]) square([0.5, casing_thickness]);
                }
                klack_2d();
            }
            if (inner_corner_radius > 0) {
                translate([casing_width - klack_thickness, 0])
                difference() {
                    translate([-inner_corner_radius, -inner_corner_radius])
                        square([inner_corner_radius, inner_corner_radius]);
                    translate([-inner_corner_radius, 0])
                        circle(r=inner_corner_radius);
                }
            }
        }
    } else if (profile_style == "slat_single") {
        hull() {
            translate([edge_radius, edge_radius]) circle(r=edge_radius);
            translate([edge_radius, casing_thickness - edge_radius]) circle(r=edge_radius);
            translate([casing_width - 0.5, 0]) square([0.5, casing_thickness]);
        }
    } else if (profile_style == "slat_double") {
        hull() {
            translate([edge_radius, edge_radius]) circle(r=edge_radius);
            translate([edge_radius, casing_thickness - edge_radius]) circle(r=edge_radius);
            translate([casing_width - edge_radius, edge_radius]) circle(r=edge_radius);
            translate([casing_width - edge_radius, casing_thickness - edge_radius]) circle(r=edge_radius);
        }
    } else if (profile_style == "allmoge") {
        difference() {
            square([casing_width, casing_thickness]);
            translate([9, casing_thickness + 3.5]) circle(r=9);
            translate([17, casing_thickness + 0.2]) circle(r=2.5);
            translate([casing_width * 0.56, casing_thickness + 7.5]) circle(r=10.5);
            translate([casing_width - 11, casing_thickness + 0.5]) circle(r=2.5);
            translate([casing_width, casing_thickness]) circle(r=1.5);
        }
    }
}

module klack_2d() {
    x0 = casing_width - klack_thickness;
    x1 = casing_width;
    y0 = -klack_depth;
    
    if (enable_klack_chamfer) {
        ch_x = min(klack_chamfer_width, klack_thickness - 0.5);
        ch_y = min(klack_chamfer_depth, klack_depth - 0.5);
        r = min(chamfer_blend_radius, min(ch_x, ch_y) / 2);
        
        difference() {
            translate([x0, y0]) square([klack_thickness, klack_depth]);
            
            translate([x1, y0])
            difference() {
                translate([-ch_x - 1, -1])
                    square([ch_x + 2, ch_y + 2]);
                    
                hull() {
                    translate([-ch_x, r])
                        circle(r=r);
                    translate([-r, ch_y])
                        circle(r=r);
                    translate([-ch_x - 5, r])
                        square([5, ch_y]);
                    translate([-ch_x - 5, ch_y])
                        square([ch_x + 5, 5]);
                }
            }
        }
    } else {
        translate([x0, y0]) square([klack_thickness, klack_depth]);
    }
}

//-------------------------------------------------------------
// SKARVKEX OCH HÅL
//-------------------------------------------------------------
module splice_key_part() {
    kw = 14 - joint_clearance * 2;
    kh = 5 - joint_clearance * 2;
    kl = 38;
    
    difference() {
        hull() {
            translate([1, 1, 1]) cube([kw - 2, kl - 2, kh - 2]);
            translate([2, 2, 0]) cube([kw - 4, kl - 4, kh]);
        }
        translate([-1, kl / 2 - 0.75, -1])
            cube([kw + 2, 1.5, kh + 2]);
    }
}

module countersunk_hole() {
    cylinder(d=screw_diameter, h=casing_thickness * 4, center=true);
    translate([0, 0, casing_thickness - 3.2])
        cylinder(d1=screw_diameter, d2=screw_diameter * 2.2, h=3.5);
    translate([0, 0, casing_thickness + 0.2])
        cylinder(d=screw_diameter * 2.2, h=10);
}

//-------------------------------------------------------------
// 90 GRADERS HÖRNBIT
//-------------------------------------------------------------
module mitered_corner_part(arm_len) {
    cut_box = arm_len * 3;
    z_min = -klack_depth - 10;
    z_h = casing_thickness + klack_depth + 20;
    
    difference() {
        union() {
            difference() {
                multmatrix([
                    [0, 0, 1, 0],
                    [1, 0, 0, 0],
                    [0, 1, 0, 0],
                    [0, 0, 0, 1]
                ])
                linear_extrude(height=arm_len)
                    foder_profile_2d();
                    
                rotate([0, 0, 45])
                translate([-cut_box / 2, 0, z_min])
                    cube([cut_box, cut_box, z_h]);
            }
            
            difference() {
                multmatrix([
                    [1, 0, 0, 0],
                    [0, 0, 1, 0],
                    [0, 1, 0, 0],
                    [0, 0, 0, 1]
                ])
                linear_extrude(height=arm_len)
                    foder_profile_2d();
                    
                rotate([0, 0, 45])
                translate([-cut_box / 2, -cut_box, z_min])
                    cube([cut_box, cut_box, z_h]);
            }
        }
        
        if (decorative_miter_line) {
            rotate([0, 0, 45])
            translate([0, 0, casing_thickness])
            rotate([45, 0, 0])
            translate([0, -0.4, -0.4])
                cube([casing_width * 1.5, 0.8, 0.8]);
        }
        
        if (enable_splice_slots) {
            translate([arm_len - pocket_depth, slot_center_pos - pocket_w / 2, casing_thickness / 2 - pocket_h / 2])
                cube([pocket_depth + 1, pocket_w, pocket_h]);
                
            translate([slot_center_pos - pocket_w / 2, arm_len - pocket_depth, casing_thickness / 2 - pocket_h / 2])
                cube([pocket_w, pocket_depth + 1, pocket_h]);
        }
        
        if (enable_screw_holes) {
            translate([arm_len * 0.65, slot_center_pos, 0])
                countersunk_hole();
            translate([slot_center_pos, arm_len * 0.65, 0])
                countersunk_hole();
        }
    }
}

//-------------------------------------------------------------
// RAK FODERSEKTION
//-------------------------------------------------------------
module straight_piece_part(len) {
    difference() {
        multmatrix([
            [1, 0, 0, 0],
            [0, 0, 1, 0],
            [0, 1, 0, 0],
            [0, 0, 0, 1]
        ])
        linear_extrude(height=len)
            foder_profile_2d();
            
        if (enable_splice_slots) {
            translate([slot_center_pos - pocket_w / 2, -1, casing_thickness / 2 - pocket_h / 2])
                cube([pocket_w, pocket_depth + 1, pocket_h]);
                
            translate([slot_center_pos - pocket_w / 2, len - pocket_depth, casing_thickness / 2 - pocket_h / 2])
                cube([pocket_w, pocket_depth + 1, pocket_h]);
        }
        
        if (enable_screw_holes) {
            if (len >= 120) {
                translate([slot_center_pos, 35, 0]) countersunk_hole();
                translate([slot_center_pos, len - 35, 0]) countersunk_hole();
            } else {
                translate([slot_center_pos, len / 2, 0]) countersunk_hole();
            }
        }
    }
}

//-------------------------------------------------------------
// FODERMONTAGE
//-------------------------------------------------------------
module foder_only_assembly() {
    W = window_width;
    H = window_height;
    
    color(casing_color) {
        if (has_bl) {
            translate([-casing_width, -casing_width, 0])
                mitered_corner_part(corner_arm_length);
        }
        if (has_br) {
            translate([W, 0, 0])
            mirror([1, 0, 0])
            translate([-casing_width, -casing_width, 0])
                mitered_corner_part(corner_arm_length);
        }
        if (has_tl) {
            translate([0, H, 0])
            mirror([0, 1, 0])
            translate([-casing_width, -casing_width, 0])
                mitered_corner_part(corner_arm_length);
        }
        if (has_tr) {
            translate([W, H, 0])
            mirror([1, 0, 0])
            mirror([0, 1, 0])
            translate([-casing_width, -casing_width, 0])
                mitered_corner_part(corner_arm_length);
        }
    }
    
    // Topp
    if (include_top && num_top_pieces > 0) {
        color(casing_color) {
            for (i = [0 : num_top_pieces - 1]) {
                p_len = calc_piece_len(i, top_span, max_piece_length, split_mode);
                x_pos = top_start_x + calc_offset(i, top_span, max_piece_length, split_mode);
                translate([x_pos, H + casing_width, 0])
                multmatrix([
                    [0, 1, 0, 0],
                    [-1, 0, 0, 0],
                    [0, 0, 1, 0],
                    [0, 0, 0, 1]
                ])
                    straight_piece_part(p_len);
            }
        }
    }
    
    // Botten
    if (include_bottom && num_bot_pieces > 0) {
        color(casing_color) {
            for (i = [0 : num_bot_pieces - 1]) {
                p_len = calc_piece_len(i, bot_span, max_piece_length, split_mode);
                x_pos = bot_start_x + calc_offset(i, bot_span, max_piece_length, split_mode);
                translate([x_pos, -casing_width, 0])
                multmatrix([
                    [0, 1, 0, 0],
                    [1, 0, 0, 0],
                    [0, 0, 1, 0],
                    [0, 0, 0, 1]
                ])
                    straight_piece_part(p_len);
            }
        }
    }
    
    // Vänster
    if (include_left && num_left_pieces > 0) {
        color(casing_color) {
            for (j = [0 : num_left_pieces - 1]) {
                p_len = calc_piece_len(j, left_span, max_piece_length, split_mode);
                y_pos = left_start_y + calc_offset(j, left_span, max_piece_length, split_mode);
                translate([-casing_width, y_pos, 0])
                    straight_piece_part(p_len);
            }
        }
    }
    
    // Höger
    if (include_right && num_right_pieces > 0) {
        color(casing_color) {
            for (j = [0 : num_right_pieces - 1]) {
                p_len = calc_piece_len(j, right_span, max_piece_length, split_mode);
                y_pos = right_start_y + calc_offset(j, right_span, max_piece_length, split_mode);
                translate([W + casing_width, y_pos, 0])
                mirror([1, 0, 0])
                    straight_piece_part(p_len);
            }
        }
    }
}

//-------------------------------------------------------------
// UTSKRIFTSLAYOUT ALLA DELAR MED DERAS FAKTISKA LÄNGDER
//-------------------------------------------------------------
module full_kit_print_layout() {
    spacing_x = casing_width + 15;
    corner_spacing = corner_arm_length + 20;
    
    // Rad 1: Hörnbitar
    if (total_corners > 0) {
        color(casing_color) {
            for (c = [0 : total_corners - 1]) {
                translate([c * corner_spacing, 0, 0])
                    mitered_corner_part(corner_arm_length);
            }
        }
    }
    
    y_straight_start = (total_corners > 0) ? (corner_arm_length + 25) : 0;
    
    // Raka bitar utlagda per sida med sina verkliga längder och passbitar
    color(casing_color) {
        // Toppbitar
        if (num_top_pieces > 0) {
            for (t = [0 : num_top_pieces - 1]) {
                p_len = calc_piece_len(t, top_span, max_piece_length, split_mode);
                translate([t * spacing_x, y_straight_start, 0])
                    straight_piece_part(p_len);
            }
        }
        
        // Bottenbitar
        offset_bot = num_top_pieces * spacing_x;
        if (num_bot_pieces > 0) {
            for (b = [0 : num_bot_pieces - 1]) {
                p_len = calc_piece_len(b, bot_span, max_piece_length, split_mode);
                translate([offset_bot + b * spacing_x, y_straight_start, 0])
                    straight_piece_part(p_len);
            }
        }
        
        // Vänsterbitar
        offset_left = (num_top_pieces + num_bot_pieces) * spacing_x;
        if (num_left_pieces > 0) {
            for (l = [0 : num_left_pieces - 1]) {
                p_len = calc_piece_len(l, left_span, max_piece_length, split_mode);
                translate([offset_left + l * spacing_x, y_straight_start, 0])
                    straight_piece_part(p_len);
            }
        }
        
        // Högerbitar
        offset_right = (num_top_pieces + num_bot_pieces + num_left_pieces) * spacing_x;
        if (num_right_pieces > 0) {
            for (r = [0 : num_right_pieces - 1]) {
                p_len = calc_piece_len(r, right_span, max_piece_length, split_mode);
                translate([offset_right + r * spacing_x, y_straight_start, 0])
                    straight_piece_part(p_len);
            }
        }
    }
    
    // Skarvkex
    if (total_keys > 0) {
        keys_per_row = 12;
        color(key_color) {
            for (k = [0 : total_keys - 1]) {
                row = floor(k / keys_per_row);
                col = k % keys_per_row;
                translate([col * 22, -45 - row * 45, 0])
                rotate([0, 0, 90])
                    splice_key_part();
            }
        }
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
    _a=view_mode=="assembly"; _p=view_mode=="print_layout"; _k=view_mode=="splice_key";
        _w=_a?window_width+2*casing_width:_p?max(total_straights*(casing_width+15),total_corners*(corner_arm_length+20)):_k?28:view_mode=="corner"?corner_arm_length:casing_width;
        _h=_a?window_height+casing_width:_p?corner_arm_length+max_piece_length+30:_k?40:view_mode=="corner"?corner_arm_length:max_piece_length;
        _y=_a?window_height/2:_p && total_corners>0?corner_arm_length/2:min(_h*.4,75);
    _pg_loc0=_k?undef:[0,_y,casing_thickness];
    _pg_loc1=(_a || _p || view_mode=="corner") && total_corners>0?[casing_width*.5,_a?window_height:20,casing_thickness]:undef;
    _pg_loc2=_k?undef:[casing_width/2,_y,casing_thickness];
    _pg_loc3=_k?[0,0,0]:_p && enable_splice_slots && total_keys>0?[0,-45,0]:undef;
    _pg_cards=[
        if(Labels_visning_och_utskrift) [undef,"Visning och utskrift",[
            _pg_line("view_mode",view_mode)],0],
        if(Labels_uppdelningsmetod) [undef,"Uppdelningsmetod",[
            _pg_line("split_mode",split_mode)],1],
        if(Labels_val_av_sidor) [_pg_loc0,"Val av sidor",[
            _pg_line("include_top",include_top),
            _pg_line("include_bottom",include_bottom),
            _pg_line("include_left",include_left),
            _pg_line("include_right",include_right)],2],
        if(Labels_fonstermatt_och_delning) [_pg_loc0,"Side",[
            _pg_line("window_width",window_width),
            _pg_line("window_height",window_height),
            _pg_line("max_piece_length",max_piece_length)],3],
        if(Labels_fonstermatt_och_delning) [_pg_loc1,"Corner",[
            _pg_line("corner_arm_length",corner_arm_length)],3],
        if(Labels_profilmatt) [_pg_loc2,"Profile",[
            _pg_line("profile_style",profile_style),
            _pg_line("casing_width",casing_width),
            _pg_line("casing_thickness",casing_thickness),
            _pg_line("edge_radius",edge_radius),
            _pg_line("klack_depth",klack_depth),
            _pg_line("klack_thickness",klack_thickness)],4],
        if(Labels_profilmatt) [_pg_loc1,"Corner",[
            _pg_line("inner_corner_radius",inner_corner_radius)],4],
        if(Labels_avfasning_av_klacken) [_pg_loc2,"Avfasning av klacken",[
            _pg_line("enable_klack_chamfer",enable_klack_chamfer),
            _pg_line("klack_chamfer_width",klack_chamfer_width),
            _pg_line("klack_chamfer_depth",klack_chamfer_depth),
            _pg_line("chamfer_blend_radius",chamfer_blend_radius)],5],
        if(Labels_skarvning_och_montering) [_pg_loc3,"Keys",[
            _pg_line("enable_splice_slots",enable_splice_slots),
            _pg_line("joint_clearance",joint_clearance),
            _pg_line("pocket_depth",pocket_depth)],6],
        if(Labels_skarvning_och_montering) [_pg_loc1,"Corner",[
            _pg_line("decorative_miter_line",decorative_miter_line)],6],
        if(Labels_skarvning_och_montering) [_pg_loc2,"Profile",[
            _pg_line("enable_screw_holes",enable_screw_holes),
            _pg_line("screw_diameter",screw_diameter)],6],
        if(Labels_color) [_pg_loc2,"Profile",[
            _pg_line("casing_color",casing_color)],7],
        if(Labels_color) [_pg_loc3,"Keys",[
            _pg_line("key_color",key_color)],7]
    ];
    _pg_layout(_pg_cards,[_a?-casing_width:0,_p?-80:0,0],[_w,_h,klack_depth+casing_thickness]);
}
if($preview && (Labels_visning_och_utskrift ||
    Labels_uppdelningsmetod ||
    Labels_val_av_sidor ||
    Labels_fonstermatt_och_delning ||
    Labels_profilmatt ||
    Labels_avfasning_av_klacken ||
    Labels_skarvning_och_montering ||
    Labels_color)) _pg_annotations();
