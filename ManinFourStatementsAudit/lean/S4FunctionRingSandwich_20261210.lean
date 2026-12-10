import Mathlib

/-!
# Audit 2026-12-10, statement S4: the algebraic and logical core of the sandwich theorem

Package audited: `HilbertTenthSandwichFunctionRings` (with `HilbertTenthEntireTwoVariables`,
cited as [HT2]) and `ContinuousComplexFunctionsOneVariable`.

What is formalized here (no `sorry`, no new axioms):

* **(a) Sandwich principle and undecidability transfer.**  For C-algebras `A → R → T`
  (any C-algebra maps, injectivity not needed) and a family of systems `S n` with
  "G solvable over Z ⇒ S n solvable over A" and "S n solvable over T ⇒ G solvable over Z",
  solvability over every intermediate `R` is equivalent to solvability over Z
  (`sandwich`), and a computable such family makes H10 over every intermediate `R`
  undecidable, given undecidability of H10 over Z (`undecidable_of_sandwich`).
  The contrapositive (`no_sandwich_reduction_of_decidable_top`) is the abstract form of
  Theorem 3 of `ContinuousComplexFunctionsOneVariable`: if the top ring has decidable H10,
  no reduction of sandwich type exists.
* **(b) Quadratic lift (Lemma 2.1 of the sandwich package).**  Any map `Q : ℤ^ι → G` into an
  abelian group that satisfies the theorem-of-the-cube identity and is even is the
  quadratic form `Q x = Σ_p x_p² Q(e_p) + Σ_{q<p} x_p x_q B(e_p, e_q)` with `B` the polar form
  (`quadratic_lift`).  No division by 2 is used, so this is valid in `Pic`, which has
  2-torsion.  The Pic⁰ twist bookkeeping of Lemma 3.2(ii) is `twist_rank_one`.
* **(c) Cup-product rigidity ([HT2] Lemma 3.3 and §5 steps 5–6).**  Integer 2×2 matrices
  `M_p` (the action of `a, b ∈ H¹` on `H₁` of the p-th factor) with `M_o = 1` and vanishing
  symmetric part of every mixed block `M_oᵀ J M_q` are scalar, `M_p = n_p • 1`, and then every
  mixed block is `n_p n_q • J`, i.e. `a ∧ b` is the class of `n nᵀ` (`cup_rigidity`).

What is NOT formalized: the topological input (the Euler-class obstruction of [HT2] 2.1,
Lefschetz, the local-cohomology computation of `H²(W_G)`), the algebraic geometry
(Néron–Severi of `E^m`, theorem of the cube itself, Bertini, the construction of `W_G`),
and Theorems A/B as statements about the concrete systems `S_G`.  These enter (a) only
as the two hypotheses `hfwd`, `hbwd`.
-/

namespace Audit20261210.S4

open MvPolynomial

/-! ## (a) Sandwich principle -/

/-- A finite polynomial system with coefficients in `C` (unknowns indexed by `ℕ`). -/
abbrev System (C : Type*) [CommRing C] := List (MvPolynomial ℕ C)

/-- Solvability of a system over a `C`-algebra `R`. -/
def Solvable (C : Type*) [CommRing C] (R : Type*) [CommRing R] [Algebra C R]
    (S : System C) : Prop :=
  ∃ x : ℕ → R, ∀ p ∈ S, aeval x p = 0

/-- Solutions transport along any `C`-algebra map (injectivity not needed). -/
theorem Solvable.map {C R R' : Type*} [CommRing C] [CommRing R] [CommRing R']
    [Algebra C R] [Algebra C R'] (φ : R →ₐ[C] R') {S : System C}
    (h : Solvable C R S) : Solvable C R' S := by
  obtain ⟨x, hx⟩ := h
  refine ⟨fun i => φ (x i), fun p hp => ?_⟩
  rw [← MvPolynomial.comp_aeval_apply (f := x) φ p, hx p hp, map_zero]

/-- **Sandwich principle.** -/
theorem sandwich {C A R T : Type*} [CommRing C] [CommRing A] [CommRing R] [CommRing T]
    [Algebra C A] [Algebra C R] [Algebra C T] (i : A →ₐ[C] R) (j : R →ₐ[C] T)
    {ι : Type*} (P : ι → Prop) (S : ι → System C)
    (hfwd : ∀ n, P n → Solvable C A (S n)) (hbwd : ∀ n, Solvable C T (S n) → P n) :
    ∀ n, Solvable C R (S n) ↔ P n :=
  fun n => ⟨fun h => hbwd n (h.map j), fun h => (hfwd n h).map i⟩

