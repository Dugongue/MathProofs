import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators
open Equiv

namespace MatchingValuation

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Cost of the assignment encoded by a permutation. -/
def assignmentCost (cost : Matrix n n ℕ) (σ : Perm n) : ℕ :=
  ∑ i, cost (σ i) i

/-- The first possible residue is the sum of unit products of minimum assignments. -/
def minimumCoefficient (cost : Matrix n n ℕ) (u : Matrix n n ℤ) (k : ℕ) : ℤ :=
  ∑ σ : Perm n, if assignmentCost cost σ = k then ∏ i, u (σ i) i else 0

/-- An integer permanent with specified entry powers has a matching-level
leading-coefficient formula, allowing cancellation among tied assignments. -/
theorem permanent_leading_congruence
    (p : ℤ) (cost : Matrix n n ℕ) (u : Matrix n n ℤ) (k : ℕ)
    (hmin : ∀ σ : Perm n, k ≤ assignmentCost cost σ) :
    p ^ (k + 1) ∣
      (Matrix.of (fun i j => p ^ cost i j * u i j)).permanent -
        p ^ k * minimumCoefficient cost u k := by
  classical
  unfold Matrix.permanent minimumCoefficient
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.dvd_sum
  intro σ _
  simp only [Matrix.of_apply, Finset.prod_mul_distrib]
  rw [Finset.prod_pow_eq_pow_sum]
  change p ^ (k + 1) ∣
    p ^ assignmentCost cost σ * (∏ i, u (σ i) i) -
      p ^ k * (if assignmentCost cost σ = k then ∏ i, u (σ i) i else 0)
  split
  next h => simp [h]
  next h =>
    simp only [mul_zero, sub_zero]
    exact dvd_mul_of_dvd_left (pow_dvd_pow p (by have := hmin σ; omega)) _

/-- A surviving residue of minimum-weight matchings gives the exact leading
power of the permanent. -/
theorem permanent_exact_power
    (p : ℤ) (cost : Matrix n n ℕ) (u : Matrix n n ℤ) (k : ℕ)
    (hp : p ≠ 0) (hmin : ∀ σ : Perm n, k ≤ assignmentCost cost σ)
    (hres : ¬ p ∣ minimumCoefficient cost u k) :
    let P := (Matrix.of (fun i j => p ^ cost i j * u i j)).permanent
    p ^ k ∣ P ∧ ¬ p ^ (k + 1) ∣ P := by
  dsimp
  obtain ⟨t, ht⟩ := permanent_leading_congruence p cost u k hmin
  have hP :
      (Matrix.of (fun i j => p ^ cost i j * u i j)).permanent =
        p ^ k * (minimumCoefficient cost u k + p * t) := by
    rw [pow_succ] at ht
    linarith only [ht, show
      p ^ k * (minimumCoefficient cost u k + p * t) =
        p ^ k * minimumCoefficient cost u k + (p ^ k * p) * t by ring]
  rw [hP]
  refine ⟨dvd_mul_right _ _, ?_⟩
  rintro ⟨w, hw⟩
  rw [pow_succ, mul_assoc] at hw
  have hh := mul_left_cancel₀ (pow_ne_zero k hp) hw
  apply hres
  refine ⟨w - t, ?_⟩
  rw [mul_sub]
  linarith only [hh]

end MatchingValuation

#print axioms MatchingValuation.permanent_leading_congruence
#print axioms MatchingValuation.permanent_exact_power

/-!
# A leading-residue formula for Cauchy permanents

Fix a prime \(p\). Let \(x_1,\dots,x_n,y_1,\dots,y_n\) be nonzero rationals, with the set of \(p\)-adic orders of the \(x_i\) disjoint from that of the \(y_j\). For a rational \(z\ne0\), write \(v(z)=v_p(z)\) and let \(\bar u(z)\in\mathbb F_p^\times\) be the residue of \(p^{-v(z)}z\). All \(x_i+y_j\) are nonzero. For the matrix \(C_{ij}=1/(x_i+y_j)\), let
\[
S=\sum_{i=1}^n\min(a_i,b_i),
\]
where \((a_i)\) and \((b_i)\) list the orders of the two sides in increasing order, with repeats retained. Then \(p^S\operatorname{per}(C)\) is \(p\)-integral. Its residue has the following product formula.

