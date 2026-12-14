"""Reproduce all finite checks in this directory."""
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
for name in ("BorderChecks.py", "DecodingChecks.py", "CharacteristicChecks.py",
             "OnlineChecks.py", "PlaneArithmetic.py", "SUnitChecks.py"):
    print(name, flush=True)
    subprocess.run([sys.executable, "-B", str(root/name)], cwd=root, check=True)
