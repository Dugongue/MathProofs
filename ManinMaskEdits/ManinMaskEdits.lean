import Mathproof.ManinKPFinal
import Mathlib.Data.Finset.SDiff

/-!
# Single-bit edits in Manin systems

The edit-graph question of Dimitrios Myrisiotis (arXiv:2611.09020) and the
hub construction in Open Math target 165 motivate this problem on constraint
masks. Here the vertices record active equations. We prove the results directly
and make no assertion about machine deadlines. The integer gate compiler and
the completeness theorem are from Cameron Freer's Hilbert10 via the Manin port.

https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/myrisiotis-2611.09020-edit-graph
-/

namespace ManinBilinear.MaskEdit

variable {α : Type} [DecidableEq α]

/-- Walks in the induced Boolean cube, indexed by their number of edits. -/
inductive Walk (P : Finset α → Prop) : Finset α → Finset α → ℕ → Prop
  | stay {s} : P s → Walk P s s 0
  | add {s i} : i ∉ s → P s → P (insert i s) → Walk P s (insert i s) 1
  | rev {s t n} : Walk P s t n → Walk P t s n
  | join {s t u n m} : Walk P s t n → Walk P t u m → Walk P s u (n + m)

theorem endpoints {P : Finset α → Prop} {s t n} (w : Walk P s t n) :
    P s ∧ P t := by
  induction w with
  | stay h => exact ⟨h,h⟩
  | add _ h k => exact ⟨h,k⟩
  | rev _ ih => exact ih.symm
  | join _ _ ih jk => exact ⟨ih.1,jk.2⟩

private theorem grow (P : Finset α → Prop) (s d : Finset α)
    (hd : ∀ i ∈ d, i ∉ s)
    (hp : ∀ z, s ⊆ z → z ⊆ s ∪ d → P z) :
    Walk P s (s ∪ d) d.card := by
  induction d using Finset.induction_on with
  | empty =>
    have h := hp s (by simp) (by simp)
    simpa using (Walk.stay h : Walk P s s 0)
  | @insert i d hi ih =>
    have hsub : s ∪ d ⊆ s ∪ insert i d := by
      intro j hj
      exact Finset.mem_union.mpr ((Finset.mem_union.mp hj).imp id Finset.mem_insert_of_mem)
    have hlow : s ⊆ s ∪ d := fun _ hj => Finset.mem_union.mpr (.inl hj)
    have w := ih (fun j hj => hd j (Finset.mem_insert_of_mem hj))
      (fun z hz h => hp z hz (h.trans hsub))
    have hn : i ∉ s ∪ d := by
      exact fun h => (Finset.mem_union.mp h).elim (hd i (by simp)) hi
    have he : s ∪ insert i d = insert i (s ∪ d) := by
      ext j
      simp only [Finset.mem_union, Finset.mem_insert]
      tauto
    have ht : P (insert i (s ∪ d)) := by
      rw [← he]
      exact hp _ (hlow.trans hsub) (by simp)
    rw [he, Finset.card_insert_of_notMem hi]
    exact w.join (.add hn (hp _ hlow hsub) ht)

theorem interval (P : Finset α → Prop) {s t : Finset α} (h : s ⊆ t)
    (hp : ∀ z, s ⊆ z → z ⊆ t → P z) :
    Walk P s t (t \ s).card := by
  have e := Finset.union_sdiff_of_subset h
  have w := grow P s (t \ s) (fun _ hi => (Finset.mem_sdiff.mp hi).2)
    (by rw [e]; exact hp)
  rwa [e] at w

/-- Both truth values of an antitone predicate admit Hamming-length walks. -/
theorem fiber (P : Finset α → Prop)
    (down : ∀ s t, s ⊆ t → P t → P s) (s t : Finset α) :
    (P s → P t → Walk P s t ((s \ t).card + (t \ s).card)) ∧
    (¬ P s → ¬ P t → Walk (fun z => ¬ P z) s t ((s \ t).card + (t \ s).card)) := by
  constructor
  · intro hs ht
    have u : s ∩ t ⊆ s := fun _ h => (Finset.mem_inter.mp h).1
    have v : s ∩ t ⊆ t := fun _ h => (Finset.mem_inter.mp h).2
    have a := interval P u (fun z _ hz => down z s hz hs)
    have b := interval P v (fun z _ hz => down z t hz ht)
    rw [Finset.sdiff_inter_self_left] at a
    rw [Finset.sdiff_inter_self_right] at b
    exact a.rev.join b
  · intro hs ht
    have u : s ⊆ s ∪ t := fun _ h => Finset.mem_union.mpr (.inl h)
    have v : t ⊆ s ∪ t := fun _ h => Finset.mem_union.mpr (.inr h)
    have a := interval (fun z => ¬ P z) u (fun z hz _ h => hs (down s z hz h))
    have b := interval (fun z => ¬ P z) v (fun z hz _ h => ht (down t z hz h))
    rw [Finset.union_sdiff_left] at a
    rw [Finset.union_sdiff_right] at b
    rw [Nat.add_comm]
    exact a.join b.rev

section Catalogue

variable {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))

/-- Each occurrence has its own bit, including repeated equations. -/
def active (S : RawSystem) (s : Finset (Fin S.length)) : Prop :=
  ∃ (u : ℕ → Fin m → ℤ) (v : ℕ → Fin n → ℤ),
    ∀ i ∈ s, holdsEquation B u v (S.get i)

