import HardLift

open scoped symmDiff

namespace EightGeometry

open EightBridge (CenterObstruction)
set_option maxRecDepth 25000

theorem center_lift_from_inner {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (eh : 4 ≤ e.val) (fh : 4 ≤ f.val) (en : e ≠ 7) (fn : f ≠ 7)
    (pDe : Chosen G 0 (atDE 4 e)) (qDf : Chosen G 0 (atDE 11 f))
    (inner : Trail (Edge (DSide G)) (atDE 4 e) (atDE 11 f) (M - 4)) :
    LiftedCenter G M e f := by
  have long := h.length
  have off (i j : Fin 4) (ne : i ≠ j) : Bad G (CubeModel.Short G) (leftPort i) (rightPort j) :=
    ⟨(h.allPorts i j ne).1, (h.allPorts i j ne).2.1, fun sh =>
      (h.allPorts i j ne).2.2 ⟨EightBridge.twoApart_iff_dist_two.mp (h.allPorts i j ne).1, sh⟩⟩
  have pins := shifted_pins_of_lift h.original.square h.original.active h.core tower good off
    (fun k t => by have low := center_lower h.core h.minimum h.allPorts k t; omega)
    eh fh en fn pDe qDf inner.reach
  have pDb : DOne (atD 4) := d_of_base (by decide)
  have qDb : DOne (atD 11) := d_of_base (by decide)
  have leftEdge : Edge (DSide G) (atD 4) (atDE 4 e) :=
    side_extend pins.pD.1 pDe.1 pDb (d_keep en pDb) ⟨e,rfl⟩
  have rightEdge : Edge (DSide G) (atDE 11 f) (atD 11) :=
    side_reverse (side_extend pins.qD.1 qDf.1 qDb (d_keep fn qDb) ⟨f,rfl⟩)
  have upstairs : Trail (Edge (DSide G)) (atD 4) (atD 11) (M - 2) :=
    (show 1 + (M - 4) + 1 = M - 2 by omega) ▸ (((Trail.single leftEdge).append inner).step rightEdge)
  have enter : Edge G 4 (atD 4) := ⟨⟨7,rfl⟩,h.core.p.1,pins.pD.1⟩
  have leave : Edge G (atD 11) 11 := ⟨unit_reverse ⟨7,rfl⟩,pins.qD.1,h.core.q.1⟩
  have adjusted : Trail (Edge G) 4 11 M := (show 1 + (M - 2) + 1 = M by omega) ▸
    (((Trail.single enter).append (trail_from_side upstairs)).step leave)
  exact ⟨eh,fh,en,fn,pDe,qDf,pins,inner,upstairs,adjusted⟩

/-- Transport the upper-facet center through a symmetry fixing the two poles
and the distinguished coordinate. Recompute the forced pins in the new frame. -/
theorem center_lift_pullback {G : Vertex → Prop} {M : Nat} {e f a b : Axis}
    (lift : LiftedCenter G M e f) (t : CubeModel.Symmetry 8)
    (fixP : t.vertex 4 = 4) (fixQ : t.vertex 11 = 11) (fixD : t.axes 7 = 7)
    (aE : t.axes a = e) (bF : t.axes b = f)
    (up : ∀ x, DOne (t.vertex x) ↔ DOne x)
    (h : CenterObstruction (fun x => G (t.vertex x)) M)
    (tower : TowerFacts (fun x => G (t.vertex x)))
    (ah : 4 ≤ a.val) (bh : 4 ≤ b.val) (an : a ≠ 7) (bn : b ≠ 7) :
    LiftedCenter (fun x => G (t.vertex x)) M a b := by
  let K := fun x => G (t.vertex x)
  have map (p : Vertex) (i : Axis) :
      t.vertex (atDE p i) = atDE (t.vertex p) (t.axes i) := by
    change t.vertex (CubeModel.flip (CubeModel.flip p 7) i) = _
    rw [t.flip_map,t.flip_map,fixD]
    rfl
  have pEq : t.vertex (atDE 4 a) = atDE 4 e := by rw [map,fixP,aE]
  have qEq : t.vertex (atDE 11 b) = atDE 11 f := by rw [map,fixQ,bF]
  have pD : K (atD 4) := by
    change G (t.vertex (CubeModel.flip 4 7))
    rw [t.flip_map,fixP,fixD]
    exact lift.pins.pD.1
  have qD : K (atD 11) := by
    change G (t.vertex (CubeModel.flip 11 7))
    rw [t.flip_map,fixQ,fixD]
    exact lift.pins.qD.1
  have pDe : K (atDE 4 a) := by
    change G (t.vertex (atDE 4 a))
    rw [pEq]
    exact lift.entry.1
  have qDf : K (atDE 11 b) := by
    change G (t.vertex (atDE 11 b))
    rw [qEq]
    exact lift.exit.1
  have cl := chosen_extend (chosen_extend h.core.p (show Unit 4 (atD 4) from ⟨7,rfl⟩) pD)
    (show Unit (atD 4) (atDE 4 a) from ⟨a,rfl⟩) pDe
  have cr := chosen_extend (chosen_extend h.core.q (show Unit 11 (atD 11) from ⟨7,rfl⟩) qD)
    (show Unit (atD 11) (atDE 11 b) from ⟨b,rfl⟩) qDf
  have shift (x : Vertex) (hx : DSide G x) : DSide K (t.symm.vertex x) := by
    have eq : t.vertex (t.symm.vertex x) = x := t.vertex.apply_symm_apply x
    refine ⟨?_,(up _).mp (eq.symm ▸ hx.2)⟩
    change G (t.vertex (t.symm.vertex x))
    exact eq.symm ▸ hx.1
  have trail := EightBridge.trail_push t.symm shift lift.inner
  rw [← pEq,← qEq] at trail
  have inner : Trail (Edge (DSide K)) (atDE 4 a) (atDE 11 b) (M - 4) := by
    simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using trail
  exact center_lift_from_inner h tower (EightBridge.good_upper_facet h) ah bh an bn cl cr inner

private def highPermutation (e f : Axis) : Equiv.Perm Axis :=
  (Equiv.swap 4 e).trans (Equiv.swap ((Equiv.swap 4 e) 5) f)

theorem high_entrance_frame {e f : Axis} (eh : 4 ≤ e.val) (fh : 4 ≤ f.val)
    (en : e ≠ 7) (fn : f ≠ 7) (ne : e ≠ f) :
    ∃ t : CubeModel.Symmetry 8,
      (∀ i, i.val < 4 ↔ (t.axes i).val < 4) ∧
      t.vertex 4 = 4 ∧ t.vertex 11 = 11 ∧ t.vertex 112 = 112 ∧
      t.vertex 113 = 113 ∧ t.vertex 241 = 241 ∧ t.axes 7 = 7 ∧
      t.axes 4 = e ∧ t.axes 5 = f ∧ (∀ x, DOne (t.vertex x) ↔ DOne x) := by
  have tab : ∀ e f : Axis, 4 ≤ e.val → 4 ≤ f.val → e ≠ 7 → f ≠ 7 → e ≠ f →
      let p := highPermutation e f
      (∀ i, i.val < 4 ↔ (p i).val < 4) ∧ p 7 = 7 ∧ p 4 = e ∧ p 5 = f ∧
      (CubeModel.row (4 : Vertex)).map p.toEmbedding = CubeModel.row 4 ∧
      (CubeModel.row (11 : Vertex)).map p.toEmbedding = CubeModel.row 11 ∧
      (CubeModel.row (112 : Vertex)).map p.toEmbedding = CubeModel.row 112 ∧
      (CubeModel.row (113 : Vertex)).map p.toEmbedding = CubeModel.row 113 ∧
      (CubeModel.row (241 : Vertex)).map p.toEmbedding = CubeModel.row 241 := by decide
  obtain ⟨lo,d,a,b,pk,qk,ck,bk,ak⟩ := tab e f eh fh en fn ne
  let p := highPermutation e f
  let t := CubeModel.affine p ∅
  have transform (x : Vertex) (same : (CubeModel.row x).map p.toEmbedding = CubeModel.row x) :
      t.vertex x = x := by
    apply CubeModel.row_injective
    simp [t,same]
  refine ⟨t,lo,transform _ pk,transform _ qk,transform _ ck,transform _ bk,transform _ ak,d,a,b,?_⟩
  intro x
  change (t.vertex x).getLsbD (7 : Axis).val = true ↔ x.getLsbD (7 : Axis).val = true
  rw [← CubeModel.mem_row (t.vertex x) 7,← CubeModel.mem_row x 7]
  change (7 : Axis) ∈ CubeModel.row ((CubeModel.affine p ∅).vertex x) ↔ _
  rw [CubeModel.affine_row]
  change (7 : Axis) ∈ (⊥ : Finset Axis) ∆ (CubeModel.row x).map p.toEmbedding ↔ _
  rw [bot_symmDiff]
  constructor
  · intro hit
    obtain ⟨i,inRow,eq⟩ := Finset.mem_map.mp hit
    have i7 : i = 7 := p.injective (eq.trans d.symm)
    exact i7 ▸ inRow
  · intro hit
    exact Finset.mem_map.mpr ⟨7,hit,d⟩

/-- Every lift in the opposite-edge orbit (113,241) can be normalized to
entry axes 4 and 5 by a high-axis permutation. -/
theorem case_three_lift_normalized {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (non113 : ¬ G 113) (non241 : ¬ G 241)
    (lift : LiftedCenter G M e f) :
    ∃ K : Vertex → Prop, CenterObstruction K M ∧ ¬ K 113 ∧ ¬ K 241 ∧ LiftedCenter K M 4 5 := by
  obtain ⟨t,lo,p,q,_,b,a,d,ee,ff,upper⟩ :=
    high_entrance_frame lift.hiE lift.hiF lift.notDE lift.notDF lift.pins.e_ne_f
  let K : Vertex → Prop := fun x => G (t.vertex x)
  have framed : CenterObstruction K M := h.reframe t lo (.inl ⟨p,q⟩)
  have n113 : ¬ K 113 := by change ¬ G (t.vertex 113); rwa [b]
  have n241 : ¬ K 241 := by change ¬ G (t.vertex 241); rwa [a]
  have radius := radius_avoid framed.original.square framed.original.active n113 n241
    (⟨7,by decide⟩ : Unit 113 241)
  have tower := tower_facts framed.original.square framed.original.active framed.core
    (fun x near => radius x (.inl near))
  exact ⟨K,framed,n113,n241,
    center_lift_pullback lift t p q d ee ff upper framed tower (by decide) (by decide) (by decide) (by decide)⟩

/-- Every lift in the opposite-edge orbit (112,113) can be normalized to
entry axes 4 and 5 by the same high-axis frame. -/
theorem case_five_lift_normalized {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (non112 : ¬ G 112) (non113 : ¬ G 113)
    (lift : LiftedCenter G M e f) :
    ∃ K : Vertex → Prop, CenterObstruction K M ∧ ¬ K 112 ∧ ¬ K 113 ∧ LiftedCenter K M 4 5 := by
  obtain ⟨t,lo,p,q,a,b,_,d,ee,ff,upper⟩ :=
    high_entrance_frame lift.hiE lift.hiF lift.notDE lift.notDF lift.pins.e_ne_f
  let K : Vertex → Prop := fun x => G (t.vertex x)
  have framed : CenterObstruction K M := h.reframe t lo (.inl ⟨p,q⟩)
  have n112 : ¬ K 112 := by change ¬ G (t.vertex 112); rwa [a]
  have n113 : ¬ K 113 := by change ¬ G (t.vertex 113); rwa [b]
  have radius := radius_avoid framed.original.square framed.original.active n112 n113
    (⟨0,by decide⟩ : Unit 112 113)
  have tower := tower_facts framed.original.square framed.original.active framed.core
    (fun x near => radius x (.inr near))
  exact ⟨K,framed,n112,n113,
    center_lift_pullback lift t p q d ee ff upper framed tower (by decide) (by decide) (by decide) (by decide)⟩

private def caseZeroPermutation (swap : Bool) : Equiv.Perm Axis :=
  if swap then Equiv.swap 4 5 else Equiv.refl Axis

private theorem case_zero_axis_choice {e f : Axis} (eh : 4 ≤ e.val) (fh : 4 ≤ f.val)
    (en : e ≠ 7) (fn : f ≠ 7) (ef : e ≠ f) :
    ∃ a b : Axis, ∃ sw : Bool, ((a = 4 ∧ b = 5) ∨ (a = 4 ∧ b = 6) ∨ (a = 6 ∧ b = 4)) ∧
      caseZeroPermutation sw a = e ∧ caseZeroPermutation sw b = f := by
  have tab : ∀ e f : Axis, 4 ≤ e.val → 4 ≤ f.val → e ≠ 7 → f ≠ 7 → e ≠ f →
    ∃ a b : Axis, ∃ sw : Bool, ((a = 4 ∧ b = 5) ∨ (a = 4 ∧ b = 6) ∨ (a = 6 ∧ b = 4)) ∧
      caseZeroPermutation sw a = e ∧ caseZeroPermutation sw b = f := by decide
  exact tab e f eh fh en fn ef

theorem case_zero_lift_normalized {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (non49 : ¬ G 49) (non113 : ¬ G 113)
    (lift : LiftedCenter G M e f) :
    ∃ (K : Vertex → Prop) (a b : Axis), CenterObstruction K M ∧ ¬ K 49 ∧ ¬ K 113 ∧
      LiftedCenter K M a b ∧ ((a = 4 ∧ b = 5) ∨ (a = 4 ∧ b = 6) ∨ (a = 6 ∧ b = 4)) := by
  obtain ⟨a,b,sw,options,aa,bb⟩ :=
    case_zero_axis_choice lift.hiE lift.hiF lift.notDE lift.notDF lift.pins.e_ne_f
  let p := caseZeroPermutation sw
  let t := CubeModel.affine p ∅
  have tab : ∀ sw : Bool, let p := caseZeroPermutation sw
      (∀ i, i.val < 4 ↔ (p i).val < 4) ∧ p 7 = 7 ∧
      (CubeModel.row (4 : Vertex)).map p.toEmbedding = CubeModel.row 4 ∧
      (CubeModel.row (11 : Vertex)).map p.toEmbedding = CubeModel.row 11 ∧
      (CubeModel.row (49 : Vertex)).map p.toEmbedding = CubeModel.row 49 ∧
      (CubeModel.row (113 : Vertex)).map p.toEmbedding = CubeModel.row 113 := by decide
  obtain ⟨lo,d,pk,qk,h49,h113⟩ := tab sw
  have transform (x : Vertex) (eq : (CubeModel.row x).map p.toEmbedding = CubeModel.row x) :
      t.vertex x = x := by
    apply CubeModel.row_injective
    simp [t,eq]
  have up (x : Vertex) : DOne (t.vertex x) ↔ DOne x := by
    change (t.vertex x).getLsbD (7 : Axis).val = true ↔ x.getLsbD (7 : Axis).val = true
    rw [← CubeModel.mem_row (t.vertex x) 7,← CubeModel.mem_row x 7]
    change (7 : Axis) ∈ CubeModel.row ((CubeModel.affine p ∅).vertex x) ↔ _
    rw [CubeModel.affine_row]
    change (7 : Axis) ∈ (⊥ : Finset Axis) ∆ (CubeModel.row x).map p.toEmbedding ↔ _
    rw [bot_symmDiff]
    constructor
    · intro hit
      obtain ⟨i,m,q⟩ := Finset.mem_map.mp hit
      have eq : i = 7 := p.injective (q.trans d.symm)
      exact eq ▸ m
    · intro hit
      exact Finset.mem_map.mpr ⟨7,hit,d⟩
  let K : Vertex → Prop := fun x => G (t.vertex x)
  have framed : CenterObstruction K M := h.reframe t lo (.inl ⟨transform _ pk,transform _ qk⟩)
  have n49 : ¬ K 49 := by change ¬ G (t.vertex 49); rwa [transform _ h49]
  have n113 : ¬ K 113 := by change ¬ G (t.vertex 113); rwa [transform _ h113]
  have radius := radius_avoid framed.original.square framed.original.active n49 n113
    (⟨6,by decide⟩ : Unit 49 113)
  have tower := tower_facts framed.original.square framed.original.active framed.core
    (fun x near => radius x (.inr near))
  have axes : 4 ≤ a.val ∧ 4 ≤ b.val ∧ a ≠ 7 ∧ b ≠ 7 := by
    rcases options with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide
  exact ⟨K,a,b,framed,n49,n113,center_lift_pullback lift t (transform _ pk) (transform _ qk)
    d aa bb up framed tower axes.1 axes.2.1 axes.2.2.1 axes.2.2.2,options⟩

theorem center_lift_pullback_swapped {G : Vertex → Prop} {M : Nat} {e f a b : Axis}
    (lift : LiftedCenter G M e f) (t : CubeModel.Symmetry 8)
    (swapP : t.vertex 4 = 11) (swapQ : t.vertex 11 = 4) (fixD : t.axes 7 = 7)
    (aF : t.axes a = f) (bE : t.axes b = e)
    (up : ∀ x, DOne (t.vertex x) ↔ DOne x)
    (h : CenterObstruction (fun x => G (t.vertex x)) M)
    (tower : TowerFacts (fun x => G (t.vertex x)))
    (ah : 4 ≤ a.val) (bh : 4 ≤ b.val) (an : a ≠ 7) (bn : b ≠ 7) :
    LiftedCenter (fun x => G (t.vertex x)) M a b := by
  let K := fun x => G (t.vertex x)
  have map (p : Vertex) (i : Axis) :
      t.vertex (atDE p i) = atDE (t.vertex p) (t.axes i) := by
    change t.vertex (CubeModel.flip (CubeModel.flip p 7) i) = _
    rw [t.flip_map,t.flip_map,fixD]
    rfl
  have pEq : t.vertex (atDE 4 a) = atDE 11 f := by rw [map,swapP,aF]
  have qEq : t.vertex (atDE 11 b) = atDE 4 e := by rw [map,swapQ,bE]
  have pD : K (atD 4) := by
    change G (t.vertex (CubeModel.flip 4 7))
    rw [t.flip_map,swapP,fixD]
    exact lift.pins.qD.1
  have qD : K (atD 11) := by
    change G (t.vertex (CubeModel.flip 11 7))
    rw [t.flip_map,swapQ,fixD]
    exact lift.pins.pD.1
  have pDe : K (atDE 4 a) := by
    change G (t.vertex (atDE 4 a))
    rw [pEq]
    exact lift.exit.1
  have qDf : K (atDE 11 b) := by
    change G (t.vertex (atDE 11 b))
    rw [qEq]
    exact lift.entry.1
  have cl := chosen_extend (chosen_extend h.core.p (show Unit 4 (atD 4) from ⟨7,rfl⟩) pD)
    (show Unit (atD 4) (atDE 4 a) from ⟨a,rfl⟩) pDe
  have cr := chosen_extend (chosen_extend h.core.q (show Unit 11 (atD 11) from ⟨7,rfl⟩) qD)
    (show Unit (atD 11) (atDE 11 b) from ⟨b,rfl⟩) qDf
  have shift (x : Vertex) (hx : DSide G x) : DSide K (t.symm.vertex x) := by
    have eq : t.vertex (t.symm.vertex x) = x := t.vertex.apply_symm_apply x
    refine ⟨?_,(up _).mp (eq.symm ▸ hx.2)⟩
    change G (t.vertex (t.symm.vertex x))
    exact eq.symm ▸ hx.1
  have trail := EightBridge.trail_push t.symm shift (lift.inner.reverse side_reverse)
  rw [← pEq,← qEq] at trail
  have inner : Trail (Edge (DSide K)) (atDE 4 a) (atDE 11 b) (M - 4) := by
    simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using trail
  exact center_lift_from_inner h tower (EightBridge.good_upper_facet h) ah bh an bn cl cr inner

private def lowReversePermutation : Equiv.Perm Axis :=
  (Equiv.swap 0 1).trans (Equiv.swap 2 3)

/-- Pole reversal removes the orientation (6,4) from the case-zero census. -/
theorem case_zero_reverse_lift {G : Vertex → Prop} {M : Nat}
    (h : CenterObstruction G M) (non49 : ¬ G 49) (non113 : ¬ G 113)
    (lift : LiftedCenter G M 6 4) :
    ∃ K : Vertex → Prop, CenterObstruction K M ∧ ¬ K 49 ∧ ¬ K 113 ∧ LiftedCenter K M 4 6 := by
  let p := lowReversePermutation
  let t := CubeModel.affine p ({0,1} : Finset Axis)
  have frame (x y : Vertex)
      (eq : ({0,1} : Finset Axis) ∆ (CubeModel.row x).map p.toEmbedding = CubeModel.row y) :
      t.vertex x = y := by
    apply CubeModel.row_injective
    rw [show t = CubeModel.affine p {0,1} from rfl,CubeModel.affine_row]
    exact eq
  have lo : ∀ i : Axis, i.val < 4 ↔ (p i).val < 4 :=
    (show ∀ i : Axis, i.val < 4 ↔ (lowReversePermutation i).val < 4 by decide)
  have swP : t.vertex 4 = 11 := frame 4 11 (by
    change ({0,1} : Finset Axis) ∆ (CubeModel.row (4 : Vertex)).map lowReversePermutation.toEmbedding =
      CubeModel.row 11
    decide)
  have swQ : t.vertex 11 = 4 := frame 11 4 (by
    change ({0,1} : Finset Axis) ∆ (CubeModel.row (11 : Vertex)).map lowReversePermutation.toEmbedding =
      CubeModel.row 4
    decide)
  have t49 : t.vertex 49 = 49 := frame 49 49 (by
    change ({0,1} : Finset Axis) ∆ (CubeModel.row (49 : Vertex)).map lowReversePermutation.toEmbedding =
      CubeModel.row 49
    decide)
  have t113 : t.vertex 113 = 113 := frame 113 113 (by
    change ({0,1} : Finset Axis) ∆ (CubeModel.row (113 : Vertex)).map lowReversePermutation.toEmbedding =
      CubeModel.row 113
    decide)
  have d : p 7 = 7 := rfl
  have unaffected (x : Vertex) : DOne (t.vertex x) ↔ DOne x := by
    change (t.vertex x).getLsbD (7 : Axis).val = true ↔ x.getLsbD (7 : Axis).val = true
    rw [← CubeModel.mem_row (t.vertex x) 7,← CubeModel.mem_row x 7]
    change (7 : Axis) ∈ CubeModel.row ((CubeModel.affine p {0,1}).vertex x) ↔ _
    rw [CubeModel.affine_row,Finset.mem_symmDiff]
    have no : (7 : Axis) ∉ ({0,1} : Finset Axis) := by decide
    simp only [no, not_false_eq_true, false_and, and_true, false_or]
    constructor
    · intro hit
      obtain ⟨i,m,eq⟩ := Finset.mem_map.mp hit
      have eq' : i = 7 := p.injective (eq.trans d.symm)
      exact eq' ▸ m
    · intro hit
      exact Finset.mem_map.mpr ⟨7,hit,d⟩
  let K : Vertex → Prop := fun x => G (t.vertex x)
  have framed : CenterObstruction K M := h.reframe t lo (.inr ⟨swP,swQ⟩)
  have n49 : ¬ K 49 := by change ¬ G (t.vertex 49); rwa [t49]
  have n113 : ¬ K 113 := by change ¬ G (t.vertex 113); rwa [t113]
  have radius := radius_avoid framed.original.square framed.original.active n49 n113
    (⟨6,by decide⟩ : Unit 49 113)
  have tower := tower_facts framed.original.square framed.original.active framed.core
    (fun x near => radius x (.inr near))
  have a4 : t.axes 4 = 4 := rfl
  have b6 : t.axes 6 = 6 := rfl
  exact ⟨K,framed,n49,n113,center_lift_pullback_swapped lift t swP swQ d a4 b6
    unaffected framed tower (by decide) (by decide) (by decide) (by decide)⟩

end EightGeometry
