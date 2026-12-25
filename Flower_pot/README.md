# Modular Flower Pot

Open [flower_pot.scad](flower_pot.scad) with [flower_pot.json](flower_pot.json) alongside it. The model is self-contained. The Customizer presets include integral pegs, press clips, hidden dowels and combinations of those joints. The files under [beta](beta/) are preserved for old prints. Use the main file for new sets. Socket positions and pin shapes have changed. Print all mating parts using the same profile and dimensions.

## Start with Balanced

The default pot is 150 mm tall, 140 mm across at the foot, 200 mm across below the rim and 216 mm across the lip. The central drain is 30 mm in diameter. The bottom ring prints in one piece. Two more levels each use four identical sectors. The wall tapers at a constant radial thickness, with extra material only at the rim and attachment points.

| Profile | Radial wall | Floor | Solid model volume with hardware |
| --- | ---: | ---: | ---: |
| Light | 1.8 mm | 2.4 mm | 298 cm³ |
| Balanced | 2.4 mm | 3.2 mm | 351 cm³ |
| Strong | 3.2 mm | 4.8 mm | 428 cm³ |

Volumes come from rendered STL geometry at the default dimensions. Slicer settings such as infill and wall count determine filament consumption. These are geometric options without load ratings. Start with Balanced, try Light for a decorative cover, or choose Strong for a stiffer shell. Support a filled pot underneath. Test the fit with your filament before committing to a full set. Use a liner for fine soil and a saucer for water. The joints do not seal.

## Print list for the default configuration

| Display mode | Height index | Copies of the export |
| --- | ---: | ---: |
| Single piece | 0 | 1 |
| Single piece | 1 | 4 |
| Single piece | 2 | 4 |
| All dowels | — | 1 set of 16 |
| All clips | — | 1 set of 16 |

Each sector on a given level has the same geometry. Leave the radial index at 0. Single piece and the hardware exports are oriented on the build plane. One per level collects the three unique shapes. All parts is an inventory layout for splitting in a slicer and may span several build plates. Use Assembly and Cutaway for inspection. Set separation to zero to preview the installed hardware.

1. Insert eight dowels in the upper face of the bottom ring.
2. Fit the four middle sectors over the dowels. Press a dog-bone clip from inside across each upright joint and another across each horizontal joint.
3. Repeat with the eight remaining dowels and the four rim sectors. Install the remaining clips. Check that the faces sit flush and the tabs hold.
4. Adjust connector clearance for dowels. Reduce spring preload if the split ends need too much force. Clip clearance controls the play at the waist. Reprint a clip to check changes in preload.

## Other builds

- Turn off Continuous base for large pots that need split floors. Set Radial pieces to 1 for full rings or both piece counts to 1 for a one-piece pot. Set the drain radius to zero to close the floor.
- Hybrid uses upright dowels between levels and removable clips on both seam directions. Sideways dowels are optional because they complicate closing a rigid ring. Classic gives integral alignment balls. Plain sections have no mechanical retention.
- Select Custom thickness for manual wall and floor dimensions. Select Custom connectors for independent switches. The reinforcement depth follows the socket, taper and curvature. If the Customizer reports crowded joints, reduce connector counts, reduce the number of sections or increase the available height.
- Presets 09–12 carry forward the earlier connector families and thicknesses. The two old JSON labels suggested 3 mm but their stored wall values were 4 mm and 10 mm. Those dimensions are retained under explicit names.
