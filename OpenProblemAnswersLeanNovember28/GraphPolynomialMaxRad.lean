import Mathlib

/-!
# Distinct positive exponents in a graph polynomial

The regular case answers Jan Kynčl's conjecture at https://mathoverflow.net/a/337289.
-/

open scoped BigOperators

namespace GraphPolynomialMaxRad

variable {V R : Type*} [LinearOrder V] [CommRing R] [Nontrivial R]

private def sortedPair (v w : V) : V × V := if v < w then (v, w) else (w, v)

private noncomputable def edgeFactor (p : V × V) : MvPolynomial V R :=
  MvPolynomial.X p.1 - MvPolynomial.X p.2

private noncomputable def edgesOn (G : SimpleGraph V) (s : Finset V) : Finset (V × V) := by
  classical
  exact (s.product s).filter (fun p => p.1 < p.2 ∧ G.Adj p.1 p.2)

private theorem mem_edgesOn (G : SimpleGraph V) (s : Finset V) (p : V × V) :
    p ∈ edgesOn G s ↔ p.1 ∈ s ∧ p.2 ∈ s ∧ p.1 < p.2 ∧ G.Adj p.1 p.2 := by
  classical
  simp [edgesOn, and_assoc]

private noncomputable def polynomialOn (G : SimpleGraph V) (s : Finset V) : MvPolynomial V R :=
  ∏ p ∈ edgesOn G s, edgeFactor p

/-- The product of the differences of the endpoint variables, ordered by the labels. -/
noncomputable def graphPolynomial [Fintype V] (G : SimpleGraph V) : MvPolynomial V R :=
  polynomialOn G Finset.univ

/-- The number of distinct positive exponents in a monomial. -/
noncomputable def exponentRad [Fintype V] (d : V →₀ ℕ) : ℕ :=
  ((Finset.univ.image (fun v => d v)).erase 0).card

private noncomputable def neighborsOn (G : SimpleGraph V) (s : Finset V) (v : V) : Finset V := by
  classical
  exact s.filter (G.Adj v)

omit [LinearOrder V] in
private theorem mem_neighborsOn (G : SimpleGraph V) (s : Finset V) (v w : V) :
    w ∈ neighborsOn G s v ↔ w ∈ s ∧ G.Adj v w := by
  classical
  simp [neighborsOn]

/-- The number of neighbors of `v` that belong to `s`. -/
noncomputable def degreeOn (G : SimpleGraph V) (s : Finset V) (v : V) : ℕ :=
  (neighborsOn G s v).card

omit [LinearOrder V] in
theorem degreeOn_univ [Fintype V] (G : SimpleGraph V) (v : V) :
    degreeOn G Finset.univ v = Nat.card (G.neighborSet v) := by
  classical
  rw [Nat.card_eq_fintype_card, G.card_neighborSet_eq_degree,
    ← SimpleGraph.card_neighborFinset_eq_degree, G.neighborFinset_eq_filter]
  rfl

omit [LinearOrder V] in
private theorem degreeOn_mono (G : SimpleGraph V) {s t : Finset V} (hst : s ⊆ t) (v : V) :
    degreeOn G s v ≤ degreeOn G t v := by
  unfold degreeOn
  apply Finset.card_le_card
  intro w h
  rw [mem_neighborsOn] at h ⊢
  exact ⟨hst h.1, h.2⟩

private theorem degreeOn_erase (G : SimpleGraph V) (s : Finset V) (v w : V) :
    degreeOn G s w ≤ degreeOn G (s.erase v) w + 1 := by
  classical
  have he : neighborsOn G (s.erase v) w = (neighborsOn G s w).erase v := by
    ext u
    simp only [mem_neighborsOn, Finset.mem_erase]
    tauto
  unfold degreeOn
  rw [he]
  by_cases h : v ∈ neighborsOn G s w
  · exact (Finset.card_erase_add_one h).ge
  · rw [Finset.erase_eq_of_notMem h]
    exact Nat.le_succ _

private theorem sortedPair_left_inv {v w : V} (h : w ≠ v) :
    (if (sortedPair v w).1 = v then (sortedPair v w).2 else (sortedPair v w).1) = w := by
  by_cases hlt : v < w <;> simp [sortedPair, hlt, h]

