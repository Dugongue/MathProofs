import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Set.Lattice

/-! Attach a path v--aᵥ--bᵥ with fresh private vertices at each v.
M records core edges. I and O index selected inner and outer edges. -/
namespace PendantExchange
open Relation
variable {V : Type*} {H M N : Set (Set V)} {I O P : Set V}

def cover (M : Set (Set V)) : Set V := ⋃₀ M

def Matching (H M : Set (Set V)) : Prop :=
  M ⊆ H ∧ M.Pairwise Disjoint

def Fits (H M : Set (Set V)) (I O : Set V) : Prop :=
  Matching H M ∧ Disjoint I (cover M) ∧ Disjoint I O

/-- Maximality by single-edge additions. -/
def Maximal (H M : Set (Set V)) (I O : Set V) : Prop :=
  Fits H M I O ∧
  (∀ e ∈ H, Fits H (insert e M) I O → e ∈ M) ∧
  (∀ v, Fits H M (insert v I) O → v ∈ I) ∧
  (∀ v, Fits H M I (insert v O) → v ∈ O)

def Free (H : Set (Set V)) (S : Set V) : Prop := ∀ e ∈ H, ¬ e ⊆ S

def Valid (H M : Set (Set V)) (O : Set V) : Prop :=
  Matching H M ∧ cover M ⊆ O ∧ Free H (O \ cover M)

def Change (M N : Set (Set V)) (e f : Set V) : Prop :=
  e ∈ M ∧ f ∈ N ∧ e ≠ f ∧ M \ {e} = N \ {f}

def Clutter (H : Set (Set V)) : Prop :=
  (∀ e ∈ H, e.Nonempty) ∧ ∀ e ∈ H, ∀ f ∈ H, e ⊆ f → e = f

abbrev State (V : Type*) := Set (Set V) × Set V

/-- Each branch contributes one edge, so an exchange either flips
a branch or replaces a core edge with all branches fixed. -/
def Exchange (H : Set (Set V)) (s t : State V) : Prop :=
  Valid H s.1 s.2 ∧ Valid H t.1 t.2 ∧
  ((s.1 = t.1 ∧ ∃ v, v ∉ s.2 ∧ t.2 = insert v s.2) ∨
   (s.1 = t.1 ∧ ∃ v, v ∉ t.2 ∧ s.2 = insert v t.2) ∨
   (s.2 = t.2 ∧ ∃ e f, Change s.1 t.1 e f))

def Step (H : Set (Set V)) (M N : Set (Set V)) : Prop :=
  Matching H M ∧ Matching H N ∧ ∃ e f, Change M N e f ∧ ¬ Disjoint e f

theorem normal_form (hne : ∀ e ∈ H, e.Nonempty) :
    Maximal H M I O ↔ I = Oᶜ ∧ Valid H M O := by
  constructor
  · rintro ⟨⟨m, d, i⟩, core, _, outer⟩
    have eq : I = Oᶜ := by
      ext v
      exact ⟨fun hv => Set.disjoint_left.mp i hv, fun hv => Classical.byContradiction
        fun hn => hv (outer v ⟨m, d, Set.disjoint_insert_right.mpr ⟨hn, i⟩⟩)⟩
    refine ⟨eq, m, fun v hv => Classical.byContradiction fun hn =>
      Set.disjoint_left.mp d (show v ∈ I from eq.symm ▸ (show v ∈ Oᶜ from hn)) hv, ?_⟩
    intro e he sub
    have add : Matching H (insert e M) := by
      refine ⟨Set.insert_subset he m.1, Set.pairwise_insert_of_symm.mpr ⟨m.2, ?_⟩⟩
      intro f hf _
      exact Set.disjoint_left.mpr fun v hv hf' => (sub hv).2 ⟨f, hf, hf'⟩
    have dis : Disjoint I (cover (insert e M)) := by
      apply Set.disjoint_left.mpr
      rintro v hv ⟨f, hf, vf⟩
      rcases Set.mem_insert_iff.mp hf with rfl | hf
      · exact Set.disjoint_left.mp i hv (sub vf).1
      · exact Set.disjoint_left.mp d hv ⟨f, hf, vf⟩
    obtain ⟨v, hv⟩ := hne e he
    exact (sub hv).2 ⟨e, core e he ⟨add, dis, i⟩, hv⟩
  · rintro ⟨rfl, m, sub, free⟩
    refine ⟨⟨m, Set.disjoint_left.mpr fun _ h k => h (sub k),
      Set.disjoint_left.mpr fun _ h k => h k⟩, ?_, ?_, ?_⟩
    · rintro e he ⟨a, d, _⟩
      by_contra hn
      apply free e he
      intro v hv
      refine ⟨Classical.byContradiction fun h => Set.disjoint_left.mp d
        (show v ∈ Oᶜ from h) ⟨e, Set.mem_insert e M, hv⟩, ?_⟩
      rintro ⟨f, hf, vf⟩
      exact Set.disjoint_left.mp (a.2 (Set.mem_insert e M) (Set.mem_insert_of_mem e hf)
        (fun eq => hn (eq.symm ▸ hf))) hv vf
    · exact fun v a => Set.disjoint_left.mp a.2.2 (Set.mem_insert v _)
    · exact fun v a => Classical.byContradiction fun hn =>
        Set.disjoint_left.mp a.2.2 (show v ∈ Oᶜ from hn) (Set.mem_insert v _)

