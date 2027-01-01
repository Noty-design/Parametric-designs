/* ========================================================================== 

   dragon_articulated
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Description
   A modular dragon with a print-in-place articulated spine and tail.
   The head, neck, wings and legs are printed separately and fitted after printing.

   Choose Assembly to pose the dragon or Plate to lay out all parts for printing.
   Use Fit to test the joint clearances before printing the full model.
   ========================================================================== */ 

/* [View] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view = false;
Layout = "Assembly"; // [Assembly,Plate,Spine,Head,Neck,Wings,Front_legs,Rear_legs,Keys,Fit,Section]
// Preview the assembly with its tail bending to the side.
Tail_sweep = 0; // [-45:1:45]
// Swivel the head on top of the neck.
Head_turn = 0; // [-30:1:30]
Neck_turn = 0; // [-15:1:15]
Show_wings = true;
Show_bed = true;

/* [Printing] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_printing = false;
// Show the space for an 8 mm outer brim around the chin in preview only.
Brim_guide = true;

/* [Dragon] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dragon = false;
Tail_links = 8; // [6:1:8]
Horn_length = 1; // [0.75:0.05:1.15]
Wing_span = 1.10; // [0.85:0.05:1.15]
Spines = 1; // [0.6:0.05:1.2]
Eye_depth = 1; // [0.7:0.05:1.15]

/* [Fit in mm] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_fit_in_mm = false;
// Radial gap in the captured joints.
Clearance = 0.38; // [0.32:0.02:0.46]
// Per side for keyed legs and wing tabs.
Fit_gap = 0.16; // [0.10:0.02:0.30]
// Radial fit for head and neck.
Pivot_gap = 0.20; // [0.12:0.02:0.32]

/* [Colors] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_colors = false;
Body_color = "#E8DDCB";
Horn_color = "#E8DDCB";
Wing_color = "#E8DDCB";
Claw_color = "#E8DDCB";

/* [Resolution] */
Quality = "Normal"; // [Draft,Normal,Fine]

/* [Hidden] */
fn=Quality=="Fine"?64:Quality=="Normal"?40:24;
$fn=fn;
C=Clearance;
Segment_gap=8;
function mix(a,b,t)=a+(b-a)*t;
function clip(t)=min(1,max(0,t));
function smooth(t)=let(u=clip(t)) u*u*(3-2*u);
function sp(t,k)=sign(t)*pow(abs(t),k);
function gauss(t)=exp(-t*t);
function unit(v)=v/norm(v);
function spline(V,u)=let(i=min(len(V)-2,floor(u)), t=u-i,
    a=V[max(i-1,0)],b=V[i],c=V[i+1],d=V[min(i+2,len(V)-1)])
    b+.5*t*(c-a+t*(2*a-5*b+4*c-d+t*(3*b-a-3*c+d)));
function xyz3(q)=[q[0],q[1],q[2]];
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
module shell(a,b,p) {
    start=.505*a; end=p+.36*b;
    fillet=.085;
    k=fn/8;
    loft(concat(
        front(a),
        [for(j=[1:4]) let(t=j/5) edge_ring(mix(start+fillet*a,end-fillet*b,t),mix(a,b,t)*(1+.009*sin(180*t)),0)],
        [for(j=[0:k]) let(t=90*j/k,u=fillet*sin(t)) edge_ring(end-fillet*b+u*b,b,fillet*(1-cos(t)))]
    ));
}
// Revolved captive ball. The tapered foot starts on the bed.
// The underside of the connecting bar bridges between two printed islands.
module stud(d) {
    color(Body_color){
    r=.249*d; z=.392*d;
    rotate_extrude(convexity=4)
        polygon(concat([[0,0],[.109*d,0]],
            [for(i=[0:fn*3/8]) let(t=-45+135*i/(fn*3/8))
                [max(0,r*cos(t)),z+r*sin(t)]]));
    w=.102*d; h=.12*d; f=.033*d;
    loft([for(x=[.11*d,.56*d])
        [for(v=[[w,-h+f],[w,h-f],[w-f,h],[-w+f,h],[-w,h-f],[-w,-h+f],[-w+f,-h],[w-f,-h]])
            [x,v[0],z+v[1]]]]);
}
}
// The lower opening provides extra room for the foot. The roof closes
// on a 45-degree slope. Clearance is an absolute offset in mm.
module pocket(d) {
    r=.249*d+C; z=.392*d;
    rotate_extrude(convexity=4)
        polygon(concat([[0,-1],[.178*d+C,-1],[.178*d+C,0]],
            [for(i=[0:fn/4]) let(t=-35+80*i/(fn/4)) [r*cos(t),z+r*sin(t)]],
            [[0,z+sqrt(2)*r]]));
    loft([for(x=[0,.45*d]) let(w=.109*d+C+.365*x,h=.186*d+C,f=.047*d)
        [for(v=[[w,-h+f],[w,h-f],[w-f,h],[-w+f,h],[-w,h-f],[-w,-h+f],[-w+f,-h],[w-f,-h]])
            [x,v[0],z+v[1]]]]);
}

