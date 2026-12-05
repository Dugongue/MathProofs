# Lean formalization of the local-to-global argument

The 6-face reduction, arbitrary-cube exchange and parity, and the three-face bridge follow from the indicated local laws. The final theorem shortlex_cover_local_to_global takes just the two rewrite rules. [Proof](README.md)

```lean
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation
import Mathlib.Data.Nat.Find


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
```