Sweep the groups of equal order from smallest to largest. Each group is entirely on one side. For a group \(G\) of \(m\) items, let \(h\) be the positive part of the excess of earlier items on the opposite side over earlier items on the current side. Set \(q=\min(m,h)\) and \(r=m-q\). The factor for \(G\) is
\[
(h)_q\ e_r\big((\bar u(z)^{-1})_{z\in G}\big)\in\mathbb F_p,
\]
where \((h)_q=h(h-1)\cdots(h-q+1)\), with empty product one, and \(e_r\) is the elementary symmetric polynomial. The product of these factors over all groups equals the residue of \(p^S\operatorname{per}(C)\). In particular, if all factors are nonzero, the permanent has order exactly \(-S\).

If the \(2n\) orders are all distinct, let \(g\) be the largest absolute difference between the side counts in any prefix of their sorted merge. Then
\[
v_p(\operatorname{per}(C)) = -S \quad\text{if and only if}\quad g<p .
\]
The equality applies to alternating orders for every prime and every dimension.

## Proof

An entry's order is \(-\min(v(x_i),v(y_j))\). After removing this power, its leading residue is \(\bar u(z)^{-1}\) for the endpoint \(z\) of lower order. A matching's order is the sum of its entries' orders. For a prefix through one order group, let \(L,R\) be the two prefix counts. The number of pairs whose smaller order is in the prefix is at least \(\max(L,R)\), because each such pair contains at most one item from each side. Matching the two sides in sorted order attains this lower bound at every prefix. For any matching, the sum of its smaller orders is the largest order times \(n\) minus the sum of these prefix counts weighted by successive positive gaps between distinct orders. Thus the maximum of that sum is \(S\). The maximizing matchings are exactly the ones attaining every prefix lower bound. Only they contribute residues after scaling the permanent by \(p^S\).

A prefix for an optimal matching has all its unmatched items on the side of the prefix majority, with pool size \(|L-R|\). Indeed, the number of distinct matching edges incident with a prefix item equals the number of pairs with smaller order in it, so equality with \(\max(L,R)\) is equivalent to all items on the minority side having their partners within the prefix. Track the unmatched items as open endpoints. At a group \(G\), the number of old opposite-side open endpoints is \(h\). Exactly \(q=\min(m,h)\) items of \(G\) must close them, and the other \(r\) items of \(G\) become open endpoints. For each choice of the \(r\) opening items, the \(q\) other items inject into the pool in \((h)_q\) ways. The prefix conditions at all later groups depend only on the size and side of this pool. Every optimal matching is uniquely recorded by these opening subsets and choices of closures. Conversely, these choices always give an optimal matching because the final pool is empty and each intermediate prefix meets its lower bound.

The factors associated with lower-order endpoints depend only on which items open, with factor \(\bar u(z)^{-1}\) for each such \(z\). Summing these products over the opening subsets at each fixed group gives the indicated elementary symmetric polynomial. The matching weights thus sum to the stated product.

In the distinct case, each elementary symmetric factor is one or a single nonzero unit, while \((h)_q\) is one at an opening step and \(h\) at a closing step. The absolute imbalance walks by steps of one, reaches its maximum \(g\), and returns to zero. The pre-step imbalances at closing steps include each of \(1,\dots,g\) and are at most \(g\). Thus some closing factor is zero modulo \(p\) exactly when \(g\ge p\). The residue is zero exactly in this case, equivalently the valuation is greater than \(-S\), with \(v_p(0)=+\infty\).

## Higher-precision lifting

For \(n>0\), let \(\Delta\) be the smallest gap between consecutive distinct orders in the merged sequence. Replace each \(\bar u(z)^{-1}\) by the full rational unit \(u(z)^{-1}=(p^{-v(z)}z)^{-1}\), and compute the same product over groups in the localization of \(\mathbb Z\) at \(p\). Write \(H\) for this product. Then the stronger congruence holds:
\[
p^S\operatorname{per}(C)\equiv H\pmod {p^\Delta}.
\]
For a pair with \(v(z)<v(z')\), its normalized reciprocal equals \(u(z)^{-1}(1+z'/z)^{-1}\), congruent to \(u(z)^{-1}\) modulo \(p^\Delta\). Moreover, a nonoptimal matching has an excess of at least one in some prefix count, so its valuations after scaling contribute at least \(\Delta\) by the prefix-gap formula. Use the same enumeration on the remaining matching terms to get the congruence.

When \(v_p(H)<\Delta\), the permanent has order \(-S+v_p(H)\). In particular, with all orders distinct, this is \(-S+\sum_{\mathrm{closing}}v_p(h)\) whenever the sum is less than \(\Delta\). This gives exact orders in cases with substantial cancellation modulo \(p\), and it can apply even when \(p\) is much smaller than the dimension.

The companion Lean file formalizes the matching-level leading-power calculation for integer matrices. The rational Cauchy specialization and the counting of optimal permutations above are written proofs.
-/
