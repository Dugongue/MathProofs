import ObstructionInput
import Mathlib.Logic.Equiv.Fintype

open scoped symmDiff
open Relation

namespace CubeModel

open CoverFaces
variable {n : Nat}

structure Symmetry (n : Nat) where
  vertex : BitVec n ≃ BitVec n
  axes : Equiv.Perm (Fin n)
  difference : ∀ x y, row (vertex x) ∆ row (vertex y) = (row x ∆ row y).map axes.toEmbedding

noncomputable def rowEquiv (n : Nat) : BitVec n ≃ Finset (Fin n) :=
  Equiv.ofBijective row ⟨row_injective, row_surjective⟩

theorem perm_xor (e : Equiv.Perm (Fin n)) (s t : Vertex (Fin n)) :
    (s ∆ t).map e.toEmbedding = s.map e.toEmbedding ∆ t.map e.toEmbedding := by
  ext j
  obtain ⟨i, rfl⟩ := e.surjective j
  simp [Finset.mem_symmDiff]

private def translate (b : Vertex (Fin n)) : Equiv.Perm (Vertex (Fin n)) where
  toFun := fun s => b ∆ s
  invFun := fun s => b ∆ s
  left_inv := symmDiff_symmDiff_cancel_left b
  right_inv := symmDiff_symmDiff_cancel_left b

private def permRows (e : Equiv.Perm (Fin n)) : Equiv.Perm (Vertex (Fin n)) where
  toFun := fun s => s.map e.toEmbedding
  invFun := fun s => s.map e.symm.toEmbedding
  left_inv := by intro s; ext i; simp
  right_inv := by intro s; ext i; simp

noncomputable def affine (e : Equiv.Perm (Fin n)) (b : Vertex (Fin n)) : Symmetry n where
  vertex := ((rowEquiv n).trans ((permRows e).trans (translate b))).trans (rowEquiv n).symm
  axes := e
  difference := by
    intro x y
    change (rowEquiv n) ((rowEquiv n).symm (b ∆ (row x).map e.toEmbedding)) ∆
      (rowEquiv n) ((rowEquiv n).symm (b ∆ (row y).map e.toEmbedding)) = _
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply, perm_xor,
      symmDiff_comm b ((row x).map _), difference_chain]

@[simp] theorem affine_row (e : Equiv.Perm (Fin n)) (b : Vertex (Fin n)) (x : BitVec n) :
    row ((affine e b).vertex x) = b ∆ (row x).map e.toEmbedding :=
  (rowEquiv n).apply_symm_apply _

def Symmetry.symm (e : Symmetry n) : Symmetry n where
  vertex := e.vertex.symm
  axes := e.axes.symm
  difference := by
    intro x y
    have h := e.difference (e.vertex.symm x) (e.vertex.symm y)
    rw [e.vertex.apply_symm_apply, e.vertex.apply_symm_apply] at h
    rw [h]
    ext i
    simp

theorem Symmetry.flip_map (e : Symmetry n) (x : BitVec n) (i : Fin n) :
    e.vertex (flip x i) = flip (e.vertex x) (e.axes i) := by
  have h := e.difference x (flip x i)
  rw [row_flip, symmDiff_symmDiff_cancel_left, Finset.map_singleton] at h
  change row (e.vertex x) ∆ row (e.vertex (flip x i)) = {e.axes i} at h
  apply row_injective
  rw [row_flip, ← h, symmDiff_symmDiff_cancel_left]

theorem Symmetry.face_map (e : Symmetry n) {a x : BitVec n} {s : Vertex (Fin n)} :
    OnFace (row (e.vertex a)) (s.map e.axes.toEmbedding) (row (e.vertex x)) ↔ OnFace (row a) s (row x) := by
  simp [OnFace, e.difference, Finset.map_subset_map]

theorem Symmetry.dist_map (e : Symmetry n) (x y : BitVec n) : dist (e.vertex x) (e.vertex y) = dist x y := by
  simp [dist, e.difference]

theorem Symmetry.reach_map (e : Symmetry n) {G H : BitVec n → Prop}
    (map : ∀ x, G x → H (e.vertex x)) {x y : BitVec n} (p : ReflTransGen (PhaseEdge G) x y) :
    ReflTransGen (PhaseEdge H) (e.vertex x) (e.vertex y) := by
  induction p with
  | refl => exact .refl
  | @tail u v p d ih =>
    obtain ⟨⟨i, rfl⟩, gu, gv⟩ := d
    exact ih.tail ⟨⟨e.axes i, e.flip_map _ _⟩, map _ gu, map _ gv⟩

theorem Symmetry.short_map (e : Symmetry n) {G H : BitVec n → Prop}
    (map : ∀ x, G x → H (e.vertex x)) {x y : BitVec n} (p : Short G x y) :
    Short H (e.vertex x) (e.vertex y) := by
  obtain ⟨t, ht, fy, path⟩ := p
  exact ⟨t.map e.axes.toEmbedding, by simpa, e.face_map.mpr fy,
    e.reach_map (fun u h => ⟨map u h.1, e.face_map.mpr h.2⟩) path⟩

