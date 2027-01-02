/* ==========================================================================
   Modular Articulated snake
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Dimensions in millimetres. 
   Tight_packing uses a library of bend patterns and an adaptive spiral.
   All distances and plate checks use the current parameters. Disable it
   to use the original round spiral. This only changes placement on the bed.
   Auto_max_links finds the longest supported spiral for the selected plate
   and diameter (12 to 200 links, including the tail, plus the head).
   Turn it off to use Link_count. The numeric field keeps your manual setting.
   
   The lifted Pose is for inspection only. Full resolution can take a while to render.
   ========================================================================== */

/* [Model] */
// Select Articulated cobra for the folding hood. Choose Plate below for a full flat print.
Species = "Manual"; // [Manual:Snake - manual pattern,Cobra:Articulated cobra,ClassicCobra:Classic cobra - short head,Corn:Corn snake,Adder:European adder,Garter:Common garter snake,Diamondback:Eastern diamondback,Scarlet:Scarlet kingsnake,California:California kingsnake]

/* [View] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view = false;
// Both cobra views select the articulated cobra automatically. Raise is for inspection only.
Layout = "Plate"; // [Plate:Print plate,Cobra:Cobra - flat joint test,Raise:Cobra - raised preview,Pose:Lifted display only,Wave:Display curve,Straight:Straight,Test:Both joint tests,Head:Head only,Section:Joint section,Part:Single part]
// Head is 0. The last part is the tapered tip.
Part_index = 1; // [0:1:200]

/* [Print plate and links] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_print_plate_and_links = false;
// Width along X in mm
Plate_width = 270; // [70:1:600]
// Depth along Y in mm
Plate_depth = 270; // [70:1:600]
// Keep this much space at each edge, in mm
Edge_margin = 4; // [1:0.5:20]
// Use more of the centre and the corners. Off restores the round spiral.
Tight_packing = true;
// Add narrow links after the taper when a checked inner winding fits.
Inner_tail = true;
// Maximum additional tail links. Link count still includes the whole tail.
Extra_limit = 8; // [0:1:8]
// Find the largest fitting count from 12 to 200. Result shown under the plate.
Auto_max_links = false;
// Manual count with Auto max links OFF. Includes the tail, excludes the head.
Link_count = 12; // [12:1:200]
// Preview only. The plate, margin and label are omitted from STL.
Show_plate = true;
// Lighter F5 body preview for long snakes. F6 and STL always use full joints.
Fast_preview = true;

/* [Snake skin] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_snake_skin = false;
// For a species choose any smooth skin or Scales. In Manual mode this also selects the pattern.
Skin = "Saddles"; // [Saddles:Saddles,Zigzag:Viper zigzag,Stripes:Dorsal stripe,Garter:Three stripes,Diamonds:Outlined diamonds,Rings:Tricolour rings,King:Light bands,Scales:Scales and spines]
// Light spots on both flanks of the saddle pattern.
Side_spots = true;
// Length of one pattern cycle in links.
Repeat_links = 3.5; // [2:0.25:8]
// Width of the dorsal markings as a percentage.
Pattern_width = 100; // [70:5:120]
// Soft dorsal relief in mm. Zero gives smooth skin with the same colours.
Relief_height = 0.35; // [0:0.05:0.6]

/* [Colors] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_colors = false;
// Keep on for F5, F6 and 3MF. Switch off for a faster plain STL with All selected.
Use_colors = true;
// Auto matches Species. Custom uses the four colour pickers below.
Palette = "Auto"; // [Auto:Match species,Custom:Custom colours,Corn:Corn snake,Adder:European adder,Garter:Common garter snake,Diamondback:Eastern diamondback,Scarlet:Scarlet kingsnake,California:California kingsnake,Cobra:Spectacled cobra]
// Body, belly or scales, markings and details. Match the four colours to your loaded filaments.
Body_color = "#296759"; // color
// Belly on continuous skin. Scale colour on separate scales.
Scale_color = "#F3DFAD"; // color
Marking_color = "#D99038"; // color
Detail_color = "#16282B"; // color
// F6 and U1 colour 3MF use All. Export single channels at the same origin for solid colour inserts.
Color_part = "All"; // [All:All colours,Body:1 Body,Scales:2 Belly or scales,Markings:3 Markings,Details:4 Details,Eyes:Iris only,Sclera:Eye whites only]

/* [Eyes] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_eyes = false;
// The two areas beside the iris. Auto uses the belly or scale colour.
Sclera_source = "Auto"; // [Auto:Belly or scales,Scales:2 Belly or scales,Body:1 Body,Markings:3 Markings,Details:4 Details,Custom:Custom eye whites]
// Set Sclera source to Custom to use this colour.
Sclera_color = "#FFF7E5"; // color
// Iris around the vertical pupil. The pupil and outer rim use Details.
Eye_source = "Markings"; // [Markings:3 Markings,Body:1 Body,Scales:2 Belly or scales,Details:4 Details,Custom:Custom iris]
// Used only with Custom. A distinct fifth colour needs remapping for four tools.
Eye_color = "#E69B27"; // color

/* [Scales] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_scales = false;
// Manual species only. Natural patterns run continuously across the scales and the skin.
Pattern = "Diamonds"; // [Diamonds:Diamond scales,Bands:Banded scales,Plain:Plain scales,Saddles:Corn snake,Zigzag:European adder,Garter:Common garter,Diamondback:Eastern diamondback,Rings:Scarlet kingsnake,King:California kingsnake]
// Raised scales follow the crown, back and straight tail.
Scales = true;
// Jade is the original low relief. The other shapes use Spine height.
Scale_type = "Thorn"; // [Jade:Classic scales,Crystal:Faceted crystals,Thorn:Swept thorns,Blade:Sawtooth fins]
// Full body covers the crown, back, flanks and tail. Jade always uses low scales.
Coverage = "Full"; // [Full:Full body,Ridge:One dorsal row,Back:Back,Wrap:Back and sides]
// Maximum height in mm. The small links taper automatically.
Spine_height = 7.5; // [3:0.5:12]
// Base span across the body, as a percentage of the available width.
Spine_width = 100; // [60:5:100]
// Base span along the body, as a percentage of the available length.
Spine_length = 100; // [60:5:100]
// Tip width and length as a percentage of the base. 0 uses the original profile.
Tip_percent = 0; // [0:2:30]
// Backward lean as a percentage of the profile's usual sweep. 0 is upright.
Spine_lean = 100; // [0:5:100]
// Low scales on the head, tail and between spines. Height in mm.
Scale_height = 0.55; // [0.30:0.05:0.75]
// Full body density. Small makes more spikes, Large makes fewer, larger ones.
Scale_size = "Medium"; // [Large,Medium,Small]
// The cobra leaves the spectacle marking smooth even with body scales.
Head_scales = true;
Tail_scales = true;

/* [Body] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_body = false;
// Body diameter in mm. 15 mm is print-tested. Check plate fit after changing size or link count.
Diameter = 15; // [11:0.5:45]
// Last joint in mm, limited to body diameter so the tail cannot flare out.
Tip_diameter = 10.5; // [10.5:0.5:14]
Taper = 1.65; // [1.3:0.05:2.1]
// Fraction of the display bend
Wave_amount = 1; // [0:0.05:1]

/* [Articulated cobra] */
// Hood width in percent. Print flat, lift to 90 degrees and lock the lower pivot with 1.75 mm filament.
Hood_width = 100; // [80:5:115]
// Height of the overlapping hood scales in mm.
Hood_relief = 0.66; // [0:0.02:0.8]
// Preview angle in degrees for the raised cobra view.
Lift_angle = 90; // [0:1:90]
// Clearance at the two hidden head sockets in mm.
Head_gap = 0.42; // [0.35:0.01:0.50]
// Clearance on each side of the lower pivot in mm.
Pivot_gap = 0.39; // [0.30:0.01:0.48]
// Hole diameter for the filament lock in mm.
Lock_bore = 2.20; // [2.05:0.05:2.40]

/* [Head] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_head = false;
// Classic cobra only. Set to zero for a narrow head with spectacle markings.
Cobra_hood = 90; // [0:5:100]
Head_length = 1.00; // [0.90:0.025:1.15]
Cheek_width = 1.00; // [0.9:0.025:1.1]
Eye_depth = 1.00; // [0.5:0.05:1.3]
Brow = 1.00; // [0:0.1:1.5]
Mouth = true;
Nostrils = true;

/* [Tail] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_tail = false;
// Tip length from the front rim, in multiples of the last joint diameter
Tip_length = 2.70; // [2.35:0.05:3.1]
// Decorative grooves on the straight, solid tip. Set to 0 for a smooth tip.
Tip_grooves = 0.40; // [0:0.04:0.52]

/* [Segment spacing] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_segment_spacing = false;
// Straight seam at the outer rim, in percent of the local diameter.
// 14.5 restores the original profile. Small links keep a safe minimum.
Segment_gap = 7.5; // [6:0.5:14.5]

/* [Joint] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_joint = false;
// Radial clearance in mm, independent of body diameter
Clearance = 0.38; // [0.30:0.02:0.46]

/* [Resolution] */
// Surface resolution of the original shells and joints.
Quality = "Fine"; // [Draft,Normal,Fine,Extra_Fine]

/* [Hidden] */
Plate_turn = 13.5; // Pair test only
D = Diameter;
tip_mm = min(Tip_diameter,D);
if (Tip_diameter>D) echo("Last joint limited to body diameter (mm)",tip_mm);
cobra_sample = Layout=="Cobra" || Layout=="Raise";
folding = Species=="Cobra" || cobra_sample;
cobra = folding || Species=="ClassicCobra";
hood = folding ? Hood_width/100 : cobra ? Cobra_hood/100 : 0;
C = Clearance;
fn = Quality=="Extra_Fine"?128:Quality=="Fine"?64:Quality=="Normal"?48:32;
hn = Quality=="Extra_Fine"?200:Quality=="Fine"?128:Quality=="Normal"?96:64;
$fn = fn;
function dia(i) = D-(D-tip_mm)*pow(min(1,i/(N-extra_count-1)),Taper);
function pitch(i) = .48*(dia(i)+dia(i-1));
function length_to(i) = i<=0 ? 0 : pitch(i)+length_to(i-1);
function xyz(x,a) = [x*cos(a),x*sin(a),0];
function clip(x) = max(0,min(1,x));
function smooth(x) = let(u=clip(x)) u*u*(3-2*u);
function gauss(x) = exp(-x*x);
function sp(x,k) = sign(x)*pow(abs(x),k);
function mix(a,b,t) = a+(b-a)*t;
function unit_angle(i) = Layout=="Wave"?Wave_amount*min(1,(N-1)/16)*lookup((i-1)*16/(N-1),
    [[0,-8],[1,-19],[2,-23],[3,-7],[4,10],[5,26],[6,41],[7,32],[8,16],[9,-1],[10,-18],[11,-31],[12,-28],[13,-13],[14,2],[15,17],[16,31]]) : 0;
function pos(i) = i==0?[0,0,0]:pos(i-1)+xyz(pitch(i),unit_angle(i));
function full_length() = (folding?5.8+.943*Head_length:1.60*Head_length+.006)*D + length_to(N-1) + (.505+Tip_length)*tip_mm;
// Rings wind counterclockwise in the YZ plane. Triangulate curved strips
// explicitly so all faces stay planar at any setting.
function strip_faces(n,m,tip=undef,round_end=false) = concat(
        is_undef(tip)?[[for(j=[0:n-1]) j]]:[for(j=[0:n-1]) [m*n,j,(j+1)%n]],
        [for(i=[0:m-2],j=[0:n-1]) let(a=i*n+j,b=i*n+(j+1)%n)
            each [[a,a+n,b+n],[a,b+n,b]]],
        round_end ? [for(j=[1:n-2]) let(a=(m-1)*n) [a,a+j+1,a+j]]
                  : [[for(j=[n-1:-1:0]) (m-1)*n+j]]);
module loft(rings,tip=undef,round_end=false) {
    polyhedron(points=concat([for(r=rings) each r],is_undef(tip)?[]:[tip]),
        faces=strip_faces(len(rings[0]),len(rings),tip,round_end),convexity=8);
}

// Cross section of the soft outer shell, with a chord on the bed.
// Progress starts at the right foot and runs over the crown to the left.
function body_ring(x,w,h,foot=0.56) = [
    for(j=[0:fn]) let(a=-acos(foot)+(180+2*acos(foot))*j/fn)
    [x,w*cos(a),j==0||j==fn?0:h*(sin(a)+sqrt(1-foot*foot))/(1+sqrt(1-foot*foot))]];
function edge_ring(x,d,e) = body_ring(x,d*(.5-e),d*(.932-e),.56+.06*e);
// The material added at the rim stays outside the swept envelope of
// the previous link. Its most distant rear corner is at 0.617 diameters.
// The flat central face and the entire ball and socket remain unchanged.
function rim_gap(d) = max(.36+Segment_gap/100,.36+C/d);
function safe_radius(d) = .617 + .003 + C/d;
function front_ring(d,w,dx,fy=1) =
    [for(q=body_ring(0,w,.432+w,.56+.06*(.5-w)))
      let(r2=pow(fy*q[1],2)+pow(q[2]-.392,2),
          near=sqrt(max(0,pow(safe_radius(d),2)-r2)),
          u=clip((w-.345)/.155),
          curve=min(.505,max(rim_gap(d),near)),
          x=mix(.505+.009*u,curve,smooth(q[2]/.15)))
        d*[x+dx,q[1],q[2]]];
function front(d,fy=1) = let(k=fn/8)
    Segment_gap>=14.5 ?
        [for(j=[0:k]) let(t=90*j/k) edge_ring(d*(.505+.085*(1-cos(t))),d,.085*(1-sin(t)))] :
    concat(
        [edge_ring(.505*d,d,.155)],
        [for(j=[1:k]) front_ring(d,.345+.123*j/k,0,fy)],
        [for(j=[1:k]) let(t=90*j/k) front_ring(d,.468+.032*sin(t),.042*(1-cos(t)),fy)],
        [edge_ring(.59*d,d,0)]);
// Pull the flanks in to reserve lateral space for the lowest spines.
// The bearing, its opening and the stud are cut in original coordinates.
// Small joints keep the shell width needed around the socket.
function flank_factor(e) = Skin!="Scales" || !Scales || Coverage!="Full" || Scale_type=="Jade" ? 1 :
    1-.16*clip((e-11)/12);
// The soft raised marking fades into the original end rings. Only Z
// changes, leaving the bed contact, ball, socket and spiral width intact.
function dorsal_ring(i,x,w,d,e,p,u) = let(
    row=skin_row(i,x,d,e,p),c=row[0],r=row[1],
    h=min(Relief_height,.024*e)*pow(sin(180*u),1.25))
    [for(q=edge_ring(x,w,0))let(
        s=smooth((q[2]/w-.53)/.22),
        edge=abs(q[1]-c)-r,
        lift=rings || cobra?0:h*s*(.35*gauss(edge/(.064*w))+.65*smooth(-edge/(.11*w))))
        q+[0,0,lift]];
function shell_points(i) = let(a=dia(i-1),b=dia(i),p=pitch(i),
    start=.505*a,end=p+.36*b,fillet=.085,k=fn/8,rows=back_steps)
    [for(r=concat(
        front(a,flank_factor(b)),
        raised_back ?
        [for(j=[1:rows-1]) let(t=j/rows) dorsal_ring(i,mix(start+fillet*a,end-fillet*b,t),
            mix(a,b,t)*(1+.009*sin(180*t)),a,b,p,t)] :
        [for(j=[1:4]) let(t=j/5) edge_ring(mix(start+fillet*a,end-fillet*b,t),mix(a,b,t)*(1+.009*sin(180*t)),0)],
        [for(j=[0:k]) let(t=90*j/k,u=fillet*sin(t)) edge_ring(end-fillet*b+u*b,b,fillet*(1-cos(t)))]
    )) each r];
module shell(b) {
    scale([1,flank_factor(b),1])
        polyhedron(points=$shell_points,faces=shell_faces,convexity=8);
}
// A rigid print-in-place tip has one straight axis. The plate planner
// uses the very same sections as the exported part and the unfolded views.
function tip_size(t) = let(u=clip(t), cap=sqrt(max(0,1-pow(max(0,(u-.963)/.037),2))))
    (1-.887*pow(u,.99))*cap;
function tip_radius(d,t) = d*.50*tip_size(t)-
    Tip_grooves*(gauss((t-.366)/.022)+.78*gauss((t-.677)/.019));
function tip_section(d,t) = let(
    x=d*(.59+(Tip_length-.085)*t),radius=tip_radius(d,t))
    body_ring(x,radius,1.864*radius);
// Spend the longitudinal samples at the two grooves and the rounded tip.
// The same stations drive the print outline and the solid.
function tail_band(a,b,n) = let(k=max(2,round(n*fn/64)))
    [for(j=[1:k]) mix(a,b,j/k)];
function tail_stations()=Tip_grooves<=0 ? tail_band(0,.963,16) :
    concat(tail_band(0,.300,5),tail_band(.300,.344,5),
           tail_band(.344,.388,10),tail_band(.388,.432,5),
           tail_band(.432,.620,4),tail_band(.620,.658,5),
           tail_band(.658,.696,10),tail_band(.696,.734,5),
           tail_band(.734,.963,4));
function tip_rings(d) = let(k=fn/8) concat(
        front(d),
        [for(t=tail_stations()) tip_section(d,t)],
        [for(j=[1:k]) tip_section(d,.963+.037*sin(66*j/k))]
    );
module tail(d) {
    loft(need_plate?tail_sections:tip_rings(d),round_end=true);
}

// Revolved captive ball. The tapered foot starts on the bed.
// The underside of the connecting bar bridges between two printed islands.
// Use the same angular grid for each mating ball and socket. Base it
// on the larger radius, rounding up to a multiple of eight to keep the
// equator, foot and roof stations. Visible surfaces keep their full grid.
function bearing_steps(d) = let(r=.249*d+C,
    chord_error=fn>64?.005:fn==64?.011:.015)
    min(fn,max(32,8*ceil(180/acos(1-chord_error/r)/8)));
module stud(d) {
    steps=bearing_steps(d);
    r=.249*d; z=.392*d;
    rotate_extrude(convexity=4,$fn=steps)
        polygon(concat([[0,0],[.109*d,0]],
            [for(i=[0:steps*3/8]) let(t=-45+135*i/(steps*3/8))
                [max(0,r*cos(t)),z+r*sin(t)]]));
    w=.102*d; h=.12*d; f=.033*d;
    loft([for(x=[.11*d,.56*d])
        [for(v=[[w,-h+f],[w,h-f],[w-f,h],[-w+f,h],[-w,h-f],[-w,-h+f],[-w+f,-h],[w-f,-h]])
            [x,v[0],z+v[1]]]]);
}
// The lower opening provides extra room for the foot. The roof closes
// on a 45-degree slope. Clearance is an absolute offset in mm.
module pocket(d) {
    steps=bearing_steps(d);
    r=.249*d+C; z=.392*d;
    rotate_extrude(convexity=4,$fn=steps)
        polygon(concat([[0,-1],[.178*d+C,-1],[.178*d+C,0]],
            [for(i=[0:steps/4]) let(t=-35+80*i/(steps/4)) [r*cos(t),z+r*sin(t)]],
            [[0,z+sqrt(2)*r]]));
    // Keep the entire swept opening. Add a pitched roof above its
    // old flat ceiling so the slot closes inwards from both sides.
    // The limit protects the thin outer lip on the smaller sockets.
    cap=.847*d-.92;
    intersection(){
        loft([for(x=[0,.45*d]) let(w=.109*d+C+.365*x,h=.186*d+C,f=.047*d)
            [for(v=[[w,-h+f],[w,h-f],[w-f,h],[0,h+w-f],[-w+f,h],
                    [-w,h-f],[-w,-h+f],[-w+f,-h],[w-f,-h]])
                [x,v[0],z+v[1]]]]);
        translate([-d,-d,-d]) cube([2*d,2*d,d+cap]);
    }
}

// Head stations measured in body diameters from the nose.
// Distance, half width, crown height, width fraction at the belly.
face = [
    [0,.032,.222,.45],[.012,.094,.279,.46],[.045,.158,.325,.48],
    [.11,.205,.367,.49],[.225,.237,.409,.5],[.36,.274,.486,.52],
    [.52,.339,.609,.55],[.71,.411,.734,.56],[.91,.488,.838,.57],
    [1.12,.549,.912,.57],[1.35,.565,.962,.57],[1.55,.55,.972,.56],
    [1.72,.52,.953,.56],[1.85,.5,.932,.56],[1.875,.498,.93,.56],
    [1.918,.486,.916,.56],[1.946,.464,.89,.56],[1.96,.415,.847,.56]
];
function station(x,i=0) = i>=len(face)-2 || x<face[i+1][0]?i:station(x,i+1);
function slope(i,k) = let(a=face[max(0,i-1)],b=face[min(len(face)-1,i+1)]) (b[k]-a[k])/(b[0]-a[0]);
function hermite(x,i,k) = let(a=face[i],b=face[i+1],h=b[0]-a[0],t=(x-a[0])/h)
    mix(a[k],b[k],smooth(t))+t*(1-t)*h*((1-t)*slope(i,k)-t*slope(i+1,k));
function sculpt(x,a,w,h,bottom) = let(
    // Angles measured from the side towards the crown.
    s=a>90?180-a:a,
    ss=sin(s),cs=max(0,cos(s)),v=ss>=0?sp(ss,.92):ss,
    z=h*(v+bottom)/(1+bottom),
    brow=Brow*.063*gauss((x-.84)/.39)*gauss((s-39)/14),
    cheek=.034*gauss((x-1.05)/.40)*gauss((s+13)/20),
    nostril=Nostrils?.043*exp(-pow(norm([(x-.154)/.031,(s-21)/8.6]),4)):0,
    lipz=.109+.075*x+.011*sin(205*x),
    slit=Mouth?.019*gauss((z-lipz)/.011)*smooth((1.08-x)/.58):0,
    // Flare behind the eye, tapering back before the first moving link.
    // The lower edge is broad enough to grow from the bed.
    fan=.47*hood*smooth((x-.96)/.36)*smooth((1.78-x)/.41),
    wing=fan*(s<0?1-.12*pow(ss/bottom,2):pow(cs,3.6)),
    y=w*sp(cs,.93)+cs*(brow+cheek-nostril-slit)+wing,
    zz=z+max(ss,0)*(.48*brow-.84*nostril),
    jaw=.098*gauss(x/.23)*pow(max(0,1-z/.168),1.58),
    nose=.017*gauss(x/.21)*pow((z-.182)/.17,2))
    [x-1.60+(Head_length-1)*min(x-1.60,0)+jaw+nose,a>90?-y:y,zz];
// The eye is a continuous patch of the skin. Concentric sample rows follow
// the lid, while the smooth parts of the skull use longer strips.
// All surface coordinates below are in body diameters.
head_q = fn==32?.60:fn==48?.80:fn==64?1:1.55;
function count_h(n)=max(2,round(n*head_q));
function band_h(a,b,n)=[for(i=[0:count_h(n)-1])mix(a,b,i/count_h(n))];
hx0=.488;
hx1=1.028;
front_h=concat(band_h(0,.045,7),band_h(.045,.100,5),
    band_h(.100,.208,18),band_h(.208,hx0,14));
nx_h=count_h(26);
head_x=concat(front_h,band_h(hx0,hx1,26),band_h(hx1,1.28,10),
    band_h(1.28,1.85,17),[for(j=[0:count_h(10)])1.85+.11*sin(90*j/count_h(10))]);
ix_h=len(front_h);
ny_h=count_h(22);
ia_h=count_h(7)+count_h(8)+count_h(5);
ib_h=ia_h+ny_h;
half_h=ib_h+count_h(12);
row_h=half_h*2+1;
function side_angle(z,h,b)=let(v=max(-1,min(1,z*(1+b)/h-b)))
    asin(v>0?pow(v,1/.92):v);
function head_dims(x)=let(i=station(x))
    [hermite(x,i,1)*(1+(Cheek_width-1)*gauss((x-1.08)/.45)),
    hermite(x,i,2),sqrt(1-pow(hermite(x,i,3),2))];
function cheek_bound(x,top)=.454+(top?.186:-.181)+(top?.32:.27)*(x-.758);
function skin_half(x)=let(d=head_dims(x),w=d[0],h=d[1],b=d[2],
    t=smooth((x-.27)/.218)*smooth((1.32-x)/.292),
    lip=.109+.075*x+.011*sin(205*x),
    a=side_angle(lip-.026,h,b),c=side_angle(lip+.026,h,b),
    low=max(c+1.6,mix(max(c+2,1),side_angle(cheek_bound(x,false),h,b),t)),
    high=mix(48,side_angle(cheek_bound(x,true),h,b),t),
    aa=concat(band_h(-asin(b),a,7),band_h(a,c,8),band_h(c,low,5),
        band_h(low,high,22),band_h(high,90,12),[90]))
    [for(j=[0:half_h])let(p=sculpt(x,aa[j],w,h,b))
        [p[0],j==half_h?0:p[1],j==0?0:p[2]]];
function skull_ring(x)=let(half=skin_half(x))
    concat(half,[for(j=[half_h-1:-1:0]) [half[j][0],-half[j][1],half[j][2]]]);
function skull_rings()=[for(x=head_x)skull_ring(x)];
function patch_edge()=concat(
    [for(i=[0:nx_h-1])[ix_h+i,ia_h]],
    [for(j=[0:ny_h-1])[ix_h+nx_h,ia_h+j]],
    [for(i=[nx_h:-1:1])[ix_h+i,ib_h]],
    [for(j=[ny_h:-1:1])[ix_h,ia_h+j]]);
function ellipse_pos(x,z)=[(x-.758)/.188,(z-.454-.535*(x-.758))/.120];
function patch_uv(id)=let(x=head_x[id[0]],d=head_dims(x),
    a=mix(side_angle(cheek_bound(x,false),d[1],d[2]),
          side_angle(cheek_bound(x,true),d[1],d[2]),(id[1]-ia_h)/ny_h),
    z=d[1]*(d[2]+(a<0?sin(a):sp(sin(a),.92)))/(1+d[2]))
    ellipse_pos(x,z);
// Rounded transition at the socket, shallow convex cornea. Keep lid depth
// independent of the pigment masks so that eye-only export remains possible.
function orbital_point(uv)=let(
    x=.758+.188*uv[0],z=.454+.535*(x-.758)+.120*uv[1],
    d=head_dims(x),a=side_angle(z,d[1],d[2]),p=sculpt(x,a,d[0],d[1],d[2]),
    r=norm(ellipse_pos(p[0]/Head_length+1.6,p[2])),
    // Keep the coloured aperture in place. A broader trough and a gentle
    // shoulder return to the original cheek before the shared boundary.
    fade=smooth((1.39-norm(uv))/.32),
    dip=Eye_depth*(.034*gauss((r-.938)/.265)+.031*gauss(r/1.13)
        -.041*gauss(r/.67))*fade,
    roll=.002*gauss((r-1.265)/.15)*fade)
    [p[0],p[1]+cos(a)*(roll-dip),p[2]];
function mirror_pt(p,s)=[p[0],s*p[1],p[2]];
function orient_h(f,s)=s>0?f:[f[2],f[1],f[0]];
// Skip the two windows. Their perimeter vertices are shared by the patches.
function open_cell(i,j)=let(k=min(j,row_h-2-j))
    i>=ix_h&&i<ix_h+nx_h&&k>=ia_h&&k<ib_h;
function in_window(i)=i>ix_h && i<ix_h+nx_h;
function mesh_table(rs)=let(
    m=len(rs), n=row_h,
    edge=patch_edge(), l=len(edge),
    rays=[for(q=edge)patch_uv(q)],
    // Concentrate rows near the lip of the socket. Short steps at the
    // crease and longer ones on the shallow cornea and outer cheek.
    samples=concat(band_h(.058,.54,7),band_h(.54,.86,7),
                   band_h(.86,1.116,9),band_h(1.116,1.35,7)),
    extra=count_h(5),
    nr=len(samples)+extra,
    patch=concat([orbital_point([0,0])],
        [for(k=[0:nr-1],v=rays)let(r=k<len(samples)?samples[k]:
        mix(1.35,norm(v),(k-len(samples))/extra))
            orbital_point(v*r/norm(v))]),
    skip=ny_h-1,
    tip=m*n-2*skip*(nx_h-1),
    index=[for(i=[0:m-1])let(t=i*n-2*skip*max(0,min(i-ix_h-1,nx_h-1)),active=in_window(i))
        [for(j=[0:n-1]) t+j-(active?skip*((j>=ib_h?1:0)+(j>=n-1-ia_h?1:0)):0)]],
    pts=concat([for(i=[0:m-1])each (!in_window(i)?rs[i]:
        [for(j=[0:n-1])let(k=min(j,n-1-j)) if(k<=ia_h || k>=ib_h) rs[i][j]])],[[-1.60*Head_length-.006,0,.148]],
        [for(s=[1,-1],p=patch)mirror_pt(p,s)]),
    skin=concat([for(j=[0:n-1])[tip,j,(j+1)%n]],
        [for(i=[0:m-2],j=[0:n-1]) if(!open_cell(i,j))
            let(k=(j+1)%n,a=index[i][j],b=index[i][k],c=index[i+1][j],d=index[i+1][k])
            each [[a,c,d],[a,d,b]]],
        [[for(j=[n-1:-1:0])tip-n+j]]),
    lids=[for(s=[1,-1])let(base=tip+1+(s==1?0:len(patch)),
        rim=[for(q=edge)index[q[0]][s==1?q[1]:n-1-q[1]]])
        for(k=[0:nr],j=[0:l-1])let(o=(j+1)%l,
        a=base+1+(k-1)*l+j,b=base+1+(k-1)*l+o,
        u=k<nr?a+l:rim[j],v=k<nr?b+l:rim[o])
        each (k==0?[orient_h([base,u,v],s)]:
          [orient_h([a,u,v],s),orient_h([a,v,b],s)])]
) [pts,concat(skin,lids)];
// One evaluated surface for the socket and all pigment operations.
cached_rings=folding?undef:skull_rings();
cached_skull=folding?undef:mesh_table(cached_rings);
module skull(){
    scale(D)polyhedron(points=cached_skull[0],faces=cached_skull[1],convexity=14);
}
module solid_link(i) {
    if(i==0) difference() { skull(); pocket(D); }
    else {
        a=dia(i-1);
        stud(a);
        if(i==N) tail(a);
        else difference() {
            shell(dia(i));
            translate([pitch(i),0,0]) pocket(dia(i));
        }
    }
}
$bad_fit = false;
// The scale layout lives on the developed surface of each link.
// A record contains the color, centre (x, angle), half length and half angle.
// The pattern and the pigments are independent. Named palettes are approximations for four filaments.
function colours(p) =
    p=="Corn"        ? ["#DD833B","#FFE3AF","#AC3022","#321E1A"] :
    p=="Adder"       ? ["#AAA398","#E5D8BD","#28252B","#151619"] :
    p=="Garter"      ? ["#38452E","#D7CD90","#F4C84C","#181E1B"] :
    p=="Diamondback" ? ["#A5835C","#F6E2B1","#67412B","#2B201B"] :
    p=="Scarlet"     ? ["#C82519","#FFE3A0","#FFBF28","#191518"] :
    p=="Cobra"       ? ["#805232","#FFE5AF","#DB963B","#241A19"] :
    p=="California"  ? ["#282126","#E2D6AF","#FFF1C8","#100F14"] :
    [Body_color,Scale_color,Marking_color,Detail_color];
palette = colours(Palette=="Auto"?(cobra?"Cobra":Species):Palette);
scaled = Skin=="Scales";
manual_tiles = scaled && !cobra && Species=="Manual" &&
    (Pattern=="Diamonds" || Pattern=="Bands" || Pattern=="Plain");
motif = cobra?"Cobra":Species=="Corn"?"Saddles":Species=="Adder"?"Zigzag":
    Species=="Scarlet"?"Rings":Species=="California"?"King":
    Species=="Diamondback"?"Diamonds":Species=="Garter"?"Garter":
    !scaled?Skin:Pattern=="Diamondback"?"Diamonds":Pattern;
rings = motif=="Rings" || motif=="King";
// Only the positions change between links. Reuse connectivity across
// the chain and compute the vertices once per link for all colour cuts.
raised_back = Skin!="Scales" && Relief_height>0 && !rings && !cobra;
back_steps = raised_back ? (fn>64?24:12) : 5;
shell_rows = (Segment_gap>=14.5?fn/8+1:fn/4+2) + back_steps + fn/8;
shell_faces = strip_faces(fn+1,shell_rows);
function slot(name) = name=="Body"?0:name=="Scales"?1:
    name=="Markings"?2:name=="Details"?3:-1;
