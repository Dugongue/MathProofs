import Mathproof.TensorGeometry.NetworkBlocks

/-!
# When a triangle block sum fills its smallest site in every block

For a block with edge dimensions a, b, c the three binary cuts give
ab, bc and ca. Summing the cheapest cut separately for each block
can beat every fixed cut. We prove this sum is an upper bound for
arbitrary linear diagonal extraction over every field, using a cover
of the tensor support.

The sum is attained by coordinate maps precisely when each block has
one edge large enough to encode the joint label of the other two.
The large edge may vary from block to block. The necessity claim is
specific to coordinate maps.
-/

namespace TensorGeometry.Cover

open Finset TensorGeometry.Blocks

def cheap (a b c : ℕ) := min (a*b) (min (b*c) (c*a))

def long (a b c : ℕ) : Prop := a*b ≤ c ∨ b*c ≤ a ∨ c*a ≤ b

/-- An induced diagonal specified by the three edge labels of each
selected entry of a single block. -/
def Pack (a b c m : ℕ) : Prop :=
  ∃ (x : Fin m → Fin a) (y : Fin m → Fin b) (z : Fin m → Fin c),
    ∀ i j k, x i = x k → y i = y j → z j = z k → i = j ∧ j = k

abbrev Labels {I : Type} (m : I → ℕ) := Σ i, Fin (m i)

section
variable {a b c m : ℕ}

lemma Pack.rotate (h : Pack a b c m) : Pack b c a m := by
  obtain ⟨x,y,z,H⟩ := h
  refine ⟨y,z,x,?_⟩
  intro i j k hy hz hx
  obtain ⟨rfl,rfl⟩ := H k i j hx.symm hy.symm hz
  exact ⟨rfl,rfl⟩

lemma Pack.plane (h : Pack a b c m) : m ≤ a*b ∧ (m = a*b → m ≤ c) := by
  obtain ⟨x,y,z,H⟩ := h
  let p (i : Fin m) := (x i,y i)
  have hi : Function.Injective p := by
    intro i j he
    exact (H i j j (congrArg Prod.fst he) (congrArg Prod.snd he) rfl).1
  refine ⟨by simpa using Fintype.card_le_of_injective p hi, ?_⟩
  intro hm
  have hb : Function.Bijective p :=
    (Fintype.bijective_iff_injective_and_card p).mpr ⟨hi, by simp [hm]⟩
  have hz : Function.Injective z := by
    intro j k h
    obtain ⟨i,he⟩ := hb.2 (x k,y j)
    exact (H i j k (congrArg Prod.fst he) (congrArg Prod.snd he) h).2
  simpa using Fintype.card_le_of_injective z hz

lemma Pack.bound (h : Pack a b c m) : m ≤ cheap a b c :=
  le_min h.plane.1 (le_min h.rotate.plane.1 h.rotate.rotate.plane.1)

lemma encode (hab : m ≤ a*b) (hc : m ≤ c) : Pack a b c m := by
  obtain ⟨p⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin m) ≤ Fintype.card (Fin a × Fin b) by simpa)
  refine ⟨fun i => (p i).1,fun i => (p i).2,Fin.castLE hc,?_⟩
  intro i j k hx hy hz
  have he : j = k := Fin.ext (congrArg (@Fin.val c) hz)
  subst k
  exact ⟨p.injective (Prod.ext hx hy),rfl⟩

lemma full : Pack a b c (cheap a b c) ↔ long a b c := by
  have ha : cheap a b c ≤ a*b := min_le_left _ _
  have hb : cheap a b c ≤ b*c := (min_le_right _ _).trans (min_le_left _ _)
  have hc : cheap a b c ≤ c*a := (min_le_right _ _).trans (min_le_right _ _)
  constructor
  · intro h
    have h₁ := h.plane.2
    have h₂ := h.rotate.plane.2
    have h₃ := h.rotate.rotate.plane.2
    unfold long
    unfold cheap at *
    omega
  · rintro (h|h|h)
    · exact encode ha (ha.trans h)
    · exact (encode hb (hb.trans h)).rotate.rotate
    · exact (encode hc (hc.trans h)).rotate

end

section

variable {I : Type} [Fintype I] {a b c : I → ℕ} {K : Type} [Field K]

private lemma count (a b : I → ℕ) (p : I → Prop) [DecidablePred p] :
    (univ.filter (fun x : Site a b => p x.1)).card =
      ∑ i, if p i then a i*b i else 0 := by
  rw [card_eq_sum_ones, sum_filter, Fintype.sum_sigma]
  apply sum_congr rfl
  intro i _
  by_cases h : p i <;> simp [h]

