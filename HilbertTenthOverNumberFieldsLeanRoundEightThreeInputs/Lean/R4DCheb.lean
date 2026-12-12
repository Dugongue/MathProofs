import Mathproof.H10NumberFields.R3AFinal
import TauCeti.NumberTheory.Chebotarev.PrimeCounting.FrobeniusPrimeCount
import TauCeti.NumberTheory.Chebotarev.Density.Chebotarev

/-!
# the Chebotarev half of Lemma 3.8 (arXiv 2612.08971, p. 19)

`R3A.Gap_Lemma38Cheb` asks for **positive relative upper density in boxes**
(`R2D.PosRelUpperDensity`: `limsup_X #(P ∩ box_X) / #(primes ∩ box_X) > 0`, boxes in the integral
basis `RingOfIntegers.basis K`). That is exactly the hypothesis of the constellation theorem
[KMM+20, Thm 1.4] (`R2D.Gap_KMM20`) which consumes it (via `Sec3Setup'.density`), so no weaker
density (Dirichlet density, or natural density of prime *ideals*) can replace it without changing
the published statement of KMM20. The proof of Lemma 3.8 has three steps:

1. **Chebotarev** in the Galois closure `N` of `L(λ^{1/3})/K` for an element `τ` fixing `L` and
   moving `λ^{1/3}`: the primes with Frobenius class `[τ]` split in `HM`, are principal with a
   totally positive generator (they split in the narrow Hilbert class field), and have a place
   of `M` where `λ` is a non-cube. The *analytic* part is TauCeti's natural-density Chebotarev
   (`NumberField.Chebotarev.tendsto_frobeniusPrimeCount`: `π_C(x) ~ (#C/#G) x / log x`), and it is
   used here (`count_lower`). The *algebraic* part (choice of `N`, `τ`, and the three properties
   of `[τ]`-primes off a finite set) is the sub-gap `Gap_Lemma38_ChebClass`.
2. **Unit adjustment and the KMM upper bound** (l.1356–1366): each selected prime ideal of norm
   `≤ Y` has a totally positive generator in a box of side `O(Y^{1/d})`, and boxes of side `X`
   contain `≪ X^d / log X` prime elements [KMM+20, Prop 8.17]. This is the sub-gap
   `Gap_BoxTransfer`: an ideal-level lower count `≥ c x / log x − A` for a set of principal
   primes with totally positive generators gives positive relative upper density of those
   generators in boxes.
3. The bookkeeping (prime generators determine their prime, finitely many exceptions, box
   finiteness, monotonicity of the density) is proved here.

`gap_lemma38Cheb_of : Gap_Lemma38_ChebClass → Gap_BoxTransfer → R3A.Gap_Lemma38Cheb`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4D

open NumberField IsDedekindDomain Filter R3A NumberField.Chebotarev
open scoped Topology

/-- A finite Galois extension `L/K` with a conjugacy class `C` of `Gal(L/K)`. -/
structure ChebData (K : Type) [Field K] [NumberField K] where
  L : Type
  [instField : Field L]
  [instNF : NumberField L]
  [instAlg : Algebra K L]
  [instFD : FiniteDimensional K L]
  [instGal : IsGalois K L]
  C : ConjClasses (L ≃ₐ[K] L)

attribute [instance] ChebData.instField ChebData.instNF ChebData.instAlg ChebData.instFD
  ChebData.instGal

variable {K : Type} [Field K] [NumberField K]

/-- The properties of a Chebotarev prime in the proof of Lemma 3.8: split completely in `H` and
in `M`, a place `w | v` of `M` with `w ∤ 6aσ(a)` at which `λ = σ(a)/a` is a non-cube, and a
totally positive generator. -/
def GoodTP (D : RankOneData K) (H : Type) [Field H] [Algebra K H]
    (v : HeightOneSpectrum (𝓞 K)) : Prop :=
  SplitsCompletelyIn K H v ∧ SplitsCompletelyIn K D.M v ∧
    (∃ w : HeightOneSpectrum (𝓞 D.M), w.asIdeal.LiesOver v.asIdeal ∧ D.GoodAt w ∧
      NonCubeAt w (D.σ D.a / D.a)) ∧
    ∃ π : 𝓞 K, R2D.IsTotPos K π ∧ v.asIdeal = Ideal.span {π}

