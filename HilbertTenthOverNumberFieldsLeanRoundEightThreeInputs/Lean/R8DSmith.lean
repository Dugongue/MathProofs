/-
Apache-2.0 credit: the section `CountCopy` reproduces, with the
unused hypothesis `ρ₇ ≠ ρ₃` dropped, the proof of `card_setA` from Deicyde/diophantine-z-q,
`ZInQKernel/RouteK/Rank5b/Sec3/Count.lean` (Apache License 2.0; see
`Vendor/Deicyde/LICENSE` and `Vendor/Deicyde/NOTICE`). Everything else here is new, modelled on
Deicyde's row-5(b) proof (`Sec3/M5bForest.lean`, `Sec3/Genus.lean`, `Sec3/Thm36.lean`).
-/
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Rank5b.Sec3.Thm36
import Mathproof.H10NumberFields.R7DTYZ

/-!
# Smith's identity, row 5(a): `R7D.Gap_Smith5a` is a theorem

For bits `a`, `y`, `z` on a finite set `ι` with reciprocity (`a_ij + a_ji = y_i y_j`), `y(ι) = 0`
and `z(ι) = 1`:

`det [[M₁, w], [wᵀ, 0]] = T_5a`, `M₁ = [[L + Lᵀ, Lᵀ], [L, D_z]]`, `w = (y + z, 0)`,

`T_5a = Σ_π Π_{B∈π} g(B)` over the set partitions with one block of class 5 and all other blocks
of class 1 (`det_eq_genusSum5a`). Instantiated at the Legendre bits of a squarefree `l ≡ 5 (mod 8)`
this is `R7D.Gap_Smith5a` (`gap_Smith5a_proved`).

