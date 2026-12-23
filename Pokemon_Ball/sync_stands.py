"""Rebuild the single-file Brepia stand view after editing pokemon_ball.scad."""
from pathlib import Path
import re
root = Path(__file__).resolve().parent
src = (root / "pokemon_ball.scad").read_text(encoding="utf-8")
head, body = src.split("/* [Hidden] */", 1)
# Keep the existing stand preset keys. All geometry is owned by the main SCAD.
def section(a, b):
    return head.split("/* [" + a + "] */", 1)[1].split("/* [" + b + "] */", 1)[0].strip()
controls = section("Stand design", "Ball size")
controls = controls.replace("none:No stand,", "")
controls = re.sub(r"// In the stand gallery[^\n]*\ngallery_balls = true;\n", "", controls)
controls = controls.replace("Select Stand only under View and export to print one.", "Turn Show Ball off to compare empty stands.")
designs = section("Ball design", "Stand design").split("// Show the markings")[0]
designs = designs.replace(" in Assembled view", "").replace("ball_type =", "preview_type =")
defaults = dict(display_mode='show_ball ? "assembled" : "stand"', ball_diameter="stand_diameter",
                lid_open_angle="preview_angle", ball_type="preview_type", gallery_balls="show_ball",
                button_style='"integrated_ring"', button_projection="0.1")
header = """/* Display stands by Notydesign · CC BY-NC-SA 4.0
   Generated from pokemon_ball.scad by sync_stands.py.
   This file opens on its own in OpenSCAD and Brepia.
   To print a stand, choose one design and turn Show Ball off. */

/* [View] */
// Turn off before exporting a single stand.
show_ball = true;
// Outside diameter of the ball in mm.
stand_diameter = 100; // [60:0.01:140]
// The compact wall shelf displays a closed ball.
preview_angle = 0; // [0:5:80]

/* [Ball design] */
""" + designs.strip() + "\n\n/* [Stand design] */\n" + controls + "\n\n/* [Hidden] */\n"
for name, value in re.findall(r"^(\w+) = ([^;]+);", head, re.M):
    if not re.search(r"^" + name + r" =", header, re.M):
        header += name + " = " + defaults.get(name, value) + ";\n"
assert "module gallery_view" in body and "preview_type =" in header
(root / "pokemon_ball_stands.scad").write_text(header + body, encoding="utf-8")
