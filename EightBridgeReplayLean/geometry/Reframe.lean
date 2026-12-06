import OppositeOrbit
import IndependentFill

open scoped symmDiff

namespace EightBridge

open EightGeometry

private theorem revEdge {G : BitVec 8 → Prop} {x y : BitVec 8} (e : Edge G x y) : Edge G y x :=
  ⟨unit_reverse e.1,e.2.2,e.2.1⟩

private theorem dist_reverse (x y : BitVec 8) : CubeModel.dist x y = CubeModel.dist y x := by
  simp only [CubeModel.dist, symmDiff_comm]

private theorem short_reverse {G : BitVec 8 → Prop} {x y : BitVec 8} (d : CubeModel.dist x y = 2)
    (short : CubeModel.Short G x y) : CubeModel.Short G y x := by
  obtain ⟨l, hl, path⟩ := tooShort_of_short d short
  exact short_of_tooShort ((dist_reverse y x).trans d) ⟨l,hl,path.reverse revEdge⟩

private theorem axis_image (t : CubeModel.Symmetry 8)
    (low : ∀ i, i.val < 4 ↔ (t.axes i).val < 4) (i : Fin 4) :
    ∃ j : Fin 4, t.axes (lowAxis i) = lowAxis j := by
  let j : Fin 4 := ⟨(t.axes (lowAxis i)).val, (low (lowAxis i)).mp i.isLt⟩
  exact ⟨j, Fin.ext rfl⟩

private theorem left_image (t : CubeModel.Symmetry 8) {w : BitVec 8} {j : Fin 4}
    (p : t.vertex 4 = w) (axis : t.axes (lowAxis 2) = lowAxis j) :
    t.vertex 0 = flip w (lowAxis j) := by
  have eq : (0 : BitVec 8) = CubeModel.flip 4 (lowAxis 2) := by decide
  rw [eq,t.flip_map,p,axis]
  rfl

private theorem right_image (t : CubeModel.Symmetry 8) {w : BitVec 8} {j : Fin 4}
    (p : t.vertex 11 = w) (axis : t.axes (lowAxis 3) = lowAxis j) :
    t.vertex 3 = flip w (lowAxis j) := by
  have eq : (3 : BitVec 8) = CubeModel.flip 11 (lowAxis 3) := by decide
  rw [eq,t.flip_map,p,axis]
  rfl

private theorem ports_different {i j : Fin 4} (d : CubeModel.dist (leftPort i) (rightPort j) = 2) :
    i ≠ j := by
  rintro rfl
  have same : ∀ i : Fin 4, CubeModel.dist (leftPort i) (rightPort i) ≠ 2 := by decide
  exact same i d

