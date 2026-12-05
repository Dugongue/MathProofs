import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace CloneFreeQuartic

theorem pair_identity (a b : ℝ) :
    2 * (a ^ 4 + b ^ 4) = 2 * (a ^ 2 + b ^ 2) ^ 2 - (2 * a * b) ^ 2 := by
  ring

/-- The contribution from unmatched mass cannot exceed the better endpoint. -/
theorem imbalance_envelope (u M : ℝ) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    u ^ 2 * M + 4 * u * (1 - u) + 2 * (1 - u) ^ 2 ≤ max 2 M := by
  have hu2 : 0 ≤ 1 - u ^ 2 := by nlinarith [mul_nonneg hu (sub_nonneg.mpr hu1)]
  calc
    _ = u ^ 2 * M + (1 - u ^ 2) * 2 := by ring
    _ ≤ u ^ 2 * max 2 M + (1 - u ^ 2) * max 2 M := by
      exact add_le_add (mul_le_mul_of_nonneg_left (le_max_right _ _) (sq_nonneg u))
        (mul_le_mul_of_nonneg_left (le_max_left _ _) hu2)
    _ = _ := by ring

end CloneFreeQuartic

#print axioms CloneFreeQuartic.pair_identity
#print axioms CloneFreeQuartic.imbalance_envelope

/-!
# A clone-free normalized quartic with an exact clique minimum

Let G be a nonempty finite graph with n vertices and clique number ω. Use just two real variables a_i,b_i per vertex. With x=(a,b), set

```
P_c(x)=3||x||₂⁴−2Σ_i(a_i⁴+b_i⁴)−4c Σ_{ij∈E} a_i b_i a_j b_j.
```

For rational c this gives a rational fully symmetric fourth-order coefficient tensor in dimension 2n. Every entry with an even-multiplicity index list is one. Indeed the baseline has degree-four coefficients 1 on x_i⁴ and 6 on x_i²x_j², and each graph edge uses four different variables.

**Theorem.** For every real c≥2 the exact sphere minimum is

```
min_{||x||₂=1} P_c(x) = 3−max(2, M),   M=c/2+(1−c/2)/ω.
```

If c>2 and M>2, every minimizer is supported on a maximum clique of G (counting vertex pairs). On that clique, a_i²=b_i²=1/(2ω), and the nonzero products a_i b_i have one common sign. Conversely every such assignment attains the minimum.

**Proof.** Put s_i=a_i²+b_i², t_i=2|a_i b_i|, and u=Σ_i t_i, so 0≤t_i≤s_i, Σ_i s_i=1 and 0≤u≤1. The subtracted part of P_c is at most

```
2Σ_i s_i² − Σ_i t_i² + c Σ_{ij∈E} t_i t_j.
```

Write e_i=s_i−t_i≥0. On the simplex the maximum of Φ(z)=Σ_i z_i²+cΣ_{ij∈E}z_i z_j is exactly M. Indeed along the redistribution of any two nonadjacent positive weights, Φ is strictly convex since its edge term is affine and its square term strictly convex. No maximizer can use such a pair. On a clique of size r it is c/2+(1−c/2)Σ z_i². For c≥2 its maximum there is achieved by uniform weights, and taking the largest clique gives M. If c>2 equality on a clique requires the weights there to be uniform and the clique to have size ω.

By homogeneity, Σ_i t_i²+cΣ_{ij∈E} t_i t_j ≤ u²M, including u=0. Also Σ_i t_i e_i≤u(1−u) and Σ_i e_i²≤(1−u)². Expanding s=t+e, the displayed upper bound is therefore at most

```
u²M + 4u(1−u) + 2(1−u)² = u²M + 2(1−u²).
```

The one-coordinate vector attains subtracted value 2. Taking a_i=b_i=1/√(2ω) on a maximum clique and zero elsewhere attains M. This proves the minimum formula. If M>2, equality forces u=1, hence t=s. The characterization of Φ maximizers now gives the claimed magnitude conditions. If M>2 then ω≥2, and equality in replacing products by their absolute values on clique edges forces a common sign. The bound also quantifies near balance: when M>2, any unit input of subtracted value at least M−η satisfies 1−u²≤η/(M−2).

## Linear dimension and exact rational witnesses

For any input CLIQUE threshold 3≤k≤n, take c strictly between 6+4/(k−1) and 6+4/(k−2), for example their arithmetic mean. The graph term changes no prescribed normalized entries. If ω≤k−1 then the displayed sphere minimum is strictly positive. If ω≥k then it is negative, with a rational witness obtained by setting a_i=b_i=1 on a k-clique and zero elsewhere, using homogeneity. Thus positivity testing under the paired-index normalization is coNP-hard via a polynomial-time many-one reduction from CLIQUE on the negative side. The coefficient tensor has dimension 2n and a constant-size palette of entries depending on k (even-multiplicity entries one, the graph entries −c/6, and zero elsewhere). At the midpoint choice, the sphere minimum is at least 1/(k−1)² in the no case and at most −1/[k(k−2)] in the yes case. These follow by substituting clique numbers k−1 and k, respectively, into the formula. The exact formula recovers ω from the sphere minimum whenever it lies below one.

The setting is the fixed paired-index normalization of Ke and Honorio. The graph maximization is a diagonal-weighted version of the Motzkin–Straus argument. The new estimate uses an exact tradeoff in the two variables at each vertex to eliminate cloning. The companion Lean file checks the pair identity and the final imbalance bound. [Normalized tensor setting](https://jmlr.org/papers/v23/22-0232.html) · [Motzkin and Straus](https://doi.org/10.4153/CJM-1965-053-6)
-/
