# paper-holder v2

Two identical supports hold the bottom edge of landscape A4 sheets on IKEA
SKÅDIS. Each support has a tall curved arm in front and a short mounting plate
with two hooks at the back. The space between the supports is open.

![One support viewed from the front](render/front.png)

## Print

Print [paper-holder.stl](paper-holder.stl) **twice**. The file already rests on
its side, so the layers follow the hooks from the back to their tips.

- **Footprint** — 147.27 × 86.20 mm on the bed, 22 mm tall per support.
- **Supports** — start with supports touching the build plate only. Check the
  lower face of each hook in the slicer preview. The tray itself has a
  continuous side profile.
- **Material** — PETG with a 0.4 mm nozzle and 0.2 mm layers.
- **Walls** — 4 perimeters with 20% infill. Use a brim if the edges lift.

## Mount

Use two slots in one column for each support, 40 mm apart vertically. Space the
two columns 240 mm apart horizontally, or six pitches. Use the same two rows for
both supports.

Push each support straight through the slots and lower it 10.15 mm until the
tongues rest on the rounded bottoms. Lift it by the same distance to remove it.

Centre the stack across both trays with the 297 mm edge down. The pair spans 262
mm from outer edge to outer edge, leaving 17.5 mm of paper beyond each support.
The clear span between trays is 218 mm. The sides are open, so the stack can
slide sideways. Loose sheets may bow between the supports.

## Dimensions

- **One support** — 22 mm wide, 147.27 mm tall and 77.80 mm out from the board.
  The hooks extend another 8.4 mm behind the mounting face.
- **Tray** — 50 mm along the inclined floor between the rear face and the
  extended tangent of the front bend. The floor rises 8° towards the front and
  is 6 mm thick.
- **Arm** — the inner face curves away from the board, from 4° at the lower bend
  to 12° at the tip. The tip is 4 mm thick with a 2 mm radius.
- **Mounting plate** — 7 mm thick, with a rounded top. The two hooks sit in a
  single column near the bottom of the stack.

## Fit

![Two hooks on the short mounting plate](render/back.png)

The SKÅDIS dimensions come from community measurements. The design assumes a 5
mm board with rounded 5 × 15 mm slots, a 40 mm pitch within each row and column,
and a 20 mm offset both across and up to the next row.

The hook legs measure 4.5 × 14.5 mm, leaving 0.25 mm at each side and end during
insertion. The 4.6 mm tongue spans the board and a 0.4 mm gap behind it. The 3
mm leg needs 3.4 mm of clear space behind the board.

## Rebuild

`make build` generates `paper-holder.sc` and `paper-holder.stl` from
`paper-holder.json`. Use `make render-paper-v2` for the two GPU renders and
`make check` for the geometry and Markdown checks.

The hooks follow [iholder-pro](../../iholder-pro/v1/README.md). The side profile
uses two tangent arcs with different radii to taper the arm towards its tip.

- **`tray_depth`** — 50 mm. The inside front bend has a 5 mm radius.
- **`lean_angle`** and **`sweep`** — 8° and 4°. The inner face starts at
  `lean_angle - sweep` and ends at `lean_angle + sweep`.
- **`arm_rise`** — 128 mm from the lower bend to the end of the inner arc.
- **`plate_width`** and **`tip_radius`** — 22 mm and 2 mm.
- **`slot_width`**, **`slot_height`**, **`slot_pitch`** and
  **`board_thickness`** set the board geometry. The three clearance parameters
  set the hook fit.

## What is verified

The calculated volume per support is 33339.516 mm³. SolidCraft reports 33339.524
mm³ and one closed body. Both give a 22 × 86.200 × 147.267 mm bounding box in
mounting orientation. Two other builds at 45 and 55 mm tray depth also produced
one closed body each, with matching bounds and volume differences below 0.001%.

The STL has 11520 triangles and no open edges. The two hook centres and leg
dimensions match the expected grid within 0.01 mm. Physical printing, fit on a
board and support for a full stack of paper remain untested.

## Sources

- [SKÅDIS dimensions](https://getfitprint.app/guides/ikea-skadis-dimensions) for
  the slot pattern and board thickness.
- [Wall paper holder generator](https://stlgen.org/wall-document-holder-generator)
  for the idea of using two separate supports.

## License

[MIT](../../LICENSE)