iris_slot = Eye_source=="Custom"?4:slot(Eye_source);
white_slot = Sclera_source=="Auto"?1:
    Sclera_source=="Custom"?5:slot(Sclera_source);
channel = Color_part=="Eyes"?4:Color_part=="Sclera"?5:slot(Color_part);
iris_ink = iris_slot==4?Eye_color:palette[iris_slot];
white_ink = white_slot==5?Sclera_color:palette[white_slot];
function ink(k) = $bad_fit ? "#EB5334" : !Use_colors?"#E8D4BB":
    k==4?iris_ink:k==5?white_ink:palette[k];
function selected(k) = channel<0 || channel==k;
inks = concat(palette,[iris_ink,white_ink]);
if(Use_colors && channel<0 && len([for(i=[0:5])
    if(len([for(j=[0:5]) if(j<i && inks[i]==inks[j]) j])==0)i])>4)
    echo("More than four colours. Choose palette slots for the eyes to print with four filaments.");
function density(d) = max(2,min(6,round(d/(Scale_size=="Large"?7.6:Scale_size=="Small"?4.65:5.82))));
function pigment(i,r,count,j) = let(
    t=(i-1)+(r+.5)/count,
    band=abs((t+1.5)%4-2),
    lateral=abs(j)/count,
    diamond=band/1.26+lateral/.83)
    Pattern=="Plain" ? 1 :
    Pattern=="Bands" ? (band<.36?2:band<.67?3:1) :
    diamond<.62 ? 2 : diamond<1.09 ? 3 :
    (lateral>=.74 && band>1.49 ? 2 : 1);
function body_tiles(i,a,b,p) = let(
    n=density(b),dx=(p+.206*b-.587*a)/(n+1),da=67/(n+1))
    [for(r=[0:n-1],j=[-n:n]) if((r+j)%2==0)
        [pigment(i,r,n,j),.587*a+(r+1)*dx,j*da,dx,da]];
// The small crown plates stop behind the eyes. Angles are measured
// from the centre of the back towards the sides, on both flanks.
function crown_tiles() = [for(r=[0:4],j=[-4:4])
    if((r+j)%2==0 && abs(j)<=min(4,r+1))
        [j==0 && r==0 ? 2 : abs(j)==1 && r==1 ? 3 : 1,
         .80+.202*r,12*j,.202,12]];
// Parameter t positions the scales on the straight tail. Leave the two
// decorative grooves and the fine terminal point free of raised details.
function tail_tiles() = [for(r=[0:4],j=[-2:2])
    if((r+j)%2==0 && (r<3 || abs(j)<=1))
    [r==0 && j==0 ? 2 : r==1 ? 3 : 1,[.067,.169,.269,.456,.571][r],
        j*18,r<3?.099:.102,18]];
function tiles(i) = !Scales?[] :
    i==0 ? (Head_scales && !cobra?crown_tiles():[]) :
    i==N ? (Tail_scales?tail_tiles():[]) :
    Scale_type=="Jade"?body_tiles(i,dia(i-1),dia(i),pitch(i)):
    Coverage=="Full"?dense_tiles(i,dia(i-1),dia(i),pitch(i)):
    spike_tiles(i,dia(i-1),dia(i),pitch(i));

// Rounded leading edge and a pointed trailing end. The outline stays
// clear of its neighbours even in the staggered rows.
scute = [[1.14,0],[.81,.25],[.47,.50],[.17,.75],[-.016,.93],[-.092,.894],
         [-.23,.75],[-.47,.50],[-.64,.25],[-.704,0],[-.64,-.25],[-.47,-.50],
         [-.23,-.75],[-.092,-.894],[-.016,-.93],[.17,-.75],[.47,-.50],[.81,-.25]];
function crown_point(x,a)=let(k=station(x),w=hermite(x,k,1)*(1+(Cheek_width-1)*gauss((x-1.08)/.45)),
    h=hermite(x,k,2),bt=sqrt(1-pow(hermite(x,k,3),2)))
    D*sculpt(x,90-a,w,h,bt);
function tile_point(i,x,a,lift,d,e,p) = let(
    u=clip((x-.59*d)/max(.01,p+.275*e-.59*d)),
    w=i==N ? tip_radius(d,x) : .5*mix(d,e,u)*(1+.009*sin(180*u)),
    ax=i==N ? d*(.59+(Tip_length-.085)*x) : x,
    base=i==0 ? crown_point(x,a) :
        [ax,w*sin(a),1.864*w*(cos(a)+sqrt(1-.56*.56))/(1+sqrt(1-.56*.56))])
    base+lift*[0,sin(a),cos(a)];
function scale_vertices(i,z,d,e,p) = let(
    // Give flat scales room beside a raised diagonal neighbour on
    // compact grids. Keep the centre and depth unchanged.
    inset=Scale_type!="Jade" && Coverage=="Back" && i>0 && i<N &&
          (e<25 || abs(z[4]-66/4)>.01) ? .82 : 1,
    h=min(Scale_height,d*(i==N?.032:.025)),
    depth=min(.72,d*(i==N?.041:.054)),
    // The base is embedded. The outer rim rounds into the skin.
    levels=fn<=48 ? [[.89,-depth],[.94,.11*h],[.76,.61*h],[.42,.90*h]] :
        [[.89,-depth],[.94,.11*h],[.84,.49*h],[.625,.78*h],[.33,.945*h]])
    concat([for(l=levels,v=scute)
        tile_point(i,z[1]+inset*l[0]*z[3]*v[0],z[2]+inset*l[0]*z[4]*v[1],l[1],d,e,p)],
        [for(y=[-depth,h]) tile_point(i,z[1],z[2],y,d,e,p)]);
// OpenSCAD orders an exterior face clockwise as seen from outside.
scale_rows=fn<=48?4:5;
function scale_faces(k,rows=4)=concat(
    [for(j=[0:k-1]) each [[rows*k,j,(j+1)%k],[rows*k+1,(rows-1)*k+(j+1)%k,(rows-1)*k+j]]],
    [for(l=[0:rows-2],j=[0:k-1]) let(a=l*k+j,b=l*k+(j+1)%k)
         each [[a,a+k,b+k],[a,b+k,b]]]);
tile_faces = scale_faces(len(scute),scale_rows);
// Alternate profiles use a coarser staggered lattice. Each high tile
// grows from the upper shell only, well behind the ball and clear of
// the socket opening. The taper limits both width and height.
function spike_tiles(i,a,b,p) = let(
    n=max(2,min(4,round(b/(Scale_size=="Small"?6.9:Scale_size=="Large"?11.2:8.8)))),
    dx=(p+.167*b-.60*a)/(n+1),da=66/(n+1))
    [for(r=[0:n-1],j=[-n:n]) if((r+j)%2==0)
        [pigment(i,r,n,j),.60*a+(r+1)*dx,j*da,dx,da]];
// Full-body mode. Alternate half rows all the way down the flanks.
// Leave the lower skin, socket rim, joint gap and sole untouched.
function dense_tiles(i,a,b,p) = let(
    n=max(2,min(6,round(b/(Scale_size=="Small"?4.65:Scale_size=="Large"?7.3:5.6)))),
    m=n+1,dx=(p+.258*b-.59*a)/(n+1),da=(70+24*clip((b-11)/12))/m)
    [for(r=[0:n-1],j=[-m:m]) if((r+j)%2==0)
        [pigment(i,r,n,j),.59*a+(r+1)*dx,j*da,dx,da]];
function high_tile(i,z) = Scale_type!="Jade" && (Coverage=="Full" || (i>0 && i<N &&
    (Coverage=="Wrap" || abs(z[2])< (Coverage=="Back"?30:.01))));
function profile() = Scale_type=="Crystal" ?
    [[.935,0],[.52,.46],[0,.88],[-.52,.46],[-.935,0],[-.52,-.46],[0,-.88],[.52,-.46]] :
    Scale_type=="Blade" ?
    [[.97,0],[.61,.28],[0,.43],[-.61,.28],[-.97,0],[-.61,-.28],[0,-.43],[.61,-.28]] :
    [[.9,0],[.465,.462],[0,.86],[-.465,.462],[-.9,0],[-.465,-.462],[0,-.86],[.465,-.462]];
function spine_vertices(i,z,d,e,p) = let(
    crystal=Scale_type=="Crystal",blade=Scale_type=="Blade",
    dense=Coverage=="Full",head=i==0,tail=i==N,
    a=z[2],xc=z[1],side=abs(a)/60,
    dx=z[3]*Spine_length/100*(head && crystal?.965:1),da=z[4]*Spine_width/100,
    flank=dense && !head && !tail,
    factor=flank?flank_factor(e):1,
    ref=tile_point(i,xc,a,0,d,e,p),
    root=[ref[0],ref[1]*factor,ref[2]],
    // Crown and tail coordinates are normalized, body stations are in mm.
    cell=z[3]*(head?D:tail?d*(Tip_length-.085):1),
    local_d=head?D:tail?2*tip_radius(d,xc):e,
    fade=head?.30+.52*clip((xc-.8)/.8):tail?.83:1,
    ht=min(Spine_height,local_d*(dense?.43:.34))*fade*
       (1-(flank?.32:dense?.39:.46)*side)*(crystal?.86+.14*cos(137*i+xc*59+abs(a)*7):1),
    depth=min(.78,local_d*.051),
    sweep=Spine_lean/100*min(ht*(blade?.45:crystal?.085:.30),
        dense?cell*(head||tail?.34:.70):min(.86*z[3],p+.177*e-xc)),
    endfrac=Tip_percent>0?Tip_percent/100:min(.29,max(.09,.36/max(.1,cell*Spine_length/100))),
    // Tips grow upwards on the steep flanks and stay inside the coil.
    flare=sign(a)*(dense?(head||tail?0:max(0,min((.493-.080*endfrac)*e-abs(root[1]),ht*.65*sin(abs(a)*1.13)))):
        max(0,min(.48*e-abs(root[1]),ht*.47*sin(abs(a)*1.45)))),
    rim=profile(),
    levels=[[.94,-depth*(flank?cos(min(abs(a),85)):1),0],[1,.10,0],
            [crystal?.76:blade?.69:.58,ht*(crystal?.60:blade?.48:.40),crystal?.57:blade?.57:.48],
            [endfrac,ht,1]])
    concat([for(l=levels,v=rim)
        let(base=tile_point(i,xc+dx*v[0]*l[0],a+da*v[1]*l[0],0,d,e,p),
            shift=l[2])
        [base[0]+sweep*shift,base[1]*factor+flare*shift-(flank && l[1]<0 ? depth*sin(a):0),mix(base[2],root[2],shift)+l[1]]],
        [root-(flank?[0,depth*sin(a),depth*cos(min(abs(a),85))]:[0,0,depth]),root+[sweep,flare,ht]]);
spine_faces=scale_faces(8);
module relief_mesh(i,subset,d,e,p,high) {
    stride=high?34:scale_rows*len(scute)+2;
    fs=high?spine_faces:tile_faces;
    if(len(subset)>0) polyhedron(
        points=[for(z=subset) each (high?spine_vertices(i,z,d,e,p):scale_vertices(i,z,d,e,p))],
        faces=[for(j=[0:len(subset)-1],f=fs) f+[j,j,j]*stride],
        convexity=10);
}
module plates(i,all_tiles,k=-1) {
    d=i==0?D:dia(i-1); e=dia(i); p=i>0?pitch(i):0;
    for(high=[false,true])
        relief_mesh(i,[for(z=all_tiles) if((k<0 || z[0]==k) && high_tile(i,z)==high)z],d,e,p,high);
}
// Through-eye inlays follow the actual modeled eyelids, including
// the slope of the eye socket. The silhouette stays unchanged.
module eye_mask(r) {
    scale(D) translate([-.842*Head_length,0,.454])
        multmatrix([[Head_length,0,0,0],[0,1,0,0],[.535,0,1,0],[0,0,0,1]])
        scale([r[0],1,r[1]]) rotate([90,0,0]) cylinder(r=1,h=2,center=true,$fn=max(48,round(96*head_q)));
}
// The sclera fills both sides inside the dark eyelid. The iris extends
// to the lids, with the narrower vertical pupil cut into its centre.
module eye_region(part) {
    e=seam/D;
    outer=[.188,.120];
    opening=[.153,.095];
    iris=[.054,.120];
    pupil=[.027,.073];
    intersection(){
        skull();
        if(part==5) difference(){
            eye_mask(opening+[e,e]);
            eye_mask(iris);
        }
        else if(part==4) difference(){
            intersection(){eye_mask(opening+[e,e]);eye_mask(iris+[e,e]);}
            eye_mask(pupil-[e,e]);
        }
        else union(){
            difference(){eye_mask(outer);eye_mask(opening);}
            eye_mask(pupil);
        }
    }
}


module base_link(i,fast=false) {
    if(fast && i>0 && i<N) {
        a=dia(i-1); b=dia(i); p=pitch(i);
        start=a*(.36+Segment_gap/100);
        scale([1,flank_factor(b),1]) loft([edge_ring(start,a,.052),edge_ring(.59*a,a,0),
            edge_ring(p+.275*b,b,0),edge_ring(p+.36*b,b,.085)]);
        translate([.15*a,-.102*a,.272*a]) cube([.41*a,.204*a,.24*a]);
    } else solid_link(i);
}
// The longitudinal coordinate is shared by adjacent links. The colour
// boundaries are solids through the sections, independent of the relief.
// The belly and eye stripe continue around the jaw, taper and tip.
function skin_row(i,x,d,e,p) = let(
    head=i==0, tail=i==N,
    u=(x-.395*d)/max(.01,p+.395*(e-d)),
    t=head?x/D-.395:tail?i-1+(x/d-.395)/.96:i-1+u,
    r=head?D:tail?d*max(.15,tip_size((x/d-.59)/(Tip_length-.085))):mix(d,e,clip(u)),
    phase=360*(t+.15)/Repeat_links,
    wave=.5+.5*cos(phase),
    zig=asin(sin(phase))/90,
    wide=motif=="Saddles"?.115+.417*pow(wave,1.5):
         motif=="Diamonds"?.034+.328*(1-abs(zig)):
         motif=="Zigzag"?.146:motif=="Garter"?.063:.098,
    shift=motif=="Zigzag"?.326*zig:motif=="Saddles"?.024*sin(phase*2):0,
    fade=head?smooth((x/D+.62)/.67):1,
    size=wide*Pattern_width/100,
    w=head?mix(.041,size,fade):size,
    border=max(.63,r*.053),
    belly=head?.125+.087*smooth((x/D+1.23)/.99)+.167*gauss((x/D+.765)/.32):
             .213+.022*cos(phase+64),
    line=head?.012+.046*smooth((x/D+1.405)/.48)+.09*gauss((x/D+.73)/.30):.058,
    // Keep the lip above the densely triangulated nose tip, then blend
    // back to the cheek contour before the eye. Do not cut the nose fan.
    snout=head?smooth((-x/(D*Head_length)-1.12)/.33):0,
    lip=mix(belly,.20,snout),
    rim=mix(line,.07,snout))
    [r*shift*fade,r*w,border,r*lip,r*(lip+rim)];

// Horizontal bands and vertical markings span the full solid. Their
// common cutting faces give matching edges on all four colour exports.
// Two pale eye spots linked by a bowed line across the upper hood.
// Only the outside of the hood is marked, leaving the chin clear.
module spectacles(light,pad) {
    w=.263+.175*hood;
    extra=pad/D;
    radius=(light?.151:.192)+extra;
    half=(light?.035:.067)+extra;
    scale([D*Head_length,D,D]) translate([0,0,.435])
        linear_extrude(height=1.1,convexity=10)
        difference(){
            union(){
                for(side=[-1,1]) translate([-.26,side*w]) circle(r=radius,$fn=56);
                polygon([for(d=[1,-1],j=[0:32]) let(u=d*(j/16-1))
                    [-.26+.154*(1-u*u)+d*half,w*u]]);
            }
            if(light)for(side=[-1,1]) translate([-.26,side*w]) circle(r=.087-extra,$fn=48);
        }
}
// Narrow amber crossbars on an umber body. The belly and dark edging
// use the same pigment boundaries as the other continuous patterns.
module cobra_bars(i,k,pad) {
    d=dia(i-1); e=dia(i);
    stride=i==N?.96*d:pitch(i)+.395*(e-d);
    j=floor((i-1)/Repeat_links);
    span=(.086*Pattern_width/100+(k==2?.057:0))*d+pad;
    for(q=[j-1:j+2]) let(t=(q+.205)*Repeat_links-(i-1))
        if(t> -1.5 && t<4) translate([.395*d+t*stride,0,-d])
            linear_extrude(height=3*d,convexity=6)
                polygon([for(side=[1,-1],a=[0:16]) let(y=side*(a/8-1))
                    [side*span-.16*d*cos(180*y),d*y]]);
}
module skin_mask(i,k,pad=0) {
    if(cobra && k>=2) {
        if(i==0) spectacles(k==3,pad);
        else cobra_bars(i,k,pad);
    } else regular_mask(i,k,pad);
}
module regular_mask(i,k,pad=0) {
    d=i==0?D:dia(i-1); e=dia(i); p=i>0?pitch(i):0;
    lo=i==0?(k<2?-2.02*D:(k==2?-.58:k==4?-.55:-.52)*D):-.37*d;
    hi=i==0?.58*D:i==N?(Tip_length+.78)*d:p+.54*e;
    steps=i==0?42:i==N?46:20;
    // The two flanks meet the same horizontal stripe at opposite sides.
    if(motif=="Garter" && k>=2 && i>0)
        loft([for(j=[0:steps])let(
            x=mix(lo,hi,j/steps),u=clip((x-.395*d)/max(.01,p+.395*(e-d))),
            r=i==N?d*max(.15,tip_size((x/d-.59)/(Tip_length-.085))):mix(d,e,u),
            a=r*.49,b=pad+r*.058*Pattern_width/100+(k==2?.034*r:0))
            [[x,-d,a-b],[x,d,a-b],[x,d,a+b],[x,-d,a+b]]]);
    loft([for(j=[0:steps])let(
        x=mix(lo,hi,j/steps)-(j==0 && k>=2 ? pad : 0),v=skin_row(i,x,d,e,p),
        half=v[1]+pad+(k==2?(motif=="Diamonds"?1.8:1)*v[2]:k==4?.85*v[2]:0),y=v[0],
        a=k<2?-2*d:y-half,b=k<2?2*d:y+half,
        z=k<2?v[3+k]+pad:1.62*d,low=k<2?-d:-.57*d)
        [[x,a,low],[x,b,low],[x,b,z],[x,a,z]]]);
}
// A pair of flank markings midway between neighbouring saddles. Each
// centre is evaluated in the same coordinates on both sides of a seam.
function spot_phase(i) = let(step=Repeat_links,t=i-1+.5)
    (round((t+.15)/step-.5)+.5)*step-.15-(i-1);
function spotted(i) = Side_spots && motif=="Saddles" && i>0 && i<N &&
    spot_phase(i)>-.49 && spot_phase(i)<1.49;
module ocellus(i,inner,pad=0) {
    d=dia(i-1); e=dia(i); u=spot_phase(i);
    x=.395*d+u*(pitch(i)+.395*(e-d));
    s=mix(d,e,clip(u));
    r=(inner?.60:1)+pad/s;
    for(side=[-1,1])loft([for(j=[0:24]) let(
        a=-88+176*j/24,t=sin(a),
        xx=x+.324*s*r*t,
        z=s*(.512+.052*r*t+.023*cos(165*t)),
        h=s*r*.137*pow(cos(a),1.37),
        y0=side>0?.322*s-pad:-.68*s-pad,y1=side>0?.68*s+pad:-.322*s+pad)
        [[xx,y0,z-h],[xx,y1,z-h],[xx,y1,z+h],[xx,y0,z+h]]]);
}
// Build the outline and eye rim in a single cut. Adjacent dark areas
// must share a volume instead of leaving coincident internal shells.
// Merge pigment seams only in the combined render. Individual channels
// keep the exact mating faces, with no gaps or changed joint clearances.
seam = !$preview && channel<0 ? .012 : 0;
// A scale takes the pigment at its root. The curved bar continues on
// the core, without cutting slivers off the tips of individual spines.
function cobra_tile(i,z) = let(
    d=dia(i-1),e=dia(i),p=pitch(i),
    stride=i==N?.96*d:p+.395*(e-d),
    pt=tile_point(i,z[1],z[2],0,d,e,p),
    y=pt[1]*(i==N?1:flank_factor(e))/d,
    u=(i-1+(pt[0]-.395*d+.16*d*cos(180*y))/stride)/Repeat_links-.205,
    gap=abs(u-round(u))*Repeat_links*stride/d,
    span=.086*Pattern_width/100)
    gap<span?2:gap<span+.057?3:0;
module skin_cut(i,k,fast) {
    whole_scales=cobra && scaled && i>0;
    if(whole_scales) plates(i,[for(z=$link_tiles) if(cobra_tile(i,z)==k) z]);
    intersection(){
        difference(){
            if(whole_scales) band_core(i,fast);
            else surface_link(i,fast);
            if(i==0)eye_mask([.188,.120]-[1,1]*seam/D);
            if(k==0 || k==2)skin_mask(i,1,-seam);
            if(k==0)skin_mask(i,2,-seam);
            if(spotted(i) && (k==0 || k==2))ocellus(i,false,-seam);
        }
        if(k==1)union(){
            skin_mask(i,0,seam);
            if(spotted(i))ocellus(i,true,seam);
            if(motif=="Diamonds") diamond_edge(i,seam);
            if(cobra && i==0) spectacles(true,seam);
        }
        if(k==2)skin_mask(i,3,seam);
        if(k==3)difference(){
            union(){
                difference(){
                    union(){
                        skin_mask(i,1);
                        difference(){skin_mask(i,motif=="Diamonds"?4:2);skin_mask(i,3);}
                    }
                    skin_mask(i,0);
                }
                if(spotted(i))ocellus(i,false);
            }
            if(spotted(i))ocellus(i,true);
        }
    }
}
// Cream piping outside the dark rim of the diamonds.
module diamond_edge(i,pad=0) {
    difference() {
        skin_mask(i,2,pad);
        skin_mask(i,4,-pad);
        skin_mask(i,1,-pad);
    }
}
// Band centres are measured in link pitches, including the tapered tip.
module band_mask(i,outer,pad=0) {
    d=dia(i-1); e=dia(i);
    stride=i==N?.96*d:pitch(i)+.395*(e-d);
    w=(motif=="King"?.127:.092)*Pattern_width/100+(outer && motif=="Rings"?.105:0);
    j=floor((i-1)/Repeat_links);
    for(q=[j-1:j+2]) let(t=(q+.51)*Repeat_links-(i-1),h=w*Repeat_links+pad/stride)
        if(t+h> -1.5 && t-h<4)
            translate([.395*d+(t-h)*stride,-2*d,-d]) cube([2*h*stride,4*d,3*d]);
}
module surface_link(i,fast) {
    union(){
        base_link(i,fast);
        if(scaled) plates(i,$link_tiles);
    }
}
// Keep each raised scale in a single filament. Cutting through a narrow
// fin at the edge of a ring can otherwise leave tiny fragments.
function band_slot(i,z) = let(d=dia(i-1),e=dia(i),
    step=i==N?.96*d:pitch(i)+.395*(e-d),
    x=i==N?d*(.59+(Tip_length-.085)*z[1]):z[1],
    t=((i-1)+(x-.395*d)/step)/Repeat_links-.51,
    r=abs(t-round(t)), w=(motif=="King"?.127:.092)*Pattern_width/100)
    r<w?2:motif=="Rings" && r<w+.105?3:0;
module band_core(i,fast) {
    difference() {
        base_link(i,fast);
        if(scaled && seam==0) plates(i,$link_tiles);
    }
}
module band_part(i,k,fast) {
    if(scaled) plates(i,[for(z=$link_tiles) if(band_slot(i,z)==k) z]);
    if(k==0) difference(){band_core(i,fast);band_mask(i,true,-seam);}
    if(k==2) intersection(){band_core(i,fast);band_mask(i,false,seam);}
    if(k==3 && motif=="Rings") intersection(){
        band_core(i,fast);
        difference(){band_mask(i,true);band_mask(i,false);}
    }
}
// Original tile patterns keep the solid-colour core and inset scale roots.
module tile_part(i,k,fast) {
    ts=$link_tiles;
    if(k==0) difference(){
        base_link(i,fast);
        if(seam==0) plates(i,ts);
        if(i==0)eye_mask([.188,.120]-[1,1]*seam/D);
    }
    else {
        plates(i,ts,k);
    }
}
module pigment_part(i,k,fast) {
    if(k<4) {
        if(manual_tiles) tile_part(i,k,fast);
        else if(rings && i>0) band_part(i,k,fast);
        else if(!(cobra && i==0 && k==2)) skin_cut(i,k,fast);
    }
    if(i==0) {
        if(k==3) eye_region(3);
        if(k==iris_slot || channel==4) eye_region(4);
        if(k==white_slot || channel==5) eye_region(5);
    }
}
// Folding cobra. Cross sections use body diameters as units.
// Each row gives the height, centre X, depth radius and half span.
rise=[
 [0,-.965,.552,.438],[.09,-.961,.612,.506],[.26,-.945,.649,.567],
 [.49,-.899,.622,.565],[.72,-.814,.526,.521],[1.04,-.754,.417,.455],
 [1.32,-.777,.377,.433],[1.65,-.88,.354,.489],[2.01,-1.013,.33,.655],
 [2.41,-1.102,.314,.908],[2.85,-1.119,.32,1.128],[3.17,-1.073,.328,1.196],
 [3.47,-.999,.337,1.153],[3.72,-.963,.361,1.025],
 [3.89,-.981,.409,.855],[3.995,-1.061,.495,.671],
 [4.065,-1.191,.611,.518],[4.14,-1.247,.681,.438],
 [4.23,-1.277,.721,.411],[4.315,-1.283,.709,.403],
 [4.411,-1.265,.643,.376],[4.512,-1.235,.518,.318],
 [4.577,-1.214,.344,.234],[4.61,-1.215,.185,.134],
 [4.623,-1.22,.067,.054],[4.625,-1.22,.022,.018]];
function neckrow(z,i=0)=i>=len(rise)-2||z<rise[i+1][0]?i:neckrow(z,i+1);
function ns(i,k)=let(a=rise[max(i-1,0)],b=rise[i],c=rise[min(i+1,len(rise)-1)],
   p=(b[k]-a[k])/max(.001,b[0]-a[0]),q=(c[k]-b[k])/max(.001,c[0]-b[0]))
   p*q<=0?0:2*p*q/(p+q);
function nc(z,k)=let(i=neckrow(z),a=rise[i],b=rise[i+1],h=b[0]-a[0],t=(z-a[0])/h)
   mix(a[k],b[k],smooth(t))+t*(1-t)*h*((1-t)*ns(i,k)-t*ns(i+1,k));
function spread(z)=smooth((z-1.42)/.92)*smooth((4.25-z)/.51);
function collar(z)=nc(z,3)*(1+(hood-1)*spread(z));
// Staggered rows of pointed shields. The arc of each free edge overlaps
// the crest of the next row without separate solids or undercut tips.
function shield_relief(z,a,y,g)=let(
  row=asin(sin(a))/9, j=round(row), q=abs(row-j),
  phase=z/.186+.5*(abs(j)%2)+.113*abs(j)+.65*q*q+.32*q,
  f=phase-floor(phase), bevel=.13+.87*smooth((.5-q)/.315),
  lap=smooth(f/.36)*(1-.82*smooth((f-.33)/.67))*(1-smooth((f-.78)/.22)),
  keel=.21*gauss(q/.206)*sin(180*f),
  shield=.334+.072*g, belly=cos(a)<0?smooth((shield-abs(y))/.074):0,
  stripe=z/.155+.185*pow(min(1,abs(y)/shield),2),t=stripe-floor(stripe),
  plate=smooth(t/.23)*(1-.77*smooth((t-.23)/.77))*(1-smooth((t-.83)/.17)))
  Hood_relief/D*smooth((z-.53)/.58)*smooth((4.106-z)/.354)*
    mix((.88*lap+keel)*bevel,plate,belly);
function upright_pt(z,a,x,w,d,g)=let(
   c=cos(a), s=sin(a), y=w*s, edge=pow(abs(s),1.7),
   crest=.049*gauss(y/.212),sweep=-g*.144*edge,
   lift=shield_relief(z,a,y,g),
   thick=d*(1-.37*g*edge)+g*crest+(c<0?.035*g*gauss(y/.35):0),
   rib=g*.008*cos(180*(z+.32*abs(y))/.23)*smooth((abs(y)-.42)/.45))
   [x+sweep+c*(thick+lift+rib),y+s*lift*.55,z];
// The muzzle and the hood share every ring from the throat to the crown.
function mx(x)=-1.05+(x-.943)*Head_length;
function jawline(x)=4.196-.034*smooth((x-.05)/.42)+.049*smooth((x-.53)/.41);
function joined(z,a,xc,w,d,g)=let(
    raw=upright_pt(z,a,xc,w,d,g), c=cos(a),s=sin(a),
    top=smooth((z-3.86)/.351),
    front=xc+d*sp(c,.91), x=.943+front+1.05,
    r=norm([(x-.526)/.119,(z-4.359)/.113]),
    lens=Eye_depth*(.031*gauss(r/.77)-.014*gauss((r-1.066)/.258)),
    brow=Brow*.037*gauss((x-.55)/.245)*gauss((z-4.49)/.061),
    pit=Nostrils?.053*gauss((x-.188)/.042)*gauss((z-4.311)/.035):0,
    lip=Mouth?.027*gauss((z-jawline(x))/.018)*smooth((1.05-x)/.26):0,
    cheek=1+(Cheek_width-1)*gauss((x-.75)/.33),
    yr=sp(s,.81)*w*(1+.085*c)*cheek,
    yy=mix(raw[1],yr,top)+s*(lens+brow-pit-lip),
    xx=mix(raw[0],mx(x),top)+min(0,c)*(lip*-1-pit))
    [xx,yy,z];

