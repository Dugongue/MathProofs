import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Sum
import Mathlib.Tactic.Choose
import Mathlib.Tactic.ByContra

/-!
# Finite diagrams in a compact semantics

A point can include both a structure and a valuation. Different finite
diagrams may be realized at unrelated points, with no transition maps.
-/

namespace DiagramCompactness

universe u v w d

variable {M : Type u} {F : Type v} {I : Type w}

def Models (sat : M → F → Prop) (m : M) (T : Set F) : Prop :=
  ∀ a ∈ T, sat m a

def Compact (sat : M → F → Prop) : Prop :=
  ∀ T : Set F, (∀ S : Set F, S ⊆ T → S.Finite → ∃ m, Models sat m S) →
    ∃ m, Models sat m T

variable {sat : M → F → Prop}

/-- Any finite part of a directed union is already present at a single stage. -/
theorem finite_stage [Nonempty I] (T : I → Set F)
    (merge : ∀ i j, ∃ k, T i ⊆ T k ∧ T j ⊆ T k)
    (S : Set F) (fin : S.Finite) (sub : S ⊆ ⋃ i, T i) :
    ∃ i, S ⊆ T i := by
  classical
  induction S, fin using Set.Finite.induction_on with
  | empty => exact ⟨Classical.arbitrary I, Set.empty_subset _⟩
  | @insert a s _ _ ih =>
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (sub (Set.mem_insert a s))
    obtain ⟨j, hj⟩ := ih (fun _ h => sub (Set.mem_insert_of_mem a h))
    obtain ⟨k, hik, hjk⟩ := merge i j
    exact ⟨k, Set.insert_subset (hik hi) (hj.trans hjk)⟩

theorem directed_model [Nonempty I] (hc : Compact sat) (T : I → Set F)
    (merge : ∀ i j, ∃ k, T i ⊆ T k ∧ T j ⊆ T k)
    (localModel : ∀ i, ∃ m, Models sat m (T i)) :
    ∃ m, ∀ i, Models sat m (T i) := by
  have h : ∃ m, Models sat m (⋃ i, T i) := by
    apply hc
    intro S sub fin
    obtain ⟨i, hi⟩ := finite_stage T merge S fin sub
    obtain ⟨m, hm⟩ := localModel i
    exact ⟨m, fun a ha => hm a (hi ha)⟩
  obtain ⟨m, hm⟩ := h
  exact ⟨m, fun i a ha => hm a (Set.mem_iUnion.mpr ⟨i, ha⟩)⟩

/-- A single point realizes the entire induced diagram. The formula for
each ordered pair encodes both separation and the correct truth value
of the relation. The base theory need not be finite. -/
theorem induced_diagram (hc : Compact sat) (B : Set F)
    (D : M → Type d) (name : ∀ m, I → D m)
    (R : I → I → Prop) (E : ∀ m, D m → D m → Prop)
    (code : I → I → F)
    (decode : ∀ m i j, sat m (code i j) ↔
      ((i ≠ j → name m i ≠ name m j) ∧ (R i j ↔ E m (name m i) (name m j))))
    (charts : ∀ s : Finset I, ∃ m, Models sat m B ∧
      Set.InjOn (name m) (↑s : Set I) ∧
      ∀ i ∈ s, ∀ j ∈ s, R i j ↔ E m (name m i) (name m j)) :
    ∃ m, Models sat m B ∧ Function.Injective (name m) ∧ (Infinite I → Infinite (D m)) ∧
      ∀ i j, R i j ↔ E m (name m i) (name m j) := by
  classical
  let T : Finset I → Set F := fun s =>
    B ∪ {a | ∃ i ∈ s, ∃ j ∈ s, code i j = a}
  have monoT : Monotone T := by
    intro s t h a ha
    rcases ha with hb | ⟨i, hi, j, hj, rfl⟩
    · exact Or.inl hb
    · exact Or.inr ⟨i, h hi, j, h hj, rfl⟩
  have allStages : ∃ m, ∀ s, Models sat m (T s) := by
    apply directed_model hc T
    · intro s t
      exact ⟨s ∪ t, monoT Finset.subset_union_left, monoT Finset.subset_union_right⟩
    · intro s
      obtain ⟨m, hb, inj, rel⟩ := charts s
      refine ⟨m, ?_⟩
      intro a ha
      rcases ha with h | ⟨i, hi, j, hj, rfl⟩
      · exact hb a h
      · exact (decode m i j).mpr ⟨fun ne eq => ne (inj hi hj eq), rel i hi j hj⟩
  obtain ⟨m, hm⟩ := allStages
  have pair := fun (i j : I) => (decode m i j).mp
    (hm {i, j} (code i j) (Or.inr ⟨i, by simp, j, by simp, rfl⟩))
  have hinj : Function.Injective (name m) :=
    fun i j eq => Classical.byContradiction fun ne => (pair i j).1 ne eq
  exact ⟨m, fun a ha => hm ∅ a (Or.inl ha), hinj,
    fun _ => Infinite.of_injective (name m) hinj,
    fun i j => (pair i j).2⟩

