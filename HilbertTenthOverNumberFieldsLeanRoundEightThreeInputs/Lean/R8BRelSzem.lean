import Mathproof.H10NumberFields.Vendor.Atlas.DenseModel
import Mathproof.H10NumberFields.Vendor.Atlas.RelativeSimplexCounting
import Mathproof.H10NumberFields.Vendor.Gdahia.Partite
import Mathlib.Tactic

/-!
# the relative multidimensional Szemerédi theorem on a finite ring

For a finite commutative ring `R` and a shape `s : Fin (m + 2) → R` whose pairwise differences are
units, this file proves (standard axioms):

* `dense_shape_count`: **dense count**. If `g : R → [0, 1]` has mean `≥ δ`, then
  `𝔼_{a,k} ∏_j g(s_j k - a) ≥ c(m, δ) > 0`, uniformly in `R` (only `s 0 - s 1` must be a unit).
  Proof: the partite hypergraph removal lemma of gdahia/HypergraphRemovalLemma (vendored,
  `HypergraphRemovalLemma.partite_hypergraph_removal`) applied to the Solymosi/Tao hypergraph on
  `R^{m+2}` with faces `x ↦ s_j ∑ x - ∑ s_l x_l` (the gdahia proof of the corners theorem, with our
  shape forms in place of the corner points; no lower bound on `|R|` is needed because only the
  trivial simplices `∑ x = 0` are counted against the removal).
* `relative_szemeredi_shape`: **relative version** ([CFZ15, Thm 2.12] in the finite-ring form of
  [CFZ14, Thm 4.3]). If `ν` satisfies the CFZ linear forms condition for the shape hypergraph with
  error `η(m, δ)` and `0 ≤ f ≤ ν` has mean `≥ δ`, then `𝔼_{a,k} ∏_j f(s_j k - a) ≥ c(m, δ)`.
  Proof: port of atlas-lean `RelativeSzemeredi.relative_szemeredi` (`ZMod N`, coefficients `j - i`)
  to `R` with coefficients `s_j - s_i`; ingredients are atlas's dense model theorem and relative
  simplex counting lemma (vendored, generic finite abelian groups / vertex classes).

The face maps `y ↦ ∑_i (s_j - s_{j.succAbove i}) y_i` are bijective after rescaling each
coordinate by a unit, which is what makes the arithmetic cut norm equal to the face cut norm
(`faceCutNorm_shapeHypergraph`); this is why `𝓞_K`-dilations (`R = 𝓞_K / N`) are used instead of
the `ℤ`-dilations of [KMMSY, Thm 5.4].

Sources: [CFZ14] Conlon–Fox–Zhao, *The Green–Tao theorem: an exposition*, EMS Surv. 2014;
[CFZ15] Conlon–Fox–Zhao, *A relative Szemerédi theorem*, GAFA 2015; [Tao06] T. Tao, *A variant of
the hypergraph removal lemma*, JCTA 2006; [Sol04] Solymosi, CPC 2004.
-/

set_option autoImplicit false

noncomputable section

open Finset
open scoped BigOperators

universe u

namespace H10NumberFields
namespace R8B

open MathlibExt.Combinatorics.Additive

section Forms

variable {R : Type u} [CommRing R]

/-- The shape linear form on the face opposite `j`: `y ↦ ∑_i (s_j - s_{j.succAbove i}) y_i`. -/
def shapeForm {m : ℕ} (s : Fin (m + 2) → R) (j : Fin (m + 2)) (y : Fin (m + 1) → R) : R :=
  ∑ i : Fin (m + 1), (s j - s (j.succAbove i)) * y i

/-- The weighted `(m + 2)`-partite `(m + 1)`-uniform hypergraph of `f` along the shape forms. -/
def shapeHypergraph {m : ℕ} (s : Fin (m + 2) → R) (f : R → ℝ) (j : Fin (m + 2))
    (y : RelativeSimplexCounting.Face (fun _ : Fin (m + 2) => R) j) : ℝ :=
  f (shapeForm s j y)

/-- The CFZ linear forms condition for the shape hypergraph of `ν` with error `η`. -/
def IsShapePseudorandom [Fintype R] {m : ℕ} (s : Fin (m + 2) → R) (ν : R → ℝ) (η : ℝ) : Prop :=
  RelativeSimplexCounting.IsLinearFormsPseudorandom (shapeHypergraph (m := m) s ν) η

/-- On the projection of a vertex tuple `x`, the shape form `j` is the point
`s_j k - a` of the constellation with `k = ∑ x` and `a = ∑ s_l x_l`. -/
theorem shapeForm_removeNth {m : ℕ} (s : Fin (m + 2) → R) (x : Fin (m + 2) → R)
    (j : Fin (m + 2)) :
    shapeForm s j (Fin.removeNth j x) = s j * ∑ l, x l - ∑ l, s l * x l := by
  calc shapeForm s j (Fin.removeNth j x) = ∑ l : Fin (m + 2), (s j - s l) * x l := by
        rw [Fin.sum_univ_succAbove _ j]
        simp [shapeForm, Fin.removeNth_apply]
    _ = _ := by
        rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun l _ => ?_
        ring

