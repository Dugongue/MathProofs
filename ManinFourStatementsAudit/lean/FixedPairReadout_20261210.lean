import Mathproof.LibraryBridges.Claude.BilinearBridge_20261206
import Mathlib.RingTheory.Artinian.Module
import Mathlib.Computability.Halting

/-!
# Audit 2026-12-10, lane L2: the algebraic core of "one fixed pair realises every c.e. set"

Informal source: `PortfolioTop30/ManinExtensions.md`, section "A common arithmetic input for
Theorems 2–4" and §2 ("Read an integer through one right side").

What is formalised here.

* (a) **Readout.** In any commutative ring, `T * s = j * s` iff the residue of `T` modulo the
  annihilator of `s` is the integer `j` (`readout_hom`, `readout_quotient`). A nonzero element of
  a minimal nonzero ideal has maximal annihilator (`annS_isMaximal_of_minimal`); an Artinian
  nontrivial ring has such an element (`exists_annS_isMaximal`); and for an injective ring map
  `ι : C → A` into an Artinian `ℚ`-algebra in which every element has an integer multiple coming
  from `C` (the situation `C ⊂ C_ℚ`), one gets `s ∈ C`, `s ≠ 0`, with a residue *field*
  `A ⧸ Ann(ι s)` reading `T ∈ C` as `j` exactly when `T * s = j * s` (`exists_readout_element`).
* (b) **One-equation pinning.** Over the adjoint-centre API of `Mathproof/ManinBilinearAdjoints`:
  if `δ = β(P_s u₀, v₀) ≠ 0` then `β(P_{e' s} u₀, v₀) = k • δ ↔ k = e'` (`pin_center`), and a
  nonzero centre element has such a pair of basis indices (`exists_pin_indices`).
* (c) **Assembly.** Given a fixed gate system over the centre that recognises an integer relation
  `R` on residue images (`CommonPredicateSpec`, the hypothesis derived from Koymans–Pagano
  Theorem 1.2 and DPRM), the raw system `pinnedSystem … k l` — a *fixed* raw system plus two
  equations whose right sides are `k • δ` and `l • δ` — is solvable iff `R k l`
  (`pinnedSystem_iff`); the family is computable in `(k, l)` (`pinnedSystem_computable`). With
  `R` the universal c.e. relation it is many-one equivalent to that relation and some fixed-`k`
  section is undecidable (`pinned_family_realises_universal`).

What is NOT formalised: the topology (Manin, arXiv 2007.10632, Theorem 8.1 and its §8
construction, Lemma 8.4 scaling); the derivation of `CommonPredicateSpec` from Koymans–Pagano
Theorem 1.2 (Z Diophantine in O_K), DPRM and the presentation of `O_K` as a finite `C`-module;
and the construction of `C_ℚ` for the centre (the readout transfer is stated for an abstract
`ι : C → A` with the `C_ℚ` properties).
-/

namespace Audit20261210.S2

open ManinBilinear

/-! ## (a) The readout lemma -/

section Readout

variable {A : Type*} [CommRing A]

/-- The annihilator ideal of a single element. -/
def annS (s : A) : Ideal A where
  carrier := {x | x * s = 0}
  add_mem' {x y} hx hy := by
    change x * s = 0 at hx
    change y * s = 0 at hy
    change (x + y) * s = 0
    rw [add_mul, hx, hy, add_zero]
  zero_mem' := by
    change (0 : A) * s = 0
    exact zero_mul s
  smul_mem' c {x} hx := by
    change x * s = 0 at hx
    change (c • x) * s = 0
    rw [smul_eq_mul, mul_assoc, hx, mul_zero]

theorem mem_annS {s x : A} : x ∈ annS s ↔ x * s = 0 := Iff.rfl

/-- **Readout.** If a ring map `φ` has kernel exactly the annihilator of `s`, then `φ T` is the
integer `j` iff `T * s = j * s`. -/
theorem readout_hom {K : Type*} [Ring K] (φ : A →+* K) (s : A)
    (hφ : ∀ x, φ x = 0 ↔ x * s = 0) (T : A) (j : ℤ) :
    φ T = (j : K) ↔ T * s = (j : A) * s := by
  have key : φ T = (j : K) ↔ φ (T - (j : A)) = 0 := by
    rw [map_sub, map_intCast, sub_eq_zero]
  rw [key, hφ, sub_mul, sub_eq_zero]

/-- The readout through the quotient by the annihilator. -/
theorem readout_quotient (s T : A) (j : ℤ) :
    Ideal.Quotient.mk (annS s) T = (j : A ⧸ annS s) ↔ T * s = (j : A) * s :=
  readout_hom (Ideal.Quotient.mk (annS s)) s
    (fun _ => Ideal.Quotient.eq_zero_iff_mem.trans mem_annS) T j

