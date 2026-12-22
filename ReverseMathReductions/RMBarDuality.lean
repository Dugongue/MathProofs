/- Compactness for observation relations. All principles are semantic in Lean.
For streams, agreement on the first n entries gives the usual prefix tests.
No effectiveness or second-order coding of the tests is assumed. -/
namespace ObservationCompactness

variable {X Y : Type} {E : Nat → X → X → Prop} {F : Nat → Y → Y → Prop}

def Fan (E : Nat → X → X → Prop) : Prop :=
  ∀ P : Nat → X → Prop,
    (∀ n x y, E n x y → P n x → P n y) →
    (∀ i j x, i ≤ j → P i x → P j x) →
    (∀ x, ∃ n, P n x) → ∃ n, ∀ x, P n x

def Branch (E : Nat → X → X → Prop) : Prop :=
  ∀ T : Nat → X → Prop,
    (∀ n x y, E n x y → T n x → T n y) →
    (∀ i j x, i ≤ j → T j x → T i x) →
    (∀ n, ∃ x, T n x) → ∃ x, ∀ n, T n x

/-- Complementation reverses observations too. Symmetry is unnecessary. -/
theorem fan_iff_branch : Fan E ↔ Branch (fun n x y => E n y x) := by
  constructor
  · intro h T loc dec live
    apply Classical.byContradiction
    intro no
    obtain ⟨n, hn⟩ := h (fun n x => ¬ T n x)
      (fun n x y e a b => a (loc n y x e b))
      (fun i j x ij a b => a (dec i j x ij b))
      (fun x => Classical.byContradiction fun bad =>
        no ⟨x, fun n => Classical.byContradiction fun a => bad ⟨n,a⟩⟩)
    obtain ⟨x, hx⟩ := live n
    exact hn x hx
  · intro h P loc inc cover
    apply Classical.byContradiction
    intro no
    obtain ⟨x, hx⟩ := h (fun n x => ¬ P n x)
      (fun n x y e a b => a (loc n y x e b))
      (fun i j x ij a b => a (inc i j x ij b))
      (fun n => Classical.byContradiction fun bad =>
        no ⟨n, fun x => Classical.byContradiction fun a => bad ⟨x,a⟩⟩)
    obtain ⟨n, hn⟩ := cover x
    exact hx n hn

theorem product (h : Fan E) (k : Fan F)
    (r : ∀ n x, E n x x) (s : ∀ n y, F n y y) :
    Fan (fun n (x y : X × Y) => E n x.1 y.1 ∧ F n x.2 y.2) := by
  intro P loc inc cover
  obtain ⟨n, hn⟩ := h (fun n x => ∀ y, P n (x,y))
    (fun n x x' e a y => loc n (x,y) (x',y) ⟨e,s n y⟩ (a y))
    (fun i j x ij a y => inc i j (x,y) ij (a y))
    (fun x => k (fun n y => P n (x,y))
      (fun n y y' e => loc n (x,y) (x,y') ⟨r n x,e⟩)
      (fun i j y => inc i j (x,y)) (fun y => cover (x,y)))
  exact ⟨n, fun z => hn z.1 z.2⟩

/-- A modulus need not be monotone. Schedule all tests whose deadlines have passed. -/
theorem quotient (h : Fan E) (f : X → Y) (onto : ∀ y, ∃ x, f x = y)
    (d : Nat → Nat) (control : ∀ i n x y, d i ≤ n → E n x y → F i (f x) (f y)) :
    Fan F := by
  intro P loc inc cover
  obtain ⟨n, hn⟩ := h (fun n x => ∃ i, i ≤ n ∧ d i ≤ n ∧ P i (f x))
    (by
      rintro n x y e ⟨i,a,b,c⟩
      exact ⟨i,a,b,loc i _ _ (control i n x y b e) c⟩)
    (by
      rintro i j x ij ⟨l,a,b,c⟩
      exact ⟨l,Nat.le_trans a ij,Nat.le_trans b ij,c⟩)
    (by
      intro x
      obtain ⟨i,a⟩ := cover (f x)
      exact ⟨max i (d i), i, Nat.le_max_left .., Nat.le_max_right .., a⟩)
  refine ⟨n, ?_⟩
  intro y
  obtain ⟨x,rfl⟩ := onto y
  obtain ⟨i,a,_,c⟩ := hn x
  exact inc i n _ a c

def Square (E : Nat → X → X → Prop) (n : Nat) (x y : Nat → X) : Prop :=
  ∀ i, i < n → E n (x i) (y i)

/-- At stage n only the first n coordinates are observed, each to depth n.
Select each exact coordinate while preserving extendibility to every stage. -/
theorem countablePower (h : Branch E) (r : ∀ n x, E n x x) :
    Branch (Square E) := by
  intro T loc dec live
  let Good (m : Nat) (p : Nat → X) :=
    ∀ n, ∃ y, T n y ∧ ∀ i, i < m → y i = p i
  have step (m : Nat) (p : Nat → X) (g : Good m p) :
      ∃ q, Good (m+1) q ∧ ∀ i, i < m → q i = p i := by
    let A (n : Nat) (x : X) :=
      ∃ y, T n y ∧ (∀ i, i < m → y i = p i) ∧ y m = x
    have aloc : ∀ n x z, E n x z → A n x → A n z := by
      rintro n x z e ⟨y,t,b,rfl⟩
      let w := fun i => if i = m then z else y i
      refine ⟨w,loc n y w ?_ t,?_,by simp [w]⟩
      · intro i _
        by_cases a : i = m
        · subst i
          simpa [w] using e
        · simpa [w,a] using r n (y i)
      · intro i a
        simpa [w,Nat.ne_of_lt a] using b i a
    obtain ⟨x,hx⟩ := h A aloc
      (by
        rintro i j z ij ⟨y,t,b,c⟩
        exact ⟨y,dec i j y ij t,b,c⟩)
      (by
        intro n
        obtain ⟨y,t,b⟩ := g n
        exact ⟨y m,y,t,b,rfl⟩)
    refine ⟨fun i => if i = m then x else p i, ?_, ?_⟩
    · intro n
      obtain ⟨y,t,b,c⟩ := hx n
      refine ⟨y,t,?_⟩
      intro i a
      change y i = if i = m then x else p i
      split
      · next eq => simpa [eq] using c
      · next ne => exact b i (by omega)
    · intro i a
      simp [Nat.ne_of_lt a]
  obtain ⟨p,_⟩ := live 0
  let S (m : Nat) := {p // Good m p}
  let start : S 0 := ⟨p, fun n => by
    obtain ⟨y,t⟩ := live n
    exact ⟨y,t,fun i hi => False.elim (Nat.not_lt_zero i hi)⟩⟩
  let advance (m : Nat) (u : S m) : S (m+1) :=
    ⟨Classical.choose (step m u.val u.property),
     (Classical.choose_spec (step m u.val u.property)).1⟩
  let seq : ∀ n, S n := Nat.rec start advance
  let x := fun i => (seq (i+1)).val i
  have stable (i n : Nat) (a : i+1 ≤ n) : (seq n).val i = x i := by
    induction a with
    | refl => rfl
    | @step n le ih =>
      exact ((Classical.choose_spec (step n (seq n).val (seq n).property)).2 i le).trans ih
  refine ⟨x, fun n => ?_⟩
  obtain ⟨y,t,b⟩ := (seq n).property n
  refine loc n y x ?_ t
  intro i a
  rw [b i a, stable i n a]
  exact r n _

end ObservationCompactness