// All masks are expressed in local D units. The spectacle marking
// follows the back only. The front carries the paired dark ocelli.
module back_mark(pale,e=0) {
    translate([P[0]+.015,0,0]) rotate([90,0,90]) scale([hood,1,1])
    linear_extrude(1.1,convexity=12)
    difference(){
        offset(r=(pale?.025:.112)+e,$fn=24) union(){
            for(side=[-1,1]) translate([side*.406,3.015]) rotate(-side*13)
                polygon([for(t=[0:6:354])let(r=1+.031*sin(5*t)+.014*cos(9*t))
                 [.201*r*cos(t)*(1+.22*sin(t)),.312*r*sin(t)]]);
            polygon([for(d=[1,-1],i=[0:44])let(t=d*(i/22-1))
              [.379*t,2.302+.638*pow(abs(t),1.39)+d*(.021+.106*t*t)]]);
        }
        if(pale)for(side=[-1,1])translate([side*.404,3.061])rotate(-side*14)
            polygon([for(t=[0:6:354])let(r=1+.045*cos(4*t)+.022*sin(7*t))
                [(.138-e)*r*cos(t)*(1+.29*sin(t)),(.203-e)*r*sin(t)]]);
    }
}
module lens(r,e=0) {
    translate([mx(.526),0,4.359])rotate([90,0,0])
        scale([r*Head_length+e,r*.947+e,1]) cylinder(r=1,h=1.15,center=true,$fn=max(48,round(88*face_q)));
}
module fan_dark(e=0) {
    difference(){back_mark(false,e);back_mark(true,-e);}
    // The broken collar dips towards the central belly.
    for(p=[[1.932,.067],[2.215,.123]]) translate([P[0],0,0]) rotate([90,0,-90])
       linear_extrude(.87) polygon([for(d=[-1,1],i=[0:32])let(t=d*(i/16-1))
       [.608*t,p[0]+.155*t*t+d*(p[1]*(1-.93*pow(t,4))+e)]]);
    for(side=[-1,1]) translate([P[0],side*.61*hood,3.259])rotate([90,0,-90])
        linear_extrude(.94)rotate(side*22)scale([.131+e,.203+e])circle(1,$fn=42);
    // Dark chevrons trace the marginal scale rows, away from the sockets.
    for(side=[-1,1],j=[0:7],k=[0:1]) let(
        z=2.536+j*.176+.083*k,
        y=collar(z)*(.823-.111*k)*(1-.44*smooth((z-3.29)/.75)),
        l=(.068+.014*cos(63*j+27*k))*(1-.20*k),
        w=.045+.008*sin(72*j+23*k))
        translate([P[0]-.644,side*y,z])rotate([90,0,90])
            linear_extrude(1.11) rotate(side*(j*6-21))
            scale([w+e,l+e]) polygon([[-.95,.36],[-.65,.78],[0,1],[.65,.78],[.95,.36],[.69,-.38],[0,-1.14],[-.69,-.38]]);
}
// P is the base pivot. Q is concealed inside the skull.
P=[-1.23,0,.248];
Q=[P[0],0,4.353];
barrel=.285;
halfweb=.141;
sidegap=Pivot_gap/D;
function swivel(angle)=[-(Q[2]-P[2])*cos(angle),0,(Q[2]-P[2])*sin(angle)];
module across(r,length=1){
    rotate([90,0,0]) cylinder(r=r,h=length,center=true,$fn=48);
}
// Leave room for a filament lock even when the body shrinks.
// Keep the two bores coaxial at 90 degrees. Move the small-size lock
// away from the trunnion and keep the rotating shoulder clear of the ear.
small_lock = clip((24-D)/9);
lock_at = [-.143+.071*small_lock,0,.139+.117*small_lock+max(0,15-D)*.007];
ear_r = (Lock_bore/2+.92)/D;
neck_start = max(.321,norm(lock_at)+ear_r+sidegap+.008);
module lockcut(){
    translate(lock_at) across(Lock_bore/(2*D),1.32);
}
// Two short 45 degree trunnions grow out of the web. Grooves clear the
// ends as well as the sloping surface. No bridging across the joint.
module trunnions(g=0){
    for(side=[-1,1]) translate([0,side*(halfweb-.018),0])
        rotate([-90*side,0,0])
        cylinder(r1=.127+g*1.43,r2=.025,h=.102+g*1.43,$fn=40);
}
module knuckle() {
    difference(){
        intersection(){
            union(){
                across(barrel,halfweb*2);
                translate([-.248,-halfweb,0]) cube([.485,2*halfweb,neck_start+.418]);
                trunnions();
            }
            translate([-.248,-.6,-1])cube([1,1.2,2]);
            // Limit the first layers of the flat heel to a 45-degree rise.
            rotate([90,0,0]) linear_extrude(1.3,center=true)
                polygon([[-.248,-.014],[.4,-.662],[.4,1],[-.248,1]]);
            // Clear the bed throughout rotation, preserving the upper lock rim.
            union(){
                across(.248);
                translate([-1,-1,0])cube([2,2,1]);
                translate([0,-1,-.248])cube([1,2,1]);
            }
        }
        lockcut();
    }
}
module fork(){
    difference(){
        intersection(){
            union(){
                hull(){
                    across(barrel,.778);
                    translate(lock_at) across(ear_r,.778);
                }
                translate([0,-.389,-.248])
                    cube([.386,.778,.498]);
            }
            translate([-1,-1,-.248])cube([2,2,1.1]);
        }
        translate([-1,-halfweb-sidegap,-.8])cube([2,2*(halfweb+sidegap),1.6]);
        trunnions(sidegap);
        lockcut();
    }
}
module foot(){
    difference(){
        union(){
            translate(P)fork();
            loft([for(p=[[-.904,.382,.507,.819],[-.751,.465,.673,.711],
                [-.482,.519,.886,.613],[-.16,.515,.948,.57],[.11,.507,.942,.56],
                [.25,.5,.932,.56],[.275,.498,.93,.56],[.318,.486,.916,.56],
                [.346,.464,.89,.56],[.36,.415,.847,.56]])body_ring(p[0],p[1],p[2],p[3])]);
        }
        scale(1/D) pocket(D);
    }
}
// The cross section has a continuous bed chord and a rounded back.
// Rows become narrower towards the edges of the hood.
function flat_ring(z,n)=let(
 g=spread(z), w=mix(.356,collar(z),smooth((z-.57)/.91))*(1-.44*smooth((z-3.29)/.75)),
 d=.253+.091*g, b=min(.161-.108*g,.35*w), f=1-b/w, theta=acos(f))
 // Six samples per 9-degree shield in Fine. Keep centres and valleys
 // on the same meridians as the hood widens. Preserve the bed chord.
 [for(j=[0:n])let(q=abs(j-n/2), z0=8*shield_steps,
   azi=q<=z0?9*q/shield_steps:mix(72,90+theta,(q-z0)/(n/2-z0)),
   a=90+sign(j-n/2)*azi,c=cos(a),s=sin(a),
   y=w*c, v=(s+sin(theta))/(1+sin(theta)),
   // Grow the thin margins from a wider bed chord. Leave the top of the hood alone.
   supported_v = v+.88*g*v*pow(1-v,4),
   wave=shield_relief(z,90-a,y,g)*smooth(v/.49),
   height=(.249+d-.173*g*abs(c)*abs(c)+.042*g*gauss(y/.211))*supported_v+wave)
   [P[0]-.248+(j==0||j==n?0:height),-y,z]];
// One solid tongue. Only the two opposing hemispheres protrude into the
// skull cheeks. Q is the transverse pivot; the neck prints pointing left.
web=.104;
boss=.115;
running=Head_gap/D;
nose_shift=Q[0]+.93;
module tongue(){
    translate([0,0,-.214])rotate([90,0,0])
        linear_extrude(2*web,center=true,convexity=6)
        polygon([[-.248,-.36],[.192,-.36],[.192,.048],[.146,.218],
            [.133,.274],[.092,.322],[-.016,.356],[-.106,.356],[-.192,.270],[-.248,.214]]);
    for(s=[-1,1])translate([0,s*web,0]) sphere(r=boss,$fn=48);
}
// Place sections closer together where the overlapping scales are visible.
face_q = hn/128;
function hood_rows()=concat(band_c(.248+neck_start,1.02,13),band_c(1.02,3.83,166),
    band_c(3.83,4.085,12),[4.085]);
shield_steps=fn<=48?4:fn==64?6:10;
ridge=folding?[for(z=hood_rows())flat_ring(z,2*(8*shield_steps+cq(16)))]:undef;
module fan_link(){
    translate(P) knuckle();
    translate(Q)tongue();
    difference(){
        loft(ridge);
        // Rounded shoulder relief leaves the back of the head free to roll.
        translate(Q)scale([1,1.59,1])sphere(r=.370,$fn=64);
    }
}
// Retain the standing cobra's eyelids, brow, jaw and crown. Ease the
// lower nape inward so that it clears the hood during the 90 degree lift.
// The same side contours feed both cheeks. The outer patch vertices are
// shared with the horizontal sections; the inside rows follow the iris.
function cq(n)=max(2,round(n*face_q));
function band_c(a,b,n)=[for(i=[0:cq(n)-1])mix(a,b,i/cq(n))];
cz0=4.195;
cz1=4.523;
jaw_rows=concat(band_c(4.039,4.125,7),band_c(4.125,cz0,10));
cz=concat(jaw_rows,band_c(cz0,cz1,17),
    [for(j=[0:cq(13)])cz1+(4.625-cz1)*sin(90*j/cq(13))]);
ci=len(jaw_rows);
ch=cq(17);
cj=cq(24);
cw=cq(14);
cm=cj+cw+cq(16);
function theta_c(z,x)=acos(sp(max(-1,min(1,(x-1.993-nc(z,1))/nc(z,2))),1/.91));
function orbit_a(z,j)=let(
  h=max(cz0,min(cz1,z)),
  edge=smooth((z-4.039)/.156)*smooth((4.625-z)/.102),
  a=theta_c(h,.700),b=theta_c(h,.352),
  v=j<=cj?a*j/cj:j<cj+cw?theta_c(h,.70-.348*(j-cj)/cw):
      mix(b,180,(j-cj-cw)/(cm-cj-cw)))
  mix(180*j/cm,v,edge);
function face_c(z,a)=let(
    // Give the first layers under the chin a flatter start. Blend into
    // the original muzzle below the eye, clear of the bearing pockets.
    zjaw=z+.066*pow(max(0,(cz0-z)/(cz0-4.039)),2.22),
    jaw_mix=smooth((-cos(a)-.05)/.61),
    za=mix(z,zjaw,jaw_mix),
    p=joined(za,a,nc(za,1),collar(za),nc(za,2),spread(za)),
    h=z-4.287,x=p[0]+.93, peak=mx(1.993+nc(z,1)+nc(z,2))+.93,
    limit=sqrt(max(0,.334*.334-pow(min(h,0),2))),
    pull=smooth((x+.22)/max(.001,peak+.22)))
    [x-(max(0,peak-.329)+max(0,.329-limit))*pull,
     p[1]*(1-.175*smooth((4.15-z)/.115)),h];
function orbit_pt(u,v)=let(z=4.359+.164*v)
    face_c(z,theta_c(z,.526-.174*u));
function flip_c(f,s)=s>0?f:[f[2],f[1],f[0]];
function face_table()=let(
    n=2*cm,m=len(cz),skip=cw-1,
    frame=concat([for(i=[0:ch-1])[i,0]],[for(j=[0:cw-1])[ch,j]],
                 [for(i=[ch:-1:1])[i,cw]],[for(j=[cw:-1:1])[0,j]]),
    rays=[for(q=frame)[2*q[1]/cw-1,2*q[0]/ch-1]],
    radii=concat(band_c(.066,.50,5),band_c(.50,.80,7),band_c(.80,1,6)),
    l=len(frame),nr=len(radii),
    patch=concat([orbit_pt(0,0)],[for(r=radii,v=rays)let(
        a=v/norm(v),rho=r<.80?r:r+(norm(v)-1)*smooth((r-.80)/.20))
        orbit_pt(a[0]*rho,a[1]*rho)]),
    index=[for(i=[0:m-1])let(t=i*n-2*skip*max(0,min(i-ci-1,ch-1)),active=i>ci&&i<ci+ch)
        [for(j=[0:n-1]) t+j-(active?skip*((j>=cj+cw?1:0)+(j>=n-cj?1:0)):0)]],
    rows=[for(i=[0:m-1])each [for(j=[0:n-1])let(k=min(j,n-j))
        if(i<=ci||i>=ci+ch||k<=cj||k>=cj+cw)
        let(p=face_c(cz[i],orbit_a(cz[i],k))) [p[0],j>cm?-p[1]:p[1],p[2]]]],
    pts=concat(rows,[for(s=[1,-1],p=patch)[p[0],s*p[1],p[2]]]),
    shell=concat([[for(j=[0:n-1])j]],
      [for(i=[0:m-2],j=[0:n-1])let(k=min(j,n-1-j))
       if(i<ci||i>=ci+ch||k<cj||k>=cj+cw)
       let(kk=(j+1)%n,a=index[i][j],b=index[i][kk],c=index[i+1][j],d=index[i+1][kk])
       each (norm(pts[a]-pts[d])<norm(pts[b]-pts[c]) ?
         [[a,c,d],[a,d,b]]:[[a,c,b],[b,c,d]])],
      [[for(j=[n-1:-1:0])index[m-1][j]]]),
    eyes=[for(s=[1,-1])let(base=len(rows)+(s==1?0:len(patch)),
       rim=[for(q=frame)let(j=q[1]+cj)index[q[0]+ci][s==1?j:n-j]])
       for(k=[0:nr],j=[0:l-1])let(o=(j+1)%l,
       a=base+1+(k-1)*l+j,b=base+1+(k-1)*l+o,
       u=k<nr?a+l:rim[j],v=k<nr?b+l:rim[o])
       each (k==0?[flip_c([base,u,v],s)]:
          [flip_c([a,u,v],s),flip_c([a,v,b],s)])])
    [pts,concat(shell,eyes)];
muzzle=folding?face_table():undef;
module head_bearings(){
    gap=web+running;
    // Open only the underside and rear. The short ceiling bridges the slot.
    translate([-.248-running,-gap,-.55])cube([1,2*gap,.742+running]);
    for(s=[-1,1])translate([0,s*web,0])sphere(r=boss+running,$fn=48);
}
module free_head(){
    translate(Q)difference(){
        polyhedron(points=muzzle[0],faces=muzzle[1],convexity=12);
        head_bearings();
    }
}
module place_piece(i,angle){
    if(i==0)children();
    if(i==1)translate(P) rotate([0,angle-90,0])translate(-P)children();
    if(i==2)translate(P+swivel(angle)-Q) children();
}
module mech(i){
    if(i==0)foot();
    if(i==1)fan_link();
    if(i==2)free_head();
}
module fan_cream(e){
    back_mark(true,e);
    loft([for(j=[0:76])let(z=.576+j*3.39/76,w=.212+.169*spread(z)+.012*cos(360*z/.163)+e)
        [[-2,-w,z],[P[0]-.071+e,-w,z],[P[0]-.071+e,w,z],[-2,w,z]]]);
}
module face_ink(k,e){
    translate([nose_shift,0,Q[2]-4.287]) {
        if(k==0)difference(){
            translate([-3,-1,3.8])cube([4,2,1.35]);
            lips(Mouth?.022:-.018); lens(.124);
            if(Nostrils)dots(0);
        }
        if(k==1)lips(-.018+e,e);
        if(k==3) {
            if(Mouth)difference(){lips(.022+e,e);lips(-.018,e);}
            if(Nostrils)dots(e);
            lens(.069,e);
        }
        if(k==white_slot || channel==5) difference(){lens(.124,e);lens(.101);}
        if(k==iris_slot || channel==4) difference(){lens(.101,e);lens(.069);}
    }
}
module lips(delta,pad=0){
    loft([for(i=[0:50])let(x=-.15+1.38*i/50,u=mx(x),a=jawline(x)+delta,w=.605+pad-.536*smooth((x-.555)/.48))
      [[u,-w,3.7],[u,w,3.7],[u,w,a],[u,-w,a]]]);
}
module dots(e){
    translate([mx(.188),0,4.311])rotate([90,0,0])
        scale([.034+e,.024+e,1])cylinder(r=1,h=1.2,center=true,$fn=24);
}
module coat(i,k){
    e=seam/D;
    if(i==0){
        if(k==0)translate([-2,-1,.176])cube([3,2,2]);
        if(k==1)translate([-2,-1,-1])cube([3,2,1.176+e]);
    }
    if(i==1){
        if(k==0)difference(){
            translate([-3,-2,-1])cube([4,4,6]);
            fan_cream(0); fan_dark(0);
        }
        if(k==1)difference(){fan_cream(e);fan_dark(0);}
        if(k==3)fan_dark(e);
    }
    if(i==2)face_ink(k,e);
}
module hinged(angle){
    scale(D) for(i=[0:2]) place_piece(i,angle)
      if(!Use_colors && channel<0)mech(i);
      else for(k=[0:5]) if(selected(k) && (k<2||k==3||i==2&&(k==iris_slot||k==white_slot||channel==k)))
        color(ink(k))
          if($preview)render(convexity=14) intersection(){mech(i);coat(i,k);}
          else intersection(){mech(i);coat(i,k);}
}

module link(i,fast=false) {
    $shell_points = i>0 && i<N && !fast ? shell_points(i) : [];
    $link_tiles = scaled ? tiles(i) : [];
    if(i==0 && folding) hinged(Layout=="Raise"?Lift_angle:0);
    else if(channel<0 && !Use_colors) surface_link(i,fast);
    else for(k=[0:5])
        if(selected(k) && (k<4 || (i==0 && (k==iris_slot || k==white_slot || channel==k))))
            color(ink(k))
                if($preview) render(convexity=16) pigment_part(i,k,fast);
                else pigment_part(i,k,false);
}

// A rigid display pose with the same pivot centres as the printed links.
// It requires support from a hand or stand and is not a printing orientation.
function pose_t(i) = 17*i/N;
function yaw(i) = min(1,N/17)*lookup(pose_t(i),[[0,38],[1,24],[2,8],[3,-8],[4,-17],[5,-7],[6,9],[7,26],[8,43],[9,53],[10,37],[11,20],[12,3],[13,-13],[14,-19],[15,-4],[16,12],[17,28]]);
function tilt(i) = min(1,N/17)*lookup(pose_t(i),[[0,-6],[1,0],[2,6],[3,12],[4,10],[5,5],[6,0],[14,0],[15,-5],[16,-11],[17,-17]]);
function orient(i,x,z) = xyz(x*cos(tilt(i))+z*sin(tilt(i)),yaw(i)) + [0,0,z*cos(tilt(i))-x*sin(tilt(i))];
function origin(i) = i==0?[0,0,0]:let(h=.392*dia(i-1))
    origin(i-1)+orient(i-1,i==1?0:pitch(i-1),h)-orient(i,0,h);
module display_pose() {
    for(i=[0:N]) translate(origin(i)) rotate([0,tilt(i),yaw(i)]) link(i);
}
module chain(first,last) {
    for(i=[first:last]) {
        p=i==0?[0,0,0]:pos(i-1)-pos(max(0,first-1));
        translate(p) rotate([0,0,i==0?0:unit_angle(i)]) link(i);
    }
}
// Keep the original standard bend for the joint test coupons.
module test_pair(i) {
    link(i);
    translate([pitch(i),0,0]) rotate([0,0,Plate_turn]) link(i+1);
}
// Build the spiral from the thin end. Each chord equals the distance
// between two joint centres. No link is stretched or scaled to fit.
function axis2(a)=[cos(a),sin(a)];
function rot2(q,a)=[q[0]*cos(a)-q[1]*sin(a),q[0]*sin(a)+q[1]*cos(a)];
function aim2(v)=atan2(v[1],v[0]);
function angle_delta(a,b) = abs(atan2(sin(a-b),cos(a-b)));
// Test every count from the top down. The orientation of the head can
// change at each step, so the sequence of fits need not be monotone.
function radii_data(n,g) = let(
    d=[for(i=[0:n-1]) D-(D-tip_mm)*pow(i/(n-1),Taper)],
    L=[for(i=[1:n-1]) .48*(d[i]+d[i-1])],
    S=[for(i=[0:n-2]) (L[i]/.96+g+(i<9?.14*D:0))/PI],
    // Squared radius at each joint, less the squared inner radius.
    rev=[for(i=n-1,u=0;i>=0;u=u+(i>0?L[i-1]*S[i-1]:0),i=i-1) u],R=[for(i=[n-1:-1:0])rev[i]])
    [d,L,S,R];

// At a joint of radius r the two chord angles to the tangent are
// asin(A/r) and asin(B/r). Solve their sum for the limiting radius,
// then round upward on the same grid as the original 10-step search.
function core_radius(data) = let(L=data[1],S=data[2],R=data[3],
    limit=16.45,c=cos(limit),s2=pow(sin(limit),2),
    r2=max([for(i=[1:len(L)-1]) let(A=(L[i-1]-S[i-1])/2,B=(L[i]+S[i])/2)
            (A*A+B*B+2*A*B*c)/s2-R[i]]),
    lo=2*tip_mm,hi=5*D,step=(hi-lo)/1024)
    min(hi,lo+max(1,ceil((sqrt(max(0,r2))-lo)/step))*step);

function path(data,r) = let(L=data[1],R=data[3],
    radii=[for(x=R) sqrt(r*r+x)],
    dt=[for(i=[0:len(L)-1]) let(a=radii[i],b=radii[i+1])
        2*asin(sqrt(max(0,(L[i]*L[i]-pow(a-b,2))/(4*a*b))))],
    angles=[for(i=len(L),t=0;i>=0;t=t-(i>0?dt[i-1]:0),i=i-1) t])
    [for(i=[0:len(L)]) radii[i]*axis2(angles[len(L)-i])];
function headings(q) = let(u=[for(i=[1:len(q)-1])aim2(q[i]-q[i-1])])
    concat([u[0]-.6*angle_delta(u[0],u[1])],u,[u[len(u)-1]+16]);
function largest_turn(a)=max([for(i=[1:len(a)-1])angle_delta(a[i],a[i-1])]);

// Reject only spirals that are too wide at every rotation, even with
// the extra spacing of any of the five collision retries. Each sector
// has an outer edge covering a chord. Project that edge onto directions
// in the sector, using lower bounds on both radius and angle.
function too_wide(data,short,long) = let(d=data[0],L=data[1],S=data[2],R=data[3],
    // Increasing the spacing lowers the inner radius needed to turn:
    // each interior joint gains more squared radius than the change
    // of its tangent-angle bound. Use the original as an upper bound.
    cap=pow(core_radius(data)+.2,2),extra=4.75/PI,
    span=[for(i=[0:len(L)-1]) let(
        r=sqrt(pow(2*tip_mm,2)+R[i+1]), l=L[i],s=S[i]+extra,
        upper=sqrt(cap+R[i]+(len(L)-i)*l*extra))
        l*sqrt(max(0,1-pow(s/(2*r),2)))/upper],
    ends=[for(i=0,t=0;i<len(L);t=t+span[i],i=i+1) t+span[i]],
    // First sector guaranteed to reach each quarter of the outer turn.
    corners=[for(j=[1:4])first_past(ends,j*PI/2,0,len(L))],
    reach=[for(i=corners) i>=len(L)?-1e4:let(
        r=sqrt(pow(2*tip_mm,2)+R[i+1]),l=L[0],s=S[0]+extra,
        tangent=sqrt(max(0,1-pow((l+s)/(2*r),2))))
        r-l*l/(4*r)+.506*d[i]*tangent])
    // One of the plate axes lies in the first quadrant of the turn,
    // the other in the second. Include the opposite projection too.
    reach[0]+reach[2]>long || reach[1]+reach[3]>short;
function first_past(v,x,lo,hi) = lo>=hi?lo:let(m=floor((lo+hi)/2))
    v[m]>=x ? first_past(v,x,lo,m) : first_past(v,x,m+1,hi);

// Conservative top-view outlines for fitting and cross-turn checks.
// For the head, bound small groups of actual cross-sections including
// the cheeks, the brow and the front cap. The ball lies in the preceding
// footprint of that segment. The next box starts before the outer front rim.
function rect2(x1,x2,y1,y2)=[[x1,y1],[x1,y2],[x2,y2],[x2,y1]];
function bounds2(ps)=let(xx=[for(q=ps)q[0]],yy=[for(q=ps)q[1]])
    [min(xx),max(xx),min(yy),max(yy)];
function group_box(ps)=let(b=bounds2(ps)) rect2(b[0],b[1],b[2],b[3]);
// Reserve both the extended head and the wide part of the flat hood.
function head_outline(rs)=folding?
    concat(rect2(-D*(5.72+1.02*Head_length),.36*D,-.60*D,.60*D),
           rect2(-4.75*D,-2.16*D,-D*(1.2*hood+.04),D*(1.2*hood+.04))):
    let(block=fn==32?3:fn==48?4:6) concat([[-D*(1.60*Head_length+.006),0]],
    [for(j=[0:block:len(rs)-1]) each group_box(
    [for(k=[j:min(j+block-1,len(rs)-1)],v=rs[k])D*[v[0],v[1]]])]);
function tail_outline(rs)=let(tb=fn==32?2:fn==48?3:4) concat(rect2(.32*tip_mm,.59*tip_mm,-.5*tip_mm,.5*tip_mm),
    [for(j=[0:tb:len(rs)-1]) each group_box(
    [for(k=[j:min(j+tb-1,len(rs)-1)],v=rs[k]) [v[0],v[1]]])]);
function body_outline(i,d)=let(a=d[i-1],b=d[i])
    rect2(.32*a,.48*(a+b)+.36*b,-.506*a,.506*a);
function footprints(q,a,h,t,d)=[for(i=[0:len(q)]) let(
    outline=i==0?h:i==len(q)?t:body_outline(i,d),
    origin=q[max(i-1,0)])
    [for(v=outline) origin+rot2(v,a[i])]];
function extent1(pts,axis)=let(z=pts*axis) [min(z),max(z)];
function separated(p,q,u,gap)=let(x=extent1(p,u),y=extent1(q,u))
    max(y[0]-x[1],x[0]-y[1])>=gap;
function clear_pair(p,q,a,b,gap) =
    separated(p,q,axis2(a+90),gap) || separated(p,q,axis2(b+90),gap) ||
    separated(p,q,axis2(a),gap) || separated(p,q,axis2(b),gap);
function conflicts(q,a,f,d,gap=.55) = let(n=len(q),orig=concat([q[0]],q),
    reach=concat([2.25*D],[for(i=[0:n-2])1.6*d[i]],[4*tip_mm]))
    [for(i=[0:n-2],j=[i+2:n])
       if(norm(orig[i]-orig[j]) < reach[i]+reach[j]+gap+1)
       if(!clear_pair(f[i],f[j],a[i],a[j],gap)) [i,j]];
function solve_plate(h,t,g,data,k=0)=let(
    n=len(data[0]),r=core_radius(data),
    q=path(data,r),a=headings(q),f=footprints(q,a,h,t,data[0]),
    fail=conflicts(q,a,f,data[0]))
    len(fail)>0 && k<5 ? solve_plate(h,t,g+.95,radii_data(n,g+.95),k+1) : [q,a,f,fail,r,g];

// Only convex hull vertices can set an edge of the rotated bounding box.
function hull_arc(points,a,b)=let(v=b-a,u=[-v[1],v[0]],
    outside=[for(p=points) if((p-a)*u>1e-8) p])
    len(outside)==0 ? [a] :
    let(proj=[for(p=outside) p*u],c=outside[search(max(proj),proj)[0]])
    concat(hull_arc(outside,a,c),hull_arc(outside,c,b));
function hull_xy(f)=let(pts=[for(p=f) each p],x=[for(p=pts)p[0]],
    a=pts[search(min(x),x)[0]],b=pts[search(max(x),x)[0]])
    concat(hull_arc(pts,a,b),hull_arc(pts,b,a));

// Turn the complete chain to use rectangular beds and to put the head
// into a free corner. This changes neither chord lengths nor joint angles.
function fit_angle(pts,a)=let(x=extent1(pts,axis2(-a)),y=extent1(pts,axis2(90-a)),
    w=x[1]-x[0],d=y[1]-y[0])
    [max(w/(Plate_width-2*Edge_margin),d/(Plate_depth-2*Edge_margin)),a,
     [-(x[0]+x[1])/2,-(y[0]+y[1])/2],w,d];
function best_fit(f)=let(pts=hull_xy(f),
    trials=[for(a=[0:.5:(Plate_width==Plate_depth?89.5:179.5)])fit_angle(pts,a)],
    scores=[for(t=trials)t[0]])
    trials[search(min(scores),scores)[0]];
function plan_ok(plan,fit)= len(plan[3])==0 && largest_turn(plan[1])<16.5 && fit[0]<=1;
// The cached windings contain only headings, in thousandths of a degree.
// They were solved as planar chains with fixed-length links. At each step
// a linearized fit minimizes the square around the chain, subject to bend
// bounds, inter-turn separation and the head and tail silhouettes.
// The first two columns are link count and reference diameter. The latter
// is only a way to prioritize candidates. All actual pivots are rebuilt
// using the current pitch and taper. No preset bypasses the fit tests.
function bend_cap(d)=min(17.96,16.445+.745*max(0,d-10.5));
function bend_ok(angles,d)=max([for(i=[0:len(d)-1])
    angle_delta(angles[i],angles[i+1])-bend_cap(d[i])])<=.00001;
function wind(L,a)=[for(i=0,p=[0,0];i<=len(L);
    p=p+(i<len(L)?L[i]*axis2(a[i+1]):[0,0]),i=i+1) p];

// On an early rejection we need only a subset of the outer envelope.
// For every orientation within +/- 3 degrees of a trial, the same two
// points give a lower bound on the width. Never reject a borderline fit.
function min_projection(points,u)=let(x=points*u,
    lo=search(min(x),x)[0],hi=search(max(x),x)[0],
    v=points[hi]-points[lo])
    (v*u)*cos(3)-abs(v*[-u[1],u[0]])*sin(3);
function coarse_miss(q,a,d)=let(
    pts=[for(i=[1:min(44,len(q)-1)]) let(b=body_outline(i,d))
        for(k=[0,3]) q[i-1]+rot2(b[k],a[i])],
    w=Plate_width-2*Edge_margin,y=Plate_depth-2*Edge_margin,
    possible=[for(j=[0:6:(w==y?89:179)])
        if(min_projection(pts,axis2(-j))<=w && min_projection(pts,axis2(90-j))<=y) j])
    len(possible)==0;
function try_winding(pattern,data,h,t)=let(
    d=data[0],n=len(d),a=unpack(pattern[2])/1000)
    len(a)!=n+1 || !bend_ok(a,d) ? undef :
    let(q=wind(data[1],a))
    coarse_miss(q,a,d) ? undef :
    checked_winding(q,a,h,t,d,0);
function try_set(rows,data,h,t,j=0)=j>=len(rows) ? undef :
    let(result=try_winding(rows[j],data,h,t))
    is_undef(result)?try_set(rows,data,h,t,j+1):result;
function nested(n,data,h,t)=let(rows=[for(k=windings) if(k[0]==n)k],
    preferred=[for(k=rows)if(k[1]==D)k],
    other=[for(k=rows)if(k[1]!=D)k])
    try_set(concat(preferred,other),data,h,t);

// For arbitrary ratios, also solve a circular spiral using individual
// bend limits. Keep the original circular planner as a final fallback.
function adaptive_radius(data)=let(d=data[0],L=data[1],S=data[2],R=data[3],
    r2=max([for(i=[1:len(L)-1]) let(A=(L[i-1]-S[i-1])/2,B=(L[i]+S[i])/2,
            limit=bend_cap(d[i])-.022)
            (A*A+B*B+2*A*B*cos(limit))/pow(sin(limit),2)-R[i]]))
    max(2*tip_mm,sqrt(max(0,r2))+.01);
function adaptive(n,h,t,g,k=0)=let(
    data=radii_data(n,g),d=data[0],r=adaptive_radius(data),
    q=path(data,r),a=headings(q))
    coarse_miss(q,a,d) ? undef :
    let(f=footprints(q,a,h,t,d),fit=best_fit(f))
    fit[0]>1 || !bend_ok(a,d) ? undef :
    let(fail=conflicts(q,a,f,d))
    len(fail)==0 ? [n,[q,a,f,fail,r,g],fit,true,"Adaptive"] :
    k<2 ? adaptive(n,h,t,g+.33,k+1) : undef;
// Inner tail windings reuse the body taper, then add narrow full joints.
// Each row holds body count, reference diameter, and headings in millidegrees.
// Rebuild every pivot for the selected geometry. Reject a winding if the
// plate, turn limits, or spacing between distinct turns is insufficient.
function extended_outline(i,d) = let(a=d[i-1],b=d[i],p=.48*(a+b),
    // Conservative side envelope of the front rim, loft and rear fillet.
    // Includes all resolution settings and retains 0.001d around arcs.
    upper=concat([[a*rim_gap(a),.501*a],[.59*a,.501*a]],
        [for(k=[1:4]) let(u=k/5)
            [mix(.59*a,p+.275*b,u),mix(a,b,u)*(.501+.0045*sin(180*u))]],
        [for(k=[0:6]) [p+(.275+.085*sin(15*k))*b,(.416+.085*cos(15*k))*b]]))
    concat(upper,[for(v=upper)[v[0],-v[1]]]);
function try_inner(row,h,t) = let(base_n=row[0],a=unpack(row[2])/1000,n=len(a)-1,
    d=[for(i=[0:n-1]) D-(D-tip_mm)*pow(min(1,i/(base_n-1)),Taper)])
    !bend_ok(a,d) ? undef :
    let(q=wind([for(i=[1:n-1]) .48*(d[i-1]+d[i])],a))
    checked_winding(q,a,h,t,d,n-base_n);
// Use the straight tip and the same separation test for both winding tables.
function checked_winding(q,a,h,t,d,extra) = let(n=len(d),
        f=[for(i=[0:n]) let(poly=i==0?h:i==n?t:extended_outline(i,d))
            [for(v=poly) q[max(0,i-1)]+rot2(v,a[i])]],
        fit=best_fit(f))
    fit[0]>1 ? undef :
    let(fail=conflicts(q,a,f,d,1.15))
    len(fail)>0 ? undef : [n,[q,a,f,fail,0,0],fit,true,extra>0?"Inner tail":"Nested",extra];
function inner_match(n,h,t) = let(rows=[for(k=inner_patterns)
    if(len(k[2])==n+1 && k[1]==D && n-k[0]<=Extra_limit) k])
    len(rows)==0?undef:try_inner(rows[0],h,t);