end DiagramCompactness


namespace DiagramCompactness

variable {M F Q A : Type*} {sat : M → F → Prop}

structure BooleanSyntax (sat : M → F → Prop) where
  neg : F → F
  conj : F → F → F
  top : F
  neg_ok : ∀ m f, sat m (neg f) ↔ ¬ sat m f
  conj_ok : ∀ m f g, sat m (conj f g) ↔ sat m f ∧ sat m g
  top_ok : ∀ m, sat m top

variable (b : BooleanSyntax sat)

include b in
theorem finite_constraints (hc : Compact sat) {I : Type*} (C : I → F)
    (goal : F) (h : ∀ m, (∀ i, sat m (C i)) → sat m goal) :
    ∃ s : Finset I, ∀ m, (∀ i ∈ s, sat m (C i)) → sat m goal := by
  classical
  by_contra! bad
  let T := fun s : Finset I => insert (b.neg goal) (C '' (s : Set I))
  have monoT : Monotone T := fun _ _ h => Set.insert_subset_insert (Set.image_mono h)
  have allT : ∃ m, ∀ s, Models sat m (T s) := by
    apply directed_model hc T
    · exact fun s t => ⟨s ∪ t, monoT Finset.subset_union_left, monoT Finset.subset_union_right⟩
    · intro s
      obtain ⟨m, hm, hn⟩ := bad s
      refine ⟨m, fun f hf => ?_⟩
      rcases hf with rfl | ⟨i, hi, rfl⟩
      · exact (b.neg_ok _ _).mpr hn
      · exact hm i hi
  obtain ⟨m, hm⟩ := allT
  exact (b.neg_ok m goal).mp (hm ∅ _ (Or.inl rfl))
    (h m fun i => hm {i} _ (Or.inr ⟨i, by simp, rfl⟩))

include b in
theorem pack {I : Type*} (C : I → F) (s : Finset I) :
    ∃ f, ∀ m, sat m f ↔ ∀ i ∈ s, sat m (C i) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨b.top, fun m => by simp [b.top_ok]⟩
  | @insert i s _ ih =>
    obtain ⟨f,hf⟩ := ih
    exact ⟨b.conj (C i) f, fun m => by simp [b.conj_ok, hf]⟩