theorem sum_fin_two_split {m : ℕ} (x : Fin (m + 2) → R) :
    ∑ l, x l = x 0 + (x 1 + ∑ p : Fin m, x p.succ.succ) := by
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  rfl

/-- Coordinates `((∑ s_l x_l, ∑ x_l), (x_2, …, x_{m+1}))` on `R^{m+2}`; an equivalence when
`s_0 - s_1` is a unit (inverse `v`). -/
def shapeEquiv {m : ℕ} (s : Fin (m + 2) → R) (v : R) (hv : v * (s 0 - s 1) = 1) :
    (Fin (m + 2) → R) ≃ (R × R) × (Fin m → R) where
  toFun x := ((∑ l, s l * x l, ∑ l, x l), fun p => x p.succ.succ)
  invFun q :=
    Fin.cons (v * ((q.1.1 - ∑ p : Fin m, s p.succ.succ * q.2 p) -
        s 1 * (q.1.2 - ∑ p : Fin m, q.2 p)))
      (Fin.cons ((q.1.2 - ∑ p : Fin m, q.2 p) - v * ((q.1.1 - ∑ p : Fin m, s p.succ.succ * q.2 p) -
        s 1 * (q.1.2 - ∑ p : Fin m, q.2 p))) q.2)
  left_inv x := by
    have h1 := sum_fin_two_split x
    have h2 := sum_fin_two_split (fun l => s l * x l)
    have h0 : v * (((∑ l, s l * x l) - ∑ p : Fin m, s p.succ.succ * x p.succ.succ) -
        s 1 * ((∑ l, x l) - ∑ p : Fin m, x p.succ.succ)) = x 0 := by
      rw [h1, h2]; linear_combination (x 0) * hv
    funext l
    refine Fin.cases ?_ (fun l => Fin.cases ?_ (fun p => ?_) l) l
    · simpa using h0
    · show (∑ l, x l - ∑ p : Fin m, x p.succ.succ) - v * (((∑ l, s l * x l) -
          ∑ p : Fin m, s p.succ.succ * x p.succ.succ) -
          s 1 * ((∑ l, x l) - ∑ p : Fin m, x p.succ.succ)) = x 1
      rw [h0, h1]; ring
    · rfl
  right_inv q := by
    obtain ⟨⟨a, k⟩, r⟩ := q
    have hv' : (s 0 - s 1) * v = 1 := by rw [mul_comm]; exact hv
    simp only [Prod.mk.injEq]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [sum_fin_two_split (fun l => s l * _)]
      simp only [Fin.cons_zero]
      show s 0 * _ + (s 1 * (_ - _) + ∑ p : Fin m, s p.succ.succ * r p) = a
      linear_combination ((a - ∑ p : Fin m, s p.succ.succ * r p) -
        s 1 * (k - ∑ p : Fin m, r p)) * hv'
    · rw [sum_fin_two_split]
      simp only [Fin.cons_zero]
      show _ + ((_ - _) + ∑ p : Fin m, r p) = k
      ring
    · rfl

/-- The density of shape simplices of `F` is the density of constellations
`{s_j k - a}` weighted by `F`. -/
theorem expect_prod_shapeForm_eq [Fintype R] {m : ℕ} (s : Fin (m + 2) → R)
    (hu : IsUnit (s 0 - s 1)) (F : R → ℝ) :
    (𝔼 x : Fin (m + 2) → R, ∏ j : Fin (m + 2), F (shapeForm s j (Fin.removeNth j x))) =
      𝔼 a : R, 𝔼 k : R, ∏ j : Fin (m + 2), F (s j * k - a) := by
  classical
  obtain ⟨v, hv⟩ : ∃ v, v * (s 0 - s 1) = 1 := ⟨↑hu.unit⁻¹, hu.val_inv_mul⟩
  set G : R × R → ℝ := fun p => ∏ j : Fin (m + 2), F (s j * p.2 - p.1) with hG
  calc (𝔼 x : Fin (m + 2) → R, ∏ j : Fin (m + 2), F (shapeForm s j (Fin.removeNth j x)))
      = 𝔼 x : Fin (m + 2) → R, G (shapeEquiv s v hv x).1 := by
        refine Finset.expect_congr rfl fun x _ => ?_
        simp only [shapeForm_removeNth, hG, shapeEquiv, Equiv.coe_fn_mk]
    _ = 𝔼 q : (R × R) × (Fin m → R), G q.1 :=
        Fintype.expect_equiv (shapeEquiv s v hv) _ _ fun _ => rfl
    _ = 𝔼 p : R × R, G p := by
        rw [← Finset.univ_product_univ, Finset.expect_product]
        simp
    _ = 𝔼 a : R, 𝔼 k : R, G (a, k) := by
        rw [← Finset.univ_product_univ, Finset.expect_product]

