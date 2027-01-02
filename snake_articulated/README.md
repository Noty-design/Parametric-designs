# Articulated snake and cobra

Open [Snake_articulated.scad](Snake_articulated.scad) with [Snake_articulated.json](Snake_articulated.json) in the same folder. In the OpenSCAD Customizer, choose **Model → Species → Articulated cobra** for the folding hood. **Classic cobra** uses the shorter head.

## Cobra presets

| Preset | Use |
| --- | --- |
| Cobra - Full plate - 15 mm | [Full U1 plate](3mf/cobra_articulated_15mm_U1.3mf) with 12 links including the tail |
| Cobra - Joint sample - 15 mm | [Two-link test](3mf/cobra_articulated_joint_test_15mm_U1.3mf) for the head and lower pivot |
| Cobra - Raised preview - 90 degrees | Inspect the pose and adjust **Lift angle**. Print the model flat. |

## Printing and posing the cobra

1. Print the two-link test flat. The sample and full plate were checked in the slicer without supports or a brim. Inspect the joint gaps in your slicer and check that both pivots move freely after cooling.
2. Print the full plate in the same orientation. The preset uses a 270 × 270 mm bed. To change the length, set **Link count** or enable **Auto max links** and check the plate fit before export.
3. Lift the hood to 90 degrees and level the head by hand. Slide a short piece of 1.75 mm filament through the aligned holes at the lower pivot and trim it flush. The upper head pivot stays movable.

Choose the eye white and iris separately under **Eyes**. For a color export, keep **Use colors** enabled and set **Color part** to **All**. Verify the four filament assignments in the slicer.

Designed by Notydesign. [CC BY-NC-SA 4.0](../LICENSE.md).