private theorem when_frames_fixed {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {t : CubeModel.Symmetry 8} {i j : Fin 4}
    (a : t.vertex 0 = leftPort i) (b : t.vertex 3 = rightPort j) :
    Reach G (t.vertex 0) (t.vertex 3) ∧ ¬ CubeModel.Short G (t.vertex 0) (t.vertex 3) := by
  have d : CubeModel.dist (t.vertex 0) (t.vertex 3) = 2 :=
    (t.dist_map _ _).trans (by decide)
  rw [a,b] at d ⊢
  exact (bad_iff.mp (h.allPorts i j (ports_different d))).2

private theorem when_frames_swap {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {t : CubeModel.Symmetry 8} {i j : Fin 4}
    (a : t.vertex 0 = rightPort i) (b : t.vertex 3 = leftPort j) :
    Reach G (t.vertex 0) (t.vertex 3) ∧ ¬ CubeModel.Short G (t.vertex 0) (t.vertex 3) := by
  have d : CubeModel.dist (t.vertex 3) (t.vertex 0) = 2 :=
    (t.dist_map _ _).trans (by decide)
  rw [a,b] at d ⊢
  obtain ⟨_,r,no⟩ := bad_iff.mp (h.allPorts j i (ports_different d))
  exact ⟨reach_reverse r,fun yes => no (short_reverse ((dist_reverse _ _).trans d) yes)⟩

theorem CenterObstruction.reframe {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (t : CubeModel.Symmetry 8) (low : ∀ i, i.val < 4 ↔ (t.axes i).val < 4)
    (poles : (t.vertex 4 = 4 ∧ t.vertex 11 = 11) ∨ (t.vertex 4 = 11 ∧ t.vertex 11 = 4)) :
    CenterObstruction (fun z => G (t.vertex z)) n := by
  let K := fun z => G (t.vertex z)
  have mono (z : BitVec 8) (hz : G z) : K (t.symm.vertex z) := by
    simpa [K,CubeModel.Symmetry.symm] using hz
  obtain ⟨i,hi⟩ := axis_image t low 2
  obtain ⟨j,hj⟩ := axis_image t low 3
  have prep : (Reach G (t.vertex 0) (t.vertex 3) ∧ ¬ CubeModel.Short G (t.vertex 0) (t.vertex 3)) ∧
      K 4 ∧ K 11 ∧ Trail (Edge K) 4 11 n := by
    rcases poles with ⟨p,q⟩ | ⟨p,q⟩
    · refine ⟨when_frames_fixed h (left_image t p hi) (right_image t q hj), ?_, ?_, ?_⟩
      · change G (t.vertex (4 : BitVec 8)); rw [p]; exact h.core.p.1
      · change G (t.vertex (11 : BitVec 8)); rw [q]; exact h.core.q.1
      · have r := trail_push t.symm mono h.center
        rw [← p, ← q] at r
        simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using r
    · refine ⟨when_frames_swap h (left_image t p hi) (right_image t q hj), ?_, ?_, ?_⟩
      · change G (t.vertex (4 : BitVec 8)); rw [p]; exact h.core.q.1
      · change G (t.vertex (11 : BitVec 8)); rw [q]; exact h.core.p.1
      · have r := trail_push t.symm mono (h.center.reverse revEdge)
        have u : t.symm.vertex 11 = 4 := (congrArg t.vertex.symm p.symm).trans (t.vertex.symm_apply_apply 4)
        have v : t.symm.vertex 4 = 11 := (congrArg t.vertex.symm q.symm).trans (t.vertex.symm_apply_apply 11)
        exact u ▸ v ▸ r
  obtain ⟨⟨r,no⟩,k4,k11,trail⟩ := prep
  have d : CubeModel.dist (0 : BitVec 8) 3 = 2 := by decide
  have walk : Reach K 0 3 := by
    change Relation.ReflTransGen (CubeModel.PhaseEdge K) 0 3
    simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using t.symm.reach_map mono r
  have absent : ¬ CubeModel.Short K 0 3 := fun short =>
    no (t.short_map (fun _ yes => yes) short)
  have proper := t.proper_pullback h.original.proper
  have p : PhaseObstruction K 0 3 := ⟨t.square_pullback h.original.square,
    t.square_pullback h.original.squareOpposite,proper,d,walk,absent,all_active_of_minimal proper d walk absent⟩
  have different : (0 : BitVec 8) ≠ 3 := by decide
  obtain ⟨_,f,_⟩ := walk.cases_head.resolve_left different
  obtain ⟨_,_,g⟩ := walk.cases_tail.resolve_left different.symm
  have core := core_of_normalized_exits p f.2.1 g.2.2 k4 k11
  have min := minimum_pullback t h.minimum
  have start : Edge K 0 4 := ⟨⟨2,by decide⟩,f.2.1,k4⟩
  have finish : Edge K 11 3 := ⟨⟨3,by decide⟩,k11,g.2.2⟩
  refine ⟨p,core,trail,h.length,min,?_⟩
  apply offmatching_bad core trail start finish (by have := h.length; omega)
  · exact fun l q => min 0 3 l (bad_iff.mpr ⟨d,walk,absent⟩) q
  · exact fun _ _ sh => tooShort_of_short sh.1 sh.2

theorem hard_opposite_of_nonindependent {G : BitVec 8 → Prop} {n : Nat}
    (h : CenterObstruction G n) (nonindependent : ¬ IndependentOpposite G) :
    ∃ (K : BitVec 8 → Prop) (kind : Fin 8), CenterObstruction K n ∧
      (kind = 0 ∨ kind = 3 ∨ kind = 5) ∧
      ¬ K (EightOrbit.representatives kind).1 ∧ ¬ K (EightOrbit.representatives kind).2 := by
  classical
  unfold IndependentOpposite at nonindependent
  push Not at nonindependent
  obtain ⟨x,d,nx,ny⟩ := nonindependent
  obtain ⟨t,kind,low,poles,a,b⟩ := EightOrbit.normalized_opposite_edge h nx ny ⟨d,rfl⟩
  let K := fun w => G (t.vertex w)
  have main : CenterObstruction K n := h.reframe t low poles
  have edge : ∀ k : Fin 8, ∃ i : Fin 8,
      (EightOrbit.representatives k).2 = flip (EightOrbit.representatives k).1 i := by decide
  have classify : ∀ k : Fin 8,
      (k = 0 ∨ k = 3 ∨ k = 5) ∨
       (EightOrbit.representatives k = (116,244) ∨ EightOrbit.representatives k = (112,240) ∨
        EightOrbit.representatives k = (116,112) ∨ EightOrbit.representatives k = (244,240) ∨
        EightOrbit.representatives k = (240,241)) := by decide
  rcases classify kind with hard | direct
  · exact ⟨K,kind,main,hard,a,b⟩
  · exact (direct_opposite_edge_excluded main direct a b (edge kind)).elim

end EightBridge
