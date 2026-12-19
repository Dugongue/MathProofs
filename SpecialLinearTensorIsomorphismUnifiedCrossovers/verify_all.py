"""Unified verification runner for SpecialLinearTensorIsomorphismUnifiedCrossovers."""

import os
import subprocess
import sys

SUITES = [
    ("01: Support Lattices, Tori & Cube-Zero Collapse", "verify_01.py"),
    ("02: Equivariant Frames, Char-2 Mixed Discriminant & Log-Norm Compilation", "verify_02.py"),
    ("03: Charged Simultaneous Gluing, Active Width & Character Interfaces", "verify_03.py"),
    ("04: Nonreduced Centroid Descent, Extension Recovery & CSA Isotopes", "verify_04.py"),
    ("05: Spinor-Norm Readout, Non-Reduced Pfaffians & Singular Cyclic Pencils", "verify_05.py"),
    ("06: Canonical Forms, Proof Complexity, Sparse Bounds & Char-2 Trace-Gram", "verify_06.py"),
]


def main() -> int:
    here = os.path.dirname(os.path.abspath(__file__))
    failed = []
    for title, script in SUITES:
        path = os.path.join(here, script)
        print(f"\n=== Running {title} ({script}) ===")
        res = subprocess.run([sys.executable, path], cwd=here, capture_output=True, text=True)
        if res.returncode != 0:
            print(res.stdout)
            print(res.stderr)
            print(f"[FAIL] {script} exited with {res.returncode}")
            failed.append(script)
        else:
            last_lines = [l for l in res.stdout.strip().splitlines() if l.strip()][-3:]
            for l in last_lines:
                print("  ", l)
            print(f"[PASS] {script}")
    print("\n" + "=" * 60)
    if failed:
        print(f"FAILED SUITES ({len(failed)}/{len(SUITES)}): {failed}")
        return 1
    print(f"ALL {len(SUITES)}/{len(SUITES)} VERIFICATION SUITES PASSED (0 FAILURES).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
