# cable-organizer v1

A one-piece organizer for thirteen 4 mm cables. Three groups of spring clips
hold four, five and four cables. Four tabs fasten the organizer to a wall or the
underside of a desk.

![The organizer with four mounting tabs](render/front.png)

## Print

Print `cable-organizer.stl` once. The part lies on its side so every layer
follows the curved spring walls from the base to the rounded tops.

- **Material** — PETG for the spring walls.
- **Layer height** — 0.2 mm with a 0.4 mm nozzle.
- **Walls** — 4 perimeters with 20 % infill in the mounting tabs.
- **Supports** — start without supports. Check the upper edges of the horizontal
  holes and their 8.5 mm countersinks for sag before mounting.
- **Bed adhesion** — use a brim if the ends lift. Remove any brim from the cable
  entrances and the gaps at the base.
- **Footprint** — 247.67 × 20 mm on the bed, 17.59 mm tall.

## Mount

The four tabs share the same mounting plane. Use four 4 mm countersunk screws
suited to the surface. The seats match a 90° head 8.5 mm in diameter. Check the
head diameter and angle before mounting.

Measure along the row from the left end. The hole centers are at 6, 80.26,
167.41 and 241.67 mm, halfway across the 17.59 mm width. Use the printed part as
a template to account for shrinkage.

Press each cable into the gap between two rounded spring walls. The walls flex
apart and close around the cable. To remove it, pull the cable back out through
the same gap.

## Dimensions

- **Size** — 247.67 mm along the row, 17.59 mm along the cables and 20 mm out
  from the mounting surface.
- **Groups** — 62.26, 75.16 and 62.26 mm long, including their end walls.
- **Pitch** — 12.90 mm between cable centers within a group.
- **Backing** — 1.88 mm thick under the clips.
- **Tabs** — 12 mm long and 4 mm thick, each with a 4.5 mm through hole.
- **Countersinks** — 8.5 mm across at the face, 2 mm deep with a 90° included
  angle. The straight bore runs through the remaining 2 mm.
- **Screw spacing** — 74.26, 87.16 and 74.26 mm between successive centers.

## Fit

![The thirteen cable openings and hollow spring walls](render/back.png)

The narrowest gap between the spring walls is about 2.26 mm at rest. The walls
need to spread by about 1.74 mm in total to admit a 4 mm cable. The rounded
pockets below the narrow points hold the cables. The hollow spaces inside the
walls give them room to flex.

## Rebuild

`make build` regenerates `cable-organizer.sc` and `cable-organizer.stl` from
`cable-organizer.json`. Use `make render-cable` for the two views and
`make check` for the geometry and Markdown checks.

- **`depth`** — 20 mm. Changing it scales the entire clip profile, including the
  pitch, width and backing.
- **`tab`** — 12 mm. Each extra millimeter adds 4 mm to the total length.
- **`tab_height`** — 4 mm. Keep the tabs thicker than the backing.
- **`bore`** — 4.5 mm. Adjust it for the screws and printer tolerances.
- **`head_diameter`** and **`head_angle`** — 8.5 mm and 90°. Match these to the
  screw head and leave enough thickness for the straight bore.

The sketch repeats the spring profile along the row. A single extrusion along X
forms the organizer. Four through cuts open the mounting holes.

## What is verified

The calculated volume is 30379.989 mm³. SolidCraft reports 30379.988 mm³ and one
closed body. The bounding box matches the dimensions above. Two additional
configurations at 18 and 22 mm depth also built as closed bodies and matched the
calculated volumes and bounding boxes.

The STL has 88404 triangles and no open edges. Its volume is 0.032 % smaller
than the solid. The organizer has yet to be printed or mounted. The fit of the
cables and the spring action still need a physical test.
