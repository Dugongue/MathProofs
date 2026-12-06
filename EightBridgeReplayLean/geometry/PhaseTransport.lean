import WitnessBase

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces
variable {I : Type*} [DecidableEq I]

def odd (x : Vertex I) : Prop := x.card % 2 = 1
def phase (R : Vertex I → Prop) (x : Vertex I) : Prop := R x ↔ odd x
def step (x y : Vertex I) : Prop := ∃ i : I, y = x ∆ {i}
def cutEdge (R : Vertex I → Prop) (a s x y : Vertex I) : Prop :=
  OnFace a s x ∧ OnFace a s y ∧ step x y ∧ (R x ↔ ¬ R y)
def phaseEdge (G : Vertex I → Prop) (a s x y : Vertex I) : Prop :=
  OnFace a s x ∧ OnFace a s y ∧ step x y ∧ G x ∧ G y

theorem xor_parity (x y : Vertex I) :
    (x ∆ y).card % 2 = (x.card + y.card) % 2 := by
  have hx : (x ∩ y).card ≤ x.card := Finset.card_le_card Finset.inter_subset_left
  have hy : (x ∩ y).card ≤ y.card := Finset.card_le_card Finset.inter_subset_right
  have dis : Disjoint (x \ y) (y \ x) := Finset.disjoint_left.mpr fun _ h₁ h₂ =>
    (Finset.mem_sdiff.mp h₁).2 (Finset.mem_sdiff.mp h₂).1
  rw [Finset.symmDiff_def, Finset.card_union_of_disjoint dis,
    Finset.card_sdiff, Finset.card_sdiff, Finset.inter_comm y x]
  omega

theorem odd_flip (x : Vertex I) (i : I) : odd (x ∆ {i}) ↔ ¬ odd x := by
  have h := xor_parity x (x ∆ {i})
  rw [symmDiff_symmDiff_cancel_left, Finset.card_singleton] at h
  unfold odd
  omega

theorem odd_of_dist_two {x y : Vertex I} (h : (x ∆ y).card = 2) :
    odd x ↔ odd y := by
  have hp := xor_parity x y
  rw [h] at hp
  unfold odd
  omega

theorem phase_not (R : Vertex I → Prop) (x : Vertex I) :
    phase (fun z => ¬ R z) x ↔ ¬ phase R x := by
  unfold phase
  tauto

theorem same_phase_step {R : Vertex I → Prop} {x y : Vertex I} (h : step x y) :
    (phase R x ↔ phase R y) ↔ (R x ↔ ¬ R y) := by
  obtain ⟨i,rfl⟩ := h
  simp only [phase, odd_flip]
  tauto

theorem cutEdge_not (R : Vertex I → Prop) (a s x y : Vertex I) :
    cutEdge (fun z => ¬ R z) a s x y ↔ cutEdge R a s x y := by
  unfold cutEdge
  tauto

theorem phaseEdge_cut {R : Vertex I → Prop} {a s x y : Vertex I}
    (e : phaseEdge (phase R) a s x y) : cutEdge R a s x y :=
  ⟨e.1, e.2.1, e.2.2.1, (same_phase_step e.2.2.1).mp (iff_of_true e.2.2.2.1 e.2.2.2.2)⟩

theorem phase_trace_cuts {R : Vertex I → Prop} {a s x y : Vertex I}
    (p : ReflTransGen (phaseEdge (phase R) a s) x y) :
    ReflTransGen (cutEdge R a s) x y :=
  ReflTransGen.mono (fun _ _ => phaseEdge_cut) _ _ p

theorem cutEdge_phase {R : Vertex I → Prop} {a s x y : Vertex I}
    (e : cutEdge R a s x y) (hx : phase R x) :
    phaseEdge (phase R) a s x y :=
  ⟨e.1,e.2.1,e.2.2.1,hx,((same_phase_step e.2.2.1).mpr e.2.2.2).mp hx⟩

theorem cut_trace_phase {R : Vertex I → Prop} {a s x y : Vertex I}
    (p : ReflTransGen (cutEdge R a s) x y) (hx : phase R x) :
    phase R y ∧ ReflTransGen (phaseEdge (phase R) a s) x y := by
  induction p with
  | refl => exact ⟨hx, .refl⟩
  | tail _ e ih =>
    have pe := cutEdge_phase e ih.1
    exact ⟨pe.2.2.2.2, ih.2.tail pe⟩

theorem flip_flip_same (x : Vertex I) (i : I) : (x ∆ {i}) ∆ {i} = x :=
  symmDiff_symmDiff_cancel_right {i} x