/-- A nonzero element generating a minimal nonzero principal ideal has maximal annihilator
(the ideal it generates is a simple module). -/
theorem annS_isMaximal_of_minimal {s : A} (hs : s ≠ 0)
    (hmin : ∀ J : Ideal A, J ≤ Ideal.span {s} → J = ⊥ ∨ J = Ideal.span {s}) :
    (annS s).IsMaximal := by
  rw [Ideal.isMaximal_iff]
  refine ⟨fun h => hs (by simpa using (mem_annS.mp h)), fun J x hle hx hxJ => ?_⟩
  have hxs : x * s ≠ 0 := hx
  have hle' : Ideal.span {x * s} ≤ Ideal.span {s} :=
    Ideal.span_singleton_le_span_singleton.mpr (dvd_mul_left s x)
  rcases hmin _ hle' with h | h
  · exact absurd (Ideal.span_singleton_eq_bot.mp h) hxs
  · have hmem : s ∈ Ideal.span {x * s} := h ▸ Ideal.mem_span_singleton_self s
    obtain ⟨y, hy⟩ := Ideal.mem_span_singleton'.mp hmem
    have h1 : (1 - y * x) ∈ annS s := by
      change (1 - y * x) * s = 0
      rw [sub_mul, one_mul, mul_assoc, hy, sub_self]
    have h2 : 1 - y * x ∈ J := hle h1
    have h3 : y * x ∈ J := J.mul_mem_left y hxJ
    have h4 := J.add_mem h2 h3
    simpa using h4

/-- An Artinian nontrivial commutative ring has a nonzero element with maximal annihilator: take
a nonzero element of a minimal nonzero ideal. -/
theorem exists_annS_isMaximal [IsArtinian A A] [Nontrivial A] :
    ∃ s : A, s ≠ 0 ∧ (annS s).IsMaximal := by
  obtain ⟨I, hI, hmin⟩ :=
    IsArtinian.set_has_minimal {J : Ideal A | J ≠ ⊥} ⟨⊤, top_ne_bot⟩
  obtain ⟨s, hsI, hs⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hI
  refine ⟨s, hs, annS_isMaximal_of_minimal hs fun J hJ => ?_⟩
  by_cases hJ0 : J = ⊥
  · exact Or.inl hJ0
  · right
    have hsp : Ideal.span {s} ≤ I := (Ideal.span_singleton_le_iff_mem I).mpr hsI
    have hspne : Ideal.span {s} ≠ ⊥ := by
      rw [Ne, Ideal.span_singleton_eq_bot]
      exact hs
    have hspI : Ideal.span {s} = I := by
      by_contra hne
      exact hmin _ hspne (lt_of_le_of_ne hsp hne)
    have hJeq : J = I := by
      by_contra hne
      exact hmin _ hJ0 (lt_of_le_of_ne (hJ.trans hsp) hne)
    rw [hJeq, hspI]

/-- **Readout inside an order.** Let `ι : C → A` be injective, `A` an Artinian nontrivial
`ℚ`-algebra in which every element has a nonzero integer multiple in the image of `C` (the
situation `C ⊂ C ⊗ ℚ` for `C` finite free over `ℤ`). Then there is `s ∈ C`, `s ≠ 0`, such that
`Ann_A(ι s)` is maximal (so `A ⧸ Ann_A(ι s)` is a field) and, for `T ∈ C` and `j ∈ ℤ`, the image
of `T` in that field is `j` iff `T * s = j * s` in `C`. -/
theorem exists_readout_element {C : Type*} [CommRing C] [Algebra ℚ A] [IsArtinian A A]
    [Nontrivial A] (ι : C →+* A) (hι : Function.Injective ι)
    (hden : ∀ a : A, ∃ N : ℕ, N ≠ 0 ∧ ∃ c : C, ι c = (N : A) * a) :
    ∃ s : C, s ≠ 0 ∧ (annS (ι s)).IsMaximal ∧
      ∀ (T : C) (j : ℤ), Ideal.Quotient.mk (annS (ι s)) (ι T) = (j : A ⧸ annS (ι s)) ↔
        T * s = (j : C) * s := by
  obtain ⟨s0, hs0, hmax⟩ := exists_annS_isMaximal (A := A)
  obtain ⟨N, hN, c, hc⟩ := hden s0
  have hNu : IsUnit (N : A) := by
    have h : IsUnit (N : ℚ) := isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hN)
    simpa using h.map (algebraMap ℚ A)
  have hann : annS (ι c) = annS s0 := by
    ext x
    rw [mem_annS, mem_annS, hc, mul_left_comm, hNu.mul_right_eq_zero]
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [map_zero] at hc
    exact hs0 (hNu.mul_right_eq_zero.mp hc.symm)
  refine ⟨c, hc0, by rw [hann]; exact hmax, fun T j => ?_⟩
  rw [readout_quotient (ι c) (ι T) j, ← map_intCast ι j, ← map_mul ι T c,
    ← map_mul ι (j : C) c]
  exact hι.eq_iff