/-- **Gap: the Galois-theoretic half of Lemma 3.8's Chebotarev step** (arXiv 2612.08971 p. 19,
proof of Lemma 3.8, l.1349–1356: "Since `w(λ) ≡ −1 (mod 3)`, the cubic Kummer extension
`M(λ^{1/3})/M` ramifies at `w` while `L/M` is unramified there. In a common Galois closure over
`K`, choose an element fixing `L` and moving `λ^{1/3}`. Its Chebotarev primes split in `HM`, have
totally positive generators, and admit a place above them where `λ` is a non-cube."). Ingredients:
Kummer theory and ramification (existence of `τ`), the narrow Hilbert class field
(`L ⊇` narrow HCF; TauCeti's `rayClassField` with the infinite modulus and PaperLib's
`rayClassPrimeSet_eq_frobeniusPrimeSet_sdiff`), Dedekind–Kummer for `X³ − λ` at `w`.
The finite exceptional set `E` absorbs ramified primes and those below `6aσ(a)`. -/
def Gap_Lemma38_ChebClass : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (D : RankOneData K), D.Extra H →
    ∃ (Q : ChebData K) (E : Finset (HeightOneSpectrum (𝓞 K))),
      ∀ v ∈ frobeniusPrimeSet K Q.L Q.C, v ∉ E → GoodTP D H v