// Sweep elliptical sections perpendicular to the end-to-end axis. Columns
// are x, y, z and the two radii. The guide vector sets the first axis.
module sweep(P,guide=[0,1,0],n=0,k=0){
    steps=k>0?k:round(fn/6);
    sides=n>0?n:fn;
    L=len(P)-1;
    loft([for(i=[0:steps*L]) let(t=i/steps,q=spline(P,t),
        v=unit(xyz3(spline(P,min(L,t+.001))-spline(P,max(0,t-.001)))),
        b=unit(cross(v,guide)),a=cross(b,v))
        [for(j=[0:sides-1]) xyz3(q)+a*q[3]*cos(j*360/sides)+b*q[4]*sin(j*360/sides)]]);
}
module oval(p,r){color(Body_color)translate(p)scale(r)sphere(1);}
module floor_cut(z=0){translate([-200,-200,z-160])cube([500,400,160]);}
module pin(r,h){cylinder(r=r,h=h-.6);translate([0,0,h-.6])cylinder(r1=r,r2=r-.55,h=.6);}
// A keyed bar with a sloping roof. The lower flats face the plate.
// The diagonal offset keeps the requested clearance normal to each facet.
module key(g=0,length=16.4){
    a=4+g; b=3.25+g; c=1+(2-sqrt(2))*g; r=.65+(sqrt(2)-1)*g;
    rotate([-90,0,0])linear_extrude(length)
        polygon([[-a,-.9-(sqrt(2)-1)*g],[-r,-4.25-g],[r,-4.25-g],
                 [a,-.9-(sqrt(2)-1)*g],[a,b-c],[a-c,b],[-a+c,b],[-a,b-c]]);
}
module bars(n=4){
    for(i=[0:n-1])translate([(i-(n-1)/2)*12,-8.2,3.25])key();
}
module fin(x,z,d){
    F=[[-.12,-.02,.216,.145],[0,.007,.184,.117],[.09,.042,.14,.091],
       [.168,.113,.113,.069],[.218,.182,.095,.047],[.246,.243,.058,.032],[.258,.269,.019,.016]];
    loft([for(i=[0:fn])let(q=spline(F,6*i/fn)) [for(j=[0:fn-1])let(t=j*360/fn)
       [x+d*(q[1]+q[2]*cos(t)),d*q[3]*sin(t),z+d*Spines*q[0]]]]);
}
// Raised chest, cropped for the rotating neck seat.
module chest(){
    profiles=[[-20,.4,14,17],[-19.5,4.1,10,21],[-17,9.3,5.4,27.7],[-13,14,.7,32],
        [-9.5,16.3,-.25,34],[0,18,0,33],[7,17,0,30.5],[13,15.1,0,27.7],
        [15.1,14.4,0,26.8],[16.8,13.7,.3,25.9],[17.44,12.4,1.1,24.6]];
    difference(){
        loft([for(i=[0:fn*2])let(q=spline(profiles,i*5/fn))
            // Flat landing and a steep chamfer under the rear lip.
            let(base=q[0]>13?max(0,1.12*(q[0]-16.82)):q[2])
            [for(p=body_ring(q[0],q[1],q[3]-base,.68))p+[0,0,base]]]);
        floor_cut();translate([-40,-30,31])cube([70,60,30]);
        translate([7,0,0])pocket(29);
        pair()translate([1,9.35,15])key(Fit_gap,14);
    }
    translate([-6,0,29])pin(4.5,10);
}
// Each wing slides into a seat inclined to match its flat underside.
module wing_axis(){translate([0,0,13])rotate([49,0,0])children();}
module blade(g=0,slot=false){
    translate([26-g,slot?5.9:6.5,-g])cube([8+2*g,slot?16:10.4,4.2+2*g]);
}
module saddle(){
    stud(29);
    difference(){
        shell(29,28,32);
        translate([32,0,0])pocket(28);
        pair()translate([-7,0,0])wing_axis()blade(Fit_gap,true);
    }
}
module hips(){
    stud(28);
    difference(){
        color(Body_color)shell(28,23,29);
        translate([29,0,0])pocket(23);
        pair()translate([21,5.5,12])key(Fit_gap,13);
    }
    color(Horn_color)fin(20,24.6,24);
}
// Tapering print-in-place chain. Each ball is centred at 0.392 d.
N=Tail_links;
function dim(i)=23-12*pow(i/N,.94);
function step(i)=.48*(dim(i)+dim(i+1));
function run(i)=i==0?0:run(i-1)+step(i-1);
module terminal(d){
    profile=[[.59,.5],[.73,.59],[1.02,.58],[1.44,.487],[1.99,.275],[2.42,.121],[2.59,.05],[2.655,.022]];
    // Keep a narrow bed contact under the blade. The end rises at 48 degrees.
    loft(concat(front(d),[for(j=[1:fn])let(q=spline(profile,7*j/fn),
        h=1.864*q[1],top=h+max(0,.932-h)*smooth((q[0]-.75)/1.44)*.67,
        base=max(0,(q[0]-2.12)*1.10),foot=.56+.13*smooth((q[0]-.59)/.28))
        [for(p=body_ring(d*q[0],d*q[1],d*(top-base),foot))p+[0,0,d*base]]]));
}
module tail_link(i){
    a=dim(i);
    stud(a);
    if(i==N)color(Body_color)terminal(a);
    else{
        b=dim(i+1);p=step(i);
        difference(){
            color(Body_color)shell(a,b,p);
            translate([p,0,0])pocket(b);
        }
        color(Horn_color)fin(.84*a,.46*(a+b),a*.89);
    }
}
// Neck rings have slanted edges, joined by a solid central core.
module neck(){
    prof=[[31,11.1],[31.9,11.65],[33.5,11.9],[37.65,11.55],[38.65,10.7],
        [39.1,9.87],[39.6,9.85],[41.3,10.53],[42.5,10.86],[46.9,10.44],
        [47.85,9.71],[48.22,8.56],[48.78,8.54],[50.38,9.12],[51.6,9.35],[54,8.98],[55.2,7.25]];
    difference(){
        union(){
            color(Body_color)loft([for(i=[0:fn*2])let(q=spline(prof,i*8/fn),h=q[0],t=(h-31)/24.2,
                x=-6-11*smooth(t*.92),r=q[1])
                [for(j=[0:fn-1])let(a=j*360/fn)
                    [x+r*cos(a),r*sin(a),h+2.35*cos(a)*sin(180*t)]]]);
            color(Body_color)translate([-17,0,53])pin(3.9,9);
            color(Horn_color){
                translate([2.35,0,37])fin(0,0,21);
                translate([-1.9,0,46])fin(0,0,20);
                translate([-8.6,0,52.4])fin(0,0,17);
            }
        }
        translate([-6,0,29])cylinder(r=4.5+Pivot_gap,h=10.6);
        translate([-6,0,39.58])cylinder(r1=4.5+Pivot_gap,r2=.4,h=4.55);
    }
}
// Long muzzle, recessed almond eyes, cheek ridges, nostrils and a
// fine smile are all features of the skin itself.
skull_stations=[
    [-51,.85,49,52.8],[-50.42,3.98,47.72,54.45],[-49,5.46,46.94,55.25],
    [-46.7,6.1,47.26,56.15],[-41.3,6.8,49.05,58.74],[-36.5,8,50.84,62.88],
    [-31.6,10,52.6,67.48],[-26.6,11.9,54,70.89],[-21.45,12.05,54.75,72.05],
    [-17,10.23,54.83,71.22],[-13.55,7.42,55,69.9],[-10.46,4.22,56.2,67.6],[-9.62,.8,59,64]];
