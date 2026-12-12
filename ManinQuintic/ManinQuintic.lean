import Mathproof.ManinUnitEdits
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.Linarith

/-!
# Connectivity of the integer zeros of a quintic

The Myrisiotis edit graph problem (arXiv:2611.09020) and the Open Math
target myrisiotis-2611.09020-edit-graph motivate this unit-move problem.
See kolinhuang0427/open-math-results at 313fcff443d5470f67193aefae7e4f8baecf1ca0.

Write t = b − a and let E be the sum of squared Manin residuals.
The polynomial t ((t − 1)² + E) has total degree at most five.
Every diagonal sheet a = b is free. A point at b = a + 1 joins consecutive
sheets precisely at a witness. The full zero set has either one component
or infinitely many, with no restrictions imposed on the integer variables.
-/

namespace ManinBilinear.Quintic

open UnitEdit MvPolynomial

variable {I : Type}

def corridor (W : (I → ℤ) → Prop) (x : Node I) : Prop :=
  x.1 = x.2.1 ∨ (x.2.1 = x.1 + 1 ∧ W x.2.2)

private def shift (t : ℤ) (x : Node I) : Node I := (t+x.1,t+x.2.1,x.2.2)

private theorem translate {W : (I → ℤ) → Prop} (t : ℤ) {x y : Node I}
    (w : Walk (guardRows W) x y) : Walk (corridor W) (shift t x) (shift t y) := by
  have ht (u : Node I) (hu : guardRows W u) : corridor W (shift t u) := by
    unfold guardRows at hu
    by_cases h : u.1 = u.2.1
    · exact .inl (congrArg (t + ·) h)
    · exact .inr ⟨by simp only [shift]; omega,hu.2.2.2 h⟩
  induction w with
  | stay h => exact .stay (ht _ h)
  | @step u v hu hv e =>
    refine .step (ht _ hu) (ht _ hv) ?_
    rcases e with ⟨h,g⟩ | ⟨h,g,hz⟩ | ⟨h,g,hz⟩
    · exact .inl ⟨by simp only [shift,h,add_assoc], by simp only [shift,g]⟩
    · exact .inr (.inl ⟨congrArg (t + ·) h,by simp only [shift,g,add_assoc],hz⟩)
    · exact .inr (.inr ⟨congrArg (t + ·) h,congrArg (t + ·) g,hz⟩)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

private theorem project [Fintype I] {W : (I → ℤ) → Prop} {x : Node I}
    (hx : corridor W x) : Walk (corridor W) x (base I x.1) := by
  obtain ⟨a,b,z⟩ := x
  have w : Walk (corridor W) (a,a,z) (base I a) := by
    simpa [base,shift] using translate a (sheet_walk W (a := 0) (.inl rfl) z 0)
  change a = b ∨ (b = a + 1 ∧ W z) at hx
  rcases hx with he | ⟨he,hw⟩
  · subst b; exact w
  · have q : Walk (corridor W) (a,a,z) (a,b,z) :=
      .step (.inl rfl) (.inr ⟨he,hw⟩) (.inr (.inl ⟨rfl,he,rfl⟩))
    exact q.rev.join w

private theorem allBases [Fintype I] {W : (I → ℤ) → Prop} (h : ∃ z, W z) (a b : ℤ) :
    Walk (corridor W) (base I a) (base I b) := by
  have nextBase (t : ℤ) : Walk (corridor W) (base I t) (base I (t+1)) := by
    simpa [base,shift] using translate t ((bridge W).mpr h)
  refine Int.inductionOn' (motive := fun k => Walk (corridor W) (base I a) (base I k))
    b a (.stay (.inl rfl)) ?_ ?_
  · intro k _ ih
    exact ih.join (nextBase k)
  · intro k _ ih
    have w := nextBase (k-1)
    rw [sub_add_cancel] at w
    exact ih.join w.rev

