import ProperSound

open scoped symmDiff
open Relation
open CoverFaces

namespace ObstructionNine
open ProperCertificate

private theorem red_odd : ∀ z, red z → z.card % 2 = 1 := fun _ hz => hz.1

private theorem endpoints_of_trace {R : Row → Prop} {x y : Row}
    (p : ReflTransGen (Neighbor R) x y) (hne : x ≠ y) : R x ∧ R y := by
  have ep {z} (p : ReflTransGen (Neighbor R) x z) : x = z ∨ R x ∧ R z := by
    induction p with
    | refl => exact Or.inl rfl
    | @tail u v _ h ih =>
      rcases ih with eq | hx
      · have hx : R x := by rw [eq]; exact h.1
        exact Or.inr ⟨hx, h.2.1⟩
      · exact Or.inr ⟨hx.1, h.2.1⟩
  exact (ep p).resolve_left hne

private theorem distinct_of_two {x y : Row} (h : (x ∆ y).card = 2) : x ≠ y := by
  rintro rfl
  simp at h

private theorem other_middle {x y : Row} (d : (x ∆ y).card = 2) {j : Axis}
    (hj : j ∈ x ∆ y) : ∃ k ∈ x ∆ y, y ∆ {j} = x ∆ {k} := by
  obtain ⟨a,b,ne,he⟩ := Finset.card_eq_two.mp d
  have yform : y = x ∆ ({a,b} : Row) := by rw [← he,symmDiff_symmDiff_cancel_left]
  have e : j = a ∨ j = b := by simpa [he] using hj
  rcases e with eq | eq
  · subst j
    refine ⟨b,by simp [he],?_⟩
    have pair : ({a,b} : Row) ∆ {a} = {b} := by
      ext l
      simp only [Finset.mem_symmDiff,Finset.mem_insert,Finset.mem_singleton]
      grind
    rw [yform,symmDiff_assoc,pair]
  · subst j
    refine ⟨a,by simp [he],?_⟩
    have pair : ({a,b} : Row) ∆ {b} = {a} := by
      ext l
      simp only [Finset.mem_symmDiff,Finset.mem_insert,Finset.mem_singleton]
      grind
    rw [yform,symmDiff_assoc,pair]

theorem proper_red_bridge {base free x y : Row}
    (path : ReflTransGen (Neighbor (Slice red base free)) x y)
    (dist : (x ∆ y).card = 2) :
    Short (Slice red base free) x y := by
  obtain ⟨hx,hy⟩ := endpoints_of_trace path (distinct_of_two dist)
  exact odd_fiber_short red_odd hx hy dist