theorem Symmetry.square_pullback (e : Symmetry 8) {G : BitVec 8 → Prop}
    (square : EightGeometry.SquareRule G) : EightGeometry.SquareRule (fun x => G (e.vertex x)) := by
  intro x i j ne nx yi yj yij k
  change ¬ G (e.vertex x) at nx
  change G (e.vertex (flip x i)) at yi
  change G (e.vertex (flip x j)) at yj
  change G (e.vertex (flip (flip x i) j)) at yij
  change G (e.vertex (flip x k))
  simp only [e.flip_map] at yi yj yij ⊢
  exact square _ _ _ (fun eq => ne (e.axes.injective eq)) nx yi yj yij _

theorem Symmetry.proper_pullback (e : Symmetry n) {G : BitVec n → Prop}
    (proper : ∀ a s, s ≠ Finset.univ → Good (Slice G a s)) :
    ∀ a s, s ≠ Finset.univ → Good (Slice (fun x => G (e.vertex x)) a s) := by
  intro a s hs x y d p
  let t := s.map e.axes.toEmbedding
  have ht : t ≠ Finset.univ := by
    intro eq
    apply hs
    apply Finset.eq_univ_of_forall
    intro i
    have h : e.axes i ∈ t := by rw [eq]; exact Finset.mem_univ _
    simpa [t] using h
  have q := e.reach_map (H := Slice G (e.vertex a) t) (fun u hu => ⟨hu.1,e.face_map.mpr hu.2⟩) p
  have h := proper (e.vertex a) t ht (e.vertex x) (e.vertex y) ((e.dist_map x y).trans d) q
  have h' := e.symm.short_map (H := Slice (fun x => G (e.vertex x)) a s) (fun u hu => by
    refine ⟨?_, ?_⟩
    · simpa [Symmetry.symm] using hu.1
    · have f := e.symm.face_map.mpr hu.2
      have hback : t.map e.axes.symm.toEmbedding = s := by
        ext i
        simp [t]
      simpa only [Symmetry.symm, e.vertex.symm_apply_apply, hback] using f) h
  simpa [Symmetry.symm] using h'

end CubeModel

namespace EightBridge

open CoverFaces CubeModel

theorem PhaseObstruction.pullback {G : BitVec 8 → Prop} {x y : BitVec 8}
    (h : PhaseObstruction G x y) (e : Symmetry 8) :
    PhaseObstruction (fun u => G (e.vertex u)) (e.vertex.symm x) (e.vertex.symm y) := by
  have proper := e.proper_pullback h.proper
  have d := (e.symm.dist_map x y).trans h.distTwo
  have p := e.symm.reach_map (H := fun u => G (e.vertex u)) (fun u hu => by
    simpa [Symmetry.symm] using hu) h.path
  have bad : ¬ CubeModel.Short (fun u => G (e.vertex u)) (e.vertex.symm x) (e.vertex.symm y) := by
    intro h'
    exact h.notShort (by simpa using e.short_map (fun _ hx => hx) h')
  exact ⟨e.square_pullback h.square, e.square_pullback h.squareOpposite, proper, d, p, bad,
    all_active_of_minimal proper d p bad⟩

theorem pair_frame {x y : BitVec 8} (d : CubeModel.dist x y = 2) :
    ∃ t : Symmetry 8, t.vertex 0 = x ∧ t.vertex 3 = y := by
  obtain ⟨i, j, ne, diff⟩ := Finset.card_eq_two.mp d
  let src : Fin 2 → Fin 8 := fun a => if a = 0 then 0 else 1
  let dst : Fin 2 → Fin 8 := fun a => if a = 0 then i else j
  have si : Function.Injective src := by decide
  have di : Function.Injective dst := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp_all [dst]
  obtain ⟨e, he⟩ := Equiv.Perm.exists_extending_pair src dst si di
  let t := affine e (row x)
  have hx : t.vertex 0 = x := by
    apply row_injective
    have zero : row (0 : BitVec 8) = ∅ := by decide
    change row ((affine e (row x)).vertex (0 : BitVec 8)) = row x
    rw [affine_row, zero, Finset.map_empty]
    simp
  have hy : t.vertex 3 = y := by
    apply row_injective
    have two : row (3 : BitVec 8) = {0,1} := by decide
    have hi : e 0 = i := he 0
    have hj : e 1 = j := he 1
    simpa only [t, affine_row, two, Finset.map_insert, Finset.map_singleton,
      Equiv.coe_toEmbedding, hi, hj, ← diff, symmDiff_symmDiff_cancel_left]
  exact ⟨t, hx, hy⟩

theorem normalize_pair {G : BitVec 8 → Prop} {x y : BitVec 8}
    (h : PhaseObstruction G x y) : ∃ H, PhaseObstruction H 0 3 := by
  obtain ⟨t, hx, hy⟩ := pair_frame h.distTwo
  have pulled := h.pullback t
  rw [← hx, ← hy, t.vertex.symm_apply_apply, t.vertex.symm_apply_apply] at pulled
  exact ⟨_, pulled⟩

end EightBridge