theorem classify [Fintype I] {W : (I → ℤ) → Prop} {x y : Node I}
    (hx : corridor W x) (hy : corridor W y) :
    Walk (corridor W) x y ↔ x.1 = y.1 ∨ ∃ z, W z := by
  constructor
  · intro w
    by_cases h : ∃ z, W z
    · exact .inr h
    left
    have eq (u : Node I) (hu : corridor W u) : u.1 = u.2.1 :=
      hu.elim id (fun a => (h ⟨_,a.2⟩).elim)
    clear hx hy
    induction w with
    | stay _ => rfl
    | @step u v hu hv e =>
      rcases e with ⟨_,e⟩ | ⟨e,_⟩ | ⟨e,_⟩
      · exact (eq u hu).trans ((congrArg Prod.fst e.symm).trans (eq v hv).symm)
      · exact e.symm
      · exact e.symm
    | rev _ ih => exact ih.symm
    | join _ _ ih jk => exact ih.trans jk
  · intro h
    refine (project hx).join (.join ?_ (project hy).rev)
    rcases h with he | he
    · rw [he]; exact .stay (.inl rfl)
    · exact allBases he _ _

noncomputable section

variable {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (S : RawSystem)

abbrev Poly (S : RawSystem) (m n : ℕ) := MvPolynomial (Bool ⊕ Registers S m n) ℤ

def point (x : Node I) : Bool ⊕ I → ℤ := Sum.elim (fun b => if b then x.2.1 else x.1) x.2.2

private def reg (r : ℕ) (j : Fin m ⊕ Fin n) : Poly S m n :=
  if h : r < variableBound S then X (.inr (⟨r,h⟩,j)) else 0

private def terms (k : Fin p) : List RawTerm → Poly S m n
  | [] => 0
  | t :: ts => C t.1 * (∑ i : Fin m, ∑ j : Fin n,
      reg S t.2.1 (.inl i) * (reg S t.2.2 (.inr j) *
        C (B (Pi.single i 1) (Pi.single j 1) k))) + terms k ts

private def residual (r : Fin S.length × Fin p) : Poly S m n :=
  terms B S r.2 (S.get r.1).1 - C (rhsVector (S.get r.1).2 r.2)

private def energy : Poly S m n :=
  ∑ r : Fin S.length × Fin p, (residual B S r) ^ 2

private def gap : Poly S m n := X (.inl true) - X (.inl false)

def polynomial : Poly S m n :=
  gap S * ((gap S - 1)^2 + energy B S)

private theorem reg_deg (r : ℕ) (j : Fin m ⊕ Fin n) : (reg S r j).totalDegree ≤ 1 := by
  unfold reg
  split <;> simp

private theorem terms_deg (k : Fin p) (ts : List RawTerm) :
    (terms B S k ts).totalDegree ≤ 2 := by
  induction ts with
  | nil => simp [terms]
  | cons t ts ih =>
    rw [terms]
    refine (totalDegree_add _ _).trans (max_le ?_ ih)
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C, zero_add]
    apply totalDegree_finsetSum_le
    intro i _
    apply totalDegree_finsetSum_le
    intro j _
    refine (totalDegree_mul _ _).trans ?_
    change _ ≤ 1 + 1
    refine Nat.add_le_add (reg_deg S _ _) ?_
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C, Nat.add_zero]
    exact reg_deg S _ _

