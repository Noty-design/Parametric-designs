/* ==========================================================================
   Message Signs | Notydesign
   License CC BY-NC-SA 4.0 https://creativecommons.org/licenses/by-nc-sa/4.0/
   https://github.com/Noty-design/Parametric-designs

   Slide-in messages. Print the frame once. Replace a whole card or a single
   row. Use the same row count across sets to mix the individual strips.
   The desk stand stores spare cards under its lid.
   ========================================================================== */
/* [Model] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_model = false;
sign_view = "assembled"; // [assembled:Assembled,print_plate:Print plate,frame:Frame,insert:Message,single_row:One row,refills:Six messages,base:Desk box,cover:Desk lid,exploded:Desk storage]
/* [Desk] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_desk = false;
// Width of the insert in mm. Keep this setting for all matching parts.
desk_width = 116; // [96:2:116]
// Number of spare cards under the lid.
storage_count = 5; // [3:1:8]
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
// Separate export of a single replacement row, counted from the top.
row_number = 1; // [1:1:3]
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
sign_theme = "ocean"; // [ocean:Ocean,sunset:Sunset,forest:Forest,mono:Monochrome]
// Edit individual colours to override the preset. Enable to apply every swatch, including unchanged defaults.
override_sign_colors = false;
sign_frame_color = "#18365A";
sign_paper_color = "#FFF3D6";
sign_text_color = "#18365A";
sign_accent_color = "#FF9854";

/* [Resolution] */
// Segments per circle. Increase for smoother curves or lower for faster previews.
resolution = 80; // [48:8:160]

/* [Hidden] */
// The printable sign lies face up. In its frame +Y is up and +Z faces the reader.
ms_w=desk_width;
ms_h=54;
ms_t=2.0;
ms_back=3.2;
ms_side=7;
ms_low=8.4;
ms_outer=ms_w+2*ms_side;
ms_edge=ms_w/2+slide_gap;
ms_face=ms_back+ms_t+0.6;
ms_well=ms_w+2.6;
ms_depth=ms_h+2.6;
ms_box_h=2.4+storage_count*(ms_t+letter_relief+0.24)+3.6;
ms_rest=ms_box_h+6;
function sign_colors(p) =
    let(chosen=[sign_frame_color, sign_paper_color, sign_text_color, sign_accent_color],
        defaults=["#18365A", "#FFF3D6", "#18365A", "#FF9854"])
    [for (j=[0:len(p)-1])
        j>=len(chosen) ? p[j] :
        (override_sign_colors || chosen[j]!=defaults[j]) ? chosen[j] : p[j]];
ms_theme=sign_theme=="sunset"?["#7B2642","#FFF0CF","#512040","#FF8E53"]:
        sign_theme=="forest"?["#155149","#FFFAE3","#16493E","#F6BD43"]:
        sign_theme=="mono"?["#343845","#F2F1EE","#343845","#F2F1EE"]:
        ["#18365A","#FFF3D6","#18365A","#FF9854"];
