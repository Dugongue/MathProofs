import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Card

namespace UniformSubsetCosts

open scoped BigOperators

variable {ι : Type*} [DecidableEq ι]

/-- The total weight of the prescribed edges contained in the vertex set. -/
def cost (edges : Finset (Finset ι)) (weight : Finset ι → ℝ) (s : Finset ι) : ℝ :=
  ∑ e ∈ edges, if e ⊆ s then weight e else 0

/-- For edges of one size, average deletion reproduces uniform sampling exactly. -/
theorem sum_erase (edges : Finset (Finset ι)) (weight : Finset ι → ℝ)
    (s : Finset ι) (r : ℕ) (hr : ∀ e ∈ edges, e.card = r) :
    ∑ i ∈ s, cost edges weight (s.erase i) = (↑(s.card - r) : ℝ) * cost edges weight s := by
  unfold cost
  rw [Finset.sum_comm, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e he
  by_cases hes : e ⊆ s
  · simp only [if_pos hes]
    have hs (i : ι) : e ⊆ s.erase i ↔ i ∉ e := by
      constructor
      · intro h hi
        exact Finset.notMem_erase i s (h hi)
      · intro hi j hj
        exact Finset.mem_erase.mpr ⟨fun h => hi (h ▸ hj), hes hj⟩
    simp only [hs]
    rw [← Finset.sum_filter]
    have hset : s.filter (fun i => i ∉ e) = s \ e := by ext i; simp
    rw [hset, Finset.sum_const, nsmul_eq_mul, Finset.card_sdiff_of_subset hes, hr e he]
  · have h (i : ι) : ¬ e ⊆ s.erase i := fun h => hes (h.trans (Finset.erase_subset i s))
    simp [hes, h]

/-- One deletion costs no more than a uniformly random deletion in a uniform hypergraph. -/
theorem exists_erase_le_average (edges : Finset (Finset ι)) (weight : Finset ι → ℝ)
    (s : Finset ι) (r : ℕ) (hr : ∀ e ∈ edges, e.card = r) (hs : s.Nonempty) :
    ∃ i ∈ s, (s.card : ℝ) * cost edges weight (s.erase i) ≤
      (↑(s.card - r) : ℝ) * cost edges weight s := by
  by_contra! h
  have hlt := Finset.sum_lt_sum_of_nonempty hs (fun i hi => h i hi)
  have H : (∑ i ∈ s, (s.card : ℝ) * cost edges weight (s.erase i)) =
      (s.card : ℝ) * ((↑(s.card - r) : ℝ) * cost edges weight s) := by
    rw [← Finset.mul_sum, sum_erase edges weight s r hr]
  rw [Finset.sum_const, nsmul_eq_mul, H] at hlt
  exact (lt_irrefl _) hlt

omit [DecidableEq ι] in
/-- A common deletion for a finite linear combination of average-consistent costs. -/
theorem exists_erase_le_for_sum {κ : Type*} (types : Finset κ)
    (f : κ → ι → ℝ) (target : κ → ℝ) (s : Finset ι) (hs : s.Nonempty)
    (h : ∀ k ∈ types, ∑ i ∈ s, f k i = (s.card : ℝ) * target k) :
    ∃ i ∈ s, ∑ k ∈ types, f k i ≤ ∑ k ∈ types, target k := by
  by_contra! hbad
  have hlt := Finset.sum_lt_sum_of_nonempty hs (fun i hi => hbad i hi)
  rw [Finset.sum_const, nsmul_eq_mul, Finset.sum_comm, Finset.mul_sum] at hlt
  apply (lt_irrefl (∑ k ∈ types, (s.card : ℝ) * target k))
  exact hlt.trans_le (le_of_eq (Finset.sum_congr rfl h))

end UniformSubsetCosts

#print axioms UniformSubsetCosts.sum_erase
#print axioms UniformSubsetCosts.exists_erase_le_average
#print axioms UniformSubsetCosts.exists_erase_le_for_sum

/-!
# Sharp fourth-moment prefixes for signed matrices

Let A₁,…,Aₙ be complex matrices of the same rectangular size. Put Xᵢ=Aᵢ* Aᵢ and let εᵢ be independent uniform signs. For each index set S define F(S)=E||Σᵢ∈S εᵢ Aᵢ||_{S₄}⁴. For each unordered pair {i,j}, put

```
wᵢⱼ = 2 tr(Xᵢ Xⱼ) + ||Aᵢ* Aⱼ + Aⱼ* Aᵢ||_F².
```

These weights are real and nonnegative. Then

```
F(S) = Σᵢ∈S ||Aᵢ||_{S₄}⁴ + Σ_{i<j in S} wᵢⱼ.
```

For any uniform weighted hypergraph there is an ordering whose k-prefix contains at most the average k-set edge mass for every k at once. This holds even for signed weights. In particular there is one permutation for which, at every k, the sum of the pair interactions in the signed matrix fourth moment is at most k(k−1)/(n(n−1)) times the total pair interaction, for n≥2.

If the matrices all have equal Schatten-4 norm, this same ordering gives the exact finite-population coefficient for the whole fourth moment. Writing D=Σᵢ||Aᵢ||_{S₄}⁴ and Fₙ=F({1,…,n}), each prefix Sₖ satisfies

```
F(Sₖ) ≤ (k/n)D + [k(k−1)/(n(n−1))](Fₙ−D).
```

The pair coefficient is sharp for every k≥2 since identical nonzero matrices give equal pair weights, making each bound an equality for every ordering. For arbitrary matrix norms there is an ordering with F(Sₖ) ≤ (k/n)Fₙ at all k. This bound can also be attained for every k, using equal-norm matrices supported on disjoint row and column subspaces.

## Proof

Let S be any set of s vertices. Each r-element edge contained in S appears after deleting exactly s−r of the vertices. Therefore the average edge weight after deleting a uniformly chosen vertex is (s−r)/s times the current weight. Choose a deletion whose cost is at most this average and repeat. For s≥r the average is precisely the ratio of the binomial coefficients for s−1 and s. Multiplying the successive ratios yields the claimed k-prefix bound, and fewer than r vertices contain no edges. The reverse order of deletions supplies the desired single permutation.

For the matrix identity, the Gram matrix of Σᵢ εᵢ Aᵢ is Σᵢ Xᵢ plus Σ_{i<j} εᵢ εⱼ Bᵢⱼ for the self-adjoint matrices Bᵢⱼ=Aᵢ* Aⱼ+Aⱼ* Aᵢ. Its expected squared Frobenius norm is the squared Frobenius norm of Σᵢ Xᵢ plus Σ_{i<j}||Bᵢⱼ||_F². The sign products for distinct unordered pairs are orthogonal and have mean zero and square one. Expanding the first term gives the displayed identity, and tr(Xᵢ Xⱼ)=||Aᵢ Aⱼ*||_F². Equal single-matrix terms add the same amount to every k-set, so the hypergraph argument applies unchanged. For general matrices the singleton mass survives on average with ratio (s−1)/s and the nonnegative pair mass with ratio (s−2)/s for s≥2. The total survives on average with ratio at most (s−1)/s, so the same one-deletion argument applies to F itself.

The argument combines the backwards deletion step used in Schatten prefix ordering with the cancellation of distinct sign products in Rademacher moment calculations. The stated bound uses the exact pair overlap and places no orthogonality condition on the matrices.
-/
