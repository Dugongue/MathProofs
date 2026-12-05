# Kernel-checked projection and cycle lemmas

The quantified switch lemma computes the exact logical projection of the local ternary gadget for every splitter and clause satisfying the stated hypotheses. The closed-chain lemma identifies the states around each variable cycle.

```lean
import Lean

namespace MixedTernary

abbrev Relation := Bool → Bool → Bool → Prop

def Splitter (R : Relation) : Prop :=
  R false false false ∧ R true true true ∧
  ∀ a b z, R a b z → a = true → b = true ∧ z = true

def Clause (C : Relation) : Prop :=
  ¬ C false false false ∧ C true false false ∧
  C false true false ∧ C false false true

-- A normalized occurrence after its two cyclic state ports agree.
def Use (R : Relation) (literal port : Bool) : Prop :=
  ∃ aux, R (!literal) (!literal) aux ∧ (port = true → aux = false)

def Projected (R C : Relation) (enabled x y z : Bool) : Prop :=
  ∃ a b c, Use R x a ∧ Use R y b ∧ Use R z c ∧
    (if enabled then C a b c else ¬ C a b c)

theorem permission_exact {R : Relation} (hr : Splitter R) (v p : Bool) :
    Use R v p ↔ (p = true → v = true) := by
  rcases hr with ⟨lo, hi, force⟩
  cases v <;> cases p
  · exact ⟨fun _ e => e, fun _ => ⟨true, hi, by decide⟩⟩
  · constructor
    · rintro ⟨a, ha, hp⟩ _
      have h := (force _ _ _ ha rfl).2
      rw [hp rfl] at h
      contradiction
    · intro h
      have e := h rfl
      contradiction
  · exact ⟨fun _ _ => rfl, fun _ => ⟨false, lo, by decide⟩⟩
  · exact ⟨fun _ _ => rfl, fun _ => ⟨false, lo, by decide⟩⟩

theorem switch_exact {R C : Relation} (hr : Splitter R) (hc : Clause C)
    (enabled x y z : Bool) :
    Projected R C enabled x y z ↔
      (enabled = true → x = true ∨ y = true ∨ z = true) := by
  rcases hc with ⟨empty, oneX, oneY, oneZ⟩
  unfold Projected
  simp only [permission_exact hr]
  constructor
  · rintro ⟨a,b,c,ha,hb,hc,h⟩ rfl
    simp only [if_true] at h
    cases a <;> cases b <;> cases c <;> simp_all
  · intro h
    cases enabled
    · exact ⟨false, false, false, by simp, by simp, by simp, empty⟩
    · rcases h rfl with hx | hy | hz
      · exact ⟨true, false, false, fun _ => hx, by simp, by simp, oneX⟩
      · exact ⟨false, true, false, by simp, fun _ => hy, by simp, oneY⟩
      · exact ⟨false, false, true, by simp, by simp, fun _ => hz, oneZ⟩

theorem template_projection {R C : Relation} (hr : Splitter R) (hc : Clause C)
    {J : Type} (active x y z : J → Bool) :
    (∀ j, Projected R C (active j) (x j) (y j) (z j)) ↔
      ∀ j, active j = true → x j = true ∨ y j = true ∨ z j = true := by
  constructor
  · intro h j
    exact (switch_exact hr hc ..).mp (h j)
  · intro h j
    exact (switch_exact hr hc ..).mpr (h j)

theorem ring_constant (s : Nat → Nat) (n : Nat) (step : ∀ i < n, s i ≤ s (i+1))
    (closed : s n = s 0) (i : Nat) (hi : i ≤ n) : s i = s 0 := by
  have mono : ∀ j ≤ n, ∀ k ≤ j, s k ≤ s j := by
    intro j
    induction j with
    | zero =>
      intro _ k hk
      have h : k = 0 := by omega
      subst k
      exact Nat.le_refl _
    | succ j ih =>
      intro hj k hk
      by_cases h : k = j+1
      · subst k
        exact Nat.le_refl _
      · exact Nat.le_trans (ih (by omega) k (by omega)) (step j (by omega))
  exact Nat.le_antisymm (closed ▸ mono n (Nat.le_refl _) i hi) (mono i hi 0 (Nat.zero_le _))

end MixedTernary

theorem mixed_switch {R C : Bool → Bool → Bool → Prop} (lo : R false false false) (hi : R true true true) (force : ∀ a b t, R a b t → a = true → b = true ∧ t = true) (zero : ¬ C false false false) (oneX : C true false false) (oneY : C false true false) (oneZ : C false false true) (e x y z : Bool) : (∃ a b c t u v, R (!x) (!x) t ∧ (a = true → t = false) ∧ R (!y) (!y) u ∧ (b = true → u = false) ∧ R (!z) (!z) v ∧ (c = true → v = false) ∧ (if e then C a b c else ¬ C a b c)) ↔ (e = true → x = true ∨ y = true ∨ z = true) := by
  have h := MixedTernary.switch_exact (R := R) (C := C) ⟨lo, hi, force⟩ ⟨zero, oneX, oneY, oneZ⟩ e x y z
  constructor
  · rintro ⟨a, b, c, t, u, v, ht, ha, hu, hb, hv, hc, hr⟩
    exact h.mp ⟨a, b, c, ⟨t, ht, ha⟩, ⟨u, hu, hb⟩, ⟨v, hv, hc⟩, hr⟩
  · intro Q
    obtain ⟨a, b, c, ⟨t, ht, ha⟩, ⟨u, hu, hb⟩, ⟨v, hv, hc⟩, hr⟩ := h.mpr Q
    exact ⟨a,b,c,t,u,v,ht,ha,hu,hb,hv,hc,hr⟩
```
