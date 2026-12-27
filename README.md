# models

3D-printable models designed in SolidCraft. Each folder holds a model's
SolidCraft design, its print file and a README that documents it.

- **[iholder-pro v1](iholder-pro/v1/README.md)** — wall holder for a MacBook Pro
  16" in a case on IKEA SKÅDIS.
- **[cable-organizer v1](cable-organizer/v1/README.md)** — screw-mounted
  organizer for ten 4 mm cables in groups of three, four and three.

## Development

`make` lists the targets: `make build` regenerates a model's design and print
file from its script, `make render` redraws its pictures, and `make check` runs
the gates. The toolchain assumptions are at the top of the [Makefile](Makefile).

## License

[MIT](LICENSE)
