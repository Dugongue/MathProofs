# Lean proof of the nine-coordinate face-minimal obstruction

Save as NineFaceMinimal.lean in a Lean 4 project with Mathlib. Run lake env lean NineFaceMinimal.lean. The independently audited main declarations are ObstructionNine.nine_proper_faces and ObstructionNine.nine_face_minimal.

~~~~lean
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation
import Mathlib.Tactic.Tauto
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.FinCases

open scoped symmDiff
open Relation

namespace CoverFaces

variable {I : Type*} [DecidableEq I]
abbrev Vertex (I : Type*) := Finset I

def OnFace (a s x : Vertex I) : Prop := x ∆ a ⊆ s
def Slice (R : Vertex I → Prop) (a s : Vertex I) : Vertex I → Prop :=
  fun x => R x ∧ OnFace a s x

def Neighbor (R : Vertex I → Prop) (x y : Vertex I) : Prop :=
  R x ∧ R y ∧ ∃ i j, i ≠ j ∧ x ∆ y = {i,j} ∧
    (¬ R (x ∆ {i}) ∨ ¬ R (x ∆ {j}))

def Short (R : Vertex I → Prop) (x y : Vertex I) : Prop :=
  (x ∆ y).card = 2 ∧ ∃ s, s.card ≤ 3 ∧
    OnFace x s x ∧ OnFace x s y ∧ ReflTransGen (Neighbor (Slice R x s)) x y

def LocalLaws (R : Vertex I → Prop) : Prop :=
  ∀ a s, s.card ≤ 6 →
    (∀ x y, OnFace a s x → OnFace a s y →
      ReflTransGen (Neighbor (Slice R a s)) x y → (x ∆ y).card = 2 → Short R x y) ∧
    (∀ x y i, OnFace a s x → OnFace a s y →
      ReflTransGen (Neighbor (Slice R a s)) x y → i ∈ x ∆ y →
      ∃ w, OnFace a s w ∧ ReflTransGen (Neighbor (Slice R a s)) x w ∧
        ReflTransGen (Neighbor (Slice R a s)) w y ∧ (x ∆ w).card = 2 ∧
        i ∈ x ∆ w ∧ x ∆ w ⊆ x ∆ y)

def RewriteLaws (R : Vertex I → Prop) : Prop :=
  (∀ x u y, Short R x u → Short R u y →
    (∃ i, i ∈ x ∆ u ∧ i ∈ u ∆ y) → x = y ∨ Short R x y) ∧
  (∀ x u y i, Short R x u → Short R u y → i ∈ u ∆ y →
    (∀ j, ¬ (j ∈ x ∆ u ∧ j ∈ u ∆ y)) →
    ∃ w, Short R x w ∧ Short R w y ∧ i ∈ x ∆ w)

theorem difference_chain (x y z : Vertex I) : (x ∆ y) ∆ (y ∆ z) = x ∆ z := by
  rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left]

theorem face_refl (x s : Vertex I) : OnFace x s x := by simp [OnFace]

theorem face_pair {a s x y : Vertex I}
    (hx : OnFace a s x) (hy : OnFace a s y) : x ∆ y ⊆ s := by
  rw [← difference_chain x a y, symmDiff_comm a y]
  exact Finset.symmDiff_subset_union.trans (Finset.union_subset hx hy)

theorem face_flip {a s x : Vertex I} {i : I}
    (hx : OnFace a s x) (hi : i ∈ s) : OnFace a s (x ∆ {i}) := by
  unfold OnFace
  rw [symmDiff_right_comm]
  exact Finset.symmDiff_subset_union.trans
    (Finset.union_subset hx (Finset.singleton_subset_iff.mpr hi))

private theorem neighbor_transfer {R : Vertex I → Prop} {a s b t x y : Vertex I}
    (contain : ∀ v, OnFace a s v → OnFace b t v)
    (e : Neighbor (Slice R a s) x y) : Neighbor (Slice R b t) x y := by
  obtain ⟨⟨rx,xs⟩,⟨ry,ys⟩,i,j,hij,hpair,hbad⟩ := e
  have hi : i ∈ s := face_pair xs ys (by simp [hpair])
  have hj : j ∈ s := face_pair xs ys (by simp [hpair])
  refine ⟨⟨rx,contain _ xs⟩,⟨ry,contain _ ys⟩,i,j,hij,hpair,?_⟩
  rcases hbad with h|h
  · exact Or.inl (fun hh => h ⟨hh.1,face_flip xs hi⟩)
  · exact Or.inr (fun hh => h ⟨hh.1,face_flip xs hj⟩)

theorem short_of_neighbor {R : Vertex I → Prop} {x y : Vertex I}
    (e : Neighbor R x y) : Short R x y := by
  obtain ⟨rx,ry,i,j,hij,hpair,hbad⟩ := e
  have hc : (x ∆ y).card = 2 := by simp [hpair,hij]
  have hy : OnFace x (x ∆ y) y := by simp [OnFace, symmDiff_comm y x]
  refine ⟨hc,x ∆ y,by omega,face_refl _ _,hy,.single ?_⟩
  refine ⟨⟨rx,face_refl _ _⟩,⟨ry,hy⟩,i,j,hij,hpair,?_⟩
  exact hbad.imp (fun h hs => h hs.1) (fun h hs => h hs.1)

theorem join_short {R : Vertex I → Prop} {x u y : Vertex I}
    (eu : Short R x u) (ey : Short R u y) :
    ∃ s : Vertex I, s.card ≤ 6 ∧ OnFace u s x ∧ OnFace u s y ∧
      ReflTransGen (Neighbor (Slice R u s)) x y := by
  obtain ⟨_,a,ha,xa,ua,pu⟩ := eu
  obtain ⟨_,b,hb,ub,yb,py⟩ := ey
  let s := a ∪ b
  have A : ∀ v, OnFace x a v → OnFace u s v := by
    intro v hv
    exact (face_pair hv ua).trans Finset.subset_union_left
  have B : ∀ v, OnFace u b v → OnFace u s v :=
    fun _ h => h.trans Finset.subset_union_right
  exact ⟨s,le_trans (Finset.card_union_le a b) (Nat.add_le_add ha hb),
    A _ xa,B _ yb,(ReflTransGen.mono (fun _ _ => neighbor_transfer A) _ _ pu).trans
      (ReflTransGen.mono (fun _ _ => neighbor_transfer B) _ _ py)⟩

private theorem card_xor (a b : Vertex I) :
    (a ∆ b).card = (a.card - (a ∩ b).card) + (b.card - (a ∩ b).card) := by
  rw [Finset.symmDiff_def, Finset.card_union_of_disjoint, Finset.card_sdiff,
    Finset.card_sdiff, Finset.inter_comm b a]
  exact Finset.disjoint_left.mpr fun _ h1 h2 =>
    (Finset.mem_sdiff.mp h1).2 (Finset.mem_sdiff.mp h2).1

theorem neighbor_parity {R : Vertex I → Prop} {x y : Vertex I} (e : Neighbor R x y) :
    x.card % 2 = y.card % 2 := by
  have hc := card_xor x y
  have h2 := (short_of_neighbor e).1
  have hx : (x ∩ y).card ≤ x.card := Finset.card_le_card Finset.inter_subset_left
  have hy : (x ∩ y).card ≤ y.card := Finset.card_le_card Finset.inter_subset_right
  omega

theorem component_parity {R : Vertex I → Prop} {x y : Vertex I}
    (p : ReflTransGen (Neighbor R) x y) : x.card % 2 = y.card % 2 := by
  induction p with
  | refl => rfl
  | tail _ h ih => exact ih.trans (neighbor_parity h)

theorem shortcut {R : Vertex I → Prop} (L : LocalLaws R) {x u y : Vertex I}
    (eu : Short R x u) (ey : Short R u y)
    (h : ∃ i, i ∈ x ∆ u ∧ i ∈ u ∆ y) : x = y ∨ Short R x y := by
  obtain ⟨i,hi,hj⟩ := h
  have hn : 0 < ((x ∆ u) ∩ (u ∆ y)).card :=
    Finset.card_pos.mpr ⟨i,Finset.mem_inter.mpr ⟨hi,hj⟩⟩
  have ha := eu.1
  have hb := ey.1
  have hc := card_xor (x ∆ u) (u ∆ y)
  rw [difference_chain] at hc
  have hzero : (x ∆ y).card = 0 ∨ (x ∆ y).card = 2 := by omega
  rcases hzero with h0|h2
  · exact Or.inl (Finset.symmDiff_eq_empty.mp (Finset.card_eq_zero.mp h0))
  · obtain ⟨s,hs,hx,hy,p⟩ := join_short eu ey
    exact Or.inr ((L u s hs).1 x y hx hy p h2)