function skin(q,angle)=let(
    x=q[0],a=angle>90?180-angle:angle,
    c=max(0,cos(a)),s=sin(a),z=mix(q[2],q[3],.5+.5*sp(s,.93)),
    cheek=gauss((x+26)/5.8)*gauss((a+12)/19),
    u=(x+32.8)/4.85,v=(z-61.31-.762*(x+32.8)+.39*(1-u*u))/2.69,
    er=sqrt(u*u+v*v*(1+.87*u*u)),
    eye=Eye_depth*(2.15*exp(-pow(er,10))-1.38*exp(-pow(er/.792,4))),
    brow=1.55*gauss((x+31.7)/7.1)*gauss((a-47)/12.6),
    nose=1.54*exp(-pow(norm([(x+48.14)/.79,(a-31)/11.5]),3)),
    lip=49.55+.36*(x+49)+.39*sin(13*(x+49)),
    smile=.83*gauss((z-lip)/.299)*smooth((-26-x)/7)*smooth((x+51)/1.2),
    relief=.82*cheek+brow-eye-nose-smile,
    y=q[1]*sp(c,.91)+c*relief,
    zz=z+s*(.64*brow-.81*eye-.83*nose-.62*smile))
    [x,angle>90?-y:y,zz];
module horn(){
    translate([-25,7.12,66.2])scale([Horn_length,1,Horn_length])
        sweep([[-1,-.4,-1,4.3,4.3],[1.6,.65,3.69,4.31,4.21],
          [6.9,2.65,8.58,3.48,3.55],[13.2,4.26,11.85,2.62,2.77],
          [19.9,5.1,14.05,1.94,1.92],[24.1,5.45,16.62,1.06,1.14],
          [25.33,5.54,18.3,.65,.66],[25.87,5.65,19.12,.24,.24]]);
    sweep([[-22,9,60.9,2.44,2.84],[-17.63,10.3,62.4,2.28,2.64],
        [-13.84,11.36,64.14,1.59,1.78],[-10.1,12.41,67.42,.3,.34]]);
}
module head(){
    difference(){
        union(){
            color(Body_color)loft([for(i=[0:fn*4])let(q=spline(skull_stations,3*i/fn))
                [for(j=[0:2*fn-1])skin(q,-90+j*180/fn)]]);
            color(Horn_color)pair()horn();
        }
        translate([-17,0,40])cylinder(r=3.9+Pivot_gap,h=22.65);
        translate([-30,-20,40])cube([26,40,15.2]);
        // Tangent flat on the chin. Surface normal matches the print pose.
        rotate([0,45,0])floor_cut(-.74);
    }
}
// Planar membrane with concave bays and raised fingers on its upper face.
function bez(p,t)=p[0]*pow(1-t,3)+3*p[1]*t*pow(1-t,2)+3*p[2]*t*t*(1-t)+p[3]*t*t*t;
function arc(p)=[for(i=[0:fn-1])bez(p,i/fn)];
module wing(){
    blade();
    translate([0,14.7,0])scale([1,Wing_span,1])translate([0,-13,0]){
        linear_extrude(1.65,convexity=6)
        polygon(concat(
          arc([[24.4,14],[28,22],[36.6,43],[34.6,53.8]]),
          arc([[34.6,53.8],[34.1,56.9],[31,58.4],[36.6,62.4]]),
          arc([[36.6,62.4],[52,74.9],[87,82.4],[111.4,76.4]]),
          arc([[111.4,76.4],[113,75.9],[113,75.2],[110.2,74.9]]),
          arc([[110.2,74.9],[84,71.5],[81.3,59.7],[85.1,51.3]]),
          arc([[85.1,51.3],[85.7,49.75],[85.05,49.65],[83.85,50]]),
          arc([[83.85,50],[67.6,55],[56.76,43.6],[61.7,31.1]]),
          arc([[61.7,31.1],[62.3,29.3],[61.5,29.4],[60.1,29.84]]),
          arc([[60.1,29.84],[47.6,34.4],[39,25.6],[36.4,14]]),
          [[36.4,14]]));
        // Sections lie with their flat side on the plate.
        spar([[29.9,14,5.63,5.55],[32.6,21,4.52,5.44],[36.85,36,3.8,4.66],
            [38,49,3.33,4.1],[37,58.9,3.35,4.03]]);
        spar([[34.7,57,1.3,2.1],[37,59.83,3.88,4.96],[49,66.4,3.17,4.76],
            [68,72.59,2.83,4.22],[88,75.89,2.14,3.24],[105,76.5,1.4,2.41],[111.68,75.81,.49,1.57]]);
        spar([[37.9,58.9,2.72,3.47],[51.6,59,2.32,3.18],[67,56.58,1.65,2.62],[84.36,50.96,.6,1.64]]);
        spar([[38.6,57.4,2.41,3.24],[47.3,50.1,1.9,2.96],[54.26,41.53,1.46,2.49],[60.96,30.73,.54,1.67]]);
    }
}
module spar(P){
    m=len(P)-1;
    loft([for(i=[0:fn])let(t=m*i/fn,q=spline(P,t),
        v=P[m]-P[0],a=atan2(v[1],v[0]))
        [for(j=[0:fn/2])let(s=q[2]*cos(360*j/fn))
            [q[0]-sin(a)*s,q[1]+cos(a)*s,j==0||j==fn/2?0:q[3]*sin(360*j/fn)]]]);
}
module toes(x,y,f){
    translate([x,y,-7.2])scale([f,f,1]){
        color(Body_color)hull(){
            oval([0,0,.4],[7.82,8.36,4.38]);
            translate([0,0,-2.87])scale([6.12,6.65,1])cylinder(r=1,h=.24);
        }
        for(i=[-1:1])translate([abs(i)*1.32,i*4.52,0])rotate([0,0,-i*9]){
            color(Body_color)hull(){
                oval([-3.3,0,.23],[5.3,3.22,3.54]);
                translate([-4.4,0,-2.85])scale([3.85,2.1,1])cylinder(r=1,h=.18);
            }
            color(Claw_color)sweep([[-5.37,0,.22,2.16,2.55],[-7.96,0,.3,2.23,2.54],
                [-10.37,0,-.87,1.67,1.91],[-11.87,0,-2.25,.84,1.14],[-12.65,0,-2.86,.28,.39]]);
        }
    }
}
module leg(rear=false){
    difference(){
        union(){
            if(!rear){
                oval([1,22.69,14.4],[9.55,7.63,11.31]);
                color(Body_color)hull(){
                    oval([1.7,22.94,14],[8.9,7.21,9.76]);
                    oval([4.4,25.9,4.54],[6.7,6.47,6.94]);
                }
                color(Body_color)hull(){
                    oval([4.4,25.9,4.54],[6.7,6.47,6.94]);
                    oval([-5.68,29.8,-5.27],[5.49,5.67,4.82]);
                }
                toes(-7.3,30,1);
            }else{
                oval([59.5,18.94,12.3],[9.72,7.68,12.17]);
                color(Body_color)hull(){
                    oval([58.24,20.23,7.4],[6.68,6.36,6.8]);
                    oval([65.15,22.26,-4.34],[4.8,4.68,3.75]);
                    oval([68.15,21.82,3.05],[5.45,5.21,5.32]);
                }
                color(Body_color)hull(){
                    oval([68.15,21.82,3.05],[5.45,5.21,5.32]);
                    oval([68.2,22.36,-5.7],[5.04,4.62,4.31]);
                }
                toes(65.93,22.7,.87);
            }
        }
        floor_cut(-10);
        translate([-40,-40,-20])cube([150,40+(rear?14.36:18.3),60]);
        translate(rear?[60,12,12]:[1,16,15])key(Fit_gap,10.94);
    }
}
module leg_keys(){
    color(Body_color){
        translate([1,9.9,15])key();
        translate([60,6,12])key();
    }
}

