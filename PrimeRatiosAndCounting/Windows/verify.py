"""Verify the exact rectangular formula and both conjectures. Python 3.9+ and C++17."""
from math import comb
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as tmp:
    exe = str(Path(tmp) / "enumerate.exe")
    subprocess.run(["g++", "-std=c++17", "-O3", str(here / "count.cpp"), "-o", exe], check=True)
    raw = subprocess.check_output([exe], text=True)
terms = [tuple(map(int, row.split())) for row in raw.splitlines()]
assert len(terms) == 816
assert sum(z for r,c,u,v,z in terms) == 2619669
assert all(r+c <= 10 and max(u,v) <= 6 and (u*v == 0 or u+v <= 6) for r,c,u,v,z in terms)

def gap(m, r, u):
    """Insert m-r blank lines in u specified nonempty gaps."""
    if not u:
        return int(m == r)
    return comb(m-r-1, u-1) if m >= r+u else 0

def count(h, w):
    return sum(z*gap(h-4, r, u)*gap(w-4, c, v) for r,c,u,v,z in terms)

D = [[125064,73198,36952,13200,2496],
     [73198,18967,3972,300],
     [36952,3972,432],
     [13200,300],
     [2496]]

def formula(h, w):
    return sum(z*comb(h-8, i)*comb(w-8, j)
               for i,row in enumerate(D) for j,z in enumerate(row))

for h in range(8,21):
    for w in range(8,21):
        assert count(h,w) == formula(h,w)
print("Verified rectangular formula.")

def quartic(n):
    return 416*n**4 - 6704*n**3 + 42495*n**2 - 127724*n + 155688

assert all(formula(n,n) == quartic(n) for n in range(8,13))
initial = [0]*4 + [count(n,n) for n in range(4,8)]
assert initial[4:] == [0,235,9716,43201]
def a(n):
    return initial[n] if n < 8 else quartic(n)
coefs = [sum((-1)**i*comb(5,i)*a(n-i) for i in range(min(n,5)+1)) for n in range(13)]
assert coefs == [0]*5 + [235,8541,-3029,3869,1132,-1212,430,18]
print("Verified A146126 and degree-four polynomial.")