end Readout

/-! ## (b) One-equation pinning over the adjoint centre -/

section Pinning

/-- Pinning in a torsion-free target: for an additive map `Φ` into `ℤ^p` with `Φ s ≠ 0`,
`Φ(e' s) = k • Φ s` forces `k = e'`. -/
theorem pin_core {R : Type*} [Ring R] {p : ℕ} (Φ : R →+ (Fin p → ℤ)) (s : R) (hs : Φ s ≠ 0)
    (k e' : ℤ) : Φ ((e' : R) * s) = k • Φ s ↔ k = e' := by
  rw [← zsmul_eq_mul, map_zsmul]
  constructor
  · intro h
    obtain ⟨i, hi⟩ : ∃ i, Φ s i ≠ 0 := by
      by_contra hc
      push_neg at hc
      exact hs (funext hc)
    have hi' : e' * Φ s i = k * Φ s i := by
      have h' := congrFun h i
      simpa only [Pi.smul_apply, smul_eq_mul] using h'
    exact (mul_right_cancel₀ hi hi').symm
  · rintro rfl
    rfl

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V] [Module ℤ U] [Module ℤ V] {p : ℕ}
  {β : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ)}

/-- The column pairing `Z ↦ β(P_Z u₀, v₀)` as an additive map on the centre. -/
def colPairing (β : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ)) (u₀ : U) (v₀ : V) :
    Center β →+ (Fin p → ℤ) where
  toFun Z := β (left Z.val u₀) v₀
  map_zero' := by
    change β ((0 : Module.End ℤ U) u₀) v₀ = 0
    rw [LinearMap.zero_apply, map_zero, LinearMap.zero_apply]
  map_add' x y := by
    change β ((left x.val + left y.val) u₀) v₀ = β (left x.val u₀) v₀ + β (left y.val u₀) v₀
    rw [LinearMap.add_apply, map_add, LinearMap.add_apply]