// Pose each segment by rotating about the actual captured ball centre.
// The upward curl is a display pose. Gravity will relax it on the table.
function pitch_angle(i)=lookup(i*8/N,[[0,5],[1,9],[2,8],[3,4],[4,0],[5,-6],[6,-13],[7,-20],[8,-27]]);
function yaw_angle(i)=Tail_sweep*i/N;
function orient(i,x,z)=let(t=pitch_angle(i),r=x*cos(t)+z*sin(t))
    [r*cos(yaw_angle(i)),r*sin(yaw_angle(i)),z*cos(t)-x*sin(t)];
function origin(i)=i==0?[68,0,.392*dim(0)]-orient(0,0,.392*dim(0)):
    origin(i-1)+orient(i-1,step(i-1),.392*dim(i))-orient(i,0,.392*dim(i));
module spine(posed=false){
    color(Body_color)chest();
    color(Body_color)translate([7,0,0])saddle();
    translate([39,0,0])hips();
    for(i=[0:N])
        if(posed)translate(origin(i))rotate([0,pitch_angle(i),yaw_angle(i)])tail_link(i);
        else translate([68+run(i),0,0])tail_link(i);
}
module swivel(x,a){
    translate([x,0,0])rotate([0,0,a])translate([-x,0,0])children();
}
module assembly(){
    translate([0,0,10]){
        spine(true);
        swivel(-6,Neck_turn){
            neck();
            swivel(-17,Head_turn)head();
        }
        pair(){
            leg();
            leg(true);
            leg_keys();
            if(Show_wings)color(Wing_color)wing_axis()translate([0,0,4.2])mirror([0,0,1])wing();
        }
    }
}
module head_on_bed(){
    translate([61,0,.74])rotate([0,-45,0])head();
    if($preview && Brim_guide)
        %color("#38A6AD",.35)translate([-8.5,0,.01])scale([10,12,1])cylinder(r=1,h=.10);
}
module plate(){
    if($preview && Show_bed) %color("#677482",.3)translate([-135,-135,-1.1])cube([270,270,1]);
    translate([-103,0,0])spine();
    pair(){
        if(Show_wings)color(Wing_color)translate([-145,22,0])wing();
        translate([-2,28,10])leg();
        translate([-16,28,10])leg(true);
    }
    translate([109,50,-31])neck();
    translate([90,-59,0])head_on_bed();
    translate([18,-95,0])bars();
}
// Ball and socket cut from two adjoining links, plus detachable fit gauges.
module sample(){
    a=dim(N-1);b=dim(N);p=step(N-1);
    difference(){
        translate([-p,0,0])shell(a,b,p);
        pocket(b);
    }
    tail_link(N);
}
module fit(){
    translate([-14,-17,0])sample();
    translate([-33,3,0])difference(){
        cube([28,12,12]);
        translate([7,-1,6])key(Fit_gap,11);
        translate([16-Fit_gap,-1,3.9-Fit_gap])cube([8+2*Fit_gap,11,4.2+2*Fit_gap]);
    }
    translate([-26,21,3.25])key();
    translate([-13,21,0]){
        translate([-4,0,0])cube([8,10,4.2]);
        translate([-6,9,0])cube([12,3,4.2]);
    }
    translate([8,9,0]){
        cylinder(r=7,h=2);
        translate([0,0,1.9])pin(4.5,8.1);
    }
    translate([8,26,0])difference(){
        cylinder(r=7,h=7);
        translate([0,0,-1])cylinder(r=4.5+Pivot_gap,h=9);
    }
}
module dragon(){
    if(Layout=="Assembly")assembly();
    if(Layout=="Plate")plate();
    if(Layout=="Spine")translate([-103,0,0])spine();
    if(Layout=="Head")head_on_bed();
    if(Layout=="Neck")translate([9,0,-31])neck();
    if(Layout=="Wings")color(Wing_color)pair()translate([-68,0,0])wing();
    if(Layout=="Front_legs")pair()translate([4,0,10])leg();
    if(Layout=="Rear_legs")pair()translate([-62,0,10])leg(true);
    if(Layout=="Keys")bars();
    if(Layout=="Fit")fit();
    if(Layout=="Section")difference(){
        sample();
        translate([-25,-25,-1])cube([70,25,30]);
    }
}
dragon();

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
    _p=Layout=="Plate"; _a=Layout=="Assembly"; _tail=floor(N/2);
    _pg_loc0=_a?origin(_tail)+[0,0,10+dim(_tail)*.5]:_p || Layout=="Spine"?[run(_tail)-35,0,dim(_tail)*.5]:undef;
    _pg_loc1=_p?[81,-59,18]:_a?[-6,0,0]+_pg_z([-11,0,0]+_pg_z([-4,0,72],Head_turn),Neck_turn):Layout=="Head"?[-9,0,18]:undef;
    _pg_loc2=_p?[98,50,12]:_a?[-11,0,51]:Layout=="Neck"?[0,0,12]:undef;
    _pg_loc3=!Show_wings?undef:_a?[0,0,23]+_pg_x([60,14.7+45*Wing_span,3],49):_p?[-85,36.7+45*Wing_span,2]:Layout=="Wings"?[-8,14.7+45*Wing_span,2]:undef;
    _pg_loc4=_p?[-103,0,15]:_a?[0,0,24]:undef;
    _pg_cards=[
        if(Labels_view) [undef,"View",[
            _pg_line("Layout",Layout),
            _pg_line("Show_bed",Show_bed)],0],
        if(Labels_view) [_pg_loc0,"Tail",[
            _pg_line("Tail_sweep",Tail_sweep)],0],
        if(Labels_view) [_pg_loc1,"Head",[
            _pg_line("Head_turn",Head_turn)],0],
        if(Labels_view) [_pg_loc2,"Neck",[
            _pg_line("Neck_turn",Neck_turn)],0],
        if(Labels_view) [_pg_loc3,"Wing",[
            _pg_line("Show_wings",Show_wings)],0],
        if(Labels_printing) [_pg_loc1,"Printing",[
            _pg_line("Brim_guide",Brim_guide)],1],
        if(Labels_dragon) [_pg_loc0,"Tail",[
            _pg_line("Tail_links",Tail_links),
            _pg_line("Spines",Spines)],2],
        if(Labels_dragon) [_pg_loc1,"Head",[
            _pg_line("Horn_length",Horn_length),
            _pg_line("Eye_depth",Eye_depth)],2],
        if(Labels_dragon) [_pg_loc3,"Wing",[
            _pg_line("Wing_span",Wing_span)],2],
        if(Labels_fit_in_mm) [_pg_loc0,"Tail",[
            _pg_line("Clearance",Clearance)],3],
        if(Labels_fit_in_mm) [_pg_loc4,"Body",[
            _pg_line("Fit_gap",Fit_gap)],3],
        if(Labels_fit_in_mm) [_pg_loc2,"Neck",[
            _pg_line("Pivot_gap",Pivot_gap)],3],
        if(Labels_colors) [_pg_loc4,"Body",[
            _pg_line("Body_color",Body_color)],4],
        if(Labels_colors) [_pg_loc1,"Head",[
            _pg_line("Horn_color",Horn_color)],4],
        if(Labels_colors) [_pg_loc3,"Wing",[
            _pg_line("Wing_color",Wing_color)],4],
        if(Labels_colors) [undef,"Colors",[
            _pg_line("Claw_color",Claw_color)],4]
    ];
    _pg_layout(_pg_cards,[_p?-135:-60,_p?-135:-75,0],[max(135,run(N)+90),_p?135:75,95]);
}
if($preview && (Labels_view ||
    Labels_printing ||
    Labels_dragon ||
    Labels_fit_in_mm ||
    Labels_colors)) _pg_annotations();