/-- CLASSICAL (Matiyasevich 1970, building on Davis–Putnam–Robinson; the MRDP theorem):
Hilbert's tenth problem over `ℤ` is undecidable.  `decZ` is the decoding of natural-number
codes into integer polynomial systems; the proposition is the classical theorem when `decZ`
is a standard (computable, surjective up to equivalence) Gödel numbering.  Mathlib contains
the Diophantine machinery (`Mathlib.NumberTheory.Dioph`) but not the full MRDP theorem, so it
enters as an explicit hypothesis. -/
def H10ZUndecidable (decZ : ℕ → System ℤ) : Prop :=
  ¬ ComputablePred (fun n => Solvable ℤ ℤ (decZ n))

/-- **Undecidability for every intermediate ring.**  Given a computable reduction `f` from
integer systems to `C`-systems which is correct at the bottom `A` (forward direction) and at
the top `T` (backward direction), H10 over every `R` sandwiched between `A` and `T` is
undecidable. -/
theorem undecidable_of_sandwich {C A R T : Type*} [CommRing C] [CommRing A] [CommRing R]
    [CommRing T] [Algebra C A] [Algebra C R] [Algebra C T] (i : A →ₐ[C] R) (j : R →ₐ[C] T)
    (decZ : ℕ → System ℤ) (hZ : H10ZUndecidable decZ) (dec : ℕ → System C)
    (f : ℕ → ℕ) (hf : Computable f)
    (hfwd : ∀ n, Solvable ℤ ℤ (decZ n) → Solvable C A (dec (f n)))
    (hbwd : ∀ n, Solvable C T (dec (f n)) → Solvable ℤ ℤ (decZ n)) :
    ¬ ComputablePred (fun c => Solvable C R (dec c)) := by
  intro hR
  apply hZ
  refine ComputablePred.computable_of_manyOneReducible ⟨f, hf, fun n => ?_⟩ hR
  exact (sandwich i j (fun n => Solvable ℤ ℤ (decZ n)) (fun n => dec (f n)) hfwd hbwd n).symm

/-- **No sandwich reduction when the top is decidable** (abstract form of Theorem 3 of
`ContinuousComplexFunctionsOneVariable`, where `T = C(ℂ, ℂ)`). -/
theorem no_sandwich_reduction_of_decidable_top {C A T : Type*} [CommRing C] [CommRing A]
    [CommRing T] [Algebra C A] [Algebra C T] (i : A →ₐ[C] T)
    (decZ : ℕ → System ℤ) (hZ : H10ZUndecidable decZ) (dec : ℕ → System C)
    (hT : ComputablePred (fun c => Solvable C T (dec c))) :
    ¬ ∃ f : ℕ → ℕ, Computable f ∧
      (∀ n, Solvable ℤ ℤ (decZ n) → Solvable C A (dec (f n))) ∧
      (∀ n, Solvable C T (dec (f n)) → Solvable ℤ ℤ (decZ n)) := by
  rintro ⟨f, hf, hfwd, hbwd⟩
  exact undecidable_of_sandwich i (AlgHom.id C T) decZ hZ dec f hf hfwd hbwd hT

/-! ## (b) The quadratic lift from the theorem of the cube -/

section QuadraticLift

variable {ι : Type*} {G : Type*} [AddCommGroup G]

/-- The theorem-of-the-cube identity for `x ↦ φ_x^* L` (Mumford, Abelian Varieties §6). -/
def CubeIdentity (Q : (ι → ℤ) → G) : Prop :=
  ∀ x y z, Q (x + y + z) - Q (x + y) - Q (x + z) - Q (y + z) + Q x + Q y + Q z = 0

/-- The polar form `B(x, y) = Q(x + y) - Q(x) - Q(y)`. -/
def polar (Q : (ι → ℤ) → G) (x y : ι → ℤ) : G := Q (x + y) - Q x - Q y

variable {Q : (ι → ℤ) → G}

