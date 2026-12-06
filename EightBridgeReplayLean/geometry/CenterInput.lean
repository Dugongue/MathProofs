import GeodesicInput
import ExitFrame

open Relation

namespace EightBridge

open EightGeometry

structure CenterObstruction (G : BitVec 8 → Prop) (k : Nat) : Prop where
  original : PhaseObstruction G 0 3
  core : CoreLabel G
  center : Trail (Edge G) 4 11 k
  length : 12 ≤ k
  minimum : GloballyMinimal G (ShortPair G) (k + 2)
  allPorts : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j)

theorem shortest_center_input (h : FaceMinimalObstruction 8) :
    ∃ G k, CenterObstruction G k := by
  obtain ⟨R,x,y,p⟩ := phase_obstruction_of_obstruction_eight h
  obtain ⟨u,v,l,obstruction,path,minimum⟩ := shortest_bad_exists p
  have hlo := obstruction_length obstruction path
  let k := l - 2
  have eq : l = k + 2 := by dsimp [k]; omega
  rw [eq] at path minimum
  obtain ⟨t,tx,ty⟩ := pair_frame obstruction.distTwo
  let H := fun z => R (t.vertex z)
  have hp : PhaseObstruction H 0 3 := by
    have pulled := obstruction.pullback t
    rw [← tx, ← ty, t.vertex.symm_apply_apply, t.vertex.symm_apply_apply] at pulled
    exact pulled
  have walk : Trail (Edge H) 0 3 (k + 2) := by
    have map := trail_push t.symm (H := H) (fun z hz => by simpa [H,CubeModel.Symmetry.symm] using hz) path
    rw [← tx, ← ty] at map
    simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using map
  obtain ⟨a,b,first,center,last⟩ := trail_has_ends walk
  obtain ⟨i,ai⟩ := first.1
  obtain ⟨j,bj⟩ := unit_reverse last.1
  have hi : H (flip 0 i) := ai ▸ first.2.2
  have hj : H (flip 3 j) := bj ▸ last.2.1
  obtain ⟨i0,i1,j0,j1,ij⟩ := disjoint_exit_axes hp first.2.1 last.2.2 hi hj
  obtain ⟨s,s0,s3,s4,s11⟩ := exit_frame i0 i1 j0 j1 ij
  let G := fun z => H (s.vertex z)
  have original : PhaseObstruction G 0 3 := by
    have pulled := hp.pullback s
    rw [← s0, ← s3, s.vertex.symm_apply_apply, s.vertex.symm_apply_apply] at pulled
    exact pulled
  have start : Edge G 0 4 := by
    refine ⟨⟨2, by decide⟩, ?_, ?_⟩
    · change H (s.vertex (0 : BitVec 8)); rw [s0]; exact first.2.1
    · change H (s.vertex (4 : BitVec 8)); rw [s4]; exact hi
  have finish : Edge G 11 3 := by
    refine ⟨⟨3, by decide⟩, ?_, ?_⟩
    · change H (s.vertex (11 : BitVec 8)); rw [s11]; exact hj
    · change H (s.vertex (3 : BitVec 8)); rw [s3]; exact last.2.2
  have spine : Trail (Edge G) 4 11 k := by
    have map := trail_push s.symm (H := G) (fun z hz => by simpa [G,CubeModel.Symmetry.symm] using hz) center
    rw [ai, bj, ← s4, ← s11] at map
    simpa only [CubeModel.Symmetry.symm,Equiv.symm_apply_apply] using map
  have core := core_of_normalized_exits original start.2.1 finish.2.2 start.2.2 finish.2.1
  have min := minimum_pullback s (minimum_pullback t minimum)
  have long : 12 ≤ k := by omega
  refine ⟨G,k,original,core,spine,long,min,?_⟩
  apply offmatching_bad core spine start finish (by omega)
  · exact fun n q => min 0 3 n (bad_iff.mpr ⟨original.distTwo,original.path,original.notShort⟩) q
  · exact fun _ _ sh => tooShort_of_short sh.1 sh.2

theorem CenterObstruction.ports_no_proper {G : BitVec 8 → Prop} {k : Nat} (h : CenterObstruction G k)
    {i j : Fin 4} (ne : i ≠ j) (base : BitVec 8) (s : Finset (Fin 8)) (proper : s ≠ Finset.univ) :
    ¬ Reach (CubeModel.Slice G base s) (leftPort i) (rightPort j) := by
  intro path
  obtain ⟨d, _, bad⟩ := bad_iff.mp (h.allPorts i j ne)
  obtain ⟨t, ht, face, q⟩ := h.original.proper base s proper _ _ d path
  exact bad ⟨t, ht, face, ReflTransGen.mono (fun _ _ e => ⟨e.1,
    ⟨e.2.1.1.1,e.2.1.2⟩, ⟨e.2.2.1.1,e.2.2.2⟩⟩) _ _ q⟩

theorem CenterObstruction.radial {G : BitVec 8 → Prop} {k : Nat} (h : CenterObstruction G k)
    {w : BitVec 8} {r s : Nat} (len : k = r + s)
    (fore : Trail (Edge G) 4 w r) (aft : Trail (Edge G) w 11 s) :
    (∀ i, ExactDistance G (leftPort i) w (r + 1)) ∧
    (∀ i, ExactDistance G (rightPort i) w (s + 1)) :=
  radial_distances h.core fore aft h.allPorts (len ▸ h.minimum)

theorem CenterObstruction.opposite_edge_far {G : BitVec 8 → Prop} {k : Nat} (h : CenterObstruction G k)
    {u v z : BitVec 8} (hu : ¬ G u) (hv : ¬ G v) (edge : Unit u v) (c : Chosen G 0 z) :
    ¬ NearTwo z u ∧ ¬ NearTwo z v :=
  ⟨opposite_edge_avoids h.original.square h.original.active c hu hv edge,
    opposite_edge_avoids h.original.square h.original.active c hv hu (unit_reverse edge)⟩

end EightBridge
