#!/usr/bin/env python3
# SPDX-License-Identifier: MPL-2.0
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

"""Export PillMag Alpha 0.6 candidate STL meshes using OpenSCAD."""
from pathlib import Path
import argparse
import subprocess
import re

ROOT = Path(__file__).resolve().parent
PARTS = ('eject_unit', 'mag_frame_top', 'mag_frame_bottom', 'tray')
LEGACY_PARTS = ('pip_case', 'cartridge_top', 'cartridge_bottom', 'tray')
CONFIGS = {
    'test': {'cols': 1, 'rows': 2, 'sheet_x': 25, 'sheet_y': 33, 'offset_x': 0, 'offset_y': 0},
    'support': {'cols': 2, 'rows': 2, 'sheet_x': 49, 'sheet_y': 33, 'offset_x': 0, 'offset_y': 0},
    'full': {},  # use SCAD defaults (2 columns x 7 rows)
}

MOCK_DIMENSIONS = ('cols', 'rows', 'pitch_x', 'pitch_y', 'sheet_x', 'sheet_y',
                   'pocket_x', 'pocket_y', 'pocket_h', 'sheet_r', 'offset_x', 'offset_y', 'pocket_r')

def mock_dimensions(overrides):
    # Read the current CAD defaults rather than silently drifting out of sync.
    # Numeric literal defaults are required; fail clearly if they become expressions.
    source = (ROOT / 'ptp_cs_alpha.scad').read_text(encoding='utf-8')
    result = {}
    for name in MOCK_DIMENSIONS:
        if name in overrides:
            result[name] = overrides[name]
            continue
        match = re.search(r'(?<![\w])' + re.escape(name) + r'\s*=\s*(-?[0-9]+(?:\.[0-9]+)?)\s*;', source)
        if match is None:
            raise ValueError(f'Expected numeric SCAD default for {name}; update exporter')
        result[name] = match.group(1)
    return result

def export(args, source, dest, part, params):
    cmd = [args.openscad, '-o', str(dest), '-D', f'part="{part}"']
    for name, value in params.items():
        cmd += ['-D', f'{name}={value}']
    cmd.append(str(ROOT / source))
    subprocess.run(cmd, check=True)
    print(f'Exported {dest}', flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--openscad', default='openscad', help='OpenSCAD executable path')
    parser.add_argument('--variant', choices=('test', 'support', 'full', 'all'), default='all')
    parser.add_argument('--output', type=Path, default=ROOT / 'stl')
    parser.add_argument('--mock-only', action='store_true', help='Export only TPU mock sheets and test token')
    parser.add_argument('--no-mock', action='store_true', help='Export only product parts')
    parser.add_argument('--legacy-names', action='store_true', help='Use old pip_case/cartridge_* STL names')
    parser.add_argument('--fit-only', action='store_true', help='Export only the 0.8 mm sheet fit grid')
    args = parser.parse_args()
    if sum([args.mock_only, args.no_mock, args.fit_only]) > 1:
        parser.error('--mock-only, --no-mock and --fit-only are mutually exclusive')
    for variant, params in CONFIGS.items():
        if args.variant not in ('all', variant):
            continue
        dest = args.output / variant
        dest.mkdir(parents=True, exist_ok=True)
        if not args.mock_only and not args.fit_only and (dest / 'shutter.stl').exists():
            print(f'Note: {dest / "shutter.stl"} is an obsolete Alpha 0.5 file; not used in Alpha 0.6. Existing file left untouched.', flush=True)
        if args.fit_only:
            export(args, 'ptp_cs_alpha.scad', dest / 'fit_grid.stl', 'fit_grid', params)
            continue
        if not args.mock_only:
            for part in (LEGACY_PARTS if args.legacy_names else PARTS):
                export(args, 'ptp_cs_alpha.scad', dest / (part + '.stl'), part, params)
        if not args.no_mock:
            export(args, 'tests/mock_ptp.scad', dest / 'mock_ptp.stl', 'mock_ptp', mock_dimensions(params))
    if not args.no_mock and not args.fit_only:
        export(args, 'tests/mock_ptp.scad', args.output / 'test_slug.stl', 'test_slug', {})

if __name__ == '__main__':
    main()