theorem reorder {R : Vertex I → Prop} (L : LocalLaws R) {x u y : Vertex I}
    (eu : Short R x u) (ey : Short R u y) (i : I) (hi : i ∈ u ∆ y)
    (disj : ∀ j, ¬ (j ∈ x ∆ u ∧ j ∈ u ∆ y)) :
    ∃ w, Short R x w ∧ Short R w y ∧ i ∈ x ∆ w := by
  have hD : Disjoint (x ∆ u) (u ∆ y) :=
    Finset.disjoint_left.mpr (fun j h1 h2 => disj j ⟨h1,h2⟩)
  have hsum : (x ∆ y).card = 4 := by
    have hc := card_xor (x ∆ u) (u ∆ y)
    rw [difference_chain, Finset.disjoint_iff_inter_eq_empty.mp hD] at hc
    simpa [eu.1,ey.1] using hc
  have hd : i ∈ x ∆ y := by
    rw [← difference_chain x u y]
    exact Finset.mem_symmDiff.mpr (.inr ⟨hi,fun h => disj _ ⟨h,hi⟩⟩)
  obtain ⟨s,hs,hx,hy,p⟩ := join_short eu ey
  obtain ⟨w,hw,px,py,h2,hit,hsub⟩ := (L u s hs).2 x y i hx hy p hd
  have eq : w ∆ y = (x ∆ y) \ (x ∆ w) := by
    have H : (x ∆ w) ∆ (x ∆ y) = w ∆ y := by
      rw [symmDiff_comm x w,difference_chain]
    rw [← H, Finset.symmDiff_def, Finset.sdiff_eq_empty_iff_subset.mpr hsub, Finset.empty_union]
  have h2' : (w ∆ y).card = 2 := by simp [eq, Finset.card_sdiff_of_subset hsub,hsum,h2]
  exact ⟨w,(L u s hs).1 x w hx hw px h2,(L u s hs).1 w y hw hy py h2',hit⟩

theorem local_to_rewrite {R : Vertex I → Prop} (L : LocalLaws R) : RewriteLaws R :=
  ⟨fun _ _ _ => shortcut L, fun _ _ _ => fun i ex ey => reorder L ex ey i⟩

theorem short_sound {R : Vertex I → Prop} {x y : Vertex I} (h : Short R x y) :
    ReflTransGen (Neighbor R) x y := by
  obtain ⟨_,s,_,_,_,p⟩ := h
  apply ReflTransGen.mono _ _ _ p
  intro u v h
  obtain ⟨⟨ru,fu⟩,⟨rv,fv⟩,i,j,hne,he,h⟩ := h
  have hi : i ∈ s := face_pair fu fv (by simp [he])
  have hj : j ∈ s := face_pair fu fv (by simp [he])
  refine ⟨ru,rv,i,j,hne,he,?_⟩
  exact h.imp (fun h r => h ⟨r,face_flip fu hi⟩)
    (fun h r => h ⟨r,face_flip fu hj⟩)

end CoverFaces

open scoped symmDiff
open Relation

namespace CoverFaces

variable {I : Type*} [DecidableEq I]

theorem neighbor_reverse {R : Vertex I → Prop} {x y : Vertex I}
    (e : Neighbor R x y) : Neighbor R y x := by
  obtain ⟨rx, ry, i, j, hne, hd, h⟩ := e
  have pair : ({i,j} : Vertex I) ∆ {i} = {j} := by
    ext k
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    grind
  have pair' : ({i,j} : Vertex I) ∆ {j} = {i} := by
    ext k
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    grind
  have hy : y = x ∆ {i,j} := by rw [← hd, symmDiff_symmDiff_cancel_left]
  refine ⟨ry, rx, i, j, hne, by rwa [symmDiff_comm], ?_⟩
  rw [hy, symmDiff_assoc, symmDiff_assoc, pair, pair']
  exact h.symm

theorem neighbor_reach_reverse {R : Vertex I → Prop} {x y : Vertex I}
    (p : ReflTransGen (Neighbor R) x y) : ReflTransGen (Neighbor R) y x := by
  induction p with
  | refl => exact .refl
  | tail _ e ih => exact ih.head (neighbor_reverse e)

theorem face_cut_at {R : Vertex I → Prop} {a s x y : Vertex I}
    (edge : Neighbor (Slice R a s) x y) :
    ∃ i ∈ s, ¬ R (x ∆ {i}) := by
  obtain ⟨⟨_, hx⟩, ⟨_, hy⟩, i, j, _, hd, hn⟩ := edge
  have hi : i ∈ s := face_pair hx hy (by simp [hd])
  have hj : j ∈ s := face_pair hx hy (by simp [hd])
  rcases hn with h | h
  · exact ⟨i, hi, fun r => h ⟨r, face_flip hx hi⟩⟩
  · exact ⟨j, hj, fun r => h ⟨r, face_flip hx hj⟩⟩

/-- A short witness with no cut direction among its two changed coordinates
uses the same third direction at both endpoints. -/
theorem short_external {R : Vertex I → Prop} {x y : Vertex I}
    (edge : Short R x y) (hx : ∀ i ∈ x ∆ y, R (x ∆ {i}))
    (hy : ∀ i ∈ x ∆ y, R (y ∆ {i})) :
    ∃ f, f ∉ x ∆ y ∧ ¬ R (x ∆ {f}) ∧ ¬ R (y ∆ {f}) := by
  obtain ⟨h2, s, hs, fx, fy, p⟩ := edge
  have ne : x ≠ y := by
    intro h
    subst y
    simp at h2
  have first : ∃ i ∈ s, ¬ R (x ∆ {i}) := by
    rcases p.cases_head with h | ⟨_, e, _⟩
    · exact (ne h).elim
    · exact face_cut_at e
  have last : ∃ i ∈ s, ¬ R (y ∆ {i}) := by
    rcases p.cases_tail with h | ⟨_, _, e⟩
    · exact (ne h.symm).elim
    · exact face_cut_at (neighbor_reverse e)
  obtain ⟨i, hi, ix⟩ := first
  obtain ⟨j, hj, jy⟩ := last
  have ni : i ∉ x ∆ y := fun h => ix (hx i h)
  have nj : j ∉ x ∆ y := fun h => jy (hy j h)
  have lower : x ∆ y ⊆ s := face_pair fx fy
  have single : (s \ (x ∆ y)).card ≤ 1 := by
    rw [Finset.card_sdiff_of_subset lower, h2]
    omega
  have heq : i = j := Finset.card_le_one_iff.mp single
    (Finset.mem_sdiff.mpr ⟨hi, ni⟩) (Finset.mem_sdiff.mpr ⟨hj, nj⟩)
  exact ⟨i, ni, ix, heq ▸ jy⟩

end CoverFaces

open scoped symmDiff
open Relation

namespace CoverBridge

variable {I : Type*} [DecidableEq I]
abbrev Vertex (I : Type*) := Finset I

def DeltaThrough (k : Nat) (R : Vertex I → Prop) : Prop :=
  ∀ x y, R x → R y → (x ∆ y).card ≤ k → ∀ i ∈ x ∆ y,
    R (x ∆ {i}) ∨ ∃ j ∈ x ∆ y, i ≠ j ∧ R (x ∆ {i,j})

abbrev DeltaFour (R : Vertex I → Prop) : Prop := DeltaThrough 4 R
abbrev Delta (R : Vertex I → Prop) : Prop := DeltaFour R

abbrev flip (x : Vertex I) (a : I) : Vertex I := x ∆ {a}
abbrev across (x : Vertex I) (a b : I) : Vertex I := flip (flip x a) b

private theorem flip_cancel (x : Vertex I) (a : I) : flip (flip x a) a = x := by
  exact symmDiff_symmDiff_cancel_right _ _

private theorem flip_comm (x : Vertex I) (a b : I) :
    across x a b = across x b a := by
  exact symmDiff_right_comm _ _ _

private theorem shift_across (x : Vertex I) (a b d : I) :
    across (flip x d) a b = flip (across x a b) d := by
  unfold across flip
  rw [symmDiff_right_comm x {d} {a}, symmDiff_right_comm (x ∆ {a}) {d} {b}]

private theorem flip_across_left (x : Vertex I) (a b : I) :
    flip (across x a b) a = flip x b := by
  rw [flip_comm x a b]
  exact flip_cancel _ _

private theorem flip_across_right (x : Vertex I) (a b : I) :
    flip (across x a b) b = flip x a :=
  flip_cancel _ _

private theorem singleton_pair {a b : I} (h : a ≠ b) :
    ({a} : Vertex I) ∆ {b} = {a,b} := by
  ext t
  by_cases ha : t = a <;> by_cases hb : t = b <;>
    simp_all [Finset.mem_symmDiff]

private theorem diff_across (x : Vertex I) {a b : I} (h : a ≠ b) :
    x ∆ across x a b = {a,b} := by
  unfold across flip
  rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left, singleton_pair h]

private theorem across_of_diff {x y : Vertex I} {a b : I} (h : a ≠ b)
    (e : x ∆ y = {a,b}) : across x a b = y := by
  rw [← diff_across x h] at e
  exact symmDiff_right_injective x e.symm

private theorem diff_flip_flip (x y : Vertex I) (d e : I) :
    flip x d ∆ flip y e = (x ∆ y) ∆ (({d} : Vertex I) ∆ {e}) := by
  unfold flip
  rw [symmDiff_assoc, ← symmDiff_assoc {d} y {e}, symmDiff_comm ({d} : Vertex I) y,
    symmDiff_assoc y {d} {e}, ← symmDiff_assoc x y]

private theorem diff_sync (x : Vertex I) {a b d e : I} (ab : a ≠ b)
    (da : d ≠ a) (db : d ≠ b) (ea : e ≠ a) (eb : e ≠ b) (de : d ≠ e) :
    flip (across x a b) e ∆ flip x d = {a,b,d,e} := by
  rw [diff_flip_flip, symmDiff_comm (across x a b) x, diff_across x ab,
    singleton_pair de.symm]
  ext t
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  by_cases ha : t = a <;> by_cases hb : t = b <;>
    by_cases hd : t = d <;> by_cases he : t = e <;> simp_all

