/-
Vendored into Mathproof (H10NumberFields, round 8, 2026-12-11) from Deicyde/diophantine-z-q,
file ZInQKernel/RouteK/Rank/Image.lean, plus `delta_eq_sqc_kummer` from ZInQKernel/RouteK/Rank/Delta.lean
(byte-identical at commits f81ade8be515a0864bab15aacb80ffdbfd923d5d and 2fc98f0 (main, tarball
)), Apache License 2.0 (see LICENSE and NOTICE in
this directory). Adapted to Lean/Mathlib v4.36.
(v4.36 vendor: the declarations of Image.lean already ported in `R7DZImage` (`rat_two_ne_zero`,
`rat_d_ne_zero`, `not_isSquare_two_rat`, `delta_eq_one_iff`) and the rest of Delta.lean (ported in
`R7DZDelta`) are imported, not repeated.)
-/
import Mathproof.H10NumberFields.R7DZImage
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Selmer.Covering
/-!
# Kernel and image of the complete 2-descent map over `ℚ`

For `d : ℕ`, `d ≠ 0`, write `C_d = shortCurve (−d²)` over `ℚ` and `δ_d = deltaHom`.

* `deltaHom_ker`: the kernel of `δ_d` is exactly `2 C_d(ℚ)` (the range of `nsmulAddMonoidHom 2`).
  The torsion points are not in the kernel since `−1`, `2` and `−d` are not rational squares; at an
  affine point with `x, x − d` squares, `x + d` is a square too (`y² = x(x − d)(x + d)`), and the
  halving lemma applies.
* `sqfRep c`: the squarefree integer representative of a square class `c ∈ ℚ*/ℚ*²`.
* `selRep_mem_sel2`: the pair of representatives of `δ_d(P)` lies in `Sel2 d`, by Lemma 1.2
  (`Selmer.loc_iff_kummer`) over `ℚ` and the transport of `Loc` along `ℚ → ℝ`, `ℚ → ℚ_p`.
-/

namespace ZInQ.RouteK.Rank

open WeierstrassCurve WeierstrassCurve.Affine ZInQ.Descent ZInQ.RouteK.Selmer

/-! ### Square classes of `ℚ` and squarefree integers -/

/-- Every nonzero integer has the square class of a squarefree integer. -/
theorem exists_squarefree_sqc_int {n : ℤ} (hn : n ≠ 0) :
    ∃ a : ℤ, Squarefree a ∧ sqc (a : ℚ) = sqc (n : ℚ) := by
  obtain ⟨a, b, -, hb, hab, hsq⟩ := Nat.sq_mul_squarefree_of_pos (Int.natAbs_pos.mpr hn)
  refine ⟨n.sign * a, ?_, ?_⟩
  · rw [← Int.squarefree_natAbs, Int.natAbs_mul, Int.natAbs_sign_of_ne_zero hn, one_mul,
      Int.natAbs_natCast]
    exact hsq
  · have hn' : (n : ℚ) = ((n.sign * a : ℤ) : ℚ) * (b : ℚ) ^ 2 := by
      have h1 : n = n.sign * (n.natAbs : ℤ) := (Int.sign_mul_natAbs n).symm
      have h2 : (n.natAbs : ℤ) = (b : ℤ) ^ 2 * a := by exact_mod_cast hab.symm
      rw [h2] at h1
      calc (n : ℚ) = (n.sign : ℚ) * ((b : ℚ) ^ 2 * a) := by exact_mod_cast h1
        _ = _ := by push_cast; ring
    rw [hn', sqc_mul_sq _ (by exact_mod_cast hb.ne')]