/-- **Gap: from prime ideals to prime elements in boxes** (arXiv 2612.08971 p. 19, l.1356–1366:
the totally positive unit adjustment in the log-embedding, "moving into a fixed bounded
fundamental region bounds every conjugate by `O_K((N v)^{1/d})` … There are therefore
`≫ X^d / log X` such generators in a box of side `O_K(X)`. The upper bound for all prime elements
in [KMM+20, Prop. 8.17] proves positive relative upper density"). For a set `G` of prime ideals,
each principal with a totally positive generator, an ideal-level count `#{v ∈ G : N v ≤ x} ≥
c x / log x − A` gives positive relative upper density in boxes of the totally positive prime
generators of members of `G`. Ingredients: Dirichlet's unit theorem for totally positive units
(geometry of the log embedding) and the upper bound [KMM+20, Prop 8.17]. -/
def Gap_BoxTransfer : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (G : Set (HeightOneSpectrum (𝓞 K))),
    (∀ v ∈ G, ∃ π : 𝓞 K, R2D.IsTotPos K π ∧ v.asIdeal = Ideal.span {π}) →
    (∃ c : ℝ, 0 < c ∧ ∃ A : ℝ, ∀ᶠ x in atTop,
      c * (x / Real.log x) - A ≤ TauCeti.primeCount K G x) →
    R2D.PosRelUpperDensity K
      {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧ ∃ v ∈ G, v.asIdeal = Ideal.span {π}}

/-! ## Bookkeeping -/

theorem primeBox_finite (X : ℕ) : (R2D.primeBox K X).Finite := by
  classical
  let b := RingOfIntegers.basis K
  let f : 𝓞 K → (Module.Free.ChooseBasisIndex ℤ (𝓞 K) → ℤ) := fun x i => b.repr x i
  have hf : Function.Injective f := by
    intro x y h
    apply b.repr.injective
    ext i
    exact congrFun h i
  have hfin : (Set.pi Set.univ fun _ : Module.Free.ChooseBasisIndex ℤ (𝓞 K) =>
      Set.Icc (-(X : ℤ)) X).Finite :=
    Set.Finite.pi (fun _ => Set.finite_Icc _ _)
  refine (hfin.preimage hf.injOn).subset ?_
  intro x hx
  simp only [R2D.primeBox, Set.mem_setOf_eq] at hx
  simp only [Set.mem_preimage, Set.mem_univ_pi, Set.mem_Icc]
  intro i
  exact abs_le.mp (hx.2 i)

theorem posRel_mono {P P' : Set (𝓞 K)} (h : P ⊆ P') (hP : R2D.PosRelUpperDensity K P) :
    R2D.PosRelUpperDensity K P' := by
  obtain ⟨c, hc, hX⟩ := hP
  refine ⟨c, hc, fun X₀ => ?_⟩
  obtain ⟨X, hX0, hle⟩ := hX X₀
  refine ⟨X, hX0, hle.trans ?_⟩
  exact_mod_cast Set.ncard_le_ncard (Set.inter_subset_inter_left _ h)
    ((primeBox_finite X).subset Set.inter_subset_right)

/-- A generator of a prime ideal lies in no other prime ideal. -/
theorem eq_of_span {π : 𝓞 K} {v v' : HeightOneSpectrum (𝓞 K)} (hv : v.asIdeal = Ideal.span {π})
    (hπ : π ∈ v'.asIdeal) : v = v' := by
  have hle : v.asIdeal ≤ v'.asIdeal := by
    rw [hv, Ideal.span_le, Set.singleton_subset_iff]; exact hπ
  exact HeightOneSpectrum.ext (v.isMaximal.eq_of_le v'.isPrime.ne_top hle)

theorem frob_density_pos (Q : ChebData K) :
    0 < (Nat.card Q.C.carrier : ℝ) / Nat.card (Q.L ≃ₐ[K] Q.L) := by
  obtain ⟨g, hg⟩ := ConjClasses.mk_surjective Q.C
  have : Nonempty Q.C.carrier := ⟨⟨g, hg ▸ ConjClasses.mem_carrier_mk⟩⟩
  apply div_pos <;> exact_mod_cast Nat.card_pos

/-- A finite set of primes contributes at most its cardinality to any prime count. -/
theorem primeCount_finset_le (E : Finset (HeightOneSpectrum (𝓞 K))) (x : ℝ) :
    TauCeti.primeCount K (E : Set (HeightOneSpectrum (𝓞 K))) x ≤ E.card := by
  classical
  rw [TauCeti.primeCount_eq_card]
  exact_mod_cast Finset.card_le_card (fun v hv => by simpa using (Finset.mem_filter.1 hv).2)

/-- **The analytic Chebotarev step (proved, from TauCeti's natural-density Chebotarev).** If the
Frobenius set of `C` lies in `G` up to a finite set, then `π_G(x) ≥ c x / log x − A`
eventually, with `c = #C / (2 #Gal)`. -/
theorem count_lower (Q : ChebData K) (G : Set (HeightOneSpectrum (𝓞 K)))
    (E : Finset (HeightOneSpectrum (𝓞 K)))
    (hsub : ∀ v ∈ frobeniusPrimeSet K Q.L Q.C, v ∉ E → v ∈ G) :
    ∃ c : ℝ, 0 < c ∧ ∃ A : ℝ, ∀ᶠ x in atTop,
      c * (x / Real.log x) - A ≤ TauCeti.primeCount K G x := by
  set δ := (Nat.card Q.C.carrier : ℝ) / Nat.card (Q.L ≃ₐ[K] Q.L) with hδdef
  have hδ : 0 < δ := frob_density_pos Q
  refine ⟨δ / 2, half_pos hδ, E.card, ?_⟩
  have ht := tendsto_frobeniusPrimeCount K Q.L Q.C
  filter_upwards [ht.eventually (lt_mem_nhds (half_lt_self hδ)), eventually_gt_atTop (1 : ℝ)]
    with x hx hx1
  have hpos : 0 < x / Real.log x := div_pos (by linarith) (Real.log_pos hx1)
  have h1 : δ / 2 * (x / Real.log x) ≤ (frobeniusPrimeCount K Q.L Q.C x : ℝ) :=
    ((lt_div_iff₀ hpos).mp hx).le
  rw [natCast_frobeniusPrimeCount] at h1
  have h2 : TauCeti.primeCount K (frobeniusPrimeSet K Q.L Q.C) x ≤
      TauCeti.primeCount K (G ∪ (E : Set (HeightOneSpectrum (𝓞 K)))) x := by
    apply TauCeti.primeCount_mono_set
    intro v hv
    by_cases hE : v ∈ E
    · exact Or.inr hE
    · exact Or.inl (hsub v hv hE)
  have h3 : TauCeti.primeCount K (G ∪ (E : Set (HeightOneSpectrum (𝓞 K)))) x ≤
      TauCeti.primeCount K G x + TauCeti.primeCount K (E : Set (HeightOneSpectrum (𝓞 K))) x := by
    refine (TauCeti.primeCount_le_add_symmDiff _ G x).trans ?_
    refine add_le_add le_rfl (TauCeti.primeCount_mono_set ?_ x)
    intro v hv
    rcases Set.mem_symmDiff.1 hv with ⟨h, hG⟩ | ⟨hG, h⟩
    · rcases h with h | h
      · exact absurd h hG
      · exact h
    · exact absurd (Or.inl hG) h
  have h4 := primeCount_finset_le E x
  linarith

/-! ## The reduction -/

/-- **`Gap_Lemma38Cheb` from the Galois-theoretic Chebotarev gap and the box transfer.** -/
theorem gap_lemma38Cheb_of (gC : Gap_Lemma38_ChebClass) (gB : Gap_BoxTransfer) :
    Gap_Lemma38Cheb := by
  intro K _ _ H _ _ _ _ _ D hX S
  classical
  obtain ⟨Q, E, hQ⟩ := gC K H D hX
  let G : Set (HeightOneSpectrum (𝓞 K)) := {v | v ∉ S ∧ GoodTP D H v}
  have hgen : ∀ v ∈ G, ∃ π : 𝓞 K, R2D.IsTotPos K π ∧ v.asIdeal = Ideal.span {π} :=
    fun v hv => hv.2.2.2.2
  have hcount := count_lower Q G (E ∪ S) (fun v hv hvE =>
    ⟨fun hS => hvE (Finset.mem_union_right _ hS),
      hQ v hv (fun hE => hvE (Finset.mem_union_left _ hE))⟩)
  refine posRel_mono ?_ (gB K G hgen hcount)
  rintro π ⟨hπ, htp, v, hvG, hv⟩
  refine ⟨hπ, htp, fun v' hv' => ?_⟩
  obtain rfl := eq_of_span hv hv'
  exact ⟨hvG.1, hvG.2.1, hvG.2.2.1, hvG.2.2.2.1⟩

/-! ## Non-vacuity -/

/-- The Frobenius sets that `Gap_Lemma38_ChebClass` places inside the good primes are infinite
(TauCeti), so the finite exceptional set `E` cannot make the gap vacuous: under the gap, the
good totally positive principal primes are infinite. -/
theorem goodTP_infinite (gC : Gap_Lemma38_ChebClass) (K : Type) [Field K] [NumberField K]
    (H : Type) [Field H] [NumberField H] [Algebra K H] [FiniteDimensional K H] [IsGalois K H]
    (D : RankOneData K) (hX : D.Extra H) : {v | GoodTP D H v}.Infinite := by
  obtain ⟨Q, E, hQ⟩ := gC K H D hX
  intro hfin
  apply infinite_frobeniusPrimeSet K Q.L Q.C
  refine (hfin.union E.finite_toSet).subset ?_
  intro v hv
  by_cases hE : v ∈ E
  · exact Or.inr hE
  · exact Or.inl (hQ v hv hE)

end R4D
end H10NumberFields

#print axioms H10NumberFields.R4D.gap_lemma38Cheb_of
#print axioms H10NumberFields.R4D.count_lower
#print axioms H10NumberFields.R4D.goodTP_infinite