ms_tilt=sign_colors(ms_theme);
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
    offset(r=r,$fn=round(32*resolution/80)) square([w-2*r,h-2*r],center=true);
}
module ms_slab(w,h,r,z,t){
    translate([0,0,z]) linear_extrude(t) ms_round(w,h,r);
}
module ms_tile(lines,idx=-1){
    n=len(lines);
    h=idx<0?ms_h:ms_h/n;
    pitch=ms_h/n;
    usable=ms_w-11;
    r=1.8;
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
                resize([wid,cap]) text(word,size=10,font=message_font,halign="center",valign="center",$fn=round(32*resolution/80));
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
        union(){
            if(q==1) union(){
                for(s=[-1,1]) translate([s*1.1,0.75]) circle(r=1.38,$fn=round(32*resolution/80));
                polygon([[-2.25,0],[0,-2.35],[2.25,0],[0,1.1]]);
            } else offset(r=0.32,$fn=round(20*resolution/80))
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
            translate([19,ms_h+0.5,-1]) cylinder(r=7,h=ms_face+2,$fn=round(48*resolution/80));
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
            hull(){cylinder(h=4,center=true,r=0.74,$fn=round(28*resolution/80));translate([ms_back-1.65,0,0]) cylinder(h=4,center=true,r=0.74,$fn=round(28*resolution/80));}
        for(s=[-1,1])
            translate([s*ms_w*0.28,-ms_low-3.1,0]) ms_slab(18,7.2,1.1,0,ms_back);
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

$fn = resolution;

// The box, lift-off lid and frame are three support-free pieces.
module ms_base(){
    color(ms_body) difference(){
        ms_slab(ms_well+8,ms_depth+8,6,0,ms_box_h);
        ms_slab(ms_well,ms_depth,2,2.4,ms_box_h+2);
        ms_slab(ms_well+4,ms_depth+4,4,ms_box_h-3.2,5);
        // Finger recesses are open at the top.
        for(s=[-1,1]) translate([s*ms_well/2,0,ms_box_h-1]) rotate([0,90,0])
            cylinder(r=10,h=14,center=true,$fn=round(48*resolution/80));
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

if(sign_view=="assembled") ms_desktop();
else if(sign_view=="print_plate") ms_desk_print();
else if(sign_view=="frame") ms_frame();
else if(sign_view=="insert") ms_cards(ms_text,true);
else if(sign_view=="single_row") ms_single_row();
else if(sign_view=="refills") ms_refills();
else if(sign_view=="base") ms_base();
else if(sign_view=="cover") ms_cover();
else if(sign_view=="exploded") ms_desktop(true);
else assert(false,"Choose a supported desk sign view.");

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
    _a=sign_view=="assembled" || sign_view=="exploded"; _p=sign_view=="print_plate"; _w=_p?ms_w+20:ms_w*.6; _s=_p?90:_a?40:ms_h; _d=(ms_w+15)/2; _e=sign_view=="exploded"?46:0;
        _txt=_p?[_d,3+ms_h/2,2]:_a?[0,-ms_back/2,ms_rest+ms_low+ms_h/2+_e]:sign_view=="insert"?[0,ms_h/2,1]:undef;
    _pg_loc0=_p?[-_d,-42,ms_box_h]:_a || sign_view=="base"?[0,0,ms_box_h]:undef;
    _pg_loc1=_txt;
    _pg_loc2=_p?[-_d,16,ms_face]:_a?[-ms_w/2,0,ms_rest+ms_low+ms_h/2+_e]:sign_view=="frame"?[-ms_w/2,ms_h/2,ms_face]:undef;
    _pg_cards=[
        if(Labels_model) [undef,"Model",[
            _pg_line("sign_view",sign_view)],0],
        if(Labels_desk) [_pg_loc0,"Desk",[
            _pg_line("desk_width",desk_width),
            _pg_line("storage_count",storage_count)],1],
        if(Labels_message) [_pg_loc1,"Message",[
            _pg_line("message_format",message_format),
            _pg_line("message_choice",message_choice),
            _pg_line("custom_message",custom_message),
            _pg_line("message_lines",message_lines),
            _pg_line("message_font",message_font),
            _pg_line("row_number",row_number),
            _pg_line("letter_relief",letter_relief)],2],
        if(Labels_message) [undef,"Message +",[
            _pg_line("letter_scale",letter_scale)],2],
        if(Labels_sign_details) [_pg_loc2,"Frame",[
            _pg_line("slide_gap",slide_gap),
            _pg_line("card_catch",card_catch)],3],
        if(Labels_sign_details) [_pg_loc1,"Message",[
            _pg_line("sign_badge",sign_badge)],3],
        if(Labels_color) [_pg_loc1,"Message",[
            _pg_line("sign_theme",sign_theme),
            _pg_line("override_sign_colors",override_sign_colors),
            _pg_line("sign_paper_color",sign_paper_color),
            _pg_line("sign_text_color",sign_text_color),
            _pg_line("sign_accent_color",sign_accent_color)],4],
        if(Labels_color) [_pg_loc2,"Frame",[
            _pg_line("sign_frame_color",sign_frame_color)],4]
    ];
    _pg_layout(_pg_cards,[-_w,-_s,0],[_w,_s,_a?ms_rest+ms_low+ms_h+_e:ms_box_h]);
}
if($preview && (Labels_model ||
    Labels_desk ||
    Labels_message ||
    Labels_sign_details ||
    Labels_color)) _pg_annotations();