theorem cube_zero (h : CubeIdentity Q) : Q 0 = 0 := by
  have h0 := h 0 0 0
  simp only [add_zero] at h0
  have e : Q 0 - Q 0 - Q 0 - Q 0 + Q 0 + Q 0 + Q 0 = Q 0 := by abel
  rw [e] at h0
  exact h0

theorem polar_comm (x y : ι → ℤ) : polar Q x y = polar Q y x := by
  unfold polar
  rw [add_comm x y]
  abel

theorem Q_add (x y : ι → ℤ) : Q (x + y) = Q x + Q y + polar Q x y := by
  unfold polar
  abel

theorem polar_add_left (h : CubeIdentity Q) (x z y : ι → ℤ) :
    polar Q (x + z) y = polar Q x y + polar Q z y := by
  have hc := h x y z
  have e1 : x + z + y = x + y + z := by abel
  have e2 : z + y = y + z := by abel
  unfold polar
  rw [e1, e2, ← sub_eq_zero]
  have e : Q (x + y + z) - Q (x + z) - Q y - (Q (x + y) - Q x - Q y + (Q (y + z) - Q z - Q y))
      = Q (x + y + z) - Q (x + y) - Q (x + z) - Q (y + z) + Q x + Q y + Q z := by abel
  rw [e]
  exact hc

/-- `B(·, y)` as an additive map. -/
def polarLeft (h : CubeIdentity Q) (y : ι → ℤ) : (ι → ℤ) →+ G :=
  AddMonoidHom.mk' (fun x => polar Q x y) (fun a b => polar_add_left h a b y)

/-- `B(x, ·)` as an additive map. -/
def polarRight (h : CubeIdentity Q) (x : ι → ℤ) : (ι → ℤ) →+ G :=
  AddMonoidHom.mk' (fun y => polar Q x y) (fun a b => by
    rw [polar_comm x (a + b), polar_add_left h, polar_comm a x, polar_comm b x])

theorem polar_zsmul_left (h : CubeIdentity Q) (k : ℤ) (x y : ι → ℤ) :
    polar Q (k • x) y = k • polar Q x y :=
  map_zsmul (polarLeft h y) k x

theorem polar_self (h : CubeIdentity Q) (he : ∀ x, Q (-x) = Q x) (x : ι → ℤ) :
    polar Q x x = (2 : ℤ) • Q x := by
  have h1 : polar Q (-x) x = -polar Q x x := by
    have := polar_zsmul_left h (-1) x x
    simpa using this
  have h2 : polar Q (-x) x = Q 0 - Q (-x) - Q x := by
    unfold polar
    rw [neg_add_cancel]
  rw [cube_zero h, he] at h2
  have h3 : polar Q x x = -(polar Q (-x) x) := by rw [h1, neg_neg]
  rw [h3, h2, two_zsmul]
  abel

theorem Q_zsmul (h : CubeIdentity Q) (he : ∀ x, Q (-x) = Q x) (x : ι → ℤ) (k : ℤ) :
    Q (k • x) = (k ^ 2) • Q x := by
  have hnat : ∀ n : ℕ, Q ((n : ℤ) • x) = ((n : ℤ) ^ 2) • Q x := by
    intro n
    induction n with
    | zero => simp [cube_zero h]
    | succ n ih =>
      have e1 : ((n + 1 : ℕ) : ℤ) • x = (n : ℤ) • x + x := by
        push_cast
        rw [add_smul, one_smul]
      rw [e1, Q_add (Q := Q), ih, polar_zsmul_left h, polar_self h he]
      have e3 : ((n + 1 : ℕ) : ℤ) ^ 2 = (n : ℤ) ^ 2 + 1 + (n : ℤ) * 2 := by
        push_cast
        ring
      rw [e3, add_smul, add_smul, one_smul, mul_smul]
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg k
  · exact hnat n
  · rw [neg_smul, he, hnat n, neg_sq]

variable [LinearOrder ι]

