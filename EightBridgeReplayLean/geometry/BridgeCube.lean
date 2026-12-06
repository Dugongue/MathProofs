import CubeModel

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces
variable {n : Nat}

def BridgeGood {I : Type*} [DecidableEq I] (R : Vertex I → Prop) : Prop :=
  ∀ x y, ReflTransGen (Neighbor R) x y → (x ∆ y).card = 2 → Short R x y

def FaceMinimalObstruction (n : Nat) : Prop :=
  ∃ R : Vertex (Fin n) → Prop,
    CoverBridge.DeltaThrough 3 R ∧ CoverBridge.DeltaThrough 3 (fun x => ¬ R x) ∧
    (∀ a s, s ≠ Finset.univ → BridgeGood (Slice R a s) ∧
      BridgeGood (Slice (fun x => ¬ R x) a s)) ∧
    (¬ BridgeGood R ∨ ¬ BridgeGood (fun x => ¬ R x))

theorem slice_inter {I : Type*} [DecidableEq I] {R : Vertex I → Prop}
    {a s x t : Vertex I} (hx : OnFace a s x) :
    Slice (Slice R a s) x t = Slice R x (s ∩ t) := by
  funext z
  apply propext
  have back : OnFace x s a := by simpa only [OnFace, symmDiff_comm a x] using hx
  have face : OnFace a s z ↔ OnFace x s z :=
    ⟨fun hz => face_pair hz hx, fun hz => face_pair hz back⟩
  change (R z ∧ OnFace a s z) ∧ OnFace x t z ↔ R z ∧ OnFace x (s ∩ t) z
  rw [face]
  simp only [OnFace, Finset.subset_inter_iff, and_assoc]

theorem short_phase {R : Vertex (Fin n) → Prop} {a x y : BitVec n}
    {s : Vertex (Fin n)} (hx : OnFace (CubeModel.row a) s (CubeModel.row x))
    (pos : phase R (CubeModel.row x))
    (h : Short (Slice R (CubeModel.row a) s) (CubeModel.row x) (CubeModel.row y)) :
    CubeModel.Short (CubeModel.Slice (fun u => phase R (CubeModel.row u)) a s) x y := by
  obtain ⟨_, t, ht, _, fy, p⟩ := h
  rw [slice_inter hx] at p
  have phasePath := (cut_trace_phase (trace_cuts p) pos).2
  obtain ⟨v, ev, q⟩ := CubeModel.trace_of_row phasePath
  have eq : v = y := CubeModel.row_injective ev
  subst v
  refine ⟨t, ht, fy, ?_⟩
  apply ReflTransGen.mono _ _ _ q
  intro u v e
  have hu := Finset.subset_inter_iff.mp e.2.1.2
  have hv := Finset.subset_inter_iff.mp e.2.2.2
  exact ⟨e.1, ⟨⟨e.2.1.1, face_pair hu.1 (by simpa only [OnFace, symmDiff_comm (CubeModel.row a) (CubeModel.row x)] using hx)⟩, hu.2⟩,
    ⟨⟨e.2.2.1, face_pair hv.1 (by simpa only [OnFace, symmDiff_comm (CubeModel.row a) (CubeModel.row x)] using hx)⟩, hv.2⟩⟩

theorem short_of_phase {R : Vertex (Fin n) → Prop} {a x y : BitVec n}
    {s : Vertex (Fin n)} (fx : OnFace (CubeModel.row a) s (CubeModel.row x))
    (rx : R (CubeModel.row x)) (ry : R (CubeModel.row y)) (d : CubeModel.dist x y = 2)
    (h : CubeModel.Short (CubeModel.Slice (fun u => phase R (CubeModel.row u)) a s) x y) :
    Short (Slice R (CubeModel.row a) s) (CubeModel.row x) (CubeModel.row y) := by
  obtain ⟨t, ht, fy, p⟩ := h
  have q : ReflTransGen (CubeModel.PhaseEdge (CubeModel.Slice
      (fun u => phase R (CubeModel.row u)) x (s ∩ t))) x y := by
    apply ReflTransGen.mono _ _ _ p
    intro u v e
    have uface := face_pair e.2.1.1.2 fx
    have vface := face_pair e.2.2.1.2 fx
    exact ⟨e.1, ⟨e.2.1.1.1, Finset.subset_inter_iff.mpr ⟨uface, e.2.1.2⟩⟩,
      ⟨e.2.2.1.1, Finset.subset_inter_iff.mpr ⟨vface, e.2.2.2⟩⟩⟩
  refine ⟨d, t, ht, face_refl _ _, fy, ?_⟩
  rw [slice_inter fx]
  exact cut_trace_neighbor (phase_trace_cuts (CubeModel.trace_row q)) rx ry

