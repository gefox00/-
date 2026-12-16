# TPU 85A mock PTP — mechanism test only

Reusable, open-backed hollow domes. No real medicine. Do not ingest test tokens.
Matches Alpha 0.4 measured profile: 2x7, 49x99 mm, pitches 25x13 mm, pocket 14x7x5.5 mm, offset Y -2.5 mm (provisional).
Flange 0.4 mm (0.15 mm thicker than nominal sheet); wall and crown 0.6 mm.
Check slicer coverage of the thin wall and unsupported crown bridge before printing; do not force a tight cartridge.
The shape is not a validated surrogate for blister fracture, actual medication ejection force, safety or hygiene.

From repository root, `python3 export_stl.py --mock-only` generates both variants and the perforated test token using the current product SCAD dimensions. For direct, standalone exports with the Alpha 0.4 default dimensions:

```sh
openscad -o mock_ptp_2x7.stl tests/mock_ptp.scad
openscad -o mock_ptp_1x2.stl -D cols=1 -D rows=2 -D sheet_x=25 -D sheet_y=33 -D offset_y=0 tests/mock_ptp.scad
openscad -o test_slug.stl -D 'part="test_slug"' tests/mock_ptp.scad
```

Print mock with flange flat on bed, TPU 85A, direct feed, 0.4 mm nozzle, 0.2 mm layer, slow speed per material profile. Use thin wall detection and check bridge; no supports inside hollow pockets. Optional perforated, bright PETG test token for motion observation only; there is no foil backing or retention mechanism.
Local OpenSCAD renders for these three STLs succeeded; mesh checks: one connected watertight shell each; respective extents 48x108x5.5, 25x33x5.5, and 11x5x3.2 mm. Those checks apply to the original Alpha 0.2 mock files only; Alpha 0.4 revised meshes, exporter and cartridge fit have not yet been run/verified. Physical printing and operation not yet tested. Store test tokens apart from medicines.