theorem quadratic_expand (h : CubeIdentity Q) (he : ∀ x, Q (-x) = Q x)
    (x : ι → ℤ) (s : Finset ι) :
    Q (∑ p ∈ s, x p • (Pi.single p 1 : ι → ℤ)) =
      ∑ p ∈ s, (x p ^ 2) • Q (Pi.single p 1) +
      ∑ p ∈ s, ∑ q ∈ s.filter (· < p),
        (x p * x q) • polar Q (Pi.single p 1) (Pi.single q 1) := by
  induction s using Finset.induction_on_max with
  | empty => simp [cube_zero h]
  | insert a s hlt ih =>
    have ha : a ∉ s := fun hm => lt_irrefl a (hlt a hm)
    have hfa : (insert a s).filter (· < a) = s := by
      rw [Finset.filter_insert]
      simp only [lt_irrefl, if_false]
      exact Finset.filter_true_of_mem hlt
    have hfp : ∀ p ∈ s, (insert a s).filter (· < p) = s.filter (· < p) := by
      intro p hp
      have hn : ¬ a < p := not_lt.mpr (hlt p hp).le
      rw [Finset.filter_insert]
      simp only [hn, if_false]
    have e : ∀ q, polar Q (x a • (Pi.single a 1 : ι → ℤ)) (x q • (Pi.single q 1 : ι → ℤ)) =
        (x a * x q) • polar Q (Pi.single a 1) (Pi.single q 1) := by
      intro q
      rw [polar_zsmul_left h, polar_comm (Pi.single a 1) (x q • Pi.single q 1),
        polar_zsmul_left h, polar_comm (Pi.single q 1) (Pi.single a 1), smul_smul]
    have hpol : polar Q (x a • (Pi.single a 1 : ι → ℤ))
          (∑ q ∈ s, x q • (Pi.single q 1 : ι → ℤ)) =
        ∑ q ∈ s, (x a * x q) • polar Q (Pi.single a 1) (Pi.single q 1) := by
      have hs : polar Q (x a • (Pi.single a 1 : ι → ℤ))
            (∑ q ∈ s, x q • (Pi.single q 1 : ι → ℤ)) =
          ∑ q ∈ s, polar Q (x a • (Pi.single a 1 : ι → ℤ)) (x q • (Pi.single q 1 : ι → ℤ)) :=
        map_sum (polarRight h (x a • (Pi.single a 1 : ι → ℤ))) _ s
      rw [hs]
      exact Finset.sum_congr rfl (fun q _ => e q)
    have hin : ∑ p ∈ s, ∑ q ∈ (insert a s).filter (· < p),
          (x p * x q) • polar Q (Pi.single p 1) (Pi.single q 1) =
        ∑ p ∈ s, ∑ q ∈ s.filter (· < p),
          (x p * x q) • polar Q (Pi.single p 1) (Pi.single q 1) :=
      Finset.sum_congr rfl (fun p hp => by rw [hfp p hp])
    simp only [Finset.sum_insert ha]
    rw [Q_add (Q := Q), Q_zsmul h he, ih, hpol, hfa, hin]
    abel

/-- **Quadratic lift (sandwich package, Lemma 2.1).**  An even map satisfying the cube
identity is the explicit integral quadratic form `P̃(x xᵀ)`. -/
theorem quadratic_lift [Fintype ι] (h : CubeIdentity Q) (he : ∀ x, Q (-x) = Q x)
    (x : ι → ℤ) :
    Q x = ∑ p, (x p ^ 2) • Q (Pi.single p 1) +
      ∑ p, ∑ q ∈ Finset.univ.filter (· < p),
        (x p * x q) • polar Q (Pi.single p 1) (Pi.single q 1) := by
  have hx : ∑ p, x p • (Pi.single p 1 : ι → ℤ) = x := (pi_eq_sum_univ' x).symm
  rw [← quadratic_expand h he x Finset.univ, hx]

end QuadraticLift

/-! ### The linear Pic⁰ twist of Lemma 3.2 -/

section Twist

variable {ι E : Type*} [DecidableEq ι] [AddCommGroup E]

/-- `T(S)_p = S_{p o} • Q₁` for `p ≠ o'`, and `T(S)_{o'} = S_{o' o'} • Q₁`
(coordinates of `Pic⁰(E^m) = ⊕_p pr_p^* Pic⁰(E)`, with `E ≅ Pic⁰(E)`). -/
def twist (o o' : ι) (Q1 : E) (S : ι → ι → ℤ) : ι → E :=
  fun p => if p = o' then S o' o' • Q1 else S p o • Q1

theorem twist_add (o o' : ι) (Q1 : E) (S S' : ι → ι → ℤ) :
    twist o o' Q1 (S + S') = twist o o' Q1 S + twist o o' Q1 S' := by
  funext p
  simp only [twist, Pi.add_apply]
  split_ifs <;> simp [add_smul]

/-- **Lemma 3.2(ii), Pic⁰ part.**  On rank-one matrices with `x_o = x_{o'}`, the twist equals
the bilinear discrepancy `(x_p x_o Q₁)_p` produced by translating `φ_x` by `x_o Q₁`. -/
theorem twist_rank_one (o o' : ι) (Q1 : E) (x : ι → ℤ) (hx : x o = x o') :
    twist o o' Q1 (fun i j => x i * x j) = fun p => (x p * x o) • Q1 := by
  funext p
  simp only [twist]
  split_ifs with hp
  · subst hp
    rw [hx]
  · rfl

end Twist

/-! ## (c) Cup-product rigidity -/

section CupRigidity

open Matrix

/-- The intersection form on `H₁(E; ℤ) = ℤ²` in a symplectic basis. -/
def Jm : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; -1, 0]