theorem catalogue_fibers (S : RawSystem) (s t : Finset (Fin S.length)) :
    (active B S s → active B S t →
      Walk (active B S) s t ((s \ t).card + (t \ s).card)) ∧
    (¬ active B S s → ¬ active B S t →
      Walk (fun z => ¬ active B S z) s t ((s \ t).card + (t \ s).card)) := by
  apply fiber
  rintro a b hab ⟨u,v,h⟩
  exact ⟨u,v,fun i hi => h i (hab hi)⟩

def canClear (S : RawSystem) : Prop := ∃ k, Walk (active B S) Finset.univ ∅ k

theorem clear_iff (S : RawSystem) : canClear B S ↔ rawSat B S := by
  constructor
  · rintro ⟨k,w⟩
    obtain ⟨u,v,h⟩ := (endpoints w).1
    refine ⟨u,v,fun e he => ?_⟩
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp he
    exact h i (Finset.mem_univ _)
  · rintro ⟨u,v,h⟩
    have a : active B S Finset.univ := ⟨u,v,fun i _ => h _ (List.get_mem _ i)⟩
    have b : active B S ∅ := ⟨u,v,fun i _ => h _ (List.get_mem _ i)⟩
    exact ⟨_,(catalogue_fibers B S _ _).1 a b⟩

theorem clear_undecidable (φ : Center (reduced B) →+* ℤ) :
    ¬ ComputablePred (canClear B) := by
  rw [show canClear B = rawSat B from funext fun S => propext (clear_iff B S)]
  exact manin_bilinear_of_center_integer_quotient B φ

end Catalogue

section Pins

open Hilbert10

/-- Retain at least one output pin of a compiled integer polynomial.
All active pins must agree with a common auxiliary integer. -/
def pinned (p : PolynomialCode) (s : Finset Bool) : Prop :=
  let c := compilePoly p p.arity
  s.Nonempty ∧ ∃ (y : List ℤ) (z : ℤ), (∀ g ∈ c.gates, g.Holds y) ∧
    (false ∈ s → y.getD c.pos 0 = z) ∧ (true ∈ s → y.getD c.neg 0 = z)

/-- Both designated endpoints are feasible for every input polynomial. -/
theorem one_pin (p : PolynomialCode) (i : Bool) : pinned p {i} := by
  obtain ⟨y,_,_,h⟩ := Hilbert10.exists_extension _ _ (compilePoly_wellOrdered p p.arity le_rfl)
    (List.replicate p.arity (0 : ℤ)) (by simp)
  cases i
  · exact ⟨⟨false,by simp⟩,y,y.getD (compilePoly p p.arity).pos 0,h,fun _ => rfl,by simp⟩
  · exact ⟨⟨true,by simp⟩,y,y.getD (compilePoly p p.arity).neg 0,h,by simp,fun _ => rfl⟩

private theorem both_pins (p : PolynomialCode) (s : Finset Bool)
    (hf : false ∈ s) (ht : true ∈ s) : pinned p s ↔ IntSolvable p := by
  constructor
  · rintro ⟨_,y,z,hg,hf',ht'⟩
    refine ⟨y,?_⟩
    rw [compilePoly_sound p p.arity y hg, hf' hf, ht' ht, sub_self]
  · intro h
    obtain ⟨y,hy⟩ := (intSolvable_iff_systemIntSolvable_quadraticSystem p).mp h
    obtain ⟨hg,he⟩ := (quadraticSystem_eval_zero_iff p y).mp hy
    exact ⟨⟨false,hf⟩,y,_,hg,fun _ => rfl,fun _ => he.symm⟩

def switchable (p : PolynomialCode) : Prop :=
  ∃ k, Walk (pinned p) {false} {true} k

private theorem rigid {p : PolynomialCode} (h : ¬ IntSolvable p) {s t k}
    (w : Walk (pinned p) s t k) : s = t := by
  induction w with
  | stay _ => rfl
  | @add s i hi hs ht =>
    obtain ⟨j,hj⟩ := hs.1
    have ne : i ≠ j := fun he => hi (he.symm ▸ hj)
    exfalso
    apply h
    cases i <;> cases j
    · exact (ne rfl).elim
    · exact (both_pins p _ (Finset.mem_insert_self _ _)
        (Finset.mem_insert_of_mem hj)).mp ht
    · exact (both_pins p _ (Finset.mem_insert_of_mem hj)
        (Finset.mem_insert_self _ _)).mp ht
    · exact (ne rfl).elim
  | rev _ ih => exact ih.symm
  | join _ _ ih jk => exact ih.trans jk

theorem switchable_iff (p : PolynomialCode) : switchable p ↔ IntSolvable p := by
  constructor
  · rintro ⟨k,w⟩
    by_contra h
    have e := rigid h w
    simp at e
  · intro h
    have a : Walk (pinned p) {false} {true,false} 1 :=
      .add (by simp) (one_pin p false) ((both_pins p _ (by simp) (by simp)).mpr h)
    have b : Walk (pinned p) {true} {false,true} 1 :=
      .add (by simp) (one_pin p true) ((both_pins p _ (by simp) (by simp)).mpr h)
    have e : ({false,true} : Finset Bool) = {true,false} := by
      ext i
      cases i <;> simp
    rw [e] at b
    exact ⟨2,a.join b.rev⟩

/-- Even with both endpoints guaranteed feasible, switching is RE-complete. -/
theorem switching_complete :
    REPred switchable ∧ (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ switchable)
      ∧ ¬ ComputablePred switchable ∧ ¬ REPred (fun p => ¬ switchable p) := by
  rw [show switchable = IntSolvable from funext fun p => propext (switchable_iff p)]
  exact ⟨rePred_intSolvable, fun h => intSolvable_re_complete h,
    not_computablePred_intSolvable, not_rePred_not_intSolvable⟩

end Pins

end ManinBilinear.MaskEdit