/- The selected finite panel works simultaneously for every observation record.
Each realized panel has one common answer on its entire fiber. -/
include b in
theorem finite_panel (hc : Compact sat) (read : Q → F) (good : A → F)
    (h : ∀ x, ∃ a, ∀ y, (∀ q, sat x (read q) ↔ sat y (read q)) → sat y (good a)) :
    ∃ s : Finset Q, ∃ r : Finset A, ∀ x, ∃ a ∈ r, ∀ y,
      (∀ q ∈ s, sat x (read q) ↔ sat y (read q)) → sat y (good a) := by
  classical
  have branch : ∀ x, ∃ s : Finset Q, ∃ f : F, ∃ a : A,
      (∀ y, sat y f ↔ ∀ q ∈ s, (sat x (read q) ↔ sat y (read q))) ∧
      ∀ y, sat y f → sat y (good a) := by
    intro x
    obtain ⟨a,ha⟩ := h x
    let C := fun q => if sat x (read q) then read q else b.neg (read q)
    have eq : ∀ y q, sat y (C q) ↔ (sat x (read q) ↔ sat y (read q)) := by
      intro y q
      by_cases e : sat x (read q) <;> simp [C, e, b.neg_ok]
    obtain ⟨s,hs⟩ := finite_constraints b hc C (good a)
      (fun y hy => ha y fun q => (eq y q).mp (hy q))
    obtain ⟨f,hf⟩ := pack b C s
    exact ⟨s, f, a, fun y => by simp only [hf, eq], fun y hy => hs y ((hf y).mp hy)⟩
  choose s f a spec works using branch
  obtain ⟨t, ht⟩ := finite_constraints b hc (fun x => b.neg (f x)) (b.neg b.top)
    (fun y hy => False.elim ((b.neg_ok _ _).mp (hy y)
      ((spec y y).mpr fun _ _ => Iff.rfl)))
  refine ⟨t.biUnion s, t.image a, fun x => ?_⟩
  have hit : ∃ z ∈ t, sat x (f z) := by
    by_contra! hn
    exact (b.neg_ok _ _).mp (ht x fun z hz => (b.neg_ok _ _).mpr (hn z hz)) (b.top_ok x)
  obtain ⟨z,hz,hf⟩ := hit
  exact ⟨a z, Finset.mem_image.mpr ⟨z,hz,rfl⟩, fun y e => works z y ((spec z y).mpr fun q hq =>
    ((spec z x).mp hf q hq).trans (e q (Finset.mem_biUnion.mpr ⟨z,hz,hq⟩)))⟩

include b in
/-- Simultaneous finite reduction of axioms, observations and answers. -/
theorem finite_theory_panel (hc : Compact sat) (T : Set F) (read : Q → F) (good : A → F)
    (h : ∀ x, Models sat x T → ∃ a, ∀ y, Models sat y T →
      (∀ q, sat x (read q) ↔ sat y (read q)) → sat y (good a)) :
    ∃ B : Finset T, ∃ s : Finset Q, ∃ r : Finset A,
      ∀ x, (∀ i ∈ B, sat x i.val) → ∃ a ∈ r, ∀ y, (∀ i ∈ B, sat y i.val) →
        (∀ q ∈ s, sat x (read q) ↔ sat y (read q)) → sat y (good a) := by
  classical
  let ask : T ⊕ Q → F := Sum.elim Subtype.val read
  let out : T ⊕ A → F := Sum.elim (fun i => b.neg i.val) good
  have total : ∀ x, ∃ a, ∀ y, (∀ q, sat x (ask q) ↔ sat y (ask q)) → sat y (out a) := by
    intro x
    by_cases hx : Models sat x T
    · obtain ⟨a,ha⟩ := h x hx
      exact ⟨.inr a, fun y e => ha y
        (fun i hi => (e (.inl ⟨i,hi⟩)).mp (hx i hi)) (fun q => e (.inr q))⟩
    · unfold Models at hx
      push Not at hx
      obtain ⟨i,hi,hn⟩ := hx
      exact ⟨.inl ⟨i,hi⟩, fun y e => (b.neg_ok y i).mpr
        (fun hy => hn ((e (.inl ⟨i,hi⟩)).mpr hy))⟩
  obtain ⟨s,r,rule⟩ := finite_panel b hc ask out total
  refine ⟨s.toLeft ∪ r.toLeft, s.toRight, r.toRight, fun x hx => ?_⟩
  obtain ⟨a,ha,valid⟩ := rule x
  cases a with
  | inl i =>
    exact False.elim ((b.neg_ok x i.val).mp (valid x fun _ _ => Iff.rfl)
      (hx i (Finset.mem_union_right _ (Finset.mem_toLeft.mpr ha))))
  | inr a =>
    refine ⟨a, Finset.mem_toRight.mpr ha, fun y hy e => valid y ?_⟩
    rintro (i | q) hi
    · have mem := Finset.mem_union_left r.toLeft (Finset.mem_toLeft.mpr hi)
      exact iff_of_true (hx i mem) (hy i mem)
    · exact e q (Finset.mem_toRight.mpr hi)