function choose_count(n,h,t,automatic) = let(
    inside=inner_enabled ? inner_match(n,h,t) : undef)
    !is_undef(inside) ? inside : let(
    g=max(2.95,.126*D),data=radii_data(n,g),
    tight=Tight_packing?nested(n,data,h,t):undef)
    !is_undef(tight) ? tight :
    let(skip=automatic && n>12 && too_wide(data,min(Plate_width,Plate_depth)-2*Edge_margin,max(Plate_width,Plate_depth)-2*Edge_margin),
        short=min(Plate_width,Plate_depth)-2*Edge_margin,
        long=max(Plate_width,Plate_depth)-2*Edge_margin,
        g2=.095*D+.11,
        trial=Tight_packing && (!skip || !too_wide(radii_data(n,g2),short,long)) ?
            adaptive(n,h,t,g2) : undef)
    !is_undef(trial) ? trial :
    let(plan=skip?undef:solve_plate(h,t,g,data),
        // A colliding automatic candidate cannot win at any rotation.
    rejected=skip || (automatic && n>12 && len(plan[3])>0),
    fit=rejected?undef:best_fit(plan[2]))
    automatic && n>12 && (rejected || !plan_ok(plan,fit)) ? choose_count(n-1,h,t,true)
        : [n,plan,fit,plan_ok(plan,fit),"Round"];