theorem upper {U : Type} [Fintype U] [DecidableEq U] (h : Extract K a b c U) :
    Fintype.card U ≤ ∑ i, cheap (a i) (b i) (c i) := by
  classical
  obtain ⟨f,g,k,he⟩ := h
  let p (i : I) := a i*b i ≤ min (b i*c i) (c i*a i)
  let q (i : I) := b i*c i ≤ c i*a i
  let P := univ.filter fun x : Site a b => p x.1
  let Q := univ.filter fun x : Site b c => ¬ p x.1 ∧ q x.1
  let R := univ.filter fun x : Site c a => ¬ p x.1 ∧ ¬ q x.1
  have cover (t : Term a b c) : A t ∈ P ∨ B t ∈ Q ∨ C t ∈ R := by
    by_cases h1 : p t.1 <;> by_cases h2 : q t.1 <;> simp [P,Q,R,A,B,C,h1,h2]
  refine (TripartiteFilter.support_cover A B C P Q R cover f g k he).trans_eq ?_
  unfold P Q R
  rw [count a b p,count b c (fun i => ¬ p i ∧ q i),count c a (fun i => ¬ p i ∧ ¬ q i),
    ← sum_add_distrib, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  dsimp [p,q,cheap]
  split_ifs <;> omega

omit [Fintype I] in
private lemma unique {s t : Term a b c} (ha : A s = A t) (hb : B s = B t) : s = t := by
  rcases s with ⟨i,x,y,z⟩
  rcases t with ⟨j,u,v,w⟩
  have hij : i = j := congrArg Sigma.fst ha
  subst j
  simp [A, B] at ha hb
  simp [ha.1, ha.2, hb.2]

private lemma realize {U : Type} [DecidableEq U] (pick : U → Term a b c)
    (good : ∀ i j k t, A t = A (pick i) → B t = B (pick j) → C t = C (pick k) →
      i = j ∧ j = k) : Extract K a b c U := by
  classical
  let f (x : Site a b) (i : U) : K := if x = A (pick i) then 1 else 0
  let g (x : Site b c) (i : U) : K := if x = B (pick i) then 1 else 0
  let h (x : Site c a) (i : U) : K := if x = C (pick i) then 1 else 0
  refine ⟨f,g,h,?_⟩
  intro i j k
  have zero (t : Term a b c) (hn : ¬ (i = j ∧ j = k ∧ t = pick i)) :
      f (A t) i * (g (B t) j * h (C t) k) = 0 := by
    by_cases ha : A t = A (pick i)
    · by_cases hb : B t = B (pick j)
      · by_cases hc : C t = C (pick k)
        · obtain ⟨rfl,rfl⟩ := good i j k t ha hb hc
          exact False.elim (hn ⟨rfl,rfl,unique ha hb⟩)
        · simp [h,hc]
      · simp [g,hb]
    · simp [f,ha]
  by_cases he : i = j ∧ j = k
  · obtain ⟨rfl,rfl⟩ := he
    rw [sum_eq_single (pick i)]
    · simp [f,g,h]
    · exact fun t _ ht => zero t (fun hh => ht hh.2.2)
    · simp
  · rw [if_neg he]
    exact (sum_eq_zero fun t _ => zero t (fun hh => he ⟨hh.1,hh.2.1⟩)).symm


theorem linear [DecidableEq I] {m : I → ℕ} (h : ∀ i, Pack (a i) (b i) (c i) (m i)) :
    Extract K a b c (Labels m) := by
  choose x y z good using h
  let pick (i : Labels m) : Term a b c :=
    ⟨i.1,x i.1 i.2,y i.1 i.2,z i.1 i.2⟩
  refine realize pick ?_
  rintro ⟨i,u⟩ ⟨j,v⟩ ⟨k,w⟩ ⟨l,r,s,t⟩ ha hb hc
  have hi : l = i := congrArg Sigma.fst ha
  have hj : l = j := congrArg Sigma.fst hb
  have hk : l = k := congrArg Sigma.fst hc
  subst i j k
  simp [A,B,C,pick] at ha hb hc
  obtain ⟨rfl,rfl⟩ := good l u v w (ha.1.symm.trans hc.2)
    (ha.2.symm.trans hb.1) (hb.2.symm.trans hc.1)
  exact ⟨rfl,rfl⟩

end

theorem optimal {I : Type} [Fintype I] [DecidableEq I] (K : Type) [Field K]
    (a b c : I → ℕ) :
    (∀ (U : Type) [Fintype U] [DecidableEq U],
      TensorGeometry.Blocks.Extract K a b c U →
      Fintype.card U ≤ ∑ i, cheap (a i) (b i) (c i)) ∧
    (∀ m : I → ℕ, (∀ i, Pack (a i) (b i) (c i) (m i)) →
      TensorGeometry.Blocks.Extract K a b c (Labels m)) ∧
    ((∃ m : I → ℕ, (∀ i, Pack (a i) (b i) (c i) (m i)) ∧
      (∑ i, m i) = ∑ i, cheap (a i) (b i) (c i)) ↔
      ∀ i, long (a i) (b i) (c i)) := by
  refine ⟨fun _ _ _ h => upper h,fun _ h => linear h,?_⟩
  constructor
  · rintro ⟨m,h,he⟩ i
    have hi := (sum_eq_sum_iff_of_le (s := univ) (fun j _ => (h j).bound)).mp he i (mem_univ _)
    exact full.mp (hi ▸ h i)
  · intro h
    exact ⟨_,fun i => full.mpr (h i),rfl⟩

end TensorGeometry.Cover