/-- Even the special case where each question asks an axiom and each answer
reports one failed axiom characterizes compactness. -/
theorem compact_iff_finite_refutation :
    Compact sat ↔ ∀ T : Set F, (∀ x, ∃ i : T, ¬ sat x i.val) →
      ∃ r : Finset T, ∀ x, ∃ i ∈ r, ¬ sat x i.val := by
  classical
  constructor
  · intro hc T h
    by_contra! bad
    have allT : ∃ m, ∀ s : Finset T, Models sat m (Subtype.val '' (s : Set T)) := by
      apply directed_model hc
      · exact fun s t => ⟨s ∪ t, Set.image_mono (show (s : Set T) ⊆ ↑(s ∪ t : Finset T) from
          fun _ hi => Finset.mem_union_left _ hi), Set.image_mono
          (show (t : Set T) ⊆ ↑(s ∪ t : Finset T) from fun _ hi => Finset.mem_union_right _ hi)⟩
      · intro s
        obtain ⟨m, hm⟩ := bad s
        refine ⟨m, ?_⟩
        rintro _ ⟨i, hi, rfl⟩
        exact hm i hi
    obtain ⟨m, hm⟩ := allT
    obtain ⟨i, hi⟩ := h m
    exact hi (hm {i} _ ⟨i, by simp, rfl⟩)
  · intro refute T h
    by_contra! bad
    have misses : ∀ x, ∃ i : T, ¬ sat x i.val := by
      intro x
      by_contra! allx
      exact bad x fun f hf => allx ⟨f,hf⟩
    obtain ⟨r, hr⟩ := refute T misses
    obtain ⟨x,hx⟩ := h (Subtype.val '' (r : Set T))
      (by rintro _ ⟨i,_,rfl⟩; exact i.property) (r.finite_toSet.image _)
    obtain ⟨i,hi,hn⟩ := hr x
    exact hn (hx _ ⟨i,hi,rfl⟩)

include b in
/-- The panel property restricted to questions and answers indexed by one
subtheory already implies compactness. No expressibility of conjunctions
of infinitely many questions is assumed. -/
theorem compact_iff_panels :
    Compact sat ↔ ∀ (T : Set F) (read good : T → F),
      (∀ x, ∃ a, ∀ y, (∀ q, sat x (read q) ↔ sat y (read q)) → sat y (good a)) →
      ∃ s : Finset T, ∃ r : Finset T, ∀ x, ∃ a ∈ r, ∀ y,
        (∀ q ∈ s, sat x (read q) ↔ sat y (read q)) → sat y (good a) := by
  constructor
  · exact fun hc _ => finite_panel b hc
  intro panels
  apply compact_iff_finite_refutation.mpr
  intro T misses
  have localRule : ∀ x, ∃ a : T, ∀ y, (∀ q : T, sat x q.val ↔ sat y q.val) →
      sat y (b.neg a.val) := by
    intro x
    obtain ⟨a, ha⟩ := misses x
    exact ⟨a, fun y e => (b.neg_ok _ _).mpr fun hy => ha ((e a).mpr hy)⟩
  obtain ⟨_,r,h⟩ := panels T Subtype.val (fun a => b.neg a.val) localRule
  refine ⟨r, fun x => ?_⟩
  obtain ⟨a,ha,ok⟩ := h x
  exact ⟨a,ha,(b.neg_ok _ _).mp (ok x fun _ _ => Iff.rfl)⟩

end DiagramCompactness