theorem degree : (polynomial B S).totalDegree ≤ 5 := by
  have hg : (gap S : Poly S m n).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (by simp)
  have he : (energy B S).totalDegree ≤ 4 := by
    apply totalDegree_finsetSum_le
    intro r _
    have hr : (residual B S r).totalDegree ≤ 2 :=
      (totalDegree_sub_C_le _ _).trans (terms_deg B S _ _)
    exact (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2 hr)
  have ht : ((gap S : Poly S m n) - 1).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le hg (by simp))
  have ht' : (((gap S : Poly S m n) - 1)^2).totalDegree ≤ 4 :=
    (totalDegree_pow _ _).trans ((Nat.mul_le_mul_left 2 ht).trans (by decide))
  exact (totalDegree_mul _ _).trans
    (Nat.add_le_add hg ((totalDegree_add _ _).trans (max_le ht' he)))

private theorem coord (u : Fin m → ℤ) (v : Fin n → ℤ) (k : Fin p) :
    B u v k = ∑ i, ∑ j, u i * (v j * B (Pi.single i 1) (Pi.single j 1) k) := by
  have hu : (∑ i, u i • Pi.basisFun ℤ (Fin m) i) = u := by
    simpa only [Pi.basisFun_repr] using (Pi.basisFun ℤ (Fin m)).sum_repr u
  have hv : (∑ j, v j • Pi.basisFun ℤ (Fin n) j) = v := by
    simpa only [Pi.basisFun_repr] using (Pi.basisFun ℤ (Fin n)).sum_repr v
  conv_lhs => rw [← hu, ← hv]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
    Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  simp_rw [Finset.mul_sum]
  simp only [Pi.basisFun_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

private def lhs (x : Node (Registers S m n)) (ts : List RawTerm) : Fin p → ℤ :=
  evalTerms B (extendAssignment (k := variableBound S) (fun i j => x.2.2 (i, .inl j)))
    (extendAssignment (k := variableBound S) (fun i j => x.2.2 (i,.inr j))) ts

private theorem eval_terms (x : Node (Registers S m n)) (k : Fin p) (ts : List RawTerm) :
    eval (point x) (terms B S k ts) = lhs B S x ts k := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rw [terms, map_add, ih, map_mul, eval_C]
    simp only [lhs, evalTerms, List.map_cons, List.sum_cons, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, map_sum, map_mul, eval_C]
    rw [coord B _ _ k]
    by_cases h : t.2.1 < variableBound S <;> by_cases g : t.2.2 < variableBound S <;>
      simp [reg,extendAssignment,h,g,point]

theorem energy_zero (x : Node (Registers S m n)) :
    eval (point x) (energy B S) = 0 ↔ witness B S x.2.2 := by
  unfold energy
  rw [map_sum, Finset.sum_eq_zero_iff_of_nonneg (fun i _ => by rw [map_pow]; exact sq_nonneg _)]
  simp only [map_pow, residual, map_sub, eval_C, eval_terms, sq_eq_zero_iff, sub_eq_zero]
  constructor
  · intro h e he
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp he
    funext k
    exact h (i,k) (Finset.mem_univ _)
  · intro h r _
    exact congrFun (h _ (List.get_mem S r.1)) r.2

def zeros (x : Node (Registers S m n)) : Prop := eval (point x) (polynomial B S) = 0

theorem zeros_eq : zeros B S = corridor (witness B S) := by
  funext x
  apply propext
  have hp : 0 ≤ eval (point x) (energy B S) := by
    unfold energy
    rw [map_sum]
    exact Finset.sum_nonneg fun i _ => by rw [map_pow]; exact sq_nonneg _
  have ht : eval (point x) (gap S : Poly S m n) = x.2.1 - x.1 := by simp [gap,point]
  unfold zeros polynomial corridor
  rw [map_mul, map_add, map_pow, map_sub, map_one, ht, mul_eq_zero,
    add_eq_zero_iff_of_nonneg (sq_nonneg _) hp, sq_eq_zero_iff, energy_zero]
  exact or_congr (by omega) (and_congr_left' (by omega))

theorem zero_components (x y : Node (Registers S m n)) (hx : zeros B S x) (hy : zeros B S y) :
    Walk (zeros B S) x y ↔ x.1 = y.1 ∨ rawSat B S := by
  rw [zeros_eq] at hx hy ⊢
  exact (classify hx hy).trans (or_congr Iff.rfl (witness_iff B S))

theorem diagonal_zero (a : ℤ) : zeros B S (base _ a) := by
  rw [zeros_eq]
  exact .inl rfl

theorem connected_iff_sat : Connected (zeros B S) ↔ rawSat B S := by
  constructor
  · intro h
    exact ((zero_components B S _ _ (diagonal_zero B S 0) (diagonal_zero B S 1)).mp
      (h _ _ (diagonal_zero B S 0) (diagonal_zero B S 1))).resolve_left (by
        change ¬ (0 : ℤ) = 1; decide)
  · intro h x y hx hy
    exact (zero_components B S x y hx hy).mpr (.inr h)

theorem connectivity_undecidable (φ : Center (reduced B) →+* ℤ) :
    ¬ ComputablePred (fun A : RawSystem => Connected (zeros B A)) :=
  fun h => manin_bilinear_of_center_integer_quotient B φ (h.of_eq (connected_iff_sat B))

end

end ManinBilinear.Quintic
