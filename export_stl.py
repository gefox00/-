#!/usr/bin/env python3
# SPDX-License-Identifier: MPL-2.0
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

"""Export PillMag Alpha 0.2 STL meshes using OpenSCAD."""
from pathlib import Path
import argparse
import subprocess

ROOT = Path(__file__).resolve().parent
PARTS = ('pip_case', 'cartridge_top', 'cartridge_bottom', 'tray', 'shutter')
CONFIGS = {
    'test': {'cols': 1, 'rows': 2, 'sheet_x': 25, 'sheet_y': 33},
    'full': {},  # use SCAD defaults (2 columns x 7 rows)
}

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--openscad', default='openscad', help='OpenSCAD executable path')
    parser.add_argument('--variant', choices=('test', 'full', 'all'), default='all')
    parser.add_argument('--output', type=Path, default=ROOT / 'stl')
    args = parser.parse_args()
    for variant, params in CONFIGS.items():
        if args.variant not in ('all', variant):
            continue
        dest = args.output / variant
        dest.mkdir(parents=True, exist_ok=True)
        for part in PARTS:
            cmd = [args.openscad, '-o', str(dest / (part + '.stl')), '-D', f'part="{part}"']
            for name, value in params.items():
                cmd += ['-D', f'{name}={value}']
            cmd.append(str(ROOT / 'ptp_cs_alpha.scad'))
            subprocess.run(cmd, check=True)
            print(f'Exported {variant}/{part}.stl', flush=True)

if __name__ == '__main__':
    main()