theorem proper_blue_bridge {base free x y : Row} (proper : free ≠ Finset.univ)
    (path : ReflTransGen (Neighbor (Slice blue base free)) x y)
    (dist : (x ∆ y).card = 2) :
    Short (Slice blue base free) x y := by
  classical
  by_contra bad
  have E := distinct_of_two dist
  obtain ⟨hx,hy⟩ := endpoints_of_trace path E
  obtain ⟨p,q,pp,qq,trace⟩ := blue_trace_red_parents (R := red) path E
  obtain ⟨⟨rp,pface⟩,i,ifree,pi⟩ := pp
  obtain ⟨⟨rq,qface⟩,j,jfree,qj⟩ := qq
  have rip : red (x ∆ {i}) := by rwa [← pi]
  have rjq : red (y ∆ {j}) := by rwa [← qj]
  have iout : i ∉ x ∆ y := fun h => bad (blue_short_of_red_middle hx hy dist h rip)
  have jout : j ∉ x ∆ y := by
    intro h
    obtain ⟨k,hk,eq⟩ := other_middle dist h
    have r : red (x ∆ {k}) := by simpa only [eq] using rjq
    exact bad (blue_short_of_red_middle hx hy dist hk r)
  have ne : i ≠ j := by
    rintro rfl
    exact bad (blue_short_of_red_helper red_odd hx hy dist ifree rip rjq)
  have equation : p ∆ q = (x ∆ y) ∆ ({i,j} : Row) := by
    rw [pi,qj]
    ext k
    simp only [Finset.mem_symmDiff,Finset.mem_insert,Finset.mem_singleton]
    grind
  have dis : Disjoint (x ∆ y) ({i,j} : Row) := by
    refine Finset.disjoint_left.mpr ?_
    intro k hk hd
    simp only [Finset.mem_insert,Finset.mem_singleton] at hd
    rcases hd with rfl | rfl
    · exact iout hk
    · exact jout hk
  rw [Finset.symmDiff_eq_union dis] at equation
  have pdist : (p ∆ q).card = 4 := by
    rw [equation, Finset.card_union_of_disjoint dis, dist, Finset.card_pair ne]
  have ip : i ∈ p ∆ q := by simp [equation]
  have jp : j ∈ p ∆ q := by simp [equation]
  obtain ⟨pm,hpm,ep⟩ := support_row rp
  obtain ⟨qm,hqm,eq⟩ := support_row rq
  have faces : OnFace base free (row pm) := by simpa only [ep] using pface
  have tr : ReflTransGen (Neighbor (Slice red base free)) (row pm) (row qm) := by
    simpa only [ep,eq] using trace
  have xform : row pm ∆ {i} = x := by rw [ep,pi,symmDiff_symmDiff_cancel_right]
  have yform : row qm ∆ {j} = y := by rw [eq,qj,symmDiff_symmDiff_cancel_right]
  have choices := classify_sound hpm hqm ne
    (by simpa only [ep,eq] using pdist)
    (by simpa only [ep,eq] using ip)
    (by simpa only [ep,eq] using jp)
  have readDir (k : Axis) : (diagonal pm qm).testBit k.val = true ↔ k ∈ p ∆ q := by
    rw [← row_mem, diagonal, row_xor,ep,eq]
  have excludeHelper (k : Axis) (h : helper supportMask pm qm i j k = true) : k ∉ free := by
    intro kf
    have r := helper_sound hpm hqm h
    rw [xform,yform] at r
    exact bad (blue_short_of_red_helper red_odd hx hy dist kf r.1 r.2)
  simp only [classifies, Bool.or_eq_true, or_assoc] at choices
  rcases choices with core | marked | allOut
  · obtain ⟨k,_,hk⟩ := List.any_eq_true.mp core
    have hd : (diagonal pm qm).testBit k.val = true ∧ helper supportMask pm qm i j k = true := by
      simpa only [Bool.and_eq_true] using hk
    exact excludeHelper k hd.2 (face_pair pface qface ((readDir k).mp hd.1))
  · obtain ⟨k,_,hk⟩ := List.any_eq_true.mp marked
    have hd : helper supportMask pm qm i j k = true ∧ containsCut witnessCuts pm qm k = true := by
      simpa only [Bool.and_eq_true] using hk
    exact ProperCertificate.cut_blocks hpm hqm faces (excludeHelper k hd.1) hd.2 tr
  · have missing : ∃ k : Axis, k ∉ free := by
      by_contra h
      apply proper
      apply Finset.eq_univ_of_forall
      intro k
      by_contra hk
      exact h ⟨k,hk⟩
    obtain ⟨k,kout⟩ := missing
    have a := List.all_eq_true.mp allOut k (by simp [ProperCertificate.coords])
    have hs : (diagonal pm qm).testBit k.val = true ∨ containsCut witnessCuts pm qm k = true := by
      simpa only [Bool.or_eq_true] using a
    have hc := hs.resolve_left (fun h => kout (face_pair pface qface ((readDir k).mp h)))
    exact ProperCertificate.cut_blocks hpm hqm faces kout hc tr

def BridgeGood (S : Row → Prop) : Prop :=
  ∀ x y, ReflTransGen (Neighbor S) x y → (x ∆ y).card = 2 → Short S x y

theorem nine_proper_faces (base free : Row) (proper : free ≠ Finset.univ) :
    BridgeGood (Slice red base free) ∧ BridgeGood (Slice blue base free) :=
  ⟨fun _ _ p d => proper_red_bridge p d, fun _ _ p d => proper_blue_bridge proper p d⟩

theorem nine_face_minimal :
    CoverBridge.DeltaThrough 3 red ∧ CoverBridge.DeltaThrough 3 blue ∧
    (∀ base free : Row, free ≠ Finset.univ →
      BridgeGood (Slice red base free) ∧ BridgeGood (Slice blue base free)) ∧
    ¬ BridgeGood blue := by
  obtain ⟨pth,d,no⟩ := nine_bridge_failure
  exact ⟨nine_local_hypotheses.1,nine_local_hypotheses.2,nine_proper_faces,
    fun h => no (h _ _ pth d)⟩

end ObstructionNine