variable {e f : Set V}

lemma overlap (a : Valid H M O) (b : Valid H N O) (c : Change M N e f) :
    ¬ Disjoint e f := by
  intro d
  apply b.2.2 e (a.1.1 c.1)
  intro v hv
  refine ⟨a.2.1 ⟨e, c.1, hv⟩, ?_⟩
  rintro ⟨g, hg, vg⟩
  by_cases eq : g = f
  · exact Set.disjoint_left.mp d hv (eq ▸ vg)
  have k : g ∈ M \ {e} := c.2.2.2.symm ▸ (show g ∈ N \ {f} from ⟨hg, eq⟩)
  exact Set.disjoint_left.mp (a.1.2 c.1 k.1 (Ne.symm (show g ≠ e from k.2))) hv vg

lemma common (h : Clutter H) (a : Matching H M) (b : Matching H N)
    (c : Change M N e f) (d : ¬ Disjoint e f) :
    Valid H M (cover M ∪ cover N) := by
  refine ⟨a, Set.subset_union_left, ?_⟩
  intro g hg sub
  have gf : g ⊆ f := by
    intro v hv
    obtain ⟨l | ⟨k, hk, vk⟩, out⟩ := sub hv
    · exact (out l).elim
    by_cases eq : k = f
    · exact eq ▸ vk
    have km : k ∈ M \ {e} := c.2.2.2.symm ▸ (show k ∈ N \ {f} from ⟨hk, eq⟩)
    exact (out ⟨k, km.1, vk⟩).elim
  have eq := h.2 g hg f (b.1 c.2.1) gf
  subst g
  exact d (Set.disjoint_left.mpr fun _ he hf => (sub hf).2 ⟨e, c.1, he⟩)

/-- Exact test for a common branch choice, even for nonuniform families
with nested edges. The smallest possible choice is the union of covers. -/
theorem common_iff (a : Matching H M) (b : Matching H N) :
    (∃ O, Valid H M O ∧ Valid H N O) ↔
    Free H (cover N \ cover M) ∧ Free H (cover M \ cover N) := by
  constructor
  · rintro ⟨O, u, v⟩
    exact ⟨fun e he s => u.2.2 e he fun x hx => ⟨v.2.1 (s hx).1, (s hx).2⟩,
      fun e he s => v.2.2 e he fun x hx => ⟨u.2.1 (s hx).1, (s hx).2⟩⟩
  · rintro ⟨p, q⟩
    refine ⟨cover M ∪ cover N, ⟨a, Set.subset_union_left, ?_⟩,
      ⟨b, Set.subset_union_right, ?_⟩⟩
    · exact fun e he s => p e he fun x hx =>
        ⟨(s hx).1.resolve_left (s hx).2, (s hx).2⟩
    · exact fun e he s => q e he fun x hx =>
        ⟨(s hx).1.resolve_right (s hx).2, (s hx).2⟩

