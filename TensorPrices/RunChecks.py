"""Run the integrated extension checks from any working directory."""
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent.parent
if __name__ == "__main__":
    for directory,names in [
        ("GeometricConstraintSolvers",["CheckEngine","ArithmeticChecks","GeometryChecks","FieldChecks"]),
        ("TensorPrices",["ExactPowersChecks","TensorCompilerChecks","CatalystChecks","EtaleChecks",
                         "BinaryCatalysts","TransferChecks","CurveCheck"])]:
        for name in names:
            print("Checking",directory,name,flush=True)
            subprocess.run([sys.executable,"-B",name+".py"],cwd=root/directory,check=True)
    print("All integrated checks passed.")
