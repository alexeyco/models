# paper-holder v1

An open-top pocket for landscape A4 sheets on IKEA SKÅDIS. Three hooks on each
end wall hold the pocket against the board, which forms the back of the pocket.
The front repeats the board's staggered slot pattern across 15 horizontal
positions and 8 rows.

![The paper pocket and its perforated front](render/front.png)

## Print

Print `paper-holder.stl` once. The file rests on one narrow end, with the
perforated front vertical. Each layer runs along the hooks from the end wall to
the tips of the legs.

- **Footprint** — 160 × 61.4 mm on the bed, **325 mm tall**. Allow extra room
  for a brim around the end wall.
- **Supports** — support the upper end wall inside the pocket and the hooks
  along the open back. The open back gives access for removing the supports.
  Check the rounded edges on the bed side for overhangs in the first layers.
- **Material** — PETG, with a 0.4 mm nozzle and 0.2 mm layers.
- **Walls** — 4 perimeters. Check that the slicer fills the thin end walls and
  the hook roots.

## Mount

Choose two columns of slots 320 mm apart. Each takes three hooks at 40 mm
intervals. Leave two staggered rows below the lowest hooks and one above the
highest hooks for the front slots. Push all six hooks straight through the slots
and lower the holder until the tongues rest on the rounded bottoms. Lift it to
remove it.

The holder drops 10.15 mm from centred insertion. Once seated, the lowest hooks
occupy the board row behind the third row of front slots. All 60 front slots
then line up with the board. The 50 mm pocket separates the two faces.

Slide the sheets in from above with the 297 mm edge down. The 210 mm edge stands
52.4 mm above the rim. Leave room behind the front slots for any accessory hooks
that project into the paper stack.

## Dimensions

- **Outside** — 325 mm wide, 160 mm tall and 53 mm out from the board. The hooks
  extend 8.4 mm behind the mounting face.
- **Pocket** — 315 mm clear width and 50 mm clear depth. A centred A4 sheet has
  9 mm of clearance at each end.
- **Walls** — 3 mm front, 5 mm straight ends and a 2.4 mm base. The exterior
  edges and corners have a 1.5 mm radius.
- **Front** — 60 through slots, alternating 7 and 8 per row from the bottom up.
  Their centres span 280 × 140 mm. The first and last rows sit 10 mm from the
  edges. Each slot has a 0.5 mm bevel at 45° on the front face. The opening
  measures 6 × 16 mm at the face and 5 × 15 mm through the remaining 2.5 mm.

## Fit

![The open back with three hooks on each end wall](render/back.png)

The SKÅDIS dimensions come from community measurements. The design assumes a 5
mm board with 5 × 15 mm rounded slots, a 40 mm pitch within each row and column,
and a 20 mm offset both across and up to the next row.

The hook legs measure 4.5 × 14.5 mm, leaving 0.25 mm at each side and end during
insertion. The 4.6 mm tongue spans the board and a 0.4 mm gap behind it. The 3
mm leg needs 3.4 mm of clear space behind the board.

## Rebuild

`make build` generates `paper-holder.sc` and `paper-holder.stl` from
`paper-holder.json`. Use `make render-paper` for the two GPU renders and
`make check` for the geometry and Markdown checks.

- **`depth`** — 50 mm from the board to the inside of the front panel.
- **`wall`** and **`side_wall`** — 3 mm and 5 mm. Each end wall centres on a
  hook column and carries the hooks directly. The front slots lie entirely
  between the end walls.
- **`base_thickness`** — 2.4 mm. The bottom of the first slot is 2.5 mm above
  the outside base, leaving 0.1 mm between the floor and the opening.
- **`corner_radius`** — 1.5 mm. Keep it below the base thickness.
- **`slot_bevel`** — 0.5 mm. This sets both the depth and the width of the
  bevel. Keep it below the front wall thickness. The inside edge stays square to
  leave the bottom row clear of the floor.
- **`mount_drop`** sets the vertical offset of the hooks from the front grid.
  The lowest hook centre sits 39.85 mm above the base. Adding the 10.15 mm drop
  puts its board slot centre at 50 mm, level with the third front row.
- **`slot_width`**, **`slot_height`**, **`slot_pitch`** and
  **`board_thickness`** set the board geometry. The two rectangular patterns set
  the row counts.
- **`hook_side_clearance`**, **`hook_end_clearance`** and **`board_clearance`**
  set the fit. The hooks use the same tongue and leg profiles as
  [iholder-pro](../../iholder-pro/v1/README.md).

## What is verified

The calculated volume is 261733.719 mm³. SolidCraft reports 261736.860 mm³,
0.0012% higher. Both give a 325 × 61.4 × 160 mm bounding box in mounting
orientation. Two other builds at 40 and 48 mm depth also produced one closed
body each, with matching bounds and volume differences below 0.002%.

The STL has 61594 triangles and no open edges. The slot outlines at the front
face, at the end of the bevel and inside the pocket match the expected positions
and dimensions within 0.01 mm. Seating the tongues on the nominal board grid
gives a centre offset below 0.001 mm for all 60 slots. The holder has yet to be
printed, fitted to a board or tested with a full stack or front accessories.

## Sources

- [SKÅDIS dimensions](https://getfitprint.app/guides/ikea-skadis-dimensions) for
  the slot pattern and board thickness.
- [Skadis A4 Sheet holder](https://3dgo.app/models/makerworld/469763) for the
  accessory slots on the front.
- [A4 Paper Holder](https://3dgo.app/models/makerworld/1882943) for an example
  of a pocket with separate mounting pegs.

## License

[MIT](../../LICENSE)
