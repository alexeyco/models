# models

3D-printable models designed in SolidCraft. Each folder holds a model's
SolidCraft design, its print file and a README that documents it.

- **[iholder-pro v1](iholder-pro/v1/README.md)** — wall holder for a MacBook Pro
  16" in a case on IKEA SKÅDIS.
- **[cable-organizer v1](cable-organizer/v1/README.md)** — screw-mounted
  organizer for thirteen 4 mm cables in groups of four, five and four.
- **[paper-holder v1](paper-holder/v1/README.md)** — landscape A4 pocket for
  IKEA SKÅDIS with 50 mm of stack depth and a perforated front.

## Development

`make` lists the targets: `make build` regenerates a model's design and print
file from its script, `make render` redraws its pictures, and `make check` runs
the gates. The toolchain assumptions are at the top of the [Makefile](Makefile).

## License

[MIT](LICENSE)
