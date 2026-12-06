import CoreRadial
import CubeModel

open scoped symmDiff
open Relation

namespace EightGeometry

private theorem row_flip' (x : Vertex) (i : Axis) :
    CubeModel.row (flip x i) = CubeModel.row x ∆ {i} := CubeModel.row_flip x i

private theorem trail_face_support {G : Vertex → Prop} {x y : Vertex} {length : Nat}
    (trail : Trail (Edge G) x y length) :
    ∃ s : Finset Axis, s.card ≤ length ∧
      (s.card = length → CubeModel.row x ∆ CubeModel.row y = s) ∧
      CoverFaces.OnFace (CubeModel.row x) s (CubeModel.row y) ∧
      Reach (CubeModel.Slice G x s) x y := by
  induction trail with
  | refl => exact ⟨∅, by simp, by simp, CoverFaces.face_refl _ _, .refl⟩
  | @step u v k _ edge ih =>
    obtain ⟨s, cap, exactDiff, faceU, oldWalk⟩ := ih
    obtain ⟨⟨i, rfl⟩, gu, gv⟩ := edge
    let t := insert i s
    have contain : s ⊆ t := Finset.subset_insert _ _
    have faceUt : CoverFaces.OnFace (CubeModel.row x) t (CubeModel.row u) :=
      faceU.trans contain
    have faceV : CoverFaces.OnFace (CubeModel.row x) t (CubeModel.row (flip u i)) := by
      rw [row_flip']
      exact CoverFaces.face_flip faceUt (by simp [t])
    have widen : Reach (CubeModel.Slice G x t) x u := by
      apply ReflTransGen.mono _ _ _ oldWalk
      intro a b e
      exact ⟨e.1, ⟨e.2.1.1, e.2.1.2.trans contain⟩, ⟨e.2.2.1, e.2.2.2.trans contain⟩⟩
    refine ⟨t, (Finset.card_insert_le _ _).trans (Nat.succ_le_succ cap), ?_,
      faceV, widen.tail ⟨⟨i, rfl⟩, ⟨gu, faceUt⟩, ⟨gv, faceV⟩⟩⟩
    intro reaches
    have fresh : i ∉ s := by
      intro hi
      simp [t, hi] at reaches
      omega
    have haveAll : s.card = k := by
      change (insert i s).card = k + 1 at reaches
      rw [Finset.card_insert_of_notMem fresh] at reaches
      omega
    rw [row_flip', ← symmDiff_assoc, exactDiff haveAll]
    ext j
    simp only [t, Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    by_cases e : j = i <;> simp_all

theorem short_of_tooShort {G : Vertex → Prop} {x y : Vertex}
    (distance : CubeModel.dist x y = 2) (fast : TooShort G x y) :
    CubeModel.Short G x y := by
  obtain ⟨k, small, trail⟩ := fast
  obtain ⟨s, cap, exactDiff, face, path⟩ := trail_face_support trail
  refine ⟨s, ?_, face, path⟩
  by_contra! big
  have eq : s.card = k := by omega
  have hc := congrArg Finset.card (exactDiff eq)
  change (CubeModel.row x ∆ CubeModel.row y).card = 2 at distance
  omega

private theorem axis_in_face {base x y : Vertex} {s : Finset Axis} {i : Axis}
    (hx : CoverFaces.OnFace (CubeModel.row base) s (CubeModel.row x))
    (hy : CoverFaces.OnFace (CubeModel.row base) s (CubeModel.row y))
    (link : y = flip x i) : i ∈ s := by
  have incl := CoverFaces.face_pair hx hy
  apply incl
  rw [link, row_flip', symmDiff_symmDiff_cancel_left]
  simp

def ShortShape (G : Vertex → Prop) (x y : Vertex) (a b : Axis) : Prop :=
  G (flip x a) ∨ G (flip x b) ∨
    ∃ d : Axis, d ≠ a ∧ d ≠ b ∧ G (flip x d) ∧ G (flip y d) ∧
      (G (flip (flip x d) a) ∨ G (flip (flip x d) b))

theorem two_flip_of_diff {x y : Vertex} {a b : Axis} (ab : a ≠ b)
    (diff : CubeModel.row x ∆ CubeModel.row y = {a, b}) :
    y = flip (flip x a) b := by
  apply CubeModel.row_injective
  rw [row_flip', row_flip']
  exact symmDiff_right_injective _ (diff.trans (EightBridge.flip_flip_diff _ ab).symm)

theorem shape_of_short {G : Vertex → Prop} {x y : Vertex} {a b : Axis} (ab : a ≠ b)
    (diff : CubeModel.row x ∆ CubeModel.row y = {a, b}) (short : CubeModel.Short G x y) :
    ShortShape G x y a b := by
  obtain ⟨s, small, fy, path⟩ := short
  have distance : CubeModel.dist x y = 2 := by
    unfold CubeModel.dist
    rw [diff, Finset.card_pair ab]
  have ne : x ≠ y := by
    intro eq
    subst y
    simp [CubeModel.dist] at distance
  obtain ⟨u, first, _⟩ := path.cases_head.resolve_left ne
  obtain ⟨v, _, last⟩ := path.cases_tail.resolve_left ne.symm
  have yform := two_flip_of_diff ab diff
  have yform' : y = flip (flip x b) a := yform.trans (flip_comm x a b)
  by_cases ga : G (flip x a)
  · exact .inl ga
  by_cases gb : G (flip x b)
  · exact .inr (.inl gb)
  have ya : flip y a = flip x b := by rw [yform', flip_cancel]
  have yb : flip y b = flip x a := by rw [yform, flip_cancel]
  have coreAxes : CubeModel.row x ∆ CubeModel.row y ⊆ s := by
    rw [symmDiff_comm]
    exact fy
  have as : a ∈ s := coreAxes (by simp [diff])
  have bs : b ∈ s := coreAxes (by simp [diff])
  obtain ⟨d, eu⟩ := first.1
  have ds := axis_in_face first.2.1.2 first.2.2.2 eu
  have xd : G (flip x d) := by
    have eu' : u = flip x d := eu
    rw [← eu']
    exact first.2.2.1
  have da : d ≠ a := fun e => ga (e ▸ xd)
  have db : d ≠ b := fun e => gb (e ▸ xd)
  have sides : ({a, b, d} : Finset Axis) = s := by
    apply Finset.eq_of_subset_of_card_le
    · intro i hi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rcases hi with h | h | h <;> subst i <;> assumption
    · simpa [ab, da.symm, db.symm] using small
  obtain ⟨e, ev⟩ := unit_reverse last.1
  have es := axis_in_face last.2.2.2 last.2.1.2 ev
  have ve : G (flip y e) := ev ▸ last.2.1.1
  have ed : e = d := by
    have h : e ∈ ({a, b, d} : Finset Axis) := sides ▸ es
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with h | h | h
    · subst e
      exact (gb (ya ▸ ve)).elim
    · subst e
      exact (ga (yb ▸ ve)).elim
    · exact h
  have yd : G (flip y d) := ed ▸ ve
  have upper : G (flip (flip x d) a) ∨ G (flip (flip x d) b) := by
    by_contra neither
    have na : ¬ G (flip (flip x d) a) := fun h => neither (.inl h)
    have nb : ¬ G (flip (flip x d) b) := fun h => neither (.inr h)
    have stays {w} (p : Reach (CubeModel.Slice G x s) x w) :
        w = x ∨ w = flip x d := by
      induction p with
      | refl => exact .inl rfl
      | @tail u w p edge ih =>
        obtain ⟨k, rfl⟩ := edge.1
        have ks := axis_in_face edge.2.1.2 edge.2.2.2 (i := k) rfl
        rw [← sides] at ks
        simp only [Finset.mem_insert, Finset.mem_singleton] at ks
        rcases ih with h | h <;> subst u
        · rcases ks with hk | hk | hk <;> subst k
          · exact (ga edge.2.2.1).elim
          · exact (gb edge.2.2.1).elim
          · exact .inr rfl
        · rcases ks with hk | hk | hk <;> subst k
          · exact (na edge.2.2.1).elim
          · exact (nb edge.2.2.1).elim
          · exact .inl (flip_cancel x d)
    rcases stays path with yx | yxd
    · exact ne yx.symm
    · change (CubeModel.row x ∆ CubeModel.row y).card = 2 at distance
      rw [yxd, row_flip', symmDiff_symmDiff_cancel_left, Finset.card_singleton] at distance
      omega
  exact .inr (.inr ⟨d, da, db, xd, yd, upper⟩)

theorem tooShort_of_shape {G : Vertex → Prop} {x y : Vertex} {a b : Axis}
    (ab : a ≠ b) (diff : CubeModel.row x ∆ CubeModel.row y = {a, b})
    (gx : G x) (gy : G y) (shape : ShortShape G x y a b) : TooShort G x y := by
  have yform := two_flip_of_diff ab diff
  have yform' : y = flip (flip x b) a := yform.trans (flip_comm x a b)
  rcases shape with ga | gb | ⟨d, _, _, xd, yd, upper⟩
  · exact ⟨2, by decide, (Trail.single ⟨⟨a, rfl⟩, gx, ga⟩).step ⟨⟨b, yform⟩, ga, gy⟩⟩
  · exact ⟨2, by decide, (Trail.single ⟨⟨b, rfl⟩, gx, gb⟩).step ⟨⟨a, yform'⟩, gb, gy⟩⟩
  have firstStep : Trail (Edge G) x (flip x d) 1 := Trail.single ⟨⟨d, rfl⟩, gx, xd⟩
  have lastStep : Edge G (flip y d) y := ⟨⟨d, (flip_cancel _ _).symm⟩, yd, gy⟩
  rcases upper with yes | yes
  · have mid : flip (flip (flip x d) a) b = flip y d := by
      rw [flip_comm x d a, flip_comm (flip x a) d b, ← yform]
    exact ⟨4, by decide, (((firstStep.step ⟨⟨a, rfl⟩, xd, yes⟩).step
      ⟨⟨b, mid.symm⟩, yes, yd⟩).step lastStep)⟩
  · have mid : flip (flip (flip x d) b) a = flip y d := by
      rw [flip_comm x d b, flip_comm (flip x b) d a, ← yform']
    exact ⟨4, by decide, (((firstStep.step ⟨⟨b, rfl⟩, xd, yes⟩).step
      ⟨⟨a, mid.symm⟩, yes, yd⟩).step lastStep)⟩

theorem tooShort_of_short {G : Vertex → Prop} {x y : Vertex}
    (distance : CubeModel.dist x y = 2) (short : CubeModel.Short G x y) :
    TooShort G x y := by
  have witness := short
  have ne : x ≠ y := by
    intro eq
    subst y
    simp [CubeModel.dist] at distance
  obtain ⟨_, _, _, path⟩ := short
  obtain ⟨_, first, _⟩ := path.cases_head.resolve_left ne
  obtain ⟨_, _, last⟩ := path.cases_tail.resolve_left ne.symm
  obtain ⟨a, b, ab, diff⟩ := Finset.card_eq_two.mp distance
  exact tooShort_of_shape ab diff first.2.1.1 last.2.2.1 (shape_of_short ab diff witness)

theorem short_iff_tooShort {G : Vertex → Prop} {x y : Vertex}
    (distance : CubeModel.dist x y = 2) :
    CubeModel.Short G x y ↔ TooShort G x y :=
  ⟨tooShort_of_short distance, short_of_tooShort distance⟩

end EightGeometry
