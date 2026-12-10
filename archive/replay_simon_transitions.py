#!/usr/bin/env python3
"""Check SimonAtoms and then SimonTransitions serially in a private temporary directory."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--project', required=True, type=Path)
parser.add_argument('--log', type=Path, default=HERE / 'simon_transitions_lean_replay.jsonl')
args = parser.parse_args()
log = args.log.resolve()
runner = HERE / 'replay_lean.py'
common = [sys.executable, str(runner), '--project', str(args.project.resolve()), '--log', str(log)]
rc = 1
try:
    with tempfile.TemporaryDirectory(prefix='simon-transitions-') as cache:
        for source, options in [
            ('SimonAtoms', ['--module-root', str(HERE), '--olean', str(Path(cache) / 'SimonAtoms.olean')]),
            ('SimonTransitions', ['--import-dir', cache]),
        ]:
            proc = subprocess.run([*common, '--source', str(HERE / (source+'.lean')), *options],
                                  check=False, timeout=92)
            rc = proc.returncode
            if rc:
                break
finally:
    with log.open('a', encoding='utf-8') as stream:
        print(json.dumps({'driver_pid': os.getpid(), 'driver_exit_code': rc}), file=stream)
raise SystemExit(rc)
