import Mathproof.ManinKPFinal
import Mathlib.Data.Int.Init

/-!
# Unit moves between solutions of integer systems

The connected edit graph problem of Dimitrios Myrisiotis (arXiv:2611.09020)
motivates the integer lattice question here. See Open Math target
myrisiotis-2611.09020-edit-graph, repository kolinhuang0427/open-math-results
at revision 313fcff443d5470f67193aefae7e4f8baecf1ca0.

Use two integer controls a and b with 0 ≤ a ≤ b ≤ 1. Multiply the residual
of each Manin equation by b − a. Every vertex is a full assignment. An edge
changes exactly one scalar by one. The two prescribed endpoints always solve
the equations, and there is no restriction on the support of the assignment.
-/

namespace ManinBilinear.UnitEdit

variable {I : Type}

abbrev Node (I : Type) := ℤ × ℤ × (I → ℤ)

def Edge (x y : Node I) : Prop :=
  (y.1 = x.1 + 1 ∧ y.2 = x.2) ∨
  (y.1 = x.1 ∧ y.2.1 = x.2.1 + 1 ∧ y.2.2 = x.2.2) ∨
  (y.1 = x.1 ∧ y.2.1 = x.2.1 ∧ ∃ i, y.2.2 i = x.2.2 i + 1 ∧
    ∀ j, j ≠ i → y.2.2 j = x.2.2 j)

/-- Finite walks using either orientation of a positive unit edge. -/
inductive Walk (P : Node I → Prop) : Node I → Node I → Prop
  | stay {x} : P x → Walk P x x
  | step {x y} : P x → P y → Edge x y → Walk P x y
  | rev {x y} : Walk P x y → Walk P y x
  | join {x y z} : Walk P x y → Walk P y z → Walk P x z

def Connected (P : Node I → Prop) : Prop :=
  ∀ x y, P x → P y → Walk P x y

def guardRows (W : (I → ℤ) → Prop) (x : Node I) : Prop :=
  0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1 ∧ (x.1 ≠ x.2.1 → W x.2.2)

def base (I : Type) (a : ℤ) : Node I := (a,a,0)

theorem sheet (W : (I → ℤ) → Prop) {a : ℤ} (h : a = 0 ∨ a = 1) (x : I → ℤ) :
    guardRows W (a,a,x) := by
  exact ⟨by change 0 ≤ a; omega, le_rfl, by change a ≤ 1; omega, fun hn => (hn rfl).elim⟩

private theorem writeOne [DecidableEq I] (W : (I → ℤ) → Prop) {a : ℤ}
    (h : a = 0 ∨ a = 1) (x : I → ℤ) (i : I) (v : ℤ) :
    Walk (guardRows W) (a,a,x) (a,a,Function.update x i v) := by
  have step (t : ℤ) : Walk (guardRows W) (a,a,Function.update x i t)
      (a,a,Function.update x i (t+1)) := by
    refine .step (sheet W h _) (sheet W h _) (.inr (.inr ⟨rfl,rfl,i,?_,?_⟩))
    · simp
    · intro j hj
      simp [Function.update_of_ne hj]
  refine Int.inductionOn' (motive := fun t =>
    Walk (guardRows W) (a,a,x) (a,a,Function.update x i t)) v (x i) ?_ ?_ ?_
  · rw [Function.update_eq_self]
    exact .stay (sheet W h x)
  · intro k _ ih
    exact ih.join (step k)
  · intro k _ ih
    have s := step (k-1)
    rw [sub_add_cancel] at s
    exact ih.join s.rev

theorem sheet_walk [Fintype I] (W : (I → ℤ) → Prop) {a : ℤ} (h : a = 0 ∨ a = 1)
    (x y : I → ℤ) : Walk (guardRows W) (a,a,x) (a,a,y) := by
  classical
  have fill (s : Finset I) :
      Walk (guardRows W) (a,a,x) (a,a,fun i => if i ∈ s then y i else x i) := by
    induction s using Finset.induction_on with
    | empty => simpa using (Walk.stay (sheet W h x))
    | @insert i s _ ih =>
      have e : (fun j => if j ∈ insert i s then y j else x j) =
          Function.update (fun j => if j ∈ s then y j else x j) i (y i) := by
        funext j
        by_cases hj : j = i
        · subst j; simp
        · simp [hj]
      rw [e]
      exact ih.join (writeOne W h _ i _)
  simpa using fill Finset.univ

theorem invariant {W : (I → ℤ) → Prop} (h : ¬ ∃ z, W z)
    {x y : Node I} (w : Walk (guardRows W) x y) : x.1 = y.1 := by
  have eq (z : Node I) (hz : guardRows W z) : z.1 = z.2.1 :=
    Classical.byContradiction fun hn => h ⟨_,hz.2.2.2 hn⟩
  induction w with
  | stay _ => rfl
  | @step s t hs ht e =>
    rcases e with ⟨_,e⟩ | ⟨e,_⟩ | ⟨e,_⟩
    · exact (eq s hs).trans ((congrArg Prod.fst e.symm).trans (eq t ht).symm)
    · exact e.symm
    · exact e.symm
  | rev _ ih => exact ih.symm
  | join _ _ ih jk => exact ih.trans jk

