import Mathproof.TensorGeometry.ExtremalBoolean

/-!
# Tag-dependent Boolean tests

Each party holds a finite tag and a binary word. The three tags may
jointly select different polynomial tests for different triples. Only
the total degree budget is fixed. Pricing a tag independently at each
site costs one factor of the tag alphabet size in the final bound.
-/

namespace TagFilter

open Finset BooleanFilter

variable {A I J U : Type} [Fintype A] [Fintype I] [Fintype J] [Fintype U]

omit [Fintype I] in
private theorem merge [DecidableEq I] (s : J → Finset I) (x : I → ZMod 2) :
    mono (univ.biUnion s) x = ∏ j, mono (s j) x := by
  apply (show ∀ a b : ZMod 2, (a ≠ 0 ↔ b ≠ 0) → a = b by decide)
  simp only [mono, prod_ne_zero_iff, mem_biUnion, mem_univ, true_and]
  constructor
  · exact fun h j _ i hi => h i ⟨j, hi⟩
  · rintro h i ⟨j, hj⟩
    exact h j trivial i hj

private def price [DecidableEq I] (x : A × Finset I) : ℕ := 2 ^ x.2ᶜ.card

private theorem total [DecidableEq I] :
    (∑ x : A × Finset I, price x) ≤ Fintype.card A * 3 ^ Fintype.card I := by
  have e : (∑ s : Finset I, 2 ^ sᶜ.card) = (3 : ℕ) ^ Fintype.card I := by
    simpa using (Fintype.prod_add (fun _ : I => (1 : ℕ)) (fun _ => 2)).symm
  rw [Fintype.sum_prod_type]
  simp only [price, e, sum_const, card_univ, smul_eq_mul, le_refl]

/-- Every triple of tags e selects its own family of Boolean monomials.
If all tests together have total degree at most the word length, and their
joint acceptance relation is equality, the binary matching bound loses at
most the size of the tag alphabet. The number of tests may differ from the
number of bits. -/
theorem tagged_bound {T : A × A × A → J → Type} [∀ e j, Fintype (T e j)]
    (P Q R : ∀ e j, T e j → Finset I)
    (budget : A × A × A → J → ℕ)
    (spent : ∀ e, (∑ j, budget e j) ≤ Fintype.card I)
    (cost : ∀ e j t, (P e j t).card + ((Q e j t).card + (R e j t).card) ≤ budget e j)
    (a b c : U → A) (x y z : U → I → ZMod 2)
    (diag : ∀ u v w, let e := (a u, b v, c w)
      (∀ j, (∑ t : T e j, mono (P e j t) (x u) *
        (mono (Q e j t) (y v) * mono (R e j t) (z w))) ≠ 0) ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤
      (Fintype.card A * 3 ^ Fintype.card I) ^ 3 := by
  classical
  let G (P : ∀ e j, T e j → Finset I) (e : A × A × A) (t : ∀ j, T e j) :=
    univ.biUnion fun j => P e j (t j)
  let F (a : U → A) (x : U → I → ZMod 2) (s : A × Finset I) (u : U) :=
    if a u = s.1 then mono s.2 (x u) else 0
  refine SupportPrices.weight_bound
    (fun t : Σ e, ∀ j, T e j => (t.1.1, G P t.1 t.2))
    (fun t => (t.1.2.1, G Q t.1 t.2)) (fun t => (t.1.2.2, G R t.1 t.2))
    (F a x) (F b y) (F c z) ?_ price price price total total total ?_
  · intro u v w
    rw [Fintype.sum_sigma, Fintype.sum_eq_single (a u, b v, c w)]
    · let e := (a u, b v, c w)
      simp only [F, G, if_true, merge, ← Finset.prod_mul_distrib]
      rw [← Fintype.prod_sum (fun j (t : T e j) => mono (P e j t) (x u) *
        (mono (Q e j t) (y v) * mono (R e j t) (z w)))]
      by_cases he : u = v ∧ v = w
      · rw [if_pos he]
        have nz : ∀ v : ZMod 2, v ≠ 0 → v = 1 := by decide
        exact (nz _ (prod_ne_zero_iff.mpr fun j _ => (diag u v w).mpr he j)).symm
      · rw [if_neg he]
        apply Eq.symm
        by_contra hn
        exact he ((diag u v w).mp fun j => prod_ne_zero_iff.mp hn j (mem_univ j))
    · rintro ⟨l, m, n⟩ hn
      refine Finset.sum_eq_zero fun t _ => ?_
      by_cases hl : a u = l
      · by_cases hm : b v = m
        · have hne : c w ≠ n := fun he => hn (Prod.ext hl.symm (Prod.ext hm.symm he.symm))
          simp [F, hne]
        · simp [F, hm]
      · simp [F, hl]
  · rintro ⟨e, t⟩
    have card (P : ∀ e j, T e j → Finset I) :
        (G P e t).card ≤ ∑ j, (P e j (t j)).card := Finset.card_biUnion_le
    have all : (G P e t).card + ((G Q e t).card + (G R e t).card) ≤ Fintype.card I := by
      refine (Nat.add_le_add (card P) (Nat.add_le_add (card Q) (card R))).trans ?_
      rw [← sum_add_distrib, ← sum_add_distrib]
      exact (sum_le_sum fun j _ => cost e j (t j)).trans (spent e)
    simp only [price, ← pow_add]
    change (2 ^ 2) ^ Fintype.card I ≤ _
    rw [← pow_mul]
    refine Nat.pow_le_pow_right (by decide) ?_
    have hP := card_add_card_compl (G P e t)
    have hQ := card_add_card_compl (G Q e t)
    have hR := card_add_card_compl (G R e t)
    omega

end TagFilter

#print axioms TagFilter.tagged_bound
