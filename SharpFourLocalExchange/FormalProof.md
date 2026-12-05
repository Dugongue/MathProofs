# Lean proof of the sharp four-local component theorem

Save the code as SharpFourLocal.lean and check it in a Lean 4 project with Mathlib. The main declarations are CoverFour.four_local_component_properties, CoverFour.distance_three_fails_both, CoverFour.four_cube_cutoff_exact and CoverFour.three_local_on_three_axes. [Written proof](README.md)

```lean
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Tauto
import Mathlib.Data.Fintype.Powerset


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



namespace CoverPath

variable {α ι : Type*}

def Flip (label : α → ι → Bool) (x y : α) (i : ι) : Prop := label x i ≠ label y i

inductive Walk (edge : α → α → Prop) : α → α → Nat → Prop
  | nil (x) : Walk edge x x 0
  | step {x y z n} : edge x y → Walk edge y z n → Walk edge x z (n + 1)

def Shortest (edge : α → α → Prop) (x z : α) (n : Nat) : Prop :=
  ∀ m, Walk edge x z m → n ≤ m

theorem Walk.reachable {edge : α → α → Prop} {x z : α} {n : Nat}
    (path : Walk edge x z n) : Relation.ReflTransGen edge x z := by
  induction path with
  | nil => exact .refl
  | step first _ ih => exact ih.head first

theorem exists_walk {edge : α → α → Prop} {x z : α}
    (path : Relation.ReflTransGen edge x z) : ∃ n, Walk edge x z n := by
  induction path using Relation.ReflTransGen.head_induction_on with
  | refl => exact ⟨0, .nil _⟩
  | head first _ ih =>
    obtain ⟨n, tail⟩ := ih
    exact ⟨n + 1, .step first tail⟩

def Contract (label : α → ι → Bool) (edge : α → α → Prop) : Prop :=
  ∀ x y z, edge x y → edge y z →
    (∃ i, Flip label x y i ∧ Flip label y z i) → x = z ∨ edge x z

def Swap (label : α → ι → Bool) (edge : α → α → Prop) : Prop :=
  ∀ x y z i, edge x y → edge y z → Flip label y z i →
    (∀ j, ¬ (Flip label x y j ∧ Flip label y z j)) →
    ∃ w, edge x w ∧ edge w z ∧ Flip label x w i

private theorem shortest_tail {edge : α → α → Prop} {x y z : α} {n : Nat}
    (first : edge x y) (shortest : Shortest edge x z (n + 1)) :
    Shortest edge y z n := by
  intro m shorter
  have bound := shortest (m + 1) (.step first shorter)
  exact Nat.le_of_succ_le_succ bound

private theorem two_steps_disjoint {label : α → ι → Bool} {edge : α → α → Prop}
    (contract : Contract label edge) {x y w z : α} {n : Nat}
    (first : edge x y) (second : edge y w) (rest : Walk edge w z n)
    (shortest : Shortest edge x z (n + 2)) :
    ∀ j, ¬ (Flip label x y j ∧ Flip label y w j) := by
  intro j repeated
  rcases contract x y w first second ⟨j, repeated⟩ with equal | shortcut
  · subst w
    have bound := shortest n rest
    exact Nat.not_succ_le_self n (Nat.le_trans (Nat.le_succ (n + 1)) bound)
  · have bound := shortest (n + 1) (.step shortcut rest)
    exact Nat.not_succ_le_self (n + 1) bound

/-- Move a requested endpoint flip into the first edge of a shortest walk. -/
theorem first_flip_of_shortest {label : α → ι → Bool} {edge : α → α → Prop}
    (contract : Contract label edge) (swap : Swap label edge) (n : Nat) :
    ∀ {x z : α} {i : ι}, Walk edge x z (n + 1) → Shortest edge x z (n + 1) →
      Flip label x z i → ∃ w, edge x w ∧ Walk edge w z n ∧ Flip label x w i := by
  induction n with
  | zero =>
    intro x z i path shortest requested
    cases path with
    | step first rest =>
      cases rest
      exact ⟨_, first, .nil _, requested⟩
  | succ n ih =>
    intro x z i path shortest requested
    cases path with
    | @step _ y _ _ first rest =>
      by_cases firstFlip : Flip label x y i
      · exact ⟨y, first, rest, firstFlip⟩
      have same : label x i = label y i := not_ne_iff.mp firstFlip
      have tailFlip : Flip label y z i := fun eq => requested (same.trans eq)
      obtain ⟨v, second, suffix, secondFlip⟩ :=
        ih rest (shortest_tail first shortest) tailFlip
      obtain ⟨w, first', second', moved⟩ :=
        swap x y v i first second secondFlip
          (two_steps_disjoint contract first second suffix shortest)
      exact ⟨w, first', .step second' suffix, moved⟩

/-- Every coordinate flipped by the first edge of a shortest walk differs at its endpoints. -/
theorem first_step_persists {label : α → ι → Bool} {edge : α → α → Prop}
    (contract : Contract label edge) (swap : Swap label edge) {x y z : α} {n : Nat}
    (first : edge x y) (rest : Walk edge y z n) (shortest : Shortest edge x z (n + 1))
    {i : ι} (initialFlip : Flip label x y i) : Flip label x z i := by
  intro same
  have tailFlip : Flip label y z i := fun eq => initialFlip (same.trans eq.symm)
  cases n with
  | zero =>
    cases rest
    exact tailFlip rfl
  | succ n =>
    obtain ⟨w, second, suffix, secondFlip⟩ :=
      first_flip_of_shortest contract swap n rest (shortest_tail first shortest) tailFlip
    exact two_steps_disjoint contract first second suffix shortest i ⟨initialFlip, secondFlip⟩

/-- The first step may contain any chosen endpoint flip and only endpoint flips. -/
theorem first_step_exchange {label : α → ι → Bool} {edge : α → α → Prop}
    (contract : Contract label edge) (swap : Swap label edge) {x z : α} {i : ι}
    (path : Relation.ReflTransGen edge x z) (requested : Flip label x z i) :
    ∃ w, edge x w ∧ Relation.ReflTransGen edge w z ∧ Flip label x w i ∧
      (∀ j, Flip label x w j → Flip label x z j) := by
  classical
  have existsWalk := exists_walk path
  have minimal := Nat.find_spec existsWalk
  have shortest : Shortest edge x z (Nat.find existsWalk) :=
    fun m candidate => Nat.find_min' existsWalk candidate
  generalize hn : Nat.find existsWalk = n at minimal shortest
  cases n with
  | zero =>
    cases minimal
    exact (requested rfl).elim
  | succ n =>
    obtain ⟨w, first, rest, moved⟩ :=
      first_flip_of_shortest contract swap n minimal shortest requested
    exact ⟨w, first, rest.reachable, moved,
      fun _ firstFlip => first_step_persists contract swap first rest shortest firstFlip⟩

/-- A walk annotated with the number of changes in a fixed Boolean coordinate. -/
inductive CountedWalk (label : α → ι → Bool) (edge : α → α → Prop) (i : ι) :
    α → α → Nat → Nat → Prop
  | nil (x) : CountedWalk label edge i x x 0 0
  | step {x y z n k} : edge x y → CountedWalk label edge i y z n k →
      CountedWalk label edge i x z (n + 1) (k + if label x i = label y i then 0 else 1)

theorem CountedWalk.walk {label : α → ι → Bool} {edge : α → α → Prop}
    {i : ι} {x z : α} {n k : Nat} (path : CountedWalk label edge i x z n k) :
    Walk edge x z n := by
  induction path with
  | nil => exact .nil _
  | step first _ ih => exact .step first ih

theorem Walk.counted {edge : α → α → Prop} {x z : α} {n : Nat}
    (path : Walk edge x z n) (label : α → ι → Bool) (i : ι) :
    ∃ k, CountedWalk label edge i x z n k := by
  induction path with
  | nil => exact ⟨0, .nil _⟩
  | step first _ ih =>
    obtain ⟨k, tail⟩ := ih
    exact ⟨_, .step first tail⟩

/-- A shortest walk changes each coordinate once if its endpoints differ there, and zero times otherwise. -/
theorem shortest_flip_count {label : α → ι → Bool} {edge : α → α → Prop}
    (contract : Contract label edge) (swap : Swap label edge) {i : ι} {x z : α} {n k : Nat}
    (path : CountedWalk label edge i x z n k) (shortest : Shortest edge x z n) :
    k = if label x i = label z i then 0 else 1 := by
  induction path with
  | nil => simp
  | @step x y z n k first rest ih =>
    have tailCount := ih (shortest_tail first shortest)
    by_cases unchanged : label x i = label y i
    · simpa [unchanged] using tailCount
    have endpointFlip : label x i ≠ label z i :=
      first_step_persists contract swap first rest.walk shortest unchanged
    have tailSame : label y i = label z i := by
      cases hx : label x i <;> cases hy : label y i <;> cases hz : label z i <;>
        simp_all
    simp [endpointFlip, tailCount, tailSame]

end CoverPath



namespace CoverFaces

open scoped symmDiff
open Relation

variable {I : Type*} [DecidableEq I]

def label (x : Vertex I) (i : I) : Bool := decide (i ∈ x)

theorem flip_iff (x y : Vertex I) (i : I) :
    CoverPath.Flip label x y i ↔ i ∈ x ∆ y := by
  simp only [CoverPath.Flip, label, Finset.mem_symmDiff]
  by_cases hx : i ∈ x <;> by_cases hy : i ∈ y <;> simp [hx,hy]

theorem short_first_step {R : Vertex I → Prop} (rules : RewriteLaws R)
    {x y : Vertex I} (reach : ReflTransGen (Neighbor R) x y) {i : I}
    (hi : i ∈ x ∆ y) :
    ∃ w, Short R x w ∧ ReflTransGen (Short R) w y ∧ i ∈ x ∆ w ∧ x ∆ w ⊆ x ∆ y := by
  have p : ReflTransGen (Short R) x y :=
    ReflTransGen.mono (fun _ _ => short_of_neighbor) _ _ reach
  have contract : ∀ a b c, Short R a b → Short R b c →
      (∃ j, CoverPath.Flip label a b j ∧ CoverPath.Flip label b c j) → a = c ∨ Short R a c := by
    intro a b c ab bc h
    obtain ⟨j,h1,h2⟩ := h
    exact rules.1 _ _ _ ab bc ⟨j,(flip_iff ..).mp h1,(flip_iff ..).mp h2⟩
  have commute : ∀ a b c j, Short R a b → Short R b c → CoverPath.Flip label b c j →
      (∀ k, ¬ (CoverPath.Flip label a b k ∧ CoverPath.Flip label b c k)) →
      ∃ w, Short R a w ∧ Short R w c ∧ CoverPath.Flip label a w j := by
    intro a b c j ab bc h1 hd
    obtain ⟨w,aw,wc,h⟩ := rules.2 _ _ _ _ ab bc ((flip_iff ..).mp h1)
      (fun k ⟨g1,g2⟩ => hd k ⟨(flip_iff ..).mpr g1,(flip_iff ..).mpr g2⟩)
    exact ⟨w,aw,wc,(flip_iff ..).mpr h⟩
  obtain ⟨w,aw,pw,hit,inside⟩ := CoverPath.first_step_exchange (label := label) (edge := Short R)
    contract commute p ((flip_iff ..).mpr hi)
  exact ⟨w,aw,pw,(flip_iff ..).mp hit,fun j hj => (flip_iff ..).mp (inside j ((flip_iff ..).mpr hj))⟩

theorem component_exchange {R : Vertex I → Prop} (rules : RewriteLaws R)
    {x y : Vertex I} (reach : ReflTransGen (Neighbor R) x y) {i : I} (hi : i ∈ x ∆ y) :
    ∃ w, ReflTransGen (Neighbor R) x w ∧
      (x ∆ w).card = 2 ∧ i ∈ x ∆ w ∧ x ∆ w ⊆ x ∆ y := by
  obtain ⟨w,h,_,hit,sub⟩ := short_first_step rules reach hi
  exact ⟨w,short_sound h,h.1,hit,sub⟩

theorem face_bridge {R : Vertex I → Prop} (rules : RewriteLaws R)
    {x y : Vertex I} (reach : ReflTransGen (Neighbor R) x y) (h2 : (x ∆ y).card = 2) :
    Short R x y := by
  have hne : (x ∆ y).Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨i,hi⟩ := hne
  obtain ⟨w,h,_,_,sub⟩ := short_first_step rules reach hi
  have eq := Finset.eq_of_subset_of_card_le sub (by rw [h.1,h2])
  have hw : w = y := by
    have congr := congrArg (fun a => x ∆ a) eq
    simpa only [symmDiff_symmDiff_cancel_left] using congr
  simpa [hw] using h

theorem six_faces_suffice {R : Vertex I → Prop} (localProof : LocalLaws R)
    {x y : Vertex I} (reach : ReflTransGen (Neighbor R) x y) :
    ((x ∆ y).card = 2 → Short R x y) ∧
    ∀ i ∈ x ∆ y, ∃ w, ReflTransGen (Neighbor R) x w ∧
      (x ∆ w).card = 2 ∧ i ∈ x ∆ w ∧ x ∆ w ⊆ x ∆ y :=
  ⟨face_bridge (local_to_rewrite localProof) reach,
    fun _ hi => component_exchange (local_to_rewrite localProof) reach hi⟩

end CoverFaces

theorem shortlex_cover_local_to_global {I : Type*} [DecidableEq I] {R : Finset I → Prop} (rules : CoverFaces.RewriteLaws R) {x y : Finset I} (reach : Relation.ReflTransGen (CoverFaces.Neighbor R) x y) : ((symmDiff x y).card = 2 → CoverFaces.Short R x y) ∧ ∀ i ∈ symmDiff x y, ∃ w, Relation.ReflTransGen (CoverFaces.Neighbor R) x w ∧ (symmDiff x w).card = 2 ∧ i ∈ symmDiff x w ∧ symmDiff x w ⊆ symmDiff x y := by
  exact ⟨CoverFaces.face_bridge rules reach, fun _ hi => CoverFaces.component_exchange rules reach hi⟩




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



open scoped symmDiff
open Relation

namespace CoverBoundaryFour

open CoverBridge (DeltaFour)

variable {I : Type*} [DecidableEq I]
abbrev Vertex (I : Type*) := Finset I

def Boundary (R : Vertex I → Prop) (x : Vertex I) : Prop :=
  R x ∧ ∃ e : I, ¬ R (x ∆ {e})

theorem translate_diff (base x y : Vertex I) : (base ∆ x) ∆ (base ∆ y) = x ∆ y := by
  rw [symmDiff_comm base x, CoverFaces.difference_chain]

theorem translate_delta {R : Vertex I → Prop} (d : DeltaFour R) (base : Vertex I) :
    DeltaFour (fun x => R (base ∆ x)) := by
  intro x y hx hy hcard i hi
  have hi' : i ∈ (base ∆ x) ∆ (base ∆ y) := by rwa [translate_diff]
  have H := d (base ∆ x) (base ∆ y) hx hy (by simpa only [translate_diff] using hcard) i hi'
  rw [translate_diff] at H
  simpa only [symmDiff_assoc] using H

end CoverBoundaryFour

namespace CoverBoundaryFour

open CoverBridge (DeltaFour)

variable {I : Type*} [DecidableEq I]

macro "cube_set" : tactic => `(tactic| (ext t; simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton, Finset.notMem_empty]; grind))