// Precomputed direction sets, indexed by link count and reference diameter.
// The first heading is absolute. Later entries are signed turns.
function unpack(v)=[for(i=0,a=0;i<len(v);a=a+v[i],i=i+1) (a+v[i])%360000];
// The wider hood needs additional space in the outer turn. All candidates
// pass the same footprint and joint checks as the standard spirals.
windings = concat(hood>0?[
    [25,27,[146888,17946,12297,17123,17946,17946,17946,17946,17946,17946,17946,17946,17946,8536,17946,17946,17946,17946,17946,17946,17946,14728,-4521,17946,17265,16431]],
    [26,27,[146892,17946,12305,17182,17946,17946,17946,17946,17946,17946,17946,17946,17946,15439,17946,17946,17946,17946,17946,17946,17946,6593,-6840,17620,17946,16556,15605]],
    [27,27,[146897,17946,12311,15774,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,2734,4909,17620,17946,16556,9605,16431]],
    [28,27,[146901,17946,12317,13606,17946,17946,17946,17946,17638,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,2997,14800,10854,17946,17946,8746,16185,16431]],
    [29,27,[146904,17946,12323,12444,17946,17946,17946,17946,16798,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,4732,10215,17946,17946,17946,15497,2752,12862,14814]],
    [30,27,[146907,17946,12328,11430,17946,17946,17946,17946,16037,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,6417,10884,17946,17946,17946,13183,8543,17798,8814,8433]],
    [31,27,[146910,17946,12333,10539,17946,17946,17946,17946,15348,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,8007,11377,17946,17946,17946,14604,15463,17946,2814,2275,16431]],
    [32,27,[146913,17946,12337,9753,17946,17946,17946,17946,14722,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,9488,12553,17946,17350,15934,17946,13630,17946,-339,14079,8965,16431]],
    [33,27,[146915,17946,12341,9055,17946,17946,17946,17946,14151,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,10860,13373,17946,17946,14368,17946,16278,17946,6054,6765,11673,11730,16431]],
    [34,27,[146918,17946,12344,8432,17946,17946,17946,17946,13630,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,12123,13635,17946,17946,17579,13496,17946,17946,6382,8348,17946,8966,9953,16431]],
    [35,27,[146920,17946,12353,7869,17946,17946,17946,17946,13155,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,13247,15794,15877,17946,17946,17415,13253,17946,11815,10453,17946,6351,9203,15314,14797]],
    [36,27,[146922,17946,12350,7370,17946,17946,17946,17946,12717,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,14356,14264,17946,17946,17946,17943,16462,11318,16041,11328,14356,10242,14723,17568,4010,16431]],
    [37,27,[146924,17946,12352,6914,17946,17946,17946,17946,12311,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15326,14880,17946,17946,17946,17946,17946,13390,8869,17946,15267,15025,17946,-1373,17537,12164,16431]],
    [38,27,[146925,17946,12351,6503,17946,17946,17946,17946,11931,17946,17946,17946,17946,17711,17946,17946,17946,17946,17946,17946,17946,16830,14975,17946,17946,17946,17946,17946,14336,12745,12336,17946,16774,15186,4873,17946,13685,8557,16431]],
    [39,27,[146927,17946,12356,6091,17946,17946,17946,17946,11994,17495,17946,17946,17946,17843,17910,17946,17946,17946,17946,17946,17946,17590,15776,17946,17946,17946,17946,17946,15166,14192,16877,10238,17946,17946,13484,12819,11811,11300,13905,12954]],
    [40,27,[146928,17946,12363,4228,17946,17946,17946,17946,13628,14346,17946,17946,17946,17946,15835,17946,17946,17946,17946,17946,17946,17946,10770,17946,17946,17946,17946,17946,17946,13909,11542,15689,15439,15606,9377,17946,12655,14262,4029,16947,16431]],
    [41,27,[146930,17946,12361,4711,17946,17946,17946,17946,13213,15407,17946,17946,17946,17946,17673,17946,17946,17946,17946,17946,17946,17946,16958,17946,17946,17946,17946,17946,17582,14584,16156,16734,16370,15759,11746,17946,15695,13670,8246,17429,11445,16431]],
    [42,27,[146931,17946,14468,2046,17946,17946,17946,17946,13713,16065,17011,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15847,16214,16959,16884,16455,15878,15165,11640,17946,15075,12745,8102,16921,16431]],
    [43,27,[146933,17946,12350,2213,17799,17946,17946,17946,15577,10836,17946,17946,17946,17946,15258,17946,17946,17946,17946,17946,17946,17946,15105,17946,17946,17946,17946,17946,17946,16171,14375,17100,17227,16804,11669,17946,15008,15123,13740,9493,17846,13030,9670,16431]],
    [44,27,[146933,17946,12360,2201,17338,17946,17946,17946,16015,10261,17946,17946,17946,17946,15402,17946,17946,17946,17946,17946,17946,17946,16710,17946,17946,17946,17946,17946,17946,16500,15809,17737,17782,17437,15034,15759,10910,17946,17946,17084,17946,-3121,17360,16899,16431]],
    [45,27,[146934,17946,12369,2196,16851,17946,17946,17946,16461,9634,17946,17946,17946,17946,15202,17946,17946,17946,17946,17946,17946,17946,17556,17946,17946,17946,17946,17946,17946,16801,16897,17946,17946,17946,15066,15782,16283,17694,9252,17946,17946,13587,12704,9132,16889,16431]],
    [46,27,[141936,17946,16798,6552,17267,13425,13247,17946,17946,12186,17946,17946,17946,17946,12925,17946,17946,17946,17946,17946,17946,17946,15283,17946,17946,17946,17946,17946,17946,16126,16968,17946,17946,17946,14902,16480,16319,14755,17289,15709,14157,15749,13590,16556,12467,13614,16420]],
    [47,27,[146936,17946,12372,2197,15926,17946,17946,17946,17313,8388,17946,17946,17946,17946,14099,17946,17946,17946,17946,17946,17946,17946,17762,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15318,16824,17260,17022,16615,16136,15540,11743,17946,15335,13903,11890,13442,16431]],
    [48,27,[146937,17946,12373,2198,15456,17946,17946,17946,17748,7726,17946,17946,17946,17946,12531,17946,17946,17946,17946,17946,17946,17946,16140,17946,17946,17946,17946,17946,17946,17946,17768,17946,17946,17946,15090,16125,17482,17428,17077,16629,17946,9455,17946,17946,16838,1980,16579,16859,16431]],
    [49,27,[140716,17946,17946,2648,12527,17946,17946,17946,17946,6306,17946,17946,17742,17946,15170,14722,17946,17946,17946,17946,17946,17946,16956,17078,17946,17946,17946,17946,17946,17946,17636,17946,17946,17946,17925,14841,16560,17579,17467,17116,16680,17946,8798,17946,17657,11836,14219,15062,11691,16431]],
    [50,27,[143699,17946,15200,2507,13095,17946,17946,17946,17946,5876,17946,17946,17946,17946,14813,16785,16200,17946,17946,17946,17946,16723,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17164,16249,17498,17743,17514,17158,15664,15701,17473,9034,17946,17946,13376,12765,13209,16431]],
    [51,27,[146939,17946,12378,2198,13645,17946,17946,17946,17946,5663,17946,17946,17946,17946,14435,14055,17946,17946,17946,17946,17946,17946,15553,17043,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,14776,16943,17946,17946,17946,17740,17233,14974,14217,14711,16863,14708,17946,5988,17232,15722,16431]],
    [52,27,[146940,17946,12378,2199,12731,17946,17946,17946,17946,4669,17714,17946,17946,17946,16364,9342,17946,17946,17946,17946,17946,17946,17946,11944,17946,17946,17946,17946,17946,17946,15098,17946,17946,17946,17946,17946,9736,17509,17946,17946,17497,17200,16951,17946,8198,13702,14618,17946,8043,17601,14324,11301,16431]],
    [53,27,[146941,17946,12378,2200,12389,17946,17946,17946,17946,4939,17049,17946,17946,17946,17042,8210,17946,17946,17946,17946,17946,17946,17946,11589,17946,17946,17946,17946,17946,17946,15530,17946,17946,17946,17946,17946,9947,17946,17946,17946,17946,17707,17139,16944,10092,16083,11543,16531,16575,17946,5186,17202,14598,16431]],
    [54,27,[146941,17946,12380,2200,12059,17946,17946,17946,17946,5211,16391,17946,17946,17946,17704,6983,17946,17946,17946,17946,17946,17946,17946,10914,17946,17946,17946,17946,17946,17946,15879,17872,17946,17946,17946,17946,10741,17946,17946,17946,17946,17946,17946,17946,8156,15547,16004,15744,17946,7211,17924,17558,11481,13927,16431]],
    [55,27,[146942,17946,12381,2200,11745,17946,17946,17946,17946,5472,15882,17946,17946,17946,17946,6155,17946,17946,17946,17946,17946,17946,17946,12455,16166,17946,17946,17946,17946,17946,16905,17816,17946,17946,17946,17946,14909,17946,17946,17946,17946,17946,17946,16793,13935,15678,16602,13428,17946,17946,15085,13924,13235,12273,16805,16431]],
    [56,27,[146943,17946,12381,2201,10802,17946,17946,17946,17946,6249,14378,17946,17946,17946,17946,10546,13695,17337,17946,17946,17946,17946,17946,14883,13887,17946,17946,17946,17946,17946,17946,16258,17946,17946,17946,17946,14788,17946,17946,17946,17946,17946,17946,17946,13744,14641,16751,14090,17946,17946,17946,17946,6470,12279,16613,16797,16431]],
    [57,27,[146017,17946,13155,2314,10280,17946,17946,17946,17946,6704,14325,17946,17946,17946,16300,8697,16414,17946,17946,17946,17946,17946,17946,12719,15758,17946,17946,17946,17946,17946,17946,17278,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15596,17152,17579,17415,17109,16754,16368,15395,14887,14491,13960,17147,16791,16431]],
    [58,27,[146391,17946,12829,2280,9444,17946,17946,17946,17946,7384,12275,17946,17946,17946,17946,7622,17946,17946,17946,17382,15019,16978,17946,17946,13658,17946,17946,17946,17946,17946,17946,16408,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15639,16981,17833,17765,17499,17174,16833,15203,15028,15204,14748,14373,17135,16784,16431]],
    [59,27,[141504,17946,17225,2635,6662,17946,17946,17946,17946,9826,8720,17946,17946,17946,17946,9468,10398,17946,17946,17946,17946,17946,17946,17946,8923,17859,16935,16697,17946,17946,17946,17946,17706,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17125,16434,17354,17429,17194,16869,16296,15986,16172,11099,17463,17122,16601,16431]],
    [60,27,[134951,17946,17946,9058,2649,17946,17446,16981,15343,16378,3796,17946,17946,17946,16221,16104,12632,13608,16305,17946,17946,17946,17946,17946,8522,17946,17946,17946,17946,17946,17946,17946,14360,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,16367,15481,17946,17946,17946,17946,17946,17386,14178,14845,16331,15360,16306,14210,16815,16543,16142]],
    [61,27,[146946,17946,12373,2210,8186,17946,17946,17946,17946,8419,10124,17946,17946,17946,17946,8089,10244,17946,17946,17946,17946,17946,17946,17946,5364,17598,17777,17308,17946,17946,17946,17330,15685,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,15730,17946,17946,17946,17946,17946,17365,15081,15918,16429,16177,15717,12940,17258,17099,16767,16431]],
    [62,27,[140019,17946,17946,3225,4372,17946,17946,17946,17946,11955,4592,17946,17946,17946,17946,13354,3442,17946,17946,17946,17946,17946,17946,17946,10779,9975,17946,17946,17946,17946,17946,17946,14335,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,16513,17946,17946,17946,17946,17946,17946,15369,16236,16846,16692,16323,15873,15328,14922,17089,16762,16431]],
    [63,27,[146946,17946,12385,2203,6736,17946,17946,17946,17946,9637,7495,17946,17946,17946,17946,10509,3618,17946,17946,17946,17946,17946,17946,17946,13660,6458,17061,15868,17946,17946,17946,17946,15861,16013,17946,17946,17946,16268,15684,17946,17946,17946,17946,17946,17946,17946,13915,17946,15603,17946,17946,17946,17128,14804,13339,17946,17946,16291,14148,14411,14519,17061,16742,16420]],
    [64,27,[143594,17946,15313,2519,5138,17946,17946,17946,17946,11089,5323,17946,17946,17946,17946,12588,3021,16144,17946,17946,17946,17946,17946,17946,16222,2617,17946,17946,17946,17583,17015,17946,16407,15893,17946,17946,17946,17946,17616,17946,17946,17946,17946,17946,17946,17946,17299,17946,17946,17946,17946,17946,17946,15682,17014,17339,17165,16866,16248,15929,15591,14903,17068,16752,16431]],
    [65,27,[146947,17946,12388,2202,5133,17946,17946,17946,17946,11010,4317,17946,17946,17946,17946,13471,6735,17946,15661,13756,17946,17946,17946,17946,17946,6517,17946,17946,15436,17946,17946,17946,13859,17833,17946,17946,17946,17946,16019,17946,17946,17946,17946,17946,17946,17946,17060,17946,17946,17946,17946,17946,16129,16800,17783,17788,17557,17274,15356,15481,15924,14061,17367,17058,16747,16431]],
    [66,27,[146948,17946,12670,1626,4888,17946,17946,17946,17946,11472,3217,17946,17946,17946,17946,14505,5166,10353,16779,17946,17946,17946,17946,17946,17684,5668,13703,16969,15597,17946,17946,17946,17946,13450,17946,17946,17946,17946,13971,17946,17946,17946,17946,17946,17946,17946,15139,17946,17946,16592,17946,17946,17946,16822,15541,17607,17740,17946,10546,17946,15564,16766,15922,15195,16353,16741,16431]],
    [67,27,[146948,17946,12382,2208,4336,17946,17946,17946,17946,11700,2703,17946,17946,17946,17946,15003,2485,9867,17946,17946,17946,17946,17946,17946,17946,6329,10919,17946,14776,17946,17946,17946,17946,13544,17946,17946,17946,17946,13255,17946,17946,17946,17946,17946,17946,17946,17946,14057,17946,17946,17946,17946,17946,17043,15826,17946,17946,17933,14746,10889,17946,17946,16279,17115,13526,17040,16736,16431]],
    [68,27,[146948,17946,12389,2203,3590,17946,17946,17946,17946,12349,2212,16790,17946,17946,17946,16581,2610,8014,17946,17946,17946,17946,17946,17946,17946,5683,12003,17637,14221,17946,17946,17946,17946,12897,17946,17946,17946,17946,15562,15688,17946,17946,17946,17946,17946,17946,17946,15029,17946,17946,17946,17946,17946,16968,16452,17946,17946,17946,16644,14783,15595,16714,13950,17908,17618,15939,15394,16485,16431]],
    [69,27,[146948,17946,12382,2209,3108,17946,17946,17946,17946,12771,2259,15659,17946,17946,17946,17629,2684,6058,17946,17946,17946,17946,17235,17946,17946,10769,6381,17946,13696,17946,17946,17946,17946,14184,15951,17946,17946,17946,17946,15121,17946,17946,17946,17946,17946,17946,17946,17946,17654,17946,17946,17946,17946,17946,17574,17946,17946,17946,17946,15896,17022,17334,17172,16892,16580,17340,17313,17022,16728,16431]],
    [70,27,[143618,17946,15329,2495,633,17946,17946,17946,17946,15049,2480,12037,17946,17946,17946,17946,5340,6097,17946,17946,17946,17946,17946,17946,12450,10864,14881,14171,15726,17946,17946,17946,17946,13441,16685,17946,17946,17946,16919,15653,17575,17946,17946,17946,17946,17946,17946,17350,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,16178,16994,17536,17491,17258,16969,16659,17213,17301,17013,16724,16431]],
    [71,27,[146949,17946,12391,2203,1477,17946,17946,17946,17946,14210,2403,12763,17946,17946,17946,17946,5483,8223,13570,15277,17946,17946,17194,17946,17946,17946,247,17946,15096,14676,17733,17946,17946,17946,11567,17946,17946,17946,17946,11471,17946,17946,17946,17946,17946,17946,17946,16364,15260,16474,17854,17946,17946,17946,17946,16632,17946,17658,17946,11721,16462,16057,17946,17946,15675,17408,16499,16046,14229,13045,16719,16431]],
    [72,27,[137004,17946,17946,5655,1265,13136,17946,17946,17946,17946,4112,6434,17946,17946,17946,17946,10406,1990,12764,17946,17946,17946,17946,17946,17946,14923,1462,16345,15413,15320,17946,17946,17946,17946,12644,14934,17946,17946,17946,17581,13846,17946,17946,17946,17946,17946,17946,16408,17946,17946,17946,17946,17946,17946,17946,17927,17946,17946,17946,17946,16245,17946,16801,17400,17946,17880,17214,16112,17552,17277,16997,16715,16431]],
    [73,27,[135132,17946,17946,7175,1523,10970,17946,17946,17946,17946,5942,2956,17946,17946,17946,17946,13769,2397,13361,14652,17946,16093,17946,17946,17946,17946,1409,17946,14193,14045,17946,17946,17946,17946,13662,13929,17946,17946,17946,17946,15193,17673,17690,16293,17946,17946,17946,17752,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,17946,16239,17428,17582,17412,17770,17808,17537,17265,16989,16712,16431]],
    [74,27,[146950,17946,12392,2204,452,16497,17946,17946,17946,16434,2592,8711,17946,17946,17946,17946,8114,1669,13130,17946,17946,17946,17946,13348,17946,17946,9230,8341,17946,10612,17946,17946,17946,17946,13977,13971,17946,17946,17946,17946,6771,17946,17946,17946,17946,17946,17946,17946,17946,11401,17946,14948,17946,17946,17946,17946,16414,17946,17946,17946,17946,9003,14784,17480,17858,17731,17495,17236,16934,17789,9985,11201,16982,16707,16431]],
    [75,27,[146950,17946,12392,2205,452,15799,17946,17946,17946,17070,2639,7614,17946,17946,17946,17946,9045,1804,11736,17946,17946,17946,17946,15661,17946,12056,12545,10563,15935,10937,17946,17946,17946,17946,14929,12976,17946,17946,17946,17946,6869,17946,17946,17946,17946,17946,17946,17946,17946,12030,15676,17219,17946,17946,17946,17946,16636,17946,17946,17946,17946,8849,15872,17946,17946,17946,17866,17547,17272,16977,11751,14341,13664,16974,16704,16431]],
    [76,27,[140914,17946,17791,2676,616,12743,17946,17946,17946,17946,4331,4246,17946,17946,17946,17946,12346,2218,7102,17946,17946,17946,17946,17946,15408,16623,8579,7439,17946,14202,14517,17946,17946,17946,17946,9259,17946,17946,17946,17946,11712,14672,17946,17946,17946,17946,17946,17946,17946,13819,15703,17946,17946,17946,17946,17946,17946,17946,17946,17946,17891,13898,17946,17946,17946,17946,17946,17946,17946,16543,16330,17753,17494,17232,16967,16700,16431]],
    [77,27,[146950,17946,12567,1859,622,14337,17946,17946,17946,17946,3082,5123,17946,17946,17946,17946,11292,2095,8050,17946,17946,17946,17946,10920,17946,17946,17376,1022,17946,14244,12041,17946,17946,17946,17946,9148,17946,17946,17946,17946,13462,11540,17946,17946,17946,17946,17946,17946,17946,11529,17946,17946,16557,17946,17946,17946,16169,17946,17946,17946,17946,16390,12803,17946,17946,17946,17946,17946,16177,17946,12026,15891,16900,15295,17222,16960,16697,16431]],
    [78,27,[139786,17946,17946,3411,834,11226,17946,17946,17946,17946,5578,1625,17946,17946,17946,17946,14906,2484,2601,17946,17946,17946,17946,14619,17946,17946,12650,2523,16404,16728,10648,17946,17946,17946,17946,12591,13029,17946,17946,17946,17946,8229,17946,17946,17946,17946,17946,17946,17946,11679,17946,17946,16714,17946,17946,17946,17946,16312,17946,17946,17946,17946,17721,17946,17946,15812,17946,17946,17946,17625,17235,17946,17946,17720,17467,17211,16954,16693,16431]],
    [79,27,[146951,17946,12682,1633,733,13330,17946,17946,17946,17946,3871,3198,17946,17946,17946,17946,13159,2304,4775,17946,17946,17946,17946,11362,16819,17946,17946,3339,13771,17946,8382,17946,17946,17946,17946,11760,13970,17946,17946,17946,17946,5402,16737,17946,17946,17946,17946,17946,17946,16327,12168,17757,14652,17946,17946,17946,17946,17405,17946,17946,17946,17946,11535,17946,17946,17946,17946,17946,17946,17946,13994,16740,16887,17946,17704,17454,17201,16947,16690,16431]],
    [80,27,[140749,17946,17946,2689,617,10093,17946,17946,17946,17946,6496,1408,15193,17946,17946,17946,17792,2763,459,15009,17946,17946,17946,17882,13080,17946,17946,-314,14496,17946,9723,15818,17946,17946,17946,17225,7222,17946,17946,17946,17946,13309,13093,17946,17946,17946,17946,16800,14919,17946,15914,17946,16654,17946,17946,17946,17946,15196,17946,17946,17946,17946,17946,17946,17946,17946,17946,17710,14972,17946,17946,17946,17946,17946,17933,17688,17441,17192,16940,16687,16431]],
    [81,27,[128647,17946,17946,12694,2243,1133,17946,17946,17946,17946,14538,2435,3030,17946,17946,17946,17946,12921,2281,1749,17946,17946,17946,17946,17946,17946,17946,1505,3947,17946,17946,9681,17946,17946,17946,17946,15473,4872,17946,17946,17946,17946,13353,9548,17946,17946,17946,17946,17946,17946,13590,9942,17946,16973,17946,17946,17946,17946,17946,10996,17946,17946,17946,17946,16299,17946,17946,17946,17934,15398,17946,15741,17946,17946,17946,17914,17673,17429,17182,16934,16683,16431]],
    [82,27,[135329,17946,17946,7035,1488,5370,17946,17946,17946,17238,11217,2083,8168,17946,17946,17946,17946,8427,6586,11987,17731,16826,10045,17946,16992,17946,17946,1946,16482,17946,11109,15064,17177,17623,17946,17946,4782,17946,17946,17946,17946,14942,7817,17944,17528,17569,17946,17946,17946,17532,9340,17946,15497,17946,17946,17946,17946,17946,14526,17946,17946,17946,17946,14772,17946,17946,17946,17946,17946,17946,17946,14257,16348,16368,17946,17946,17897,17658,17416,17173,16928,16680,16431]],
    [83,27,[134205,17946,17946,7965,1632,4329,17946,17946,17946,17946,11551,2120,6908,17946,17946,17946,17946,9498,1865,4679,17946,17946,17946,17946,15426,17946,17946,5362,2873,17946,17946,8350,17946,17946,17946,17946,13744,8036,17946,17946,17946,17946,10660,10778,17946,17946,17946,17946,17946,17946,16555,8722,17946,15467,17946,17946,17946,17946,17946,14419,17946,17946,17946,16956,13836,17946,17946,17946,17946,17946,17946,17946,11579,17508,15072,17263,17622,17447,17204,16955,15536,16921,16678,16431]],
    [84,27,[135585,17946,17946,6821,1459,4607,17946,17946,17946,17946,11256,2087,6907,17946,17946,17946,17946,9485,1868,4413,17946,17946,17946,17946,14094,17946,17946,7806,1649,17946,17946,7154,17945,17946,17946,17946,14945,6372,17946,17946,17946,17946,12234,8052,17946,17946,17946,17946,17946,17946,17946,6158,17946,17946,15831,17946,17946,17946,17946,14281,17946,17946,17946,17946,13748,17946,17946,17946,17946,17946,17946,17946,11258,17946,17946,15851,17507,17655,17400,17229,13719,17155,16916,16674,16431]],
    [85,27,[133697,17946,17946,8391,1693,3224,17946,17946,17946,17946,12532,2230,4962,17946,17946,17946,17946,11191,2082,1836,17946,17946,17946,17946,13867,15399,17946,17946,-404,9871,17946,11469,14678,17946,17946,17946,17946,5233,15213,17946,17946,17946,17946,3214,17093,17946,17946,17946,17946,17946,17946,10948,11227,17946,17946,17946,17946,17946,17946,13513,17946,17946,17946,17946,14742,16680,17946,17946,17946,17946,17946,17946,16995,10541,17946,17946,17946,17946,17946,17345,12215,16952,17147,16910,16671,16431]],
    [86,27,[139308,17946,17946,3792,923,5924,17946,17946,17946,17946,9996,1931,8165,17946,17946,17946,17946,8378,1716,5749,17946,17946,17946,17946,10336,16163,17946,17946,-392,14828,17946,6369,16338,17946,17946,17946,17946,3386,17946,17946,17946,17946,15097,2515,17614,17946,17946,17946,17946,17946,17946,11616,12746,17946,13699,17946,17946,17946,17946,15403,17946,17946,17946,17946,14362,15772,17946,17946,17946,17946,17946,17946,17946,14813,17034,13534,17946,17946,17946,17825,14172,16998,17196,16914,16627,15617,16431]],
    [87,27,[142495,17946,16503,2277,730,6713,17946,17946,17946,17946,9306,1832,8536,17946,17946,17946,17946,8053,1657,7369,17946,16899,16732,17946,10886,15393,17946,17946,2300,13970,17946,5524,15992,17946,17946,17946,17699,3579,17946,17946,17946,17946,15031,2751,15352,17946,17946,17946,17946,17946,17946,14573,10585,17443,11506,17946,17946,17946,17946,16181,16581,17946,17946,17946,17946,11816,17946,17946,17946,17946,17946,17946,17946,16597,17946,10926,17946,17946,17946,17946,15953,15626,17159,17187,16964,16710,14708,16431]],
    [88,27,[144100,17946,14907,2460,542,6574,17946,17946,17946,17946,9421,1848,7724,17946,17946,17946,17946,8735,2672,7400,17946,17946,11367,17946,13854,15128,17946,17946,3550,13539,17946,5394,15189,17946,17946,17946,17946,3588,17228,17946,17946,17946,16048,5495,11147,17946,17946,17946,17946,17946,17946,16029,10529,17132,10669,17876,17876,17946,17946,16963,15964,17946,17946,17946,17946,11954,17946,17946,17946,17946,17946,17946,17946,17946,17760,10568,17946,17946,17946,17946,17867,14327,17799,17574,17221,17062,16269,16663,16431]],
    [89,27,[146953,17946,12397,2205,455,7101,17946,17946,17946,17946,8979,1786,7848,17946,17946,17946,17946,8615,1738,4018,17946,17946,17946,17946,11860,10609,17946,17946,7759,10788,17946,7566,12089,17946,17946,17946,17946,6118,14698,17946,17946,17946,17866,4055,8706,17946,17946,17946,17946,17946,17946,17946,10225,14391,13658,13426,17657,17946,17946,17946,16011,17946,17946,17946,17946,11159,17946,17946,17946,17946,17946,17946,17946,17946,17946,14872,13044,17946,17946,17946,17946,17266,16681,17783,17562,17339,15547,16888,16661,16431]],
    [90,27,[146953,17946,12397,2206,455,6330,17946,17946,17946,17946,9629,1875,6330,17946,17946,17946,17946,9921,1919,1529,17946,17946,17946,17946,14092,6639,17946,17946,13899,5113,17946,10697,8351,17946,17946,17946,17946,9449,11118,17946,17946,17946,17946,7522,4835,17946,17946,17946,17946,15300,17946,17946,17589,9483,14892,11773,17762,16948,16865,16573,17946,17946,17946,17946,17946,15145,13624,17946,17946,17946,17946,17946,17946,17946,17946,17946,11655,17946,17946,17946,17946,17057,17946,17946,17768,17496,17329,17107,16884,16658,16431]],
    [91,27,[146953,17946,12397,2223,420,5249,17946,17946,17946,17946,10564,1997,4053,17946,17946,17946,17946,11910,2165,433,15671,17946,17946,17946,15518,3953,17946,17946,17946,850,17946,15296,2528,17422,17946,17946,17946,14589,4583,17460,17946,17946,17946,14066,3271,10388,17946,17946,17946,17946,15761,17946,17946,8660,14267,17242,8428,17946,17946,17946,17946,12450,17069,17946,17946,17946,17946,3710,16172,17946,17946,17946,17946,17946,17946,16266,11698,17249,9853,14770,17946,17946,17946,13694,14964,16108,17537,17236,16950,12327,15636,15087]],
    [92,27,[140755,17946,17946,2704,589,2537,17946,17946,17946,17946,12908,2270,535,17946,17946,17946,17946,15093,2541,423,11069,17946,17946,17946,17946,8441,17946,10676,17946,1787,17946,17946,3669,15199,17946,17946,17946,16744,3625,16150,17946,17946,17946,16438,3482,9574,17946,17946,17946,17946,17946,16759,17946,5295,17022,17946,10344,17946,17946,17946,17946,13711,17946,17946,17946,17946,13376,14662,17946,17946,17946,17946,17946,17946,17946,17946,17946,11187,17005,17946,17946,17946,17419,17946,17946,17946,17739,17526,17309,17093,16873,16653,16431]],
    [93,27,[146953,17946,12398,2206,456,5800,17946,17946,16205,17946,11040,2514,3740,17946,17946,17946,17946,12339,2213,450,13943,17946,17946,17946,17946,3403,16101,17946,17946,850,17946,16622,2793,14553,17946,17946,17946,17946,3759,14861,17946,17946,17946,16541,3718,7900,17946,17946,17946,17946,16118,17946,17946,9116,14316,17946,7596,17946,17946,17946,17946,14218,17227,17946,17946,17946,16274,9455,17946,17946,17946,17946,17946,17946,17946,17574,17946,10922,15782,17946,17946,17946,16790,17580,17946,17946,17935,17678,17514,17300,17085,16869,16651,16431]],
    [94,27,[146953,17946,12398,2206,457,3457,17946,17946,17946,17946,12091,2181,442,17674,17946,17946,17946,15393,2511,551,9595,17946,17946,17946,17946,6917,11764,17946,17946,7230,11440,17946,5830,10624,17946,17946,17946,17946,7202,10556,17946,17946,17946,17946,7824,1809,17946,17946,17946,17946,14652,17946,17946,14588,10710,16490,10342,14474,17148,17946,17946,17946,12695,17946,17946,17946,17946,12418,9617,17946,17946,17946,17946,17946,17946,17946,14665,17587,9359,14324,17946,17946,17946,17946,12993,17603,17946,17920,17657,10954,12893,17079,16864,16648,16431]],
    [95,27,[142125,17946,16689,2606,592,494,17946,17946,17946,17946,14699,2447,533,13144,17946,17946,17946,17946,4032,969,6173,17946,17946,17946,13946,13251,10312,17946,17946,6578,10050,17946,9600,7138,17946,17946,17946,17946,10671,6140,17946,17946,17946,17946,11972,2335,11926,17946,17946,17946,17826,16280,17946,15758,9363,14677,14049,11182,17946,17946,17946,17946,12753,16538,17946,17946,17946,17524,5060,17946,17946,17946,17946,17946,17946,17946,15235,15695,14074,13096,17946,17946,17946,17545,14282,17785,17946,17946,17904,17699,17491,17282,17072,16859,16646,16431]],
    [96,27,[139680,17946,17946,3517,846,27,16292,17946,17946,17946,16631,2605,588,10634,17946,17946,17946,17946,6070,1341,1409,17946,17946,17946,17946,14015,6639,17946,17946,8108,6949,16174,15561,2794,17221,17946,17946,17946,15459,3153,14584,17946,17946,17946,17085,4005,4548,17946,17946,17946,17946,15589,17946,17946,11336,9147,17946,10187,14430,17946,17946,17946,17946,11077,17946,17946,17946,17946,11075,10734,17946,17946,17946,17946,17946,17946,17946,12557,17614,10888,14927,17946,17946,17946,17946,13972,16190,17946,17946,17889,17686,17480,17273,17065,16855,16644,16431]],
    [97,27,[139783,17946,13983,6640,1425,182,15050,17946,17946,17946,17769,2686,615,8763,17946,17946,17946,17946,7604,1588,233,16486,17946,17946,17946,15372,6037,17946,17946,9848,1725,17946,17946,3707,13356,17946,17946,17946,17946,4477,10599,17946,17946,17946,17946,6681,1744,16430,17946,17946,17946,16767,17804,17946,13464,2845,17799,17946,8969,17946,17946,17946,17946,11080,16766,17946,17946,17946,15486,7262,17946,17946,17946,17946,17946,17946,17946,10444,17315,17797,11224,17946,17946,17946,17946,12511,17246,17946,17946,16443,17867,17673,17469,17265,17058,16851,16641,16431]],
    [98,27,[125328,17946,17946,15821,2179,732,5705,17946,17946,17946,17946,10168,1946,363,14556,17946,17946,17946,17946,2933,693,1497,17946,17946,17946,17946,13819,10878,17946,17723,-196,4552,17946,17946,4786,14196,17946,17946,17946,17946,4309,7341,17946,17946,17946,17946,9826,2822,13658,17946,17946,17946,17946,17946,17946,7123,7346,17803,15190,16874,15271,17946,17946,17946,11091,13844,17946,17946,17946,17574,11457,15878,17946,17946,17278,17946,17946,14882,11258,17946,17946,17946,17946,17946,17941,15324,11561,17946,17946,17946,17946,17860,17661,17458,17257,17052,16846,16639,16431]],
    [99,27,[140319,17946,17946,3015,731,5,13215,17946,17946,17946,17946,3967,952,4771,17946,17946,17946,17946,11001,2057,9602,11843,14071,16894,11715,8705,16563,17946,17946,12664,3449,17946,17226,2973,16184,16459,12995,17946,17946,7140,9372,17946,17946,17946,17946,8273,9035,11873,17946,17946,17946,14716,15583,15150,11842,17738,17946,10424,16060,14186,17946,17946,17946,14925,17946,15589,12860,17946,17215,11192,17946,17946,17946,17946,17946,17172,15552,15998,14928,14162,17946,17946,17946,17946,17946,17946,17265,17946,10764,17946,14365,17554,17846,17648,17448,17248,17046,16842,16637,16431]],
    [100,27,[134416,17946,17946,7798,1607,247,10670,17946,17946,17946,17946,6036,1330,2344,17946,17946,17946,17946,13195,2305,483,7184,17946,17946,17946,17946,8918,11656,17946,17946,-196,10681,17946,12969,2978,17946,17946,17946,17946,14919,2866,11840,17946,17946,17946,17946,5792,4466,16755,17946,17946,17946,17946,12376,17946,11157,12462,13094,17103,16532,15018,16050,17946,17946,12968,17199,16255,17157,17946,14343,10535,17946,17946,17946,17946,17946,17946,16585,14078,11604,17946,17946,17946,17946,17946,17946,13627,17946,17598,17471,17012,11647,17098,17832,17636,17438,17240,17040,16838,16635,16431]],
    [101,27,[146524,17946,12738,2275,480,0,16125,17946,17946,17946,16793,2604,598,8021,17946,17946,17946,17946,8221,1682,267,13691,17946,17946,17946,17946,3601,11195,17946,17946,4946,13648,17946,5721,6392,17946,17946,17946,17946,10855,2522,17946,17946,17946,17946,15412,2458,13341,17429,15881,10246,17946,17946,17946,17946,10440,15210,17778,6948,17946,17251,13995,17946,17946,14588,16100,17946,17946,17946,8820,12571,17946,17946,17946,17946,17946,16485,17546,15942,17946,8844,17048,17946,17946,17946,17946,17177,17946,17946,17946,14095,10560,17946,17946,17819,17624,17428,17232,17033,16834,16634,16431]],
    [102,27,[138266,17946,17946,4636,1103,67,11835,17946,17946,17946,17946,5074,1180,2893,17946,17946,17946,17946,12668,2248,464,9990,17946,17946,13981,17476,10294,10950,17946,17946,2922,11139,17946,10826,2837,17946,17946,17946,17946,14523,2882,12249,17946,17946,17946,17946,5506,786,17563,17946,16258,17946,15946,17698,17946,12205,8415,15810,14495,9161,17946,17946,17946,17946,12519,14156,17946,17946,17946,17946,5847,16346,17212,17765,17946,17946,17946,17946,15977,15020,15489,11455,17946,17946,17946,17946,16453,17946,17946,17946,17946,12608,12102,17946,17946,17805,17613,17418,17224,17028,16830,15966,16431]],
    [103,27,[146955,17946,12399,2207,457,0,14769,17946,17946,17946,17946,2765,642,5672,17946,17946,17946,17946,10201,1954,362,10479,17946,17946,17946,17946,6196,6806,17946,17946,12166,7353,17946,9018,1886,17646,17946,17946,17946,15064,2971,12068,17946,17946,17946,17946,5380,1262,16522,17946,17946,17946,15302,11726,17946,17946,11741,14609,13165,6333,17946,17946,17946,17946,14114,13257,17946,17946,17946,17946,6701,11022,17946,17946,17946,17946,17946,17946,17946,15933,14566,9531,14914,17946,17946,17946,17946,16559,17946,17946,17946,17946,7700,11974,17946,17946,17792,17601,17409,17216,17022,16826,15733,14503]],
    [104,27,[139659,17946,17946,3535,852,28,11274,17946,17946,17946,17946,5536,1252,995,17946,17946,17946,17946,14364,2419,523,7942,17946,15428,17946,12970,14747,7534,17946,17297,7961,7218,17946,13810,2584,13228,17946,17946,17946,17946,4245,7485,17946,17946,17946,17946,9557,1996,10467,17946,17946,17946,17707,12367,17946,17946,8653,12345,17234,8178,14287,17946,17946,17946,17946,8368,17946,17946,17946,17946,13009,4160,17946,17946,17946,17946,17946,17946,17946,13130,17946,11625,11622,17946,17946,17946,17946,14994,17946,17946,17946,17946,15571,4155,17012,17946,17946,17778,17590,17400,17209,15443,16823,14015,16420]],
    [105,27,[145718,17946,13478,2325,497,2,13072,17946,17946,17946,17946,4083,977,2503,17946,17946,17946,17946,12974,2280,476,5681,17946,17946,17946,17946,10191,1957,17312,17946,17520,1186,17946,15600,2310,9352,17946,17946,17946,17946,7112,4714,17946,17946,17946,17946,12032,2698,7080,17946,17946,17946,17946,8944,16628,17946,17946,8214,17906,10243,7372,17946,17946,17946,17946,12427,13313,17946,17946,17946,17946,4993,9145,17946,17946,17946,17946,17111,17946,17946,12606,17231,11687,9004,17946,17946,17946,17946,14858,17946,17946,17946,17946,11864,6949,12883,17946,17946,17767,17579,17390,17202,16366,15624,10343,16153]],
    [106,27,[141041,17946,17687,2674,635,-39,11184,17946,17946,17946,17946,5631,1266,122,17946,17946,17946,17946,15149,2532,454,2438,17946,17946,17946,17946,13036,3739,17946,11352,17946,1763,17946,17946,3569,7164,17946,17946,17946,17946,8781,2571,17946,17946,17946,17946,14313,2985,4056,17946,17946,17946,17946,12552,16210,14986,17946,7644,17946,12743,7400,17946,17946,17946,17946,11282,14642,17946,17946,17946,17946,6018,10289,17946,17946,17946,17946,17946,17946,17946,12298,17946,8525,15541,17946,17946,17946,16918,17019,17946,17946,17946,17946,8562,15610,17946,17946,17946,17938,17754,17568,17382,17194,15582,16815,16624,16431]],
    [107,27,[140760,17946,17946,2682,629,4,10433,17946,17946,17946,17946,6229,1397,81,16360,17946,17946,17946,16613,2610,588,121,17946,17946,17946,17946,15038,2488,12337,17946,17946,2158,14593,17946,6119,4033,17946,17946,17946,17946,13116,656,14155,17946,17946,17946,17946,4345,1271,15208,17946,17946,17946,16300,10864,17946,17946,6711,17946,14770,5699,15267,17946,17946,17946,17946,7757,17946,17946,17946,17946,12086,3697,17946,17946,17946,17946,17946,17946,17946,11073,17856,16232,7702,17946,17946,17946,17946,15770,17736,17946,17946,17946,15600,4593,17561,17946,17946,17946,17924,17741,17558,13999,17187,15789,13307,16621,16431]],
    [108,27,[146618,17946,12693,2240,469,1,12123,17946,17946,17946,17946,4841,1141,78,17946,17946,17946,17946,15149,2530,457,1523,17946,17946,17946,17946,13841,2371,11569,17946,17946,5950,13099,17946,4781,3461,17946,17946,17946,17946,13306,2487,12128,17946,17946,17946,17946,4603,1569,14753,17946,17946,17946,16402,8763,17946,17946,10792,14293,17946,6126,11701,17946,17946,17946,17946,8339,17946,17946,17946,17946,12755,3296,16322,17946,17946,17946,17763,17201,17946,14586,15040,17946,7801,14832,17946,17946,17946,17171,17236,17946,17946,17946,17054,5085,15863,17946,17946,17946,17946,17910,17729,17548,16054,12899,16762,16808,16620,16431]],
    [109,27,[136215,17946,17946,6326,1370,163,6536,17946,17946,17946,17946,9463,1851,331,10655,17946,17946,17946,17946,6056,1336,145,10857,17946,17946,17946,17946,5888,9216,17946,17946,1450,10464,17946,13257,2530,12353,17946,17946,17946,17946,5166,3061,17946,17946,17946,17946,13771,2405,2096,17946,17946,17946,17946,13327,17600,17946,9685,7826,15961,16321,5299,17741,17946,17946,17946,15303,7826,17946,17946,17946,17946,11773,4105,17946,17946,17946,17946,17946,17946,17946,10652,14576,17323,10353,17946,17946,17946,17946,14996,16998,17946,17946,17946,15938,8197,17946,17946,17946,17946,17946,17897,17717,17538,17355,17174,16989,16804,16618,16431]],
    [110,27,[140760,17946,17946,2687,625,4,8338,17946,17946,17946,17946,7953,1635,255,12154,17946,17946,17946,17946,4820,1143,75,14116,17946,17946,17946,11696,8345,8686,17946,17946,6271,10374,17946,10285,2033,12965,17946,17946,17946,17946,4460,3926,17946,17946,17946,17946,12802,2384,3788,17946,17946,17946,17946,11432,15040,17946,14080,9746,16243,13880,4316,17863,17946,17946,17946,15009,8686,17946,17946,17946,17946,10866,4256,16422,17946,17946,17946,17946,17946,17946,13071,14859,15449,7633,17946,17946,17946,17946,16934,16249,17946,17946,17946,16232,6406,15540,17946,17946,17946,17946,17946,17884,17706,14829,15403,17167,16984,16801,16617,16431]]
]:[],[
    [35,27,[140669,17945,17945,10007,17945,17945,17945,17945,17861,17945,17945,17945,17945,16928,17945,17945,17945,17945,17945,17945,17945,17945,17945,14426,14821,16639,16415,15693,12732,17945,13980,17945,6352,7512,17005,12450]],
    [36,27,[140674,17945,17945,9169,17945,17945,17945,17945,17116,17945,17945,17945,17945,16053,17945,17945,17945,17945,17945,17945,17945,17945,17945,15004,14083,16902,16934,16341,12870,17945,17945,7666,15050,9734,17546,5718,16420]],
    [37,27,[135651,17945,17945,10755,17945,17945,17945,17945,15928,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,15666,16323,17762,17605,17112,14882,14531,11659,17945,17273,17711,-2653,17515,15486,11771]],
    [38,27,[133897,17945,17945,10864,17945,17945,17945,17945,14997,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17699,17945,16337,16718,17945,17945,17738,14577,14906,15394,11952,17945,15584,13166,8038,17486,10768,12193]],
    [39,27,[134353,17945,17945,10109,17945,17945,17945,17945,14608,17746,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16669,17344,17945,17945,17945,14947,15466,16062,15668,17945,11483,11798,17841,12387,12592,15973,16117]],
    [40,27,[145848,17945,13305,8732,17945,17945,17945,17945,15956,17945,17945,17945,17945,12148,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,8928,17716,17740,17945,17811,15233,17057,15845,17048,17584,-1218,17472,15596,13838,9706,15201,15086]],
    [41,27,[140695,17945,17945,5782,17945,17945,17945,17945,17945,16233,14961,17945,17945,17192,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,15227,17945,17945,17945,17945,17945,14608,17520,12128,16838,13994,17945,17945,3421,15746,13983,16918,16420]],
    [42,27,[135091,17945,17945,7169,17945,17945,17945,17945,16622,13910,17945,17945,17945,17945,17640,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,15316,16848,17412,17406,15438,15995,15813,14021,17717,8587,17233,9223,16545,15951]],
    [43,27,[136030,17945,17945,7370,17227,17920,17945,17945,16270,14495,17945,17945,17945,17945,14505,17945,17945,17945,17945,17945,17945,17945,17945,17945,15293,17945,17945,17945,17945,15968,16247,17495,17350,16899,11071,16650,15782,16158,17945,910,17821,17361,10790,14882]],
    [44,27,[134481,17945,17945,7680,17121,17459,17945,17945,17929,12542,17945,17945,17945,17945,14865,17945,17945,17945,17945,17945,17945,17945,17945,17945,16530,17945,17945,17945,17945,16571,16458,17872,17819,17457,14630,15466,10862,17945,17945,15301,17945,-248,17339,16884,16420]],
    [45,27,[133446,17945,17945,8544,15852,17945,17945,17945,17945,12080,17945,17945,17945,17945,14929,17945,17945,17945,17945,17945,17945,17945,17945,17945,17490,17945,17945,17945,17945,16617,17391,17945,17945,17945,14886,15677,16272,17699,9287,17945,17945,13609,12716,9470,16873,16420]],
    [46,27,[132937,17945,17945,8973,15179,17945,17945,17945,17945,11701,17945,17945,17945,17945,14637,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17132,17945,17945,17945,17945,15283,17551,16319,14755,17289,15709,14157,15749,13590,16556,12467,13614,16420]],
    [47,27,[133197,17945,17945,8759,14659,17945,17945,17945,17945,11148,17945,17945,17945,17945,14042,17945,17945,17945,17945,17833,17927,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,15434,16894,17282,17037,16625,16066,17945,7765,17945,17857,13301,12070,13173,16420]],
    [48,27,[132211,17945,17945,9591,13468,17945,17945,17945,17945,10270,17945,17945,17945,17945,12601,17945,17945,17945,17945,17945,17945,17945,16326,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,15079,16271,17516,17452,17098,16655,16142,15536,12959,17945,10498,17674,8113,16844,16420]],
    [49,27,[132008,17945,17945,9765,12736,17945,17945,17945,17945,9546,17945,17945,17945,17945,13384,16346,17945,17945,17945,17945,17945,17945,15993,17945,17873,17945,17945,17945,17945,17945,17945,17945,17945,17945,16544,15532,17194,17712,17506,17137,16701,17945,8068,17945,17945,12054,17458,12331,10602,16420]],
    [50,27,[131700,17945,17945,10029,11978,17945,17945,17945,17945,8776,17945,17945,17945,17945,14787,17256,15376,17945,17945,17945,17945,17945,16770,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17652,15648,17210,17708,17521,17172,16776,15373,15082,15361,17945,8194,17625,14264,13274,16420]],
    [51,27,[142481,17945,15547,5132,17945,17945,17945,9856,16006,17454,17945,17945,17945,17945,7820,17945,17706,17385,16234,17270,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16329,16834,16855,17437,17680,14948,16822,17410,8378,17781,17459,16092,14715,15087]],
    [52,27,[140722,17945,17945,2685,14059,17945,17945,17945,17945,8736,17945,17945,17945,17945,11538,10843,17945,17945,17945,17945,17945,17945,17945,15994,17945,12799,17945,17945,17945,17945,17945,17945,17945,17945,17945,16838,8515,17945,17945,17945,17728,17175,16960,16640,14240,14853,13342,17945,435,15604,17197,14069,16420]],
    [53,27,[140724,17945,17945,2685,13523,17945,17945,17945,17945,8177,17945,17945,17945,17945,12494,9098,17945,17945,17945,17945,17945,17945,17945,15712,17945,12691,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,7945,17945,17945,17945,17945,17855,17154,16976,14360,17945,6758,13801,11816,17925,15225,12899,15095,16420]],
    [54,27,[140726,17945,17945,2685,12939,17945,17945,17945,17945,7519,17945,17945,17945,17945,13589,11085,14862,17945,17945,17945,17945,17945,17945,16767,17945,10880,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,11290,14382,17945,17945,17945,17945,17945,17376,15773,16310,10694,10855,14928,12502,17898,15174,13474,16259,16420]],
    [55,27,[140727,17945,17945,2685,11956,17945,17945,17945,17945,6229,17945,17945,17945,17945,15621,5165,17945,17945,17945,17945,17775,14836,17945,17945,17945,14737,16479,17945,17945,17945,17945,17945,17945,17945,17945,17945,13719,17945,17945,17945,17945,17742,16798,17647,17308,15383,13953,12568,17882,16877,17945,11192,15503,13398,16490,16059]],
    [56,27,[140729,17945,17945,2685,17945,10822,17945,17945,17945,9662,16194,17945,17945,17945,15133,10112,16066,17945,17945,17831,15829,17838,17945,17945,17945,11997,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,13623,17945,17890,17945,17945,17945,17945,17945,17945,14013,13382,13443,17945,17945,16881,17818,8819,16792,13666,16554,16206]],
    [57,27,[128019,17945,17945,13222,12811,11463,16063,17945,17945,13629,11150,17945,17945,17945,17945,7950,17945,17945,17945,17945,17945,13562,17749,16486,17945,17945,16498,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16845,17844,17945,16216,16961,17945,15095,17228,16262,14619,12759,17085,17128,16777,16420]],
    [58,27,[128670,17945,17945,12654,5332,17945,17945,17945,17945,12783,9020,17945,17945,17945,17945,9639,13343,17945,17945,17945,17945,17945,17945,12222,17945,17945,15746,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17836,17945,17945,15856,17158,17359,17144,16819,16453,16037,15518,12948,15735,17117,16770,16420]],
    [59,27,[127138,17945,17945,14002,3675,17945,17945,17945,17945,14410,6411,17945,17945,17945,17945,12063,10521,17945,17945,17945,17945,17945,17945,11831,17945,17945,15488,17945,17945,17945,17945,17267,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16016,17390,17693,17518,17226,16248,16226,16054,15599,12564,16574,17105,16764,16420]],
    [60,27,[125953,17945,17945,15058,2470,17626,17945,17945,17945,15895,3913,17945,17945,17945,17945,14412,7260,17945,17945,17945,17945,17945,17945,11364,17274,17945,17150,17709,16215,17678,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16349,17117,17409,17241,17086,16466,16331,15360,16306,14210,16815,16543,16142]],
    [61,27,[130256,17945,17945,11284,3986,17945,17945,17945,17945,13787,5912,17945,17945,17945,17945,12432,15170,10571,17787,17945,17945,17945,17945,14572,15233,17945,17004,17526,17668,16476,17417,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16449,16881,17360,17274,17000,16662,16303,15857,15328,14151,17082,16753,16420]],
    [62,27,[126197,17945,17945,13318,3615,17945,16267,17012,17945,17945,3049,15641,17844,17945,17945,17919,11003,12499,17945,17945,16104,16330,16795,16634,16125,17945,17945,16271,17565,17643,16740,17150,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16760,16709,17342,17320,17044,17570,14906,16559,15579,14259,17072,16747,16420]],
    [63,27,[134627,17945,17945,7601,4759,17945,17945,17945,17945,12512,6345,17945,17945,17945,17945,11904,2171,16940,17945,17945,17945,17945,17945,17945,8374,17669,17945,9776,17945,17080,17014,17945,17945,16613,17945,17945,17945,17906,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17859,17603,17192,17901,17922,16301,16988,17044,16791,16427,16033,15560,14519,17061,16742,16420]],
    [64,27,[131028,17945,17945,10627,1997,17927,17945,17945,17945,15483,2517,16810,17945,17945,17945,16655,2617,12737,17945,17945,17945,17945,17945,17945,9011,16786,17945,11344,17894,16839,17589,17566,17759,16145,17945,17945,17945,17945,17257,17945,17945,17945,17945,17945,17945,17945,17945,17945,17400,17571,17945,17945,17945,16112,17127,17377,17185,16885,15966,15744,15565,15016,17051,16737,16420]],
    [65,27,[140740,17945,17945,2687,4632,17945,17945,17945,17945,12706,4784,17817,17935,17477,17945,12697,8605,17945,17944,12743,12221,17945,17945,17945,17945,17945,17945,5446,17945,17945,17945,17945,17945,15767,16788,17427,17945,17945,16878,17945,17945,17945,17945,17945,17945,17945,17945,17945,16567,17945,17945,17945,17945,17945,16508,16801,17249,17217,16038,16040,16077,15688,15524,17041,16733,16420]],
    [66,27,[133212,17945,17945,8782,2141,17945,17945,17945,17945,15040,2478,16620,17945,17945,17945,16820,6889,10780,14788,17945,17945,17945,17945,17945,11608,15487,17945,13926,13585,17945,17945,17945,17945,15596,17945,17945,17945,17945,12154,17945,17945,17945,17945,17945,17945,17945,17945,17945,15277,16017,16826,17945,17933,17945,17226,17396,17813,17720,12244,14310,15949,16443,15031,17155,16917,16677,16306]],
    [67,27,[133668,17945,17945,8402,1694,17920,17945,17945,17945,15397,2510,15403,17945,17945,17945,17945,2705,11687,14746,17945,17945,17945,17197,17945,15693,10140,17945,15689,10906,17945,17945,17945,17945,15824,17945,17945,17945,17945,11628,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,12467,17945,17945,17945,17945,17945,17945,17830,17945,14699,9959,17805,15908,17739,16205,16541,16846,16494,16206]],
    [68,27,[140743,17945,17945,2687,3268,17945,17945,17945,17945,12778,2684,17945,17945,17945,17945,15172,2497,10645,17945,17945,17945,17945,10398,17945,17945,15055,17945,14231,11498,15077,17945,16769,17074,17945,17945,17945,17945,17945,12301,16819,17945,17945,17945,17945,17945,17945,17945,17945,17945,14558,17945,17945,17945,17945,17945,17945,17945,17945,15819,14311,16219,16875,16687,14392,17595,17306,17013,16719,16420]],
    [69,27,[131028,17945,17945,10632,1999,14347,17945,17945,17945,17945,3367,11205,17945,17945,17945,17945,6263,15806,13505,11969,17945,17945,17945,17945,16268,11370,17945,17458,9776,17945,17945,17945,17945,14721,17945,17945,17945,17945,13252,16923,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17200,16577,17371,17403,17188,16903,16655,17578,17293,17005,16714,16420]],
    [70,27,[124707,17945,17945,16192,2565,9842,17945,17945,17945,17945,7171,6513,17945,17945,17945,17945,10938,12327,12130,17945,16625,14596,17945,17945,14602,13734,17945,17945,10493,17945,17945,17945,17945,13848,17017,17945,17945,17945,17204,14118,17945,17945,17945,17945,17945,17945,17351,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16007,17250,17650,17525,17276,16986,16673,17312,17281,16996,16710,16420]],
    [71,27,[137133,17945,17945,5552,1247,16631,17945,17945,17945,16419,2591,12315,17945,17945,17945,17945,5149,4083,17945,17945,17945,17945,12662,16717,17945,12473,15960,17945,9963,11913,17945,17945,17945,17945,13495,17945,17945,17945,17945,10467,15613,17945,17945,17945,17945,17945,17945,17945,17945,15317,17945,17945,17945,17945,17945,17945,17945,17945,17945,17918,14263,16570,17599,17612,17945,15929,17169,16387,16956,16988,16705,16291]],
    [72,27,[123362,17945,17945,17418,2655,7884,17945,17945,17945,17945,8825,3512,17945,17945,17945,17945,13848,2375,11351,17945,17945,17945,17945,17945,17945,3827,15992,17945,17945,9882,17945,17945,17945,17945,12476,17945,17945,17945,17945,14665,17694,17708,16539,17615,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16476,17110,17456,17349,17624,17801,17531,17256,16981,16701,16420]],
    [72,32,[132730,17945,17945,9189,1806,16500,17945,17945,17945,16719,2614,13761,17945,17945,17945,17945,6138,11612,17945,17553,12531,17945,17945,17945,15016,14605,17945,14773,12062,17945,17945,17945,17945,15240,17945,17945,17945,17945,11927,17945,17945,17945,17945,17945,17945,17945,17945,17945,17119,15644,17945,17945,17945,17945,17945,17945,17945,17945,14840,14845,16813,16936,16650,13221,17945,17945,17945,17945,7160,7132,17150,16787,16420]],
    [73,27,[122789,17945,17945,17945,2691,6200,17945,17945,17945,17945,10258,1961,16161,17945,17945,17945,17083,2646,17945,9527,16246,17945,17945,17945,17945,6285,16826,17945,17945,10435,17945,17945,17569,14772,17701,16383,17014,16595,17945,16771,17441,17533,17684,16860,17269,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16863,16874,17427,17904,17945,17782,17515,17246,16972,16698,16420]],
    [73,32,[140743,17945,17945,2688,2731,17945,17945,17945,17945,13250,2308,17151,17945,17945,17945,16288,2587,16989,14454,14125,16186,16793,15410,17945,17945,15856,17945,12835,11196,17945,15220,16487,17945,17945,17945,17945,17945,17945,11677,17500,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,16743,17018,17434,17658,17227,17485,14601,17279,16923,17584,7612,17550,17383,15871,15383,15393]],
    [74,27,[134910,17945,17945,7379,1540,13315,17945,17945,17945,17945,4056,7819,17945,17945,17945,17945,9228,6214,13048,17470,17945,14245,16914,14831,17945,15318,13763,17945,13204,8593,17945,17945,17945,17945,12794,17236,17945,17945,17945,15591,7222,17945,17945,17945,17945,17945,17945,17945,17945,17945,8891,16453,17945,17945,17945,17823,17945,17945,17945,17945,17945,8713,12904,17800,17945,17537,17644,17267,17778,17765,14141,15311,16356,15904,12627]],
    [74,32,[140744,17945,17945,2688,1521,17945,17945,17945,17945,14321,2413,14550,17945,17945,17945,17945,3323,15318,15462,11093,17945,17945,14524,15093,17945,17945,17945,14868,10264,17945,17945,15564,15957,17945,17945,17945,17945,17945,13565,16834,17297,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17600,16068,17512,17763,17280,16859,16358,16582,16943,16888,8205,17745,17367,15259,16168,15630]],
    [75,27,[140748,17945,17945,2688,616,14931,17945,17945,17945,17871,2693,8442,17945,17945,17945,17945,8372,1707,13941,17945,17945,17945,17945,5943,17945,17945,15182,17945,14870,3411,15926,17945,17945,17945,16663,12814,17945,17945,17945,17945,7172,17945,17173,15337,17945,17945,17945,17945,17945,17945,17945,11340,17945,17945,17945,17945,17945,17945,17945,17945,17945,12212,16944,17885,15358,17177,17428,17365,17242,17667,16904,17231,11572,16168,15663,15087]],
    [75,32,[128802,17945,17945,12555,2225,12261,17945,17945,17945,17945,5090,8773,17945,17945,17945,17945,8641,1747,15815,17945,17945,17945,17945,17945,17945,4425,16384,17945,13273,12430,17945,17945,17945,17945,13677,17945,17945,17945,17945,14578,17042,17090,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17030,16743,17407,17403,17186,16908,16593,17396,13850,16188,12353,17809,16104,16814,16772,16420]],
    [76,27,[122792,17945,17945,17945,2691,3917,17945,17945,17945,17945,12225,2198,11930,17945,17945,17945,17945,5361,8541,17556,17945,14211,16620,15690,16068,14479,12125,17945,17945,9678,17945,15644,16564,17945,17945,10964,17945,17945,17945,17945,11237,14963,17945,17945,17945,17945,17945,16140,17374,17945,15222,15825,17945,17945,17945,17945,17945,17945,17945,17945,17945,12876,17246,17945,17945,17945,17945,17945,16537,17002,15698,15725,17472,17213,16951,16686,16420]],
    [76,32,[132918,17945,17945,9035,1785,13935,17945,17945,17945,17945,3635,9740,17945,17945,17945,17945,7529,1581,17128,17945,17945,17945,16074,16095,17945,9753,13876,17945,14571,9550,17945,17945,17945,17945,16587,13971,17945,17945,17945,14046,17145,16408,17165,17945,17945,17945,17945,17945,17945,17761,16101,17945,17945,17945,17945,17945,17945,17945,17945,17945,16688,16328,16560,17305,17461,17261,16967,16627,17945,9905,17945,17447,16217,9084,16834,16406,15952]],
    [77,27,[131989,17945,17945,9822,1894,10032,17945,17945,17945,17945,6832,2835,17945,17945,17945,17945,14087,2396,6171,17945,17945,17945,17945,11666,17945,17945,6750,17945,17945,8929,11879,17945,17945,17945,17945,11148,17945,17945,17945,17945,12527,10940,17945,17945,17945,17945,17945,17945,16094,17945,17945,12030,17945,17945,17945,17945,17945,17945,17945,17945,17945,17477,12109,17945,17945,17945,17945,17945,17945,17122,17498,12740,17712,17459,17202,16944,16683,16420]],
    [78,27,[126389,17945,17945,14689,2438,6061,17945,17945,17945,17945,10309,1967,13892,17945,17945,17945,17945,3727,902,16888,17945,17945,17945,16115,17164,17945,3536,14524,17945,16677,6742,17945,17945,17945,17945,12525,14822,17945,17945,17945,17945,6723,17945,17945,17945,17945,17945,17945,15963,17945,14756,17945,14916,17945,17945,17945,17945,17945,17945,17945,17945,17945,13372,17945,17945,17945,17945,17945,17945,17945,16447,17484,17945,17696,17445,17192,16938,16679,16420]],
    [78,31,[119495,17945,17945,17945,5293,3614,17945,17945,17945,17945,13093,2292,12339,17945,17945,17945,17945,5048,5080,17945,17945,17945,17945,17945,17945,6393,11881,17945,17945,11640,15312,17945,17945,17945,17945,10074,17945,17945,17945,17945,14862,17654,16783,17166,17945,17945,17945,16662,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17252,17281,17945,17945,17835,16238,16874,16952,16727,16436,16045,15597,12496,17379,17063,16742,16420]],
    [78,32,[121565,17945,17945,17945,3633,5651,17945,17945,17945,17945,10970,2050,15254,17945,17945,17945,17945,2704,6753,17945,17945,17945,17945,17945,17945,6181,12697,17945,17945,12135,14125,17945,17945,17945,17945,11259,17945,17945,17945,17945,15172,17626,17602,17393,16628,17945,17945,17945,17945,17945,17863,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17539,16436,17403,17497,17312,17055,16762,16379,16050,16607,10543,17757,17426,16342,15836,15811]],
    [79,27,[129128,17945,17945,12279,2194,7149,17945,17945,17945,17945,9318,1834,14495,17945,17945,17945,17945,3219,781,17089,17945,17945,17945,15917,14706,17945,7733,12133,17945,17945,4179,17379,17945,17945,17945,16473,10119,17945,17945,17945,17945,8879,17717,17092,17089,16111,17945,17945,17945,16558,17945,17945,11766,17945,17945,17945,17945,17945,17945,17945,17945,17945,11470,17945,17945,17945,17945,17945,17228,17467,16939,17731,17621,17925,17680,17433,17182,16931,16676,16420]],
    [79,31,[117611,17945,17945,17945,6840,1849,17945,17945,17945,17945,14956,2471,9919,17945,17945,17945,17945,7086,3541,14405,17945,17945,17945,17945,17945,17945,-413,17945,17945,15125,16301,12583,17945,17945,17945,13668,16210,17945,17945,17945,14702,17545,17294,17469,17608,17698,16367,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17881,16231,17371,17504,17333,17083,17945,14454,16970,15890,15255,14618,17054,16738,16420]],
    [80,27,[122795,17945,17945,17945,2691,1369,17945,17945,17945,17945,14471,2426,7243,17945,17945,17945,17945,9306,1839,8750,17945,17945,17945,17945,17378,17945,5784,9086,17945,17945,10883,11513,17945,17752,17945,17945,9811,17945,17276,14921,17945,17901,14850,14545,16039,17241,17945,17945,17945,15603,17945,17945,13941,17945,17945,17945,17945,15348,17945,17945,17945,17945,17945,17945,14256,17945,17415,17945,17945,17918,17040,17945,17033,17945,17907,17664,17420,17173,16924,16673,16420]],
    [80,31,[140749,17945,17945,2688,617,14388,17945,17945,17945,17945,3045,7549,17945,17945,17945,17945,9220,1828,12656,17945,17945,17945,17945,5454,17945,17945,15136,17945,16301,3701,13591,17945,17945,17945,17945,11577,17945,17945,17945,17945,9043,10584,17945,17945,17945,17945,16870,17945,17945,17945,17945,11132,17945,17945,17945,17945,17945,17945,17945,17945,17945,16082,10707,17945,17945,17945,17945,16531,17276,17310,17087,16853,10069,13118,15155,15164,14047,15553,17046,16734,16420]],
    [80,32,[132587,17945,17945,9316,1825,11360,17945,17945,17945,17945,5724,5220,17945,17945,17945,17945,11782,2153,9941,17945,17945,17945,17945,11318,17945,17945,7458,17945,17945,5834,15895,17945,17945,17945,16864,12430,17945,17945,17945,17945,8295,15227,17945,17945,17945,17945,17945,17945,15490,17945,17945,12518,17945,17945,17945,17945,17945,17945,17945,17945,17945,11327,14758,17945,17945,17945,17833,17482,17287,14461,17945,17945,4143,16507,12358,17945,16922,14177,17077,16750,16420]],
    [81,27,[110963,17945,17945,17945,12463,2217,8257,17945,17945,17945,17945,8398,1704,12812,17945,17945,17945,17945,4516,1060,14602,17945,17945,17945,17945,17945,17945,-2781,14692,17945,17945,7571,16354,17945,17945,17945,17284,6424,17945,17945,17945,17945,13538,13935,17945,17945,17945,14558,17945,17945,14860,17945,17945,16087,17945,17945,17945,17945,14673,17945,17945,17945,17945,17945,17945,17945,17945,17945,15354,16960,17945,17945,17945,17881,17945,17889,17649,17408,17163,16918,16670,16420]],
    [81,31,[143191,17945,15722,2526,562,14730,17945,17945,17945,17945,2789,7262,17945,17945,17945,17945,9391,1850,12077,17945,17945,17945,17945,5135,15915,17945,17945,17945,16210,3832,11635,17945,17945,17945,17945,11458,17945,17945,17945,17945,10716,9023,17945,17945,17945,17945,16889,17945,17945,17945,17945,10729,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,9230,17945,17824,17821,17839,17907,17769,17653,17718,15624,10627,15858,16024,16274,15865,15152,17172,16850,16483,16142]],
    [82,27,[117127,17945,17945,17945,7244,1520,17945,17945,17014,10560,13662,9252,4138,17945,17945,17945,17945,14835,2465,17357,8739,12803,17945,17945,17945,17945,5559,11905,17945,17945,13936,14657,12227,17945,17945,16046,15771,14093,13738,17547,17945,17945,13592,15090,17945,17945,17266,15914,17945,14696,16060,17945,17945,16728,17945,17945,17945,17945,15852,16015,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,13689,17945,17945,17945,17945,17945,17871,17634,17396,17154,16912,16667,16420]],
    [83,27,[122798,17945,17945,17945,2691,617,16520,17945,17945,17945,16428,2592,3325,17945,17945,17945,17945,12719,2256,2863,17945,17945,17945,17945,13514,17945,17945,-184,16112,17945,17318,3776,17094,17945,17945,17945,15853,8122,17945,17945,17945,17945,10903,12813,15871,17500,17945,17945,17945,17945,13434,17945,17945,10969,17945,17945,17945,17945,17945,16688,17945,17945,17945,16319,12920,17945,17945,17945,17945,17945,17945,17945,16335,17945,9723,16896,17843,17854,17619,17384,17146,16906,16664,16420]],
    [83,31,[129486,17945,17945,11968,2159,7540,17945,17945,17945,17945,8979,1787,15021,17945,17945,17945,17945,2812,647,17945,17945,17945,17945,15146,15079,17945,7649,12519,17945,17945,3730,17945,17945,17945,17945,15876,10634,17945,17945,17945,17945,8386,16061,17945,16636,17541,17945,17945,17945,15236,17945,17945,12427,17945,17945,17945,17945,17945,17945,17945,17945,17945,11730,16456,17945,17945,17945,17945,17945,17945,14495,17856,17160,11241,15081,16496,16631,16055,15697,16431,12349,16746,16362,15951]],
    [84,27,[124838,17945,17945,16085,2557,573,17588,17945,17945,17945,15464,2514,3801,17945,17945,17945,17945,12282,2208,3061,17945,17945,17945,17945,12831,17355,17945,1924,15222,17945,17062,3829,16456,17945,17945,17945,16343,7645,17945,17945,17945,17945,11390,8453,17945,17945,17945,17945,17945,17945,12556,17945,17945,12774,14649,17945,17945,17945,17945,17426,17945,17945,17945,17641,10902,17945,17945,17945,17945,17945,17945,17945,17945,17945,11852,13600,17231,17681,17514,17285,17251,17137,16900,16661,16420]],
    [85,27,[125030,17945,17945,15912,2543,569,17045,17945,17945,17945,15954,2554,2711,17945,17945,17945,17945,13247,2312,1163,17945,17945,17945,17945,14538,15112,17945,3942,13088,17945,17945,5059,13925,17945,17945,17945,17945,5790,17945,17945,17945,17945,13942,4702,17945,17945,17945,17945,17945,17945,13124,15004,17945,17945,10478,17945,17945,17945,17945,16883,17945,17945,17945,17945,11875,17945,17945,17945,17945,17945,17945,17945,17945,17945,12500,14261,17945,17774,17732,17532,15854,17360,16244,16867,16327,16415]],
    [85,30,[119174,17945,17945,17945,5565,1250,14955,17945,17945,17945,17945,2714,3313,17945,17945,17945,17945,12499,2459,6107,17945,17945,15779,17945,17945,14761,17945,594,17945,17945,13386,12507,14629,17681,17945,17945,12439,15967,16003,17707,17724,17599,8135,17945,17945,17945,17945,17945,17945,13334,17497,17945,16195,17055,17731,17230,17945,17889,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17205,17585,16976,17414,17309,17137,16892,17433,17532,17258,16980,16702,16420]],
    [85,31,[122796,17945,17945,17945,2691,1362,17945,17945,17945,17945,14478,2427,7291,17945,17945,17945,17945,9267,1833,8960,17945,17945,17945,17945,17945,9928,17945,4596,17945,17945,10347,11386,17945,17945,17945,17945,7755,17802,17945,17945,17945,16177,5698,17945,17945,17945,17945,17945,17945,16144,14911,17945,14244,15615,17945,17945,17945,17945,17584,17945,17945,17945,17945,15540,17945,17945,17945,17945,17945,17945,17945,17945,17326,14901,16520,17410,17376,17138,16575,16237,16026,16353,13641,17010,16716,16420]],
    [86,27,[124603,17945,17945,16298,2575,579,15757,17945,17945,17945,17124,2642,623,17945,17945,17945,17945,15127,2580,349,14970,17945,17945,17945,17945,12124,17945,6301,10145,17945,17945,8626,10136,17945,17945,17945,17945,7710,14857,17945,17945,17945,17945,4221,13655,17945,17945,17945,17945,17945,16810,11118,17945,17945,11113,16861,17945,17945,17945,15457,17945,17945,17945,17945,17209,11129,17945,17945,17945,17945,17945,17945,16779,17945,17945,11613,15594,17513,17945,17876,15158,16623,17300,16988,16725,16441,16059]],
    [86,30,[114789,17945,17945,17945,9190,1809,11074,17945,17945,17945,17945,5964,1319,15126,17945,17945,17945,17829,2695,610,14908,17945,17945,17945,17945,17945,17945,-243,11713,17945,17945,7388,16089,17945,17945,17945,17175,7036,17945,17945,17945,17945,12910,11473,17945,17945,17945,17945,17945,17945,12468,17945,17945,16311,17128,17945,17945,17945,17040,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17358,17111,17829,17869,17698,16526,16912,17143,17789,17519,17248,16974,16698,16420]],
    [87,27,[126491,17945,17945,14604,2430,531,16832,17945,17945,17945,16147,2569,1322,17945,17945,17945,17945,14482,2432,522,15633,17945,17945,17945,17243,6993,17945,17945,3895,17945,17945,8115,8825,17945,17945,17945,17945,9582,12898,17945,17945,17945,17945,6265,9315,17945,17945,17945,17945,17945,17945,13298,15217,17945,12017,13300,17945,17945,17945,17945,16099,17945,17945,17945,17945,10073,16617,17945,17945,17945,17945,17945,17945,17945,17945,13101,12343,16930,17945,17654,17945,15424,17565,17340,17078,16795,16653,16420]],
    [87,30,[121822,17945,17945,17945,3439,827,15195,17945,17945,17945,17655,2679,1652,17945,17945,17945,17945,14219,2408,513,17802,17945,17945,17945,15276,17238,17945,-170,14417,17945,17945,5703,14546,17945,17945,17945,17945,5866,17945,17945,17945,17945,13537,15762,14250,14534,17945,17945,17945,17945,15939,17945,17945,13587,17697,17688,17073,17191,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17098,16869,17468,17459,17264,17636,17773,17507,17239,16967,16695,16420]],
    [88,27,[125912,17945,17945,15121,2477,547,15812,17945,17945,17945,17075,2638,597,17160,17945,17945,17945,15857,2550,1342,12961,17945,17945,17945,17945,7099,17945,17945,3375,17945,17945,9308,7484,17945,17945,17945,17945,10952,12047,17271,17945,17945,17945,7823,8468,17945,17945,17945,17945,17945,17945,13187,15507,17945,12922,13072,17945,17945,17945,17945,16406,17945,17945,17945,17945,11310,17945,17945,17945,17945,17945,17945,17945,17945,17945,15801,11613,17945,17945,17945,17945,17265,16638,17553,17329,17104,15503,16650,16420]],
    [89,27,[140756,17945,17945,2689,619,5848,17945,17945,17945,17945,10042,1930,7598,17945,17945,17945,17945,8871,1775,4803,17945,17945,17945,17945,11193,3474,17945,17945,15797,17945,14834,3375,7920,17945,17945,17945,17945,8625,13424,17945,17945,17945,17945,5519,17337,8599,17945,17945,17945,14867,17945,17945,17945,17945,10859,11531,16024,16921,17945,17945,17945,17945,17945,17945,17945,10542,17832,17945,17945,17945,17945,17945,17945,17945,17945,17945,11697,15622,17945,17945,17945,17945,17945,17758,17540,17319,14787,16873,16648,16420]],
    [89,30,[123693,17945,17945,17126,2635,600,15656,17945,17945,17945,17217,2649,1144,17945,17945,17945,17945,14663,2448,528,16269,17945,17945,17945,16662,14110,17945,3864,11886,17945,17945,7767,11708,17945,17945,17945,17945,6373,16881,17945,17945,17945,16036,3525,17341,17945,17945,17945,17945,17945,13869,13660,17945,17945,12449,16753,17945,17945,17945,16629,17945,17945,17945,17945,13028,17945,17945,17945,17945,17945,17945,17945,17945,17945,16049,14298,17436,17945,17945,17470,16934,17433,17280,16992,12180,17067,17220,16955,16689,16420]],
    [90,27,[141941,17945,16860,2615,594,5201,17945,17945,17945,17945,10593,2001,5841,17945,17945,17945,17945,10378,1979,2413,17204,17945,17945,17945,13989,2388,13170,17945,17945,17673,17945,4249,8956,17869,14662,10901,17945,16841,11427,17945,17945,17945,17945,8267,13636,11848,17945,17945,17173,15537,15482,17945,17945,17945,14709,9934,17945,17258,15659,17945,17945,17945,17945,17945,17945,12904,15550,17945,17945,17945,17945,17945,17945,17945,17945,17945,11320,17945,17945,17945,17945,17945,17945,17945,17744,17527,17309,17089,16868,16645,16420]],
    [91,27,[140756,17945,17945,2690,619,4422,17945,17945,17945,17945,11262,2084,4741,17945,17945,17945,17945,11346,2185,229,17728,17945,17945,17945,15430,2518,11546,17945,17945,17945,15906,7712,1463,16360,17945,17945,17945,15116,5585,17945,17945,17945,17945,13014,3048,13737,17945,17945,17945,17945,9552,17945,17945,17945,17945,11863,5874,17945,17945,17945,17945,15229,17945,17945,17945,17945,11744,8360,17945,17945,17945,17945,16517,17945,17731,17945,17851,15038,5982,17559,17444,17870,17648,17651,17581,17440,17126,16800,16738,16320,15636,15087]],
    [91,30,[126494,17945,17945,14601,2431,531,15451,17945,17945,17945,17404,2662,605,15936,17945,17945,17945,16967,2635,591,17945,17945,17945,14876,12407,17945,7205,17945,11073,17945,17945,6943,16254,11221,17945,17945,17945,8052,15394,17945,17945,17945,17945,3700,17945,15902,15968,17945,17945,16077,15936,15562,17945,17945,9600,17506,17945,17945,17945,14921,17945,17945,17945,17945,17165,16411,17945,17945,17945,17945,17945,17945,17945,17945,17945,16718,17945,17945,17945,16816,17443,17945,17945,17803,17151,17945,17715,17459,17202,16944,16683,16420]],
    [92,27,[132524,17945,17945,9380,1833,326,17225,17945,17945,17945,15793,2540,565,15321,17945,17945,17945,17531,2674,606,10008,17945,17945,17945,17945,6581,12921,17945,10817,13560,17945,15456,2690,11903,17945,17945,17945,17945,4850,15047,17945,17945,17945,17733,3603,15501,10736,17945,17945,17945,15606,17945,14218,17809,17945,11980,10604,17086,17443,17178,17331,17489,17622,17706,17945,17945,12388,15277,17945,17945,17945,17945,17945,17945,17945,17945,17945,11096,16409,17945,17945,17945,17945,17945,17945,17925,17715,17277,17290,17075,16858,16640,16420]],
    [93,27,[136292,17945,17945,6259,1358,1027,17945,17945,17945,17945,14369,2415,523,16542,17945,17945,17945,16417,2594,579,10497,17945,17945,17945,17945,6183,8358,17945,17945,12257,17945,13220,3073,10466,17945,17945,17945,17945,6307,13431,17945,17945,17945,17945,5074,6996,17945,17945,17945,17945,12037,15108,17945,17945,17945,16150,4184,15439,17945,17945,17945,15315,17009,17945,17945,17945,17821,6994,17945,17945,17945,17945,17945,17945,17945,17945,17945,13479,11764,17945,17945,17945,17510,17828,17945,17945,17910,17701,16168,17280,17068,16853,16638,16420]],
    [93,29,[122802,17945,17945,17945,2692,619,11813,17945,17945,17945,17945,5096,1185,11547,17945,17945,17945,17945,5390,1235,7207,17945,17945,17945,17945,9095,17945,17945,-167,16959,17945,16441,3620,13443,17945,17945,17945,17945,4420,15959,17945,17945,17945,16412,3848,11912,17945,17945,17945,17945,17945,17945,8726,17945,17945,11647,15121,17510,17277,17327,17945,16376,17945,17945,17945,17945,11092,17945,17945,17945,17945,17945,17945,17945,17945,17945,13752,14750,17945,17945,17945,17945,16144,17945,17945,17783,16872,17462,17622,17385,17146,16906,16664,16420]],
    [94,27,[132032,17945,17945,9796,1890,347,14863,17945,17945,17945,17945,2697,618,11948,17945,17945,17945,17945,4991,1171,5534,17945,17945,17945,17945,10383,6346,17945,17945,7577,17945,17893,4972,5604,17945,17945,17945,17945,11632,6738,17945,17945,17945,17945,11820,2018,13871,17945,17945,17945,17834,12133,17945,15159,16186,17945,10330,8547,17945,17945,17945,17945,12675,17862,17945,17945,17945,16780,2422,17004,17945,17945,17945,17945,17698,17208,17149,17945,12555,8480,14716,17945,17945,17945,15543,16626,16698,17894,17688,17334,16035,13996,13928,14986,13816]],
    [94,29,[131741,17945,17945,10042,1922,358,17097,17945,17945,17945,15908,2549,568,15595,17945,17945,17945,17280,2657,600,10523,17945,17945,17945,17945,6161,14377,17945,8839,16075,17945,12081,3053,14225,17945,17945,17945,17945,3742,16468,17945,17945,17945,16338,3387,10147,17945,17945,17945,17945,14595,17945,12740,17214,17945,14870,6293,17945,17945,17945,17945,15135,17945,17945,17945,17945,13132,12331,17945,17945,17945,17945,17945,17945,17945,17945,17945,10081,15157,17945,17945,17945,17033,17884,17945,17945,17945,16047,17841,17610,17374,17139,16900,16662,16420]],
    [95,27,[123972,17945,17945,16876,2618,595,9901,17945,17945,17945,17945,6669,1435,7261,17945,17945,17945,17945,9008,1794,305,17591,17945,17945,17945,15469,5064,17945,17945,2404,17945,17945,10686,2455,17026,17945,17945,17945,15849,3162,16156,17945,17945,17945,16872,3128,7583,17945,17945,17945,17945,16697,17945,12773,12583,17945,15329,7103,17945,17945,17945,17945,13919,16813,17945,17945,17945,17945,4469,17558,17945,17945,17945,17945,17945,17945,15295,17945,17476,7001,17945,17945,17945,17945,16401,17945,17945,17945,17879,17500,17469,17263,17054,16844,16633,16420]],
    [95,29,[113432,17945,17945,17945,10345,1964,2663,17945,17945,17945,17945,13116,2293,480,17120,17945,17945,17945,15894,2553,565,11131,16379,17945,17945,17945,17631,17945,-113,5465,17945,17945,17945,3350,14323,17945,17945,17945,17188,3681,14310,17945,17945,17945,17945,3767,13059,17945,17945,17945,17945,17945,12500,11228,17945,17945,14287,13944,17806,17945,17945,17945,12763,17945,17945,17945,17945,11887,17945,17945,17945,17945,17945,17945,14927,17945,17945,16270,16626,17945,17784,15834,17592,16055,17945,17945,17945,17945,17945,17827,17597,17364,17131,16896,16659,16420]],
    [96,27,[122805,17945,17945,17945,2692,620,7998,17945,17945,17945,17945,8240,1678,4177,17945,17945,17945,17945,11712,2141,426,12823,17945,17945,17945,17945,4426,17945,17945,-136,17945,17945,14832,3329,11207,17945,17945,17945,17945,6111,10818,17945,17945,17945,17945,7158,1692,17945,17945,17945,17945,15529,17945,17945,6273,17945,17945,10107,11344,17945,17945,17945,17945,12151,17945,17945,17945,17945,13043,8681,17945,17945,17945,17945,17945,17945,14976,17945,17945,11373,12508,17945,17945,17945,15671,17945,17012,17945,17945,17864,17662,17459,17253,17048,16840,16630,16420]],
    [97,27,[122822,17945,17945,17930,2691,619,7183,17945,17945,17945,17945,8922,1777,2408,17945,17945,17945,17945,13285,2313,485,10266,17945,17945,17945,17945,6372,16717,17551,110,16065,17945,17945,3842,8075,17945,17945,17945,17945,8663,7667,17945,17945,17945,17945,10223,2287,13182,17945,17945,17945,17429,17772,17945,4457,17945,17945,13900,6995,17677,17945,17945,17945,13926,15172,17945,17945,17945,16894,4977,16701,17945,17945,17945,17945,17945,15796,16153,17945,16667,8993,15605,16776,17821,17933,16879,15539,17945,17945,17945,17849,17650,17448,17245,17041,16835,16629,16420]],
    [97,29,[140373,17945,17945,2977,718,1025,17945,17945,17945,17945,13986,2585,2834,12934,17786,17801,17945,16999,3410,1196,15678,10100,17945,17945,17945,11862,4653,15771,14763,17945,17833,13228,3094,8934,17299,17945,17945,17945,8663,9440,17945,17945,17945,17945,9000,8998,17945,17831,15362,13445,14886,16320,17906,17945,17945,17945,4444,17945,17945,17945,17945,15247,17100,17327,16263,17945,17945,10816,17945,17945,17945,17945,17945,17945,17945,17945,17217,11279,17945,17945,17945,17945,17945,17945,17945,17945,15724,17945,9468,17532,17945,17799,17572,17345,17117,16886,16653,16420]],
    [98,27,[111113,17945,17945,17945,12344,2203,455,12726,17945,17945,17945,17945,4364,1040,5431,17945,17945,17945,17945,10453,1988,6093,5387,17945,17945,17945,17945,15511,17945,-108,4282,17945,17945,17945,4789,8685,17787,17945,17945,17945,7901,5604,17945,17945,17945,17945,11306,7771,16726,14417,14472,17945,17945,17945,10816,13069,17945,17945,12185,13850,16547,17605,17909,17945,9048,17904,17847,16780,17945,16957,16821,13669,14582,17727,17317,17000,17886,15459,17945,17945,17945,17945,16773,12597,15635,16736,17945,17945,17945,17945,17945,17835,17637,17437,17237,17035,16831,16627,16420]],
    [99,27,[122807,17945,17945,17945,2691,621,5424,15923,17945,17945,17945,12149,5470,8627,5929,12612,17662,17945,17945,5132,8193,5292,17945,17945,17945,9239,14591,11281,13109,9153,17945,17945,16059,3455,17158,12883,16222,11035,17945,16481,12526,15996,9996,17945,17945,12261,10423,12606,17945,17945,15584,16050,16258,10775,16691,17945,17945,8798,15798,14687,17945,17945,17160,15698,17574,16574,13330,15102,17945,12286,17945,17945,17945,17945,17945,16163,16751,14074,17945,12545,17945,17945,17945,17945,17945,17945,17945,17945,9445,17945,14844,17881,17820,17625,17427,17229,17028,16827,16624,16420]],
    [99,28,[122806,17945,17945,17945,2692,620,6597,17945,17945,17945,17945,9415,1846,1109,17945,17945,17945,17945,14454,2428,6729,3783,16424,17710,17752,17945,8284,16661,17945,68,16091,17945,17945,3840,13941,15792,12501,17945,17945,10844,13830,13535,16786,17945,17945,9885,8195,12392,17945,17266,17028,17914,17811,13447,11413,17945,17945,9251,13291,17945,17945,17945,16603,14049,17891,17945,17945,13549,15998,11000,17945,17945,17945,17945,17945,17945,17854,15710,14044,12895,17945,17945,17945,17945,17945,17945,17945,17627,12772,17945,11998,17945,17906,17697,17489,17277,17066,16851,16637,16420]],
    [100,27,[122305,17945,17945,17945,3070,741,9194,15910,16901,13338,17570,14047,2466,540,14875,17945,17945,17945,17945,2700,617,17578,9549,11260,14103,17902,16405,13527,17945,3215,11806,17945,17945,8962,1747,15354,17945,17945,17945,17945,1932,10418,17945,17945,17945,17945,6586,11013,12302,17945,17945,15657,15991,15850,11920,15472,17945,17945,8705,16701,14349,17945,17945,17029,15751,17601,16522,13304,15026,17044,13438,17945,17945,17945,17945,17565,15398,14890,17945,17945,10959,17945,17945,17945,17945,17945,17945,17945,17153,10139,17945,14793,17945,17807,17613,17417,17221,17022,16823,16622,16420]],
    [101,27,[129605,17945,17945,10713,3017,3405,9345,17945,17945,14182,14255,11144,2069,4504,17945,17945,17945,17945,11552,2122,420,17945,14889,11661,17432,17945,8165,12273,17945,9178,13667,15542,17784,4783,3498,17945,17945,17945,17945,16485,70,15641,17246,17945,17945,15396,3360,14406,16357,11991,17945,17945,14026,15583,15747,15559,16728,17945,6473,17454,16651,15946,14461,17945,17945,17945,14158,17945,17945,8890,14879,17945,17945,17945,17919,14657,17945,17945,17945,17945,8123,16947,17945,17945,17945,17945,17945,17945,17446,17740,12766,12118,17945,17945,17793,17601,17407,17213,17016,16819,16621,16420]],
    [101,28,[123513,17945,17945,17629,2012,882,6502,17945,17945,17945,17945,9520,1860,332,17945,17945,17945,17945,15154,2489,546,7026,17945,17945,17945,17945,9057,12910,17945,3809,12833,17945,17945,6209,4737,17945,17945,17945,17945,12091,2996,17945,17945,17945,17945,14700,3154,7292,17945,17945,17945,17945,16881,17945,7713,15434,17945,16513,6937,14630,17945,17945,17945,17945,11935,17945,17945,17945,17945,8740,13403,17945,17945,17945,17945,17945,17087,16714,17945,17945,7555,17945,17945,17945,17945,17945,17945,17945,17945,17945,12772,11308,16448,17945,17877,17672,17468,17260,17053,16834,16633,15775]],
    [102,27,[122808,17945,17945,17945,2692,620,4215,17945,17945,17945,17945,11448,2106,418,13539,17945,17945,17945,17945,3726,899,1310,17945,17945,17945,17945,14012,3239,17945,17945,1090,17945,17945,12981,3737,9705,17317,17945,17945,17945,7263,6847,17945,17945,17945,17945,11000,1987,17945,17945,13940,12656,17945,17945,17945,9200,17945,16892,15694,4196,17945,17945,17945,17945,13994,14108,17945,17268,17945,17945,6331,15976,17945,17945,17945,17493,14960,17945,17945,17945,17945,6216,17425,17945,17945,17945,17945,17945,17945,17881,16509,13546,10600,17945,17945,17780,17589,17398,17205,17011,16815,16618,16420]],
    [102,28,[122807,17945,17945,17945,2692,621,5508,17945,17945,17945,17945,10339,1968,371,16214,17945,17945,17945,16717,2615,588,5140,17945,17945,17945,17945,10656,11694,17945,4441,11134,17945,17945,9196,1876,17716,17945,17945,17945,14191,3229,14487,17945,17945,17945,17835,3622,3924,17945,17945,17945,17945,17514,17945,9076,11333,17945,17945,12320,9618,17945,17945,17945,17945,11674,17945,17945,17945,17945,12023,10939,17945,17945,17945,17945,17945,17945,14980,17945,17945,12988,14936,17945,17945,17945,17945,17945,17945,17945,17945,15260,10773,17462,17945,17945,17863,17660,17458,17145,17046,16839,16630,16420]],
    [103,27,[130354,17945,17945,11231,2073,411,8555,17945,17945,17945,17945,7779,1608,245,17945,17945,17945,17945,15153,2490,546,5016,17945,17945,17945,17945,10762,2613,17945,17945,5994,17945,17945,8938,2964,14106,14644,17945,17945,17945,5785,14053,12554,17945,17945,17945,9365,1610,17945,17945,15551,14610,17945,14217,15169,14139,17830,17945,12341,3759,17945,17945,17945,17945,13547,14454,17945,17945,17945,17945,6254,10786,17945,17945,17945,17945,16634,17945,17945,17945,16336,8298,12245,17945,17945,17945,17945,17490,17945,17945,17945,17945,7770,16481,17945,17945,17767,17578,17388,17198,17005,16811,16259,16244]],
    [103,28,[116232,17945,17945,17945,7996,1635,257,17111,17945,17945,17945,15900,2549,569,9115,17945,17945,17945,17945,7320,1543,217,14818,17945,17945,17945,17945,3924,17945,17945,-301,13642,17945,16950,4075,9204,17945,17945,17945,17945,7825,6794,17945,17945,17945,17945,10278,4142,10753,17427,17945,17945,17945,17945,17945,6084,12911,17866,17945,6658,17945,16788,17945,17945,14554,14146,17945,17945,17945,17945,6718,17945,17945,17945,17464,17030,17945,17445,17644,17558,13354,15109,17945,17945,17945,17945,17945,17945,17945,17945,17945,9098,17613,17945,17945,17945,17848,17649,17447,17244,17041,16835,16628,16420]],
    [104,27,[127205,17945,17945,13978,2372,513,5725,17945,17945,17945,17945,10155,1944,363,13733,17945,17945,17945,17945,3573,864,22,17927,17945,17945,17945,15171,2494,14915,17945,3905,16955,17945,14257,3400,13593,12143,15507,17810,17945,11104,10588,16369,12662,17945,17945,14434,2589,13835,17377,15610,16132,16083,15630,17105,11292,15882,17945,17945,4140,13686,17945,17945,17945,16091,11884,17945,17945,17945,17945,9906,9087,16247,17933,17945,17938,17945,17945,16516,16706,17945,11673,9983,17945,17945,17945,17945,17945,17945,17945,17945,17945,8152,16620,17945,17945,17939,17755,17567,17379,17190,16999,16808,16614,16420]],
    [105,27,[130900,17945,17945,10764,2015,389,7455,17945,17945,17945,17945,8697,1787,203,14920,17945,17945,17945,17945,2742,527,716,17945,17945,17945,17945,14560,2439,12238,17945,9112,14019,17153,17945,1476,4101,17945,17945,17945,17945,11191,2601,15796,17945,17945,17945,16763,3295,2313,17945,17945,17945,17945,13014,10933,17945,13271,17945,17945,11957,3900,15580,17945,17945,17945,14623,12105,17945,17945,17945,17945,8868,6459,17945,17945,17945,17945,15390,17001,17055,17945,17945,14416,4208,17945,17808,17945,17945,17210,17754,17667,17305,17667,12731,10088,17667,17722,17925,17742,17449,16910,17183,16993,16690,15783,15811]],
    [106,27,[130840,17945,17945,10816,2021,394,7103,17945,17945,17945,17945,8991,1785,308,14307,17945,17945,17945,17945,3125,757,1,17746,17945,17945,17945,15336,2508,11094,17945,10047,12768,17945,17945,1984,3016,17945,17945,17945,17945,12157,2821,14236,17945,17945,17945,17883,3675,1054,17789,17945,17945,17945,14278,9967,17390,13643,17945,17945,12713,3968,17524,17397,15691,16584,16898,12989,17741,17945,17945,17945,9218,14120,11765,16639,17945,17945,17945,17945,17945,17945,17945,9228,10212,17945,17945,17945,17945,17945,17945,17945,17945,16580,10770,15742,17945,17945,17945,17911,17730,17546,17361,17175,16989,16800,16610,16420]],
    [107,27,[131015,17945,17945,10666,2004,386,6827,17945,17945,17945,17945,9223,1819,319,13743,17945,17945,17945,17945,3565,863,22,16768,17945,17945,17945,16215,2580,9742,17945,11375,11906,17945,17563,3521,1362,17945,17945,17945,17945,13263,3038,12772,17945,17945,17945,17945,4819,1308,16181,17945,17945,17945,15698,9055,16599,16130,15568,17945,13945,4075,13455,17945,17945,17945,17945,9527,17945,17945,17945,17945,11046,5139,17945,17945,17945,17945,15836,16171,17945,17945,17945,17393,2114,17945,17945,17945,17945,17597,17945,17945,17945,17945,14436,5481,15901,17945,17945,17945,17737,17717,17535,17353,17142,16983,14838,11727,14171]],
    [108,27,[131663,17945,17945,10115,1932,362,6466,17945,17945,17945,17945,9528,1860,334,12769,17945,17945,17945,17945,4335,1035,58,14836,17945,17945,17945,17945,2728,5174,17945,17945,7825,17945,17833,4560,1185,14157,17945,17945,17945,17945,3699,7555,17945,17945,17945,17945,8417,2108,11056,17945,17945,17945,17945,7863,13931,17945,15519,17945,16769,5010,8383,17945,17945,17945,17945,10292,16489,17945,17945,17945,15690,4066,17945,16749,13435,17945,17945,17098,17945,17945,17945,17945,6397,12679,17945,17945,17945,17398,17945,17945,17945,17945,17945,5487,17945,17945,17945,17945,17945,17884,17706,17525,17344,15927,16978,16793,16607,16420]],
    [109,27,[120675,17945,17945,17945,4356,1039,58,15684,17945,17945,17945,17195,2647,603,3290,17945,17945,17945,17945,12254,2202,449,5027,17945,17945,17945,17945,10755,3564,17945,17945,341,17945,17945,12841,3051,7204,17945,17945,17945,17945,9161,2149,17002,17945,17945,17945,14993,3347,2710,17454,17945,17945,17945,13660,14391,17945,6713,17067,17460,16230,2890,15819,17945,17945,17945,16139,9596,17945,17945,17945,17945,9750,7478,17435,17945,17945,17945,17945,17945,11786,17945,17945,17945,5835,17945,17945,17945,17945,16696,17945,17945,17945,17945,12911,10689,17945,17945,17945,17945,17945,17871,17694,17515,17336,17154,16973,16790,16605,16420]],
    [110,27,[122811,17945,17945,17945,2692,621,4,16774,17945,17945,17945,16205,2573,578,3602,17945,17945,17945,17945,11984,2171,438,4761,17945,17945,17945,17945,10983,2313,17945,17945,1010,17945,17945,13435,2997,5122,17945,17945,17945,17945,11330,2204,13546,17945,17945,17945,17945,3634,1267,14394,17945,17945,17945,17945,9738,17945,10131,13770,17945,17644,4787,11160,17945,17945,17945,17945,7628,17945,17945,17945,17945,14194,3535,17945,17945,17076,15433,17945,17945,16655,15849,17945,17945,6383,16104,17945,17945,17945,16077,17945,17945,17945,17945,17945,4004,17945,17945,17945,17945,17945,17945,17858,17683,17505,17287,17148,16968,16786,16604,16420]],
    [111,27,[128594,17945,17945,12759,2248,471,2188,17945,17945,17945,17945,13213,2301,486,6335,17945,17945,17945,17945,9644,1879,338,6968,17945,17945,17945,17945,9108,1810,16922,17945,4750,17945,17945,11102,2770,11708,15208,13078,17945,17945,12122,2334,15312,17945,17945,17945,17945,3073,123,15728,17945,17945,17945,16920,6997,17945,13047,15375,17945,15624,4587,10549,17945,17945,17945,17945,6731,17945,17945,17945,17945,16339,3377,13148,17945,17945,17552,16037,16104,17945,17063,17945,17945,7329,11892,17945,17945,17945,17945,16952,17945,17945,17945,17945,7953,11010,17945,17945,17945,17945,17945,17945,17846,17671,17495,17240,17142,16963,16783,16602,16420]],
    [113,26,[126185,17945,17945,14888,2457,543,3,14869,17945,17945,17945,17945,2754,502,66,15352,17945,17945,17945,17504,2670,609,1,12209,17945,17945,17945,17945,4785,2540,17945,17945,3487,17945,17945,10278,2439,4156,17945,17945,17945,17945,12156,2102,9421,17945,17945,17945,17945,7359,1055,8329,17945,17945,17945,17945,8551,12462,17945,9622,17945,17945,13598,1685,12487,17945,17945,17945,17945,4971,16610,17945,17945,17945,15528,3452,9099,17945,17945,17945,17945,13394,17042,13455,17945,17945,17063,2080,14787,17945,17945,17945,15945,14794,17945,17258,17945,17945,7190,7473,17494,17604,17495,17207,17896,16862,15237,17412,16782,17069,15005,15422,15163,15086]],
    [113,27,[125766,17945,17945,15262,7314,-8285,3218,16608,17945,17945,17945,17084,2638,625,-52,17690,17945,17945,17945,15412,2511,622,-141,14951,17945,17945,17945,17945,2702,4146,17945,17945,4330,17945,17945,13344,-1218,6049,17945,17945,17945,17945,8081,1812,17355,17945,17945,17945,15002,3184,879,15531,17945,17945,17945,16269,5633,16111,17945,12516,17945,17945,6687,3669,17945,17945,17945,17945,10046,13998,17945,17945,17945,17945,6495,4912,17945,17945,17945,17945,12715,17200,17945,17945,17945,17945,-371,14695,17945,17945,17945,16029,17729,17945,17945,17945,17747,6141,8207,17893,17945,17945,17941,17611,17945,17821,17649,17477,16203,16627,16303,16400,15949,15811]],
    [114,26,[120112,17945,17945,17945,4810,1132,77,10747,17945,17945,17945,17945,5983,1318,143,11498,17945,17945,17945,17945,5364,1228,106,8614,17945,17945,17945,17945,7734,2571,17945,17945,-207,17945,17945,13514,3262,1202,17945,17945,17945,17945,14866,2714,5743,17945,17945,17945,17945,9658,2328,4638,17945,17945,17945,17945,11111,13026,17945,6874,17945,17945,12468,5787,10836,17945,17945,17945,17945,7065,14458,17945,17945,17945,16990,4147,7694,17945,17945,17945,17945,16254,17945,10274,17945,17945,15166,5295,16263,17945,17945,17945,14803,15835,17945,17945,17945,17945,6218,11058,17945,17945,17945,17945,17945,16582,16144,17564,17097,15035,17080,16916,16752,16587,16420]],
    [115,26,[122813,17945,17945,17945,2692,622,5,11887,17945,17945,17945,17945,5041,1174,90,11827,17945,17945,17945,17945,5092,1186,91,8245,17945,17945,17945,17945,8039,1654,17234,17945,707,17945,17945,14313,3175,866,16092,17945,17945,17945,16056,3287,2990,17945,17945,17945,17945,13262,2449,112,16972,17945,17945,17945,15843,7158,17945,11031,12936,17945,17945,6061,5148,17945,17945,17945,17945,11767,9001,17945,17945,17945,17945,9707,2138,15819,17945,17945,17945,17945,14972,14615,14192,17945,17945,9288,8313,17945,17945,17945,17945,12827,17945,17945,17945,17945,14104,3097,16153,17945,17945,17945,17945,17945,15321,16968,17555,17395,17236,17074,16912,16749,16585,16420]],
    [115,27,[125503,17945,17945,15499,2509,561,265,16510,17945,17566,17820,5939,11407,2100,417,14201,17945,17945,17945,17945,3210,780,7542,16015,10785,15134,15096,7886,11855,13742,17255,8221,11128,17945,17945,7631,1641,15361,17945,14153,11473,13512,13518,5035,17315,16188,15634,17945,17630,3351,7665,13074,16992,16478,13011,11423,15352,16692,11759,17443,17945,15236,5499,11428,17018,16083,13871,17945,9534,16642,15358,17945,17945,17945,8164,8301,17044,17342,16508,13331,14785,17864,16972,17945,17945,14861,7344,17945,17945,9623,17945,16125,17945,17945,17945,17945,17945,8187,11546,17945,17945,15093,14237,17945,17945,17945,17945,17797,10151,17459,17288,17116,16944,16770,16596,16420]],
    [116,26,[123310,17945,17945,17489,2662,612,4,11412,17945,17945,17945,17945,5433,1235,112,10629,17945,17945,17945,17945,6081,1339,147,6291,17945,17945,17945,17945,9678,1887,15262,17945,436,17255,17945,16634,3631,1073,12527,17945,17945,17945,17945,4430,1140,16236,17945,17945,17945,15973,3289,657,12068,17945,17945,17945,17945,6062,17945,12463,10646,17945,17945,9517,2614,16028,17945,17945,17945,15738,4087,17945,17945,17945,17945,14466,3437,8792,17945,17945,17945,17945,15237,16747,12704,17035,17945,13702,4573,16552,17945,17945,17945,15346,14425,17945,17945,17945,17945,6997,7756,17945,17945,17945,17945,17945,17612,14754,17702,16844,13026,17229,17068,16908,16746,16584,16420]],
    [117,26,[141721,17945,16418,3123,754,6861,12078,2267,17945,17945,17945,6504,7593,3243,17945,6817,11023,15495,16573,16531,2600,805,17069,17142,10104,11151,17393,14395,7358,2336,15248,15227,15190,16319,14482,5103,7354,12922,17665,10986,17492,13745,9149,16411,2597,14368,17945,17945,17945,3178,9274,17945,15792,9678,17945,17945,7868,9283,17678,14791,15674,17945,8163,14773,8964,17945,17945,16898,11017,17323,15875,7322,17770,17945,13000,9683,17945,17945,17945,17945,11848,8847,16526,17945,17945,17945,10275,16078,17945,14656,14715,17945,17945,17945,17945,7533,15154,17945,17945,17945,17945,17945,17945,17945,6458,17945,17945,17945,14995,17691,17536,17379,17222,17063,16904,16743,16582,16420]],
    [117,27,[138252,17945,17945,4655,1105,69,12013,15186,17945,13466,9011,5726,16323,2635,2942,15420,17945,17945,17945,12720,2251,468,17945,10177,15934,15063,5800,17128,12488,7127,4625,17945,17945,17945,16487,3038,252,17945,17945,17945,11774,6890,17945,9853,9750,14291,15088,17945,17945,3480,13201,10603,17945,17945,12298,15088,14827,8136,12322,17945,17945,17945,3611,17764,12680,17641,15711,16170,14106,10474,14097,17945,17945,17945,6692,14326,17945,17057,15797,16684,16667,16565,15483,9214,17945,17945,14002,15248,17945,17945,17945,15718,15719,14099,17945,17945,14327,12280,17945,17945,17945,17945,17945,17945,17945,7871,15983,17855,17182,17774,17607,17441,17273,17105,16935,16764,16593,16420]],
    [119,27,[115956,17945,17945,17945,8232,1670,4143,10416,17945,15301,11359,9962,11767,6332,9049,13308,12286,13496,14092,17937,10464,1986,5005,6690,16455,17945,16759,12724,12196,10970,7891,17945,2968,15885,15855,15728,4425,4733,17945,17783,15035,11924,13047,7400,13799,12579,14644,17945,17945,12918,2827,8783,17945,16119,8271,17945,17945,17841,9404,9118,15678,16673,17945,5915,12308,16782,17872,13322,16502,14878,14192,11423,17945,17945,17945,7315,8482,17945,17945,17945,17945,15528,14558,11435,16432,17917,17945,7643,17384,16894,16990,16953,16908,17160,16838,14242,17945,17945,6934,17945,17945,17945,17945,17945,17945,17945,17762,7468,17945,12992,17913,17751,17588,17424,17259,17093,16926,16758,16590,16420]],
    [120,25,[115874,17945,17945,17945,8301,1681,275,11967,15132,17945,9599,7397,14907,5900,5580,1350,12857,17945,17945,17945,17945,4424,1055,62,17945,17945,17945,8199,10114,12544,6153,5929,9664,16788,17945,17945,17215,3241,323,17945,17945,14594,9315,15432,7410,5837,9184,17945,17945,17945,17945,8029,1953,17945,12470,15624,15636,14048,11125,5551,11021,17945,17945,17945,17945,3877,16508,14367,9423,17945,17945,13897,13216,13628,12730,12017,17945,16854,14955,12277,17945,17945,16152,12422,10575,14611,16680,17945,17945,11503,17407,16378,16317,16317,16415,16068,14708,15325,11115,17945,17945,17945,17945,17945,17945,15429,11689,13346,17945,17945,17862,14711,17580,17438,17295,17151,17006,16861,16715,16568,16420]],
    [121,27,[120279,17945,17945,17945,4675,1110,70,6674,17945,17945,17945,17945,9353,1835,327,3216,17945,17945,17945,17945,12319,2208,453,12863,-100,17887,17945,17945,17945,4390,10504,17945,2408,10247,17945,17945,11652,2340,17311,4335,17945,14889,15850,15934,2928,8791,17945,17945,17945,17945,8137,1746,15341,11831,15428,15917,10830,17945,17945,11320,8217,17945,17945,15863,3360,17945,13436,13448,16965,17945,7741,15474,17629,17945,17945,17521,4414,12376,13085,16242,17945,17945,17945,15824,10223,17628,17945,17945,5278,17945,17945,15496,16467,14447,17428,17945,17945,17945,17945,7487,13132,17945,17945,17945,17945,17945,17945,17209,13261,17945,9436,17945,17889,17729,17569,17407,17246,17082,16917,16753,16587,16420]],
    [122,25,[112303,13620,17450,17945,13430,4169,998,5267,6868,17945,17945,17945,11333,7220,5743,3465,9555,9313,13879,17945,17945,14655,2444,533,17945,7566,17392,14444,15104,3597,10452,17945,7544,4900,17152,17378,17945,8736,1802,5377,17945,17945,17945,17945,8386,4611,6476,9587,17945,17945,17945,15096,3519,11818,7493,17945,17945,17945,4264,17890,15417,3564,14688,17945,17945,14305,2017,17945,17945,17945,14040,11913,10143,17945,7266,17613,17945,17945,8776,13669,17243,16101,16165,10912,17945,17945,6260,17945,17945,17945,9150,17734,16183,16384,16324,16207,16116,16763,14547,10605,17748,17586,14275,17945,17945,17945,17945,17945,17945,5940,15253,17945,17839,17700,17561,17422,17281,17139,16997,16854,16710,16565,16420]],
    [123,27,[116756,17945,17945,17945,7569,1571,236,3994,16821,17945,17836,17945,12712,2267,428,27,15851,17945,17945,17945,17049,2638,599,1,17888,13643,13006,13949,17181,11731,6378,17033,12327,1353,17554,17945,15683,3502,682,16267,14317,17935,17945,17945,4244,1210,13657,17945,17945,17945,17945,3536,991,9712,16427,16981,17945,17364,10460,13895,15434,5426,17945,17945,14643,4027,17490,11042,17677,15641,15712,10516,17945,14033,17031,16733,17945,7335,14128,10641,17945,17945,16698,13869,17945,12978,17560,17945,17945,4707,17602,17153,16829,16468,14011,16785,17945,17945,17945,17945,9314,14989,16680,15201,17945,17945,17945,16845,17945,17945,17945,6889,16333,17945,17865,17709,17550,17392,17232,17071,16910,16747,16365,16420]],
    [124,25,[103460,17945,17945,17945,17945,3780,910,6307,8280,12102,16345,14169,14446,14479,3766,3872,8126,17945,10245,10511,15860,17931,4478,1347,10947,17466,9957,15618,7165,7999,17945,17945,17945,-1714,4742,17945,17945,14447,2877,6438,12115,14563,17701,17751,16723,5214,3844,17945,10306,15427,15815,15446,9301,2056,17945,13603,15426,17861,12749,11612,11089,17945,6037,14925,17945,17945,4222,10202,17945,17945,17945,9034,15434,14551,11790,14473,15426,17945,13602,3379,17945,17945,17945,17099,13597,12040,17945,17945,6566,17486,17945,8568,17945,17945,17150,14500,16451,16258,16206,16165,16217,14765,9533,16218,17945,17945,17945,17945,17945,17945,17945,7908,12347,17945,17816,17680,17543,17406,17266,17128,16988,16847,16705,16563,16420]],
    [125,27,[122815,17945,17945,17945,2692,623,6,6660,17945,17945,17945,17945,9365,1837,328,1216,17945,17945,17945,17945,14333,1877,767,4,9542,17945,17945,17945,17945,6974,1487,14182,17945,858,16220,17945,17945,3809,1133,7435,17945,17945,17945,17945,8445,1942,7438,17945,17945,17945,17945,8766,2120,15867,1092,17945,17945,17945,15279,8740,17664,8283,15048,17945,17945,6973,1294,17945,17945,17945,17945,9985,10297,17945,11945,17945,17945,17945,3562,17945,12963,14306,16426,11517,17945,17945,16803,17945,17945,12971,4004,17945,17945,17945,16518,11933,17329,17945,17945,17945,17945,7814,17425,14166,14984,17945,17945,17945,17945,17945,17945,17945,6036,15730,17945,17945,17842,17688,17533,17376,17219,17061,16902,16742,16581,16420]],
    [126,25,[110540,17945,17945,17945,12855,2259,476,4,10031,17945,17945,17945,17945,6570,1448,110,270,17945,17945,17945,17945,14949,2469,543,2,17350,13929,14984,11723,11980,13278,12795,10675,14907,-2970,17945,17945,17945,6096,1289,4577,17945,17945,17945,17945,10545,2418,650,17847,17945,17945,17945,14415,3000,794,10927,16412,17364,17945,12038,14337,12854,15538,2160,17945,17945,17091,5344,9851,11871,17945,17945,14398,15246,7640,17945,12752,16345,17945,16954,3641,8238,17945,17945,17945,16536,13256,16643,16322,11359,13598,17945,10631,11223,17945,17945,17945,17050,10284,16597,17945,17945,17945,13469,6354,14785,17945,17945,17945,17945,17945,17945,17945,10316,9983,16497,17794,17660,17526,17390,17254,17116,16979,16840,16701,16561,16420]],
    [127,27,[123101,17945,17945,17683,2675,617,5,5777,17945,17945,17945,17945,10114,1937,363,-1,16873,17945,17945,17945,16125,2568,576,2,6354,17945,17945,17945,17945,9630,1879,10683,17945,3842,13190,17945,17945,6723,1712,10457,10261,17945,17945,17945,12345,2617,4136,17851,17945,17945,17945,11993,2381,4733,17945,12517,13905,15049,17811,10693,15726,10625,14029,16911,17945,9786,2395,13795,17945,17249,15841,17945,5747,12260,17945,17945,17945,17945,5854,4879,16714,17829,15449,16416,16287,15793,13049,17134,17945,17945,7582,7350,17945,17945,17945,17945,17937,14739,12995,17945,17945,17416,6466,12839,17945,17945,17945,17945,17403,17945,17450,17945,13531,7663,16463,17945,17945,17945,17820,17669,17515,17361,17206,17051,15458,16737,16579,16420]],
    [128,24,[109583,17945,17945,17945,12827,2995,723,8,6356,17945,17945,17945,17945,9625,1872,340,0,11242,17945,17945,17945,17945,5582,1260,120,6436,5704,17945,17945,17945,17945,4839,8809,17945,-63,2559,17945,17945,17769,6881,1407,6364,13076,17945,17945,17945,13001,2809,2181,17797,11106,17945,17945,16664,5688,1270,10949,17326,14564,9260,17316,16997,17365,9575,3027,14952,17945,17945,11282,1599,17945,10743,17331,17945,17945,6573,14137,17236,10607,14786,17945,14038,2345,17945,13534,16890,17945,13936,17945,15022,11027,11982,17945,17945,6044,17945,16114,12631,17945,17945,13751,17783,14519,15834,15606,17945,3054,17945,17945,17945,17945,17945,17945,13623,11874,17945,17924,8197,17680,17557,17434,17309,17184,17058,16933,16805,16677,16549,16420]],
    [129,27,[131433,17945,17945,10315,1959,373,2,10283,17945,17945,17945,17945,6363,1382,166,3460,17945,17945,17945,17945,12107,2184,445,0,10523,17945,17945,17945,17945,6173,1356,4984,17945,17945,8207,17945,17835,4210,950,2889,17945,17945,17945,17945,11876,2686,1987,17945,17945,17945,17945,13137,2920,836,10337,17945,17945,17945,17945,5984,4407,16051,17945,17945,17945,12495,3627,2249,17599,17945,17945,17945,12945,3877,16798,17945,17945,17945,14763,3743,4968,17945,17945,17945,17945,11856,11051,17945,17945,17945,17945,6896,4709,17945,17945,17945,17945,11518,17121,17945,17945,17945,15523,6573,10074,17945,17945,17945,17945,14951,17945,17945,17945,17945,9654,9376,17945,17945,17945,17945,17799,17649,17499,17346,17195,16111,16887,16732,16576,16420]],
    [130,24,[107666,17945,17945,17945,15403,2503,559,5,4163,17945,17945,17945,17945,11498,2109,423,2,8257,17945,17945,17945,17945,8036,1649,260,-4,8777,17945,17945,17945,17945,7607,1586,14750,17945,-1755,8149,17945,17945,12057,2573,4238,13298,15743,14750,17307,17945,5625,1392,7152,17945,17945,17945,17945,8639,2055,7132,13445,16853,13179,10090,17097,15037,15809,10654,5770,16642,17905,16478,3644,3998,17945,17945,17945,17945,11202,2772,12816,17945,17945,17945,17945,4453,6300,12254,17945,17945,12233,17708,17945,13782,7556,17115,17945,17945,3429,17945,16995,11884,17945,17945,14038,17272,12718,17945,17945,14194,7356,14691,17945,17945,17945,17945,17945,10181,17606,17945,17945,6096,17782,17661,17540,17418,17295,17173,17049,16924,16799,16673,16547,16420]],
    [131,27,[122817,17945,17945,17945,2692,623,6,3612,17945,17945,17945,17945,11971,2165,442,2,12676,17945,17945,17945,17945,4412,1053,62,530,17945,17945,17945,17945,14683,2448,534,17626,17945,1511,17945,17945,13268,2927,748,9407,17945,17945,17945,17945,7250,1451,6814,17945,17945,17945,17945,8815,2101,550,14688,17945,17945,17945,16737,3496,11572,17945,9592,17945,17945,11365,3339,6414,17945,17945,17945,17945,9917,5104,17945,17945,17945,17945,11783,3213,7350,17945,17945,17945,17945,9390,17502,14511,16484,17945,16382,6191,7582,17945,17945,17945,17945,10903,16426,17945,17945,17945,17388,3807,10297,17945,17945,17945,17762,15927,17101,17945,17945,17945,7715,7951,17945,17945,17945,17945,17452,17779,17630,17483,17332,17183,17031,16880,16728,16574,16420]],
    [132,24,[122649,17945,17945,17945,2819,665,8,-5,14876,17945,17945,17945,17945,2696,622,5,385,17945,17945,17945,17945,14815,2457,540,2,-3,17713,17945,17945,17945,15372,2508,555,13210,17945,1344,15761,17945,17945,4409,1251,136,15737,17945,17945,17945,16477,3121,734,6841,17945,17945,17945,17945,9420,1808,99,9504,17945,17945,17945,17945,6716,6081,16419,9353,15038,17945,17945,6275,2576,11057,14544,17945,17945,17945,8069,6195,13008,17945,17945,17945,17103,2472,17022,5445,16687,15974,13351,17719,11174,15820,17945,17945,17945,9895,2544,17945,17945,14881,15274,17945,13332,14746,16493,17945,17945,12567,15371,7844,14880,17945,17945,17945,17945,17945,13572,17945,17945,4117,17879,17762,17642,17523,17404,17282,17161,17039,16917,16793,16670,16545,16420]],
    [133,27,[123731,17945,17945,17107,2636,604,6,2763,17945,17945,17945,17945,12710,2247,470,2,10556,17945,17945,17945,17945,6146,1348,152,-5,14561,17945,17945,17945,17945,2941,698,13750,17945,1744,16551,17945,17108,3711,1103,3838,17945,17945,17945,17945,11416,2430,524,16884,17945,17945,17945,15711,3061,437,5178,17945,17945,17945,17945,10883,5423,16123,10853,14035,17945,17945,7576,1890,10812,17945,17945,17945,17945,5926,7340,17945,17945,17945,17945,10076,1914,9475,17639,17945,17945,17945,9894,14886,13948,17945,17945,15936,5979,6419,17945,17945,17945,17945,11472,14499,17945,17945,17945,17466,4899,7202,17617,17945,17945,17945,17945,13623,17945,17945,17945,10881,6326,14167,17945,17945,17945,15764,17710,17759,17612,17467,15897,17171,17023,16873,16722,16572,16420]],
    [135,24,[118615,17945,17945,17945,6051,1324,149,-2,10907,17945,17945,17945,17945,5857,1299,137,-3,12984,17945,17945,17945,17945,4170,999,54,-7,11575,17945,17945,17945,17945,5309,1220,11440,17945,-67,12596,17945,17945,9310,2320,612,10246,17945,17945,17945,17945,6190,1480,833,17945,17945,17945,17945,14318,2818,408,1552,17945,17945,17945,17945,13850,2979,17945,8992,7788,17945,17945,14344,3698,919,17366,17945,17945,17945,14875,3190,7981,17945,17945,17945,17945,8921,1704,6562,17945,17945,17945,17945,9852,17740,10741,13339,17945,17945,9762,3056,15237,17945,17945,17945,16489,6687,17311,17945,17945,17945,14773,2440,10378,17945,17945,17945,17945,17945,13349,16146,17945,17945,8487,7895,17945,17848,17732,17616,17499,17382,17263,17145,17025,15323,16590,16664,16542,16420]],
    [135,27,[113761,17773,17945,17909,8815,3027,733,9291,17945,7129,15216,5068,16364,5735,12505,11963,562,4080,17945,17945,17945,17031,2636,600,7933,17945,15473,8320,8060,13909,14726,7896,10252,-20,15903,17945,17945,17945,4925,784,17945,10186,15165,8900,16223,7706,17945,11789,5521,8373,16993,17945,17945,5656,5889,16336,17423,11034,13220,14404,12226,11956,2404,16931,17945,17945,17945,4377,12802,11242,16737,11112,17536,17945,9983,10288,10514,17945,14417,17945,10770,11669,17282,15614,14122,15625,14009,13073,17665,13627,8745,17569,17872,13825,12200,17945,17945,17945,14810,11124,10693,16583,17945,17945,13155,16707,16444,16395,16512,15978,14439,17945,15721,9770,17945,17945,16281,17945,17945,17945,17945,17945,8176,13475,17945,17882,17579,17595,17451,17306,17160,17013,16867,16718,16569,16420]],
    [137,24,[126210,17945,17945,14871,2456,544,6,-4,14876,17945,17945,17945,17945,2696,623,5,-3,15596,17945,17945,17945,17289,2653,607,4,-3,12908,17945,17945,17945,17945,4233,1013,1911,17945,17945,4538,17945,17945,9231,2142,379,6435,17945,17945,17945,17945,9278,2036,455,13460,17945,17945,17945,17945,3632,972,68,14103,17945,17945,17945,17281,3677,2103,15667,17945,14012,17945,15634,5506,1687,7405,17945,17945,17945,17945,8405,2158,15283,17945,17945,17945,16490,3675,1096,12707,17945,17945,17945,17812,4709,11802,17945,17945,17945,17200,4261,3306,15999,17945,17945,17945,15392,7170,17945,17945,17945,17945,11907,2960,12291,17945,17945,17945,17945,11245,17945,17945,17945,17945,8723,4921,17945,17941,17828,17713,16365,17483,17368,17251,17135,17016,14674,16780,16661,16540,16420]],
    [137,27,[102717,17945,17945,17945,15614,6235,1395,1786,11800,14801,13342,11770,10931,10347,12444,-533,10453,16136,12655,11111,10661,12171,13358,5530,2968,17644,17945,494,13656,17867,8142,14712,7043,17326,-4848,15716,17945,17945,13670,2799,1870,17945,14460,14371,12938,11884,14939,-2401,17875,14656,13514,12306,16311,9946,8243,9559,17945,10089,11842,17945,11810,12949,14224,8463,7371,17945,17945,17945,4841,12596,16040,11180,16761,11893,15149,17243,12683,9219,10326,17945,17945,10170,15978,14583,10806,17945,15404,14306,15582,13705,10150,15986,17945,14264,12041,16489,13054,17945,17945,15699,16322,12384,9126,17945,17945,13779,16910,16439,16467,16319,16318,16586,15638,14825,11662,17945,17945,13228,17945,17945,17945,17945,17945,17945,7733,13686,17945,17861,17720,17578,17436,17293,17149,17005,16860,16714,16567,16420]],
    [139,27,[110387,13426,17884,17896,14515,4681,1112,82,2392,12959,17945,17880,17831,17945,5379,1495,8750,-4863,13313,9952,17945,17814,17176,4817,1141,8762,15095,16883,-2842,16074,17015,16288,3397,11328,16708,-656,14125,17830,17945,9976,2070,8028,16150,17945,8693,9209,17945,12714,11143,30,11982,17945,17945,17945,10272,1974,16088,13640,12592,5303,17945,17945,10993,11583,15456,4786,16084,17945,16772,2908,13130,17945,14282,10353,17364,15536,13350,1918,16363,17945,17945,17909,4477,14540,15318,14601,11162,16691,16921,13036,16028,13900,10353,17945,15919,9079,17945,15724,12977,17945,17945,15380,16601,14786,5348,17945,17945,15342,16658,16402,16414,16319,16280,16391,16044,11856,17197,17945,10442,17945,17945,17945,17945,17945,17945,17945,6257,14975,17945,17841,17701,17562,17422,17280,17139,16996,16854,16709,16566,16420]],
    [141,27,[112580,17945,17945,17945,10737,2073,740,7040,10295,15198,14820,12186,11151,7503,9583,7993,10,7721,17945,17945,17945,17945,3749,903,38,9341,14106,16079,14347,13029,8879,10602,7514,12062,17786,-372,17945,13636,17563,5862,1528,9935,12551,17380,15609,13360,8989,13956,2180,5955,17945,17945,17945,17945,6301,1605,4089,11884,17441,17516,17945,9393,9736,10486,17194,6423,14514,17945,17945,4913,3294,13391,17244,17057,14444,16182,10224,11529,17473,4949,17443,17945,17945,3161,11064,17945,17945,16500,10361,15444,14876,9245,17945,16524,17945,10628,4120,17945,17945,17945,17945,13138,12083,17945,17945,9916,13622,17945,9117,17945,17945,17945,13743,16667,16252,16275,16243,16189,16239,7470,16248,17945,17945,17945,17945,17945,17945,17945,10694,9113,17945,17820,17684,17546,17407,17269,17128,16989,16847,16706,16563,16420]],
    [143,27,[117255,17945,17945,17945,7162,1507,214,0,8615,17945,17945,17945,17945,7737,1647,146,59,9675,17945,17945,17945,17945,6861,1466,195,615,6740,17938,17883,17945,17945,8846,1768,9106,17945,498,8236,17945,17945,15335,2988,241,3859,17945,17945,17945,17945,11109,2496,638,10378,17830,17945,17945,17945,6182,1514,7966,15762,11669,8739,17247,17559,11807,15330,9077,6083,17687,17945,17945,5073,475,12526,17585,17945,17945,17945,4751,8133,15187,14539,17724,16622,15329,3093,12543,14207,11345,17079,16187,15692,16027,11848,12803,17876,17945,12662,3116,12329,17646,17945,17945,17945,11358,10480,16087,17945,17945,17945,4595,12691,17921,12176,17945,17945,17945,14196,17853,17945,11048,17945,3816,17945,17945,17945,17945,17945,17945,15537,12238,17063,17945,9088,17801,17666,17531,17394,17256,17119,16981,16841,16701,16561,16420]],
    [145,27,[118566,17945,17945,17945,6091,1331,904,-1498,8815,17945,17945,17945,17945,8190,1668,270,-1,7636,17945,17945,17945,17945,8837,1115,610,10129,4705,10324,13424,17012,17945,13602,2344,8961,17945,1834,8864,17945,17945,14002,2768,1470,11554,10469,17067,17925,17656,6895,5651,3165,17297,12075,16622,17777,17776,5305,1356,10492,12970,11139,14061,15984,17875,8495,14166,10225,6677,17884,17945,17945,4077,5092,17918,13598,13777,12659,14583,10426,8804,17730,17913,17945,16737,10564,2007,10390,17203,11393,17769,17945,13228,14854,11552,13134,17945,17945,12814,5932,14001,15708,15573,14159,15998,16226,16171,12987,17638,17945,17945,2956,9591,17945,17945,17945,17108,15974,13474,17945,17945,11740,17945,13455,12306,11891,17945,17945,17945,17945,17945,17945,17945,14796,5567,17945,17915,17783,17649,17515,17381,17245,17109,16973,16836,16317,16560,16420]],
    [147,27,[110991,17945,17945,17945,12465,2216,463,5,154,17945,17945,17945,17945,15018,2473,548,420,-465,17134,17810,17945,17721,12555,5503,1248,117,13393,7689,14818,9004,17945,16110,8891,1814,15398,17945,-137,11059,17945,17945,8045,1815,6551,13189,12154,16026,15397,15042,9542,2472,10450,13106,16040,17063,13588,16321,2987,190,17466,14371,10226,12533,15315,16831,7599,17746,8738,11147,14378,17945,12988,2432,6453,17945,13689,17853,17945,12063,3687,9585,17945,17945,17945,17945,6981,1645,12608,16506,12021,17945,16559,13320,15533,12622,11537,17942,17945,10711,11750,14909,5587,17945,17945,17945,12238,17489,15885,16311,15899,16596,3286,11600,17945,17945,17734,16526,16480,14732,13745,17945,17945,13599,16163,8225,15037,16187,17945,17945,17945,17945,17945,17945,17945,1558,17048,17945,17895,17765,17632,17501,17367,17235,17099,16966,16829,16694,16557,16420]],
    [149,27,[123448,17945,17945,17369,2653,611,7,-4,10555,17945,17945,17945,17945,6147,1345,154,-2,9098,17945,17945,17945,17945,7342,1542,223,-3,4312,17945,17945,17945,17945,11376,2099,417,12270,17945,2628,15440,17945,17945,4396,1248,137,10579,17945,17945,17945,17945,5950,1420,187,14548,17945,17945,17945,17598,3410,539,17,11933,17945,17945,17945,17945,5416,1375,17945,10720,13274,17945,17945,9075,2198,6191,17945,13719,14552,16924,17945,2330,12238,13800,17945,17945,17945,8304,2023,6182,17945,17945,17870,16241,9502,10935,13886,15763,17945,17945,13776,3376,5425,17945,17945,17945,17945,9986,10133,17945,17945,17945,17945,8103,2625,17945,17945,16357,13024,17670,13446,17945,17945,17945,17945,8542,16238,5979,15623,17945,17945,17945,17945,17945,17945,17945,13960,3966,17945,17945,17876,17746,17617,17486,17355,17223,17091,16958,16824,16690,16556,16420]]
]);
inner_patterns = concat(hood>0?[
    [103,27,[142163,17946,16662,2600,591,3,10926,17946,17946,17946,17946,5825,1295,133,16706,17946,17946,17946,16265,2580,577,-2,17946,17946,17946,17946,15154,2492,11389,17946,17946,3715,13090,17946,6798,1699,17946,17946,17946,17946,14751,2875,8393,17946,17946,17946,17946,8648,1460,8248,17946,17946,17946,17946,8208,17946,17946,12129,9906,17084,11212,4354,17946,17946,17946,17946,14303,6535,16452,17946,17946,17946,17185,-2618,8567,17946,17946,17946,17946,14799,17946,17946,8100,15108,11922,9327,6887,17946,17946,17946,17946,11341,11618,17946,17946,17946,8306,8262,15471,16166,17022,16826,16629,16431,16431,16431,16431,16431,16431,16431,16431,16431]],
    [104,27,[139588,17946,17946,3589,867,30,9603,17946,17946,17946,17946,6906,1472,197,14745,17946,17946,17946,17946,2790,696,-104,15595,17946,17946,17946,17331,2663,10825,17946,17946,1823,13347,17946,8629,1745,16513,17946,17946,17946,16166,3159,6787,17946,17946,17946,17946,10070,1797,6456,17946,17946,17946,17946,12552,14577,17946,11360,9699,17188,12427,4847,17946,17946,17946,17946,14376,6431,16707,17946,17946,17946,15027,2253,7979,17946,17946,17946,17946,16919,17714,16723,5640,17203,12599,8373,12279,17946,17946,17946,17384,8877,15820,17946,17946,17946,8306,8262,15471,15400,17208,17016,16823,16627,16431,16431,16431,16431,16431,16431,16431,16431,16431]],
    [105,27,[140759,17946,17946,2685,626,4,9053,17946,17946,17946,17946,7358,1545,222,13324,17946,17946,17946,17946,3888,938,38,13281,17946,17946,17946,17946,3924,7507,17946,17946,6490,9525,17946,10943,2143,12207,17946,17946,17946,17946,4923,2720,17946,17946,17946,17946,13448,2788,635,17946,17946,17946,17946,14031,8998,17946,17946,8618,15602,14093,7400,8938,17946,17946,17946,17946,10120,11640,15408,17946,17946,17946,9298,1912,14015,17946,17946,17462,15810,17835,17844,16670,15949,16050,11382,10907,15265,17945,17945,14490,17946,17946,17946,17946,16646,13125,360,17766,15703,15623,17201,16722,16819,16625,16431,16431,12225,12474,16375,16431,16431,16431,16431]],
    [106,27,[141761,17946,17024,2631,601,3,9109,17946,17946,17946,17946,7314,1537,219,13100,17946,17946,17946,17946,4068,975,47,12869,17946,17946,17946,17946,4250,6580,17946,17946,8136,8329,17946,11402,2221,11371,17946,17946,17946,17946,5577,2029,17946,17946,17946,17946,14067,2965,662,17047,17946,17946,17946,14725,8160,17946,17946,9822,14908,14395,7636,8475,17946,17946,17946,17946,10414,9449,17946,17946,17946,17946,8772,1203,13490,17946,17946,17946,17427,14129,16789,15943,13014,14024,12062,12282,12589,17301,17945,17287,17946,13452,17946,17946,17946,16004,-1184,15427,17754,13586,17382,15427,17005,16815,16624,16431,14192,9948,16431,16431,16431,16431,16431,16431]],
    [107,27,[125328,17946,17946,15652,2522,565,2,16542,17946,17946,17946,16412,2588,584,1127,17946,17946,17946,17946,14149,2397,516,-3,17037,17946,17946,17946,15973,5986,17946,17946,-100,2765,17946,17946,10077,2090,17757,17946,17946,17946,14889,3030,5638,17946,17946,17946,17946,10518,2273,2861,17946,17946,17946,17946,17178,17946,17946,1245,6043,17946,16714,7363,15523,17946,17946,17946,17703,4326,13976,17946,17946,17946,17198,4651,8976,17946,17946,17946,17946,17946,17946,11298,7010,16316,17868,8138,17946,17946,17946,17946,14772,4820,17813,17946,17946,17946,15970,-765,10443,16311,17558,17373,17186,17000,16812,12707,8168,15358,14927,16431,16431,16431,16431,16431,16431]],
    [108,27,[128611,17946,17946,12742,2245,471,575,17946,17946,17946,17946,14634,2439,533,2777,17946,17946,17946,17946,12697,2250,466,915,17946,17946,17946,17946,14336,6630,17946,16731,241,4688,17946,17946,8509,2870,17946,17946,17946,17946,13774,2893,6993,17946,17946,17946,17946,9361,2097,4517,17946,17946,17946,17946,15996,17946,17946,860,8555,17946,15578,6779,16841,17946,17946,17946,15885,5788,14917,17946,17946,17946,15854,3707,11882,17946,17946,17946,17946,17946,17946,8514,9738,17946,17148,9143,17946,17946,17946,17946,12123,10422,17517,17946,17946,17946,8146,6975,13847,17911,17729,17547,17365,17180,11866,13291,5122,16431,16087,12676,16431,16431,16431,16431,16431,16431]],
    [109,27,[146955,17946,12401,2207,458,1,8602,17946,17946,17946,17946,7734,1601,243,10530,17946,17946,17946,17946,6157,1353,151,8545,17946,17946,17946,17946,7785,1617,14462,17946,17946,1311,17946,17114,2869,1081,17946,17946,17946,17946,13541,3114,6292,17946,17946,17946,17946,9762,2309,2486,17946,17946,17946,17946,14266,5452,17803,17946,9719,14532,17946,6482,4612,17946,17946,17946,17946,11243,6410,17946,17946,17946,17946,10713,4317,7269,17946,17946,17946,16083,12745,15300,17945,17945,12789,9372,11185,13106,17621,17945,17945,10025,17945,17945,17945,17946,12538,7438,10026,16890,12606,17718,17537,9189,17173,16989,16805,16618,16431,4814,11233,16431,16431,16431,16431,16431,16431]]
]:[],[
    [110,27,[126249,17945,17945,14829,2452,571,-61,17117,17945,17945,17945,15925,2550,567,1614,17945,17945,17945,17945,13726,3651,-2023,1154,17945,17945,17945,17945,15226,2498,10608,17945,6625,12039,17945,17945,6217,1179,11666,17945,17945,17945,17945,4940,2201,17945,17945,17945,17945,14434,2553,-472,17945,17945,17945,17945,14808,9510,16993,9960,15671,17945,16321,5624,6510,17945,17945,17945,17945,10951,10167,17945,17945,17945,17945,8228,1319,16946,17945,17945,17945,17509,14554,13581,14539,17945,17945,8995,6087,15641,17945,17945,17945,14454,10843,17945,17945,17945,17945,9375,733,11264,17717,17858,17682,17505,15443,12775,12679,14563,16604,11496,11268,12388,16420,16420,16420,16420,16420,16420]],
    [110,27,[140817,17945,17895,2687,621,3,8246,17945,17945,17945,17945,8034,1646,259,11964,17945,17945,17945,17945,4980,1168,84,11759,17945,17945,17945,17945,5147,1197,10048,17945,17945,17354,17945,7377,1426,2555,17945,17945,17945,17945,11928,2774,10909,17945,17945,17945,17945,6139,1604,10614,17945,17945,17945,17945,5884,10174,17945,17945,17945,17945,7508,2822,13399,17945,17945,17945,17770,4817,17945,17945,17945,17945,13145,3255,11210,17945,17945,17945,17838,8982,17748,17936,17945,17945,12789,3907,11487,17945,17945,17945,17945,10025,17945,17945,17945,17945,8938,5037,10028,17265,17945,17859,17682,9189,15284,17148,16968,16786,16604,40,16025,16420,16420,16420,16420,16420,16420]],
    [110,27,[123966,17945,17945,16887,2638,559,286,15894,17945,17945,17945,16765,2615,593,1658,17945,17945,17945,17945,13684,2352,500,891,17945,17945,17945,17945,14363,2420,13779,17945,2282,14974,17945,17945,4190,1280,14807,17945,17945,17945,17002,3378,5362,17945,17945,17945,17945,10827,2357,4918,17945,17945,17945,17945,10805,14516,17945,7060,17945,17945,12281,3653,14109,17945,17945,17945,17594,6010,15786,17945,17945,17945,16711,2730,8764,17945,17945,17945,17945,16014,17945,9982,17647,17945,14339,3828,16102,17945,17945,17945,15660,11699,17945,17945,17945,17945,8908,5763,11283,17945,17945,17858,17683,17505,13239,11941,14270,16786,15654,5311,16420,16420,16420,16420,16420,16420]],
    [110,27,[122811,17945,17945,17945,2860,286,287,15086,17945,17945,17945,17638,2676,613,680,17945,17945,17945,17945,14551,2435,529,287,17261,17945,17945,17945,15514,2522,13598,17945,1588,14784,17945,17945,5077,1328,14086,17945,17945,17945,17796,3454,4665,17945,17945,17945,17945,11460,2431,4217,17945,17945,17945,17945,11452,14932,17945,6073,17945,17945,12579,3822,14334,17945,17945,17945,17668,5819,16019,17945,17945,17945,17436,1930,9090,17945,17945,17945,17945,17282,17945,8591,17945,17945,14742,2975,17945,17945,17945,17945,14468,13365,17945,17945,17945,17945,7386,6379,14274,17945,17945,17858,17682,17506,12312,13676,16968,15358,11320,16420,16420,16420,16420,16420,16420]],
    [110,27,[130112,17945,17945,11442,2098,420,2887,17945,17945,17945,17945,12600,2236,464,6777,17945,17945,17945,17945,9271,1828,320,7028,17945,17945,17945,17945,9057,1803,15626,17945,6084,17945,17945,10979,2809,4011,17945,17945,17945,17945,11760,2570,11646,17945,17945,17945,17945,5598,1374,11683,17945,17945,17945,17945,5092,16312,17945,12779,17945,16846,6509,5402,17945,17945,17945,17945,11504,11970,17945,17945,17945,17945,7188,5058,17945,17945,17945,17945,11999,17608,17945,17945,17945,13289,6572,11772,17945,17945,17945,17287,14021,17945,17945,17945,17945,9634,4621,15427,17945,17945,17945,13526,17682,17506,17327,17148,14192,6976,16603,16420,16420,16420,16420,16420]],
    [110,27,[132477,17945,17945,9426,1840,331,4532,17945,17945,17945,17945,11175,2072,407,8704,17945,17945,17945,17945,7661,1594,287,9090,17945,17945,17945,17945,7299,1541,16066,17945,8195,17945,17945,8934,2388,5678,17945,17945,17945,17945,10270,2314,13584,17945,17945,17945,17945,4021,1031,13796,17945,17945,17945,17212,3950,16643,17945,15208,17945,15240,5478,6820,17945,17945,17945,17945,10043,13724,17945,17945,17945,17945,5775,6862,17945,17945,17945,17945,12256,17945,17945,17945,17945,11944,6551,14227,17945,17945,17945,15279,17160,17945,17945,17945,15195,8896,6040,17945,17945,17945,17945,13879,17682,17505,17327,17148,12225,9900,16604,16420,16420,16420,16420]],
    [110,27,[130427,17945,17945,11171,2066,409,3325,17945,17945,17945,17945,12218,2194,450,7476,17945,17945,17945,17945,8683,1746,291,7972,17945,17945,17945,17945,8267,1688,16548,17945,6265,17945,17945,10121,2610,5315,17945,17945,17945,17945,10701,2351,13155,17945,17945,17945,17945,4400,1035,13341,17945,17945,17945,17722,3970,17705,17945,13079,17945,15850,5788,7223,17945,17945,17945,17945,9891,13966,17945,17945,17945,17945,5651,6961,17945,17945,17945,17945,12602,17945,17945,17945,17945,11234,6767,14806,17945,17945,17945,14967,17744,17945,17945,17945,16252,5572,8262,17945,17945,17945,17945,14395,17682,17506,17327,17148,14503,16786,16604,16420,16420,16420]],
    [110,27,[123607,17945,17945,17215,2802,287,286,15919,17945,17945,17945,16869,2622,596,1670,17945,17945,17945,17945,13673,2351,500,1087,17945,17945,17945,17945,14189,2404,16197,14802,2550,15961,17945,17945,3774,1087,15877,17945,17945,17945,16240,3227,6461,17945,17945,17945,17945,9981,2146,6408,17945,17945,17945,17945,9635,17945,14819,8348,17945,17945,11087,3067,17308,17945,17945,17945,14977,8017,17945,17945,17945,17945,10919,3141,14978,17945,17945,17945,16529,17945,17009,12174,17945,16491,7782,10837,17945,17945,17945,17945,12208,17945,17945,17945,17945,13664,3391,11129,17871,17945,17945,17858,17682,17505,12425,17148,16968,16786,16604,16420,16420]],
    [137,24,[123081,17945,17945,17945,2483,287,286,287,10876,17945,17945,17945,17945,5719,1122,286,286,10293,17945,17945,17945,17409,7182,311,287,286,6672,17945,17945,17945,17945,9540,1538,402,15435,17945,439,17945,17945,15909,3219,959,287,13652,17945,17945,17945,17945,3543,866,286,17945,17945,17945,17945,15713,1547,315,287,15058,17945,17945,17945,17945,2288,3919,17307,10754,14117,17945,17945,6696,1713,3123,17945,17945,17945,17945,12402,2511,7254,17945,17945,17945,17945,8877,1798,1697,17945,17945,17945,17945,13244,5107,14191,14308,17945,17945,15929,5625,2639,11899,17945,17945,17945,17945,4909,11814,17945,17945,17945,17683,8131,2229,8850,17945,17945,17945,17945,7258,15955,17945,17945,17945,13806,4010,3694,16767,17393,17367,17252,13634,12535,16899,16779,16661,16540,16420,16420,16420,16420,16420,16420,16420]],
    [126,25,[130109,17945,17945,11450,2099,420,287,7105,17945,17945,17945,17945,8756,1751,298,286,15280,17945,17945,17945,17313,2700,511,287,2117,17945,17945,17945,17945,13077,2291,480,14959,17945,6605,17945,17945,10921,2764,901,8164,17945,17945,17945,17945,7790,1796,4529,17945,17945,17945,17945,11586,2085,486,10352,17945,17945,17945,17945,6467,3493,17945,13581,16990,17945,15521,4194,1220,13551,17945,17945,17945,17156,4120,9345,17945,17945,17945,17945,7827,1950,10327,17945,17945,17945,17945,7295,11531,17945,17945,17945,17945,5882,1158,17945,17945,17945,17945,13206,10235,17945,17945,17945,17945,8862,5096,14253,15642,17945,17945,16472,10832,17945,17945,17928,17794,10250,2409,13213,17254,17116,16979,16840,13973,16561,16420,16420,16420,16420,16420,16420,16420,16420,16420]],
    [115,26,[111191,17945,17945,17945,12284,2196,454,287,17943,17945,17945,17945,14901,2463,542,287,14650,17945,17945,17945,17890,2696,618,286,8457,17945,17945,17945,17945,7631,11130,17945,287,5405,17945,17945,16271,3614,1149,15992,17945,17945,17945,15920,3263,1017,17273,17945,17945,17945,14979,2989,908,17945,17839,9896,17945,17945,17945,14658,2680,13471,17945,17945,9665,10597,16977,10490,17945,17945,15454,12790,11000,17785,17945,17945,12800,2986,17945,17537,16541,16790,16544,17945,13801,12125,15245,17945,13670,11273,17945,16717,15908,17945,15788,16450,16189,15228,15813,17945,4920,15704,17945,17945,17945,17945,17871,17713,14166,4476,17235,17074,11478,16749,16585,16420,16420,16420,16420,16420,16420,16420,16420,16420]],
    [94,29,[136436,17945,17945,6141,1339,2161,17945,17945,17945,17945,13359,2316,1658,17945,17945,17945,17945,14111,2395,512,13827,17680,17945,17945,17945,3684,12405,17945,14102,15168,17945,11309,1943,14280,17945,17945,17945,16954,4087,17486,17945,17945,17945,14906,3305,15623,15499,15957,17823,17945,12453,17635,17453,17393,17945,14015,7517,17945,17945,17945,17945,15658,17945,17945,17945,17945,10415,14111,17945,17945,17945,17945,17945,17945,17945,17945,17945,9657,14633,17945,17945,17945,17945,17945,17945,17945,17945,11264,11100,14238,16372,16511,16682,16661,16420,16420,16420,16420,16420,16420,16420,16420,16420]],
    [86,30,[140753,17945,17945,2689,618,10400,17945,17945,17945,17945,6251,1367,16152,17945,17945,17945,16906,2631,589,16946,17945,17945,17945,16047,2887,17945,17945,15294,17945,16124,3650,10507,17945,17945,17945,17945,8283,17945,17945,17945,17945,14558,3084,17598,17945,17945,17945,14999,16336,17945,17945,17945,17945,5140,16504,17945,17945,17945,16764,17945,17945,17945,17945,17945,3845,17945,17945,17945,17945,16669,17945,17945,17945,17945,10831,7709,15260,16908,16865,16587,15199,15440,15496,15110,13391,16698,16420,9571,16420,16420,16420,16420,16420,16420,16420]],
    [80,31,[132133,17945,17945,9700,1877,10529,17945,17945,17945,17945,6420,3780,17945,17945,17945,17945,13172,2305,7702,17945,17945,17945,17945,11592,17945,17945,6995,17945,17945,7658,13463,17945,17945,17945,17945,11315,17945,17945,17945,17945,10754,12825,17945,17945,17945,17945,17945,17945,16066,17662,17945,12345,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17945,17040,16235,17945,17945,17945,17945,17945,17945,17945,12149,10528,17662,16672,17046,16734,15522,16420,16420,16420,16420,16420,16420,16420,16420]],
    [73,32,[140743,17945,17945,2688,2688,17945,17945,17945,17945,13288,2312,17047,17945,17945,17945,16383,2595,9089,17945,17945,17945,17945,9917,17945,17945,14946,17945,15894,4551,17785,17945,17945,17945,14076,17508,17945,17945,17945,17608,4347,17945,17945,17945,17945,17506,17945,17945,17945,17945,12201,9013,17945,17945,17945,17436,16092,17945,17945,17945,13926,17945,17211,17945,17945,17081,16511,17945,5110,15645,14951,17495,10999,16781,16420,16420,16420,16420,16420,16420,16420,16420,16420]]
]);

