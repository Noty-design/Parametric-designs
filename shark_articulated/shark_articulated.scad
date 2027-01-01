/* ==========================================================================
   shark_articulated
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Natural colours follow Species. Use U1 0.4 colour export for printed colours.
   Gallery is a comparison view. Export one species at a time in Plate.
   Articulated shark with eight captive body joints and a rolling tail.
   The ball, foot and neck follow Capsule Snake and Capsule Dragon.
   Plate prints the complete animal in place. The tail lies on its side.
   After cooling, lift the shark clear of the table and turn the fin 90°.
   Assembly and Swim show the upright fin in free space.
   Use local support under the snout. Check chin and bridges. Keep supports
   out of bearings. Use Fit to try both types of joint first. Units in mm.
   ========================================================================== */

/* [Model] */
// Select one model. Gallery compares the six silhouettes.
Species = "Classic"; // [Classic:Great White Shark,Hammerhead:Hammerhead Shark,Thresher:Thresher Shark,Tuna:Bluefin Tuna,Salmon:Salmon,Pike:Northern Pike]

/* [View] */
Layout = "Plate"; // [Plate:Print plate,Assembly:Upright tail,Swim:Swimming pose,Fit:Joint tests,Section:Longitudinal section,Part:Single part,Gallery:Species gallery]
// Used by Part. Head 0, body 1 to 8, tail 9.
Part_index = 0; // [0:1:9]
// Sideways sweep in Swim. The front stays nearly straight.
Tail_sweep = 48; // [-60:1:60]
// Preview the swivel in Assembly and Swim.
Fin_rotation = 90; // [0:1:90]
// Show the bed in F5 only.
Show_bed = false;

/* [Body] */
// Nominal length. Tip positions vary by about 0.15 mm at 256 mm.
Length = 256; // [244:1:300]
// Width of the front pair of fins, relative to standard.
Fin_span = 1.0; // [0.8:0.05:1.2]
// Height of dorsal fins and finlets.
Dorsal_height = 1; // [0.95:0.05:1.25]
// Cut the mouth all the way through. Requires support between the jaws.
Open_mouth = false;
// Sharks only. Fish use one curved gill cover on each side.
Gills = 3; // [0:1:5]
// Diameter of the recessed eyes at standard size.
Eye_size = 5; // [3.5:0.25:7]

/* [Joints] */
// Nominal radial clearance in mm. Independent of Length.
Clearance = 0.38; // [0.32:0.02:0.46]
// Space around the rotating tail ball and axle in mm.
Swivel_clearance = 0.40; // [0.34:0.02:0.50]

/* [Color] */
// Natural follows Species. Custom edits all four slots. Original keeps the two manual colours.
Colour_mode = "Natural"; // [Natural:Natural colours,Custom:Custom palette,Original:Original two colours]
// Switch off species markings without changing the model.
Markings = true;
// Custom palette only. Order matches the four material regions.
Back_colour = "#304C59";
Flank_colour = "#8DA4AD";
Belly_colour = "#EEF1E6";
Detail_colour = "#151D26";
// Original mode only.
Body_color = "#E8E1D8";
Pectoral_and_tail_color = "#E8E1D8";

/* [Resolution] */
Quality = "Normal"; // [Draft,Normal,Fine]

/* [Hidden] */
fn=Layout=="Gallery" && $preview?24:Quality=="Fine"?80:Quality=="Normal"?48:32;
$fn=fn;
S=Length/268.39;
C=Clearance/S;
R=Swivel_clearance/S;
Segment_gap=8;
if(Layout=="Plate" && Length>260)echo("Check the bed size and margin. Reduce Length for the U1.");
X=[64,95.7,124.5,149.5,170.8,188.4,202.5,214.8,228.3];
D=[39,36.8,31.8,26.7,21.6,17,13.8,12.6];
function mix(a,b,t)=a+(b-a)*t;
function clip(t)=min(1,max(0,t));
function smooth(t)=let(u=clip(t)) u*u*(3-2*u);
function spline(V,u)=let(i=min(len(V)-2,floor(u)), t=u-i,
    a=V[max(i-1,0)],b=V[i],c=V[i+1],d=V[min(i+2,len(V)-1)])
    b+.5*t*(c-a+t*(2*a-5*b+4*c-d+t*(3*b-a-3*c+d)));