Proof.
* Determinant side. `M₁ = P + w₀w₀ᵀ` with `P = P(z, y)` symmetric, `P (𝟏, 0) = w₀ = (y, 0)`
  (Deicyde's `M1G_eq`). A general `𝔽₂` lemma (`det_border_rankOne`): if `A x = w₀`, `w₀·x = 0`,
  `w·x = 1`, then `det [[A + w₀w₀ᵀ, w], [wᵀ, 0]] = det A + wᵀ adj(A) w`. Then `adj(P)_{kk}` is a
  difference of two `det P` (`adjugate_Pmat_inl`) and Deicyde's forest expansion `det_Pmat` gives
  `det = Σ_F z^F Σ_{f rooted at F} wt(f) E(f)`,
  `E = Π_ρ y(T_ρ) + Σ_ρ (y(T_ρ) + z(T_ρ)) Π_{σ≠ρ} y(T_σ)` (`det_bord5a_forest`).
* Genus side. Marked form `T_5a = Σ_π Σ_{B₅∈π} Π_B mark(B₅, B)` (`genusSum5a_eq_marked`); the class-5
  block is a one-root forest sum with factor `z_ρ z(B)(1 + y(B))` (`w5_eq`), the class-1 blocks are
  Deicyde's two-root sums (`w1_eq`); Deicyde's gluing `prod_sum_allF` and the pairing count
  `card_fpfi` give `T_5a = Σ_f wt(f) Σ_{ρ₅ root, |R∖ρ₅| even} (1 + y(T_ρ₅)) z_ρ₅ z(T_ρ₅) Π_{ρ≠ρ₅} z_ρ y(T_ρ)`.
* The two per-forest weights agree (`key_identity`, using `Σ_ρ y(T_ρ) = 0`, `Σ_ρ z(T_ρ) = 1`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8D
namespace Smith

open Matrix Finset
open ZInQ.RouteK.Rank5b ZInQ.RouteK.Rank5b.Sec3

/-! ## A bordered rank-one determinant over `𝔽₂` -/

section Generic

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem det_updateCol_add_outer (A : Matrix n n (ZMod 2)) (v : n → ZMod 2) (j : n) :
    ((A + replicateCol Unit v * replicateRow Unit v).updateCol j v).det =
      (A.updateCol j v).det := by
  have h : (A + replicateCol Unit v * replicateRow Unit v).updateCol j v =
      A.updateCol j v * (1 + replicateCol Unit (Pi.single j (1 : ZMod 2)) *
        replicateRow Unit (Function.update v j 0)) := by
    ext r c
    rw [Matrix.mul_add, Matrix.mul_one, ← Matrix.mul_assoc]
    by_cases hc : c = j
    · subst hc
      simp [Matrix.mul_apply, updateCol_apply]
    · simp [Matrix.mul_apply, updateCol_apply, hc, Pi.single_apply]
  rw [h, det_mul, det_one_add_replicateCol_mul_replicateRow]
  simp

theorem sum_mul_det_updateCol (M : Matrix n n (ZMod 2)) (u b : n → ZMod 2) :
    ∑ j, u j * (M.updateCol j b).det = u ⬝ᵥ (adjugate M *ᵥ b) := by
  rw [← cramer_eq_adjugate_mulVec]
  simp [dotProduct, cramer_apply]

theorem det_updateCol_mulVec (M : Matrix n n (ZMod 2)) (x : n → ZMod 2) (j : n) :
    (M.updateCol j (M *ᵥ x)).det = x j * M.det := by
  rw [← cramer_apply, cramer_eq_adjugate_mulVec, mulVec_mulVec, adjugate_mul, smul_mulVec,
    one_mulVec, Pi.smul_apply, smul_eq_mul, mul_comm]

/-- `det [[A + w₀w₀ᵀ, w], [wᵀ, 0]] = det A + wᵀ adj(A) w` over `𝔽₂`, for symmetric `A` with
`A x = w₀`, `w₀·x = 0`, `w·x = 1`. -/
theorem det_border_rankOne (A : Matrix n n (ZMod 2)) (hA : Aᵀ = A) {x w v : n → ZMod 2}
    (hx : A *ᵥ x = w) (hwx : w ⬝ᵥ x = 0) (hvx : v ⬝ᵥ x = 1) :
    (border (A + replicateCol Unit w * replicateRow Unit w) v).det =
      A.det + v ⬝ᵥ (adjugate A *ᵥ v) := by
  have hdetA' : (A + replicateCol Unit v * replicateRow Unit v).det =
      A.det + v ⬝ᵥ (adjugate A *ᵥ v) := by
    rw [det_add_col_mul_row, sum_mul_det_updateCol]
  have hA'x : (A + replicateCol Unit v * replicateRow Unit v) *ᵥ x = w + v := by
    rw [Matrix.add_mulVec, hx, col_row_mulVec, hvx]
    funext i
    simp
  have hw : w = (A + replicateCol Unit v * replicateRow Unit v) *ᵥ x + v := by
    rw [hA'x]; funext i; simp only [Pi.add_apply]; rw [add_assoc, CharTwo.add_self_eq_zero, add_zero]
  have hwadj : w ⬝ᵥ (adjugate A *ᵥ v) = A.det := by
    rw [← hx, dotProduct_comm, dotProduct_mulVec, ← mulVec_transpose, hA, mulVec_mulVec,
      mul_adjugate, smul_mulVec, one_mulVec, smul_dotProduct, hvx, smul_eq_mul, mul_one]
  have hcol : ∀ j, ((A + replicateCol Unit v * replicateRow Unit v).updateCol j w).det =
      x j * (A + replicateCol Unit v * replicateRow Unit v).det + (A.updateCol j v).det := by
    intro j
    conv_lhs => rw [hw]
    rw [det_updateCol_add, det_updateCol_mulVec, det_updateCol_add_outer]
  have hsum : ∑ j, w j * ((A + replicateCol Unit v * replicateRow Unit v).updateCol j w).det =
      A.det := by
    simp only [hcol, mul_add, Finset.sum_add_distrib, sum_mul_det_updateCol, hwadj]
    have h0 : ∑ j, w j * (x j * (A + replicateCol Unit v * replicateRow Unit v).det) =
        (w ⬝ᵥ x) * (A + replicateCol Unit v * replicateRow Unit v).det := by
      rw [dotProduct, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [h0, hwx, zero_mul, zero_add]
  rw [det_border_zmod2,
    add_right_comm A (replicateCol Unit w * replicateRow Unit w)
      (replicateCol Unit v * replicateRow Unit v),
    det_add_col_mul_row (A + replicateCol Unit v * replicateRow Unit v) w w, hsum,
    det_add_col_mul_row_of_mulVec A hx, hwx, add_zero, mul_one, hdetA',
    add_assoc (A.det + v ⬝ᵥ (adjugate A *ᵥ v)), CharTwo.add_self_eq_zero, add_zero]

end Generic

/-! ## The determinant side as a forest sum -/

section Forest

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem Pmat_transpose (a : ι → ι → ZMod 2) (c d : ι → ZMod 2) :
    (Pmat a c d)ᵀ = Pmat a c d := by
  simp only [Pmat, fromBlocks_transpose, transpose_transpose, diagonal_transpose]

/-- `adj(P)_{(k,k)} = det P(c, d[k↦1]) + det P(c, d[k↦0])` (cf. Deicyde's `adjugate_Pmat_inr`). -/
theorem adjugate_Pmat_inl (a : ι → ι → ZMod 2) (c d : ι → ZMod 2) (k : ι) :
    adjugate (Pmat a c d) (Sum.inl k) (Sum.inl k) =
      (Pmat a c (Function.update d k 1)).det + (Pmat a c (Function.update d k 0)).det := by
  rw [adjugate_apply]
  set P0 := Pmat a c (Function.update d k 0)
  have h1 : Pmat a c (Function.update d k 1) =
      P0.updateRow (Sum.inl k) (P0 (Sum.inl k) + Pi.single (Sum.inl k) 1) := by
    funext x x'
    rcases x with i | i <;> rcases x' with j | j <;>
      simp [P0, Pmat, updateRow_apply, Function.update_apply, diagonal_apply, Pi.single_apply] <;>
      aesop
  have h2 : (Pmat a c d).updateRow (Sum.inl k) (Pi.single (Sum.inl k) 1) =
      P0.updateRow (Sum.inl k) (Pi.single (Sum.inl k) 1) := by
    funext x x'
    rcases x with i | i <;> rcases x' with j | j <;>
      simp [P0, Pmat, updateRow_apply, Function.update_apply, diagonal_apply, Pi.single_apply] <;>
      aesop
  rw [h1, det_updateRow_add, updateRow_eq_self, h2, add_comm, ← add_assoc,
    CharTwo.add_self_eq_zero, zero_add]

/-- `det [[M₁, (y + z, 0)], [·, 0]] = det P(z, y) + Σ_k (y_k + z_k) adj(P)_{kk}`. -/
theorem det_bord5a {a : ι → ι → ZMod 2} {y : ι → ZMod 2} (hrec : Recip a y)
    (hy0 : ∑ i, y i = 0) {z : ι → ZMod 2} (hz1 : ∑ i, z i = 1) :
    (border (M1G a z) (Sum.elim (y + z) 0)).det = (Pmat a z y).det +
      ∑ k, (y k + z k) * ((Pmat a z (Function.update y k 1)).det +
        (Pmat a z (Function.update y k 0)).det) := by
  have hvx : (Sum.elim (y + z) 0 : ι ⊕ ι → ZMod 2) ⬝ᵥ Sum.elim 1 0 = 1 := by
    rw [dot_elim]
    simp only [Pi.add_apply]
    rw [Finset.sum_add_distrib, hy0, hz1, zero_add]
  rw [M1G_eq hrec, det_border_rankOne _ (Pmat_transpose a z y) (Pmat_mulVec a z y)
    (by rw [dot_elim, hy0]) hvx]
  congr 1
  have hadj : (adjugate (Pmat a z y))ᵀ = adjugate (Pmat a z y) := by
    rw [adjugate_transpose, Pmat_transpose]
  have hq := quad_symm_zmod2 _ hadj (Sum.elim (y + z) 0)
  have hdot : (Sum.elim (y + z) 0 : ι ⊕ ι → ZMod 2) ⬝ᵥ
      (adjugate (Pmat a z y) *ᵥ Sum.elim (y + z) 0) =
      ∑ i, ∑ j, Sum.elim (y + z) 0 i * Sum.elim (y + z) 0 j * adjugate (Pmat a z y) i j := by
    simp only [dotProduct, mulVec, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  rw [hdot, hq, Fintype.sum_sum_type]
  simp only [Sum.elim_inl, Sum.elim_inr, Pi.zero_apply, zero_mul, Finset.sum_const_zero, add_zero,
    Pi.add_apply]
  exact Finset.sum_congr rfl fun k _ => by rw [adjugate_Pmat_inl]

/-- The tree sum `u(T_ρ) = Σ_{root v = ρ} u_v` of a forest. -/
def treeSum (f : ι → ι) (u : ι → ZMod 2) (ρ : ι) : ZMod 2 :=
  ∑ v ∈ univ.filter (fun v => root f v = ρ), u v

theorem treeSum_fold (f : ι → ι) (u : ι → ZMod 2) (ρ : ι) :
    ∑ v ∈ univ.filter (fun v => root f v = ρ), u v = treeSum f u ρ := rfl

theorem upd_pair {F : Finset ι} {f : ι → ι} (hf : f ∈ forests univ F) (y : ι → ZMod 2) (k : ι) :
    (∏ ρ ∈ F, treeSum f (Function.update y k 1) ρ) +
      ∏ ρ ∈ F, treeSum f (Function.update y k 0) ρ =
      ∏ ρ ∈ F.erase (root f k), treeSum f y ρ := by
  have hk : root f k ∈ F := root_mem_of_forests hf (Finset.mem_univ k)
  have hoff : ∀ b : ZMod 2, ∀ ρ ∈ F.erase (root f k),
      treeSum f (Function.update y k b) ρ = treeSum f y ρ := by
    intro b ρ hρ
    refine Finset.sum_congr rfl fun v hv => ?_
    have hvk : v ≠ k := by
      rintro rfl
      exact Finset.ne_of_mem_erase hρ (Finset.mem_filter.1 hv).2.symm
    exact Function.update_of_ne hvk _ _
  have hon : treeSum f (Function.update y k 1) (root f k) +
      treeSum f (Function.update y k 0) (root f k) = 1 := by
    unfold treeSum
    rw [← Finset.sum_add_distrib, Finset.sum_eq_single k]
    · simp
    · intro v _ hvk
      rw [Function.update_of_ne hvk, Function.update_of_ne hvk, CharTwo.add_self_eq_zero]
    · intro hk'
      exact absurd (by simp : k ∈ univ.filter (fun v => root f v = root f k)) hk'
  rw [← Finset.mul_prod_erase F _ hk, ← Finset.mul_prod_erase F _ hk,
    Finset.prod_congr rfl (hoff 1), Finset.prod_congr rfl (hoff 0), ← add_mul, hon, one_mul]

theorem fiber_sum {F : Finset ι} {f : ι → ι} (hf : f ∈ forests univ F) (y z : ι → ZMod 2) :
    ∑ k, (y k + z k) * ∏ σ ∈ F.erase (root f k), treeSum f y σ =
      ∑ ρ ∈ F, (treeSum f y ρ + treeSum f z ρ) * ∏ σ ∈ F.erase ρ, treeSum f y σ := by
  rw [← Finset.sum_fiberwise_of_maps_to (g := root f) (t := F)
    (fun k _ => root_mem_of_forests hf (Finset.mem_univ k))]
  refine Finset.sum_congr rfl fun ρ _ => ?_
  rw [treeSum, treeSum, ← Finset.sum_add_distrib, Finset.sum_mul]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [(Finset.mem_filter.1 hk).2]

/-- The per-forest weight of the determinant side. -/
def detE (f : ι → ι) (y z : ι → ZMod 2) (F : Finset ι) : ZMod 2 :=
  ∏ ρ ∈ F, treeSum f y ρ + ∑ ρ ∈ F, (treeSum f y ρ + treeSum f z ρ) * ∏ σ ∈ F.erase ρ, treeSum f y σ

/-- **The determinant of row 5(a) as a forest sum.** -/
theorem det_bord5a_forest {a : ι → ι → ZMod 2} {y : ι → ZMod 2} (hrec : Recip a y)
    (hy0 : ∑ i, y i = 0) {z : ι → ZMod 2} (hz1 : ∑ i, z i = 1) :
    (border (M1G a z) (Sum.elim (y + z) 0)).det = ∑ F ∈ (univ : Finset ι).powerset,
      (∏ ρ ∈ F, z ρ) * ∑ f ∈ forests univ F, wt a (univ \ F) f * detE f y z F := by
  rw [det_bord5a hrec hy0 hz1]
  simp only [det_Pmat, treeSum_fold]
  have hk : ∀ k, (y k + z k) * ((∑ F ∈ (univ : Finset ι).powerset, (∏ ρ ∈ F, z ρ) *
      ∑ f ∈ forests univ F, wt a (univ \ F) f * ∏ ρ ∈ F, treeSum f (Function.update y k 1) ρ) +
      ∑ F ∈ (univ : Finset ι).powerset, (∏ ρ ∈ F, z ρ) *
      ∑ f ∈ forests univ F, wt a (univ \ F) f * ∏ ρ ∈ F, treeSum f (Function.update y k 0) ρ) =
      ∑ F ∈ (univ : Finset ι).powerset, (∏ ρ ∈ F, z ρ) * ∑ f ∈ forests univ F,
        wt a (univ \ F) f * ((y k + z k) * ∏ ρ ∈ F.erase (root f k), treeSum f y ρ) := by
    intro k
    rw [← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun F _ => ?_
    rw [← mul_add, ← Finset.sum_add_distrib]
    simp only [Finset.mul_sum]
    refine Finset.sum_congr rfl fun f hf => ?_
    rw [← mul_add, upd_pair hf]
    ring
  rw [Finset.sum_congr rfl fun k _ => hk k, Finset.sum_comm, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun F _ => ?_
  rw [← Finset.mul_sum, ← mul_add, Finset.sum_comm, ← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun f hf => ?_
  rw [← Finset.mul_sum, ← mul_add, detE, fiber_sum hf]

/-- The two per-forest weights agree, given `Σ_ρ t_ρ = 0` and `Σ_ρ w_ρ = 1`. -/
theorem key_identity (F : Finset ι) (t w : ι → ZMod 2) (ht : ∑ ρ ∈ F, t ρ = 0)
    (hw : ∑ ρ ∈ F, w ρ = 1) :
    ∏ ρ ∈ F, t ρ + ∑ ρ ∈ F, (t ρ + w ρ) * ∏ σ ∈ F.erase ρ, t σ =
      ∑ ρ ∈ F, if Even (F.erase ρ).card then (1 + t ρ) * w ρ * ∏ σ ∈ F.erase ρ, t σ else 0 := by
  by_cases hall : ∀ ρ ∈ F, t ρ = 1
  · have hp : ∀ S ⊆ F, ∏ σ ∈ S, t σ = 1 := fun S hS =>
      Finset.prod_eq_one fun σ hσ => hall σ (hS hσ)
    have hcard : (F.card : ZMod 2) = 0 := by
      rw [← ht, Finset.sum_congr rfl hall, Finset.sum_const, nsmul_eq_mul, mul_one]
    have e1 : ∑ ρ ∈ F, (t ρ + w ρ) * ∏ σ ∈ F.erase ρ, t σ = ∑ ρ ∈ F, (1 + w ρ) :=
      Finset.sum_congr rfl fun ρ hρ => by rw [hall ρ hρ, hp _ (Finset.erase_subset ρ F), mul_one]
    have e2 : (∑ ρ ∈ F, if Even (F.erase ρ).card then (1 + t ρ) * w ρ * ∏ σ ∈ F.erase ρ, t σ
        else 0) = 0 :=
      Finset.sum_eq_zero fun ρ hρ => by
        rw [hall ρ hρ, CharTwo.add_self_eq_zero, zero_mul, zero_mul, ite_self]
    rw [e1, e2, hp F subset_rfl, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, mul_one,
      hcard, hw]
    decide
  · push_neg at hall
    obtain ⟨ρ0, hρ0, ht0'⟩ := hall
    have ht0 : t ρ0 = 0 := (zmod2_cases _).resolve_right ht0'
    have hz : ∀ ρ ∈ F, ρ ≠ ρ0 → ∏ σ ∈ F.erase ρ, t σ = 0 := fun ρ _ hne =>
      Finset.prod_eq_zero (Finset.mem_erase.2 ⟨Ne.symm hne, hρ0⟩) ht0
    have hs1 : ∑ ρ ∈ F, (t ρ + w ρ) * ∏ σ ∈ F.erase ρ, t σ =
        (t ρ0 + w ρ0) * ∏ σ ∈ F.erase ρ0, t σ := by
      refine Finset.sum_eq_single ρ0 (fun ρ hρ hne => ?_) (fun h => absurd hρ0 h)
      rw [hz ρ hρ hne, mul_zero]
    have hs2 : (∑ ρ ∈ F, if Even (F.erase ρ).card then (1 + t ρ) * w ρ * ∏ σ ∈ F.erase ρ, t σ
        else 0) = if Even (F.erase ρ0).card then (1 + t ρ0) * w ρ0 * ∏ σ ∈ F.erase ρ0, t σ
        else 0 := by
      refine Finset.sum_eq_single ρ0 (fun ρ hρ hne => ?_) (fun h => absurd hρ0 h)
      rw [hz ρ hρ hne, mul_zero, ite_self]
    rw [hs1, hs2, Finset.prod_eq_zero hρ0 ht0, zero_add, ht0, zero_add, add_zero, one_mul]
    rcases zmod2_cases (∏ σ ∈ F.erase ρ0, t σ) with hX | hX
    · rw [hX]; simp
    · have hall' : ∀ σ ∈ F.erase ρ0, t σ = 1 := fun σ hσ =>
        (zmod2_cases _).resolve_left (Finset.prod_ne_zero_iff.1 (by rw [hX]; exact one_ne_zero) σ hσ)
      have hev : Even (F.erase ρ0).card := by
        have h1 : ∑ ρ ∈ F, t ρ = ∑ σ ∈ F.erase ρ0, t σ := by
          rw [← Finset.add_sum_erase F t hρ0, ht0, zero_add]
        rw [Finset.sum_congr rfl hall', Finset.sum_const, nsmul_eq_mul, mul_one, ht] at h1
        exact ZMod.natCast_eq_zero_iff_even.1 h1.symm
      rw [if_pos hev]

end Forest

/-! ## The genus side -/

section CountCopy

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {f : ι → ι}

/-- Deicyde's `card_setA` (Apache-2.0, `Sec3/Count.lean`), whose proof never uses `ρ₇ ≠ ρ₃`;
copied verbatim without that hypothesis, so that it also counts the row-5(a) partitions
(`ρ₇ = ρ₃ = ρ₅`). -/
theorem card_setA' (hf : f ∈ allF (univ : Finset ι)) {ρ7 ρ3 : ι} (h7 : ρ7 ∈ rootsOf univ f)
    (h3 : ρ3 ∈ rootsOf univ f) :
    (setA f ρ7 ρ3).card = (fpfi (((rootsOf univ f).erase ρ7).erase ρ3)).card := by
  classical
  set R := rootsOf univ f with hR
  set X := (R.erase ρ7).erase ρ3 with hX
  have hmemX : ∀ ρ, ρ ∈ X ↔ ρ ∈ R ∧ ρ ≠ ρ7 ∧ ρ ≠ ρ3 := fun ρ => by
    simp only [hX, Finset.mem_erase]; tauto
  have hb1 : ∀ s : ι → ι, ∀ i, i ∈ bS f s i := fun s i => by simp [bS]
  have hb2 : ∀ s ∈ fpfi X, ∀ i j, j ∈ bS f s i → bS f s j = bS f s i := by
    intro s hs i j hj
    have hinv := fpfi_invol hs
    simp only [bS, Finset.mem_filter, Finset.mem_univ, true_and] at hj
    ext k
    simp only [bS, Finset.mem_filter, Finset.mem_univ, true_and]
    rcases hj with hj | hj
    · rw [hj]
    · rw [hj, hinv]; tauto
  symm
  refine Finset.card_bij (fun s hs => ofPartFun (bS f s) (hb1 s) (hb2 s hs)) ?_ ?_ ?_
  · intro s hs
    have hid := (mem_fpfi.1 hs).1
    have hXs := (mem_fpfi.1 hs).2
    have hpart : ∀ i, (ofPartFun (bS f s) (hb1 s) (hb2 s hs)).part i = bS f s i :=
      part_ofPartFun _ _ _
    have hsing : ∀ ρ ∈ R, ρ ∉ X → bS f s ρ ∩ R = {ρ} := by
      intro ρ hρ hρX
      ext j
      simp only [bS, Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and,
        Finset.mem_singleton, root_eq_self hρ, hid ρ hρX]
      constructor
      · rintro ⟨h | h, hj⟩ <;> rwa [root_eq_self hj] at h
      · rintro rfl; exact ⟨Or.inl (root_eq_self hρ), hρ⟩
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun i => ?_, ?_, ?_, fun ρ hρ hρ7 hρ3 => ?_⟩
    · rw [hpart]; simp [bS, root_apply (mem_allF.1 hf).2.2]
    · rw [hpart, hsing ρ7 h7 (by simp [hmemX])]
    · rw [hpart, hsing ρ3 h3 (by simp [hmemX])]
    · have hρX : ρ ∈ X := (hmemX ρ).2 ⟨hρ, hρ7, hρ3⟩
      obtain ⟨hsX, hsne, -⟩ := hXs ρ hρX
      have hsR : s ρ ∈ R := ((hmemX _).1 hsX).1
      rw [hpart]
      have : bS f s ρ ∩ R = {ρ, s ρ} := by
        ext j
        simp only [bS, Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and,
          Finset.mem_insert, Finset.mem_singleton, root_eq_self hρ]
        constructor
        · rintro ⟨h, hj⟩; rwa [root_eq_self hj] at h
        · rintro (rfl | rfl)
          · exact ⟨Or.inl (root_eq_self hρ), hρ⟩
          · exact ⟨Or.inr (root_eq_self hsR), hsR⟩
      rw [this, Finset.card_pair (Ne.symm hsne)]
  · intro s hs t ht hst
    have hpart := fun i => congrArg (fun P : Finpartition (univ : Finset ι) => P.part i) hst
    simp only [part_ofPartFun] at hpart
    funext ρ
    by_cases hρX : ρ ∈ X
    · have hρ : ρ ∈ R := ((hmemX ρ).1 hρX).1
      obtain ⟨hsX, hsne, -⟩ := (mem_fpfi.1 hs).2 ρ hρX
      have hsR : s ρ ∈ R := ((hmemX _).1 hsX).1
      have hmem : s ρ ∈ bS f s ρ := by simp [bS, root_eq_self hρ, root_eq_self hsR]
      rw [hpart ρ] at hmem
      simp only [bS, Finset.mem_filter, Finset.mem_univ, true_and, root_eq_self hρ,
        root_eq_self hsR] at hmem
      rcases hmem with h | h
      · exact absurd h hsne
      · exact h
    · rw [(mem_fpfi.1 hs).1 ρ hρX, (mem_fpfi.1 ht).1 ρ hρX]
  · intro P hP
    obtain ⟨-, hresp, hP7, hP3, hP2⟩ := Finset.mem_filter.1 hP
    have hex : ∀ ρ ∈ X, ∃ σ, (P.part ρ ∩ R).erase ρ = {σ} := fun ρ hρX => by
      obtain ⟨hρ, hρ7, hρ3⟩ := (hmemX ρ).1 hρX
      have h2 := hP2 ρ hρ hρ7 hρ3
      apply Finset.card_eq_one.1
      rw [Finset.card_erase_of_mem (Finset.mem_inter.2 ⟨mem_part_univ P ρ, hρ⟩), h2]
    let s : ι → ι := fun ρ => if h : ρ ∈ X then Classical.choose (hex ρ h) else ρ
    have hs_spec : ∀ ρ (h : ρ ∈ X), (P.part ρ ∩ R).erase ρ = {s ρ} := fun ρ h => by
      simp only [s, dif_pos h]; exact Classical.choose_spec (hex ρ h)
    have hs_mem : ∀ ρ ∈ X, s ρ ∈ P.part ρ ∧ s ρ ∈ R ∧ s ρ ≠ ρ := fun ρ h => by
      have : s ρ ∈ (P.part ρ ∩ R).erase ρ := by rw [hs_spec ρ h]; exact Finset.mem_singleton_self _
      obtain ⟨hne, hmem⟩ := Finset.mem_erase.1 this
      exact ⟨(Finset.mem_inter.1 hmem).1, (Finset.mem_inter.1 hmem).2, hne⟩
    have hpartR : ∀ ρ ∈ X, P.part ρ ∩ R = {ρ, s ρ} := fun ρ h => by
      rw [← hs_spec ρ h, Finset.insert_erase (Finset.mem_inter.2 ⟨mem_part_univ P ρ,
        ((hmemX ρ).1 h).1⟩)]
    have hsX : ∀ ρ ∈ X, s ρ ∈ X := by
      intro ρ h
      obtain ⟨hsP, hsR, hsne⟩ := hs_mem ρ h
      obtain ⟨hρ, hρ7, hρ3⟩ := (hmemX ρ).1 h
      refine (hmemX _).2 ⟨hsR, fun h7' => ?_, fun h3' => ?_⟩
      · have : ρ ∈ P.part ρ7 ∩ R := by
          rw [← h7', part_eq_part_of_mem P hsP]; exact Finset.mem_inter.2 ⟨mem_part_univ P ρ, hρ⟩
        rw [hP7, Finset.mem_singleton] at this; exact hρ7 this
      · have : ρ ∈ P.part ρ3 ∩ R := by
          rw [← h3', part_eq_part_of_mem P hsP]; exact Finset.mem_inter.2 ⟨mem_part_univ P ρ, hρ⟩
        rw [hP3, Finset.mem_singleton] at this; exact hρ3 this
    have hss : ∀ ρ ∈ X, s (s ρ) = ρ := by
      intro ρ h
      obtain ⟨hsP, hsR, hsne⟩ := hs_mem ρ h
      have h1 := hpartR (s ρ) (hsX ρ h)
      rw [part_eq_part_of_mem P hsP, hpartR ρ h] at h1
      have : s (s ρ) ∈ ({ρ, s ρ} : Finset ι) := by
        rw [h1]; exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
      rcases Finset.mem_insert.1 this with h' | h'
      · exact h'
      · exact absurd (Finset.mem_singleton.1 h') (hs_mem (s ρ) (hsX ρ h)).2.2
    have hsf : s ∈ fpfi X := mem_fpfi.2 ⟨fun ρ h => by simp [s, h],
      fun ρ h => ⟨hsX ρ h, (hs_mem ρ h).2.2, hss ρ h⟩⟩
    refine ⟨s, hsf, finpartition_ext_part fun i => ?_⟩
    rw [part_ofPartFun]
    set ρ := root f i with hρdef
    have hρ : ρ ∈ R := root_mem_rootsOf hf i
    rw [← part_root hresp i]
    ext j
    simp only [bS, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [← hρdef, mem_part_iff_root hresp]
    have hrj := root_mem_rootsOf hf j
    have key : root f j ∈ P.part ρ ↔ root f j ∈ P.part ρ ∩ R := by
      rw [Finset.mem_inter]; tauto
    rw [key]
    by_cases hρX : ρ ∈ X
    · rw [hpartR ρ hρX]; simp
    · have hsρ : s ρ = ρ := by simp [s, hρX]
      have hρ73 : ρ = ρ7 ∨ ρ = ρ3 := by
        by_contra hne; push_neg at hne; exact hρX ((hmemX ρ).2 ⟨hρ, hne.1, hne.2⟩)
      rw [hsρ]
      rcases hρ73 with h | h
      · rw [h, hP7]; simp
      · rw [h, hP3]; simp

end CountCopy

section Genus

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The genus sum of row 5(a)** for bits: `Σ_π Π_{B∈π} g(B)` over the set partitions with exactly
one block of class 5 (`z(B) = 1`) and all blocks with `y(B) = 0` (`R7D.Admissible5a`). -/
noncomputable def genusSum5a (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) : ZMod 2 :=
  ∑ P : Finpartition (univ : Finset ι),
    if R7D.Admissible5a y z P then ∏ B ∈ P.parts, redeiG a y z B else 0

/-- `w₅(B) = [B has class 5] g(B)`. -/
noncomputable def w5 (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) (B : Finset ι) : ZMod 2 :=
  if ∑ i ∈ B, y i = 0 ∧ ∑ i ∈ B, z i = 1 then redeiG a y z B else 0

/-- The weight of block `B` once the class-5 block `B₅` is marked. -/
noncomputable def mark5 (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) (B5 B : Finset ι) : ZMod 2 :=
  if B = B5 then w5 a y z B else w1 a y z B

/-- **Marked form**: `T_5a = Σ_π Σ_{B₅ ∈ π} Π_B mark(B₅, B)`. -/
theorem genusSum5a_eq_marked (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) :
    genusSum5a a y z = ∑ P : Finpartition (univ : Finset ι), ∑ B5 ∈ P.parts,
      ∏ B ∈ P.parts, mark5 a y z B5 B := by
  unfold genusSum5a
  refine Finset.sum_congr rfl fun P _ => ?_
  split_ifs with hadm
  · unfold R7D.Admissible5a at hadm
    obtain ⟨h5c, hy⟩ := hadm
    obtain ⟨B5, hB5⟩ := Finset.card_eq_one.1 h5c
    have hB5m : B5 ∈ P.parts.filter (fun B => ∑ i ∈ B, z i = 1) :=
      hB5 ▸ Finset.mem_singleton_self B5
    obtain ⟨hB5p, hz5⟩ := Finset.mem_filter.1 hB5m
    have huniq : ∀ B ∈ P.parts, ∑ i ∈ B, z i = 1 → B = B5 := fun B hB hc => by
      have : B ∈ P.parts.filter (fun B => ∑ i ∈ B, z i = 1) := Finset.mem_filter.2 ⟨hB, hc⟩
      rw [hB5] at this; exact Finset.mem_singleton.1 this
    rw [Finset.sum_eq_single B5]
    · refine Finset.prod_congr rfl fun B hB => ?_
      unfold mark5
      split_ifs with h1
      · subst h1; rw [w5, if_pos ⟨hy B hB, hz5⟩]
      · rw [w1, if_pos ⟨hy B hB, (zmod2_cases _).resolve_right fun hc => h1 (huniq B hB hc)⟩]
    · intro B5' hB5' hne
      refine Finset.prod_eq_zero hB5' ?_
      rw [mark5, if_pos rfl, w5, if_neg]
      rintro ⟨-, hc⟩; exact hne (huniq B5' hB5' hc)
    · intro h; exact absurd hB5p h
  · symm
    refine Finset.sum_eq_zero fun B5 hB5 => ?_
    by_contra hne
    have hfac := Finset.prod_ne_zero_iff.1 hne
    apply hadm
    have h5 : ∑ i ∈ B5, y i = 0 ∧ ∑ i ∈ B5, z i = 1 := by
      by_contra hc
      have := hfac B5 hB5
      rw [mark5, if_pos rfl, w5, if_neg hc] at this
      exact this rfl
    have h1 : ∀ B ∈ P.parts, B ≠ B5 → ∑ i ∈ B, y i = 0 ∧ ∑ i ∈ B, z i = 0 := fun B hB hBne => by
      by_contra hc
      have := hfac B hB
      rw [mark5, if_neg hBne, w1, if_neg hc] at this
      exact this rfl
    unfold R7D.Admissible5a
    refine ⟨Finset.card_eq_one.2 ⟨B5, ?_⟩, fun B hB => ?_⟩
    · ext B
      simp only [Finset.mem_filter, Finset.mem_singleton]
      constructor
      · rintro ⟨hB, hc⟩
        by_contra hBne
        rw [(h1 B hB hBne).2] at hc; exact zero_ne_one hc
      · rintro rfl; exact ⟨hB5, h5.2⟩
    · by_cases hBne : B = B5
      · subst hBne; exact h5.1
      · exact (h1 B hB hBne).1

/-- `w₅(B) = (1 + y(B)) Σ_{g one-root forest of B} z_ρ wt(g) z(B)`. -/
theorem w5_eq (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) (B : Finset ι) :
    w5 a y z B = ∑ g ∈ allF B,
      (1 + ∑ i ∈ B, y i) * blockH a z 1 (fun F => ∏ ρ ∈ F, z ρ) B g := by
  rw [← Finset.mul_sum, ← sum_kappa_eq_allF]
  simp only [Finset.prod_singleton]
  rcases zmod2_cases (∑ i ∈ B, y i) with hy | hy <;>
    rcases zmod2_cases (∑ i ∈ B, z i) with hz | hz
  · rw [w5, if_neg (by rw [hz]; simp), hz]; simp
  · rw [w5, if_pos ⟨hy, hz⟩, ← sum_z_kappa_of_y_zero hy, hy, hz]; simp
  · rw [w5, if_neg (by rw [hy]; simp), hy, CharTwo.add_self_eq_zero, zero_mul]
  · rw [w5, if_neg (by rw [hy]; simp), hy, CharTwo.add_self_eq_zero, zero_mul]

/-- The forest weight of a block of a marked partition. -/
noncomputable def markH5 (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) (B5 B : Finset ι) (g : ι → ι) :
    ZMod 2 :=
  if B = B5 then (1 + ∑ i ∈ B, y i) * blockH a z 1 (fun F => ∏ ρ ∈ F, z ρ) B g
  else blockH a y 2 (fun F => ∏ ρ ∈ F, z ρ) B g

theorem mark5_eq {a : ι → ι → ZMod 2} {y : ι → ZMod 2} (hrec : Recip a y) (z : ι → ZMod 2)
    (B5 B : Finset ι) : mark5 a y z B5 B = ∑ g ∈ allF B, markH5 a y z B5 B g := by
  unfold mark5 markH5
  split_ifs
  · exact w5_eq a y z B
  · exact w1_eq hrec z B

section Block

variable {P : Finpartition (univ : Finset ι)} {f : ι → ι}

theorem block_wt (a : ι → ι → ZMod 2) (hP : Resp f P) {B : Finset ι} (hB : B ∈ P.parts) :
    wt a (B \ (B ∩ rootsOf univ f)) (Sec3.restrict B f) =
      ∏ i ∈ B ∩ (univ \ rootsOf univ f), a i (f i) := by
  rw [wt]
  have : B \ (B ∩ rootsOf univ f) = B ∩ (univ \ rootsOf univ f) := by ext i; simp
  rw [this]
  refine Finset.prod_congr rfl fun i hi => ?_
  simp [Sec3.restrict, (Finset.mem_inter.1 hi).1]

theorem block_treeY (hP : Resp f P) {B : Finset ι} (hB : B ∈ P.parts) (u : ι → ZMod 2) :
    treeY u B (B ∩ rootsOf univ f) (Sec3.restrict B f) =
      ∏ ρ ∈ B ∩ rootsOf univ f, treeSum f u ρ := by
  have hmap : ∀ i ∈ B, f i ∈ B := fun i hi => by
    rw [← P.part_eq_of_mem hB hi]; exact hP i
  have hrB : ∀ i ∈ B, Sec3.restrict B f i ∈ B := fun i hi => by simp [Sec3.restrict, hi, hmap i hi]
  rw [treeY]
  refine Finset.prod_congr rfl fun ρ hρ => ?_
  unfold treeSum
  congr 1
  ext v
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨hv, h⟩
    rw [(root_agree (f := f) hrB (fun j hj => by simp [Sec3.restrict, hj]) hv).1]; exact h
  · intro h
    have hvB : v ∈ B := by
      rw [← P.part_eq_of_mem hB (Finset.mem_inter.1 hρ).1, ← h, part_root hP]
      exact mem_part_univ P v
    exact ⟨hvB, by
      rw [← (root_agree (f := f) hrB (fun j hj => by simp [Sec3.restrict, hj]) hvB).1]; exact h⟩

theorem block_sum (hf : f ∈ allF (univ : Finset ι)) (hP : Resp f P) {B : Finset ι}
    (hB : B ∈ P.parts) (u : ι → ZMod 2) :
    ∑ i ∈ B, u i = ∑ ρ ∈ B ∩ rootsOf univ f, treeSum f u ρ := by
  have hmaps : ∀ i ∈ B, root f i ∈ B ∩ rootsOf univ f := fun i hi => by
    refine Finset.mem_inter.2 ⟨?_, root_mem_rootsOf hf i⟩
    have := mem_part_univ P (root f i)
    rwa [part_root hP, P.part_eq_of_mem hB hi] at this
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  refine Finset.sum_congr rfl fun ρ hρ => ?_
  unfold treeSum
  congr 1
  ext v
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨?_, h⟩
    rw [← P.part_eq_of_mem hB (Finset.mem_inter.1 hρ).1, ← h, part_root hP]
    exact mem_part_univ P v

end Block

/-- The block factor of a marked partition, as a function of the roots `S = B ∩ R` of the block. -/
def markE5 (z ty tz : ι → ZMod 2) (B5 B S : Finset ι) : ZMod 2 :=
  if B = B5 then (1 + ∑ ρ ∈ S, ty ρ) * (if S.card = 1 then (∏ ρ ∈ S, z ρ) * ∏ ρ ∈ S, tz ρ else 0)
  else (if S.card = 2 then (∏ ρ ∈ S, z ρ) * ∏ ρ ∈ S, ty ρ else 0)

theorem prod_markH5_restrict (a : ι → ι → ZMod 2) (y z : ι → ZMod 2)
    (P : Finpartition (univ : Finset ι)) {f : ι → ι} (hf : f ∈ allF (univ : Finset ι))
    (hP : Resp f P) (B5 : Finset ι) :
    ∏ B ∈ P.parts, markH5 a y z B5 B (Sec3.restrict B f) =
      (∏ B ∈ P.parts, markE5 z (treeSum f y) (treeSum f z) B5 B (B ∩ rootsOf univ f)) *
        wt a (univ \ rootsOf univ f) f := by
  have hblock : ∀ B ∈ P.parts, markH5 a y z B5 B (Sec3.restrict B f) =
      markE5 z (treeSum f y) (treeSum f z) B5 B (B ∩ rootsOf univ f) *
        ∏ i ∈ B ∩ (univ \ rootsOf univ f), a i (f i) := by
    intro B hB
    unfold markH5 markE5 blockH
    rw [rootsOf_restrict, block_wt a hP hB, block_treeY hP hB z, block_treeY hP hB y,
      block_sum hf hP hB y]
    split_ifs <;> ring
  rw [Finset.prod_congr rfl hblock, Finset.prod_mul_distrib, prod_parts_inter, wt]

/-- For a compatible partition, the marked sum over blocks is a sum over roots. -/
theorem sum_marked5_eq_roots (z : ι → ZMod 2) {f : ι → ι} (hf : f ∈ allF (univ : Finset ι))
    {P : Finpartition (univ : Finset ι)} (hP : Resp f P) (ty tz : ι → ZMod 2) :
    ∑ B5 ∈ P.parts, ∏ B ∈ P.parts, markE5 z ty tz B5 B (B ∩ rootsOf univ f) =
      ∑ ρ5 ∈ rootsOf univ f, if P ∈ setA f ρ5 ρ5 then
        (1 + ty ρ5) * (z ρ5 * tz ρ5) * ∏ ρ ∈ (rootsOf univ f).erase ρ5, (z ρ * ty ρ) else 0 := by
  classical
  set R := rootsOf univ f
  have hval : ∀ ρ5, P ∈ setA f ρ5 ρ5 → ρ5 ∈ R →
      ∏ B ∈ P.parts, markE5 z ty tz (P.part ρ5) B (B ∩ R) =
        (1 + ty ρ5) * (z ρ5 * tz ρ5) * ∏ ρ ∈ R.erase ρ5, (z ρ * ty ρ) := by
    intro ρ5 hA h5
    obtain ⟨-, -, hP5, -, hP2⟩ := Finset.mem_filter.1 hA
    replace hP5 : P.part ρ5 ∩ R = {ρ5} := hP5
    replace hP2 : ∀ ρ ∈ R, ρ ≠ ρ5 → ρ ≠ ρ5 → (P.part ρ ∩ R).card = 2 := hP2
    set S := R.erase ρ5
    rw [← prod_parts_inter P S (fun ρ => z ρ * ty ρ)]
    rw [← Finset.mul_prod_erase _ _ (part_mem_univ P ρ5),
      ← Finset.mul_prod_erase _ (fun B => ∏ i ∈ B ∩ S, z i * ty i) (part_mem_univ P ρ5)]
    have hS5 : P.part ρ5 ∩ S = ∅ := by
      ext i; simp only [Finset.mem_inter, Finset.notMem_empty, iff_false, not_and]
      intro hi hiS
      have : i ∈ P.part ρ5 ∩ R := Finset.mem_inter.2 ⟨hi, Finset.mem_of_mem_erase hiS⟩
      rw [hP5, Finset.mem_singleton] at this
      exact Finset.ne_of_mem_erase hiS this
    rw [hS5, Finset.prod_empty, one_mul]
    unfold markE5
    simp only [eq_self_iff_true, if_true, hP5, Finset.card_singleton, Finset.sum_singleton,
      Finset.prod_singleton]
    congr 1
    refine Finset.prod_congr rfl fun B hB => ?_
    obtain ⟨hB5, hBp⟩ := Finset.mem_erase.1 hB
    rw [if_neg hB5]
    obtain ⟨i, hi⟩ := Finpartition.nonempty_of_mem_parts P hBp
    have hBi : P.part i = B := P.part_eq_of_mem hBp hi
    have hρR : root f i ∈ R := root_mem_rootsOf hf i
    have hBρ : P.part (root f i) = B := by rw [part_root hP, hBi]
    have hρ5 : root f i ≠ ρ5 := fun h => hB5 (by rw [← hBρ, h])
    have h2 := hP2 (root f i) hρR hρ5 hρ5
    rw [hBρ] at h2
    rw [if_pos h2, ← Finset.prod_mul_distrib]
    have : B ∩ S = B ∩ R := by
      ext j
      simp only [Finset.mem_inter, S, Finset.mem_erase]
      constructor
      · rintro ⟨hj, -, hjR⟩; exact ⟨hj, hjR⟩
      · rintro ⟨hj, hjR⟩
        refine ⟨hj, fun h => hB5 ?_, hjR⟩
        rw [← P.part_eq_of_mem hBp hj, h]
    rw [this]
  symm
  refine Finset.sum_bij_ne_zero (fun ρ _ _ => P.part ρ) ?_ ?_ ?_ ?_
  · intro ρ _ _; exact part_mem_univ P ρ
  · intro ρ _ hne ρ' hρ' _ h
    have hA : P ∈ setA f ρ ρ := by by_contra h'; exact hne (if_neg h')
    obtain ⟨-, -, hP5, -, -⟩ := Finset.mem_filter.1 hA
    have : ρ' ∈ P.part ρ ∩ R := by
      rw [h]; exact Finset.mem_inter.2 ⟨mem_part_univ P _, hρ'⟩
    rw [hP5, Finset.mem_singleton] at this
    exact this.symm
  · intro B hB hne
    have hfac := Finset.prod_ne_zero_iff.1 hne
    have hc5 : (B ∩ R).card = 1 := by
      have := hfac B hB
      unfold markE5 at this
      rw [if_pos rfl] at this
      by_contra h; exact this (by rw [if_neg h, mul_zero])
    have hc1 : ∀ B' ∈ P.parts, B' ≠ B → (B' ∩ R).card = 2 := fun B' hB' h1 => by
      have := hfac B' hB'
      unfold markE5 at this
      rw [if_neg h1] at this
      by_contra h; exact this (if_neg h)
    obtain ⟨ρ5, hρ5⟩ := Finset.card_eq_one.1 hc5
    have hm5 : ρ5 ∈ B ∩ R := by rw [hρ5]; exact Finset.mem_singleton_self _
    have hp5 : P.part ρ5 = B := P.part_eq_of_mem hB (Finset.mem_inter.1 hm5).1
    have hA : P ∈ setA f ρ5 ρ5 := by
      refine Finset.mem_filter.2 ⟨Finset.mem_univ _, hP, by rw [hp5, hρ5], by rw [hp5, hρ5],
        fun ρ hρ hρ5' _ => hc1 _ (part_mem_univ P ρ) ?_⟩
      intro h
      have : ρ ∈ B ∩ R := by rw [← h]; exact Finset.mem_inter.2 ⟨mem_part_univ P ρ, hρ⟩
      rw [hρ5, Finset.mem_singleton] at this; exact hρ5' this
    refine ⟨ρ5, (Finset.mem_inter.1 hm5).2, ?_, hp5⟩
    rw [if_pos hA, ← hval ρ5 hA (Finset.mem_inter.1 hm5).2, hp5]
    exact hne
  · intro ρ hρ hne
    have hA : P ∈ setA f ρ ρ := by by_contra h; exact hne (if_neg h)
    rw [if_pos hA, hval ρ hA hρ]

/-- Summed over the compatible partitions, only the roots `ρ₅` with `|R ∖ ρ₅|` even survive. -/
theorem sum_compat5 (z : ι → ZMod 2) {f : ι → ι} (hf : f ∈ allF (univ : Finset ι))
    (ty tz : ι → ZMod 2) :
    ∑ P : Finpartition (univ : Finset ι), (if Resp f P then ∑ B5 ∈ P.parts,
      ∏ B ∈ P.parts, markE5 z ty tz B5 B (B ∩ rootsOf univ f) else 0) =
      ∑ ρ5 ∈ rootsOf univ f, if Even ((rootsOf univ f).erase ρ5).card then
        (1 + ty ρ5) * (z ρ5 * tz ρ5) * ∏ ρ ∈ (rootsOf univ f).erase ρ5, (z ρ * ty ρ) else 0 := by
  classical
  set R := rootsOf univ f
  have h1 : ∀ P : Finpartition (univ : Finset ι), (if Resp f P then ∑ B5 ∈ P.parts,
      ∏ B ∈ P.parts, markE5 z ty tz B5 B (B ∩ R) else 0) =
      ∑ ρ5 ∈ R, if P ∈ setA f ρ5 ρ5 then
        (1 + ty ρ5) * (z ρ5 * tz ρ5) * ∏ ρ ∈ R.erase ρ5, (z ρ * ty ρ) else 0 := by
    intro P
    split_ifs with hP
    · exact sum_marked5_eq_roots z hf hP ty tz
    · symm
      exact Finset.sum_eq_zero fun ρ5 _ => if_neg fun hA => hP (Finset.mem_filter.1 hA).2.1
  rw [Finset.sum_congr rfl fun P _ => h1 P, Finset.sum_comm]
  refine Finset.sum_congr rfl fun ρ5 h5 => ?_
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul,
    card_setA' hf h5 h5, card_fpfi, Finset.erase_idem]
  split_ifs <;> simp

/-- **The genus sum of row 5(a) as a forest sum.** -/
theorem genusSum5a_eq_forest {a : ι → ι → ZMod 2} {y : ι → ZMod 2} (hrec : Recip a y)
    (z : ι → ZMod 2) :
    genusSum5a a y z = ∑ g ∈ allF (univ : Finset ι), wt a (univ \ rootsOf univ g) g *
      ∑ ρ5 ∈ rootsOf univ g, (if Even ((rootsOf univ g).erase ρ5).card then
        (1 + treeSum g y ρ5) * (z ρ5 * treeSum g z ρ5) *
          ∏ ρ ∈ (rootsOf univ g).erase ρ5, (z ρ * treeSum g y ρ) else 0) := by
  classical
  rw [genusSum5a_eq_marked]
  have step : ∀ (P : Finpartition (univ : Finset ι)) (B5 : Finset ι),
      ∏ B ∈ P.parts, mark5 a y z B5 B = ∑ f ∈ allF (univ : Finset ι),
        if Resp f P then (∏ B ∈ P.parts,
          markE5 z (treeSum f y) (treeSum f z) B5 B (B ∩ rootsOf univ f)) *
          wt a (univ \ rootsOf univ f) f else 0 := by
    intro P B5
    rw [Finset.prod_congr rfl fun B _ => mark5_eq hrec z B5 B, prod_sum_allF, Finset.sum_filter]
    refine Finset.sum_congr rfl fun f hf => ?_
    by_cases hP : Resp f P
    · rw [if_pos hP, if_pos (show ∀ i, f i ∈ P.part i from hP), prod_markH5_restrict a y z P hf hP]
    · rw [if_neg hP, if_neg (show ¬∀ i, f i ∈ P.part i from hP)]
  simp_rw [step]
  have swap : ∀ P : Finpartition (univ : Finset ι),
      (∑ B5 ∈ P.parts, ∑ f ∈ allF (univ : Finset ι),
        if Resp f P then (∏ B ∈ P.parts,
          markE5 z (treeSum f y) (treeSum f z) B5 B (B ∩ rootsOf univ f)) *
          wt a (univ \ rootsOf univ f) f else 0) =
      ∑ f ∈ allF (univ : Finset ι), wt a (univ \ rootsOf univ f) f *
        (if Resp f P then ∑ B5 ∈ P.parts, ∏ B ∈ P.parts,
          markE5 z (treeSum f y) (treeSum f z) B5 B (B ∩ rootsOf univ f) else 0) := by
    intro P
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun f _ => ?_
    by_cases hP : Resp f P
    · rw [if_pos hP, Finset.mul_sum]
      exact Finset.sum_congr rfl fun B5 _ => by rw [if_pos hP, mul_comm]
    · rw [if_neg hP, mul_zero]
      exact Finset.sum_eq_zero fun B5 _ => if_neg hP
  rw [Finset.sum_congr rfl fun P _ => swap P, Finset.sum_comm]
  refine Finset.sum_congr rfl fun f hf => ?_
  rw [← Finset.mul_sum, sum_compat5 z hf]

/-- **Smith's identity, row 5(a)**, for bits: under reciprocity, `y(ι) = 0` and `z(ι) = 1`,
`det [[M₁, (y + z, 0)], [(y + z, 0)ᵀ, 0]] = T_5a`. -/
theorem det_eq_genusSum5a {a : ι → ι → ZMod 2} {y z : ι → ZMod 2} (hrec : Recip a y)
    (hy0 : ∑ i, y i = 0) (hz1 : ∑ i, z i = 1) :
    (border (M1G a z) (Sum.elim (y + z) 0)).det = genusSum5a a y z := by
  rw [det_bord5a_forest hrec hy0 hz1, genusSum5a_eq_forest hrec z,
    ← sum_allF univ (fun F f => wt a (univ \ F) f * ∑ ρ5 ∈ F, (if Even (F.erase ρ5).card then
        (1 + treeSum f y ρ5) * (z ρ5 * treeSum f z ρ5) *
          ∏ ρ ∈ F.erase ρ5, (z ρ * treeSum f y ρ) else 0))]
  beta_reduce
  refine Finset.sum_congr rfl fun F _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun f hf => ?_
  have hroot : ∀ v, root f v ∈ F := fun v => root_mem_of_forests hf (Finset.mem_univ v)
  have ht : ∑ ρ ∈ F, treeSum f y ρ = 0 := by
    rw [← hy0]; exact Finset.sum_fiberwise_of_maps_to (fun v _ => hroot v) y
  have hw : ∑ ρ ∈ F, treeSum f z ρ = 1 := by
    rw [← hz1]; exact Finset.sum_fiberwise_of_maps_to (fun v _ => hroot v) z
  rw [detE, key_identity F _ _ ht hw]
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun ρ hρ => ?_
  split_ifs
  · rw [Finset.prod_mul_distrib, ← Finset.mul_prod_erase F z hρ]; ring
  · simp

end Genus

/-! ## `R7D.Gap_Smith5a` -/

/-- **`R7D.Gap_Smith5a` holds**: for squarefree `l ≡ 5 (mod 8)`, the bordered Monsky determinant
of row 5(a) equals the genus sum `T_5a(l)`. -/
theorem gap_Smith5a_proved : R7D.Gap_Smith5a := by
  intro l h5 hsq
  have hS : R7D.OddPrimes l.primeFactors := R7D.oddPrimes_of_five h5
  have hprod : (∏ q ∈ l.primeFactors, q) % 8 = 5 := by
    rw [Nat.prod_primeFactors_of_squarefree hsq]; exact h5
  obtain ⟨hy, hz⟩ := R7D.y1_z1 l.primeFactors hS hprod
  have hy' : ∑ i, R7D.yv l.primeFactors i = 0 := by
    rw [← hy]; simp [dotProduct, R7D.one']
  have hz' : ∑ i, R7D.zv l.primeFactors i = 1 := by
    rw [← hz]; simp [dotProduct, R7D.one']
  have hrec : Recip (fun q r : l.primeFactors => R7D.lbit q r) (R7D.yv l.primeFactors) :=
    fun q r hqr => R7D.lbit_add_lbit (hS q q.2).1 (hS r r.2).1 (hS q q.2).2 (hS r r.2).2
      (fun h => hqr (Subtype.ext h))
  have hbord : R7D.bord l.primeFactors = border (M1G (fun q r : l.primeFactors => R7D.lbit q r)
      (R7D.zv l.primeFactors)) (Sum.elim (R7D.yv l.primeFactors + R7D.zv l.primeFactors) 0) := rfl
  have hT : R7D.T5a l = genusSum5a (fun q r : l.primeFactors => R7D.lbit q r)
      (R7D.yv l.primeFactors) (R7D.zv l.primeFactors) := rfl
  rw [hbord, hT]
  exact det_eq_genusSum5a hrec hy' hz'

end Smith
end R8D
end H10NumberFields

#print axioms H10NumberFields.R8D.Smith.gap_Smith5a_proved