private theorem sortedPair_injOn (G : SimpleGraph V) (s : Finset V) (v : V) :
    Set.InjOn (sortedPair v) (neighborsOn G s v) := by
  intro a ha b hb h
  have ha' : a ≠ v := ((mem_neighborsOn G s v a).mp ha).2.ne.symm
  have hb' : b ≠ v := ((mem_neighborsOn G s v b).mp hb).2.ne.symm
  have hc := congrArg (fun p : V × V => if p.1 = v then p.2 else p.1) h
  simpa only [sortedPair_left_inv ha', sortedPair_left_inv hb'] using hc

private theorem edge_partition (G : SimpleGraph V) (s : Finset V) {v : V} (hv : v ∈ s) :
    edgesOn G s = (neighborsOn G s v).image (sortedPair v) ∪ edgesOn G (s.erase v) := by
  classical
  ext p
  rcases p with ⟨a, b⟩
  simp only [mem_edgesOn, Finset.mem_union, Finset.mem_image, mem_neighborsOn, Finset.mem_erase]
  constructor
  · rintro ⟨ha, hb, hab, hadj⟩
    by_cases hva : a = v
    · subst a
      exact Or.inl ⟨b, ⟨hb, hadj⟩, by simp [sortedPair, hab]⟩
    by_cases hvb : b = v
    · subst b
      exact Or.inl ⟨a, ⟨ha, hadj.symm⟩, by simp [sortedPair, not_lt_of_gt hab]⟩
    exact Or.inr ⟨⟨hva, ha⟩, ⟨hvb, hb⟩, hab, hadj⟩
  · rintro (⟨w, ⟨hw, hadj⟩, h⟩ | ⟨⟨_, ha⟩, ⟨_, hb⟩, hlt, hadj⟩)
    · have ha := congrArg Prod.fst h
      have hb := congrArg Prod.snd h
      by_cases hlt : v < w
      · simp [sortedPair, hlt] at ha hb
        subst a
        subst b
        exact ⟨hv, hw, hlt, hadj⟩
      · have hlt' : w < v := lt_of_le_of_ne (le_of_not_gt hlt) hadj.ne.symm
        simp [sortedPair, hlt] at ha hb
        subst a
        subst b
        exact ⟨hw, hv, hlt', hadj.symm⟩
    · exact ⟨ha, hb, hlt, hadj⟩

private theorem edge_partition_disjoint (G : SimpleGraph V) (s : Finset V) (v : V) :
    Disjoint ((neighborsOn G s v).image (sortedPair v)) (edgesOn G (s.erase v)) := by
  classical
  rw [Finset.disjoint_left]
  intro p hp he
  obtain ⟨w, _, rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨h₁, h₂, _, _⟩ := (mem_edgesOn _ _ _).mp he
  by_cases h : v < w
  · simp [sortedPair, h] at h₁
  · simp [sortedPair, h] at h₂

omit [Nontrivial R] in
private theorem polynomial_erase (G : SimpleGraph V) (s : Finset V) {v : V} (hv : v ∈ s) :
    polynomialOn G s =
      (∏ w ∈ neighborsOn G s v, (edgeFactor (sortedPair v w) : MvPolynomial V R)) *
        polynomialOn G (s.erase v) := by
  classical
  unfold polynomialOn
  rw [edge_partition G s hv, Finset.prod_union (edge_partition_disjoint G s v),
    Finset.prod_image (sortedPair_injOn G s v)]

private theorem degreeOf_edgeFactor (v a b : V) :
    (edgeFactor (a, b) : MvPolynomial V R).degreeOf v ≤
      (if v = a then 1 else 0) + (if v = b then 1 else 0) := by
  classical
  unfold edgeFactor
  rw [sub_eq_add_neg]
  refine (MvPolynomial.degreeOf_add_le v _ _).trans ?_
  simp only [MvPolynomial.degreeOf_neg, MvPolynomial.degreeOf_X]
  omega

private theorem degreeOf_polynomial_outside (G : SimpleGraph V) (s : Finset V) {v : V}
    (hv : v ∉ s) : (polynomialOn G s : MvPolynomial V R).degreeOf v = 0 := by
  classical
  unfold polynomialOn
  apply Nat.eq_zero_of_le_zero
  refine (MvPolynomial.degreeOf_prod_le v _ _).trans ?_
  apply Finset.sum_nonpos
  intro p hp
  rcases p with ⟨a, b⟩
  obtain ⟨ha, hb, _, _⟩ := (mem_edgesOn G s _).mp hp
  have hva : v ≠ a := fun h => hv (h ▸ ha)
  have hvb : v ≠ b := fun h => hv (h ▸ hb)
  simpa [hva, hvb] using degreeOf_edgeFactor (R := R) v a b