private theorem toSheet [Fintype I] (W : (I → ℤ) → Prop) {x : Node I}
    (hx : guardRows W x) : Walk (guardRows W) x (base I x.1) := by
  obtain ⟨a,b,z⟩ := x
  change 0 ≤ a ∧ a ≤ b ∧ b ≤ 1 ∧ _ at hx
  have ha : a = 0 ∨ a = 1 := by omega
  have w := sheet_walk W ha z 0
  by_cases h : a = b
  · subst b; exact w
  have e : b = a + 1 := by omega
  exact (Walk.step (y := (a,b,z)) (sheet W ha z) hx (.inr (.inl ⟨rfl,e,rfl⟩))).rev.join w

theorem bridge [Fintype I] (W : (I → ℤ) → Prop) :
    Walk (guardRows W) (base I 0) (base I 1) ↔ ∃ z, W z := by
  constructor
  · intro w
    by_contra h
    exact zero_ne_one (α := ℤ) (invariant h w)
  · rintro ⟨z,hz⟩
    have mid : guardRows W (0,1,z) := ⟨le_rfl,show (0 : ℤ) ≤ 1 by decide,le_rfl,fun _ => hz⟩
    have a := sheet_walk W (a := 0) (.inl rfl) 0 z
    have b := sheet_walk W (a := 1) (.inr rfl) z 0
    exact ((a.join (.step (sheet W (.inl rfl) z) mid (.inr (.inl ⟨rfl,rfl,rfl⟩)))).join
      (.step mid (sheet W (.inr rfl) z) (.inl ⟨rfl,rfl⟩))).join b

theorem components [Fintype I] (W : (I → ℤ) → Prop) (x y : Node I)
    (hx : guardRows W x) (hy : guardRows W y) :
    Walk (guardRows W) x y ↔ x.1 = y.1 ∨ ∃ z, W z := by
  constructor
  · intro w
    by_cases h : ∃ z, W z
    · exact .inr h
    · exact .inl (invariant h w)
  · intro h
    refine (toSheet W hx).join (Walk.join ?_ (toSheet W hy).rev)
    rcases h with he | he
    · rw [← he]
      exact .stay (sheet W (by unfold guardRows at hx; omega) _)
    have w := (bridge W).mpr he
    by_cases e : x.1 = y.1
    · rw [← e]
      exact .stay (sheet W (by unfold guardRows at hx; omega) _)
    unfold guardRows at hx hy
    rcases (show x.1 = 0 ∧ y.1 = 1 ∨ x.1 = 1 ∧ y.1 = 0 by omega) with ⟨u,v⟩ | ⟨u,v⟩
    · rw [u,v]; exact w
    · rw [u,v]; exact w.rev

theorem connected_iff [Fintype I] (W : (I → ℤ) → Prop) :
    Connected (guardRows W) ↔ ∃ z, W z := by
  constructor
  · intro h
    exact (bridge W).mp (h _ _ (sheet W (.inl rfl) _) (sheet W (.inr rfl) _))
  · intro h x y hx hy
    exact (components W x y hx hy).mpr (.inr h)

abbrev Registers (S : RawSystem) (m n : ℕ) := Fin (variableBound S) × (Fin m ⊕ Fin n)

variable {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (S : RawSystem)

def witness (z : Registers S m n → ℤ) : Prop :=
  ∀ e ∈ S, evalTerms B (extendAssignment (k := variableBound S) (fun i j => z (i, .inl j)))
    (extendAssignment (k := variableBound S) (fun i j => z (i, .inr j))) e.1 = rhsVector e.2

theorem witness_iff : (∃ z, witness B S z) ↔ rawSat B S := by
  rw [rawSat_iff_finiteAssignment]
  constructor
  · rintro ⟨z,h⟩
    exact ⟨fun i j => z (i,.inl j), fun i j => z (i,.inr j), h⟩
  · rintro ⟨u,v,h⟩
    exact ⟨fun i => Sum.elim (u i.1) (v i.1) i.2, h⟩

def switch (A : RawSystem) : Prop :=
  Walk (guardRows (witness B A)) (base _ 0) (base _ 1)

theorem endpoints :
    guardRows (witness B S) (base _ 0) ∧ guardRows (witness B S) (base _ 1) :=
  ⟨sheet _ (.inl rfl) _, sheet _ (.inr rfl) _⟩

theorem switch_iff : switch B S ↔ rawSat B S :=
  (bridge _).trans (witness_iff B S)

theorem system_connected : Connected (guardRows (witness B S)) ↔ rawSat B S :=
  (connected_iff _).trans (witness_iff B S)

theorem undecidable (φ : Center (reduced B) →+* ℤ) :
    ¬ ComputablePred (switch B) ∧ ¬ ComputablePred
      (fun A : RawSystem => Connected (guardRows (witness B A))) :=
  ⟨fun h => manin_bilinear_of_center_integer_quotient B φ (h.of_eq (switch_iff B)),
   fun h => manin_bilinear_of_center_integer_quotient B φ (h.of_eq (system_connected B))⟩

end ManinBilinear.UnitEdit
