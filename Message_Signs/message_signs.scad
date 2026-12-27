/* ==========================================================================
   Message Signs | Notydesign
   License CC BY-NC-SA 4.0 https://creativecommons.org/licenses/by-nc-sa/4.0/
   https://github.com/Noty-design/Parametric-designs

   Slide-in messages. Print the frame once. Replace a whole card or a single
   row. Use the same row count across sets to mix the individual strips.
   The desk stand stores spare cards under its lid. The small kit uses
   the keyed shoulders on the 100 mm Ball Buddies shell.
   ========================================================================== */
/* [Model] */
sign_model = "desk"; // [desk:Desk sign,buddy:Ball Buddies]
sign_view = "assembled"; // [assembled:Assembled,print_plate:Print plate,frame:Frame,insert:Message,single_row:One row,refills:Six messages,base:Desk box,cover:Desk lid,exploded:Desk storage,arms:Buddy arms,keys:Buddy keys,tray:Buddy storage tray,storage:Loaded tray]
/* [Desk] */
// Width of the insert in mm. Keep this setting for all matching parts.
desk_width = 116; // [96:2:116]
// Number of spare cards under the lid.
storage_count = 5; // [3:1:8]
/* [Ball Buddies arms] */
// Match the profile of the existing shell. Select Fixed shoulders in Ball Buddies.
crown_profile = "light"; // [light:Light,dome:Dome,dome_light:Dome Light,fine:Fine,coarse:Standard,sphere:Sphere]
arm_gap = 0.06; // [0.02:0.01:0.25]
arm_pin_relief = 0.15; // [0.05:0.05:0.40]
/* [Message] */
// Full card and individual lines fit the same frame.
message_format = "whole"; // [whole:Whole message,rows:Interchangeable rows]
// Select Custom for your own words. Use | to choose line breaks.
message_choice = "you_can"; // [you_can:You can do it,hero:You are my hero,believe:I believe in you,wow:Wow you look good,day:What a good day,hair:Bad hair day,sv:Du klarar det,custom:Custom]
custom_message = "YOU'VE GOT|THIS!";
// One to three rows. Auto balances long phrases. All rows in one set have the same height.
message_lines = 0; // [0:Auto,1:One,2:Two,3:Three]
message_font = "Liberation Sans:style=Bold";
// Separate export of a single replacement row, counted from the top.
row_number = 1; // [1:1:3]
// Letter height above the card. Choose a multiple of your layer height.
letter_relief = 0.6; // [0.4:0.2:1.0]
letter_scale = 1.0; // [0.70:0.05:1.0]
/* [Sign details] */
// Per-side sliding clearance. Increase if parts bind.
slide_gap = 0.25; // [0.15:0.05:0.40]
// Flexible tab at the back. Press it away from the card to release.
card_catch = true;
sign_badge = "spark"; // [spark:Spark,heart:Heart,none:None]
sign_theme = "ocean"; // [ocean:Ocean,sunset:Sunset,forest:Forest,mono:Monochrome]