private theorem diff_side (x : Vertex I) {a b d e : I}
    (db : d ≠ b) (eb : e ≠ b) (de : d ≠ e) :
    flip x a ∆ flip (flip (across x a b) d) e = {b,d,e} := by
  change flip x a ∆ flip (across (flip x a) b d) e = _
  rw [← symmDiff_assoc (flip x a) (across (flip x a) b d) ({e} : Vertex I),
    diff_across _ db.symm]
  ext t
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  by_cases hb : t = b <;> by_cases hd : t = d <;> by_cases he : t = e <;> simp_all

private theorem delta_flip {S : Vertex I → Prop} (delta : Delta S) {x y : Vertex I}
    (hx : S x) (hy : S y) (bound : (x ∆ y).card ≤ 4) {i : I} (hi : i ∈ x ∆ y) :
    S (flip x i) ∨ ∃ j ∈ x ∆ y, i ≠ j ∧ S (across x i j) := by
  rcases delta x y hx hy bound i hi with h | ⟨j,hj,hij,h⟩
  · exact Or.inl h
  · refine Or.inr ⟨j,hj,hij,?_⟩
    simpa only [across, flip, symmDiff_assoc, singleton_pair hij] using h

def Same (R : Vertex I → Prop) (x v : Vertex I) : Prop := R v ↔ R x

def CutAt (R : Vertex I → Prop) (x : Vertex I) (d : I) : Prop :=
  ¬ Same R x (flip x d)

def Cut (R : Vertex I → Prop) (x y : Vertex I) : Prop :=
  ∃ d, y = flip x d ∧ CutAt R x d

private theorem same_shift {R : Vertex I → Prop} {x : Vertex I} {d : I}
    (cut : CutAt R x d) (v : Vertex I) :
    Same R (flip x d) v ↔ ¬ Same R x v := by
  unfold CutAt Same at *
  tauto

private theorem same_delta {R : Vertex I → Prop} (red : Delta R)
    (blue : Delta (fun v => ¬ R v)) (x : Vertex I) :
    Delta (Same R x) ∧ Delta (fun v => ¬ Same R x v) := by
  classical
  by_cases hx : R x
  · have he : Same R x = R := by funext v; simp [Same,hx]
    rw [he]
    exact ⟨red,blue⟩
  · have he : Same R x = (fun v => ¬ R v) := by funext v; simp [Same,hx]
    rw [he]
    exact ⟨blue,by simpa only [not_not] using red⟩

private theorem cutAt_reverse {R : Vertex I → Prop} {x : Vertex I} {d : I}
    (h : CutAt R x d) : CutAt R (flip x d) d := by
  unfold CutAt Same at *
  rw [flip_cancel]
  exact fun h' => h h'.symm

private theorem cut_reverse {R : Vertex I → Prop} {x y : Vertex I}
    (h : Cut R x y) : Cut R y x := by
  obtain ⟨d,rfl,h⟩ := h
  exact ⟨d,(flip_cancel _ _).symm,cutAt_reverse h⟩

def Helper (S : Vertex I → Prop) (x : Vertex I) (a b : I) : Prop :=
  ∃ d, d ≠ a ∧ d ≠ b ∧ ¬ S (flip x d) ∧ ¬ S (flip (across x a b) d) ∧
    (S (flip (flip x a) d) ∨ S (flip (flip x b) d))

def BadPair (R : Vertex I → Prop) (x : Vertex I) (a b : I) : Prop :=
  Same R x (flip x a) ∧ Same R x (flip x b) ∧ Same R x (across x a b) ∧
    ¬ Helper (Same R x) x a b

private theorem synchronize {S : Vertex I → Prop} (blue : Delta (fun v => ¬ S v))
    {x : Vertex I} {a b d e : I} (ab : a ≠ b)
    (sa : S (flip x a)) (sb : S (flip x b)) (sw : S (across x a b))
    (cd : ¬ S (flip x d)) (ce : ¬ S (flip (across x a b) e)) :
    ¬ S (flip (across x a b) d) := by
  by_cases hde : d = e
  · simpa only [hde] using ce
  have da : d ≠ a := fun h => cd (h ▸ sa)
  have db : d ≠ b := fun h => cd (h ▸ sb)
  have ea : e ≠ a := by rintro rfl; exact ce (by rwa [flip_across_left])
  have eb : e ≠ b := by rintro rfl; exact ce (by rwa [flip_across_right])
  have hdiff := diff_sync x ab da db ea eb hde
  have hcard : (flip (across x a b) e ∆ flip x d).card = 4 := by
    simp [hdiff, ab, da.symm, db.symm, ea.symm, eb.symm, hde]
  have belongs : e ∈ flip (across x a b) e ∆ flip x d := by rw [hdiff]; simp
  rcases delta_flip blue ce cd (le_of_eq hcard) belongs with h | ⟨j,hj,hne,h⟩
  · exfalso
    exact h (by rwa [flip_cancel])
  · simp only [hdiff, Finset.mem_insert, Finset.mem_singleton] at hj
    change ¬ S (flip (flip (flip (across x a b) e) e) j) at h
    rw [flip_cancel] at h
    rcases hj with hj | hj | hj | hj <;> subst j
    · exact False.elim (h (by rwa [flip_across_left]))
    · exact False.elim (h (by rwa [flip_across_right]))
    · exact h
    · exact False.elim (hne rfl)

private theorem shifted_side {S : Vertex I → Prop} (red : Delta S)
    {x : Vertex I} {a b d e : I} (db : d ≠ b) (eb : e ≠ b)
    (sa : S (flip x a)) (sad : ¬ S (flip (flip x a) d))
    (swd : ¬ S (flip (across x a b) d))
    (swe : S (flip (flip (across x a b) d) e)) :
    S (flip (flip (flip x d) a) e) := by
  by_cases hde : d = e
  · subst e
    change S (flip (across x d a) d)
    rw [flip_comm x d a, flip_cancel]
    exact sa
  have hdiff := diff_side (a := a) x db eb hde
  have hcard : (flip x a ∆ flip (flip (across x a b) d) e).card = 3 := by
    simp [hdiff, db.symm, eb.symm, hde]
  have hd : d ∈ flip x a ∆ flip (flip (across x a b) d) e := by rw [hdiff]; simp
  rcases delta_flip red sa swe (by omega) hd with h | ⟨j,hj,hne,h⟩
  · exact False.elim (sad h)
  · simp only [hdiff, Finset.mem_insert, Finset.mem_singleton] at hj
    rcases hj with hj | hj | hj <;> subst j
    · rw [flip_comm (flip x a) d b] at h
      exact False.elim (swd h)
    · exact False.elim (hne rfl)
    · change S (flip (across x d a) e)
      rw [flip_comm x d a]
      exact h

private theorem move_bad {R : Vertex I → Prop} (red : Delta R)
    (blue : Delta (fun v => ¬ R v)) {x : Vertex I} {a b d : I} (ab : a ≠ b)
    (bad : BadPair R x a b) (cd : CutAt R x d)
    (other : ∃ e, CutAt R (across x a b) e) :
    BadPair R (flip x d) a b ∧ ∃ e, CutAt R (across (flip x d) a b) e := by
  obtain ⟨sa,sb,sw,noHelper⟩ := bad
  let S := Same R x
  obtain ⟨e,ce⟩ := other
  have ce' : ¬ S (flip (across x a b) e) := by
    unfold CutAt Same at ce
    unfold S Same at *
    tauto
  obtain ⟨dS,dNotS⟩ := same_delta red blue x
  have da : d ≠ a := fun h => cd (h ▸ sa)
  have db : d ≠ b := fun h => cd (h ▸ sb)
  have cwd := synchronize dNotS ab sa sb sw cd ce'
  have cad : ¬ S (flip (flip x a) d) :=
    fun h => noHelper ⟨d,da,db,cd,cwd,Or.inl h⟩
  have cbd : ¬ S (flip (flip x b) d) :=
    fun h => noHelper ⟨d,da,db,cd,cwd,Or.inr h⟩
  have edgePartner : CutAt R (across x a b) d := by
    unfold CutAt Same S at *
    tauto
  refine ⟨⟨?_,?_,?_,?_⟩, d, ?_⟩
  · apply (same_shift cd _).mpr
    change ¬ S (across x d a)
    rw [flip_comm x d a]
    exact cad
  · apply (same_shift cd _).mpr
    change ¬ S (across x d b)
    rw [flip_comm x d b]
    exact cbd
  · exact (same_shift cd _).mpr (by rwa [shift_across])
  · rintro ⟨f,fa,fb,_,cwf,hf⟩
    have wf : S (flip (flip (across x a b) d) f) := by
      rw [shift_across] at cwf
      exact not_not.mp (fun h => cwf ((same_shift cd _).mpr h))
    have af : S (flip (flip (flip x d) a) f) := shifted_side dS db fb sa cad cwd wf
    have bf : S (flip (flip (flip x d) b) f) := by
      apply shifted_side dS da fa sb cbd
      · simpa only [flip_comm x b a] using cwd
      · simpa only [flip_comm x b a] using wf
    exact hf.elim (fun h => (same_shift cd _).mp h af)
      (fun h => (same_shift cd _).mp h bf)
  · rw [shift_across]
    exact cutAt_reverse edgePartner