module pair(){children();mirror([0,1,0])children();}
// Rings wind counterclockwise in the YZ plane. Triangulate curved strips
// explicitly so all faces stay planar at any setting.
module loft(rings,tip=undef,round_end=true) {
    n=len(rings[0]); m=len(rings);
    polyhedron(points=concat([for(r=rings) each r],is_undef(tip)?[]:[tip]),faces=concat(
        is_undef(tip)?[for(j=[1:n-2]) [0,j,j+1]]:[for(j=[0:n-1]) [m*n,j,(j+1)%n]],
        [for(i=[0:m-2],j=[0:n-1]) let(a=i*n+j,b=i*n+(j+1)%n)
            each [[a,a+n,b+n],[a,b+n,b]]],
        round_end ? [for(j=[1:n-2]) let(a=(m-1)*n) [a,a+j+1,a+j]]
                  : [[for(j=[n-1:-1:0]) (m-1)*n+j]]),convexity=8);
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
function front_ring(d,w,dx) =
    [for(q=body_ring(0,w,.432+w,.56+.06*(.5-w)))
      let(r2=q[1]*q[1]+pow(q[2]-.392,2),
          near=sqrt(max(0,pow(safe_radius(d),2)-r2)),
          u=clip((w-.345)/.155),
          curve=min(.505,max(rim_gap(d),near)),
          x=mix(.505+.009*u,curve,smooth(q[2]/.15)))
        d*[x+dx,q[1],q[2]]];
function front(d) = let(k=fn/8)
    Segment_gap>=14.5 ?
        [for(j=[0:k]) let(t=90*j/k) edge_ring(d*(.505+.085*(1-cos(t))),d,.085*(1-sin(t)))] :
    concat(
        [edge_ring(.505*d,d,.155)],
        [for(j=[1:k]) front_ring(d,.345+.123*j/k,0)],
        [for(j=[1:k]) let(t=90*j/k) front_ring(d,.468+.032*sin(t),.042*(1-cos(t)))],
        [edge_ring(.59*d,d,0)]);
// Revolved captive ball. The tapered foot starts on the bed.
// The underside of the connecting bar bridges between two printed islands.
module stud(d) {
    r=.249*d; z=.392*d;
    rotate_extrude(convexity=4)
        polygon(concat([[0,0],[.109*d,0]],
            [for(i=[0:fn*3/8]) let(t=-45+135*i/(fn*3/8))
                [max(0,r*cos(t)),z+r*sin(t)]]));
    w=.102*d; h=.12*d; f=.033*d;
    loft([for(x=[.11*d,.525*d])
        [for(v=[[w,-h+f],[w,h-f],[w-f,h],[-w+f,h],[-w,h-f],[-w,-h+f],[-w+f,-h],[w-f,-h]])
            [x,v[0],z+v[1]]]]);
}
// The lower opening provides extra room for the foot. The roof closes
// on a 45-degree slope. Clearance is an absolute offset in mm.
module pocket(d) {
    r=.249*d+C; z=.392*d;
    rotate_extrude(convexity=4)
        polygon(concat([[0,-1],[.178*d+C,-1],[.178*d+C,0]],
            [for(i=[0:fn/4]) let(t=-35+80*i/(fn/4)) [r*cos(t),z+r*sin(t)]],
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

// The muzzle narrows faster than the brow. The lower jaw starts behind
// the nose, then blends into the broad flat belly at the gills.
// Each station gives X, half width, underside and crown.
face = [[0,.50,15.2,15.85],[.6,2.4,14.1,17.1],[3,5.25,12.6,19.1],
    [8,8.35,10.4,22.05],[12,10.3,9.25,24.12],[14,11.1,7.85,25.05],
    [15,11.5,5.5,25.5],[17,12.2,4.0,26.4],[22,13.8,2.24,28.28],
    [31,16.0,.52,31.05],[42,17.93,-1.05,33.66],[54,19.13,-2.62,35.42],
    [64,19.49,-3.39,36.16],[74.14,19.5,-3.49,36.348]];
function face_ring(q) = let(lo=q[2],hi=q[3],w=q[1],a0=lo<0?-asin((hi+lo)/(hi-lo)):-89.3)
    [for(j=[0:fn]) let(t=a0+(180-2*a0)*j/fn)
     [q[0],w*cos(t),max(0,(lo+hi+(hi-lo)*sin(t))/2)]];
// Smoothly bevel the trailing edge of each body towards the next joint.
function back(p,d)=[for(j=[0:fn/8])let(t=90*j/(fn/8))
    edge_ring(p+d*(.26+.1*sin(t)),d,.1*(1-cos(t)))];
function section_at(x)= [for(k=[1:3])lookup(x,[for(q=face)[q[0],q[k]]])];
function cheek(x,z) = let(f=section_at(x)) f[0]*sqrt(max(0,1-pow((2*z-f[1]-f[2])/(f[2]-f[1]),2)));
module gill(x0){
    loft([for(i=[0:fn/2])let(a=7+166*i/(fn/2),z=15.45-6.75*cos(a),
            x=x0+1.52*pow(sin(a),2)+.36*(z-15)/7,y=cheek(x,z),
            w=.78*pow(sin(a),.75))
        [for(j=[0:15])let(t=360*j/16)[x+w*cos(t),y+.08+2.25*sin(t),z]]]);
}
// Preserve the centre of the chin behind the lip. The upper jaw then
// grows from the lower one, leaving only the outside of the snout to support.
module jaw_core(){
    hull(){
        translate([22,0,5])cylinder(r1=4.4,r2=7.8,h=6.5);
        translate([36,0,5])cylinder(r1=10,r2=12.4,h=6.5);
    }
}
module mouth(){
    outline=[[6,7.42],[13,7.21],[19,7.81],[25,8.9],[31,9.76],[35,9.81],
        [37.2,9.51],[37.65,9.68],[35.2,10.38],[31,10.92],[25,10.94],
        [19,10.66],[13,10.5],[6,10.85]];
    raised=[[-1,15.1],[13,11.31],[19,10.98],[25,10.92],[31,10.83],[35.2,10.38]];
    O=Open_mouth ? outline : concat([[-1,7.42]],[for(i=[1:7])outline[i]],[for(i=[5:-1:0])raised[i]]);
    difference(){
        rotate([90,0,0])linear_extrude(60,center=true,convexity=6)
           polygon([for(i=[0:fn*2])let(u=(len(O)-1)*i/(fn*2)) spline(O,u)]);
        if(!Open_mouth)jaw_core();
    }
}
// Wings are swept along Y. The pressure face lies flat along the bed.
function wing(P,n)= [for(i=[0:n])let(q=spline(P,(len(P)-1)*i/n),y=q[0],
    l=q[1],r=q[2],h=q[3],foot=q[4],a=acos(foot))
    [for(j=[0:fn])let(t=180+a-(180+2*a)*j/fn)
       [(l+r+(r-l)*cos(t))/2,y,j==0||j==fn?0:h*(sin(t)+sin(a))/(1+sin(a))]]];
module pectoral(){
    P=[[9,53,71,9.5,.58],[15,54.8,72,8.3,.65],[21,58.4,72.9,6.8,.72],
       [29,63,77.3,5.35,.78],[38,70.1,81.7,3.8,.81],
       [44,77.8,85.22,2.73,.79],[45.6,81,85.8,2.09,.72],[46,83.17,85.36,1.46,.65]];
    translate([0,14,0])scale([1,Fin_span,1])translate([0,-14,0])loft(wing(P,fn));
}
// All skulls blend into the same first socket. The cephalofoil and
// paired fins grow from the bed. The gill cover is cut into the flank.
function skull() = concat(
 $kind=="Hammerhead" ?
 [[0,1.8,6,9],[1,6,3,12],[4,10,1,14],[10,12.7,-.5,15.8],
 [17,13.1,-.9,17.1],[24,12.5,-1,19.5],[32,13.9,-1.3,25.8],[43,17.2,-1.7,32.2]] :
 $kind=="Thresher" ?
 [[0,1.2,12.1,13.7],[1.5,5,9,16.9],[5,8,6.6,20.2],[11,10.6,4.6,23.5],
 [19,12.5,2.4,26.8],[30,14.7,.1,30.5],[42,17.5,-1.5,33.6]] :
 $kind=="Tuna" ?
 [[0,.9,11.4,13],[1.6,3.8,9,15.6],[6,7.2,6.8,19.4],[14,11.3,3.5,24.3],
 [24,14.9,.45,29.4],[34,17.5,-1.3,33.1],[44,18.9,-2.5,35.04]] :
 $kind=="Salmon" ?
 [[0,2.3,8.5,11.1],[1.1,5,6.1,13.5],[4.5,7.7,4.3,15.8],
 [12,10.7,2.1,19.3],[21,13.5,.4,23.7],[33,16.4,-1.1,29.8],[44,18.2,-2.1,33.1]] :
 [[0,3.8,5.6,8.2],[1,7.2,3.7,10.2],[4,9.3,2.2,11.9],[10,10.3,1,12.7],
 [19,10.15,.42,13.7],[26,10.9,.05,16.1],[33,12.7,-.6,22.7],[44,16.7,-1.65,30.3]],
 [for(i=[11:13])face[i]]);
function flank(P,x,z)=let(F=[for(k=[1:3])lookup(x,[for(q=P)[q[0],q[k]]])])
    F[0]*sqrt(max(0,1-pow((2*z-F[1]-F[2])/(F[2]-F[1]),2)));
module brow(){
    P=[[0,1.2,22,14.2,.60],[8,1.65,22.7,14,.62],[17,3.35,21,12.6,.65],
       [26,6.8,21.5,11.2,.69],[36,10.1,25.4,11.9,.64],
       [42,11.15,27.5,13.45,.57],[45,12.7,27.7,12.25,.57],
       [46.7,15.8,25.8,9.7,.54],[47.1,18.6,23.4,7.65,.45]];
    // One uninterrupted wing across the midline.
    loft(wing(concat([for(i=[len(P)-1:-1:1])let(p=P[i])[-p[0],p[1],p[2],p[3],p[4]]],P),2*fn));
}
module operculum(P,x0,fish=true){
    loft([for(i=[0:fn/2])let(a=5+170*i/(fn/2),z=(fish?16:14)-(fish?11:6.4)*cos(a),
        x=x0+(fish?5.4:1.55)*pow(sin(a),2)+(fish?.015:.06)*(z-16),
        y=flank(P,x,z),w=(fish?1:.73)*pow(sin(a),.73))
        [for(j=[0:15])let(t=j*360/16)[x+w*cos(t),y+.08+2.02*sin(t),z]]]);
}
module lip(){
    // Profile from the tip back to the corner of the jaw.
    Q=$kind=="Pike"?[[-3,7.4,1.1],[5,7.1,1.22],[17,6.0,1.14],[28,6.7,.84],[36,9.5,.16]]:
      $kind=="Tuna"?[[-3,12.1,1.15],[5,11.6,1.4],[12,10.3,1.2],[20,10.4,.85],[25,11.45,.18]]:
      $kind=="Salmon"?[[-3,10.2,1.1],[5,9.7,1.35],[13,8,1.2],[23,7.9,.94],[29,10.7,.17]]:
      $kind=="Hammerhead"?[[12,3,.18],[16,3.4,.72],[22,4.1,.94],[27,4.6,.91],[32,6.5,.15]]:
      [[-3,9.1,1],[7,8.4,1.3],[15,8.1,1.2],[23,8.7,.92],[30,9.3,.16]];
    difference(){
        rotate([90,0,0])linear_extrude(2*($kind=="Hammerhead"?14.5:30),center=true,convexity=6)
        polygon([for(j=[0:1],i=[0:fn])let(p=spline(Q,4*(j==0?i/fn:1-i/fn)))
            [p[0],p[1]+(2*j-1)*p[2]]]);
        if(!Open_mouth)hull(){
            translate([$kind=="Hammerhead"?16:6,0,-1])cylinder(r1=1.8,r2=5.1,h=17);
            translate([37,0,-1])cylinder(r1=8,r2=11.2,h=17);
        }
    }
}
module new_head(){
    P=skull();
    eye=$kind=="Pike"?[32,15.4,1.05]:$kind=="Tuna"?[20,17.1,1.28]:
        $kind=="Salmon"?[22,15.3,1.03]:[19,17.4,1.31];
    difference(){
        union(){
            legacy(Pectoral_and_tail_color)pair()species_fin();
            legacy(Body_color)union(){
            loft(concat([for(i=[0:fn*2-1])face_ring(spline(P,(len(P)-1)*i/(fn*2)))],back(X[0],D[0])));
            if($kind=="Hammerhead")brow();
            }
        }
        translate([X[0],0,0])pocket(D[0]);
        lip();
        pair(){
            if($kind=="Hammerhead")translate([14.7,44,8])sphere(d=Eye_size*1.1);
            else translate([eye[0],flank(P,eye[0],eye[1])+.45,eye[1]])sphere(d=Eye_size*eye[2]);
            if(is_fish())operculum(P,$kind=="Pike"?46:$kind=="Salmon"?40:37);
            else if(Gills>0)for(i=[0:Gills-1])operculum(P,48+(i-(Gills-1)/2)*3.58,false);
        }
    }
}
module species_fin(){
    L=$kind=="Thresher"?1.27:$kind=="Hammerhead"?.83:$kind=="Pike"?.57:$kind=="Salmon"?.64:.84;
    // Lateral and longitudinal coordinates vary independently of the joint.
    P=$kind=="Tuna"?[[8,46,61,9,.61],[15,48,66,8,.65],[21,54,71,6,.68],
       [28,64,78,4.5,.72],[33,75,84,3.3,.76],[36,84,88,2.4,.75],[36.5,87.6,88.6,1.5,.72]]:
      is_fish()?[[7,49,65,8.7,.57],[14,51,67,7.7,.63],[21,54,69,6.7,.67],
       [30,60,72,5.15,.71],[37,66.1,74,3.65,.74],[41,71,74.5,2.4,.74],[42,73.2,74.05,1.6,.68]]:
       [[8,51,69,9,.57],[15,53,70,8.4,.61],[23,59,73,6,.71],
       [32,67,77,4.3,.76],[40,75,81.4,3.4,.8],[46,83,85,2.4,.75],[47,84.8,85.6,1.4,.7]];
    translate([0,13,0])scale([1,Fin_span*L,1])translate([0,-13,0])loft(wing(P,fn));
}

function is_fish()=$kind=="Tuna"||$kind=="Salmon"||$kind=="Pike";
module head(){if($kind=="Classic")classic_head();else new_head();}
module classic_head(){
    d=D[0];
    legacy(Body_color)difference(){
        // Use a single consistent point count around every ring.
        loft(concat([for(i=[0:fn*2-1])face_ring(spline(face,(len(face)-1)*i/(fn*2)))],
              back(X[0],d)));
        translate([X[0],0,0])pocket(d);
        mouth();
        pair(){
            translate([29,cheek(29,18.3)+.66,18.3]) rotate([4,0,-13])
                scale([1,1.04,1])sphere(d=Eye_size);
            if(Gills>0)for(i=[0:Gills-1])gill(49+(i-(Gills-1)/2)*3.58);
        }
    }
    legacy(Pectoral_and_tail_color)pair()pectoral();
}
// Dorsal airfoils, described by height, leading edge, trailing edge
// and half thickness. Round the leading edge and taper the trailing edge.
module dorsal(small=false){
    P=small? [[-4,2.65,7,1.7],[0,1,9.68,1.85],[3,2.45,9.57,1.52],
       [6.8,6.02,10.1,1.03],[9,9.1,10.91,.73],[9.42,10.22,10.79,.42]]:
      [[-4,3.8,16.9,3.35],[0,1.35,19.7,3.83],[4,3.58,20.36,3.17],
       [9,8.33,21.32,2.54],[14,14.02,23.26,1.92],[18,19.56,25.45,1.42],
       [20.2,23.84,26.44,1],[20.6,25.35,26.16,.52]];
    translate(small?[0,0,18.54]:[0,0,32.15])
    scale([1,1,Dorsal_height])
    loft([for(i=[0:fn])let(q=spline(P,(len(P)-1)*i/fn))
        [for(j=[0:fn-1])let(t=j*360/fn)
        [(q[1]+q[2]+(q[2]-q[1])*cos(t))/2,q[3]*sin(t)*(1-.29*cos(t)),q[0]]]]);
}
module pelvic(){
    loft(wing([[5.8,14.1,22,6,.63],[9,15.2,22.3,4.75,.71],[13.2,17.85,22.9,3.55,.76],
             [17.6,21.2,24.36,2.64,.8],[19.4,24,25.25,1.76,.7],[19.6,24.7,25.12,1.34,.66]],fn/2));
}
// Tail swivel. The ball has a flat chord on the bed, entirely inside
// its spherical envelope at every roll angle. The shaft bridges to the fin.
Z=3.65;
B=4.2;
A=1.98;
module rolling_cavity(){
    r=B+R;
    rotate_extrude(convexity=4)polygon(concat([[0,-1],[3.58+R,-1],[3.58+R,0]],
        [for(i=[0:fn/4])let(t=-29+74*i/(fn/4))[r*cos(t),Z+r*sin(t)]],
        [[0,Z+sqrt(2)*r]]));
    translate([0,0,Z])rotate([0,90,0])cylinder(r=A+R,h=9);
}
// Each blade belongs to one link. Its broad root sits within the shell,
// its swept tip can reach back above the next link.
module blade(x,z,w,h,lean,thick,style=0){
    // Normalised Z, front, back, radius. Three different trailing edges.
    P=style==1?[[0,.08,.91,.85],[.18,.03,1,1],[.48,.08,.84,.83],
       [.77,.16,.60,.59],[.94,.27,.46,.39],[1,.36,.4,.21]]:
      style==2?[[0,.07,.92,.89],[.17,0,1,1],[.40,.01,.96,.83],
       [.65,.06,.77,.71],[.86,.13,.61,.52],[.98,.25,.48,.33],[1,.34,.41,.22]]:
      [[0,.1,.91,.86],[.17,0,1,1],[.4,.035,.68,.76],[.67,.11,.44,.55],
       [.89,.18,.31,.39],[1,.232,.267,.23]];
    translate([x,0,z])loft([for(i=[0:fn/2])let(q=spline(P,(len(P)-1)*i/(fn/2)))
        [for(j=[0:fn-1])let(t=j*360/fn)
        [w*(q[1]+q[2]+(q[2]-q[1])*cos(t))/2+lean*max(0,(q[0]-.17)/.83),
         thick*q[3]*sin(t)*(1-.24*cos(t)),q[0]*h*Dorsal_height]]]);
}
module fins(i){
    if($kind=="Classic"){
        if(i==2)translate([16.6,0,0])dorsal();
        if(i==5)translate([10.3,0,0])dorsal(true);
    }else if($kind=="Hammerhead"){
        if(i==2)blade(18.9,27.8,18.6,34,11,3.8);
        if(i==5)blade(12,13,9,10,3.2,1.9,1);
    }else if($kind=="Thresher"){
        if(i==3)blade(17.5,23,15,19.5,8,2.95);
        if(i==6)blade(9.8,10.5,6.6,7.3,2,1.42);
    }else if($kind=="Tuna"){
        if(i==1)blade(22.5,31.5,18.2,19.8,10.5,3.1,1);
        if(i==3)blade(17.5,23.1,14.4,22,12,2.73);
        if(i==4)blade(15.7,18.2,8.6,10.3,3.9,1.92);
        if(i==5)blade(12.9,13.4,7.2,9.25,3.25,1.59);
        if(i==6)blade(10,10.7,6.7,7.98,3.02,1.37);
        if(i==7)blade(8.2,9.5,6.22,5.97,2.8,1.14);
    }else if($kind=="Salmon"){
        if(i==3)blade(17.2,23.55,14.4,17.1,5.8,2.87,1);
        if(i==6)blade(10,10.4,6.82,8.4,2.15,1.85,2);
    }else if($kind=="Pike"){
        if(i==4)blade(14.55,18.6,12.4,18.6,6.9,2.7,2);
    }
    if(i==4)scale([1,is_fish()?.81:1,1])pair()pelvic();
}
// Tail stations run from the lower tip to the upper tip. At zero span
// the section always overlaps the axial pin. All lobes print on the bed.
function tail_rows()=
 $kind=="Thresher"?
 [[-16,28,29,1.6],[-15,25,29.3,2.1],[-9,16,25,3.5],[-3,8.2,22,5.8],
  [0,6.85,21.6,7.06],[4,7.5,21.6,6.1],[12,10.7,22.94,5],
  [24,14.9,25.9,4.2],[39,20.2,29.1,3.6],[52,26.8,33.08,2.9],
  [62,34.4,38.2,2.32],[65.1,38.36,40,1.83],[65.55,39.46,40,1.49]]:
 $kind=="Hammerhead"?
 [[-19,28.6,29.24,1.4],[-18,25.5,29.7,2.1],[-11,16.9,25.7,3.7],[-4,9,22.9,5.5],
  [0,6.85,23.2,7.06],[5,8.52,25.1,6],[14,14.55,30,4.42],
  [23,21.1,33.9,3.56],[28,26.7,34,2.9],[31,30.5,37.4,2.6],[35.3,37,40,1.86],[36,39.25,40,1.48]]:
 $kind=="Tuna"?
 [[-25,39.2,40,1.5],[-24.4,36.7,40,1.88],[-21,28.75,35.35,2.5],
  [-15,19.6,27.6,3.37],[-8,11.73,21.89,4.72],[-3,7.6,19.76,6.4],
  [0,6.85,19.4,7.06],[3,7.6,19.76,6.4],[8,11.73,21.89,4.72],[15,19.6,27.6,3.37],
  [21,28.75,35.35,2.5],[24.4,36.7,40,1.88],[25,39.2,40,1.5]]:
 $kind=="Salmon"?
 [[-18,37.3,38.5,1.5],[-17.3,32,39.6,2.4],[-14,24,39.9,3.1],
  [-8,14.1,37.2,4.71],[-3,8,34.21,6.3],[0,6.85,33.5,7.06],
  [3,8,34.21,6.3],[9,14.8,37.6,4.5],[15,24.5,39.95,3.14],[18.3,32,39.5,2.35],[19,37,38.8,1.54]]:
 [[-20.4,35,36,1.5],[-19.5,29,38.85,2.41],[-16,22,40,3.28],
  [-11,15,37,4.45],[-5,9,31,5.65],[0,6.85,28.4,7.06],[5,9,31,5.65],[11,15,37,4.45],
  [16,22,40,3.28],[19.5,29,38.85,2.41],[20.4,35,36,1.5]];

module swivel(){
    intersection(){
        translate([0,0,Z])sphere(r=B);
        translate([-6,-6,0])cube([12,12,10]);
    }
    translate([0,0,Z])rotate([0,90,0])rotate([0,0,22.5])cylinder(r=A,h=10,$fn=8);
    // Upper and lower lobes share one curved trailing edge.
    P=[[-21.5,31.4,32.06,1.35,.77],[-21.05,29.3,32.56,1.97,.78],
       [-18,23.5,30.77,2.77,.8],[-12,16.43,27.56,3.98,.8],
       [-5.4,10.11,25.86,5.18,.79],[-2.8,7.44,25.65,6.42,.74],
       [0,6.85,25.91,7.06,.68],[3.35,7.54,26.67,6.32,.72],
       [8.6,11.46,29,5.46,.75],[15,16.94,32.8,4.35,.79],
       [22,24.38,37.05,3.44,.8],[27.16,32.48,39.89,2.64,.8],
       [29.12,37.5,39.83,1.95,.75],[29.41,38.91,39.53,1.3,.68]];
    if($kind=="Classic")loft(wing(P,fn*2));
    else loft(wing([for(p=tail_rows())concat(p,[.73])],fn*2));
}
module cuff(){
    a=D[7];p=X[8]-X[7];
    difference(){
        loft(concat(front(a),[body_ring(9.8,6.42,11.77,.65),body_ring(p,6.42,11.56,.69),
            body_ring(p+3.9,6.08,11.01,.70)],
            [for(i=[1:fn/8])let(t=90*i/(fn/8),e=1.55*(1-cos(t)))
            body_ring(p+3.9+1.55*sin(t),6.08-e,11.01-e,.70)]));
        translate([p,0,0])rolling_cavity();
    }
}
module torso(a,b,p){
    loft(concat(front(a),
        [for(j=[1:9]) let(t=j/10,x=mix(.59*a,p+.26*b,t))
            edge_ring(x,mix(a,b,t)*(1+.002*sin(180*t)),0)],
        back(p,b)));
}
module link(i){
    a=D[i-1];p=X[i]-X[i-1];
    legacy(Body_color)stud(a);
    legacy(Body_color)if(i==8)cuff();
    else difference(){
        union(){
            torso(a,D[i],p);
            fins(i);
        }
        translate([p,0,0])pocket(D[i]);
    }
}
// Place successive segments by their actual ball centres. Pitch raises
// the narrow rear body when showing the vertical fin in free space.
function angle(i)=Layout=="Swim"?Tail_sweep*pow(min(8,i)/8,1.65):0;
function pitch(i)=(Layout=="Swim"||Layout=="Assembly"||Layout=="Gallery")?
    -[0,1.8,4,5.25,6.47,6.47,6.47,6.47,6.47,6.47][i]:0;
function pivot(i)=i==9?Z:.392*D[i-1];
function arm(i,x,z)=let(t=pitch(i),y=angle(i),r=x*cos(t)+z*sin(t))
    [r*cos(y),r*sin(y),z*cos(t)-x*sin(t)];
function base(i)=(i==1?[X[0],0,pivot(1)]:
    base(i-1)+arm(i-1,X[i-1]-X[i-2],pivot(i)))-arm(i,0,pivot(i));
module fluke(a=0){
    legacy(Pectoral_and_tail_color)translate([0,0,Z])rotate([a,0,0])translate([0,0,-Z])swivel();
}

// Countershading follows the local depth of each moving section. The
// coloured solids partition the existing mesh without adding any skin.
function palette()=Colour_mode=="Custom"?[Back_colour,Flank_colour,Belly_colour,Detail_colour]:
    $kind=="Hammerhead"?["#555F54","#989E8B","#F4F1DF","#191F20"]:
    $kind=="Thresher"?["#293648","#61778D","#F1F1E9","#121C28"]:
    $kind=="Tuna"?["#0B3452","#628CA2","#DBE4E6","#F5BB33"]:
    $kind=="Salmon"?["#274343","#A4B8BD","#F1F3E9","#131E27"]:
    $kind=="Pike"?["#23371F","#60743C","#E5DB96","#B97836"]:
    ["#405565","#85939D","#F5F4ED","#141B22"];
module legacy(c){if(Colour_mode=="Original")color(c)children();else children();}
function eye_station()=let(P=skull())
    $kind=="Classic"?[29,cheek(29,18.3)+.66,18.3,1]:
    $kind=="Hammerhead"?[14.7,44,8,1.1]:
    $kind=="Pike"?[32,flank(P,32,15.4)+.45,15.4,1.05]:
    $kind=="Salmon"?[22,flank(P,22,15.3)+.45,15.3,1.03]:
    $kind=="Tuna"?[20,flank(P,20,17.1)+.45,17.1,1.28]:
    [19,flank(P,19,17.4)+.45,17.4,1.31];
function origin_x(i)=i==0?0:X[i-1];
function levels(x)=let(
    V=$kind=="Classic"?[[0,15,18],[15,13,18],[35,14.4,19],[47,13.1,20],[60,15.8,22],[72,14.5,22]]:
      $kind=="Hammerhead"?[[0,4.2,8],[17,4.6,8.5],[26,5.2,10.4],[37,8.6,16],[54,10.4,21],[70,10,21]]:
      $kind=="Thresher"?[[0,12,16],[25,10,17],[48,12.4,20.8],[60,14.4,22],[71,13,22]]:
      $kind=="Pike"?[[0,5,9],[18,4,10],[31,6.1,16],[48,7.6,25],[69,8.1,26]]:
      $kind=="Salmon"?[[0,9,13],[15,7,17.3],[30,7.6,22],[47,9.3,26.8],[69,10,28]]:
      [[0,12.5,15],[17,11.9,19.5],[37,14.2,24.2],[54,15.9,25.9],[69,16,26]],
    tail=[[88,36.1],[107,34.4],[124,31.9],[142,29.3],[159,24.6],[179,20.4],[194,16.3],[207,13],[223,11.5],[240,10.5]])
    [for(j=[1:2])lookup(x,concat([for(v=V)[v[0],v[j]]],
        [for(t=tail)[t[0],t[1]*V[len(V)-1][j]/36]]))];
// The same breakpoints on both sides of every seam keep the bands closed.
module stripe(i,k){
    xs=[-18,0,15,17,18,25,26,30,31,35,37,47,48,54,60,69,70,71,72,88,107,124,142,159,179,194,207,223,240];
    translate([-origin_x(i),0,0])rotate([90,0,0])linear_extrude(150,center=true,convexity=6)
      polygon([for(j=[0:1],n=[0:len(xs)-1])
          let(x=xs[j==0?n:len(xs)-1-n],z=levels(x),band=2-k+j)
          [x,band==0?-5:band==3?97:z[band-1]+(j==0?-.042:.042)]]);
}
module spot(i,x,z,rx,rz){
    translate([x-origin_x(i),0,z])rotate([90,0,0])
        scale([rx,rz,1])cylinder(h=46,r=1+$bleed,center=true,$fn=16);
}
module freckles(i){
    rows=$kind=="Pike"?3:2;
    for(r=[0:rows-1],n=[0:20])let(
        x=($kind=="Pike"?56:51)+n*7.75+r*2.35+1.23*sin(n*71+r*54),
        w=levels(x),t=($kind=="Pike"?.19+.30*r:.46+.34*r)+.073*sin(119*n+51*r),
        z=mix(w[0],w[1],t),m=.9+.15*cos(n*89+r*115),
        a=$kind=="Pike"?2.24:1.04,b=$kind=="Pike"?1.38:.85)
        if(x>origin_x(i)+1 && x<(i==0?76:X[i]+11) && x<203 && ($kind=="Pike"||cos(143*n+74*r)<.64))
            spot(i,x,z,a*m,b*m);
}
module pupil(){
    q=eye_station();
    pair()translate([q[0],q[1],q[2]])sphere(r=Eye_size*q[3]/2+.72+$bleed,$fn=32);
}
module fin_zone(i){
    // Leave the fins a solid colour beyond their curved roots.
    if(i==0)pair()translate([48-$bleed,18.1-$bleed,-2])cube([51,58,12+$bleed]);
    if(i==4)pair()translate([12-$bleed,11.3-$bleed,-2])cube([26,23,9+$bleed]);
}
module extra(i,k){
    pike=$kind=="Pike"; tuna=$kind=="Tuna"; salmon=$kind=="Salmon";
    if(i==0 && k==(pike||tuna?0:3))pupil();
    if(k==(pike?3:salmon?1:0))fin_zone(i);
    if(k==3 && tuna && i>=4 && i<=7)
        let(a=D[i-1],b=D[i],m=X[i]-X[i-1],z=.936*a-$bleed)
            translate([0,5,0])rotate([90,0,0])linear_extrude(10)
                polygon([[.53*a,z],[.59*a,z],[m+.26*b,.936*b-$bleed],[m+.55*b,.936*b-$bleed],[m+.55*b,45],[.53*a,45]]);
    if(k==3 && pike && i==4)translate([13,-6,23.72-$bleed])cube([26,12,33]);
    if(Markings && (pike||salmon) && k==(pike?2:3) && i<8)
        freckles(i);
}
// A small overlap prevents coincident internal faces when Manifold joins the colours.
module coat(i){
    p=palette();
    if(Colour_mode=="Original")children();
    else if(i==9)color(p[$kind=="Pike"?3:$kind=="Salmon"?1:0])children();
    else for(k=[0:3])if(k<3 || i==0 || $kind=="Salmon" || i==4 || ($kind=="Tuna" && i>=5 && i<=7))
      color(p[k])intersection(){
        children();
        difference(){
          union(){
            if(k<3)stripe(i,k);
            let($bleed=.045)extra(i,k);
          }
          for(j=[0:3])if(j!=k && (k<3||j>k))let($bleed=-.045)extra(i,j);
        }
      }
}
module fish(){
    coat(0)head();
    for(i=[1:9])translate(base(i))rotate([0,pitch(i),angle(i)])
        coat(i)if(i==9)fluke(Layout=="Swim"||Layout=="Assembly"||Layout=="Gallery"?Fin_rotation:0);
        else link(i);
}
module gallery(){
    labels=["Great White Shark", "Bluefin Tuna", "Hammerhead Shark", "Salmon", "Thresher Shark", "Northern Pike"];
    names=["Classic","Tuna","Hammerhead","Salmon","Thresher","Pike"];
    for(i=[0:5])let($kind=names[i])
        translate([300*(i%2),-152*floor(i/2),0]){
            fish();
            if($preview)color("#607584")translate([134,-65,0])
                linear_extrude(.45)text(labels[i],size=9,halign="center");
        }
}
module fit(){
    $kind="Classic";
    // Two actual adjacent links cropped away from their bearing.
    translate([-20,-17,0])intersection(){
        union(){link(6);translate([X[6]-X[5],0,0])link(7);}
        translate([8,-12,-1])cube([20,24,22]);
    }
    translate([-14,1,0])intersection(){
        union(){cuff();translate([13.5,0,0])fluke();}
        translate([7,-9,-1])cube([25,18,18]);
    }
}
$kind=Species;
scale(S){
    if(Layout=="Gallery")gallery();
    else if(Layout=="Fit")fit();
    else if(Layout=="Part"){
        coat(Part_index)if(Part_index==0)head();
        else if(Part_index==9)fluke();
        else link(Part_index);
    }else if(Layout=="Section")intersection(){
        fish();
        translate([-1,0,-2])cube([275,80,95]);
    }else fish();
}
if($preview && Show_bed && Layout=="Plate")
    %translate([Length/2-135,-135,-1.2])cube([270,270,1.2]);