macro "cube_card" : tactic =>
  `(tactic| (first
    | exact Finset.card_le_four
    | exact Finset.card_le_three.trans (by decide)
    | exact Finset.card_le_two.trans (by decide)))

private theorem triple_red {R : Vertex I → Prop} (dRed : DeltaFour R)
    (_dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (whole : R {a,b,c,d}) (aRed : R {a})
    (acBlue : ¬ R {a,c}) (adBlue : ¬ R {a,d}) : R {a,c,d} := by
  classical
  have red_exchange (fromColor : R ({a,b,c,d} : Vertex I)) (toColor : R ({a} : Vertex I)) : R ({a,c,d} : Vertex I) ∨ R ({a,d} : Vertex I) ∨ R ({a,c} : Vertex I) := by
    have diff : ({a,b,c,d} : Vertex I) ∆ ({a} : Vertex I) = {b,c,d} := by cube_set
    have reason := dRed ({a,b,c,d} : Vertex I) ({a} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
    have row1 : ({a,b,c,d} : Vertex I) ∆ {b,c} = {a,d} := by cube_set
    have row2 : ({a,b,c,d} : Vertex I) ∆ {b,d} = {a,c} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have red_exchange_colors := red_exchange whole aRed
  grind

private theorem none_with_blue_b {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (zero : R ∅) (abcRed : R {a,b,c}) (blueB : ¬R {b})
    (abBlue : ¬ R {a,b}) (bcdBlue : ¬ R {b,c,d}) (whole : R {a,b,c,d}) : False := by
  classical
  have red_exchange (fromColor : R (∅ : Vertex I)) (toColor : R ({a,b,c} : Vertex I)) : R ({b} : Vertex I) ∨ R ({a,b} : Vertex I) ∨ R ({b,c} : Vertex I) := by
    have diff : (∅ : Vertex I) ∆ ({a,b,c} : Vertex I) = {a,b,c} := by cube_set
    have reason := dRed (∅ : Vertex I) ({a,b,c} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
    rw [diff] at reason
    have row0 : (∅ : Vertex I) ∆ {b} = {b} := by cube_set
    have row1 : (∅ : Vertex I) ∆ {b,a} = {a,b} := by cube_set
    have row2 : (∅ : Vertex I) ∆ {b,c} = {b,c} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have red_exchange_colors := red_exchange zero abcRed
  have bcRed : R ({b,c} : Vertex I) := by grind
  have blue_exchange (fromColor : ¬ R ({a,b} : Vertex I)) (toColor : ¬ R ({b,c,d} : Vertex I)) : ¬ R ({a,b,c} : Vertex I) ∨ ¬ R ({b,c} : Vertex I) ∨ ¬ R ({a,b,c,d} : Vertex I) := by
    have diff : ({a,b} : Vertex I) ∆ ({b,c,d} : Vertex I) = {a,c,d} := by cube_set
    have reason := dBlue ({a,b} : Vertex I) ({b,c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) c (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b} : Vertex I) ∆ {c} = {a,b,c} := by cube_set
    have row1 : ({a,b} : Vertex I) ∆ {c,a} = {b,c} := by cube_set
    have row2 : ({a,b} : Vertex I) ∆ {c,d} = {a,b,c,d} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_colors := blue_exchange abBlue bcdBlue
  grind

private theorem none_isolated {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hx : Boundary R ∅) (hy : Boundary R {a,b,c,d}) (aRed : R {a})
    (abBlue : ¬R {a,b}) (acBlue : ¬R {a,c}) (adBlue : ¬R {a,d}) : False := by
  classical
  have zero := hx.1
  have whole := hy.1
  have acdRed := triple_red dRed dBlue hab hac had hbc hbd hcd whole aRed acBlue adBlue
  have abdRed := triple_red dRed dBlue hac hab had (Ne.symm hbc) hcd hbd (by rwa [show ({a,c,b,d} : Vertex I) = {a,b,c,d} by cube_set]) aRed abBlue adBlue
  have abcRed := triple_red dRed dBlue had hab hac (Ne.symm hbd) (Ne.symm hcd) hbc (by rwa [show ({a,d,b,c} : Vertex I) = {a,b,c,d} by cube_set]) aRed abBlue acBlue
  have bcdBlue : ¬ R {b,c,d} := by
    obtain ⟨f, fBlue_raw⟩ := hy.2
    by_cases f_a : f = a
    · subst f
      have fBlue : ¬ R ({b,c,d} : Vertex I) := by
        have eq : ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} := by cube_set
        simpa only [eq] using fBlue_raw
      exact fBlue
    by_cases f_b : f = b
    · subst f
      have fBlue : ¬ R ({a,c,d} : Vertex I) := by
        have eq : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
        simpa only [eq] using fBlue_raw
      grind
    by_cases f_c : f = c
    · subst f
      have fBlue : ¬ R ({a,b,d} : Vertex I) := by
        have eq : ({a,b,c,d} : Vertex I) ∆ {c} = {a,b,d} := by cube_set
        simpa only [eq] using fBlue_raw
      grind
    by_cases f_d : f = d
    · subst f
      have fBlue : ¬ R ({a,b,c} : Vertex I) := by
        have eq : ({a,b,c,d} : Vertex I) ∆ {d} = {a,b,c} := by cube_set
        simpa only [eq] using fBlue_raw
      grind
    have fBlue : ¬ R ({a,b,c,d,f} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
      simpa only [eq] using fBlue_raw
    have outward_exchange (fromColor : ¬ R ({a,b,c,d,f} : Vertex I)) (toColor : ¬ R ({a,b} : Vertex I)) : ¬ R ({a,b,c,d} : Vertex I) ∨ ¬ R ({a,b,d} : Vertex I) ∨ ¬ R ({a,b,c} : Vertex I) := by
      have diff : ({a,b,c,d,f} : Vertex I) ∆ ({a,b} : Vertex I) = {c,d,f} := by cube_set
      have reason := dBlue ({a,b,c,d,f} : Vertex I) ({a,b} : Vertex I) fromColor toColor (by rw [diff]; cube_card) f (by simp [diff])
      rw [diff] at reason
      have row0 : ({a,b,c,d,f} : Vertex I) ∆ {f} = {a,b,c,d} := by cube_set
      have row1 : ({a,b,c,d,f} : Vertex I) ∆ {f,c} = {a,b,d} := by cube_set
      have row2 : ({a,b,c,d,f} : Vertex I) ∆ {f,d} = {a,b,c} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have outward_exchange_colors := outward_exchange fBlue abBlue
    grind
  obtain ⟨e, eBlue_raw⟩ := hx.2
  by_cases e_a : e = a
  · subst e
    have eBlue : ¬ R ({a} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {a} = {a} := by cube_set
      simpa only [eq] using eBlue_raw
    grind
  by_cases e_b : e = b
  · subst e
    have eBlue : ¬ R ({b} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {b} = {b} := by cube_set
      simpa only [eq] using eBlue_raw
    exact none_with_blue_b dRed dBlue hab hac had hbc hbd hcd zero abcRed eBlue abBlue bcdBlue whole
  by_cases e_c : e = c
  · subst e
    have eBlue : ¬ R ({c} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {c} = {c} := by cube_set
      simpa only [eq] using eBlue_raw
    exact none_with_blue_b dRed dBlue hac hab had (Ne.symm hbc) hcd hbd zero (by rwa [show ({a,c,b} : Vertex I) = {a,b,c} by cube_set]) eBlue acBlue (by rwa [show ({c,b,d} : Vertex I) = {b,c,d} by cube_set]) (by rwa [show ({a,c,b,d} : Vertex I) = {a,b,c,d} by cube_set])
  by_cases e_d : e = d
  · subst e
    have eBlue : ¬ R ({d} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {d} = {d} := by cube_set
      simpa only [eq] using eBlue_raw
    exact none_with_blue_b dRed dBlue had hab hac (Ne.symm hbd) (Ne.symm hcd) hbc zero (by rwa [show ({a,d,b} : Vertex I) = {a,b,d} by cube_set]) eBlue adBlue (by rwa [show ({d,b,c} : Vertex I) = {b,c,d} by cube_set]) (by rwa [show ({a,d,b,c} : Vertex I) = {a,b,c,d} by cube_set])
  have eBlue : ¬ R ({e} : Vertex I) := by
    have eq : (∅ : Vertex I) ∆ {e} = {e} := by cube_set
    simpa only [eq] using eBlue_raw
  have outward_exchange (fromColor : ¬ R ({e} : Vertex I)) (toColor : ¬ R ({a,b} : Vertex I)) : ¬ R (∅ : Vertex I) ∨ ¬ R ({a} : Vertex I) ∨ ¬ R ({b} : Vertex I) := by
    have diff : ({e} : Vertex I) ∆ ({a,b} : Vertex I) = {a,b,e} := by cube_set
    have reason := dBlue ({e} : Vertex I) ({a,b} : Vertex I) fromColor toColor (by rw [diff]; cube_card) e (by simp [diff])
    rw [diff] at reason
    have row0 : ({e} : Vertex I) ∆ {e} = ∅ := by cube_set
    have row1 : ({e} : Vertex I) ∆ {e,a} = {a} := by cube_set
    have row2 : ({e} : Vertex I) ∆ {e,b} = {b} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have outward_exchange_colors := outward_exchange eBlue abBlue
  have blueB : ¬ R ({b} : Vertex I) := by grind
  exact none_with_blue_b dRed dBlue hab hac had hbc hbd hcd zero abcRed blueB abBlue bcdBlue whole

private theorem one_isolated {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hx : Boundary R ∅) (hy : Boundary R {a,b,c,d}) (aRed : R {a})
    (abRed : R {a,b}) (isob : ∀ j, R (({a,b} : Vertex I) ∆ {j}))
    (acBlue : ¬R {a,c}) (adBlue : ¬R {a,d}) : False := by
  classical
  have zero := hx.1
  have whole := hy.1
  have bRed_raw := isob a
  have bRed : R ({b} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {a} = {b} := by cube_set
    simpa only [row] using bRed_raw
  have abcRed_raw := isob c
  have abcRed : R ({a,b,c} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {c} = {a,b,c} := by cube_set
    simpa only [row] using abcRed_raw
  have abdRed_raw := isob d
  have abdRed : R ({a,b,d} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {d} = {a,b,d} := by cube_set
    simpa only [row] using abdRed_raw
  obtain ⟨f, fBlue_raw⟩ := hy.2
  by_cases f_a : f = a
  · subst f
    have fBlue : ¬ R ({b,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    have blue_exchange_c (fromColor : ¬ R ({a,c} : Vertex I)) (toColor : ¬ R ({b,c,d} : Vertex I)) : ¬ R ({a,b,c} : Vertex I) ∨ ¬ R ({b,c} : Vertex I) ∨ ¬ R ({a,b,c,d} : Vertex I) := by
      have diff : ({a,c} : Vertex I) ∆ ({b,c,d} : Vertex I) = {a,b,d} := by cube_set
      have reason := dBlue ({a,c} : Vertex I) ({b,c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
      rw [diff] at reason
      have row0 : ({a,c} : Vertex I) ∆ {b} = {a,b,c} := by cube_set
      have row1 : ({a,c} : Vertex I) ∆ {b,a} = {b,c} := by cube_set
      have row2 : ({a,c} : Vertex I) ∆ {b,d} = {a,b,c,d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_c_colors := blue_exchange_c acBlue fBlue
    have bcBlue : ¬ R ({b,c} : Vertex I) := by grind
    have blue_exchange_d (fromColor : ¬ R ({a,d} : Vertex I)) (toColor : ¬ R ({b,c,d} : Vertex I)) : ¬ R ({a,b,d} : Vertex I) ∨ ¬ R ({b,d} : Vertex I) ∨ ¬ R ({a,b,c,d} : Vertex I) := by
      have diff : ({a,d} : Vertex I) ∆ ({b,c,d} : Vertex I) = {a,b,c} := by cube_set
      have reason := dBlue ({a,d} : Vertex I) ({b,c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
      rw [diff] at reason
      have row0 : ({a,d} : Vertex I) ∆ {b} = {a,b,d} := by cube_set
      have row1 : ({a,d} : Vertex I) ∆ {b,a} = {b,d} := by cube_set
      have row2 : ({a,d} : Vertex I) ∆ {b,c} = {a,b,c,d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_d_colors := blue_exchange_d adBlue fBlue
    have bdBlue : ¬ R ({b,d} : Vertex I) := by grind
    have cdBlue : ¬ R {c,d} := by
      intro cdRed
      have red_exchange (fromColor : R ({c,d} : Vertex I)) (toColor : R ({b} : Vertex I)) : R ({b,c,d} : Vertex I) ∨ R ({b,d} : Vertex I) ∨ R ({b,c} : Vertex I) := by
        have diff : ({c,d} : Vertex I) ∆ ({b} : Vertex I) = {b,c,d} := by cube_set
        have reason := dRed ({c,d} : Vertex I) ({b} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
        rw [diff] at reason
        have row0 : ({c,d} : Vertex I) ∆ {b} = {b,c,d} := by cube_set
        have row1 : ({c,d} : Vertex I) ∆ {b,c} = {b,d} := by cube_set
        have row2 : ({c,d} : Vertex I) ∆ {b,d} = {b,c} := by cube_set
        simp [Finset.exists_mem_insert, *] at reason <;> grind
      have red_exchange_colors := red_exchange cdRed bRed
      grind
    have red_exchange (fromColor : R ({a,b,c,d} : Vertex I)) (toColor : R (∅ : Vertex I)) : R ({b,c,d} : Vertex I) ∨ R ({c,d} : Vertex I) ∨ R ({b,d} : Vertex I) ∨ R ({b,c} : Vertex I) := by
      have diff : ({a,b,c,d} : Vertex I) ∆ (∅ : Vertex I) = {a,b,c,d} := by cube_set
      have reason := dRed ({a,b,c,d} : Vertex I) (∅ : Vertex I) fromColor toColor (by rw [diff]; cube_card) a (by simp [diff])
      rw [diff] at reason
      have row0 : ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} := by cube_set
      have row1 : ({a,b,c,d} : Vertex I) ∆ {a,b} = {c,d} := by cube_set
      have row2 : ({a,b,c,d} : Vertex I) ∆ {a,c} = {b,d} := by cube_set
      have row3 : ({a,b,c,d} : Vertex I) ∆ {a,d} = {b,c} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have red_exchange_colors := red_exchange whole zero
    grind
  by_cases f_b : f = b
  · subst f
    have fBlue : ¬ R ({a,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    have red_exchange (fromColor : R ({a,b,c,d} : Vertex I)) (toColor : R (∅ : Vertex I)) : R ({a,c,d} : Vertex I) ∨ R ({c,d} : Vertex I) ∨ R ({a,d} : Vertex I) ∨ R ({a,c} : Vertex I) := by
      have diff : ({a,b,c,d} : Vertex I) ∆ (∅ : Vertex I) = {a,b,c,d} := by cube_set
      have reason := dRed ({a,b,c,d} : Vertex I) (∅ : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
      rw [diff] at reason
      have row0 : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
      have row1 : ({a,b,c,d} : Vertex I) ∆ {b,a} = {c,d} := by cube_set
      have row2 : ({a,b,c,d} : Vertex I) ∆ {b,c} = {a,d} := by cube_set
      have row3 : ({a,b,c,d} : Vertex I) ∆ {b,d} = {a,c} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have red_exchange_colors := red_exchange whole zero
    have cdRed : R ({c,d} : Vertex I) := by grind
    have red_exchange_c (fromColor : R ({a} : Vertex I)) (toColor : R ({c,d} : Vertex I)) : R ({a,c} : Vertex I) ∨ R ({c} : Vertex I) ∨ R ({a,c,d} : Vertex I) := by
      have diff : ({a} : Vertex I) ∆ ({c,d} : Vertex I) = {a,c,d} := by cube_set
      have reason := dRed ({a} : Vertex I) ({c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) c (by simp [diff])
      rw [diff] at reason
      have row0 : ({a} : Vertex I) ∆ {c} = {a,c} := by cube_set
      have row1 : ({a} : Vertex I) ∆ {c,a} = {c} := by cube_set
      have row2 : ({a} : Vertex I) ∆ {c,d} = {a,c,d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have red_exchange_c_colors := red_exchange_c aRed cdRed
    have cRed : R ({c} : Vertex I) := by grind
    have red_exchange_d (fromColor : R ({a} : Vertex I)) (toColor : R ({c,d} : Vertex I)) : R ({a,d} : Vertex I) ∨ R ({d} : Vertex I) ∨ R ({a,c,d} : Vertex I) := by
      have diff : ({a} : Vertex I) ∆ ({c,d} : Vertex I) = {a,c,d} := by cube_set
      have reason := dRed ({a} : Vertex I) ({c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) d (by simp [diff])
      rw [diff] at reason
      have row0 : ({a} : Vertex I) ∆ {d} = {a,d} := by cube_set
      have row1 : ({a} : Vertex I) ∆ {d,a} = {d} := by cube_set
      have row2 : ({a} : Vertex I) ∆ {d,c} = {a,c,d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have red_exchange_d_colors := red_exchange_d aRed cdRed
    have singletonD : R ({d} : Vertex I) := by grind
    obtain ⟨e,eBlue_raw⟩ := hx.2
    by_cases e_a : e = a
    · subst e
      have eBlue : ¬ R ({a} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {a} = {a} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_b : e = b
    · subst e
      have eBlue : ¬ R ({b} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {b} = {b} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_c : e = c
    · subst e
      have eBlue : ¬ R ({c} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {c} = {c} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_d : e = d
    · subst e
      have eBlue : ¬ R ({d} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {d} = {d} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    have eBlue : ¬ R ({e} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {e} = {e} := by cube_set
      simpa only [eq] using eBlue_raw
    have blue_exchange (fromColor : ¬ R ({e} : Vertex I)) (toColor : ¬ R ({a,c} : Vertex I)) : ¬ R (∅ : Vertex I) ∨ ¬ R ({a} : Vertex I) ∨ ¬ R ({c} : Vertex I) := by
      have diff : ({e} : Vertex I) ∆ ({a,c} : Vertex I) = {a,c,e} := by cube_set
      have reason := dBlue ({e} : Vertex I) ({a,c} : Vertex I) fromColor toColor (by rw [diff]; cube_card) e (by simp [diff])
      rw [diff] at reason
      have row0 : ({e} : Vertex I) ∆ {e} = ∅ := by cube_set
      have row1 : ({e} : Vertex I) ∆ {e,a} = {a} := by cube_set
      have row2 : ({e} : Vertex I) ∆ {e,c} = {c} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_colors := blue_exchange eBlue acBlue
    grind
  by_cases f_c : f = c
  · subst f
    have fBlue : ¬ R ({a,b,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {c} = {a,b,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_d : f = d
  · subst f
    have fBlue : ¬ R ({a,b,c} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {d} = {a,b,c} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  have fBlue : ¬ R ({a,b,c,d,f} : Vertex I) := by
    have eq : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
    simpa only [eq] using fBlue_raw
  have abfRed_raw := isob f
  have abfRed : R ({a,b,f} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {f} = {a,b,f} := by cube_set
    simpa only [row] using abfRed_raw
  have blue_exchange_c (fromColor : ¬ R ({a,c} : Vertex I)) (toColor : ¬ R ({a,b,c,d,f} : Vertex I)) : ¬ R ({a,b,c} : Vertex I) ∨ ¬ R ({a,b,c,d} : Vertex I) ∨ ¬ R ({a,b,c,f} : Vertex I) := by
    have diff : ({a,c} : Vertex I) ∆ ({a,b,c,d,f} : Vertex I) = {b,d,f} := by cube_set
    have reason := dBlue ({a,c} : Vertex I) ({a,b,c,d,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,c} : Vertex I) ∆ {b} = {a,b,c} := by cube_set
    have row1 : ({a,c} : Vertex I) ∆ {b,d} = {a,b,c,d} := by cube_set
    have row2 : ({a,c} : Vertex I) ∆ {b,f} = {a,b,c,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_c_colors := blue_exchange_c acBlue fBlue
  have abcfBlue : ¬ R ({a,b,c,f} : Vertex I) := by grind
  have blue_exchange_d (fromColor : ¬ R ({a,d} : Vertex I)) (toColor : ¬ R ({a,b,c,f} : Vertex I)) : ¬ R ({a,b,d} : Vertex I) ∨ ¬ R ({a,b,c,d} : Vertex I) ∨ ¬ R ({a,b} : Vertex I) ∨ ¬ R ({a,b,d,f} : Vertex I) := by
    have diff : ({a,d} : Vertex I) ∆ ({a,b,c,f} : Vertex I) = {b,c,d,f} := by cube_set
    have reason := dBlue ({a,d} : Vertex I) ({a,b,c,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) b (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,d} : Vertex I) ∆ {b} = {a,b,d} := by cube_set
    have row1 : ({a,d} : Vertex I) ∆ {b,c} = {a,b,c,d} := by cube_set
    have row2 : ({a,d} : Vertex I) ∆ {b,d} = {a,b} := by cube_set
    have row3 : ({a,d} : Vertex I) ∆ {b,f} = {a,b,d,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_d_colors := blue_exchange_d adBlue abcfBlue
  have abdfBlue : ¬ R ({a,b,d,f} : Vertex I) := by grind
  have red_exchange (fromColor : R ({a,b,c,d} : Vertex I)) (toColor : R ({a,b,f} : Vertex I)) : R ({a,b,c,d,f} : Vertex I) ∨ R ({a,b,d,f} : Vertex I) ∨ R ({a,b,c,f} : Vertex I) := by
    have diff : ({a,b,c,d} : Vertex I) ∆ ({a,b,f} : Vertex I) = {c,d,f} := by cube_set
    have reason := dRed ({a,b,c,d} : Vertex I) ({a,b,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) f (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
    have row1 : ({a,b,c,d} : Vertex I) ∆ {f,c} = {a,b,d,f} := by cube_set
    have row2 : ({a,b,c,d} : Vertex I) ∆ {f,d} = {a,b,c,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have red_exchange_colors := red_exchange whole abfRed
  grind

private theorem two_isolated {R : Vertex I → Prop} (_dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hx : Boundary R ∅) (hy : Boundary R {a,b,c,d}) (aRed : R {a})
    (isob : ∀ j, R (({a,b} : Vertex I) ∆ {j}))
    (isoc : ∀ j, R (({a,c} : Vertex I) ∆ {j})) (adBlue : ¬R {a,d}) : False := by
  classical
  have zero := hx.1
  have whole := hy.1
  have bRed_raw := isob a
  have bRed : R ({b} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {a} = {b} := by cube_set
    simpa only [row] using bRed_raw
  have cRed_raw := isoc a
  have cRed : R ({c} : Vertex I) := by
    have row : ({a,c} : Vertex I) ∆ {a} = {c} := by cube_set
    simpa only [row] using cRed_raw
  have abcRed_raw := isob c
  have abcRed : R ({a,b,c} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {c} = {a,b,c} := by cube_set
    simpa only [row] using abcRed_raw
  have abdRed_raw := isob d
  have abdRed : R ({a,b,d} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {d} = {a,b,d} := by cube_set
    simpa only [row] using abdRed_raw
  have acdRed_raw := isoc d
  have acdRed : R ({a,c,d} : Vertex I) := by
    have row : ({a,c} : Vertex I) ∆ {d} = {a,c,d} := by cube_set
    simpa only [row] using acdRed_raw
  have bcdRed : R {b,c,d} := by
    by_contra bcdBlue
    have blue_exchange (fromColor : ¬ R ({b,c,d} : Vertex I)) (toColor : ¬ R ({a,d} : Vertex I)) : ¬ R ({a,b,c,d} : Vertex I) ∨ ¬ R ({a,c,d} : Vertex I) ∨ ¬ R ({a,b,d} : Vertex I) := by
      have diff : ({b,c,d} : Vertex I) ∆ ({a,d} : Vertex I) = {a,b,c} := by cube_set
      have reason := dBlue ({b,c,d} : Vertex I) ({a,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) a (by simp [diff])
      rw [diff] at reason
      have row0 : ({b,c,d} : Vertex I) ∆ {a} = {a,b,c,d} := by cube_set
      have row1 : ({b,c,d} : Vertex I) ∆ {a,b} = {a,c,d} := by cube_set
      have row2 : ({b,c,d} : Vertex I) ∆ {a,c} = {a,b,d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_colors := blue_exchange bcdBlue adBlue
    grind
  have blueD : ¬ R {d} := by
    obtain ⟨e,eBlue_raw⟩ := hx.2
    by_cases e_a : e = a
    · subst e
      have eBlue : ¬ R ({a} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {a} = {a} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_b : e = b
    · subst e
      have eBlue : ¬ R ({b} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {b} = {b} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_c : e = c
    · subst e
      have eBlue : ¬ R ({c} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {c} = {c} := by cube_set
        simpa only [eq] using eBlue_raw
      grind
    by_cases e_d : e = d
    · subst e
      have eBlue : ¬ R ({d} : Vertex I) := by
        have eq : (∅ : Vertex I) ∆ {d} = {d} := by cube_set
        simpa only [eq] using eBlue_raw
      exact eBlue
    have eBlue : ¬ R ({e} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {e} = {e} := by cube_set
      simpa only [eq] using eBlue_raw
    have blue_exchange (fromColor : ¬ R ({e} : Vertex I)) (toColor : ¬ R ({a,d} : Vertex I)) : ¬ R (∅ : Vertex I) ∨ ¬ R ({a} : Vertex I) ∨ ¬ R ({d} : Vertex I) := by
      have diff : ({e} : Vertex I) ∆ ({a,d} : Vertex I) = {a,d,e} := by cube_set
      have reason := dBlue ({e} : Vertex I) ({a,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) e (by simp [diff])
      rw [diff] at reason
      have row0 : ({e} : Vertex I) ∆ {e} = ∅ := by cube_set
      have row1 : ({e} : Vertex I) ∆ {e,a} = {a} := by cube_set
      have row2 : ({e} : Vertex I) ∆ {e,d} = {d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_colors := blue_exchange eBlue adBlue
    grind
  obtain ⟨f,fBlue_raw⟩ := hy.2
  by_cases f_a : f = a
  · subst f
    have fBlue : ¬ R ({b,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_b : f = b
  · subst f
    have fBlue : ¬ R ({a,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_c : f = c
  · subst f
    have fBlue : ¬ R ({a,b,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {c} = {a,b,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_d : f = d
  · subst f
    have fBlue : ¬ R ({a,b,c} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {d} = {a,b,c} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  have fBlue : ¬ R ({a,b,c,d,f} : Vertex I) := by
    have eq : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
    simpa only [eq] using fBlue_raw
  have blue_exchange (fromColor : ¬ R ({a,b,c,d,f} : Vertex I)) (toColor : ¬ R ({d} : Vertex I)) : ¬ R ({a,b,c,d} : Vertex I) ∨ ¬ R ({b,c,d} : Vertex I) ∨ ¬ R ({a,c,d} : Vertex I) ∨ ¬ R ({a,b,d} : Vertex I) := by
    have diff : ({a,b,c,d,f} : Vertex I) ∆ ({d} : Vertex I) = {a,b,c,f} := by cube_set
    have reason := dBlue ({a,b,c,d,f} : Vertex I) ({d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) f (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d,f} : Vertex I) ∆ {f} = {a,b,c,d} := by cube_set
    have row1 : ({a,b,c,d,f} : Vertex I) ∆ {f,a} = {b,c,d} := by cube_set
    have row2 : ({a,b,c,d,f} : Vertex I) ∆ {f,b} = {a,c,d} := by cube_set
    have row3 : ({a,b,c,d,f} : Vertex I) ∆ {f,c} = {a,b,d} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_colors := blue_exchange fBlue blueD
  grind

private def RightHelper (R : Vertex I → Prop) (a b c d : I) : Prop :=
  R {a,b,c} → R {b,c,d} →
    ∃ f : I, ¬ R (({b,c} : Vertex I) ∆ {f}) ∧ ¬ R (({a,b,c,d} : Vertex I) ∆ {f})

private theorem three_isolated {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hx : Boundary R ∅) (hy : Boundary R {a,b,c,d})
    (helper : RightHelper R a b c d) (aRed : R {a})
    (isob : ∀ j, R (({a,b} : Vertex I) ∆ {j}))
    (isoc : ∀ j, R (({a,c} : Vertex I) ∆ {j}))
    (isod : ∀ j, R (({a,d} : Vertex I) ∆ {j})) : False := by
  classical
  have zero := hx.1
  have whole := hy.1
  have bRed_raw := isob a
  have bRed : R ({b} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {a} = {b} := by cube_set
    simpa only [row] using bRed_raw
  have cRed_raw := isoc a
  have cRed : R ({c} : Vertex I) := by
    have row : ({a,c} : Vertex I) ∆ {a} = {c} := by cube_set
    simpa only [row] using cRed_raw
  have singletonDRaw := isod a
  have singletonD : R ({d} : Vertex I) := by
    have row : ({a,d} : Vertex I) ∆ {a} = {d} := by cube_set
    simpa only [row] using singletonDRaw
  have abcRed_raw := isob c
  have abcRed : R ({a,b,c} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {c} = {a,b,c} := by cube_set
    simpa only [row] using abcRed_raw
  have abdRed_raw := isob d
  have abdRed : R ({a,b,d} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {d} = {a,b,d} := by cube_set
    simpa only [row] using abdRed_raw
  have acdRed_raw := isoc d
  have acdRed : R ({a,c,d} : Vertex I) := by
    have row : ({a,c} : Vertex I) ∆ {d} = {a,c,d} := by cube_set
    simpa only [row] using acdRed_raw
  obtain ⟨e,eBlue_raw⟩ := hx.2
  by_cases e_a : e = a
  · subst e
    have eBlue : ¬ R ({a} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {a} = {a} := by cube_set
      simpa only [eq] using eBlue_raw
    grind
  by_cases e_b : e = b
  · subst e
    have eBlue : ¬ R ({b} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {b} = {b} := by cube_set
      simpa only [eq] using eBlue_raw
    grind
  by_cases e_c : e = c
  · subst e
    have eBlue : ¬ R ({c} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {c} = {c} := by cube_set
      simpa only [eq] using eBlue_raw
    grind
  by_cases e_d : e = d
  · subst e
    have eBlue : ¬ R ({d} : Vertex I) := by
      have eq : (∅ : Vertex I) ∆ {d} = {d} := by cube_set
      simpa only [eq] using eBlue_raw
    grind
  have eBlue : ¬ R ({e} : Vertex I) := by
    have eq : (∅ : Vertex I) ∆ {e} = {e} := by cube_set
    simpa only [eq] using eBlue_raw
  have bcdRed : R {b,c,d} := by
    by_contra bcdBlue
    have blue_exchange (fromColor : ¬ R ({e} : Vertex I)) (toColor : ¬ R ({b,c,d} : Vertex I)) : ¬ R (∅ : Vertex I) ∨ ¬ R ({b} : Vertex I) ∨ ¬ R ({c} : Vertex I) ∨ ¬ R ({d} : Vertex I) := by
      have diff : ({e} : Vertex I) ∆ ({b,c,d} : Vertex I) = {b,c,d,e} := by cube_set
      have reason := dBlue ({e} : Vertex I) ({b,c,d} : Vertex I) fromColor toColor (by rw [diff]; cube_card) e (by simp [diff])
      rw [diff] at reason
      have row0 : ({e} : Vertex I) ∆ {e} = ∅ := by cube_set
      have row1 : ({e} : Vertex I) ∆ {e,b} = {b} := by cube_set
      have row2 : ({e} : Vertex I) ∆ {e,c} = {c} := by cube_set
      have row3 : ({e} : Vertex I) ∆ {e,d} = {d} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have blue_exchange_colors := blue_exchange eBlue bcdBlue
    grind
  obtain ⟨f,midBlue_raw,fBlue_raw⟩ := helper abcRed bcdRed
  by_cases f_a : f = a
  · subst f
    have fBlue : ¬ R ({b,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_b : f = b
  · subst f
    have fBlue : ¬ R ({a,c,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {b} = {a,c,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_c : f = c
  · subst f
    have fBlue : ¬ R ({a,b,d} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {c} = {a,b,d} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  by_cases f_d : f = d
  · subst f
    have fBlue : ¬ R ({a,b,c} : Vertex I) := by
      have eq : ({a,b,c,d} : Vertex I) ∆ {d} = {a,b,c} := by cube_set
      simpa only [eq] using fBlue_raw
    grind
  have fBlue : ¬ R ({a,b,c,d,f} : Vertex I) := by
    have eq : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
    simpa only [eq] using fBlue_raw
  have blueSingleton : ¬R {f} := by
    by_cases heq : e = f
    · simpa [←heq] using eBlue
    have midBlue : ¬ R ({b,c,f} : Vertex I) := by
      have eq : ({b,c} : Vertex I) ∆ {f} = {b,c,f} := by cube_set
      simpa only [eq] using midBlue_raw
    have singleton_exchange (fromColor : ¬ R ({e} : Vertex I)) (toColor : ¬ R ({b,c,f} : Vertex I)) :
        ¬ R (∅ : Vertex I) ∨ ¬ R ({b} : Vertex I) ∨ ¬ R ({c} : Vertex I) ∨ ¬ R ({f} : Vertex I) := by
      have diff : ({e} : Vertex I) ∆ ({b,c,f} : Vertex I) = {b,c,e,f} := by cube_set
      have reason := dBlue ({e} : Vertex I) ({b,c,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) e (by simp [diff])
      rw [diff] at reason
      have row0 : ({e} : Vertex I) ∆ {e} = ∅ := by cube_set
      have row1 : ({e} : Vertex I) ∆ {e,b} = {b} := by cube_set
      have row2 : ({e} : Vertex I) ∆ {e,c} = {c} := by cube_set
      have row3 : ({e} : Vertex I) ∆ {e,f} = {f} := by cube_set
      simp [Finset.exists_mem_insert, *] at reason <;> grind
    have singleton_exchange_colors := singleton_exchange eBlue midBlue
    grind
  have abfRed_raw := isob f
  have abfRed : R ({a,b,f} : Vertex I) := by
    have row : ({a,b} : Vertex I) ∆ {f} = {a,b,f} := by cube_set
    simpa only [row] using abfRed_raw
  have acfRed_raw := isoc f
  have acfRed : R ({a,c,f} : Vertex I) := by
    have row : ({a,c} : Vertex I) ∆ {f} = {a,c,f} := by cube_set
    simpa only [row] using acfRed_raw
  have adfRed_raw := isod f
  have adfRed : R ({a,d,f} : Vertex I) := by
    have row : ({a,d} : Vertex I) ∆ {f} = {a,d,f} := by cube_set
    simpa only [row] using adfRed_raw
  have blue_exchange (fromColor : ¬ R ({f} : Vertex I)) (toColor : ¬ R ({a,b,c,d,f} : Vertex I)) : ¬ R ({a,f} : Vertex I) ∨ ¬ R ({a,b,f} : Vertex I) ∨ ¬ R ({a,c,f} : Vertex I) ∨ ¬ R ({a,d,f} : Vertex I) := by
    have diff : ({f} : Vertex I) ∆ ({a,b,c,d,f} : Vertex I) = {a,b,c,d} := by cube_set
    have reason := dBlue ({f} : Vertex I) ({a,b,c,d,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) a (by simp [diff])
    rw [diff] at reason
    have row0 : ({f} : Vertex I) ∆ {a} = {a,f} := by cube_set
    have row1 : ({f} : Vertex I) ∆ {a,b} = {a,b,f} := by cube_set
    have row2 : ({f} : Vertex I) ∆ {a,c} = {a,c,f} := by cube_set
    have row3 : ({f} : Vertex I) ∆ {a,d} = {a,d,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_colors := blue_exchange blueSingleton fBlue
  have afBlue : ¬ R ({a,f} : Vertex I) := by grind
  have blue_exchange_c (fromColor : ¬ R ({a,b,c,d,f} : Vertex I)) (toColor : ¬ R ({a,f} : Vertex I)) : ¬ R ({a,b,d,f} : Vertex I) ∨ ¬ R ({a,d,f} : Vertex I) ∨ ¬ R ({a,b,f} : Vertex I) := by
    have diff : ({a,b,c,d,f} : Vertex I) ∆ ({a,f} : Vertex I) = {b,c,d} := by cube_set
    have reason := dBlue ({a,b,c,d,f} : Vertex I) ({a,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) c (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d,f} : Vertex I) ∆ {c} = {a,b,d,f} := by cube_set
    have row1 : ({a,b,c,d,f} : Vertex I) ∆ {c,b} = {a,d,f} := by cube_set
    have row2 : ({a,b,c,d,f} : Vertex I) ∆ {c,d} = {a,b,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_c_colors := blue_exchange_c fBlue afBlue
  have abdfBlue : ¬ R ({a,b,d,f} : Vertex I) := by grind
  have blue_exchange_d (fromColor : ¬ R ({a,b,c,d,f} : Vertex I)) (toColor : ¬ R ({a,f} : Vertex I)) : ¬ R ({a,b,c,f} : Vertex I) ∨ ¬ R ({a,c,f} : Vertex I) ∨ ¬ R ({a,b,f} : Vertex I) := by
    have diff : ({a,b,c,d,f} : Vertex I) ∆ ({a,f} : Vertex I) = {b,c,d} := by cube_set
    have reason := dBlue ({a,b,c,d,f} : Vertex I) ({a,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) d (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d,f} : Vertex I) ∆ {d} = {a,b,c,f} := by cube_set
    have row1 : ({a,b,c,d,f} : Vertex I) ∆ {d,b} = {a,c,f} := by cube_set
    have row2 : ({a,b,c,d,f} : Vertex I) ∆ {d,c} = {a,b,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have blue_exchange_d_colors := blue_exchange_d fBlue afBlue
  have abcfBlue : ¬ R ({a,b,c,f} : Vertex I) := by grind
  have red_exchange (fromColor : R ({a,b,c,d} : Vertex I)) (toColor : R ({a,b,f} : Vertex I)) : R ({a,b,c,d,f} : Vertex I) ∨ R ({a,b,d,f} : Vertex I) ∨ R ({a,b,c,f} : Vertex I) := by
    have diff : ({a,b,c,d} : Vertex I) ∆ ({a,b,f} : Vertex I) = {c,d,f} := by cube_set
    have reason := dRed ({a,b,c,d} : Vertex I) ({a,b,f} : Vertex I) fromColor toColor (by rw [diff]; cube_card) f (by simp [diff])
    rw [diff] at reason
    have row0 : ({a,b,c,d} : Vertex I) ∆ {f} = {a,b,c,d,f} := by cube_set
    have row1 : ({a,b,c,d} : Vertex I) ∆ {f,c} = {a,b,d,f} := by cube_set
    have row2 : ({a,b,c,d} : Vertex I) ∆ {f,d} = {a,b,c,f} := by cube_set
    simp [Finset.exists_mem_insert, *] at reason <;> grind
  have red_exchange_colors := red_exchange whole abfRed
  grind


private theorem normalized_boundary {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {a b c d : I}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hx : Boundary R ∅) (hy : Boundary R {a,b,c,d})
    (helper : RightHelper R a b c d) :
    ∃ j ∈ ({b,c,d} : Vertex I), Boundary R {a,j} := by
  classical
  by_cases aRed : R {a}
  · by_contra noBoundary
    have iso (j : I) (hj : j ∈ ({b,c,d} : Vertex I)) (good : R {a,j}) :
        ∀ k, R (({a,j} : Vertex I) ∆ {k}) := by
      intro k
      by_contra bad
      exact noBoundary ⟨j,hj,good,k,bad⟩
    by_cases redB : R {a,b} <;> by_cases redC : R {a,c} <;> by_cases redD : R {a,d}
    · exact three_isolated dRed dBlue hab hac had hbc hbd hcd hx hy helper aRed (iso b (by simp) redB) (iso c (by simp) redC) (iso d (by simp) redD)
    · exact two_isolated dRed dBlue hab hac had hbc hbd hcd hx hy aRed (iso b (by simp) redB) (iso c (by simp) redC) redD
    · exact two_isolated dRed dBlue hab had hac hbd hbc (Ne.symm hcd) hx (by rwa [show ({a,b,d,c} : Vertex I) = {a,b,c,d} by cube_set]) aRed (iso b (by simp) redB) (iso d (by simp) redD) redC
    · exact one_isolated dRed dBlue hab hac had hbc hbd hcd hx hy aRed redB (iso b (by simp) redB) redC redD
    · exact two_isolated dRed dBlue hac had hab hcd (Ne.symm hbc) (Ne.symm hbd) hx (by rwa [show ({a,c,d,b} : Vertex I) = {a,b,c,d} by cube_set]) aRed (iso c (by simp) redC) (iso d (by simp) redD) redB
    · exact one_isolated dRed dBlue hac hab had (Ne.symm hbc) hcd hbd hx (by rwa [show ({a,c,b,d} : Vertex I) = {a,b,c,d} by cube_set]) aRed redC (iso c (by simp) redC) redB redD
    · exact one_isolated dRed dBlue had hab hac (Ne.symm hbd) (Ne.symm hcd) hbc hx (by rwa [show ({a,d,b,c} : Vertex I) = {a,b,c,d} by cube_set]) aRed redD (iso d (by simp) redD) redB redC
    · exact none_isolated dRed dBlue hab hac had hbc hbd hcd hx hy aRed redB redC redD
  · have hdiff : (∅ : Vertex I) ∆ {a,b,c,d} = {a,b,c,d} := by cube_set
    have hA := dRed ∅ {a,b,c,d} hx.1 hy.1 (by rw [hdiff]; cube_card) a (by simp [hdiff])
    rw [hdiff] at hA
    rcases hA with one | ⟨j, hj, hne, two⟩
    · exact (aRed (by simpa only [show (∅ : Vertex I) ∆ {a} = {a} by cube_set] using one)).elim
    · have jmem : j ∈ ({b,c,d} : Vertex I) := by simpa [Ne.symm hne] using hj
      refine ⟨j, jmem, by simpa only [show (∅ : Vertex I) ∆ {a,j} = {a,j} by cube_set] using two, j, ?_⟩
      have eq : ({a,j} : Vertex I) ∆ {j} = {a} := by cube_set
      rwa [eq]

private theorem boundary_of_reach {R : Vertex I → Prop} {x y : Vertex I}
    (p : ReflTransGen (CoverFaces.Neighbor R) x y) (hne : x ≠ y) : Boundary R x := by
  rcases p.cases_head with h | ⟨w, edge, _⟩
  · exact (hne h).elim
  · obtain ⟨rx,_,i,j,_,_,hi|hj⟩ := edge
    · exact ⟨rx,i,hi⟩
    · exact ⟨rx,j,hj⟩

private theorem translate_boundary {R : Vertex I → Prop} (base : Vertex I) {v : Vertex I}
    (h : Boundary R (base ∆ v)) : Boundary (fun z => R (base ∆ z)) v := by
  rcases h with ⟨hv,e,he⟩
  exact ⟨hv,e,by simpa only [symmDiff_assoc] using he⟩

/-- The boundary exchange needed to rewrite two disjoint short moves. -/
theorem boundary_exchange {R : Vertex I → Prop} (dRed : DeltaFour R)
    (dBlue : DeltaFour (fun z => ¬R z)) {x u y : Vertex I}
    (xu : CoverFaces.Short R x u) (uy : CoverFaces.Short R u y)
    (hDisj : Disjoint (x ∆ u) (u ∆ y)) {a : I} (ha : a ∈ u ∆ y) :
    ∃ j ∈ x ∆ y, a ≠ j ∧ Boundary R (x ∆ {a,j}) := by
  obtain ⟨b,c,hbc,hu⟩ := Finset.card_eq_two.mp xu.1
  have herase : ((u ∆ y).erase a).card = 1 := by rw [Finset.card_erase_of_mem ha,uy.1]
  obtain ⟨d,hd⟩ := Finset.card_eq_one.mp herase
  have hv : u ∆ y = {a,d} := by rw [← Finset.insert_erase ha,hd]
  have had : a ≠ d := by
    intro heq
    subst d
    have ha' : a ∉ (u ∆ y).erase a := by simp
    rw [hd] at ha'
    exact ha' (by simp)
  have apart {t : I} (h₁ : t ∈ ({b,c} : Vertex I)) (h₂ : t ∈ ({a,d} : Vertex I)) : False := by
    exact Finset.disjoint_left.mp hDisj (by simpa only [hu] using h₁) (by simpa only [hv] using h₂)
  have hab : a ≠ b := fun h => apart (t := a) (by simp [h]) (by simp)
  have hac : a ≠ c := fun h => apart (t := a) (by simp [h]) (by simp)
  have hbd : b ≠ d := fun h => apart (t := b) (by simp) (by simp [h])
  have hcd : c ≠ d := fun h => apart (t := c) (by simp) (by simp [h])
  have hall : x ∆ y = {a,b,c,d} := by
    rw [← CoverFaces.difference_chain x u y, hu, hv]
    cube_set
  have hmid : x ∆ ({b,c} : Vertex I) = u := by rw [← hu, symmDiff_symmDiff_cancel_left]
  have hend : x ∆ ({a,b,c,d} : Vertex I) = y := by rw [← hall, symmDiff_symmDiff_cancel_left]
  have hxne : x ≠ u := by
    intro h
    have dist := xu.1
    simp [h] at dist
  have hyne : y ≠ u := by
    intro h
    have dist := uy.1
    simp [h] at dist
  have hx := boundary_of_reach (CoverFaces.short_sound xu) hxne
  have hy := boundary_of_reach (CoverFaces.neighbor_reach_reverse (CoverFaces.short_sound uy)) hyne
  have dx : Boundary (fun z => R (x ∆ z)) ∅ :=
    translate_boundary x (by simpa only [show x ∆ ∅ = x by cube_set] using hx)
  have dy : Boundary (fun z => R (x ∆ z)) {a,b,c,d} :=
    translate_boundary x (by rwa [hend])
  have helper : RightHelper (fun z => R (x ∆ z)) a b c d := by
    intro abc bcd
    have hm : ∀ i ∈ u ∆ y, R (u ∆ {i}) := by
      rw [hv]
      intro i hi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rcases hi with hi | hi
      · subst i
        rw [← hmid, symmDiff_assoc, show ({b,c} : Vertex I) ∆ {a} = {a,b,c} by cube_set]
        exact abc
      · subst i
        rw [← hmid, symmDiff_assoc, show ({b,c} : Vertex I) ∆ {d} = {b,c,d} by cube_set]
        exact bcd
    have hn : ∀ i ∈ u ∆ y, R (y ∆ {i}) := by
      rw [hv]
      intro i hi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rcases hi with hi | hi
      · subst i
        rw [← hend, symmDiff_assoc, show ({a,b,c,d} : Vertex I) ∆ {a} = {b,c,d} by cube_set]
        exact bcd
      · subst i
        rw [← hend, symmDiff_assoc, show ({a,b,c,d} : Vertex I) ∆ {d} = {a,b,c} by cube_set]
        exact abc
    obtain ⟨f,_,hfMid,hfEnd⟩ := CoverFaces.short_external uy hm hn
    refine ⟨f,?_,?_⟩
    · simpa only [← symmDiff_assoc, hmid] using hfMid
    · simpa only [← symmDiff_assoc, hend] using hfEnd
  obtain ⟨j,hj,⟨hp,e,he⟩⟩ := normalized_boundary (translate_delta dRed x)
    (translate_delta dBlue x) hab hac had hbc hbd hcd dx dy helper
  have haj : a ≠ j := by
    intro eq
    subst j
    simp [hab,hac,had] at hj
  have mem : j ∈ x ∆ y := by rw [hall]; exact Finset.mem_insert_of_mem hj
  exact ⟨j,mem,haj,hp,e,by simpa only [symmDiff_assoc] using he⟩

end CoverBoundaryFour



open scoped symmDiff
open Relation

namespace CoverFour

open CoverBridge (DeltaThrough DeltaFour)
open CoverBoundaryFour (Boundary boundary_exchange)
open CoverFaces (Vertex Neighbor Short RewriteLaws)

variable {I : Type*} [DecidableEq I]

def Component (R : Vertex I → Prop) (seed : Vertex I) : Vertex I → Prop :=
  fun x => R x ∧ ReflTransGen (Neighbor R) seed x

def EvenDelta (R : Vertex I → Prop) : Prop :=
  (∃ x, R x) ∧ (∀ x y, R x → R y → x.card % 2 = y.card % 2) ∧
    ∀ x y, R x → R y → ∀ i ∈ x ∆ y,
      ∃ j ∈ x ∆ y, i ≠ j ∧ R (x ∆ {i,j})

def ComponentProperties (R : Vertex I → Prop) : Prop :=
  (∀ a, R a → EvenDelta (Component R a)) ∧
  ∀ x y, ReflTransGen (Neighbor R) x y → (x ∆ y).card = 2 → Short R x y

private theorem card_xor (a b : Vertex I) :
    (a ∆ b).card = (a.card - (a ∩ b).card) + (b.card - (a ∩ b).card) := by
  rw [Finset.symmDiff_def, Finset.card_union_of_disjoint, Finset.card_sdiff,
    Finset.card_sdiff, Finset.inter_comm b a]
  exact Finset.disjoint_left.mpr fun _ h1 h2 =>
    (Finset.mem_sdiff.mp h1).2 (Finset.mem_sdiff.mp h2).1

private theorem boundary_of_reach {R : Vertex I → Prop} {x y : Vertex I}
    (p : ReflTransGen (Neighbor R) x y) (hne : x ≠ y) : Boundary R x := by
  rcases p.cases_head with h | ⟨w, e, _⟩
  · exact (hne h).elim
  · obtain ⟨rx,_,i,j,_,_,hi|hj⟩ := e
    · exact ⟨rx,i,hi⟩
    · exact ⟨rx,j,hj⟩

private theorem reach_in_fiber {R : Vertex I → Prop} {x y : Vertex I}
    (p : ReflTransGen (Neighbor R) x y) (hx : R x) : R y := by
  induction p with
  | refl => exact hx
  | tail _ en _ => exact en.2.1

theorem four_local_rewrites {R : Vertex I → Prop} (red : DeltaFour R)
    (blue : DeltaFour (fun x => ¬ R x)) : RewriteLaws R := by
  refine ⟨?_,?_⟩
  · intro x u y xu uy h
    obtain ⟨i,hi,hj⟩ := h
    have hn : 0 < ((x ∆ u) ∩ (u ∆ y)).card :=
      Finset.card_pos.mpr ⟨i,Finset.mem_inter.mpr ⟨hi,hj⟩⟩
    have hc := card_xor (x ∆ u) (u ∆ y)
    rw [CoverFaces.difference_chain, xu.1, uy.1] at hc
    have result : (x ∆ y).card = 0 ∨ (x ∆ y).card = 2 := by omega
    rcases result with zero | two
    · exact .inl (Finset.symmDiff_eq_empty.mp (Finset.card_eq_zero.mp zero))
    · exact .inr (CoverBridge.bridge red blue
        ((CoverFaces.short_sound xu).trans (CoverFaces.short_sound uy)) two)
  · intro x u y i xu uy hi noOverlap
    have disj : Disjoint (x ∆ u) (u ∆ y) :=
      Finset.disjoint_left.mpr (fun j h1 h2 => noOverlap j ⟨h1,h2⟩)
    have hD : x ∆ y = (x ∆ u) ∪ (u ∆ y) := by
      rw [←CoverFaces.difference_chain x u y]
      exact disj.symmDiff_eq_sup
    have h4 : (x ∆ y).card = 4 := by
      rw [hD, Finset.card_union_of_disjoint disj, xu.1, uy.1]
    have hit : i ∈ x ∆ y := by rw [hD]; exact Finset.mem_union_right _ hi
    have ne : x ≠ y := by
      intro eq
      subst y
      simp at h4
    have xy := (CoverFaces.short_sound xu).trans (CoverFaces.short_sound uy)
    have bx := boundary_of_reach xy ne
    obtain ⟨j,hj,hij,bw⟩ := boundary_exchange red blue xu uy disj hi
    let w := x ∆ {i,j}
    have diff : x ∆ w = {i,j} := symmDiff_symmDiff_cancel_left _ _
    have h2 : (x ∆ w).card = 2 := by rw [diff,Finset.card_pair hij]
    have iw : i ∈ x ∆ w := by simp [diff]
    have xw := CoverBridge.active_reach red blue bx.1 bw.1 bw.2 h2 xy iw hit
    have sub : x ∆ w ⊆ x ∆ y := by
      intro k hk
      rw [diff] at hk
      rcases (by simpa using hk : k = i ∨ k = j) with rfl | rfl
      · exact hit
      · exact hj
    have eq : w ∆ y = (x ∆ y) \ (x ∆ w) := by
      have H : (x ∆ w) ∆ (x ∆ y) = w ∆ y := by
        rw [symmDiff_comm x w,CoverFaces.difference_chain]
      rw [←H,Finset.symmDiff_def,Finset.sdiff_eq_empty_iff_subset.mpr sub,Finset.empty_union]
    have two : (w ∆ y).card = 2 := by rw [eq,Finset.card_sdiff_of_subset sub,h4,h2]
    exact ⟨w,CoverBridge.bridge red blue xw h2,
      CoverBridge.bridge red blue ((CoverFaces.neighbor_reach_reverse xw).trans xy) two,iw⟩

theorem properties_of_four_local_exchange {R : Vertex I → Prop}
    (red : DeltaFour R) (blue : DeltaFour (fun x => ¬ R x)) : ComponentProperties R := by
  have rules := four_local_rewrites red blue
  refine ⟨?_, fun _ _ => CoverBridge.bridge red blue⟩
  intro a ha
  refine ⟨⟨a,ha,.refl⟩,?_,?_⟩
  · intro x y cx cy
    exact (CoverFaces.component_parity cx.2).symm.trans (CoverFaces.component_parity cy.2)
  · intro x y cx cy i hi
    have xy := (CoverFaces.neighbor_reach_reverse cx.2).trans cy.2
    obtain ⟨w,xw,two,hit,sub⟩ := CoverFaces.component_exchange rules xy hi
    obtain ⟨j,k,hjk,hpair⟩ := Finset.card_eq_two.mp two
    have choice : i = j ∨ i = k := by simpa [hpair] using hit
    have cw : Component R a w := ⟨reach_in_fiber xw cx.1,cx.2.trans xw⟩
    rcases choice with h | h
    · subst i
      refine ⟨k,sub (by simp [hpair]),hjk,?_⟩
      simpa [←hpair] using cw
    · subst i
      refine ⟨j,sub (by simp [hpair]),hjk.symm,?_⟩
      have he : ({k,j} : Vertex I) = x ∆ w := by rw [hpair,Finset.pair_comm]
      simpa [he] using cw

/-- Exchange through Hamming distance four gives both component properties in
both colors, with no assumption on exchanges at greater distances. -/
theorem four_local_component_properties {R : Vertex I → Prop}
    (red : DeltaThrough 4 R) (blue : DeltaThrough 4 (fun x => ¬ R x)) :
    ComponentProperties R ∧ ComponentProperties (fun x => ¬ R x) := by
  classical
  have red' : DeltaFour (fun x => ¬¬ R x) := by simpa only [not_not] using red
  exact ⟨properties_of_four_local_exchange red blue,properties_of_four_local_exchange blue red'⟩

end CoverFour



open scoped symmDiff
open Relation

namespace CoverSharp

abbrev Axis := Fin 4
abbrev Vertex := Finset Axis

abbrev zero : Vertex := ∅
abbrev one : Vertex := {0}
abbrev two : Vertex := {1}
abbrev six : Vertex := {1, 2}
abbrev seven : Vertex := {0, 1, 2}
abbrev eleven : Vertex := {0, 1, 3}
abbrev fifteen : Vertex := {0, 1, 2, 3}

abbrev red (x : Vertex) : Prop := x = zero ∨ x = six ∨ x = fifteen
abbrev blue (x : Vertex) : Prop := ¬ red x

set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem red_exchange_through_three : CoverBridge.DeltaThrough 3 red := by
  unfold CoverBridge.DeltaThrough
  decide

private theorem red_even {x : Vertex} (hx : red x) : x.card % 2 = 0 := by
  rcases hx with rfl | rfl | rfl <;> decide

private theorem flip_changes_parity :
    ∀ (x : Vertex) (i : Axis), (x ∆ {i}).card % 2 ≠ x.card % 2 := by
  decide

private theorem double_flip_preserves_parity :
    ∀ (x : Vertex) (i j : Axis), i ≠ j → (x ∆ {i,j}).card % 2 = x.card % 2 := by
  decide

theorem blue_exchange :
    ∀ x y : Vertex, blue x → blue y → ∀ i ∈ x ∆ y,
      blue (x ∆ {i}) ∨ ∃ j ∈ x ∆ y, i ≠ j ∧ blue (x ∆ {i,j}) := by
  intro x y _ hy i hi
  by_cases first : red (x ∆ {i})
  · right
    have hother : ∃ j ∈ x ∆ y, i ≠ j := by
      by_contra h
      have hd : x ∆ y = {i} := Finset.eq_singleton_iff_unique_mem.mpr
        ⟨hi, fun j hj => by
          by_contra hne
          exact h ⟨j, hj, Ne.symm hne⟩⟩
      have hEq : y = x ∆ {i} := by
        rw [← hd, symmDiff_symmDiff_cancel_left]
      exact hy (hEq.symm ▸ first)
    obtain ⟨j, hj, hij⟩ := hother
    refine ⟨j, hj, hij, fun h => ?_⟩
    have h₁ := red_even first
    have h₂ := red_even h
    have hp := double_flip_preserves_parity x i j hij
    exact flip_changes_parity x i (h₁.trans (hp.symm.trans h₂).symm)
  · exact Or.inl first

theorem blue_exchange_through_three : CoverBridge.DeltaThrough 3 blue :=
  fun x y hx hy _ => blue_exchange x y hx hy

theorem red_reachable : ReflTransGen (CoverFaces.Neighbor red) zero fifteen := by
  have h₁ : CoverFaces.Neighbor red zero six :=
    ⟨by decide, by decide, 1, 2, by decide, by decide, Or.inl (by decide)⟩
  have h₂ : CoverFaces.Neighbor red six fifteen :=
    ⟨by decide, by decide, 0, 3, by decide, by decide, Or.inl (by decide)⟩
  exact (ReflTransGen.single h₁).tail h₂

theorem red_prescribed_axis : (0 : Axis) ∈ zero ∆ fifteen := by decide

private theorem red_end_of_reach {v : Vertex}
    (p : ReflTransGen (CoverFaces.Neighbor red) zero v) : red v := by
  cases p with
  | refl => decide
  | tail _ edge => exact edge.2.1

theorem red_no_even_exchange :
    ¬ ∃ j ∈ zero ∆ fifteen, (0 : Axis) ≠ j ∧
      ReflTransGen (CoverFaces.Neighbor red) zero (zero ∆ {0,j}) := by
  have absent : ∀ j : Axis, (0 : Axis) ≠ j → ¬ red (zero ∆ {0,j}) := by decide
  rintro ⟨j, _, hj, path⟩
  exact absent j hj (red_end_of_reach path)

theorem blue_reachable : ReflTransGen (CoverFaces.Neighbor blue) one eleven := by
  have h₁ : CoverFaces.Neighbor blue one two :=
    ⟨by decide, by decide, 0, 1, by decide, by decide, Or.inl (by decide)⟩
  have h₂ : CoverFaces.Neighbor blue two seven :=
    ⟨by decide, by decide, 2, 0, by decide, by decide, Or.inl (by decide)⟩
  have h₃ : CoverFaces.Neighbor blue seven eleven :=
    ⟨by decide, by decide, 3, 2, by decide, by decide, Or.inl (by decide)⟩
  exact ((ReflTransGen.single h₁).tail h₂).tail h₃

theorem blue_distance_two : (one ∆ eleven).card = 2 := by decide

private theorem neighbor_swap {R : Vertex → Prop} {x y : Vertex}
    (edge : CoverFaces.Neighbor R x y) : CoverFaces.Neighbor R y x := by
  obtain ⟨hx, hy, i, j, hij, hpair, h⟩ := edge
  have p₁ : ({i,j} : Vertex) ∆ {i} = {j} := by
    ext k
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    grind
  have p₂ : ({i,j} : Vertex) ∆ {j} = {i} := by
    ext k
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    grind
  have hy' : y = x ∆ {i,j} := by rw [← hpair, symmDiff_symmDiff_cancel_left]
  refine ⟨hy, hx, i, j, hij, by rwa [symmDiff_comm], ?_⟩
  rw [hy', symmDiff_assoc, symmDiff_assoc, p₁, p₂]
  exact h.symm

private theorem none_from_blue_vertex {a s x v : Vertex}
    (flips : ∀ i ∈ s, blue (x ∆ {i})) :
    ¬ CoverFaces.Neighbor (CoverFaces.Slice blue a s) x v := by
  rintro ⟨⟨_, hx⟩, ⟨_, hv⟩, i, j, _, diff, hi | hj⟩
  · have his : i ∈ s := CoverFaces.face_pair hx hv (by simp [diff])
    exact hi ⟨flips i his, CoverFaces.face_flip hx his⟩
  · have hjs : j ∈ s := CoverFaces.face_pair hx hv (by simp [diff])
    exact hj ⟨flips j hjs, CoverFaces.face_flip hx hjs⟩

private theorem blue_flip_one :
    ∀ i : Axis, i ≠ 0 → blue (one ∆ {i}) := by decide

private theorem blue_flip_eleven :
    ∀ i : Axis, i ≠ 2 → blue (eleven ∆ {i}) := by decide

-- The square directions are 1 and 3.  A short face cannot also contain
-- both the sole cut direction at one and the sole cut direction at eleven.
private theorem blue_face_barrier :
    ∀ s : Vertex, s.card ≤ 3 → CoverFaces.OnFace one s eleven →
      (∀ v : Vertex, ¬ CoverFaces.Neighbor (CoverFaces.Slice blue one s) one v) ∨
      (∀ v : Vertex, ¬ CoverFaces.Neighbor (CoverFaces.Slice blue one s) v eleven) := by
  intro s hcard hface
  by_cases h0 : (0 : Axis) ∈ s
  · right
    have h1 : (1 : Axis) ∈ s := hface (by decide)
    have h3 : (3 : Axis) ∈ s := hface (by decide)
    have h2 : (2 : Axis) ∉ s := by
      intro h2
      have hsub : fifteen ⊆ s := by
        intro i hi
        simp only [fifteen, Finset.mem_insert, Finset.mem_singleton] at hi
        rcases hi with rfl | rfl | rfl | rfl
        · exact h0
        · exact h1
        · exact h2
        · exact h3
      have h := Finset.card_le_card hsub
      have hf : fifteen.card = 4 := by decide
      omega
    intro v edge
    apply none_from_blue_vertex (x := eleven) _ (neighbor_swap edge)
    intro i hi
    exact blue_flip_eleven i (fun eq => h2 (eq ▸ hi))
  · left
    intro v
    apply none_from_blue_vertex
    intro i hi
    exact blue_flip_one i (fun eq => h0 (eq ▸ hi))

theorem blue_no_short : ¬ CoverFaces.Short blue one eleven := by
  rintro ⟨_, s, hs, _, hlast, path⟩
  have hne : one ≠ eleven := by decide
  rcases blue_face_barrier s hs hlast with hstart | hend
  · rcases path.cases_head with heq | ⟨v, edge, _⟩
    · exact hne heq
    · exact hstart v edge
  · rcases path.cases_tail with heq | ⟨v, _, edge⟩
    · exact hne heq.symm
    · exact hend v edge

theorem three_local_sharp_example :
    CoverBridge.DeltaThrough 3 red ∧ CoverBridge.DeltaThrough 3 blue ∧
    (ReflTransGen (CoverFaces.Neighbor red) zero fifteen ∧
      (0 : Axis) ∈ zero ∆ fifteen ∧
      ¬ ∃ j ∈ zero ∆ fifteen, (0 : Axis) ≠ j ∧
        ReflTransGen (CoverFaces.Neighbor red) zero (zero ∆ {0,j})) ∧
    (ReflTransGen (CoverFaces.Neighbor blue) one eleven ∧
      (one ∆ eleven).card = 2 ∧ ¬ CoverFaces.Short blue one eleven) :=
  ⟨red_exchange_through_three, blue_exchange_through_three,
    ⟨red_reachable, red_prescribed_axis, red_no_even_exchange⟩,
    ⟨blue_reachable, blue_distance_two, blue_no_short⟩⟩

end CoverSharp


open scoped symmDiff
open Relation

namespace CoverFour

open CoverBridge (DeltaThrough)
open CoverSharp

theorem cutoff_mono {I : Type*} [DecidableEq I] {R : Finset I → Prop}
    {small large : Nat} (hle : small ≤ large) (h : DeltaThrough large R) :
    DeltaThrough small R :=
  fun x y hx hy bound => h x y hx hy (bound.trans hle)

/-- One four-dimensional coloring refutes the even exchange conclusion in
one fiber and the three-face bridge conclusion in the other. -/
theorem distance_three_fails_both :
    DeltaThrough 3 red ∧ DeltaThrough 3 blue ∧
      ¬ ComponentProperties red ∧ ¬ ComponentProperties blue := by
  refine ⟨red_exchange_through_three, blue_exchange_through_three, ?_, ?_⟩
  · intro hp
    have hz : red zero := by decide
    have hf : red fifteen := by decide
    have he := (hp.1 zero hz).2.2 zero fifteen
      ⟨hz,.refl⟩ ⟨hf,red_reachable⟩ 0 red_prescribed_axis
    obtain ⟨j,hj,hn,_,path⟩ := he
    exact red_no_even_exchange ⟨j,hj,hn,path⟩
  · intro hp
    exact blue_no_short (hp.2 one eleven blue_reachable blue_distance_two)

/-- No cube on at most three axes can be a counterexample at cutoff three. -/
theorem three_local_on_three_axes {I : Type*} [DecidableEq I] [Fintype I]
    (hI : Fintype.card I ≤ 3) {R : Finset I → Prop}
    (red : DeltaThrough 3 R) (blue : DeltaThrough 3 (fun x => ¬ R x)) :
    ComponentProperties R ∧ ComponentProperties (fun x => ¬ R x) := by
  have allPairs (x y : Finset I) : (x ∆ y).card ≤ 3 :=
    (Finset.card_le_univ (x ∆ y)).trans hI
  exact four_local_component_properties
    (fun x y hx hy _ => red x y hx hy (allPairs x y))
    (fun x y hx hy _ => blue x y hx hy (allPairs x y))

/-- On the four-cube the two component conclusions have exact cutoff four. -/
theorem four_cube_cutoff_exact (k : Nat) :
    (∀ R : Vertex → Prop, DeltaThrough k R → DeltaThrough k (fun x => ¬R x) →
      ComponentProperties R ∧ ComponentProperties (fun x => ¬R x)) ↔ 4 ≤ k := by
  constructor
  · intro upper
    by_contra h
    have h3 : k ≤ 3 := by omega
    obtain ⟨r,b,nr,_⟩ := distance_three_fails_both
    exact nr (upper red (cutoff_mono h3 r) (cutoff_mono h3 b)).1
  · intro h R r b
    exact four_local_component_properties (cutoff_mono h r) (cutoff_mono h b)

end CoverFour
```