private theorem degreeOf_incident {v : V} (t : Finset V) (hv : v ∉ t) :
    (∏ w ∈ t, (edgeFactor (sortedPair v w) : MvPolynomial V R)).degreeOf v ≤ t.card := by
  classical
  refine (MvPolynomial.degreeOf_prod_le v _ _).trans ?_
  calc
    _ ≤ ∑ w ∈ t, (1 : ℕ) := by
      apply Finset.sum_le_sum
      intro w hw
      have hne : v ≠ w := fun h => hv (h ▸ hw)
      by_cases h : v < w
      · simpa [sortedPair, h, hne] using degreeOf_edgeFactor (R := R) v v w
      · simpa [sortedPair, h, hne] using degreeOf_edgeFactor (R := R) v w v
    _ = t.card := by simp

private theorem degreeOf_polynomial_le (G : SimpleGraph V) (s : Finset V) (v : V) :
    (polynomialOn G s : MvPolynomial V R).degreeOf v ≤ degreeOn G s v := by
  classical
  by_cases hv : v ∈ s
  · rw [polynomial_erase G s hv]
    refine (MvPolynomial.degreeOf_mul_le v _ _).trans ?_
    rw [degreeOf_polynomial_outside G (s.erase v) (Finset.notMem_erase _ _), add_zero]
    exact degreeOf_incident _ (fun h => G.irrefl ((mem_neighborsOn G s v v).mp h).2)
  · simp [degreeOf_polynomial_outside G s hv]

omit [Nontrivial R] in
private theorem pivot_coeff_one {v w : V} (hw : w ≠ v) (t : ℕ) (e : V →₀ ℕ)
    (he : e v = 0) (q : MvPolynomial V R) (hq : q.degreeOf v ≤ t) :
    MvPolynomial.coeff (e + Finsupp.single v (t + 1))
        ((MvPolynomial.X v - MvPolynomial.X w) * q) =
      MvPolynomial.coeff (e + Finsupp.single v t) q := by
  classical
  let d := e + Finsupp.single v (t + 1)
  have hd : d v = t + 1 := by simp [d, he]
  have hmain : d - Finsupp.single v 1 = e + Finsupp.single v t := by
    ext u
    by_cases hu : u = v
    · subst u
      simp [hd, Finsupp.tsub_apply, he]
    · simp [d, Finsupp.tsub_apply, hu]
  have hzero : MvPolynomial.coeff (d - Finsupp.single w 1) q = 0 := by
    apply MvPolynomial.notMem_support_iff.mp
    apply MvPolynomial.notMem_support_of_degreeOf_lt v
    simp only [Finsupp.tsub_apply, Finsupp.single_apply, hw, if_false, tsub_zero, hd]
    exact Nat.lt_succ_of_le hq
  change MvPolynomial.coeff d _ = _
  rw [sub_mul, MvPolynomial.coeff_sub, MvPolynomial.coeff_X_mul', MvPolynomial.coeff_X_mul',
    hmain, hzero]
  simp [Finsupp.mem_support_iff, hd]

private theorem pivot_coeff {v : V} (s : Finset V) (hv : v ∉ s) (p : MvPolynomial V R)
    (hp : p.degreeOf v = 0) (e : V →₀ ℕ) (he : e v = 0)
    (hc : MvPolynomial.coeff e p = 1 ∨ MvPolynomial.coeff e p = -1) :
    let c := MvPolynomial.coeff (e + Finsupp.single v s.card)
      ((∏ w ∈ s, edgeFactor (sortedPair v w)) * p)
    c = 1 ∨ c = -1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hc
  | @insert w t hw ih =>
    have hev : v ≠ w := fun h => hv (h ▸ Finset.mem_insert_self w t)
    have hvt : v ∉ t := fun h => hv (Finset.mem_insert_of_mem h)
    have ht := ih hvt
    let q := (∏ w ∈ t, edgeFactor (sortedPair v w)) * p
    have hq : q.degreeOf v ≤ t.card := by
      unfold q
      refine (MvPolynomial.degreeOf_mul_le v _ _).trans ?_
      rw [hp, add_zero]
      exact degreeOf_incident t hvt
    have hz := pivot_coeff_one (R := R) hev.symm t.card e he q hq
    dsimp
    rw [Finset.card_insert_of_notMem hw, Finset.prod_insert hw, mul_assoc]
    let a := MvPolynomial.coeff (e + Finsupp.single v (t.card + 1)) (edgeFactor (sortedPair v w) * q)
    change a = 1 ∨ a = -1
    by_cases h : v < w
    · have ha : a = MvPolynomial.coeff (e + Finsupp.single v t.card) q := by
        simpa only [a, sortedPair, if_pos h, edgeFactor, Prod.fst, Prod.snd] using hz
      rw [ha]
      exact ht
    · have hneg : edgeFactor (R := R) (sortedPair v w) = -(MvPolynomial.X v - MvPolynomial.X w) := by
        simp [sortedPair, h, edgeFactor]
      have ha : a = - MvPolynomial.coeff (e + Finsupp.single v t.card) q := by
        dsimp only [a]
        rw [hneg, neg_mul, MvPolynomial.coeff_neg, hz]
      rw [ha]
      rcases ht with ht | ht
      · exact Or.inr (congrArg Neg.neg ht)
      · exact Or.inl (by simpa using congrArg Neg.neg ht)

