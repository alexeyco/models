# iholder-pro v1

Wall holder for a MacBook Pro 16" in a case on IKEA SKÅDIS: two identical
printed parts with eight hooks in five rows, whose trays hold the laptop leaning
back against the board.

![The holder, seen from the front left](render/front.png)

## Print

Print `iholder-pro.stl` twice. The file is already laid on its side face, the
orientation the hooks need: every layer then runs along a hook instead of across
it.

- **Supports** — touching the build plate only. Expect a small pillar behind the
  plate under each hook, eight in all. They meet the lower flank of a hook only;
  the round end that sits in the slot prints as a wall and stays clean.
- **Layer height** — 0.2 mm with a 0.4 mm nozzle.
- **Walls** — 4 perimeters, 15 to 25 % infill.
- **Material** — PETG or PLA; PETG near a radiator or in direct sun.
- **Bed adhesion** — a brim. The part stands 52 mm tall on its side face.
- **Footprint** — 118 × 68 × 52 mm on the bed, 185 cm³ of solid material.

## Mount

The hooks land on five rows of slots 20 mm apart, two hooks and one by turns.
That is how SKÅDIS staggers its slots. Hang the two holders at any multiple of
40 mm; 280 mm apart suits the 356 mm laptop with 38 mm of overhang on each side.

```mermaid
stateDiagram-v2
    [*] --> Inserted: push the eight hooks straight in
    Inserted --> Locked: let go, the holder drops 10.2 mm
    Locked --> Inserted: lift the holder 10.2 mm
    Inserted --> [*]: pull it off the board
```

Lower the laptop into both trays. It leans back 5°: 28 mm off the board at the
tray and 6 mm at its top edge.

## Dimensions

- **Size** — 52 wide, 118 tall, 68 deep.
- **Tray** — 21.5 deep, for a laptop up to 20 mm thick; the lip is 50 high.
- **Lean** — 5° back; 28 mm from the board at the tray, 6 mm at the top edge of
  a 250 mm tall laptop. A taller laptop loses 0.9 mm of that gap per centimetre
  and touches the board at 319 mm.
- **Hook** — 4.5 wide and 14.5 tall, with round ends; its 3 mm leg ends 3.4 mm
  behind a 5 mm board.
- **Drop** — 10.2 mm. The legs then overlap the back face of the board by 9.9 to
  11.3 mm.

## Fit

![The holder from behind, with its eight hooks](render/back.png)

- **Slot** — 5 × 15 mm in a 5 mm board, from community measurements; IKEA
  publishes no drawing.
- **Hook width** — 4.5 mm, 0.25 mm to each slot wall: a sliding fit with little
  play.
- **Hook ends** — round, 0.25 mm from the round ends of the slot. The lower end
  settles into the slot's round bottom and centres itself.
- **Board gap** — 0.4 mm between the plate and the back face of the board, the
  clearance community guides recommend.
- **Wall gap** — SKÅDIS stands about 15 mm off the wall with its own fittings,
  which leaves room for the legs.

## Design notes

- **Side profile.** The part is one sketch, extruded along its width. All rounds
  live in that profile, where they print as vertical walls. The end faces stay
  sharp: a round on the face that touches the bed would sag.
- **Lean.** The back is one wedge. Its face leans back by `lean_angle` from the
  tray up to a round top, and the tray floor is parallel to the outside bottom.
- **Loads.** A 2.5 kg laptop puts about 12 N on each holder. The most loaded
  part is the root of a top-row hook, in bending: an estimated 0.6 MPa per
  kilogram of the whole load, so 1.5 MPa for the laptop. Printed PLA or PETG
  holds roughly 50 MPa within a layer, which puts the breaking load near 80 kg
  on a pair of holders. Creep under a sustained load argues for staying below 10
  kg. The slot edges of the board may dent before that.

## Rebuild

`make build` regenerates `iholder-pro.sc` and `iholder-pro.stl` from
`iholder-pro.json`, `make render` redraws the pictures, and `make check` runs
the gates. The Makefile at the repository root names its assumptions.

Change a value in `iholder-pro.json`, then run `make build`; SolidCraft shows
the same parameters when you open `iholder-pro.sc`. The ones you are likely to
touch:

- **`laptop_thickness`** — 20 mm. The tray is this plus `tray_clearance`.
- **`lip_height`** — 50 mm, the height of the front lip above the tray floor.
- **`laptop_height`**, **`top_gap`** — 250 mm and 6 mm. With `lean_angle` they
  set `tray_offset`, so the laptop keeps `top_gap` at its top edge.
- **`hook_side_clearance`**, **`hook_end_clearance`** — 0.25 mm each.
- **`board_thickness`**, **`slot_width`**, **`slot_height`** — measure your
  board and set them before changing the clearances.
- **`side_margin`** — 3.5 mm of plate beyond the outer slot; it sets the width.
- **`top_margin`** — 9 mm of plate above the top hook; it sets the height.

## What is verified

SolidCraft measures 184893.01 mm³ for the default design. That matches an
independent analytic model of the profile and the eight hooks within 0.001 %.
Six other parameter sets, tried before the board gap went from 0.3 to 0.4 mm,
built into one closed body and matched as closely. The STL is watertight: 39140
triangles, no open edges and a volume within 0.02 % of the model.

Not verified: the part was neither printed nor fitted to a board. The print
settings, the fit and the load figures above are engineering estimates.

## Sources

- **SKÅDIS** — slot, pitch, stagger and thickness from community guides such as
  [KapyCAD](https://kapycad.com/en/academy/standards/ikea-skadis); measure your
  own board.
- **MacBook Pro 16″** — 35.57 × 24.81 × 1.68 cm and 2.14 kg per
  [Apple](https://support.apple.com/en-us/121554). The tray is sized for a
  laptop 20 mm thick and 250 mm tall in its case: the thickness is the owner's
  figure, the height an estimate.

## License

[MIT](../../LICENSE)
