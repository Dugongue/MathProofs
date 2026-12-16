import Mathproof.Computability.EngineCoverage

/-! Independent tasks with separate observations have additive optimal prices. -/

namespace JointObservation
open EngineCoverage

variable {X Y Q R A B : Type}

def joint (f : Q → X → Bool) (g : R → Y → Bool) : Q ⊕ R → X × Y → Bool
  | .inl q, z => f q z.1
  | .inr r, z => g r z.2

def charge (c : Q → Nat) (d : R → Nat) : Q ⊕ R → Nat
  | .inl q => c q
  | .inr r => d r

def both (u : X → A → Prop) (v : Y → B → Prop) (z : X × Y) (a : A × B) :=
  u z.1 a.1 ∧ v z.2 a.2

def floorCost (f : Q → X → Bool) (c : Q → Nat) (u : X → A → Prop)
    (S : X → Prop) (m : Nat) : Prop :=
  ∀ b, Feasible f c u S b → m ≤ b

theorem raise {f : Q → X → Bool} {c : Q → Nat} {u : X → A → Prop}
    {S : X → Prop} {m n : Nat} (h : Feasible f c u S m) (le : m ≤ n) :
    Feasible f c u S n := by
  obtain ⟨t, ht, ok⟩ := (exactBudget _ _ _ _ _).mp h
  exact (exactBudget _ _ _ _ _).mpr ⟨t, Nat.le_trans ht le, ok⟩

