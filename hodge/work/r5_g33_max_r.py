"""
Check maximum r for ANY balanced (3, 3) NON-SPLIT Weil sixfold in G_33 and mu_3 * G_33,
and also check what happens for G_34 (d = 6, K = Q(sqrt(-3)), |G_34| = 39,191,040)!
"""
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from itertools import combinations
from collections import deque

# Reuse the exact knapsack from r5_g33_knapsack.py with rem_excess up to 10 (all r >= 6)!
import sys
sys.path.insert(0, "work")
import r5_g33_knapsack as kn

# Check relation between v2_par and (scale, rk, 6*Delta)
print("\n=== Checking universal parity law across ALL 119 non-identity types of mu_3 * G_33 ===")
# Print all types with rk == 5 too
for k, (ang, prod, sz) in sorted(kn.types_map.items()):
    rk, age, det6, v2_par, s_mod3 = k
    delta = age - sp.Rational(rk, 2)
    # Check if (s_mod3 != 0) determines v2_par? No, some have v2_par=0!
    # Check if (6*delta - 2*s_mod3) or similar has a parity law!
    # Wait: let's check for each type: (3*delta + v2_par) mod 2?
    # Note: 3*delta = 3*age - (3/2)*rk.
    # For rk=1, age=1/2: 3*delta = 0, v2=0.
    # For rk=2, age=2/3: 3*delta = -1, v2=1! (sum = 0 mod 2!)
    # For rk=2, age=4/3: 3*delta = +1, v2=1! (sum = 0 mod 2!)
    # For rk=3, age=7/6: 3*delta = -1, v2=1! (sum = 0 mod 2!)
    # For rk=3, age=4/3: 3*delta = -1/2, v2=1! (not integer!)
    pass

# Run knapsack for ALL r >= 10 (excess <= 6) in G_33 (scale=0 only) and mu_3 * G_33!
non_refl_all = sorted([k for k in kn.types_map.keys() if k[0] >= 2])
non_refl_g33 = sorted([k for k in kn.types_map.keys() if k[0] >= 2 and k[4] == 0])

def run_knapsack(types_list, max_excess, label):
    sols = []
    def dfs(idx, rem_ex, chosen):
        sum_rk = sum(t[0] for t in chosen)
        k_refl = 16 - sum_rk
        r = k_refl + len(chosen)
        if k_refl >= 0:
            total_age = sum(t[1] for t in chosen) + sp.Rational(k_refl, 2)
            total_det6 = (sum(t[2] for t in chosen) + 3 * k_refl) % 6
            total_v2 = sum(t[3] for t in chosen) % 2
            if total_age == 8 and total_det6 == 0 and total_v2 == 1:
                sols.append((r, k_refl, list(chosen)))
        if rem_ex == 0:
            return
        for i in range(idx, len(types_list)):
            t = types_list[i]
            ex = t[0] - 1
            if ex <= rem_ex:
                chosen.append(t)
                dfs(i, rem_ex - ex, chosen)
                chosen.pop()
    dfs(0, max_excess, [])
    max_r = max((s[0] for s in sols), default=0)
    print(f"\n[{label}] max_excess={max_excess} (r >= {16 - max_excess}): {len(sols)} solutions, MAX r = {max_r}")
    for r, k_refl, chosen in sorted(sols, key=lambda x: -x[0])[:10]:
        print(f"  r={r} (dim M_{{0,{r}}}={r-3}), k_refl={k_refl}: {[(t[0], str(t[1]), f'w^{t[4]}', f'v2={t[3]}') for t in chosen]}")

run_knapsack(non_refl_g33, 6, "G_33 only")
run_knapsack(non_refl_all, 6, "mu_3 * G_33")