theorem expect_prod_shapeHypergraph_eq [Fintype R] {m : ℕ} (s : Fin (m + 2) → R)
    (hu : IsUnit (s 0 - s 1)) (f : R → ℝ) :
    (𝔼 x : Fin (m + 2) → R, ∏ j : Fin (m + 2),
        shapeHypergraph (m := m) s f j (Fin.removeNth j x)) =
      𝔼 a : R, 𝔼 k : R, ∏ j : Fin (m + 2), f (s j * k - a) :=
  expect_prod_shapeForm_eq s hu f

end Forms

/-! ### The dense count, from the partite hypergraph removal lemma -/

section Dense

variable {R : Type u} [CommRing R] [Fintype R] [DecidableEq R] {m : ℕ}

/-- The maps whose shape form at `j` lies in `L`, for every `j` outside `e`. -/
def edges (s : Fin (m + 2) → R) (L : Finset R) (e : Finset (Fin (m + 2))) :
    Set (Fin (m + 2) → R) :=
  {x | ∀ j ∉ e, shapeForm s j (Fin.removeNth j x) ∈ L}

/-- The complements of the singletons. -/
def facets (m : ℕ) : Finset (Finset (Fin (m + 2))) := univ.image fun j => {j}ᶜ

theorem mem_edges_compl {s : Fin (m + 2) → R} {L : Finset R} {j : Fin (m + 2)}
    {x : Fin (m + 2) → R} :
    x ∈ edges s L {j}ᶜ ↔ shapeForm s j (Fin.removeNth j x) ∈ L := by
  simp [edges]

theorem dependsOn_edges_compl (s : Fin (m + 2) → R) (L : Finset R) (j : Fin (m + 2)) :
    DependsOn (· ∈ edges s L {j}ᶜ) (({j}ᶜ : Finset (Fin (m + 2))) : Set (Fin (m + 2))) := by
  intro x y h
  have hxy : Fin.removeNth j x = Fin.removeNth j y := by
    funext i
    simp only [Fin.removeNth_apply]
    exact h _ (by simp [Fin.succAbove_ne])
  simp only [mem_edges_compl, hxy]

theorem forall_facets_iff {s : Fin (m + 2) → R} {L : Finset R} {x : Fin (m + 2) → R} :
    (∀ e ∈ facets m, x ∈ edges s L e) ↔ ∀ j, shapeForm s j (Fin.removeNth j x) ∈ L := by
  constructor
  · intro h j
    exact mem_edges_compl.mp (h _ (mem_image_of_mem _ (mem_univ j)))
  · intro h e he
    obtain ⟨j, -, rfl⟩ := mem_image.mp he
    exact mem_edges_compl.mpr (h j)