private theorem greedy_monomial (G : SimpleGraph V) (s : Finset V) :
    ∃ e : V →₀ ℕ,
      (MvPolynomial.coeff e (polynomialOn G s : MvPolynomial V R) = 1 ∨
        MvPolynomial.coeff e (polynomialOn G s : MvPolynomial V R) = -1) ∧
      ∀ k : ℕ, 0 < k → (∃ t : Finset V, t ⊆ s ∧ t.Nonempty ∧
        ∀ w ∈ t, k ≤ degreeOn G t w) → ∃ w : V, e w = k := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    by_cases hs : s.Nonempty
    · obtain ⟨v, hv, hvmin⟩ := Finset.exists_min_image s (degreeOn G s) hs
      have hlt : s.erase v ⊂ s := Finset.erase_ssubset hv
      obtain ⟨e, hcoeff, hlevels⟩ := ih (s.erase v) hlt
      have hp : (polynomialOn G (s.erase v) : MvPolynomial V R).degreeOf v = 0 :=
        degreeOf_polynomial_outside G _ (Finset.notMem_erase _ _)
      have henonzero : MvPolynomial.coeff e (polynomialOn G (s.erase v) : MvPolynomial V R) ≠ 0 := by
        rcases hcoeff with hc | hc <;> rw [hc] <;> simp
      have hev : e v = 0 := by
        have h := MvPolynomial.le_degreeOf_of_mem_support v
          (MvPolynomial.mem_support_iff.mpr henonzero)
        exact Nat.eq_zero_of_le_zero (hp ▸ h)
      refine ⟨e + Finsupp.single v (degreeOn G s v), ?_, ?_⟩
      · rw [polynomial_erase G s hv]
        exact pivot_coeff _ (fun h => G.irrefl ((mem_neighborsOn G s v v).mp h).2) _ hp e hev hcoeff
      · intro k hk ⟨t, hts, ht, htk⟩
        have lift : (∃ w : V, e w = k) → ∃ w : V,
            (e + Finsupp.single v (degreeOn G s v)) w = k := by
          rintro ⟨w, hw⟩
          have hwv : w ≠ v := by
            intro h
            subst w
            exact (Nat.ne_of_gt hk) (hw.symm.trans hev)
          exact ⟨w, by simp [Finsupp.add_apply, Ne.symm hwv, hw]⟩
        by_cases hvt : v ∈ t
        · have hkd : k ≤ degreeOn G s v := (htk v hvt).trans (degreeOn_mono G hts v)
          rcases eq_or_lt_of_le hkd with hEq | hLt
          · exact ⟨v, by simp [Finsupp.add_apply, hev, hEq]⟩
          · apply lift (hlevels k hk ?_)
            refine ⟨s.erase v, fun _ h => h, ?_, ?_⟩
            · have hd : 0 < degreeOn G s v := hk.trans hLt
              obtain ⟨w, hw⟩ := Finset.card_pos.mp hd
              obtain ⟨hws, hadj⟩ := (mem_neighborsOn G s v w).mp hw
              exact ⟨w, Finset.mem_erase.mpr ⟨hadj.ne.symm, hws⟩⟩
            · intro w hw
              have hmin := hvmin w (Finset.mem_erase.mp hw).2
              have he := degreeOn_erase G s v w
              omega
        · apply lift (hlevels k hk ⟨t, ?_, ht, htk⟩)
          intro w hw
          refine Finset.mem_erase.mpr ⟨?_, hts hw⟩
          exact fun h => hvt (h ▸ hw)
    · have hemp : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp hs
      subst s
      refine ⟨0, Or.inl (by simp [polynomialOn, edgesOn, MvPolynomial.coeff_one]), ?_⟩
      rintro k hk ⟨t, hts, ⟨v, hv⟩, _⟩
      exact (Finset.notMem_empty v (hts hv)).elim