// One result drives every layout, including single parts and joint tests.
inner_enabled = Inner_tail && Tight_packing && Extra_limit>0;
// In part and inspection views only an applicable inner winding can
// change the taper. Skip the spiral search when no such row exists.
may_extend = inner_enabled && len([for(k=inner_patterns)
    if(len(k[2])==Link_count+1 && k[1]==D && Link_count-k[0]<=Extra_limit) 1])>0;
need_plate = !cobra_sample && (Auto_max_links || Layout=="Plate" || may_extend);
head_sections = need_plate ? cached_rings : undef;
tail_sections = need_plate ? tip_rings(tip_mm) : undef;
requested = cobra_sample ? 12 : Auto_max_links ? 200 :
    assert(Link_count>=12 && Link_count<=200 && Link_count==floor(Link_count),
           "Link_count must be a whole number between 12 and 200.") Link_count;
selection = !need_plate ? undef :
    assert(Edge_margin>=0 && min(Plate_width,Plate_depth)>2*Edge_margin,
           "Plate dimensions must exceed both margins.")
    choose_count(requested,head_outline(head_sections),tail_outline(tail_sections),Auto_max_links);
extra_count = need_plate && len(selection)>5 ? selection[5] : 0;
if(inner_enabled && !cobra_sample) echo("Additional tail links",extra_count,"Total includes the tip");
no_fit = Auto_max_links && !cobra_sample ? !selection[3] : false;
N = Auto_max_links && !cobra_sample ? selection[0] : requested;
if(Auto_max_links && !cobra_sample) echo(no_fit?"AUTO: No fit in 12-200. Showing minimum for reference":
                       N==200?"AUTO: Model limit reached":"AUTO: Maximum fitting links",N);