private theorem path_bad {R : Vertex I → Prop} (red : Delta R)
    (blue : Delta (fun v => ¬ R v)) {x y : Vertex I} {a b : I} (ab : a ≠ b)
    (bad : BadPair R x a b) (other : ∃ e, CutAt R (across x a b) e)
    (p : ReflTransGen (Cut R) x y) :
    BadPair R y a b ∧ (∃ e, CutAt R (across y a b) e) ∧
      (a ∈ y ↔ a ∈ x) ∧ (b ∈ y ↔ b ∈ x) := by
  induction p with
  | refl => exact ⟨bad,other,Iff.rfl,Iff.rfl⟩
  | @tail u v _ h ih =>
    obtain ⟨d,rfl,cd⟩ := h
    obtain ⟨bu,cu,ma,mb⟩ := ih
    obtain ⟨bv,cv⟩ := move_bad red blue ab bu cd cu
    have ad : a ≠ d := fun h => cd (h ▸ bu.1)
    have bd : b ≠ d := fun h => cd (h ▸ bu.2.1)
    refine ⟨bv,cv,?_,?_⟩
    · simpa [flip, Finset.mem_symmDiff, ad] using ma
    · simpa [flip, Finset.mem_symmDiff, bd] using mb

private theorem helper_side {R : Vertex I → Prop} {x : Vertex I} {a b d : I}
    (ab : a ≠ b) (da : d ≠ a) (db : d ≠ b)
    (rx : R x) (rw : R (across x a b)) (ru : R (across x a d))
    (rd : ¬ R (flip x d)) (rwd : ¬ R (flip (across x a b) d)) :
    CoverFaces.Short R x (across x a b) := by
  let s : Vertex I := {a,b,d}
  have ha : a ∈ s := by simp [s]
  have hb : b ∈ s := by simp [s]
  have hd : d ∈ s := by simp [s]
  have hs : s.card ≤ 3 := by simp [s, ab, da.symm, db.symm]
  have fx := CoverFaces.face_refl x s
  have fa := CoverFaces.face_flip fx ha
  have fu := CoverFaces.face_flip fa hd
  have fw := CoverFaces.face_flip fa hb
  have p1 : CoverFaces.Neighbor (CoverFaces.Slice R x s) x (across x a d) :=
    ⟨⟨rx,fx⟩,⟨ru,fu⟩,a,d,da.symm,diff_across _ da.symm,Or.inr (fun h => rd h.1)⟩
  have p2 : CoverFaces.Neighbor (CoverFaces.Slice R x s) (across x a d) (across x a b) := by
    refine ⟨⟨ru,fu⟩,⟨rw,fw⟩,b,d,db.symm,?_,Or.inl ?_⟩
    · exact diff_flip_flip (flip x a) (flip x a) d b |>.trans
        (by simp [singleton_pair db, Finset.pair_comm])
    · change ¬ CoverFaces.Slice R x s (across (flip x a) d b)
      rw [flip_comm (flip x a) d b]
      exact fun h => rwd h.1
  exact ⟨by simp [diff_across x ab,ab],s,hs,fx,fw,(ReflTransGen.single p1).tail p2⟩

private theorem initial_bad {R : Vertex I → Prop} {x : Vertex I} {a b : I}
    (ab : a ≠ b) (rx : R x) (rw : R (across x a b))
    (no : ¬ CoverFaces.Short R x (across x a b)) : BadPair R x a b := by
  have f : (¬ R (flip x a) ∨ ¬ R (flip x b)) → CoverFaces.Neighbor R x (across x a b) :=
    fun h => ⟨rx,rw,a,b,ab,diff_across x ab,h⟩
  have ha : R (flip x a) := not_not.mp fun h => no (CoverFaces.short_of_neighbor (f (Or.inl h)))
  have hb : R (flip x b) := not_not.mp fun h => no (CoverFaces.short_of_neighbor (f (Or.inr h)))
  refine ⟨?_,?_,?_,?_⟩
  · exact ⟨fun _ => rx,fun _ => ha⟩
  · exact ⟨fun _ => rx,fun _ => hb⟩
  · exact ⟨fun _ => rx,fun _ => rw⟩
  · rintro ⟨d,da,db,rd,rwd,side⟩
    have bd : ¬ R (flip x d) := fun hd => rd ⟨fun _ => rx,fun _ => hd⟩
    have bwd : ¬ R (flip (across x a b) d) := fun hd => rwd ⟨fun _ => rx,fun _ => hd⟩
    rcases side with h | h
    · exact no (helper_side ab da db rx rw (h.mpr rx) bd bwd)
    · rw [flip_comm x a b] at rw bwd no
      exact no (helper_side ab.symm db da rx rw (h.mpr rx) bd bwd)

private theorem neighbor_cut {R : Vertex I → Prop} {x y : Vertex I}
    (h : CoverFaces.Neighbor R x y) : ReflTransGen (Cut R) x y := by
  obtain ⟨rx,ry,a,b,ab,hdiff,h⟩ := h
  rw [← across_of_diff ab hdiff] at ry ⊢
  rcases h with ha | hb
  · have p : Cut R x (flip x a) := ⟨a,rfl,fun k => ha (k.mpr rx)⟩
    have q : Cut R (flip x a) (across x a b) := ⟨b,rfl,fun k => ha (k.mp ry)⟩
    exact (ReflTransGen.single p).tail q
  · rw [flip_comm x a b] at ry ⊢
    have p : Cut R x (flip x b) := ⟨b,rfl,fun k => hb (k.mpr rx)⟩
    have q : Cut R (flip x b) (across x b a) := ⟨a,rfl,fun k => hb (k.mp ry)⟩
    exact (ReflTransGen.single p).tail q

private theorem path_cut {R : Vertex I → Prop} {x y : Vertex I}
    (h : ReflTransGen (CoverFaces.Neighbor R) x y) : ReflTransGen (Cut R) x y := by
  induction h with
  | refl => exact .refl
  | tail _ h ih => exact ih.trans (neighbor_cut h)

theorem active_reach {R : Vertex I → Prop} (red : Delta R)
    (blue : Delta (fun v => ¬ R v)) {x w y : Vertex I} (rx : R x) (rw : R w)
    (boundary : ∃ e, ¬ R (flip w e)) (dist : (x ∆ w).card = 2)
    (p : ReflTransGen (CoverFaces.Neighbor R) x y)
    {i : I} (iw : i ∈ x ∆ w) (iy : i ∈ x ∆ y) :
    ReflTransGen (CoverFaces.Neighbor R) x w := by
  classical
  by_contra no
  obtain ⟨a,b,ab,hab⟩ := Finset.card_eq_two.mp dist
  rw [← across_of_diff ab hab] at rw boundary no
  have bad := initial_bad ab rx rw (fun h => no (CoverFaces.short_sound h))
  obtain ⟨e,he⟩ := boundary
  have other : ∃ f, CutAt R (across x a b) f := ⟨e,fun h => he (h.mpr rw)⟩
  obtain ⟨_,_,ma,mb⟩ := path_bad red blue ab bad other (path_cut p)
  simp only [hab, Finset.mem_insert, Finset.mem_singleton] at iw
  rcases iw with rfl | rfl
  · exact (Finset.mem_symmDiff.mp iy).elim (fun h => h.2 (ma.mpr h.1)) (fun h => h.2 (ma.mp h.1))
  · exact (Finset.mem_symmDiff.mp iy).elim (fun h => h.2 (mb.mpr h.1)) (fun h => h.2 (mb.mp h.1))

theorem bridge {R : Vertex I → Prop} (red : Delta R)
    (blue : Delta (fun v => ¬ R v)) {x w : Vertex I}
    (p : ReflTransGen (CoverFaces.Neighbor R) x w) (dist : (x ∆ w).card = 2) :
    CoverFaces.Short R x w := by
  classical
  obtain ⟨a,b,ab,hab⟩ := Finset.card_eq_two.mp dist
  have ia : a ∈ x ∆ w := by rw [hab]; simp
  have ne : w ≠ x := by intro h; simp [h] at ia
  have rx : R x := by
    rcases p.cases_head with h | ⟨_,h,_⟩
    · exact False.elim (ne h.symm)
    · exact h.1
  have rw : R w := by
    rcases p.cases_tail with h | ⟨_,_,h⟩
    · exact False.elim (ne h)
    · exact h.2.1
  have other : ∃ e, CutAt R w e := by
    rcases (path_cut p).cases_tail with h | ⟨_,_,h⟩
    · exact False.elim (ne h)
    · obtain ⟨e,_,he⟩ := cut_reverse h
      exact ⟨e,he⟩
  by_contra no
  rw [← across_of_diff ab hab] at rw other no
  have bad := initial_bad ab rx rw no
  obtain ⟨_,_,ma,_⟩ := path_bad red blue ab bad other (path_cut p)
  exact (Finset.mem_symmDiff.mp ia).elim (fun h => h.2 (ma.mpr h.1)) (fun h => h.2 (ma.mp h.1))

end CoverBridge

#print axioms CoverBridge.bridge
#print axioms CoverBridge.active_reach

open scoped symmDiff
open Relation

namespace ObstructionSeven

open CoverBridge (DeltaThrough)
variable {I : Type*} [DecidableEq I]

private theorem xor_card (a b : Finset I) :
    (a ∆ b).card = (a.card - (a ∩ b).card) + (b.card - (a ∩ b).card) := by
  rw [Finset.symmDiff_def, Finset.card_union_of_disjoint, Finset.card_sdiff,
    Finset.card_sdiff, Finset.inter_comm b a]
  exact Finset.disjoint_left.mpr fun _ h1 h2 =>
    (Finset.mem_sdiff.mp h1).2 (Finset.mem_sdiff.mp h2).1