theorem cube_good_of_bridges {R : Vertex (Fin n) → Prop} {a : BitVec n} {s : Vertex (Fin n)}
    (red : BridgeGood (Slice R (CubeModel.row a) s))
    (blue : BridgeGood (Slice (fun u => ¬ R u) (CubeModel.row a) s)) :
    CubeModel.Good (CubeModel.Slice (fun u => phase R (CubeModel.row u)) a s) := by
  classical
  intro x y d p
  have ne : x ≠ y := by rintro rfl; simp [CubeModel.dist] at d
  obtain ⟨_, e, _⟩ := p.cases_head.resolve_left ne
  have fx := e.2.1.2
  have px := e.2.1.1
  have path := phase_trace_cuts (CubeModel.trace_row p)
  have py := (cut_trace_phase path px).1
  have parity := odd_of_dist_two d
  have same : R (CubeModel.row x) ↔ R (CubeModel.row y) := px.trans (parity.trans py.symm)
  by_cases rx : R (CubeModel.row x)
  · exact short_phase fx px (red _ _ (cut_trace_neighbor path rx (same.mp rx)) d)
  · have path' := ReflTransGen.mono (fun u v e => (cutEdge_not R _ _ u v).mpr e) _ _ path
    have h := blue _ _ (cut_trace_neighbor path' rx (fun ry => rx (same.mpr ry))) d
    obtain ⟨_, t, ht, _, fy, q⟩ := h
    rw [slice_inter fx] at q
    have cuts := ReflTransGen.mono (fun u v e => (cutEdge_not R _ _ u v).mp e) _ _ (trace_cuts q)
    obtain ⟨v, ev, trail⟩ := CubeModel.trace_of_row (cut_trace_phase cuts px).2
    have eq : v = y := CubeModel.row_injective ev
    subst v
    refine ⟨t, ht, fy, ?_⟩
    apply ReflTransGen.mono _ _ _ trail
    intro u v e
    have hu := Finset.subset_inter_iff.mp e.2.1.2
    have hv := Finset.subset_inter_iff.mp e.2.2.2
    have back : OnFace (CubeModel.row x) s (CubeModel.row a) := by
      simpa only [OnFace, symmDiff_comm (CubeModel.row a) (CubeModel.row x)] using fx
    exact ⟨e.1, ⟨⟨e.2.1.1, face_pair hu.1 back⟩, hu.2⟩, ⟨⟨e.2.2.1, face_pair hv.1 back⟩, hv.2⟩⟩

theorem bridges_of_cube_good {R : Vertex (Fin n) → Prop} {a : BitVec n} {s : Vertex (Fin n)}
    (posGood : CubeModel.Good (CubeModel.Slice (fun u => phase R (CubeModel.row u)) a s))
    (negGood : CubeModel.Good (CubeModel.Slice (fun u => phase (fun z => ¬ R z) (CubeModel.row u)) a s)) :
    BridgeGood (Slice R (CubeModel.row a) s) := by
  classical
  intro u v p d
  obtain ⟨x, rfl⟩ := CubeModel.row_surjective u
  obtain ⟨y, rfl⟩ := CubeModel.row_surjective v
  have ne : CubeModel.row x ≠ CubeModel.row y := by
    intro e
    simp [e] at d
  obtain ⟨_, e, _⟩ := p.cases_head.resolve_left ne
  obtain ⟨_, _, last⟩ := p.cases_tail.resolve_left (Ne.symm ne)
  have cuts := trace_cuts p
  have run {S : Vertex (Fin n) → Prop} (px : phase S (CubeModel.row x))
      (c : ReflTransGen (cutEdge S (CubeModel.row a) s) (CubeModel.row x) (CubeModel.row y))
      (good : CubeModel.Good (CubeModel.Slice (fun z => phase S (CubeModel.row z)) a s)) :
      CubeModel.Short (CubeModel.Slice (fun z => phase S (CubeModel.row z)) a s) x y := by
    obtain ⟨z, ez, path⟩ := CubeModel.trace_of_row (cut_trace_phase c px).2
    have eq : z = y := CubeModel.row_injective ez
    subst z
    exact good x y d path
  by_cases pos : phase R (CubeModel.row x)
  · exact short_of_phase e.1.2 e.1.1 last.2.1.1 d (run pos cuts posGood)
  · have px := (phase_not R (CubeModel.row x)).mpr pos
    have c := ReflTransGen.mono (fun u v e => (cutEdge_not R _ _ u v).mpr e) _ _ cuts
    have h := run px c negGood
    obtain ⟨t, ht, fy, q⟩ := h
    have r : ReflTransGen (EightBridge.phaseEdge (phase (fun z => ¬ R z)) (CubeModel.row x) (s ∩ t))
        (CubeModel.row x) (CubeModel.row y) := by
      apply CubeModel.trace_row
      apply ReflTransGen.mono _ _ _ q
      intro u v edge
      have su := face_pair edge.2.1.1.2 e.1.2
      have sv := face_pair edge.2.2.1.2 e.1.2
      exact ⟨edge.1, ⟨edge.2.1.1.1, Finset.subset_inter_iff.mpr ⟨su,edge.2.1.2⟩⟩,
        ⟨edge.2.2.1.1, Finset.subset_inter_iff.mpr ⟨sv,edge.2.2.2⟩⟩⟩
    have rc := ReflTransGen.mono (fun u v d => (cutEdge_not R _ _ u v).mp d) _ _ (phase_trace_cuts r)
    refine ⟨d,t,ht,face_refl _ _,fy,?_⟩
    rw [slice_inter e.1.2]
    exact cut_trace_neighbor rc e.1.1 last.2.1.1

end EightBridge