if(cobra_sample) echo("Articulated cobra sample with two links", "Lift angle", Layout=="Raise"?Lift_angle:0);
else echo("Nominal rim gap, neck to tip (mm)",D*Segment_gap/100, tip_mm*Segment_gap/100);
if(!cobra_sample) echo("Approx. centreline length (mm)",full_length(),"Joints",N,"Radial clearance (mm)",C);

function up1(x)=ceil(x*10)/10;
module bed(ok,w,h) {
    if($preview && (Show_plate || !ok)) {
        %color(ok?[.16,.33,.40,.23]:[.86,.13,.06,.24])
            translate([-Plate_width/2,-Plate_depth/2,-1]) cube([Plate_width,Plate_depth,.7]);
        %color(ok?[.08,.46,.43]:[.85,.13,.06])
            translate([0,0,-.25]) linear_extrude(.17) difference() {
                square([Plate_width,Plate_depth],center=true);
                square([Plate_width-2*Edge_margin,Plate_depth-2*Edge_margin],center=true);
            }
        %color(ok?[.10,.33,.39]:[.8,.07,.03])
            translate([0,-Plate_depth/2-9,0]) linear_extrude(.15)
            text(str(no_fit?"NO FIT":!ok?"CHECK FIT":!Auto_max_links?"MANUAL":N==200?"AUTO LIMIT":"AUTO MAX",
                     "  |  ",N," links  |  ",up1(w)," x ",up1(h)," mm"),
                size=min(5,Plate_width/34),halign="center");
    }
}
// Fast F5 mode keeps the actual joint positions. The inner socket,
// ball and shoulder details on body links are only built for full view
// or export. Use the regular head and tail where the shape is distinctive.
module print_plate() {
    plan=selection[1]; fit=selection[2]; ok=selection[3];
    q=plan[0]; a=plan[1];
    echo("Packing",selection[4],"Tight packing",Tight_packing);
    echo("Plate XY / usable XY (mm)",[Plate_width,Plate_depth],[Plate_width-2*Edge_margin,Plate_depth-2*Edge_margin]);
    echo("Footprint upper bound (mm)",[up1(fit[3]),up1(fit[4])],"Max turn (deg)",largest_turn(a));
    echo("Plate status",ok?"FIT":"STOP","Conflicts",plan[3]);
    if(no_fit) echo("WARNING: No spiral fits. Reduce Diameter or Edge_margin, or increase the plate size.");
    else if(!ok) echo("WARNING: Reduce Link_count or Diameter, or choose a larger plate. No scaling applied.");
    assert($preview || ok, no_fit ? "No fitting spiral in 12-200. Reduce diameter or use a larger plate."
                                 : "Plate does not fit safely. Reduce Link_count or Diameter, or increase the plate size.");
    bed(ok,fit[3],fit[4]);
    for(i=[0:N]) let(p=fit[2]+rot2(q[max(0,i-1)],fit[1]),angle=a[i]+fit[1]) {
        translate(p) rotate([0,0,angle])
            let($bad_fit=!ok) link(i,$preview && Fast_preview && channel<0);
    }
}

