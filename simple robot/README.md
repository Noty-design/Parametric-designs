# Simple Robot

The primary parametric model is `simple_robot.scad`. Choose PLA, PETG or Manual and Loose, Medium or Tight in the Customizer. The print layout, assembled view and joint calibration layout remain available. The other joint styles are retained.

Digital validation at the default dimensions: the PLA and PETG ball-joint versions both export as 11 closed, separate bodies in print and assembled layouts; the calibration layouts each export as six closed bodies. Physical snap-fit and durability testing are still pending. Print the calibration pairs before the full robot. Inspect the slicer preview, use local support under the horizontal balls if required, and keep support out of sockets and relief slots.

`stl/simple_robot.stl` is the updated PLA Medium export. The pre-existing `stl/simple_robot_1.stl` and `3mf/simple_robot_U1.3mf` are legacy exports from before the joint update; regenerate them from the current model before using them to evaluate the new design. Local calibration STLs, PETG export, comparison images and archived baseline are kept in the ignored `fit_test/` folder when present.

## Print and Viewer refinement

The rounded bodies now use an equivalent Minkowski construction, verified visually in Brepia Viewer. The face-up print layout is mirrored and the hands share a rear plane with the forearms. At default dimensions the PLA and PETG exports have 11 closed parts, and the nominal print footprint is about 165 x 131 mm with at least 3.75 mm between part bounding rectangles. In the neutral pose, uniform-density static center of mass lies approximately 3.6 mm inside the support polygon. This does not establish actual stability or joint retention.

Representative isolated PLA elbow, knee and shoulder intersections were sampled at 0, +/-15 and +/-30 degrees about one axis per joint. These are rigid collision samples, not a physical range or durability test. Results are retained locally in fit_test/viewer_fix/results.json. Local ball support remains recommended; support-free slicing is not verified.