theorem hard {f : Q → X → Bool} {c : Q → Nat} {u : X → A → Prop}
    {S : X → Prop} {m : Nat} (ne : ∃ x, S x) (h : floorCost f c u S m) (q : Q) :
    ∃ e : Bool, (∃ x, S x ∧ f q x = e) ∧
      floorCost f c u (fun x => S x ∧ f q x = e) (m - c q) := by
  obtain ⟨x,hx⟩ := ne
  by_cases hm : m ≤ c q
  · exact ⟨f q x, ⟨x,hx,rfl⟩, fun b _ => by omega⟩
  let k := m - c q - 1
  have fail : ∃ e : Bool, ¬ Feasible f c u (fun y => S y ∧ f q y = e) k := by
    apply Classical.byContradiction
    intro bad
    have win (e : Bool) : Feasible f c u (fun y => S y ∧ f q y = e) k :=
      Classical.byContradiction (fun hn => bad ⟨e,hn⟩)
    have le := h (c q + k) (.split q (Nat.le_refl _) (win false) (win true))
    omega
  obtain ⟨e,he⟩ := fail
  by_cases he' : ∃ y, S y ∧ f q y = e
  · exact ⟨e,he',fun b hb => Classical.byContradiction fun hn => he (raise hb (by omega))⟩
  · by_cases ha : Nonempty A
    · obtain ⟨a⟩ := ha
      exact False.elim (he (.finish a (fun y hy => False.elim (he' ⟨y,hy⟩))))
    · refine ⟨f q x, ⟨x,hx,rfl⟩, fun b hb => ?_⟩
      obtain ⟨t,_,_⟩ := (exactBudget _ _ _ _ _).mp hb
      exact False.elim (ha ⟨t.run f x⟩)

theorem lower {f : Q → X → Bool} {g : R → Y → Bool} {c : Q → Nat} {d : R → Nat}
    {u : X → A → Prop} {v : Y → B → Prop} (t : Tree (Q ⊕ R) (A × B))
    {S : X → Prop} {T : Y → Prop} {m n : Nat}
    (sx : ∃ x, S x) (ty : ∃ y, T y)
    (lo : floorCost f c u S m) (hi : floorCost g d v T n)
    (ok : ∀ x, S x → ∀ y, T y → both u v (x,y) (t.run (joint f g) (x,y))) :
    m + n ≤ t.price (charge c d) := by
  induction t generalizing S T m n with
  | stop a =>
    obtain ⟨x,hx⟩ := sx
    obtain ⟨y,hy⟩ := ty
    exact Nat.add_le_add (lo 0 (.finish a.1 (fun w hw => (ok w hw y hy).1)))
      (hi 0 (.finish a.2 (fun w hw => (ok x hx w hw).2)))
  | ask q l r il ir =>
    cases q with
    | inl q =>
      obtain ⟨e,he,hl⟩ := hard sx lo q
      simp only [Tree.price,charge]
      cases e with
      | false =>
        have h := il he ty hl hi (by
          intro x hx y hy
          simpa [Tree.run,joint,hx.2] using ok x hx.1 y hy)
        omega
      | true =>
        have h := ir he ty hl hi (by
          intro x hx y hy
          simpa [Tree.run,joint,hx.2] using ok x hx.1 y hy)
        omega
    | inr r' =>
      obtain ⟨e,he,hl⟩ := hard ty hi r'
      simp only [Tree.price,charge]
      cases e with
      | false =>
        have h := il sx he lo hl (by
          intro x hx y hy
          simpa [Tree.run,joint,hy.2] using ok x hx y hy.1)
        omega
      | true =>
        have h := ir sx he lo hl (by
          intro x hx y hy
          simpa [Tree.run,joint,hy.2] using ok x hx y hy.1)
        omega


theorem upper {f : Q → X → Bool} {g : R → Y → Bool} {c : Q → Nat} {d : R → Nat}
    {u : X → A → Prop} {v : Y → B → Prop}
    {S : X → Prop} {T : Y → Prop} {m n : Nat}
    (l : Feasible f c u S m) (r : Feasible g d v T n)
    (W : X × Y → Prop) (ok : ∀ z, W z → S z.1 ∧ T z.2) :
    Feasible (joint f g) (charge c d) (both u v) W (m+n) := by
  induction l generalizing W with
  | @finish U i a ha =>
    induction r generalizing W with
    | finish b hb =>
      exact .finish (a,b) (fun z hz => ⟨ha _ (ok z hz).1,hb _ (ok z hz).2⟩)
    | @split V j k q pay _ _ il ir =>
      refine .split (n := i+k) (.inr q) (by simp only [charge]; omega) ?_ ?_
      · exact il _ (fun z hz => ⟨(ok z hz.1).1,(ok z hz.1).2,hz.2⟩)
      · exact ir _ (fun z hz => ⟨(ok z hz.1).1,(ok z hz.1).2,hz.2⟩)
  | @split U i k q pay _ _ il ir =>
    refine .split (n := k+n) (.inl q) (by simp only [charge]; omega) ?_ ?_
    · exact il _ (fun z hz => ⟨⟨(ok z hz.1).1,hz.2⟩,(ok z hz.1).2⟩)
    · exact ir _ (fun z hz => ⟨⟨(ok z hz.1).1,hz.2⟩,(ok z hz.1).2⟩)

theorem minimumOrBeyond (P : Nat → Prop) (b : Nat) :
    ∃ m, (∀ t, P t → m ≤ t) ∧ (m ≤ b → P m) := by
  induction b with
  | zero =>
    by_cases h : P 0
    · exact ⟨0,fun t _ => Nat.zero_le t,fun _ => h⟩
    · exact ⟨1,fun t ht => by cases t with
               | zero => exact False.elim (h ht)
               | succ => omega, fun e => by omega⟩
  | succ b ih =>
    obtain ⟨m,lo,ok⟩ := ih
    by_cases h : m ≤ b
    · exact ⟨m,lo,fun _ => ok h⟩
    by_cases h' : P (b+1)
    · exact ⟨b+1,fun t ht => Nat.le_trans (by omega) (lo t ht),fun _ => h'⟩
    refine ⟨b+2,?_,fun _ => by omega⟩
    intro t ht
    have := lo t ht
    have hn : t ≠ b+1 := fun e => h' (e ▸ ht)
    omega

theorem exactSum {X Y Q R A B : Type}
    (f : Q → X → Bool) (g : R → Y → Bool) (c : Q → Nat) (d : R → Nat)
    (u : X → A → Prop) (v : Y → B → Prop)
    (S : X → Prop) (T : Y → Prop) (sx : ∃ x, S x) (ty : ∃ y, T y) (b : Nat) :
    Feasible (joint f g) (charge c d) (both u v) (fun z => S z.1 ∧ T z.2) b ↔
      ∃ m n, m+n ≤ b ∧ Feasible f c u S m ∧ Feasible g d v T n := by
  constructor
  · intro h
    obtain ⟨m,l,hm⟩ := minimumOrBeyond (Feasible f c u S) b
    obtain ⟨n,r,hn⟩ := minimumOrBeyond (Feasible g d v T) b
    obtain ⟨t,p,ok⟩ := (exactBudget _ _ _ _ _).mp h
    have bound := Nat.le_trans (lower t sx ty l r (fun x hx y hy =>
      ok (x,y) ⟨hx,hy⟩)) p
    exact ⟨m,n,bound,hm (by omega),hn (by omega)⟩
  · rintro ⟨m,n,le,l,r⟩
    exact raise (upper l r _ (fun _ h => h)) le

end JointObservation