private theorem xor_even_of_equal_parity {a b : Finset I} (h : a.card % 2 = b.card % 2) :
    (a ∆ b).card % 2 = 0 := by
  have ha : (a ∩ b).card ≤ a.card := Finset.card_le_card Finset.inter_subset_left
  have hb : (a ∩ b).card ≤ b.card := Finset.card_le_card Finset.inter_subset_right
  have hx := xor_card a b
  omega

private theorem flip_parity (a : Finset I) (i : I) :
    (a ∆ {i}).card % 2 ≠ a.card % 2 := by
  intro h
  have H := xor_even_of_equal_parity h
  rw [symmDiff_comm a {i}, symmDiff_symmDiff_cancel_right] at H
  simp at H

theorem parity_fiber_local {R : Finset I → Prop} {p : Nat}
    (par : ∀ a, R a → a.card % 2 = p) :
    DeltaThrough 3 R ∧ ∀ k, DeltaThrough k (fun a => ¬R a) := by
  classical
  constructor
  · intro x y hx hy bound i hi
    have parity := xor_even_of_equal_parity ((par x hx).trans (par y hy).symm)
    have positive : 0 < (x ∆ y).card := Finset.card_pos.mpr ⟨i,hi⟩
    have eq : (x ∆ y).card = 2 := by omega
    obtain ⟨j,k,hneq,hpair⟩ := Finset.card_eq_two.mp eq
    have choice : i = j ∨ i = k := by simpa [hpair] using hi
    rcases choice with h | h
    · subst i
      refine .inr ⟨k,by simp [hpair],hneq,?_⟩
      simpa only [← hpair,symmDiff_symmDiff_cancel_left] using hy
    · subst i
      refine .inr ⟨j,by simp [hpair],hneq.symm,?_⟩
      have he : ({k,j} : Finset I) = x ∆ y := by rw [hpair,Finset.pair_comm]
      simpa only [he,symmDiff_symmDiff_cancel_left] using hy
  · intro k x y hx hy bound i hi
    by_cases h : R (x ∆ {i})
    · have dif : (x ∆ y).erase i ≠ ∅ := by
        intro e
        have insertOnly := Finset.insert_erase hi
        rw [e] at insertOnly
        have eq : y = x ∆ {i} := by
          calc
            y = x ∆ (x ∆ y) := (symmDiff_symmDiff_cancel_left x y).symm
            _ = x ∆ {i} := by rw [← insertOnly]; simp
        exact hy (eq ▸ h)
      obtain ⟨j,hj⟩ := Finset.nonempty_iff_ne_empty.mpr dif
      have ji := Finset.mem_erase.mp hj
      refine .inr ⟨j, ji.2, ji.1.symm, ?_⟩
      intro red
      have hne := flip_parity (x ∆ {i}) j
      have hh : x ∆ {i,j} = (x ∆ {i}) ∆ {j} := by
        rw [symmDiff_assoc]
        ext l
        simp only [Finset.mem_insert,Finset.mem_singleton,Finset.mem_symmDiff]
        grind
      rw [←hh] at hne
      exact hne ((par _ red).trans (par _ h).symm)
    · exact .inl h

end ObstructionSeven

open scoped symmDiff
open Relation

namespace ObstructionNine

abbrev Axis := Fin 9
abbrev Row := Finset Axis

abbrev row (mask : Nat) : Row := Finset.univ.filter (fun i : Axis => mask.testBit i.val)
abbrev low (x : Row) : Row := x ∩ row 15
abbrev high (x : Row) : Row := x ∩ row 240

abbrev red (x : Row) : Prop :=
  x.card % 2 = 1 ∧
    (x = row 4 ∨
      ((8 : Axis) ∈ x ∧ low x = row 4 ∧ (high x).card % 2 = 1) ∨
      ((8 : Axis) ∉ x ∧ low x = row 11 ∧ (high x).card % 2 = 0) ∨
      high x = row 240 ∨
      ((8 : Axis) ∉ x ∧ (high x).card = 3 ∧ ((low x) ∆ row 11).card = 1))

abbrev blue (x : Row) : Prop := ¬ red x

theorem nine_local_hypotheses :
    CoverBridge.DeltaThrough 3 red ∧ CoverBridge.DeltaThrough 3 blue := by
  have par : ∀ x, red x → x.card % 2 = 1 := fun _ hx => hx.1
  exact ⟨(ObstructionSeven.parity_fiber_local par).1,
    (ObstructionSeven.parity_fiber_local par).2 3⟩

theorem nine_bridge_failure :
    ReflTransGen (CoverFaces.Neighbor blue) (row 0) (row 3) ∧
    ((row 0) ∆ (row 3)).card = 2 ∧ ¬ CoverFaces.Short blue (row 0) (row 3) := by
  have e₁ : CoverFaces.Neighbor blue (row 0) (row 20) :=
    ⟨by decide, by decide, 2, 4, by decide, by decide, .inl (by decide)⟩
  have e₂ : CoverFaces.Neighbor blue (row 20) (row 308) :=
    ⟨by decide, by decide, 8, 5, by decide, by decide, .inl (by decide)⟩
  have e₃ : CoverFaces.Neighbor blue (row 308) (row 373) :=
    ⟨by decide, by decide, 6, 0, by decide, by decide, .inl (by decide)⟩
  have e₄ : CoverFaces.Neighbor blue (row 373) (row 503) :=
    ⟨by decide, by decide, 7, 1, by decide, by decide, .inl (by decide)⟩
  have e₅ : CoverFaces.Neighbor blue (row 503) (row 507) :=
    ⟨by decide, by decide, 2, 3, by decide, by decide, .inl (by decide)⟩
  have e₆ : CoverFaces.Neighbor blue (row 507) (row 235) :=
    ⟨by decide, by decide, 8, 4, by decide, by decide, .inl (by decide)⟩
  have e₇ : CoverFaces.Neighbor blue (row 235) (row 139) :=
    ⟨by decide, by decide, 5, 6, by decide, by decide, .inl (by decide)⟩
  have e₈ : CoverFaces.Neighbor blue (row 139) (row 3) :=
    ⟨by decide, by decide, 7, 3, by decide, by decide, .inl (by decide)⟩
  have path := (((((((ReflTransGen.single e₁).tail e₂).tail e₃).tail e₄).tail e₅).tail e₆).tail e₇).tail e₈
  refine ⟨path, by decide, ?_⟩
  intro hs
  have hx : ∀ i ∈ row 0 ∆ row 3, blue (row 0 ∆ {i}) := by decide
  have hy : ∀ i ∈ row 0 ∆ row 3, blue (row 3 ∆ {i}) := by decide
  obtain ⟨i, _, h₀, h₃⟩ := CoverFaces.short_external hs hx hy
  have noCommon : ∀ i : Axis, ¬ (¬ blue (row 0 ∆ {i}) ∧ ¬ blue (row 3 ∆ {i})) := by
    decide
  exact noCommon i ⟨h₀, h₃⟩

end ObstructionNine

open scoped symmDiff
open Relation

namespace CoverFaces

variable {I : Type*} [DecidableEq I]

/-- A vertex of `R` incident to `x` by an edge in the specified face. -/
def RedParent (R : Vertex I → Prop) (base free x r : Vertex I) : Prop :=
  Slice R base free r ∧ ∃ i ∈ free, r = x ∆ {i}

theorem red_parent_distance {R : Vertex I → Prop} {base free x r : Vertex I}
    (h : RedParent R base free x r) : (x ∆ r).card = 1 := by
  obtain ⟨_, i, _, rfl⟩ := h
  rw [symmDiff_symmDiff_cancel_left, Finset.card_singleton]

theorem neighbor_distance {R : Vertex I → Prop} {x y : Vertex I}
    (h : Neighbor R x y) : (x ∆ y).card = 2 := by
  obtain ⟨_, _, i, j, ne, hd, _⟩ := h
  rw [hd, Finset.card_pair ne]

theorem xor_card_parity (x y : Vertex I) :
    (x ∆ y).card % 2 = (x.card + y.card) % 2 := by
  have hc : (x ∆ y).card = (x.card - (x ∩ y).card) + (y.card - (x ∩ y).card) := by
    rw [Finset.symmDiff_def, Finset.card_union_of_disjoint, Finset.card_sdiff,
      Finset.card_sdiff, Finset.inter_comm y x]
    exact Finset.disjoint_left.mpr fun _ hr hs =>
      (Finset.mem_sdiff.mp hr).2 (Finset.mem_sdiff.mp hs).1
  have hx : (x ∩ y).card ≤ x.card := Finset.card_le_card Finset.inter_subset_left
  have hy : (x ∩ y).card ≤ y.card := Finset.card_le_card Finset.inter_subset_right
  omega

theorem even_of_odd_red_parent {R : Vertex I → Prop} {base free x r : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1) (h : RedParent R base free x r) :
    x.card % 2 = 0 := by
  have hmod := xor_card_parity x r
  rw [red_parent_distance h] at hmod
  have hr := odd r h.1.1
  omega