theorem flip_flip_diff (x : Vertex I) {i j : I} (h : i ≠ j) :
    x ∆ ((x ∆ {i}) ∆ {j}) = ({i, j} : Vertex I) := by
  rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left]
  ext v
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

theorem cut_pair_neighbor_or_equal {R : Vertex I → Prop} {a s x y z : Vertex I}
    (p : cutEdge R a s x y) (q : cutEdge R a s y z) (hx : R x) :
    x = z ∨ Neighbor (Slice R a s) x z := by
  have hy : ¬ R y := p.2.2.2.mp hx
  have hz : R z := by
    by_contra nz
    exact hy (q.2.2.2.mpr nz)
  obtain ⟨i,rfl⟩ := p.2.2.1
  obtain ⟨j,rfl⟩ := q.2.2.1
  by_cases h : i = j
  · subst j
    exact Or.inl (flip_flip_same x i).symm
  · exact Or.inr ⟨⟨hx,p.1⟩,⟨hz,q.2.1⟩,i,j,h,flip_flip_diff x h,
      Or.inl (fun hm => hy hm.1)⟩

theorem cut_trace_neighbor {R : Vertex I → Prop} {a s x y : Vertex I}
    (path : ReflTransGen (cutEdge R a s) x y) (hx : R x) (hy : R y) :
    ReflTransGen (Neighbor (Slice R a s)) x y := by
  have aux {v} (p : ReflTransGen (cutEdge R a s) x v) :
      (R v ∧ ReflTransGen (Neighbor (Slice R a s)) x v) ∨
      (¬ R v ∧ ∃ u, R u ∧ ReflTransGen (Neighbor (Slice R a s)) x u ∧ cutEdge R a s u v) := by
    induction p with
    | refl => exact Or.inl ⟨hx,.refl⟩
    | @tail u v _ e ih =>
      rcases ih with ⟨hu,tr⟩ | ⟨hu,w,hw,tr,d⟩
      · exact Or.inr ⟨e.2.2.2.mp hu,u,hu,tr,e⟩
      · have hv : R v := by
          by_contra h
          exact hu (e.2.2.2.mpr h)
        rcases cut_pair_neighbor_or_equal d e hw with rfl | nbr
        · exact Or.inl ⟨hv,tr⟩
        · exact Or.inl ⟨hv,tr.tail nbr⟩
  exact ((aux path).resolve_right (fun hn => hn.1 hy)).2

theorem xor_pair_singleton {i j : I} (h : i ≠ j) :
    ({i,j} : Vertex I) ∆ {i} = ({j} : Vertex I) := by
  ext k
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

theorem neighbor_cut_trace {R : Vertex I → Prop} {a s x y : Vertex I}
    (e : Neighbor (Slice R a s) x y) :
    ReflTransGen (cutEdge R a s) x y := by
  classical
  obtain ⟨⟨rx,fx⟩,⟨ry,fy⟩,i,j,ne,d,missing⟩ := e
  have fi : i ∈ s := face_pair fx fy (by simp [d])
  have fj : j ∈ s := face_pair fx fy (by simp [d])
  have middle {k l : I} (kl : k ≠ l) (diff : x ∆ y = ({k,l} : Vertex I))
      (fk : k ∈ s) (no : ¬ Slice R a s (x ∆ {k})) :
      ReflTransGen (cutEdge R a s) x y := by
    have fm := face_flip fx fk
    have rm : ¬ R (x ∆ {k}) := fun hp => no ⟨hp,fm⟩
    have hy : y = (x ∆ {k}) ∆ {l} := by
      have heq := diff.trans (flip_flip_diff x kl).symm
      simpa only [symmDiff_symmDiff_cancel_left] using congrArg (fun v => x ∆ v) heq
    have first : cutEdge R a s x (x ∆ {k}) := ⟨fx,fm,⟨k,rfl⟩,iff_of_true rx rm⟩
    have r : cutEdge R a s (x ∆ {k}) y := ⟨fm,fy,⟨l,hy⟩,iff_of_false rm (not_not_intro ry)⟩
    exact (ReflTransGen.single first).tail r
  rcases missing with h | h
  · exact middle ne d fi h
  · exact middle ne.symm (by simpa only [Finset.pair_comm] using d) fj h

theorem trace_cuts {R : Vertex I → Prop} {a s x y : Vertex I}
    (p : ReflTransGen (Neighbor (Slice R a s)) x y) :
    ReflTransGen (cutEdge R a s) x y := by
  induction p with
  | refl => exact .refl
  | tail _ e ih => exact ih.trans (neighbor_cut_trace e)

end EightBridge