/-- **Simplex count.** If `L` is dense (`(m + 2) ε |R| < |L|`), more than
`|R|^{m+2} / ack(2(m+2)+10, (m+2) + ⌈1/ε⌉)` tuples have all their shape forms in `L`. -/
theorem lt_card_simplices (s : Fin (m + 2) → R) (hu : IsUnit (s 0 - s 1)) (L : Finset R)
    {ε : ℝ} (hε : 0 < ε) (hL : ((m : ℝ) + 2) * ε * Fintype.card R < L.card) :
    (Fintype.card R : ℝ) ^ Fintype.card (Fin (m + 2)) /
        ack (2 * Fintype.card (Fin (m + 2)) + 10) (Fintype.card (Fin (m + 2)) + ⌈1 / ε⌉₊) <
      {x : Fin (m + 2) → R | ∀ e ∈ facets m, x ∈ edges s L e}.ncard := by
  classical
  by_contra hcount
  push Not at hcount
  obtain ⟨E', hE', hfree⟩ := HypergraphRemovalLemma.partite_hypergraph_removal hε (facets m)
    (edges s L) (fun e he => by
      obtain ⟨j, -, rfl⟩ := mem_image.mp he
      exact dependsOn_edges_compl s L j) hcount
  obtain ⟨v, hv⟩ : ∃ v, v * (s 0 - s 1) = 1 := ⟨↑hu.unit⁻¹, hu.val_inv_mul⟩
  set e := shapeEquiv s v hv with he
  -- the trivial simplices: `∑ x = 0`, `-∑ s x ∈ L`
  set P : Finset ((R × R) × (Fin m → R)) := (L.image Neg.neg ×ˢ {0}) ×ˢ univ with hP
  set T : Finset (Fin (m + 2) → R) := P.map e.symm.toEmbedding with hT
  have hTmem : ∀ x ∈ T, ∑ l, x l = 0 ∧ ∀ j, shapeForm s j (Fin.removeNth j x) ∈ L := by
    intro x hx
    rw [hT, Finset.mem_map_equiv, Equiv.symm_symm, hP] at hx
    simp only [mem_product, mem_image, mem_singleton, mem_univ, and_true] at hx
    obtain ⟨⟨l, hl, hla⟩, hk⟩ := hx
    have hk' : ∑ l, x l = 0 := hk
    have ha' : ∑ l, s l * x l = -l := hla.symm
    refine ⟨hk', fun j => ?_⟩
    rw [shapeForm_removeNth, hk', ha']
    simpa using hl
  have hTcard : T.card = L.card * Fintype.card R ^ m := by
    rw [hT, card_map, hP, card_product, card_product, card_image_of_injective _ neg_injective,
      card_singleton, card_univ, Fintype.card_fun, Fintype.card_fin, mul_one]
  -- each trivial simplex is removed at some face
  have hcover : T ⊆ univ.biUnion fun j => T.filter fun x => x ∉ E' {j}ᶜ := by
    intro x hx
    obtain ⟨f, hf, hxf⟩ := hfree x
    obtain ⟨j, -, rfl⟩ := mem_image.mp hf
    simp only [mem_biUnion, mem_univ, mem_filter, true_and]
    exact ⟨j, hx, hxf⟩
  -- each removed trivial simplex brings `|R|` removed tuples
  have hface : ∀ j : Fin (m + 2), ((T.filter fun x => x ∉ E' {j}ᶜ).card : ℝ) *
      Fintype.card R ≤ ((edges s L {j}ᶜ) \ E' {j}ᶜ).ncard := by
    intro j
    obtain ⟨-, hdep, -⟩ := hE' {j}ᶜ (mem_image_of_mem _ (mem_univ j))
    have hdepE := dependsOn_edges_compl s L j
    suffices h : (((T.filter fun x => x ∉ E' {j}ᶜ) ×ˢ (univ : Finset R) : Finset _) :
        Set ((Fin (m + 2) → R) × R)).ncard ≤ ((edges s L {j}ᶜ) \ E' {j}ᶜ).ncard by
      rw [Set.ncard_coe_finset, card_product, card_univ] at h
      exact_mod_cast h
    refine Set.ncard_le_ncard_of_injOn (t := edges s L {j}ᶜ \ E' {j}ᶜ)
      (fun p : (Fin (m + 2) → R) × R => Function.update p.1 j p.2) ?_ ?_ (Set.toFinite _)
    · rintro ⟨x, g⟩ hp
      rw [coe_product, Set.mem_prod, mem_coe, mem_filter] at hp
      obtain ⟨⟨hxT, hxE'⟩, -⟩ := hp
      have hagree : ∀ i ∈ ((({j}ᶜ : Finset (Fin (m + 2)))) : Set (Fin (m + 2))),
          Function.update x j g i = x i := by
        intro i hi
        exact Function.update_of_ne (by simpa using hi) _ _
      refine ⟨?_, ?_⟩
      · have hx : x ∈ edges s L {j}ᶜ := mem_edges_compl.mpr ((hTmem x hxT).2 j)
        have := hdepE hagree
        simp only at this
        rw [this]; exact hx
      · have := hdep hagree
        simp only at this
        rw [this]; exact hxE'
    · rintro ⟨x, g⟩ hp ⟨x', g'⟩ hp' hxx
      rw [coe_product, Set.mem_prod, mem_coe, mem_filter] at hp hp'
      have hs := (hTmem x hp.1.1).1
      have hs' := (hTmem x' hp'.1.1).1
      simp only at hxx
      have hg : g = g' := by
        have := congrFun hxx j
        simpa using this
      have hoff : ∀ i, i ≠ j → x i = x' i := by
        intro i hi
        have := congrFun hxx i
        simpa [Function.update_of_ne hi] using this
      have hrest : ∑ i ∈ univ.erase j, x i = ∑ i ∈ univ.erase j, x' i :=
        sum_congr rfl fun i hi => hoff i (ne_of_mem_erase hi)
      have hj : x j = x' j := by
        have h1 := add_sum_erase univ x (mem_univ j)
        have h2 := add_sum_erase univ x' (mem_univ j)
        linear_combination h1 - h2 - hrest + hs - hs'
      have hxeq : x = x' := by
        funext i
        by_cases hi : i = j
        · subst hi; exact hj
        · exact hoff i hi
      rw [hxeq, hg]
  -- assemble
  have hR0 : (0 : ℝ) < Fintype.card R := by exact_mod_cast Fintype.card_pos
  have hsum : (T.card : ℝ) * Fintype.card R ≤
      ((m : ℝ) + 2) * (ε * (Fintype.card R : ℝ) ^ (m + 2)) := by
    calc (T.card : ℝ) * Fintype.card R
        ≤ (∑ j : Fin (m + 2), ((T.filter fun x => x ∉ E' {j}ᶜ).card : ℝ)) * Fintype.card R := by
          gcongr
          exact_mod_cast (card_le_card hcover).trans card_biUnion_le
      _ = ∑ j : Fin (m + 2), ((T.filter fun x => x ∉ E' {j}ᶜ).card : ℝ) * Fintype.card R :=
          sum_mul _ _ _
      _ ≤ ∑ _j : Fin (m + 2), ε * (Fintype.card R : ℝ) ^ (m + 2) := by
          refine sum_le_sum fun j _ => (hface j).trans ?_
          have := (hE' {j}ᶜ (mem_image_of_mem _ (mem_univ j))).2.2
          simpa [Fintype.card_fin] using this
      _ = ((m : ℝ) + 2) * (ε * (Fintype.card R : ℝ) ^ (m + 2)) := by
          rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; ring
  rw [hTcard] at hsum
  push_cast at hsum
  have hpow : (0 : ℝ) < (Fintype.card R : ℝ) ^ (m + 1) := pow_pos hR0 _
  have hL' : (L.card : ℝ) ≤ ((m : ℝ) + 2) * ε * Fintype.card R := by
    have e1 : (L.card : ℝ) * (Fintype.card R : ℝ) ^ m * Fintype.card R =
        L.card * (Fintype.card R : ℝ) ^ (m + 1) := by ring
    have e2 : ((m : ℝ) + 2) * (ε * (Fintype.card R : ℝ) ^ (m + 2)) =
        (((m : ℝ) + 2) * ε * Fintype.card R) * (Fintype.card R : ℝ) ^ (m + 1) := by ring
    rw [e1, e2] at hsum
    exact le_of_mul_le_mul_right hsum hpow
  linarith

/-- **Dense count for shapes in a finite ring** (multidimensional Szemerédi, counting form):
`𝔼_{a,k} ∏_j g(s_j k - a) ≥ c(m, δ)` for `g : R → [0,1]` of mean `≥ δ`. -/
theorem dense_shape_count (m : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ c > 0, ∀ {R : Type u} [CommRing R] [Fintype R] [DecidableEq R] (s : Fin (m + 2) → R),
      IsUnit (s 0 - s 1) → ∀ g : R → ℝ, (∀ x, 0 ≤ g x ∧ g x ≤ 1) → δ ≤ 𝔼 x, g x →
        c ≤ 𝔼 a : R, 𝔼 k : R, ∏ j : Fin (m + 2), g (s j * k - a) := by
  set ε : ℝ := δ / (4 * ((m : ℝ) + 2)) with hεdef
  have hε : 0 < ε := by positivity
  set A0 : ℕ := ack (2 * Fintype.card (Fin (m + 2)) + 10)
    (Fintype.card (Fin (m + 2)) + ⌈1 / ε⌉₊) with hA0def
  have hA0 : (0 : ℝ) < A0 := by exact_mod_cast ack_pos _ _
  refine ⟨(δ / 2) ^ (m + 2) / A0, by positivity, ?_⟩
  intro R _ _ _ s hu g hg hgδ
  classical
  have hR0 : (0 : ℝ) < Fintype.card R := by exact_mod_cast Fintype.card_pos
  set L : Finset R := univ.filter fun r => δ / 2 ≤ g r with hLdef
  -- `L` is dense
  have hLd : δ / 2 * Fintype.card R ≤ L.card := by
    have hsumg : (Fintype.card R : ℝ) * δ ≤ ∑ r, g r := by
      rw [← Fintype.card_mul_expect]; gcongr
    have hsplit := sum_filter_add_sum_filter_not (univ : Finset R) (fun r => δ / 2 ≤ g r) g
    have h1 : ∑ r ∈ univ.filter (fun r => δ / 2 ≤ g r), g r ≤ L.card := by
      rw [hLdef]
      calc ∑ r ∈ univ.filter (fun r => δ / 2 ≤ g r), g r
          ≤ ∑ _r ∈ univ.filter (fun r => δ / 2 ≤ g r), (1 : ℝ) := sum_le_sum fun r _ => (hg r).2
        _ = _ := by simp
    have h2 : ∑ r ∈ univ.filter (fun r => ¬ δ / 2 ≤ g r), g r ≤ Fintype.card R * (δ / 2) := by
      calc ∑ r ∈ univ.filter (fun r => ¬ δ / 2 ≤ g r), g r
          ≤ ∑ _r ∈ univ.filter (fun r => ¬ δ / 2 ≤ g r), δ / 2 :=
            sum_le_sum fun r hr => (not_le.mp (mem_filter.mp hr).2).le
        _ = (univ.filter (fun r => ¬ δ / 2 ≤ g r)).card * (δ / 2) := by
            rw [sum_const, nsmul_eq_mul]
        _ ≤ Fintype.card R * (δ / 2) := by
            gcongr
            exact_mod_cast (card_filter_le _ _).trans (card_univ (α := R)).le
    linarith
  have hL : ((m : ℝ) + 2) * ε * Fintype.card R < L.card := by
    have : ((m : ℝ) + 2) * ε = δ / 4 := by
      rw [hεdef]; field_simp
    rw [this]
    have : δ / 4 * Fintype.card R < δ / 2 * Fintype.card R := by
      have := mul_pos hδ hR0; nlinarith
    linarith
  have hcnt := lt_card_simplices s hu L hε hL
  rw [← hA0def] at hcnt
  -- the simplices as a finset
  set S : Finset (Fin (m + 2) → R) :=
    univ.filter fun x => ∀ j, shapeForm s j (Fin.removeNth j x) ∈ L with hSdef
  have hSset : {x : Fin (m + 2) → R | ∀ e ∈ facets m, x ∈ edges s L e} = (S : Set _) := by
    ext x; simp [hSdef, forall_facets_iff]
  rw [hSset, Set.ncard_coe_finset, Fintype.card_fin] at hcnt
  rw [← expect_prod_shapeForm_eq s hu g]
  have hsum : (S.card : ℝ) * (δ / 2) ^ (m + 2) ≤
      ∑ x : Fin (m + 2) → R, ∏ j : Fin (m + 2), g (shapeForm s j (Fin.removeNth j x)) := by
    calc (S.card : ℝ) * (δ / 2) ^ (m + 2)
        = ∑ _x ∈ S, (δ / 2) ^ (m + 2) := by rw [sum_const, nsmul_eq_mul]
      _ ≤ ∑ x ∈ S, ∏ j : Fin (m + 2), g (shapeForm s j (Fin.removeNth j x)) := by
          refine sum_le_sum fun x hx => ?_
          have hx' := (mem_filter.mp hx).2
          calc (δ / 2) ^ (m + 2) = ∏ _j : Fin (m + 2), δ / 2 := by
                rw [prod_const, card_univ, Fintype.card_fin]
            _ ≤ _ := prod_le_prod₀ (fun _ _ => by positivity)
                  fun j _ => (mem_filter.mp (hx' j)).2
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _)
          fun x _ _ => prod_nonneg fun j _ => (hg _).1
  have hcard : (Fintype.card (Fin (m + 2) → R) : ℝ) = (Fintype.card R : ℝ) ^ (m + 2) := by
    rw [Fintype.card_fun, Fintype.card_fin]; push_cast; ring
  have hexp : (∑ x : Fin (m + 2) → R, ∏ j : Fin (m + 2), g (shapeForm s j (Fin.removeNth j x))) =
      (Fintype.card R : ℝ) ^ (m + 2) *
        𝔼 x : Fin (m + 2) → R, ∏ j : Fin (m + 2), g (shapeForm s j (Fin.removeNth j x)) := by
    rw [← hcard, Fintype.card_mul_expect]
  rw [hexp] at hsum
  have hpow : (0 : ℝ) < (Fintype.card R : ℝ) ^ (m + 2) := pow_pos hR0 _
  have hδ2 : (0 : ℝ) < (δ / 2) ^ (m + 2) := by positivity
  -- `(δ/2)^(m+2)/A0 < (δ/2)^(m+2) S/|R|^(m+2) ≤ 𝔼`
  have key : (δ / 2) ^ (m + 2) / A0 * (Fintype.card R : ℝ) ^ (m + 2) ≤
      S.card * (δ / 2) ^ (m + 2) := by
    have : (Fintype.card R : ℝ) ^ (m + 2) / A0 < S.card := hcnt
    rw [div_lt_iff₀ hA0] at this
    rw [div_mul_eq_mul_div, div_le_iff₀ hA0]
    nlinarith
  have := key.trans hsum
  rw [mul_comm ((Fintype.card R : ℝ) ^ (m + 2))] at this
  exact le_of_mul_le_mul_right this hpow

end Dense

/-! ### The relative version (port of atlas `relative_szemeredi`) -/

section Relative

variable {R : Type u} [CommRing R]

/-- Rescaling each face coordinate by the coefficient of the shape form. -/
def scale {m : ℕ} (s : Fin (m + 2) → R) (j : Fin (m + 2)) (y : Fin (m + 1) → R) :
    Fin (m + 1) → R :=
  fun i => (s j - s (j.succAbove i)) * y i

/-- Rescaling a point of the sub-face omitting the `i`-th coordinate of the face opposite `j`. -/
def subScale {m : ℕ} (s : Fin (m + 2) → R) (j : Fin (m + 2)) (i : Fin (m + 1))
    (z : Fin m → R) : Fin m → R :=
  fun p => (s j - s (j.succAbove (i.succAbove p))) * z p

theorem isUnit_coef {m : ℕ} {s : Fin (m + 2) → R} (hs : ∀ i j, i ≠ j → IsUnit (s i - s j))
    (j : Fin (m + 2)) (i : Fin (m + 1)) : IsUnit (s j - s (j.succAbove i)) :=
  hs _ _ (Fin.succAbove_ne j i).symm

theorem scale_bijective [Finite R] {m : ℕ} {s : Fin (m + 2) → R}
    (hs : ∀ i j, i ≠ j → IsUnit (s i - s j)) (j : Fin (m + 2)) :
    Function.Bijective (scale s j) :=
  Finite.injective_iff_bijective.mp fun _ _ h => funext fun i =>
    (isUnit_coef hs j i).mul_left_cancel (congrFun h i)

theorem subScale_injective {m : ℕ} {s : Fin (m + 2) → R}
    (hs : ∀ i j, i ≠ j → IsUnit (s i - s j)) (j : Fin (m + 2)) (i : Fin (m + 1)) :
    Function.Injective (subScale s j i) :=
  fun _ _ h => funext fun p =>
    (isUnit_coef hs j (i.succAbove p)).mul_left_cancel (congrFun h p)

variable [Fintype R] [DecidableEq R]

theorem face_stat_eq {m : ℕ} {s : Fin (m + 2) → R} (hs : ∀ i j, i ≠ j → IsUnit (s i - s j))
    (f : R → ℝ) (j : Fin (m + 2)) (A A' : Fin (m + 1) → Finset (Fin m → R))
    (hA : ∀ i z, z ∈ A' i ↔ subScale s j i z ∈ A i) :
    (𝔼 y : RelativeSimplexCounting.Face (fun _ : Fin (m + 2) => R) j,
        shapeHypergraph (m := m) s f j y * ∏ i : Fin (m + 1),
          if (fun p => y (i.succAbove p)) ∈ A' i then (1 : ℝ) else 0) =
      𝔼 x : Fin (m + 1) → R,
        f (∑ l, x l) * ∏ i : Fin (m + 1), if (x ∘ i.succAbove) ∈ A i then (1 : ℝ) else 0 := by
  refine Fintype.expect_bijective (scale s j) (scale_bijective hs j) _ _ fun y => ?_
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  simp only [hA]
  rfl

/-- The face cut norm of the shape hypergraph is the arithmetic cut norm. -/
theorem faceCutNorm_shapeHypergraph {m : ℕ} {s : Fin (m + 2) → R}
    (hs : ∀ i j, i ≠ j → IsUnit (s i - s j)) (f : R → ℝ) (j : Fin (m + 2)) :
    RelativeSimplexCounting.faceCutNorm (shapeHypergraph (m := m) s f j) =
      DenseModel.arithCutNorm m f := by
  apply le_antisymm
  · refine (RelativeSimplexCounting.faceCutNorm_le_iff _).mpr fun A' => ?_
    have hrefl := (DenseModel.arithCutNorm_le_iff m f).mp le_rfl
    refine (congrArg abs (face_stat_eq hs f j (fun i => (A' i).image (subScale s j i)) A'
      fun i z => ?_)).le.trans (hrefl _)
    refine ⟨fun hz => Finset.mem_image_of_mem _ hz, fun hz => ?_⟩
    obtain ⟨z', hz', hzz⟩ := Finset.mem_image.mp hz
    rwa [← subScale_injective hs j i hzz]
  · refine (DenseModel.arithCutNorm_le_iff m f).mpr fun A => ?_
    refine (congrArg abs (face_stat_eq hs f j A
      (fun i => Finset.univ.filter fun z => subScale s j i z ∈ A i) fun i z => ?_)).symm.le.trans
      (RelativeSimplexCounting.abs_le_faceCutNorm (X := fun _ : Fin (m + 2) => R) (j := j)
        (shapeHypergraph s f j) _)
    simp

end Relative

theorem zero_ne_one_fin (m : ℕ) : (0 : Fin (m + 2)) ≠ 1 := by
  intro h
  have := congrArg Fin.val h
  simp at this

/-- **Relative multidimensional Szemerédi theorem on a finite commutative ring**
([CFZ15, Thm 2.12]; finite-ring form of [CFZ14, Thm 4.3]). For every `m` and `δ > 0` there are
`c, η > 0` such that for every finite commutative ring `R` and shape `s : Fin (m+2) → R` with unit
pairwise differences, if `ν` satisfies the linear forms condition with error `η` and `0 ≤ f ≤ ν`
has mean `≥ δ`, then `𝔼_{a,k} ∏_j f(s_j k - a) ≥ c`. -/
theorem relative_szemeredi_shape (m : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ c > 0, ∃ η > 0, ∀ {R : Type u} [CommRing R] [Fintype R] [DecidableEq R]
      (s : Fin (m + 2) → R), (∀ i j, i ≠ j → IsUnit (s i - s j)) →
      ∀ ν f : R → ℝ, IsShapePseudorandom s ν η → (∀ x, 0 ≤ f x ∧ f x ≤ ν x) →
        δ ≤ 𝔼 x, f x → c ≤ 𝔼 a : R, 𝔼 k : R, ∏ j : Fin (m + 2), f (s j * k - a) := by
  obtain ⟨c₀, hc₀, hW⟩ := dense_shape_count.{u} m (half_pos hδ)
  obtain ⟨η₁, hη₁, δc, hδc, hC⟩ :=
    RelativeSimplexCounting.relative_simplex_counting m (c₀ / 2) (by positivity)
  set εc : ℝ := min δc (δ / 2) with hεc
  have hεc0 : 0 < εc := lt_min hδc (by positivity)
  obtain ⟨ε', hε', hD⟩ := DenseModel.dense_model_theorem εc hεc0
  set K : ℕ := 2 ^ (m + 1) with hK
  have hK0 : K ≠ 0 := by positivity
  set η : ℝ := min η₁ (ε' ^ K / (2 ^ K : ℝ)) with hη
  have hη0 : 0 < η := lt_min hη₁ (by positivity)
  refine ⟨c₀ / 2, by positivity, η, hη0, ?_⟩
  intro R _ _ _ s hs ν f hν hf hfδ
  have hu : IsUnit (s 0 - s 1) := hs 0 1 (zero_ne_one_fin m)
  have hcutν : DenseModel.arithCutNorm m (ν - 1) ≤ ε' := by
    have h63 := RelativeSimplexCounting.faceCutNorm_sub_one_pow_le hν 0
    have heq : (fun y => shapeHypergraph (m := m) s ν 0 y - 1) =
        shapeHypergraph (m := m) s (ν - 1) 0 := rfl
    rw [heq, faceCutNorm_shapeHypergraph hs] at h63
    refine le_of_pow_le_pow_left₀ hK0 hε'.le (h63.trans ?_)
    calc (2 ^ K : ℝ) * η ≤ 2 ^ K * (ε' ^ K / 2 ^ K) :=
          mul_le_mul_of_nonneg_left (min_le_right _ _) (by positivity)
      _ = ε' ^ K := mul_div_cancel₀ _ (by positivity)
  obtain ⟨g, hg0, hg1, hfg⟩ := hD m ν f (fun x => (hf x).1.trans (hf x).2) (fun x => (hf x).1)
    (fun x => (hf x).2) hcutν
  have hgδ : δ / 2 ≤ 𝔼 x, g x := by
    have h := DenseModel.abs_expect_le_arithCutNorm m (f - g)
    simp only [Pi.sub_apply, Finset.expect_sub_distrib] at h
    have h' := (abs_le.mp (h.trans (hfg.trans (min_le_right _ _)))).2
    linarith
  have hcount := hC (X := fun _ : Fin (m + 2) => R) (shapeHypergraph (m := m) s ν)
    (shapeHypergraph (m := m) s f) (shapeHypergraph (m := m) s g)
    ⟨hν.1, fun e => (hν.2 e).trans (min_le_left _ _)⟩
    (fun j y => hf _) (fun j y => ⟨hg0 _, hg1 _⟩) fun j => by
      have heq : (fun y => shapeHypergraph (m := m) s f j y - shapeHypergraph (m := m) s g j y) =
          shapeHypergraph (m := m) s (f - g) j := rfl
      rw [heq, faceCutNorm_shapeHypergraph hs]
      exact hfg.trans (min_le_left _ _)
  rw [expect_prod_shapeHypergraph_eq s hu, expect_prod_shapeHypergraph_eq s hu] at hcount
  have hWg := hW s hu g (fun x => ⟨hg0 x, hg1 x⟩) hgδ
  have h' := (abs_le.mp hcount).1
  linarith

/-- Non-vacuity: `ν = 1` satisfies the linear forms condition with every error `η ≥ 0`. -/
theorem isShapePseudorandom_one {R : Type u} [CommRing R] [Fintype R] {m : ℕ}
    (s : Fin (m + 2) → R) {η : ℝ} (hη : 0 ≤ η) : IsShapePseudorandom s (fun _ => (1 : ℝ)) η := by
  refine ⟨fun _ _ => zero_le_one, fun e => ?_⟩
  have : ∀ x : (∀ i : Fin (m + 2), Bool → R), (∏ j : Fin (m + 2), ∏ ω : Fin (m + 1) → Bool,
      if e j ω then shapeHypergraph (m := m) s (fun _ => (1 : ℝ)) j
        (fun i => x (j.succAbove i) (ω i)) else 1) = 1 := by
    intro x
    refine Finset.prod_eq_one fun j _ => Finset.prod_eq_one fun ω _ => ?_
    split_ifs <;> rfl
  simpa [this, Fintype.expect_const] using hη

end R8B
end H10NumberFields

#print axioms H10NumberFields.R8B.dense_shape_count
#print axioms H10NumberFields.R8B.relative_szemeredi_shape
