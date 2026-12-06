import CenterInput
import Prefix
import RadiusMap

namespace EightBridge

open EightGeometry
open CoreTileLean (distance adj)

private theorem boundary {G : BitVec 8 → Prop} {x y : BitVec 8} (cx : Chosen G 0 x)
    (off : ¬ Chosen G 0 y) (e : EightGeometry.Unit x y) : Hole G 0 y := ⟨off,x,cx,e⟩

private theorem force_of_hole {G : BitVec 8 → Prop} (sq : SquareRule G) (active : AllActive G 0)
    {x y z : BitVec 8} (cx : Chosen G 0 x) (hz : Hole G 0 z) (xy : EightGeometry.Unit x y) (zy : EightGeometry.Unit z y) :
    Chosen G 0 y := by
  obtain ⟨j, rfl⟩ := zy
  exact chosen_extend cx xy (hole_is_isolated sq active hz j)

private theorem direct_prefix {G : BitVec 8 → Prop} {k : Nat} (h : CenterObstruction G k) :
    ∃ a b : Fin 8, 4 ≤ a.val ∧ 4 ≤ b.val ∧ a ≠ b ∧
      Chosen G 0 (flip 4 a) ∧ Chosen G 0 (flip (flip 4 a) b) := by
  have eq : k = k - 2 + 2 := by have := h.length; omega
  have p := h.center
  rw [eq] at p
  obtain ⟨u,v,e,middle,last⟩ := trail_has_ends p
  have ml : 2 ≤ k - 2 := by have := h.length; omega
  have eq' : k - 2 = k - 2 - 2 + 2 := by omega
  rw [eq'] at middle
  obtain ⟨w,z,f,rest,g⟩ := trail_has_ends middle
  have tailW := (rest.step g).step last
  have tailU := (Trail.single f).append tailW
  have iru := (h.radial (by have := h.length; omega) (Trail.single e) tailU).1
  have irw := (h.radial (by have := h.length; omega) ((Trail.single e).step f) tailW).1
  obtain ⟨a,b,ha,hb,ne,eu,ew⟩ := first_two_external e f (fun i => (h.core.left i).1)
    (fun i _ q => (iru i).2 _ q) (fun i _ q => (irw i).2 _ q)
  exact ⟨a,b,ha,hb,ne,eu ▸ chosen_extend h.core.p e.1 e.2.2,
    ew ▸ chosen_extend (chosen_extend h.core.p e.1 e.2.2) f.1 f.2.2⟩

private theorem case_two {G : BitVec 8 → Prop} (sq : SquareRule G) (active : AllActive G 0)
    (c0 : Chosen G 0 0) (off : ∀ x, distance x 112 ≤ 2 ∨ distance x 240 ≤ 2 → ¬ Chosen G 0 x)
    {a b : Fin 8} (ha : 4 ≤ a.val) (hb : 4 ≤ b.val) (ne : a ≠ b)
    (c2 : Chosen G 0 (flip (flip 4 a) b)) : False := by
  have test : ∀ a b : Fin 8, 4 ≤ a.val → 4 ≤ b.val → a ≠ b →
      distance (flip (flip 4 a) b) 112 ≤ 2 ∨
      ∃ d : Fin 8, distance (flip 0 d) 112 ≤ 2 ∧
        distance (flip (flip 0 a) b) 240 ≤ 2 ∧
        adj (flip 0 d) (flip (flip 0 a) b) = true ∧
        adj (flip (flip 4 a) b) (flip (flip 0 a) b) = true := by decide
  rcases test a b ha hb ne with near | ⟨d, r1, r2, step, axis⟩
  · exact off _ (Or.inl near) c2
  · have bd := boundary c0 (off _ (Or.inl r1)) (⟨d,rfl⟩ : EightGeometry.Unit 0 (flip 0 d))
    have bh := boundary c2 (off _ (Or.inr r2)) (unit_of_adj axis)
    exact hole_independent sq active bd bh (unit_of_adj step)

private theorem case_seven {G : BitVec 8 → Prop} (sq : SquareRule G) (active : AllActive G 0)
    (core : CoreLabel G) (off : ∀ x, distance x 240 ≤ 2 ∨ distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {a b : Fin 8} (ha : 4 ≤ a.val) (hb : 4 ≤ b.val) (ne : a ≠ b)
    (c2 : Chosen G 0 (flip (flip 4 a) b)) : False := by
  let z := flip (flip 0 a) b
  have test : ∀ a b : Fin 8, 4 ≤ a.val → 4 ≤ b.val → a ≠ b →
      distance (flip (flip 0 a) b) 240 ≤ 2 ∧ distance (flip (flip (flip 0 a) b) 0) 241 ≤ 2 ∧
      adj (flip (flip 4 a) b) (flip (flip 0 a) b) = true ∧
      adj (flip 1 a) (flip (flip (flip 0 a) b) 0) = true := by decide
  obtain ⟨r0,r1,e,f⟩ := test a b ha hb ne
  have hz : Hole G 0 z := boundary c2 (off _ (Or.inl r0)) (unit_of_adj e)
  have c0 : Chosen G 0 0 := core.left 2
  have ce := force_of_hole sq active c0 hz (⟨a,rfl⟩ : EightGeometry.Unit 0 (flip 0 a))
    (⟨b,(flip_cancel (flip 0 a) b).symm⟩ : EightGeometry.Unit z (flip 0 a))
  have hf : EightGeometry.Unit (flip 0 a) (flip 1 a) := by
    refine ⟨0,?_⟩
    change flip (flip 0 0) a = flip (flip 0 a) 0
    exact flip_comm 0 0 a
  have cf := force_of_hole sq active ce core.h1 hf (⟨a,rfl⟩ : EightGeometry.Unit 1 (flip 1 a))
  have hw := boundary cf (off _ (Or.inr r1)) (unit_of_adj f)
  exact hole_independent sq active hz hw ⟨0,rfl⟩

theorem direct_opposite_edge_excluded {G : BitVec 8 → Prop} {k : Nat} (h : CenterObstruction G k)
    {u v : BitVec 8}
    (case : (u,v) = (116,244) ∨ (u,v) = (112,240) ∨ (u,v) = (116,112) ∨
      (u,v) = (244,240) ∨ (u,v) = (240,241))
    (nu : ¬ G u) (nv : ¬ G v) (edge : EightGeometry.Unit u v) : False := by
  have sq := h.original.square
  have active := h.original.active
  have off := radius_avoid sq active nu nv edge
  have c0 : Chosen G 0 0 := h.core.left 2
  obtain ⟨a,b,ha,hb,ne,c1,c2⟩ := direct_prefix h
  rcases case with e | e | e | e | e <;> injection e with hu hv <;> subst u <;> subst v
  · have test : ∀ a b : Fin 8, 4 ≤ a.val → 4 ≤ b.val → a ≠ b →
        distance (flip 4 a) 116 ≤ 2 ∨ distance (flip (flip 4 a) b) 244 ≤ 2 := by decide
    exact (test a b ha hb ne).elim (fun r => off _ (Or.inl r) c1) (fun r => off _ (Or.inr r) c2)
  · exact case_two sq active c0 off ha hb ne c2
  · have h16 : Hole G 0 16 := boundary c0 (off _ (Or.inr (by decide))) ⟨4,by decide⟩
    have h20 : Hole G 0 20 := boundary h.core.p (off _ (Or.inl (by decide))) ⟨4,by decide⟩
    exact hole_independent sq active h16 h20 ⟨2,by decide⟩
  · have test : ∀ a b : Fin 8, 4 ≤ a.val → 4 ≤ b.val → a ≠ b →
        distance (flip (flip 4 a) b) 244 ≤ 2 := by decide
    exact off _ (Or.inl (test a b ha hb ne)) c2
  · exact case_seven sq active h.core off ha hb ne c2

end EightBridge
