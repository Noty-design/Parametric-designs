# Articulated spectacled cobra

Open [cobra_articulated.scad](cobra_articulated.scad) with the matching JSON file alongside it. The default plate uses a 15 mm body, 12 links including the tail, and a 270 x 270 mm bed.

## Print and pose

1. Start with the [two-link joint sample](3mf/cobra_articulated_joint_test_15mm_U1.3mf). Print flat. Check that the head and lower pivot both move freely after cooling.
2. Print the [full U1 plate](3mf/cobra_articulated_15mm_U1.3mf) in the same orientation. Inspect the slicer preview for material in the joint gaps. The sample and plate were checked in the slicer without supports or a brim. Test the fit on your own printer.
3. Lift the hood to 90 degrees and level the head by hand. Slide a short piece of 1.75 mm filament through the aligned holes at the lower pivot and trim it flush. The upper head pivot stays movable.

## Customizer

- Select **Plate** for the full print, **Cobra** for the short test or **Raise** for a preview of the raised neck.
- Keep **Species** set to **Cobra** for the folding hood. Choose the eye white and iris separately under **Eyes**.
- Set **Link count** manually or turn on **Auto max links** to fill the selected bed. Check the fit before exporting.
- Keep **Use colors** enabled and **Color part** set to **All** for a color export. Verify the four filament assignments in the slicer.

Designed by Notydesign. [CC BY-NC-SA 4.0](../LICENSE.md).