if(cobra_sample) {
    test_length = 6.405*D + pitch(1) + pitch(2) + .36*dia(2);
    if(Layout=="Cobra" && (test_length>Plate_width-2*Edge_margin ||
        2.40*hood*D>Plate_depth-2*Edge_margin))
        echo("CHECK FIT: the flat cobra test exceeds the available plate area.");
    chain(0,2);
}
else if(Layout=="Plate" || no_fit) print_plate();
else
if(Layout=="Pose") display_pose();
else if(Layout=="Part") link(min(N,Part_index));
else if(Layout=="Test") {
    test_pair(1);
    translate([0,-D-(extra_count>0?3.5*tip_mm:0),0]) test_pair(N-1);
}
else if(Layout=="Head") link(0);
else if(Layout=="Section") difference(){
    chain(1,2);
    translate([-D,-D,-1]) cube([5*D,D,2*D]);
}
else chain(0,N);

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
    _p=Layout=="Plate" || no_fit; _pose=Layout=="Pose"; _chain=cobra_sample || Layout=="Straight" || Layout=="Wave"; _i=Layout=="Part"?min(N,Part_index):Layout=="Head"?0:1;
        _y=_p?Plate_depth/2:_pose?D*2:D; _xmin=_p?-Plate_width/2:folding?-7*D:-2*D; _xmax=_p?Plate_width/2:cobra_sample?2*D:_pose || _chain?full_length():2*D;
        function _node(i,x,z)=_p?let(f=selection[2],plan=selection[1],q=f[2]+rot2(plan[0][max(0,i-1)],f[1]))
            [q.x,q.y,z]+xyz(x,plan[1][i]+f[1]):
            _pose?origin(i)+orient(i,x,z):_chain?(i==0?[0,0,z]:pos(i-1)+[0,0,z])+xyz(x,i==0?0:unit_angle(i)):
            _i==i?[x,0,z]:undef;
        _mid=cobra_sample?1:_p || _pose || _chain?floor(N/2):_i; _d=dia(_mid);
    _pg_loc0=_p?[Plate_width/2-Edge_margin,0,0]:undef;
    _pg_loc1=cobra_sample?undef:_node(N,Tip_length*tip_mm*.7,tip_mm*.38);
    _pg_loc2=_node(_mid,_d*.3,_d*.68);
    _pg_loc3=_node(_mid,_d*.6,_d*.74);
    _pg_loc4=_node(_mid,_d*.45,_d*.86);
    _angle=Layout=="Raise"?Lift_angle:0;
    _pivot=P+swivel(_angle);
    _pg_loc5=folding?_node(0,D*(_pivot.x-.16),D*(_pivot.z+.072)):_node(0,-.842*D*Head_length,.454*D);
    _pg_loc6=folding?_node(0,D*_pivot.x,D*(_pivot.z+.26)):_node(0,-.65*D*Head_length,.65*D);
    _pg_loc7=folding?_node(0,D*(_pivot.x-.72),D*_pivot.z):_node(0,-1.47*D*Head_length,.36*D);
    _pg_loc8=_node(max(1,_mid),0,.392*dia(max(0,_mid-1)));
    _pg_cards=[
        if(Labels_view) [undef,"View",[
            _pg_line("Layout",Layout),
            _pg_line("Part_index",Part_index)],0],
        if(Labels_print_plate_and_links) [_pg_loc0,"Bed",[
            _pg_line("Plate_width",Plate_width),
            _pg_line("Plate_depth",Plate_depth),
            _pg_line("Edge_margin",Edge_margin),
            _pg_line("Tight_packing",Tight_packing)],1],
        if(Labels_print_plate_and_links) [_pg_loc1,"Tail",[
            _pg_line("Inner_tail",Inner_tail)],1],
        if(Labels_print_plate_and_links) [undef,"Print plate and links",[
            _pg_line("Extra_limit",Extra_limit),
            _pg_line("Auto_max_links",Auto_max_links),
            _pg_line("Show_plate",Show_plate),
            _pg_line("Fast_preview",Fast_preview)],1],
        if(Labels_print_plate_and_links) [_pg_loc2,"Body",[
            _pg_line("Link_count",Link_count)],1],
        if(Labels_snake_skin) [undef,"Snake skin",[
            _pg_line("Species",cobra_sample?"Cobra":Species)],2],
        if(Labels_snake_skin) [_pg_loc3,"Skin",[
            _pg_line("Skin",Skin),
            _pg_line("Side_spots",Side_spots),
            _pg_line("Repeat_links",Repeat_links),
            _pg_line("Pattern_width",Pattern_width),
            _pg_line("Relief_height",Relief_height)],2],
        if(Labels_colors) [undef,"Colors",[
            _pg_line("Use_colors",Use_colors),
            _pg_line("Palette",Palette),
            _pg_line("Color_part",Color_part)],3],
        if(Labels_colors) [_pg_loc2,"Body",[
            _pg_line("Body_color",Body_color)],3],
        if(Labels_colors) [_pg_loc4,"Scales",[
            _pg_line("Scale_color",Scale_color)],3],
        if(Labels_colors) [_pg_loc3,"Skin",[
            _pg_line("Marking_color",Marking_color)],3],
        if(Labels_colors) [_pg_loc1,"Tail",[
            _pg_line("Detail_color",Detail_color)],3],
        if(Labels_eyes) [undef,"Eyes",[
            _pg_line("Sclera_source",Sclera_source),
            _pg_line("Sclera_color",Sclera_color)],4],
        if(Labels_eyes) [_pg_loc5,"Eye",[
            _pg_line("Eye_source",Eye_source),
            _pg_line("Eye_color",Eye_color)],4],
        if(Labels_scales) [_pg_loc3,"Skin",[
            _pg_line("Pattern",Pattern)],5],
        if(Labels_scales) [_pg_loc4,"Scales",[
            _pg_line("Scales",Scales),
            _pg_line("Scale_type",Scale_type),
            _pg_line("Coverage",Coverage),
            _pg_line("Spine_height",Spine_height),
            _pg_line("Spine_width",Spine_width),
            _pg_line("Spine_length",Spine_length),
            _pg_line("Tip_percent",Tip_percent)],5],
        if(Labels_scales) [undef,"Scales +",[
            _pg_line("Spine_lean",Spine_lean),
            _pg_line("Scale_height",Scale_height),
            _pg_line("Scale_size",Scale_size)],5],
        if(Labels_scales) [_pg_loc6,"Head",[
            _pg_line("Head_scales",Head_scales)],5],
        if(Labels_scales) [_pg_loc1,"Tail",[
            _pg_line("Tail_scales",Tail_scales)],5],
        if(Labels_body) [_pg_loc2,"Body",[
            _pg_line("Diameter",Diameter),
            _pg_line("Taper",Taper),
            _pg_line("Wave_amount",Wave_amount)],6],
        if(Labels_body) [_pg_loc1,"Tail",[
            _pg_line("tip_mm",tip_mm)],6],
        if(Labels_head && folding) [undef,"Articulated cobra",[
            _pg_line("Hood_width",Hood_width),
            _pg_line("Hood_relief",Hood_relief),
            _pg_line("Lift_angle",_angle),
            _pg_line("Head_gap",Head_gap),
            _pg_line("Pivot_gap",Pivot_gap),
            _pg_line("Lock_bore",Lock_bore)],7],
        if(Labels_head && cobra && !folding) [undef,"Classic cobra",[
            _pg_line("Cobra_hood",Cobra_hood)],7],
        if(Labels_head) [_pg_loc6,"Head",[
            _pg_line("Head_length",Head_length),
            _pg_line("Cheek_width",Cheek_width)],7],
        if(Labels_head) [_pg_loc5,"Eye",[
            _pg_line("Eye_depth",Eye_depth),
            _pg_line("Brow",Brow)],7],
        if(Labels_head) [_pg_loc7,"Snout",[
            _pg_line("Mouth",Mouth),
            _pg_line("Nostrils",Nostrils)],7],
        if(Labels_tail) [_pg_loc1,"Tail",[
            _pg_line("Tip_length",Tip_length),
            _pg_line("Tip_grooves",Tip_grooves)],8],
        if(Labels_segment_spacing) [_pg_loc8,"Segment spacing",[
            _pg_line("Segment_gap",Segment_gap)],9],
        if(Labels_joint) [_pg_loc8,"Joint",[
            _pg_line("Clearance",Clearance)],10]
    ];
    _pg_layout(_pg_cards,[_xmin,-_y,0],[_xmax,_y,2*D]);
}
if($preview && (Labels_view ||
    Labels_print_plate_and_links ||
    Labels_snake_skin ||
    Labels_colors ||
    Labels_eyes ||
    Labels_scales ||
    Labels_body ||
    Labels_head ||
    Labels_tail ||
    Labels_segment_spacing ||
    Labels_joint)) _pg_annotations();