/-- Every nonzero rational has the square class of a squarefree integer. -/
theorem exists_squarefree_sqc {q : ℚ} (hq : q ≠ 0) :
    ∃ a : ℤ, Squarefree a ∧ sqc (a : ℚ) = sqc q := by
  have hnum : q.num ≠ 0 := Rat.num_ne_zero.mpr hq
  have hden : (q.den : ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  obtain ⟨a, ha, e⟩ := exists_squarefree_sqc_int (mul_ne_zero hnum (by exact_mod_cast q.den_ne_zero :
    (q.den : ℤ) ≠ 0))
  refine ⟨a, ha, ?_⟩
  rw [e]
  have hq' : q = ((q.num * q.den : ℤ) : ℚ) * (1 / (q.den : ℚ)) ^ 2 := by
    push_cast
    rw [show (q.num : ℚ) * q.den * (1 / (q.den : ℚ)) ^ 2 = q.num / q.den by field_simp]
    exact (Rat.num_div_den q).symm
  conv_rhs => rw [hq']
  rw [sqc_mul_sq _ (one_div_ne_zero hden)]

theorem exists_squarefree_sqc_class (c : SqClass ℚ) : ∃ a : ℤ, Squarefree a ∧ sqc (a : ℚ) = c := by
  obtain ⟨q, hq, rfl⟩ := SqClass.exists_eq_sqc c
  exact exists_squarefree_sqc hq

/-- The squarefree integer representative of a square class of `ℚ`. -/
noncomputable def sqfRep (c : SqClass ℚ) : ℤ := (exists_squarefree_sqc_class c).choose

theorem sqfRep_squarefree (c : SqClass ℚ) : Squarefree (sqfRep c) :=
  (exists_squarefree_sqc_class c).choose_spec.1

theorem sqc_sqfRep (c : SqClass ℚ) : sqc (sqfRep c : ℚ) = c :=
  (exists_squarefree_sqc_class c).choose_spec.2

theorem sqfRep_ne_zero (c : SqClass ℚ) : (sqfRep c : ℚ) ≠ 0 := by
  exact_mod_cast (sqfRep_squarefree c).ne_zero

theorem sqfRep_injective : Function.Injective sqfRep := fun c c' h => by
  rw [← sqc_sqfRep c, ← sqc_sqfRep c', h]

/-! ### Transport of `Loc` along field homomorphisms -/

theorem loc_map {K L : Type*} [Field K] [Field L] (f : K →+* L) {d a b : K} (h : Loc K d a b) :
    Loc L (f d) (f a) (f b) := by
  rcases h with ⟨ha, hb⟩ | ⟨x, h₁, h₂, h₃⟩
  · exact Or.inl ⟨ha.map f, hb.map f⟩
  · refine Or.inr ⟨f x, ?_, ?_, ?_⟩
    · simpa [map_div₀] using h₁.map f
    · simpa [map_div₀, map_sub] using h₂.map f
    · simpa [map_div₀, map_add, map_mul] using h₃.map f

theorem loc_cast_of_loc_rat {L : Type*} [Field L] [CharZero L] {d : ℕ} {a b : ℤ}
    (h : Loc ℚ (d : ℚ) (a : ℚ) (b : ℚ)) : Loc L (d : L) (a : L) (b : L) := by
  have := loc_map (Rat.castHom L) h
  simpa using this


section DeltaKummer

variable {K : Type*} [Field K] [DecidableEq K] {d : K} (h2 : (2 : K) ≠ 0) (hd : d ≠ 0)
include h2 hd

/-- `δ_d` read through `Selmer.kummer`: `δ_d(P) = (sqc k₁, sqc k₂)` for `(k₁, k₂) = kummer d P`. -/
theorem delta_eq_sqc_kummer (P : (shortCurve (-d ^ 2)).toAffine.Point) :
    delta d P = (sqc (Selmer.kummer d P).1, sqc (Selmer.kummer d P).2) := by
  have hd2 : d ≠ -d := fun h => mul_ne_zero h2 hd (by linear_combination h)
  rcases P with _ | ⟨x, y, h⟩
  · simp [delta, Selmer.kummer, show (Point.zero : (shortCurve (-d ^ 2)).toAffine.Point) = 0
      from rfl]
  simp only [delta, Selmer.kummer, kummerAt_some]
  by_cases hx0 : x = 0
  · subst hx0
    simp only [↓reduceIte, hd.symm, zero_sub, Prod.mk.injEq]
    refine ⟨?_, trivial⟩
    rw [show (3 : K) * 0 ^ 2 + -d ^ 2 = -1 * d ^ 2 by ring, sqc_mul_sq _ hd]
  by_cases hx1 : x = d
  · subst hx1
    simp only [hx0, ↓reduceIte, sub_zero, Prod.mk.injEq, true_and]
    rw [show (3 : K) * x ^ 2 + -x ^ 2 = 2 * x ^ 2 by ring, sqc_mul_sq _ hd]
  by_cases hx2 : x = -d
  · subst hx2
    simp only [hx0, hx1, ↓reduceIte, sub_zero, Prod.mk.injEq, true_and]
    congr 1; ring
  simp [hx0, hx1, hx2]

end DeltaKummer

variable {d : ℕ}


/-! ### The image of `δ_d` lies in `Sel2 d` -/

theorem kummer_fst_ne_zero {K : Type*} [Field K] [DecidableEq K] {d : K} (_h2 : (2 : K) ≠ 0)
    (hd : d ≠ 0) (P : (shortCurve (-d ^ 2)).toAffine.Point) : (Selmer.kummer d P).1 ≠ 0 := by
  rcases P with _ | ⟨x, y, h⟩
  · simp [Selmer.kummer]
  simp only [Selmer.kummer]
  split_ifs with h0 h1 h3 <;> simp [*]

theorem kummer_snd_ne_zero {K : Type*} [Field K] [DecidableEq K] {d : K} (h2 : (2 : K) ≠ 0)
    (hd : d ≠ 0) (P : (shortCurve (-d ^ 2)).toAffine.Point) : (Selmer.kummer d P).2 ≠ 0 := by
  rcases P with _ | ⟨x, y, h⟩
  · simp [Selmer.kummer]
  simp only [Selmer.kummer]
  split_ifs with h0 h1 h3
  · simpa using hd
  · exact h2
  · exact mul_ne_zero (neg_ne_zero.mpr h2) hd
  · exact sub_ne_zero.mpr h1

/-- The pair of squarefree representatives of `δ_d(P)`. -/
noncomputable def selRep {d : ℕ} (P : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point) : ℤ × ℤ :=
  (sqfRep (delta (d : ℚ) P).1, sqfRep (delta (d : ℚ) P).2)

theorem sqEq_sqfRep {q : ℚ} (hq : q ≠ 0) {c : SqClass ℚ} (hc : c = sqc q) :
    SqEq (sqfRep c : ℚ) q := by
  subst hc
  obtain ⟨w, hw, e⟩ := (sqc_eq_sqc_iff (sqfRep_ne_zero _) hq).mp (sqc_sqfRep _)
  exact ⟨w, hw, e⟩

/-- The covering of `selRep P` has the rational point coming from `P` (Lemma 1.2). -/
theorem loc_selRep {d : ℕ} (hd : d ≠ 0) (P : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point) :
    Loc ℚ (d : ℚ) ((selRep P).1 : ℚ) ((selRep P).2 : ℚ) := by
  have hd' := rat_d_ne_zero hd
  have hk := delta_eq_sqc_kummer rat_two_ne_zero hd' P
  refine (loc_iff_kummer rat_two_ne_zero hd' (sqfRep_ne_zero _) (sqfRep_ne_zero _)).mpr
    ⟨P, ?_, ?_⟩
  · exact sqEq_sqfRep (kummer_fst_ne_zero rat_two_ne_zero hd' P) (congrArg Prod.fst hk)
  · exact sqEq_sqfRep (kummer_snd_ne_zero rat_two_ne_zero hd' P) (congrArg Prod.snd hk)

/-- **The image of the complete 2-descent map lies in the 2-Selmer group.** -/
theorem selRep_mem_sel2 {d : ℕ} (hd : d ≠ 0) (P : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point) :
    selRep P ∈ Sel2 d := by
  have h := loc_selRep hd P
  exact ⟨sqfRep_squarefree _, sqfRep_squarefree _, loc_cast_of_loc_rat h,
    fun p _ => loc_cast_of_loc_rat h⟩

theorem selRep_eq_iff {d : ℕ} (P Q : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point) :
    selRep P = selRep Q ↔ delta (d : ℚ) P = delta (d : ℚ) Q := by
  constructor
  · intro h
    simp only [selRep, Prod.mk.injEq] at h
    exact Prod.ext (sqfRep_injective h.1) (sqfRep_injective h.2)
  · intro h; rw [selRep, selRep, h]

end ZInQ.RouteK.Rank