/* [Hidden] */
ms_mini=sign_model=="buddy";
// The printable sign lies face up. In its frame +Y is up and +Z faces the reader.
ms_w=ms_mini?50:desk_width;
ms_h=ms_mini?24:54;
ms_t=ms_mini?1.6:2.0;
ms_back=ms_mini?2.6:3.2;
ms_side=ms_mini?4.6:7;
ms_low=ms_mini?5.4:8.4;
ms_outer=ms_w+2*ms_side;
ms_edge=ms_w/2+slide_gap;
ms_face=ms_back+ms_t+0.6;
ms_well=ms_w+2.6;
ms_depth=ms_h+2.6;
ms_box_h=2.4+storage_count*(ms_t+letter_relief+0.24)+3.6;
ms_rest=ms_mini?0:ms_box_h+6;
ms_tilt=sign_theme=="sunset"?["#7B2642","#FFF0CF","#512040","#FF8E53"]:
        sign_theme=="forest"?["#155149","#FFFAE3","#16493E","#F6BD43"]:
        sign_theme=="mono"?["#343845","#F2F1EE","#343845","#F2F1EE"]:
        ["#18365A","#FFF3D6","#18365A","#FF9854"];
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
    usable=ms_w-(ms_mini?6:11);
    r=ms_mini?1.25:1.8;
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
        scale(ms_mini?0.64:1) union(){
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
            translate([ms_mini?12:19,ms_h+0.5,-1]) cylinder(r=ms_mini?4.2:7,h=ms_face+2,$fn=48);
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
        if(!ms_mini) for(s=[-1,1])
            translate([s*ms_w*0.28,-ms_low-3.1,0]) ms_slab(18,7.2,1.1,0,ms_back);
        if(ms_mini) for(s=[-1,1])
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

$fn=80;

ms_arm_color="#FFCC05"; ms_glove_color=ms_paper; ms_cuff_color=ms_accent;
ms_tray_z=0;
module box(x,y,z,dx,dy,dz){translate([x,y,z]) cube([dx,dy,dz]);}
module ms_mount(){
    z=(crown_profile=="dome"?27.30:crown_profile=="coarse"?33.40:37.12)-arm_pin_relief;
    translate([0,0,-26]) rotate([0,90,0]) difference(){
        translate([0,0,z-3.5])linear_extrude(51.75-z)
            offset(delta=0.13-arm_gap) polygon([[-3,-4],[3,-4],[3,2],[1,4],[-1,4],[-3,2]]);
        translate([0,0,z]) rotate([crown_profile=="dome"?14:12,0,0])
            translate([0,-6,0]) rotate([-90,0,0]) cylinder(h=12,r=1);
    }
}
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
module ms_print_keys(){color(ms_accent) arm_keys();}
// The box, lift-off lid and frame are three support-free pieces.
module ms_base(){
    color(ms_body) difference(){
        ms_slab(ms_well+8,ms_depth+8,6,0,ms_box_h);
        ms_slab(ms_well,ms_depth,2,2.4,ms_box_h+2);
        ms_slab(ms_well+4,ms_depth+4,4,ms_box_h-3.2,5);
        // Finger recesses are open at the top.
        for(s=[-1,1]) translate([s*ms_well/2,0,ms_box_h-1]) rotate([0,90,0])
            cylinder(r=10,h=14,center=true,$fn=48);
    }
}
module ms_cover(){
    color(ms_accent) difference(){
        union(){
            ms_slab(ms_well+4-2*slide_gap,ms_depth+4-2*slide_gap,3.8,0,3.2);
            ms_slab(ms_w*0.56+33,13,5,3.12,6.08);
        }
        for(s=[-1,1]) translate([s*ms_w*0.28,0,2.05])
            linear_extrude(8) ms_round(18+2*slide_gap,ms_back+2*slide_gap,0.65);
    }
}
module ms_standing(lift=0){
    translate([0,ms_back/2,ms_rest+ms_low+lift]) rotate([90,0,0]){
        ms_frame();
        translate([0,0,ms_back+0.08]) ms_cards();
    }
}
module ms_desktop(open=false){
    ms_base();
    if(open) for(i=[0:storage_count-1])
        translate([0,-ms_h/2,2.4+i*(ms_t+letter_relief+0.24)]) ms_cards(ms_wrap(ms_phrases[(i+1)%7]));
    translate([0,0,ms_box_h-3.2+(open?28:0)]) ms_cover();
    ms_standing(open?46:0);
}
module ms_desk_print(){
    // Tops face +Z throughout. Preserve the orientation when importing.
    d=(ms_w+15)/2;
    translate([-d,-42,0]) ms_base();
    translate([d,-42,0]) ms_cover();
    translate([-d,16,0]) ms_frame();
    translate([d,3,0]) ms_cards(ms_text,true);
}
// The sign assembly has its own pair of bent arms. They use the same
// mounting points as the keyed shoulder. Slide the two ears into the mitts.
ms_hand_y=-56.3;
ms_seat=-26.9;
ms_bottom=ms_seat-5;
ms_floor=-29.13+arm_gap;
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
module ms_pair(){for(s=[-1,1]) scale([s,1,1]) ms_gripper();}
module ms_mounted(){
    ms_pair();
    ms_world(){
        ms_frame();
        translate([0,0,ms_back+0.08]) ms_cards();
    }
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
module ms_stored(n=3){
    translate([0,0,ms_tray_z]) rotate([0,0,crown_profile=="dome"?90:0]){
        ms_tray();
        if(n>0)for(i=[0:n-1]) translate([0,-ms_h/2,1.6+i*(ms_t+letter_relief+0.12)])
            ms_cards(ms_wrap(ms_phrases[(i+1)%7]));
    }
}
module ms_kit(){
    translate([0,12,-ms_floor]) ms_pair();
    translate([0,39,0]) ms_frame();
    translate([0,-24,0]) ms_cards(ms_text,true);
    translate([0,-65,0]) ms_tray();
    translate([-12,19,0]) ms_print_keys();
}


if(sign_view=="assembled"){if(ms_mini) ms_mounted(); else ms_desktop();}
else if(sign_view=="print_plate"){if(ms_mini) ms_kit(); else ms_desk_print();}
else if(sign_view=="frame") ms_frame();
else if(sign_view=="insert") ms_cards(ms_text,true);
else if(sign_view=="single_row") ms_single_row();
else if(sign_view=="refills") ms_refills();
else if(sign_view=="base" || sign_view=="cover" || sign_view=="exploded"){
    assert(!ms_mini,"Select Desk sign first.");
    if(sign_view=="base") ms_base();
    if(sign_view=="cover") ms_cover();
    if(sign_view=="exploded") ms_desktop(true);
}else{
    assert(ms_mini,"Select Ball Buddies first.");
    if(sign_view=="arms") translate([0,0,-ms_floor]) ms_pair();
    if(sign_view=="keys") ms_print_keys();
    if(sign_view=="tray") ms_tray();
    if(sign_view=="storage") ms_stored(5);
}