omit [LinearOrder V] in
private theorem rad_ge_of_levels [Fintype V] (e : V →₀ ℕ) (d : ℕ)
    (h : ∀ k, 0 < k → k ≤ d → ∃ v : V, e v = k) : d ≤ exponentRad e := by
  classical
  have hsub : Finset.Icc 1 d ⊆ (Finset.univ.image (fun v => e v)).erase 0 := by
    intro k hk
    obtain ⟨h₁, h₂⟩ := Finset.mem_Icc.mp hk
    obtain ⟨v, hv⟩ := h k h₁ h₂
    exact Finset.mem_erase.mpr ⟨Nat.ne_of_gt h₁, Finset.mem_image.mpr ⟨v, Finset.mem_univ _, hv⟩⟩
  simpa [exponentRad] using Finset.card_le_card hsub

omit [LinearOrder V] in
private theorem rad_le_of_bound [Fintype V] (e : V →₀ ℕ) (d : ℕ) (h : ∀ v, e v ≤ d) :
    exponentRad e ≤ d := by
  classical
  have hsub : (Finset.univ.image (fun v => e v)).erase 0 ⊆ Finset.Icc 1 d := by
    intro k hk
    obtain ⟨hk0, hi⟩ := Finset.mem_erase.mp hk
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_Icc.mpr ⟨Nat.pos_of_ne_zero hk0, h v⟩
  simpa [exponentRad] using Finset.card_le_card hsub

/-- Every supported monomial has at most `d` distinct positive exponents if every degree is at
most `d`. -/
theorem rad_le_maxDegree [Fintype V] (G : SimpleGraph V) (d : ℕ)
    (h : ∀ v, degreeOn G Finset.univ v ≤ d) (e : V →₀ ℕ)
    (he : MvPolynomial.coeff e (graphPolynomial G : MvPolynomial V R) ≠ 0) :
    exponentRad e ≤ d := by
  apply rad_le_of_bound e d
  intro v
  exact (MvPolynomial.le_degreeOf_of_mem_support v (MvPolynomial.mem_support_iff.mpr he)).trans
    ((degreeOf_polynomial_le (R := R) G Finset.univ v).trans (h v))

/-- One monomial with coefficient `1` or `-1` has at least as many distinct positive exponents
as the minimum degree of every nonempty induced subgraph. -/
theorem exists_rad_ge_degeneracy [Fintype V] (G : SimpleGraph V) :
    ∃ e : V →₀ ℕ,
      (MvPolynomial.coeff e (graphPolynomial G : MvPolynomial V R) = 1 ∨
        MvPolynomial.coeff e (graphPolynomial G : MvPolynomial V R) = -1) ∧
      ∀ t : Finset V, t.Nonempty → ∀ d : ℕ, (∀ v ∈ t, d ≤ degreeOn G t v) →
        d ≤ exponentRad e := by
  obtain ⟨e, hc, hl⟩ := greedy_monomial (R := R) G Finset.univ
  refine ⟨e, hc, ?_⟩
  intro t ht d hd
  exact rad_ge_of_levels e d (fun k hk hkd =>
    hl k hk ⟨t, Finset.subset_univ t, ht, fun v hv => hkd.trans (hd v hv)⟩)

/-- For a nonempty regular graph of degree `d`, the maximum radius of a supported monomial
of its graph polynomial is `d`. -/
theorem regular_maxRad [Fintype V] [Nonempty V] (G : SimpleGraph V) (d : ℕ)
    (hd : ∀ v, degreeOn G Finset.univ v = d) :
    ∃ e : V →₀ ℕ, MvPolynomial.coeff e (graphPolynomial G : MvPolynomial V R) ≠ 0 ∧
      exponentRad e = d ∧ ∀ f : V →₀ ℕ,
        MvPolynomial.coeff f (graphPolynomial G : MvPolynomial V R) ≠ 0 → exponentRad f ≤ d := by
  obtain ⟨e, hc, hl⟩ := exists_rad_ge_degeneracy (R := R) G
  have he : MvPolynomial.coeff e (graphPolynomial G : MvPolynomial V R) ≠ 0 := by
    rcases hc with hc | hc <;> rw [hc] <;> simp
  have hu := rad_le_maxDegree (R := R) G d (fun v => (hd v).le)
  exact ⟨e, he, (hu e he).antisymm
    (hl Finset.univ Finset.univ_nonempty d (fun v _ => (hd v).ge)), hu⟩

end GraphPolynomialMaxRad
