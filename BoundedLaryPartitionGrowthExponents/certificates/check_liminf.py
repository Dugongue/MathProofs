#!/usr/bin/env python3
"""Numerical control for Theorem L (not part of the proof).

For 2 <= l <= 7 and l <= k <= l^2-1, compare the growth ratio of the window minima
min_{l^m <= n < l^{m+1}} b_{k,l}(n) with L(k).  Cases where polynomial factors make the
finite windows converge slowly are re-checked by iterating b(l^m) through the digit-0
transfer matrix out to m = 300.
Needs: g++ -O2 -o mn mn.cpp  (mn.cpp is in this directory).
"""
import subprocess, math, os, numpy as np
from mats import mats
here = os.path.dirname(os.path.abspath(__file__))
if not os.path.exists(os.path.join(here, 'mn')):
    subprocess.run(['g++', '-O2', '-o', os.path.join(here, 'mn'), os.path.join(here, 'mn.cpp')], check=True)
def L(l, k):
    a, r = divmod(k, l); c = l - 1 - r
    return float(a) if a + r <= l - 1 else ((a + 1) + math.sqrt((a + 1) ** 2 - 4 * c)) / 2
def ratio_at_powers(l, k, m=300):
    A = mats(l, k); W = len(A[0]); x = np.array([1, 1] + [0] * (W - 2), dtype=object)
    for _ in range(m): x, prev = A[0].dot(x), x
    return float(x[0]) / float(prev[0])
n = bad = 0
for l, M in [(2, 24), (3, 15), (4, 12), (5, 10), (6, 9), (7, 8)]:
    for k in range(l, l * l):
        out = subprocess.run([os.path.join(here, 'mn'), str(l), str(k), str(M)], capture_output=True, text=True).stdout.split('\n')
        r = float([x for x in out if x][-1].split('ratio=')[1].split()[0]); pred = L(l, k); n += 1
        if abs(r - pred) / pred < 0.01 or (pred == 1 and r < 1.05): continue
        r2 = ratio_at_powers(l, k)
        status = "ok at m=300" if abs(r2 - pred) < 1e-9 * pred else "MISMATCH"
        bad += status == "MISMATCH"
        print(f"l={l} k={k}: window ratio {r:.4f}, b(l^m) ratio {r2:.12f}, L = {pred:.12f}  [{status}]")
print(f"{n} cases checked, {bad} mismatches")
