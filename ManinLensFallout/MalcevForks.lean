import Mathlib.Data.Set.Basic
import Mathlib.Data.Fin.Basic

namespace ManinFallout

theorem malcev_forks_generate {A : Type*} {n : ℕ}
    (m : A → A → A → A)
    (first : ∀ a b, m a a b = b)
    (second : ∀ a b, m a b b = a)
    (relation generated : Set (Fin n → A))
    (contained : generated ⊆ relation)
    (nonempty : ∃ x, x ∈ generated)
    (closed : ∀ x y z, x ∈ generated → y ∈ generated → z ∈ generated →
      (fun j => m (x j) (y j) (z j)) ∈ generated)
    (forks : ∀ x y, x ∈ relation → y ∈ relation → ∀ i : Fin n,
      (∀ j : Fin n, j.val < i.val → x j = y j) →
      ∃ a b, a ∈ generated ∧ b ∈ generated ∧
        (∀ j : Fin n, j.val < i.val → a j = b j) ∧ a i = x i ∧ b i = y i) :
    relation ⊆ generated := by
  intro target htarget
  have prefixAgreement : ∀ k : ℕ, k ≤ n →
      ∃ v, v ∈ generated ∧ ∀ j : Fin n, j.val < k → v j = target j := by
    intro k
    induction k with
    | zero =>
        intro _
        obtain ⟨base, hbase⟩ := nonempty
        exact ⟨base, hbase, fun j hj => (Nat.not_lt_zero j.val hj).elim⟩
    | succ k inductionHypothesis =>
        intro hk
        obtain ⟨current, hcurrent, hagree⟩ := inductionHypothesis (by omega)
        let i : Fin n := ⟨k, by omega⟩
        obtain ⟨a, b, ha, hb, hab, hai, hbi⟩ :=
          forks current target (contained hcurrent) htarget i hagree
        refine ⟨fun j => m (current j) (a j) (b j),
          closed current a b hcurrent ha hb, ?_⟩
        intro j hj
        change m (current j) (a j) (b j) = target j
        by_cases earlier : j.val < k
        · rw [hab j earlier, second, hagree j earlier]
        · have eq : j = i := Fin.ext (by dsimp [i]; omega)
          subst j
          rw [hai, hbi, first]
  obtain ⟨v, hv, heq⟩ := prefixAgreement n le_rfl
  have representativesEqual : v = target := funext fun i => heq i i.isLt
  exact representativesEqual ▸ hv

end ManinFallout