/-- In a relation supported on odd sets, every distance-two pair in a face
has a direct short witness in that face. -/
theorem odd_fiber_short {R : Vertex I → Prop} {base free x y : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1)
    (hx : Slice R base free x) (hy : Slice R base free y) (h : (x ∆ y).card = 2) :
    Short (Slice R base free) x y := by
  obtain ⟨i, j, ne, diff⟩ := Finset.card_eq_two.mp h
  apply short_of_neighbor
  refine ⟨hx, hy, i, j, ne, diff, Or.inl ?_⟩
  intro intermediate
  have hmod := xor_card_parity x (x ∆ {i})
  rw [symmDiff_symmDiff_cancel_left, Finset.card_singleton] at hmod
  have hredX := odd x hx.1
  have hredI := odd (x ∆ {i}) intermediate.1
  omega

private theorem parent_pair_left {i j : I} (ne : i ≠ j) :
    ({i, j} : Vertex I) ∆ {i} = {j} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

private theorem parent_pair_right {i j : I} (ne : i ≠ j) :
    ({i, j} : Vertex I) ∆ {j} = {i} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

private theorem parent_singletons {i j : I} (ne : i ≠ j) :
    ({i} : Vertex I) ∆ {j} = {i, j} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

/-- The intermediate point of a blue move is a red parent of both endpoints. -/
theorem blue_edge_red_parent {R : Vertex I → Prop} {base free x y : Vertex I}
    (edge : Neighbor (Slice (fun z => ¬ R z) base free) x y) :
    ∃ r, RedParent R base free x r ∧ RedParent R base free y r := by
  classical
  obtain ⟨⟨_, hx⟩, ⟨_, hy⟩, i, j, ne, hd, cut⟩ := edge
  have subset := face_pair hx hy
  have hi : i ∈ free := subset (by simp [hd])
  have hj : j ∈ free := subset (by simp [hd])
  have yform : y = x ∆ ({i, j} : Vertex I) := by
    rw [← hd, symmDiff_symmDiff_cancel_left]
  rcases cut with cut | cut
  · have hrFace := face_flip hx hi
    have hr : R (x ∆ {i}) := by
      by_contra nr
      exact cut ⟨nr, hrFace⟩
    refine ⟨x ∆ {i}, ⟨⟨hr, hrFace⟩, i, hi, rfl⟩, ⟨⟨hr, hrFace⟩, j, hj, ?_⟩⟩
    rw [yform, symmDiff_assoc, parent_pair_right ne]
  · have hrFace := face_flip hx hj
    have hr : R (x ∆ {j}) := by
      by_contra nr
      exact cut ⟨nr, hrFace⟩
    refine ⟨x ∆ {j}, ⟨⟨hr, hrFace⟩, j, hj, rfl⟩, ⟨⟨hr, hrFace⟩, i, hi, ?_⟩⟩
    rw [yform, symmDiff_assoc, parent_pair_left ne]

/-- Two red parents of a blue point are connected within their face. -/
theorem red_parents_join {R : Vertex I → Prop} {base free x r s : Vertex I}
    (hx : ¬ R x) (hr : RedParent R base free x r) (hs : RedParent R base free x s) :
    ReflTransGen (Neighbor (Slice R base free)) r s := by
  obtain ⟨hr, i, _, rfl⟩ := hr
  obtain ⟨hs, j, _, rfl⟩ := hs
  by_cases hij : i = j
  · subst j
    exact .refl
  · apply ReflTransGen.single
    refine ⟨hr, hs, i, j, hij, ?_, Or.inl ?_⟩
    · rw [symmDiff_comm x {i}, difference_chain, parent_singletons hij]
    · rw [symmDiff_symmDiff_cancel_right]
      exact fun h => hx h.1

/-- A nontrivial blue trace induces a red trace between parents of its endpoints. -/
theorem blue_trace_red_parents {R : Vertex I → Prop} {base free x y : Vertex I}
    (p : ReflTransGen (Neighbor (Slice (fun z => ¬ R z) base free)) x y)
    (hne : x ≠ y) :
    ∃ r s, RedParent R base free x r ∧ RedParent R base free y s ∧
      ReflTransGen (Neighbor (Slice R base free)) r s := by
  have lift {y} (p : ReflTransGen (Neighbor (Slice (fun z => ¬ R z) base free)) x y) :
      x = y ∨ ∃ r s, RedParent R base free x r ∧ RedParent R base free y s ∧
        ReflTransGen (Neighbor (Slice R base free)) r s := by
    induction p with
    | refl => exact Or.inl rfl
    | @tail u v p edge ih =>
      obtain ⟨z, hzU, hzV⟩ := blue_edge_red_parent edge
      rcases ih with he | ⟨r, s, hr, hs, trace⟩
      · subst u
        exact Or.inr ⟨z, z, hzU, hzV, .refl⟩
      · exact Or.inr ⟨r, z, hr, hzV, trace.trans (red_parents_join edge.1.1 hs hzU)⟩
  exact (lift p).resolve_left hne

/-- A common external cut direction gives a three-face witness if the chosen
intermediate vertex in the translated square remains in the relation. -/
theorem short_of_external_helper {S : Vertex I → Prop} {x y : Vertex I} {a b d : I}
    (ab : a ≠ b) (da : d ≠ a) (db : d ≠ b) (diff : x ∆ y = {a, b})
    (sx : S x) (sy : S y) (sz : S ((x ∆ {a}) ∆ {d}))
    (cutx : ¬ S (x ∆ {d})) (cuty : ¬ S (y ∆ {d})) : Short S x y := by
  let free : Vertex I := {a, b, d}
  let z : Vertex I := (x ∆ {a}) ∆ {d}
  have yform : y = (x ∆ {a}) ∆ {b} := by
    rw [symmDiff_assoc, parent_singletons ab, ← diff, symmDiff_symmDiff_cancel_left]
  have faceX := face_refl x free
  have faceA : OnFace x free (x ∆ {a}) := face_flip faceX (by simp [free])
  have faceZ : OnFace x free z := face_flip faceA (by simp [free])
  have faceY : OnFace x free y := by
    rw [yform]
    exact face_flip faceA (by simp [free])
  have xz : x ∆ z = {a, d} := by
    change x ∆ ((x ∆ {a}) ∆ {d}) = {a, d}
    rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left,
      parent_singletons da.symm]
  have zy : z ∆ y = {b, d} := by
    change ((x ∆ {a}) ∆ {d}) ∆ y = {b, d}
    rw [yform, symmDiff_comm (x ∆ {a}) {d}, difference_chain,
      parent_singletons db, Finset.pair_comm]
  have cutZ : ¬ S (z ∆ {b}) := by
    change ¬ S (((x ∆ {a}) ∆ {d}) ∆ {b})
    rw [symmDiff_right_comm, ← yform]
    exact cuty
  have e₁ : Neighbor (Slice S x free) x z :=
    ⟨⟨sx, faceX⟩, ⟨sz, faceZ⟩, a, d, da.symm, xz, .inr (fun h => cutx h.1)⟩
  have e₂ : Neighbor (Slice S x free) z y :=
    ⟨⟨sz, faceZ⟩, ⟨sy, faceY⟩, b, d, db.symm, zy, .inl (fun h => cutZ h.1)⟩
  refine ⟨?_, free, Finset.card_le_three, faceX, faceY, (ReflTransGen.single e₁).tail e₂⟩
  rw [diff, Finset.card_pair ab]

theorem blue_short_of_red_middle {R : Vertex I → Prop} {base free x y : Vertex I}
    (hx : Slice (fun z => ¬ R z) base free x)
    (hy : Slice (fun z => ¬ R z) base free y)
    (dist : (x ∆ y).card = 2) {d : I} (dd : d ∈ x ∆ y) (rd : R (x ∆ {d})) :
    Short (Slice (fun z => ¬ R z) base free) x y := by
  obtain ⟨a, b, ab, diff⟩ := Finset.card_eq_two.mp dist
  apply short_of_neighbor
  refine ⟨hx, hy, a, b, ab, diff, ?_⟩
  rw [diff] at dd
  simp only [Finset.mem_insert, Finset.mem_singleton] at dd
  rcases dd with da | db
  · subst d
    exact Or.inl (fun z => z.1 rd)
  · subst d
    exact Or.inr (fun z => z.1 rd)

/-- A common red direction supplies a short bridge in an odd-red coloring. -/
theorem blue_short_of_red_helper {R : Vertex I → Prop} {base free x y : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1)
    (hx : Slice (fun z => ¬ R z) base free x)
    (hy : Slice (fun z => ¬ R z) base free y)
    (dist : (x ∆ y).card = 2) {d : I} (dfree : d ∈ free)
    (rdx : R (x ∆ {d})) (rdy : R (y ∆ {d})) :
    Short (Slice (fun z => ¬ R z) base free) x y := by
  by_cases dd : d ∈ x ∆ y
  · exact blue_short_of_red_middle hx hy dist dd rdx
  obtain ⟨a, b, ab, diff⟩ := Finset.card_eq_two.mp dist
  have da : d ≠ a := fun eq => dd (by simp [diff, eq])
  have db : d ≠ b := fun eq => dd (by simp [diff, eq])
  let z := (x ∆ {a}) ∆ {d}
  have afree : a ∈ free := face_pair hx.2 hy.2 (by simp [diff])
  have hzFace : OnFace base free z := face_flip (face_flip hx.2 afree) dfree
  have hxEven : x.card % 2 = 0 :=
    even_of_odd_red_parent odd ⟨⟨rdx, face_flip hx.2 dfree⟩, d, dfree, rfl⟩
  have xz : (x ∆ z).card = 2 := by
    change (x ∆ ((x ∆ {a}) ∆ {d})).card = 2
    rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left, parent_singletons da.symm,
      Finset.card_pair da.symm]
  have hzBlue : ¬ R z := by
    intro rz
    have hm := xor_card_parity x z
    rw [xz] at hm
    have hodd := odd z rz
    omega
  exact short_of_external_helper ab da db diff hx hy ⟨hzBlue, hzFace⟩
    (fun h => h.1 rdx) (fun h => h.1 rdy)

