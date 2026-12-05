import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.Defs
import Mathlib.Algebra.Module.Basic

namespace TransferRecurrences

/-- A recurrence of order r is identically zero as soon as its first r values vanish. -/
theorem vanishes_from_seed {R V : Type*} [Semiring R] [AddCommMonoid V] [Module R V]
    (r : ℕ) (a : Fin r → R) (u : ℕ → V)
    (h : ∀ n, u (n + r) = ∑ j : Fin r, a j • u (n + j.val))
    (hseed : ∀ n < r, u n = 0) :
    ∀ n, u n = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < r
    · exact hseed n hn
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt hn)
      rw [Nat.add_comm r k, h]
      apply Finset.sum_eq_zero
      intro j _
      have hj : k + j.val < r + k := by
        rw [Nat.add_comm r k]
        exact Nat.add_lt_add_left j.isLt k
      rw [ih (k + j.val) hj, smul_zero]

end TransferRecurrences

#print axioms TransferRecurrences.vanishes_from_seed

/-!
# Ritz bounds governed by transfer moments

Let M be a complex block matrix with diagonal blocks L+E and D, and off-diagonal blocks B and C. The target L is fixed and the buffer D is r×r. Write A_j=BD^jC. Let p be the monic polynomial of smallest degree s such that its coefficients give a recurrence for this sequence at every j≥0. If the moments all vanish, put p=1 and s=0.

**Theorem.** Suppose ||D|| is uniformly bounded and

```
||E|| + max_{0≤j<s} ||A_j|| ≤ ε
```

with the maximum interpreted as zero for s=0. For each eigenvalue λ of L, let m be its largest Jordan block size and a its algebraic multiplicity in L. For sufficiently small positive ε, M has at least a eigenvalues counted with algebraic multiplicity within C ε^{1/(m+s)} of λ. Constants can be uniform over all such blocks with fixed L, size bound r, and bound on ||D||. If p is fixed as ε varies, s can be replaced by the multiplicity of λ as a root of p, including multiplicity zero. For every m≥1 and 0≤s≤r the exponent 1/(m+s) is sharp over the indicated block class.

**Proof.** Cayley–Hamilton makes the characteristic polynomial of D a recurrence. All recurrence polynomials form an ideal, so its monic generator p divides the characteristic polynomial. The coefficients of p are therefore bounded in terms of r and the norm bound. For large z, the Laurent expansion of the transfer matrix Φ(z)=B(zI−D)^{-1}C is Σ_{j≥0} A_j z^{-j−1}. Multiplication by p cancels all negative powers by the recurrence. It leaves the polynomial N(z) of degree less than s, whose coefficients are linear combinations of the first s moments with coefficients of p. In particular ||N(z)||≤K ε on a fixed neighborhood of λ. For s=0 the transfer is zero. For s>0, Φ=N/p holds off the poles by rational identity.

Choose a small ρ>0. A circle centered at λ of radius in [ρ,2ρ] can be chosen at radial distance at least ρ/[8(r+1)] from every root of p, by deleting short intervals of total length less than ρ. It can also avoid the finitely many remaining eigenvalue radii of D. On this circle ||Φ(z)||≤K' ε ρ^{-s}. If p is fixed, factor out its zero at λ and use a fixed lower bound for the other factors instead. The Jordan resolvent of L on the circle is bounded by K''ρ^{-m}. Set ρ=L₀ ε^{1/(m+s)}, with L₀ sufficiently large and with the exponent adjusted in the fixed-polynomial case. The complement of zI−D in zI−M is zI−L−E−Φ(z), and throughout the homotopy replacing (E,C) by (τE,τC), 0≤τ≤1, this complement is invertible on the circle by a Neumann series. The eigenvalue count there is the count for the triangular endpoint, at least a. If ε=0, the transfer and E are identically zero, and the exact characteristic polynomial is the product of those of L and D.

For sharpness with s≥1 take L a nilpotent chain e₁→…→e_m and D a chain b₁→…→b_s plus r−s uncoupled unit eigenvalues. Take C(e_m)=ε b₁ and B(b_s)=e₁, with each zero on the other basis vectors. The only nonzero moment is A_{s−1}; the minimal recurrence is z^s. The active part of M is a weighted cycle, whose eigenvalues all have modulus ε^{1/(m+s)}. For s=0, set B=C=0, use an identity buffer, and close the target chain using E(e_m)=εe₁.

**Finite determination of the recurrence.** It suffices to test the recurrence at j=0,…,r−1. The sequence of candidate residuals satisfies the characteristic recurrence of D, so those r tests force all further residuals to vanish. Thus the first linear dependency among the vectors (A_j,…,A_{j+r−1}), j=0,…,r, produces p. In particular r zero initial moments certify exact absence of transfer without any numerical statement about the norms of B or C. This uses the standard moment representation of a linear system to refine the Schur-complement Ritz estimate. The refinement applies to arbitrary block inputs and to compressions when their moment bounds are known.
-/