/-- **One-equation pinning** (package §2): with `δ = β(P_s u₀, v₀) ≠ 0`, the single raw equation
`β(P_{e' s} u₀, v₀) = k • δ` holds iff `k = e'`. -/
theorem pin_center (u₀ : U) (v₀ : V) (s : Center β) (hδ : β (left s.val u₀) v₀ ≠ 0)
    (k e' : ℤ) :
    β (left (((e' : ℤ) : Center β) * s).val u₀) v₀ = k • β (left s.val u₀) v₀ ↔ k = e' :=
  pin_core (colPairing β u₀ v₀) s hδ k e'

/-- A nonzero centre element has basis indices `a, b` with `β(P_s e_a, f_b) ≠ 0`
(injective left projection plus zero radicals). -/
theorem exists_pin_indices {ι κ : Type*} (e : Module.Basis ι ℤ U) (f : Module.Basis κ ℤ V)
    (hl : ∀ u : U, (∀ v : V, β u v = 0) → u = 0)
    (hr : ∀ v : V, (∀ u : U, β u v = 0) → v = 0) (s : Center β) (hs : s ≠ 0) :
    ∃ i j, β (left s.val (e i)) (f j) ≠ 0 := by
  by_contra h
  push_neg at h
  apply hs
  refine (center_eq_iff_basis e f hl hr s 0).mpr fun i j => ?_
  rw [h i j]
  change 0 = β ((0 : Module.End ℤ U) (e i)) (f j)
  rw [LinearMap.zero_apply, map_zero, LinearMap.zero_apply]

end Pinning

/-! ## (c) Assembly: a fixed raw family with two varying right sides -/

section Assembly

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V]
  [Module ℤ U] [Module ℤ V] [Module.Finite ℤ U] [Module.Finite ℤ V]
  {p m n q d : ℕ}
  (B : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ))
  (e : Module.Basis (Fin m) ℤ U) (f : Module.Basis (Fin n) ℤ V)
  (g : Fin q → Adjoint B) (b : Module.Basis (Fin d) ℤ (Center B))

private theorem allGrid' {P : RawEquation → Prop} {F : Fin m → Fin n → RawEquation} :
    (∀ r ∈ equationGrid F, P r) ↔ ∀ i j, P (F i j) := by
  constructor
  · intro h i j
    exact h _ (List.mem_flatMap.mpr ⟨i, by simp, List.mem_map.mpr ⟨j, by simp, rfl⟩⟩)
  · intro h r hr
    obtain ⟨i, _, hi⟩ := List.mem_flatMap.mp hr
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hi
    exact h i j

/-- The pin equation `β(x^{z}_a, b_j) = w`: one pairing term, right side `w`. -/
def pinEquation (z : ℕ) (a : Fin m) (j : Fin n) (w : Fin p → ℤ) : RawEquation :=
  ([(1, gateIndex z a, frameIndex j)], List.ofFn w)

omit [Module.Finite ℤ U] [Module.Finite ℤ V] in
theorem holds_pinEquation (u : ℕ → U) (v : ℕ → V) (z : ℕ) (a : Fin m) (j : Fin n)
    (w : Fin p → ℤ) :
    holdsEquation B u v (pinEquation z a j w) ↔ B (u (gateIndex z a)) (v (frameIndex j)) = w := by
  simp [holdsEquation, pinEquation, evalTerms]

/-- A gate only reads its registers. -/
theorem holds_congr {R : Type*} [Ring R] (dec : List ℤ → R) (t : Gate (List ℤ))
    (x y : ℕ → R) (h : ∀ i ∈ gateRegisters t, x i = y i) :
    t.Holds dec x ↔ t.Holds dec y := by
  rcases t with ⟨i, j, k⟩ | (⟨i, j, k⟩ | ⟨i, c⟩)
  · have hi := h i (by simp [gateRegisters])
    have hj := h j (by simp [gateRegisters])
    have hk := h k (by simp [gateRegisters])
    change x i + x j = x k ↔ y i + y j = y k
    rw [hi, hj, hk]
  · have hi := h i (by simp [gateRegisters])
    have hj := h j (by simp [gateRegisters])
    have hk := h k (by simp [gateRegisters])
    change x i * x j = x k ↔ y i * y j = y k
    rw [hi, hj, hk]
  · have hi := h i (by simp [gateRegisters])
    change x i = dec c ↔ y i = dec c
    rw [hi]

/-- The compiled centre system extended by two pin equations reads, after frame normalisation,
the gate semantics plus the two pinned column pairings. -/
theorem rawSat_pinned_iff (hleft : Function.Injective B) (hright : Function.Injective B.flip)
    (hg : Submodule.span ℤ (Set.range g) = ⊤) (gs : List (Gate (List ℤ))) (z1 z2 : ℕ)
    (t1 t2 : Gate (List ℤ)) (ht1 : t1 ∈ gs) (ht2 : t2 ∈ gs)
    (hz1 : z1 ∈ gateRegisters t1) (hz2 : z2 ∈ gateRegisters t2)
    (a : Fin m) (j : Fin n) (w1 w2 : Fin p → ℤ) :
    rawSat B (compileCenterSystem B e f g b gs ++
        [pinEquation z1 a j w1, pinEquation z2 a j w2]) ↔
      ∃ x : ℕ → Center B, (∀ t ∈ gs, t.Holds (basisDecode b) x) ∧
        B (left (x z1).val (e a)) (f j) = w1 ∧ B (left (x z2).val (e a)) (f j) = w2 := by
  classical
  have hl (u : U) (h : ∀ v : V, B u v = 0) : u = 0 := by
    apply hleft
    ext v : 1
    simpa using h v
  have hr (v : V) (h : ∀ u : U, B u v = 0) : v = 0 := by
    apply hright
    ext u : 1
    simpa using h u
  unfold compileCenterSystem
  rw [List.append_assoc, rawSat_frameEquations_iff B e f hleft hright]
  constructor
  · rintro ⟨u, v, hu, hv, h⟩
    let z (x : ℕ) : Center B :=
      if hq : ∃ c : Center B, matchesColumns B e f u v x c then Classical.choose hq else 0
    have hgate : ∀ t ∈ gs, ∀ r ∈ (gateRegisters t).flatMap (centerConstraints B e f g) ++
        equationGrid (gateConstraint (n := n) B e b t), holdsEquation B u v r :=
      fun t ht r hr => h r (List.mem_append_left _ (List.mem_flatMap.mpr ⟨t, ht, hr⟩))
    have hmatch : ∀ t ∈ gs, ∀ x ∈ gateRegisters t, matchesColumns B e f u v x (z x) := by
      intro t ht x hx
      have h₀ := (centerConstraints_iff B e f g hl hr hg u v hu hv x).mp
        (fun r hr => hgate t ht r (List.mem_append_left _ (List.mem_flatMap.mpr ⟨x, hx, hr⟩)))
      unfold z
      rw [dif_pos h₀]
      exact Classical.choose_spec h₀
    refine ⟨z, fun t ht => ?_, ?_, ?_⟩
    · apply (gateConstraint_iff B e f b hl hr u v hu hv z t (hmatch t ht)).mp
      exact allGrid'.mp (fun r hr => hgate t ht r (List.mem_append_right _ hr))
    · have hp := h (pinEquation z1 a j w1) (List.mem_append_right _ (by simp))
      rw [holds_pinEquation, hv j, ← (hmatch t1 ht1 z1 hz1).1 a] at hp
      exact hp
    · have hp := h (pinEquation z2 a j w2) (List.mem_append_right _ (by simp))
      rw [holds_pinEquation, hv j, ← (hmatch t2 ht2 z2 hz2).1 a] at hp
      exact hp
  · rintro ⟨x, hx, h1, h2⟩
    let u := installColumns e (fun r i => left (x r).val (e i))
    let v := installColumns f (fun r j => right (x r).val (f j))
    have hu (i : Fin m) : u (frameIndex i) = e i := by simp [u]
    have hv (j : Fin n) : v (frameIndex j) = f j := by simp [v]
    have hm (r : ℕ) : matchesColumns B e f u v r (x r) := by
      constructor <;> intro i <;> simp [u, v]
    refine ⟨u, v, hu, hv, fun r hq => ?_⟩
    rcases List.mem_append.mp hq with hq | hq
    · obtain ⟨t, ht, hq⟩ := List.mem_flatMap.mp hq
      rcases List.mem_append.mp hq with hq | hq
      · obtain ⟨y, _, hq⟩ := List.mem_flatMap.mp hq
        exact (centerConstraints_iff B e f g hl hr hg u v hu hv y).mpr ⟨x y, hm y⟩ r hq
      · apply (allGrid' (P := holdsEquation B u v)).mpr ?_ r hq
        exact (gateConstraint_iff B e f b hl hr u v hu hv x t (fun y _ => hm y)).mpr (hx t ht)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl
      · rw [holds_pinEquation, hv j, ← (hm z1).1 a]
        exact h1
      · rw [holds_pinEquation, hv j, ← (hm z2).1 a]
        exact h2

/-- The gate list: the predicate gates, the constant `s` in register `N`, and the two products
`Z₁ = T₁ s`, `Z₂ = T₂ s` in registers `N+1`, `N+2`. -/
def pinnedGates (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ) (cs : List ℤ) :
    List (Gate (List ℤ)) :=
  gs ++ [Gate.const N cs, Gate.mul r1 N (N + 1), Gate.mul r2 N (N + 2)]

/-- The raw family: one fixed raw system followed by two pin equations with right sides
`k • δ` and `l • δ`. Only these two right sides depend on `(k, l)`. -/
noncomputable def pinnedSystem (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ) (cs : List ℤ)
    (a : Fin m) (j : Fin n) (δ : Fin p → ℤ) (k l : ℕ) : RawSystem :=
  compileCenterSystem B e f g b (pinnedGates gs r1 r2 N cs) ++
    [pinEquation (N + 1) a j ((k : ℤ) • δ), pinEquation (N + 2) a j ((l : ℤ) • δ)]

/-- **The common arithmetic input**, as a hypothesis. A fixed gate system `gs` over the centre,
with input registers `r1, r2`, recognises the integer relation `R` on residue images: the inputs
`(T₁, T₂)` extend to a solution of `gs` iff their images under `φ` are natural numbers `e', n'`
with `R e' n'`.

Derivation (package, "A common arithmetic input for Theorems 2–4"; not formalised here):
Koymans–Pagano, arXiv 2412.01768v3, Theorem 1.2 ("Let K be a number field. Then Z is Diophantine
over O_K"), applied to the residue field `K` of `C ⊗ ℚ`, transported to `C` through a finite
presentation `O_K = C^m / L` of `O_K` as a `C`-module, combined with a DPRM representation of
`R` and four squares for nonnegativity. -/
def CommonPredicateSpec {K : Type*} [Ring K] (gs : List (Gate (List ℤ))) (r1 r2 : ℕ)
    (φ : Center B →+* K) (R : ℕ → ℕ → Prop) : Prop :=
  ∀ T1 T2 : Center B,
    (∃ x : ℕ → Center B, (∀ t ∈ gs, t.Holds (basisDecode b) x) ∧ x r1 = T1 ∧ x r2 = T2) ↔
      ∃ e' n' : ℕ, φ T1 = e' ∧ φ T2 = n' ∧ R e' n'

/-- **Assembly.** Under the common predicate, the fixed raw family with right sides `k • δ`,
`l • δ` on two equations, `δ = β(P_s e_a, f_j) ≠ 0`, is solvable exactly when `R k l`. -/
theorem pinnedSystem_iff (hleft : Function.Injective B) (hright : Function.Injective B.flip)
    (hg : Submodule.span ℤ (Set.range g) = ⊤) (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ)
    (hN : ∀ t ∈ gs, ∀ y ∈ gateRegisters t, y < N) (hr1 : r1 < N) (hr2 : r2 < N)
    (sC : Center B) (cs : List ℤ) (hcs : basisDecode b cs = sC)
    {K : Type*} [Ring K] (φ : Center B →+* K) (hφ : ∀ T, φ T = 0 ↔ T * sC = 0)
    (a : Fin m) (j : Fin n) (hδ : B (left sC.val (e a)) (f j) ≠ 0)
    (R : ℕ → ℕ → Prop) (hspec : CommonPredicateSpec B b gs r1 r2 φ R) (k l : ℕ) :
    rawSat B (pinnedSystem B e f g b gs r1 r2 N cs a j (B (left sC.val (e a)) (f j)) k l) ↔
      R k l := by
  unfold pinnedSystem
  rw [rawSat_pinned_iff B e f g b hleft hright hg _ (N + 1) (N + 2)
    (Gate.mul r1 N (N + 1)) (Gate.mul r2 N (N + 2)) (by simp [pinnedGates])
    (by simp [pinnedGates]) (by simp [gateRegisters, Gate.mul])
    (by simp [gateRegisters, Gate.mul])]
  constructor
  · rintro ⟨x, hx, h1, h2⟩
    have hG : ∀ t ∈ gs, t.Holds (basisDecode b) x :=
      fun t ht => hx t (by simp [pinnedGates, ht])
    have hc : x N = basisDecode b cs := hx (Gate.const N cs) (by simp [pinnedGates])
    have hS : x N = sC := hc.trans hcs
    have hZ1 : x r1 * x N = x (N + 1) := hx (Gate.mul r1 N (N + 1)) (by simp [pinnedGates])
    have hZ2 : x r2 * x N = x (N + 2) := hx (Gate.mul r2 N (N + 2)) (by simp [pinnedGates])
    obtain ⟨e', n', he', hn', hR⟩ := (hspec (x r1) (x r2)).mp ⟨x, hG, rfl, rfl⟩
    have hr1s : x r1 * sC = ((e' : ℤ) : Center B) * sC :=
      (readout_hom φ sC hφ (x r1) e').mp (by rw [he', Int.cast_natCast])
    have hr2s : x r2 * sC = ((n' : ℤ) : Center B) * sC :=
      (readout_hom φ sC hφ (x r2) n').mp (by rw [hn', Int.cast_natCast])
    have hx1 : x (N + 1) = ((e' : ℤ) : Center B) * sC := by rw [← hZ1, hS, hr1s]
    have hx2 : x (N + 2) = ((n' : ℤ) : Center B) * sC := by rw [← hZ2, hS, hr2s]
    have hk : (k : ℤ) = e' := (pin_center (e a) (f j) sC hδ k e').mp (by rw [← hx1]; exact h1)
    have hl : (l : ℤ) = n' := (pin_center (e a) (f j) sC hδ l n').mp (by rw [← hx2]; exact h2)
    have hk' : k = e' := by exact_mod_cast hk
    have hl' : l = n' := by exact_mod_cast hl
    subst hk' hl'
    exact hR
  · intro hR
    obtain ⟨x, hG, hx1, hx2⟩ := (hspec (k : Center B) (l : Center B)).mpr
      ⟨k, l, map_natCast φ k, map_natCast φ l, hR⟩
    let x' : ℕ → Center B := fun i =>
      if i = N then sC else if i = N + 1 then x r1 * sC else if i = N + 2 then x r2 * sC else x i
    have hlow : ∀ i, i < N → x' i = x i := by
      intro i hi
      dsimp only [x']
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    have hN0 : x' N = sC := by simp [x']
    have hN1 : x' (N + 1) = x r1 * sC := by simp [x']
    have hN2 : x' (N + 2) = x r2 * sC := by simp [x']
    refine ⟨x', fun t ht => ?_, ?_, ?_⟩
    · simp only [pinnedGates, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with ht | rfl | rfl | rfl
      · exact (holds_congr _ t x' x (fun i hi => hlow i (hN t ht i hi))).mpr (hG t ht)
      · change x' N = basisDecode b cs
        rw [hN0, hcs]
      · change x' r1 * x' N = x' (N + 1)
        rw [hlow r1 hr1, hN0, hN1]
      · change x' r2 * x' N = x' (N + 2)
        rw [hlow r2 hr2, hN0, hN2]
    · rw [hN1, hx1, show ((k : ℕ) : Center B) = ((k : ℤ) : Center B) from
        (Int.cast_natCast k).symm]
      exact (pin_center (e a) (f j) sC hδ k k).mpr rfl
    · rw [hN2, hx2, show ((l : ℕ) : Center B) = ((l : ℤ) : Center B) from
        (Int.cast_natCast l).symm]
      exact (pin_center (e a) (f j) sC hδ l l).mpr rfl

omit [Module.Finite ℤ U] [Module.Finite ℤ V] in
private theorem primrec_pinEquation (z : ℕ) (a : Fin m) (j : Fin n) (δ : Fin p → ℤ)
    (sel : ℕ × ℕ → ℕ) (hsel : Primrec sel) :
    Primrec (fun kl : ℕ × ℕ => pinEquation z a j (((sel kl : ℕ) : ℤ) • δ)) := by
  have hrhs : Primrec (fun kl : ℕ × ℕ => List.ofFn fun i : Fin p => ((sel kl : ℕ) : ℤ) * δ i) :=
    Primrec.list_ofFn (f := fun (i : Fin p) (kl : ℕ × ℕ) => ((sel kl : ℕ) : ℤ) * δ i) fun i =>
      Primrec₂.comp Ripple.BoundedUniversality.BGP.primrec2_int_mul
        (Ripple.BoundedUniversality.BGP.primrec_int_ofNat.comp hsel) (Primrec.const (δ i))
  refine (Primrec.pair (Primrec.const ([(1, gateIndex z a, frameIndex j)] : List RawTerm))
    hrhs).of_eq fun kl => ?_
  unfold pinEquation
  refine Prod.ext rfl ?_
  exact congrArg List.ofFn (funext fun i => by simp)

/-- The family `(k, l) ↦ pinnedSystem … k l` is computable. -/
theorem pinnedSystem_computable (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ) (cs : List ℤ)
    (a : Fin m) (j : Fin n) (δ : Fin p → ℤ) :
    Computable (fun kl : ℕ × ℕ => pinnedSystem B e f g b gs r1 r2 N cs a j δ kl.1 kl.2) :=
  (Primrec.list_append.comp (Primrec.const _)
    (Primrec.list_cons.comp (primrec_pinEquation (N + 1) a j δ Prod.fst Primrec.fst)
      (Primrec.list_cons.comp (primrec_pinEquation (N + 2) a j δ Prod.snd Primrec.snd)
        (Primrec.const [])))).to_comp

/-- Only two right sides vary: the family is a fixed system followed by two equations with fixed
left sides and right sides `k • δ`, `l • δ`. -/
theorem pinnedSystem_shape (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ) (cs : List ℤ)
    (a : Fin m) (j : Fin n) (δ : Fin p → ℤ) :
    ∃ (S0 : RawSystem) (row1 row2 : List RawTerm), ∀ k l : ℕ,
      pinnedSystem B e f g b gs r1 r2 N cs a j δ k l =
        S0 ++ [(row1, List.ofFn ((k : ℤ) • δ)), (row2, List.ofFn ((l : ℤ) • δ))] :=
  ⟨_, _, _, fun _ _ => rfl⟩

end Assembly

/-! ## The universal c.e. relation -/

/-- `univRel k l` : `l ∈ W_k`, the `k`-th c.e. set in the standard numbering of codes. -/
def univRel (k l : ℕ) : Prop :=
  (Nat.Partrec.Code.eval (Denumerable.ofNat Nat.Partrec.Code k) l).Dom

/-- Some fixed section of the universal relation is undecidable (an index of a halting-type
set). -/
theorem univRel_section_undecidable : ∃ k0 : ℕ, ¬ ComputablePred (fun l => univRel k0 l) := by
  have hpart : Partrec (fun l : ℕ =>
      Nat.Partrec.Code.eval (Denumerable.ofNat Nat.Partrec.Code l) 0) :=
    Nat.Partrec.Code.eval_part.comp (Computable.ofNat _) (Computable.const 0)
  obtain ⟨c0, hc0⟩ := Nat.Partrec.Code.exists_code.mp (Partrec.nat_iff.mp hpart)
  have hc0' : ∀ l, Nat.Partrec.Code.eval c0 l =
      Nat.Partrec.Code.eval (Denumerable.ofNat Nat.Partrec.Code l) 0 := fun l => congrFun hc0 l
  refine ⟨Encodable.encode c0, fun h => ComputablePred.halting_problem 0 ?_⟩
  refine computablePred_pullback (f := fun c : Nat.Partrec.Code => Encodable.encode c)
    Computable.encode (fun c => ?_) h
  show (Nat.Partrec.Code.eval c 0).Dom ↔ (Nat.Partrec.Code.eval
    (Denumerable.ofNat Nat.Partrec.Code (Encodable.encode c0)) (Encodable.encode c)).Dom
  simp only [Denumerable.ofNat_encode, hc0']

section Universal

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V]
  [Module ℤ U] [Module ℤ V] [Module.Finite ℤ U] [Module.Finite ℤ V]
  {p m n q d : ℕ}
  (B : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ))
  (e : Module.Basis (Fin m) ℤ U) (f : Module.Basis (Fin n) ℤ V)
  (g : Fin q → Adjoint B) (b : Module.Basis (Fin d) ℤ (Center B))

/-- **Headline (c).** Under the common predicate for the universal relation, the fixed raw
family `pinnedSystem … k l` (fixed coefficients, fixed right sides except `k • δ`, `l • δ`)
satisfies: solvable iff `l ∈ W_k`; it is computable; it is many-one equivalent to the universal
relation; the universal relation many-one reduces to raw solvability for `B`; and for some fixed
`k₀` the one-parameter family `l ↦ pinnedSystem … k₀ l` is undecidable. -/
theorem pinned_family_realises_universal (hleft : Function.Injective B)
    (hright : Function.Injective B.flip)
    (hg : Submodule.span ℤ (Set.range g) = ⊤) (gs : List (Gate (List ℤ))) (r1 r2 N : ℕ)
    (hN : ∀ t ∈ gs, ∀ y ∈ gateRegisters t, y < N) (hr1 : r1 < N) (hr2 : r2 < N)
    (sC : Center B) (cs : List ℤ) (hcs : basisDecode b cs = sC)
    {K : Type*} [Ring K] (φ : Center B →+* K) (hφ : ∀ T, φ T = 0 ↔ T * sC = 0)
    (a : Fin m) (j : Fin n) (hδ : B (left sC.val (e a)) (f j) ≠ 0)
    (hspec : CommonPredicateSpec B b gs r1 r2 φ univRel) :
    let Sys := pinnedSystem B e f g b gs r1 r2 N cs a j (B (left sC.val (e a)) (f j))
    (∀ k l, rawSat B (Sys k l) ↔ univRel k l) ∧
      Computable (fun kl : ℕ × ℕ => Sys kl.1 kl.2) ∧
      ManyOneEquiv (fun kl : ℕ × ℕ => rawSat B (Sys kl.1 kl.2))
        (fun kl : ℕ × ℕ => univRel kl.1 kl.2) ∧
      ManyOneReducible (fun kl : ℕ × ℕ => univRel kl.1 kl.2) (rawSat B) ∧
      ∃ k0 : ℕ, ¬ ComputablePred (fun l => rawSat B (Sys k0 l)) := by
  intro Sys
  have hfam : ∀ k l, rawSat B (Sys k l) ↔ univRel k l := fun k l =>
    pinnedSystem_iff B e f g b hleft hright hg gs r1 r2 N hN hr1 hr2 sC cs hcs φ hφ a j hδ
      univRel hspec k l
  have hcomp : Computable (fun kl : ℕ × ℕ => Sys kl.1 kl.2) :=
    pinnedSystem_computable B e f g b gs r1 r2 N cs a j _
  refine ⟨hfam, hcomp, ⟨⟨id, Computable.id, fun kl => hfam kl.1 kl.2⟩,
    ⟨id, Computable.id, fun kl => (hfam kl.1 kl.2).symm⟩⟩,
    ⟨fun kl => Sys kl.1 kl.2, hcomp, fun kl => (hfam kl.1 kl.2).symm⟩, ?_⟩
  obtain ⟨k0, hk0⟩ := univRel_section_undecidable
  exact ⟨k0, fun h => hk0 (h.of_eq fun l => hfam k0 l)⟩

end Universal

end Audit20261210.S2

#print axioms Audit20261210.S2.readout_hom
#print axioms Audit20261210.S2.exists_readout_element
#print axioms Audit20261210.S2.pin_center
#print axioms Audit20261210.S2.exists_pin_indices
#print axioms Audit20261210.S2.pinnedSystem_iff
#print axioms Audit20261210.S2.pinned_family_realises_universal