end CoverFaces

open scoped symmDiff
open Relation

namespace ObstructionNine
namespace ProperCertificate

def support : List Nat :=
  [4, 11, 59, 91, 107, 115, 121, 122, 127, 155, 171, 179, 185, 186, 191, 203,
   211, 217, 218, 223, 227, 233, 234, 239, 241, 242, 244, 247, 248, 251, 253, 254,
   276, 292, 324, 372, 388, 436, 468, 484, 496, 499, 501, 502, 505, 506, 508, 511]

def bits (m : Nat) : Nat :=
  Bool.toNat (m.testBit 0) + Bool.toNat (m.testBit 1) + Bool.toNat (m.testBit 2) +
  Bool.toNat (m.testBit 3) + Bool.toNat (m.testBit 4) + Bool.toNat (m.testBit 5) +
  Bool.toNat (m.testBit 6) + Bool.toNat (m.testBit 7) + Bool.toNat (m.testBit 8)

def flip (p : Nat) (i : Axis) : Nat := p ^^^ (2 ^ i.val)
def diagonal (p q : Nat) : Nat := p ^^^ q
def coords : List Axis := List.finRange 9

structure Cut where
  source : Nat
  target : Nat
  fixed : Axis
  part : Nat

def onSide (c : Cut) (p : Nat) : Bool := c.part.testBit p
def onFacet (c : Cut) (p : Nat) : Bool := p.testBit c.fixed.val == c.source.testBit c.fixed.val

def valid (c : Cut) : Bool :=
  onSide c c.source && !onSide c c.target &&
    support.all (fun x => support.all (fun y =>
      !(onSide c x && onFacet c x && onFacet c y && (bits (diagonal x y) == 2)) ||
        onSide c y))

def containsCut (cuts : List Cut) (p q : Nat) (k : Axis) : Bool :=
  cuts.any (fun c => c.source == p && c.target == q && c.fixed == k)

def helper (supportMask p q : Nat) (i j k : Axis) : Bool :=
  supportMask.testBit (flip (flip p i) k) && supportMask.testBit (flip (flip q j) k)

def classifies (cuts : List Cut) (supportMask p q : Nat) (i j : Axis) : Bool :=
  (coords.any (fun k => (diagonal p q).testBit k.val && helper supportMask p q i j k)) ||
  (coords.any (fun k => helper supportMask p q i j k && containsCut cuts p q k)) ||
  (coords.all (fun k => (diagonal p q).testBit k.val || containsCut cuts p q k))

def pairCheck (cuts : List Cut) (supportMask p q : Nat) : Bool :=
  if bits (diagonal p q) == 4 then
    let dirs := coords.filter (fun k => (diagonal p q).testBit k.val)
    dirs.all (fun i => dirs.all (fun j => i == j || classifies cuts supportMask p q i j))
  else true

theorem row_mem (m : Nat) (i : Axis) : i ∈ row m ↔ m.testBit i.val = true := by
  simp [row]

theorem row_xor (m n : Nat) : row (m ^^^ n) = row m ∆ row n := by
  ext i
  simp only [row_mem, Nat.testBit_xor, Finset.mem_symmDiff]
  cases m.testBit i.val <;> cases n.testBit i.val <;> decide

theorem row_power (i : Axis) : row (2 ^ i.val) = {i} := by
  ext j
  rw [row_mem, Nat.testBit_two_pow, decide_eq_true_eq, Finset.mem_singleton]
  exact ⟨fun h => Fin.ext h.symm, fun h => congrArg Fin.val h.symm⟩

theorem row_flip (p : Nat) (i : Axis) : row (flip p i) = row p ∆ {i} := by
  rw [flip, row_xor, row_power]

theorem support_bound : support.all (fun m => decide (m < 512)) = true := by decide

theorem lt_of_support {m : Nat} (hm : m ∈ support) : m < 512 :=
  of_decide_eq_true (List.all_eq_true.mp support_bound m hm)

theorem flip_bound {m : Nat} (hm : m < 512) (i : Axis) : flip m i < 512 := by
  exact Nat.xor_lt_two_pow (n := 9) hm (Nat.pow_lt_pow_right (by decide) i.isLt)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem bits_card_finite : ∀ m : Fin 512, bits m.val = (row m.val).card := by decide

theorem bits_dist {m n : Nat} (hm : m < 512) (hn : n < 512) :
    bits (diagonal m n) = (row m ∆ row n).card := by
  have h : m ^^^ n < 512 := Nat.xor_lt_two_pow (n := 9) hm hn
  rw [← row_xor]
  exact bits_card_finite ⟨m ^^^ n, h⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem support_exact : ∀ x : Row, red x ↔ x ∈ support.map row := by decide

theorem support_row {x : Row} (hx : red x) : ∃ m ∈ support, row m = x :=
  List.mem_map.mp ((support_exact x).mp hx)

theorem row_support {m : Nat} (hm : m ∈ support) : red (row m) :=
  (support_exact _).mpr (List.mem_map.mpr ⟨m,hm,rfl⟩)

theorem bit_eq_of_onFace {a s x y : Row} (hx : CoverFaces.OnFace a s x)
    (hy : CoverFaces.OnFace a s y) {m n : Nat} (hx' : x = row m) (hy' : y = row n)
    {k : Axis} (hk : k ∉ s) : m.testBit k.val = n.testBit k.val := by
  have hz : k ∉ x ∆ y := fun h => hk (CoverFaces.face_pair hx hy h)
  rw [hx',hy',← row_xor,row_mem,Nat.testBit_xor] at hz
  cases hm : m.testBit k.val <;> cases hn : n.testBit k.val <;> simp_all

end ProperCertificate
end ObstructionNine

namespace ObstructionNine.ProperCertificate

def supportMask : Nat := 7877619134763797869751836973028513141989658225431213660332407663473079244067449793923509855950883191422608238396055039222795546530378036423875626117629968

def witnessCuts : List Cut := [
  ⟨4, 11, 4, 49947976805055875702105555677321092991119881950070178847931500907988100583016896018416062749283116829633096496929337165648107061874086540145066000⟩,
  ⟨4, 11, 5, 762145642166990290864648391612071384926071274064499399410227483497977756399707328034827402762893158056918388359666092717341713228592802955280⟩,
  ⟨4, 11, 6, 177450860423732781445117650096824753484573583079166341449089403159530887590564419345070269131038953393994984226340715221461525069840⟩,
  ⟨4, 11, 7, 9619630419041655077227895216303642146828476986210748551999333064803810504539399107444792153793446693371530706960⟩,
  ⟨4, 11, 8, 16⟩,
  ⟨4, 244, 8, 16⟩,
  ⟨11, 4, 4, 925049690056128256991679699223406953589210406060621907909536345411815424⟩,
  ⟨11, 4, 5, 14115150948205659501573201909840282077239069464129752935061096761344⟩,
  ⟨11, 4, 6, 3286439680587923836605242397064240598240970607989134198784⟩,
  ⟨11, 4, 7, 178158252071799714882649002928311896064⟩,
  ⟨11, 4, 8, 47758801224764922652881265241818207120841655580426175396301828728326576932864⟩,
  ⟨115, 372, 7, 178158252071799714882649002928311896064⟩,
  ⟨121, 372, 7, 178158252071799714882649002928311896064⟩,
  ⟨122, 372, 7, 178158252071799714882649002928311896064⟩,
  ⟨127, 372, 7, 178158252071799714882649002928311896064⟩,
  ⟨179, 436, 6, 3286439680587923836605242397064240598240970607989134198784⟩,
  ⟨185, 436, 6, 3286439680587923836605242397064240598240970607989134198784⟩,
  ⟨186, 436, 6, 3286439680587923836605242397064240598240970607989134198784⟩,
  ⟨191, 436, 6, 3286439680587923836605242397064240598240970607989134198784⟩,
  ⟨211, 468, 5, 14115150948205659501573201909840282077239069464129752935061096761344⟩,
  ⟨217, 468, 5, 14115150948205659501573201909840282077239069464129752935061096761344⟩,
  ⟨218, 468, 5, 14115150948205659501573201909840282077239069464129752935061096761344⟩,
  ⟨223, 468, 5, 14115150948205659501573201909840282077239069464129752935061096761344⟩,
  ⟨227, 484, 4, 925049690056128256991679699223406953589210406060621907909536345411815424⟩,
  ⟨233, 484, 4, 925049690056128256991679699223406953589210406060621907909536345411815424⟩,
  ⟨234, 484, 4, 925049690056128256991679699223406953589210406060621907909536345411815424⟩,
  ⟨239, 484, 4, 925049690056128256991679699223406953589210406060621907909536345411815424⟩,
  ⟨244, 4, 8, 47758801224764922652881265241818207120841655580426175396301828728326576932864⟩,
  ⟨372, 115, 7, 9619630419041655077227895216303642146828476986210748551999333064803810504539399107444792153793446693371530706960⟩,
  ⟨372, 121, 7, 9619630419041655077227895216303642146828476986210748551999333064803810504539399107444792153793446693371530706960⟩,
  ⟨372, 122, 7, 9619630419041655077227895216303642146828476986210748551999333064803810504539399107444792153793446693371530706960⟩,
  ⟨372, 127, 7, 9619630419041655077227895216303642146828476986210748551999333064803810504539399107444792153793446693371530706960⟩,
  ⟨436, 179, 6, 177450860423732781445117650096824753484573583079166341449089403159530887590564419345070269131038953393994984226340715221461525069840⟩,
  ⟨436, 185, 6, 177450860423732781445117650096824753484573583079166341449089403159530887590564419345070269131038953393994984226340715221461525069840⟩,
  ⟨436, 186, 6, 177450860423732781445117650096824753484573583079166341449089403159530887590564419345070269131038953393994984226340715221461525069840⟩,
  ⟨436, 191, 6, 177450860423732781445117650096824753484573583079166341449089403159530887590564419345070269131038953393994984226340715221461525069840⟩,
  ⟨468, 211, 5, 762145642166990290864648391612071384926071274064499399410227483497977756399707328034827402762893158056918388359666092717341713228592802955280⟩,
  ⟨468, 217, 5, 762145642166990290864648391612071384926071274064499399410227483497977756399707328034827402762893158056918388359666092717341713228592802955280⟩,
  ⟨468, 218, 5, 762145642166990290864648391612071384926071274064499399410227483497977756399707328034827402762893158056918388359666092717341713228592802955280⟩,
  ⟨468, 223, 5, 762145642166990290864648391612071384926071274064499399410227483497977756399707328034827402762893158056918388359666092717341713228592802955280⟩,
  ⟨484, 227, 4, 49947976805055875702105555677321092991119881950070178847931500907988100583016896018416062749283116829633096496929337165648107061874086540145066000⟩,
  ⟨484, 233, 4, 49947976805055875702105555677321092991119881950070178847931500907988100583016896018416062749283116829633096496929337165648107061874086540145066000⟩,
  ⟨484, 234, 4, 49947976805055875702105555677321092991119881950070178847931500907988100583016896018416062749283116829633096496929337165648107061874086540145066000⟩,
  ⟨484, 239, 4, 49947976805055875702105555677321092991119881950070178847931500907988100583016896018416062749283116829633096496929337165648107061874086540145066000⟩]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem verifiedCuts : witnessCuts.all valid = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem verifiedPairs :
    support.all (fun p => support.all (pairCheck witnessCuts supportMask p)) = true := by
  decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem verifiedSupport : ∀ m : Fin 512, supportMask.testBit m.val = true ↔ red (row m.val) := by
  decide

