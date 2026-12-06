import Tower

namespace EightGeometry

theorem first_two_external {G : Vertex → Prop} {p u w : Vertex}
    (first : Edge G p u) (second : Edge G u w)
    (ports : ∀ i, G (flip p (lowAxis i)))
    (radU : ∀ i k, Trail (Edge G) (flip p (lowAxis i)) u k → 2 ≤ k)
    (radW : ∀ i k, Trail (Edge G) (flip p (lowAxis i)) w k → 3 ≤ k) :
    ∃ a b : Axis, 4 ≤ a.val ∧ 4 ≤ b.val ∧ a ≠ b ∧
      u = flip p a ∧ w = flip (flip p a) b := by
  obtain ⟨a, au⟩ := first.1
  obtain ⟨b, bw⟩ := second.1
  have wform : w = flip (flip p a) b := bw.trans (congrArg (fun v => flip v b) au)
  have ha : 4 ≤ a.val := by
    by_contra! small
    let i : Fin 4 := ⟨a.val, small⟩
    have eq : lowAxis i = a := Fin.ext rfl
    have path : Trail (Edge G) (flip p (lowAxis i)) u 0 := by
      rw [eq, au]
      exact .refl
    have lower := radU i 0 path
    omega
  have hb : 4 ≤ b.val := by
    by_contra! small
    let i : Fin 4 := ⟨b.val, small⟩
    have eq : lowAxis i = b := Fin.ext rfl
    have e : Edge G (flip p (lowAxis i)) w := by
      refine ⟨⟨a, ?_⟩, ports i, second.2.2⟩
      exact wform.trans (by rw [eq]; exact flip_comm p a b)
    have lower := radW i 1 (Trail.single e)
    omega
  have ne : a ≠ b := by
    intro eq
    subst b
    have wp : w = p := wform.trans (flip_cancel p a)
    have e : Edge G (flip p (lowAxis 0)) w :=
      ⟨⟨lowAxis 0, wp.trans (flip_cancel p _).symm⟩, ports 0, second.2.2⟩
    have lower := radW 0 1 (Trail.single e)
    omega
  exact ⟨a, b, ha, hb, ne, au, wform⟩

private theorem pair_outside_D {p : Vertex} (pole : p = 4 ∨ p = 11) {a b : Axis}
    (ha : 4 ≤ a.val) (hb : 4 ≤ b.val) (ne : a ≠ b) (na : a ≠ 7) (nb : b ≠ 7) :
    DZero (flip (flip p a) b) ∧ Rank (flip (flip p a) b) = FromT (flip (flip p a) b) := by
  rcases pole with h | h <;> subst p
  · have tab : ∀ a b : Axis, 4 ≤ a.val → 4 ≤ b.val → a ≠ b → a ≠ 7 → b ≠ 7 →
        DZero (flip (flip 4 a) b) ∧ Rank (flip (flip 4 a) b) = FromT (flip (flip 4 a) b) := by decide
    exact tab a b ha hb ne na nb
  · have tab : ∀ a b : Axis, 4 ≤ a.val → 4 ≤ b.val → a ≠ b → a ≠ 7 → b ≠ 7 →
        DZero (flip (flip 11 a) b) ∧ Rank (flip (flip 11 a) b) = FromT (flip (flip 11 a) b) := by decide
    exact tab a b ha hb ne na nb

theorem second_word_in_D {G : Vertex → Prop} (tower : TowerFacts G)
    {p w : Vertex} (pole : p = 4 ∨ p = 11) (cw : Chosen G 0 w)
    {a b : Axis} (ha : 4 ≤ a.val) (hb : 4 ≤ b.val) (ne : a ≠ b)
    (hw : w = flip (flip p a) b) :
    ∃ e ∈ ([16, 32, 64] : List Vertex), w = p ^^^ 128 ^^^ e := by
  have tab : ∀ i : Axis, 4 ≤ i.val → i ≠ 7 →
      BitVec.ofNat 8 (2 ^ i.val) ∈ ([16, 32, 64] : List Vertex) := by decide
  by_cases eqA : a = 7
  · subst a
    exact ⟨_, tab b hb ne.symm, hw⟩
  · by_cases eqB : b = 7
    · subst b
      exact ⟨_, tab a ha eqA, hw.trans (flip_comm p a 7)⟩
    · have out := pair_outside_D pole ha hb ne eqA eqB
      have strict := tower.distance w (hw.symm ▸ out.1) cw
      rw [hw, out.2] at strict
      omega

end EightGeometry