lemma fiber [Finite V] (a : Valid H M O) :
    ReflTransGen (Exchange H) (M, O) (M, cover M) ∧
    ReflTransGen (Exchange H) (M, cover M) (M, O) := by
  suffices aux : ∀ S : Set V, S ⊆ O \ cover M →
      ReflTransGen (Exchange H) (M, S ∪ cover M) (M, cover M) ∧
      ReflTransGen (Exchange H) (M, cover M) (M, S ∪ cover M) by
    simpa only [Set.sdiff_union_of_subset a.2.1] using aux _ (Set.Subset.refl _)
  have ok : ∀ S : Set V, S ⊆ O \ cover M → Valid H M (S ∪ cover M) := by
    intro S sub
    refine ⟨a.1, Set.subset_union_right, fun e he k => a.2.2 e he ?_⟩
    intro x hx
    obtain ⟨l | r, out⟩ := k hx
    · exact sub l
    · exact (out r).elim
  intro S
  induction S, S.toFinite using Set.Finite.induction_on with
  | empty => simp only [Set.empty_union] ; exact fun _ => ⟨.refl, .refl⟩
  | @insert v S hn _ ih =>
    intro sub
    have small := (Set.insert_subset_iff.mp sub).2
    have nv : v ∉ S ∪ cover M :=
      fun k => k.elim hn (Set.insert_subset_iff.mp sub).1.2
    have eq : insert v S ∪ cover M = insert v (S ∪ cover M) := by
      ext x
      simp only [Set.mem_union, Set.mem_insert_iff, or_assoc]
    exact ⟨(ReflTransGen.single ⟨ok _ sub, ok _ small,
      Or.inr (Or.inl ⟨rfl, v, nv, eq⟩)⟩).trans (ih small).1,
      (ih small).2.tail ⟨ok _ small, ok _ sub, Or.inl ⟨rfl, v, nv, eq⟩⟩⟩

/-- A core swap is allowed when neither set of newly exposed vertices
contains an entire edge. This also applies to nested hyperedges. -/
def Allowed (H M N : Set (Set V)) : Prop :=
  Matching H M ∧ Matching H N ∧ (∃ e f, Change M N e f) ∧
  Free H (cover N \ cover M) ∧ Free H (cover M \ cover N)

lemma project {s t : State V} (p : ReflTransGen (Exchange H) s t) :
    ReflTransGen (Allowed H) s.1 t.1 := by
  induction p with
  | refl => exact .refl
  | @tail x y _ move ih =>
    obtain ⟨a, b, ⟨eq, _⟩ | ⟨eq, _⟩ | ⟨eq, e, f, c⟩⟩ := move
    · exact eq ▸ ih
    · exact eq ▸ ih
    · exact ih.tail ⟨a.1, b.1, ⟨e, f, c⟩, (common_iff a.1 b.1).mp ⟨_, a, eq.symm ▸ b⟩⟩

lemma liftPath [Finite V] (p : ReflTransGen (Allowed H) M N) :
    ReflTransGen (Exchange H) (M, cover M) (N, cover N) := by
  induction p with
  | refl => exact .refl
  | @tail X Y _ move ih =>
    obtain ⟨a, b, ⟨e, f, c⟩, free⟩ := move
    obtain ⟨S, u, v⟩ := (common_iff a b).mpr free
    have edge : Exchange H (X, S) (Y, S) :=
      ⟨u, v, Or.inr (Or.inr ⟨rfl, e, f, c⟩)⟩
    exact ((ih.trans (fiber u).2).tail edge).trans (fiber v).1

theorem general_components [Finite V] (a : Valid H M O) (b : Valid H N P) :
    ReflTransGen (Exchange H) (M, O) (N, P) ↔ ReflTransGen (Allowed H) M N := by
  exact ⟨fun p => project p, fun p =>
    ((fiber a).1.trans (liftPath p)).trans (fiber b).2⟩

theorem allowed_iff_slide (h : Clutter H) : Allowed H M N ↔ Step H M N := by
  constructor
  · rintro ⟨a, b, ⟨e, f, c⟩, free⟩
    obtain ⟨_, u, v⟩ := (common_iff a b).mpr free
    exact ⟨a, b, e, f, c, overlap u v c⟩
  · rintro ⟨a, b, e, f, c, d⟩
    have r : Change N M f e := ⟨c.2.1, c.1, c.2.2.1.symm, c.2.2.2.symm⟩
    refine ⟨a, b, ⟨e, f, c⟩, (common_iff a b).mp ⟨_, common h a b c d, ?_⟩⟩
    rw [Set.union_comm]
    exact common h b a r (fun k => d k.symm)

/-- Every core matching has a canonical maximal extension. -/
theorem canonical (h : Clutter H) (a : Matching H M) :
    Maximal H M (cover M)ᶜ (cover M) := by
  refine (normal_form h.1).mpr ⟨rfl, a, Set.Subset.refl _, ?_⟩
  intro e he sub
  obtain ⟨v, hv⟩ := h.1 e he
  exact (sub hv).2 (sub hv).1

/-- Projection induces a bijection of connected components. -/
theorem components [Finite V] (h : Clutter H) (a : Valid H M O) (b : Valid H N P) :
    ReflTransGen (Exchange H) (M, O) (N, P) ↔ ReflTransGen (Step H) M N := by
  have eq : Allowed H = Step H := by
    funext X Y
    exact propext (allowed_iff_slide h)
  rw [general_components a b, eq]

end PendantExchange