end ObstructionNine.ProperCertificate

open scoped symmDiff
open Relation
open CoverFaces

namespace ObstructionNine
namespace ProperCertificate

theorem row_injective_bounded {m n : Nat} (hm : m < 512) (hn : n < 512)
    (eq : row m = row n) : m = n := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 9
  · have h : (⟨i,hi⟩ : Axis) ∈ row m ↔ (⟨i,hi⟩ : Axis) ∈ row n := by rw [eq]
    simp only [row_mem] at h
    cases a : m.testBit i <;> cases b : n.testBit i <;> simp_all
  · have bound : 512 ≤ 2 ^ i := by
      change 2 ^ 9 ≤ 2 ^ i
      exact Nat.pow_le_pow_right (by decide : 0 < (2 : Nat)) (Nat.le_of_not_gt hi)
    rw [Nat.testBit_lt_two_pow (lt_of_lt_of_le hm bound),
      Nat.testBit_lt_two_pow (lt_of_lt_of_le hn bound)]

theorem witness_hasCut {p q : Nat} {k : Axis}
    (h : containsCut witnessCuts p q k = true) :
    ∃ c, valid c = true ∧ c.source = p ∧ c.target = q ∧ c.fixed = k := by
  obtain ⟨c,hc,hfields⟩ := List.any_eq_true.mp h
  have h' : c.source = p ∧ c.target = q ∧ c.fixed = k := by
    simpa only [Bool.and_eq_true, beq_iff_eq, and_assoc] using hfields
  exact ⟨c, List.all_eq_true.mp verifiedCuts c hc, h'⟩

theorem valid_split {c : Cut} (h : valid c = true) :
    onSide c c.source = true ∧ onSide c c.target = false ∧
    ∀ m ∈ support, ∀ n ∈ support, onSide c m = true → onFacet c m = true →
      onFacet c n = true → bits (diagonal m n) = 2 → onSide c n = true := by
  have hinfo : onSide c c.source = true ∧ (!onSide c c.target) = true ∧
      support.all (fun x => support.all (fun y =>
        !(onSide c x && onFacet c x && onFacet c y && (bits (diagonal x y) == 2)) ||
          onSide c y)) = true := by
    simpa only [valid, Bool.and_eq_true, and_assoc] using h
  have targetFalse : onSide c c.target = false := by
    have hh := hinfo.2.1
    cases e : onSide c c.target <;> simp_all
  refine ⟨hinfo.1,targetFalse,?_⟩
  intro m hm n hn ms mf nf d
  have hclose := List.all_eq_true.mp (List.all_eq_true.mp hinfo.2.2 m hm) n hn
  simpa [ms,mf,nf,d] using hclose

theorem cut_blocks {p q : Nat} (hp : p ∈ support) (hq : q ∈ support) {base s : Row}
    (pface : OnFace base s (row p)) {k : Axis} (pinned : k ∉ s)
    (has : containsCut witnessCuts p q k = true) :
    ¬ ReflTransGen (Neighbor (Slice red base s)) (row p) (row q) := by
  obtain ⟨c,hc,cs,ct,ck⟩ := witness_hasCut has
  obtain ⟨sourcePos,targetNeg,propagate⟩ := valid_split hc
  rw [cs] at sourcePos
  rw [ct] at targetNeg
  let P (z : Row) : Prop := ∃ m ∈ support, row m = z ∧ onSide c m = true
  have step {u v : Row} (e : Neighbor (Slice red base s) u v) (hu : P u) : P v := by
    obtain ⟨m,hm,mu,ms⟩ := hu
    obtain ⟨n,hn,nv⟩ := support_row e.2.1.1
    have facet_m : onFacet c m = true := by
      have eq := bit_eq_of_onFace e.1.2 pface mu.symm rfl pinned
      simp [onFacet,ck,cs,eq]
    have facet_n : onFacet c n = true := by
      have eq := bit_eq_of_onFace e.2.1.2 pface nv.symm rfl pinned
      simp [onFacet,ck,cs,eq]
    have dd : bits (diagonal m n) = 2 := by
      rw [bits_dist (lt_of_support hm) (lt_of_support hn),mu,nv]
      exact neighbor_distance e
    exact ⟨n,hn,nv,propagate m hm n hn ms facet_m facet_n dd⟩
  intro pth
  have inductionProof {v} (t : ReflTransGen (Neighbor (Slice red base s)) (row p) v) : P v := by
    induction t with
    | refl => exact ⟨p,hp,rfl,sourcePos⟩
    | tail _ edge ih => exact step edge ih
  obtain ⟨m,hm,eq,pos⟩ := inductionProof pth
  have e := row_injective_bounded (lt_of_support hm) (lt_of_support hq) eq
  subst m
  simp [targetNeg] at pos

theorem helper_sound {p q : Nat} (hp : p ∈ support) (hq : q ∈ support)
    {i j k : Axis} (h : helper supportMask p q i j k = true) :
    red ((row p ∆ {i}) ∆ {k}) ∧ red ((row q ∆ {j}) ∆ {k}) := by
  have hb : supportMask.testBit (flip (flip p i) k) = true ∧
      supportMask.testBit (flip (flip q j) k) = true := by
    simpa only [helper,Bool.and_eq_true] using h
  have one := (verifiedSupport ⟨flip (flip p i) k, flip_bound (flip_bound (lt_of_support hp) i) k⟩).mp hb.1
  have two := (verifiedSupport ⟨flip (flip q j) k, flip_bound (flip_bound (lt_of_support hq) j) k⟩).mp hb.2
  exact ⟨by simpa only [row_flip] using one, by simpa only [row_flip] using two⟩

theorem classify_sound {p q : Nat} (hp : p ∈ support) (hq : q ∈ support)
    {i j : Axis} (ne : i ≠ j)
    (hd : (row p ∆ row q).card = 4) (hi : i ∈ row p ∆ row q) (hj : j ∈ row p ∆ row q) :
    classifies witnessCuts supportMask p q i j = true := by
  have check := List.all_eq_true.mp (List.all_eq_true.mp verifiedPairs p hp) q hq
  have d : bits (diagonal p q) = 4 := (bits_dist (lt_of_support hp) (lt_of_support hq)).trans hd
  simp only [pairCheck, d, beq_self_eq_true, if_true] at check
  have memDirs (k : Axis) (h : k ∈ row p ∆ row q) :
      k ∈ coords.filter (fun k => (diagonal p q).testBit k.val) := by
    apply List.mem_filter.mpr
    refine ⟨by simp [coords],?_⟩
    rw [← row_mem, diagonal, row_xor]
    exact h
  have hc := List.all_eq_true.mp (List.all_eq_true.mp check i (memDirs i hi)) j (memDirs j hj)
  simpa [ne] using hc

end ProperCertificate
end ObstructionNine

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
~~~~