/-- [HT2] Lemma 3.3(i), core: if `J M` has vanishing symmetric part then `M` is scalar. -/
theorem rigid_of_symm_zero (M : Matrix (Fin 2) (Fin 2) ℤ) (h : Jm * M + (Jm * M)ᵀ = 0) :
    M = M 0 0 • (1 : Matrix (Fin 2) (Fin 2) ℤ) := by
  have h00 : (Jm * M + (Jm * M)ᵀ) 0 0 = 0 := by rw [h] <;> simp
  have h01 : (Jm * M + (Jm * M)ᵀ) 0 1 = 0 := by rw [h] <;> simp
  have h11 : (Jm * M + (Jm * M)ᵀ) 1 1 = 0 := by rw [h] <;> simp
  have j00 : Jm 0 0 = 0 := rfl
  have j01 : Jm 0 1 = 1 := rfl
  have j10 : Jm 1 0 = -1 := rfl
  have j11 : Jm 1 1 = 0 := rfl
  simp only [Matrix.add_apply, Matrix.transpose_apply, Matrix.mul_apply, Fin.sum_univ_two,
    j00, j01, j10, j11, zero_mul, one_mul, neg_mul, zero_add, add_zero] at h00 h01 h11
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> omega

theorem mixed_form_scalar (a b : ℤ) :
    (a • (1 : Matrix (Fin 2) (Fin 2) ℤ))ᵀ * Jm * (b • (1 : Matrix (Fin 2) (Fin 2) ℤ)) =
      (a * b) • Jm := by
  simp only [Matrix.transpose_smul, Matrix.transpose_one, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one, smul_smul]
  rw [mul_comm]

/-- **Cup-product rigidity** ([HT2] Lemma 3.3 and §5 steps 5–6).  `M p` is the matrix of
`c ↦ (a(c), b(c))` on `H₁` of the p-th elliptic factor.  If the restriction to the boundary
factor `o` is the identity (`M o = 1`) and `a ∧ b` lies in Néron–Severi (vanishing symmetric
part of each mixed block with the factor `o`), then every `M p` is a scalar `n p` and every
mixed block of `a ∧ b` equals `n p n q • J`: `a ∧ b` is the class of `n nᵀ`. -/
theorem cup_rigidity {ι : Type*} (M : ι → Matrix (Fin 2) (Fin 2) ℤ) (o : ι) (ho : M o = 1)
    (hNS : ∀ q, q ≠ o → (M o)ᵀ * Jm * M q + ((M o)ᵀ * Jm * M q)ᵀ = 0) :
    ∃ n : ι → ℤ, n o = 1 ∧ (∀ p, M p = n p • (1 : Matrix (Fin 2) (Fin 2) ℤ)) ∧
      ∀ p q, (M p)ᵀ * Jm * M q = (n p * n q) • Jm := by
  have hsc : ∀ p, M p = M p 0 0 • (1 : Matrix (Fin 2) (Fin 2) ℤ) := by
    intro p
    by_cases hp : p = o
    · subst hp
      rw [ho]
      simp
    · apply rigid_of_symm_zero
      have := hNS p hp
      rwa [ho, Matrix.transpose_one, Matrix.one_mul] at this
  refine ⟨fun p => M p 0 0, ?_, hsc, fun p q => ?_⟩
  · simp [ho]
  · rw [hsc p, hsc q]
    exact mixed_form_scalar _ _

end CupRigidity

end Audit20261210.S4
