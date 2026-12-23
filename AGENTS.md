# models

3D-printable models designed in SolidCraft. Each model lives in its own folder
as `name/vN/` with the design, the print file and a README that documents it;
the root [README.md](README.md) lists them. The [Makefile](Makefile) holds every
toolchain command.

## Working in this repository

- **Script is the source.** A model's `name.json` command script is the
  hand-written source of its design; `make build` regenerates `name.sc` and
  `name.stl` from it. `render/scene.json` derives the scene for the pictures
  from `name.sc`. Change a script and rebuild, so the generated files stay in
  step.
- **Parameters drive everything.** Write each sketch coordinate and feature size
  as an expression over the script's parameters, and give every parameter a
  `comment`. A typed number in a sketch stops following the design.
- **One extrusion along X.** Models print on their side face: keep them one
  side-profile sketch extruded along X, plus hooks. The profile may carry any
  round or slope; a feature that changes along X, such as a fillet on an end
  face, prints as an overhang.
- **Record the board.** SKÅDIS dimensions are community measurements, not an
  IKEA drawing. The model README states each one and what was not test-fitted.
- **Write in English.** READMEs, parameter comments and commit messages.

## Checks

- `make check` — the gates: the script builds one closed body, and Markdown
  passes Prettier. Narrow targets: `make check-model`, `make format-check`.
- Set `SOLIDCRAFT_CLI` when `solidcraft-cli` is not on PATH; on macOS it is
  `/Applications/SolidCraft.app/Contents/MacOS/solidcraft-cli`.
- After a geometry change, go beyond `make check-model`: compute the expected
  volume and bounding box from the parameters yourself, compare them with
  `solidcraft-cli eval`, and build the script with two other parameter sets into
  a scratch folder. Report the compared numbers.
- `SOLIDCRAFT_GPU=cpu solidcraft-cli snapshot` — the GPU snapshot writes black
  frames; this flag draws a real image for framing checks.
- `render` takes the camera from a setup saved in the scene script
  (`render.settings.set`); it has no camera flag. Renders take minutes: run them
  with `--timeout 3600` in the background.

## SolidCraft script traps

- Positive extrude and `start_offset` both run along the sketch normal; for a
  plane given as `{origin, x_dir, y_dir}` that is `x_dir × y_dir`.
- `solid.pattern.rectangular` normalizes `dir1` and takes numbers only;
  `spacing1` is the distance along that direction and may be an expression.
- `run --save` over an existing design leaves `name.sc.bak`; remove it.
- A rebuilt `name.sc` gets a new document id, so it differs in git even when the
  design did not change. Rebuild after a script change only.
- `solid.move` turns about the world origin and applies the translation
  afterwards; a bare angle is in degrees.
- `render.settings.set` refuses an area light whose half-edges are not
  orthogonal to about 1e-6: keep the vectors at full precision.
- `render --setup` refuses `--samples`, `--progressive`, `--lighting` and
  `--tone-map`; only `--width`, `--height` and `--exposure` override the saved
  setup. Change the rest in the setup itself.

## Git boundaries

- Commit, push and tag only on the user's explicit request.
- Leave changes in the working tree that are not yours as they are.
