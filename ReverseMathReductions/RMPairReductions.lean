import Std

/-! Classical infinite Ramsey reductions on streams. The tail for test n begins
at position n + 1, independently of the prescribed spacing function.
These are theorems in Lean, with no claim of formalization in a weak subsystem. -/
namespace RMPair

structure Pool where
  mem : Nat → Prop
  large : ∀ k, ∃ x, k < x ∧ mem x

theorem splitPool (s : Pool) (c : Nat → Bool) :
    ∃ t : Pool, (∀ x, t.mem x → s.mem x) ∧ ∃ b, ∀ x, t.mem x → c x = b := by
  have h : ∃ b, ∀ k, ∃ x, k < x ∧ s.mem x ∧ c x = b := by
    by_cases a : ∀ k, ∃ x, k < x ∧ s.mem x ∧ c x = true
    · exact ⟨true, a⟩
    · obtain ⟨k, hk⟩ := Classical.not_forall.mp a
      refine ⟨false, fun m => ?_⟩
      obtain ⟨x, hx, hs⟩ := s.large (max m k)
      refine ⟨x, by omega, hs, ?_⟩
      cases e : c x with
      | false => rfl
      | true => exact False.elim (hk ⟨x, by omega, hs, e⟩)
  obtain ⟨b, hb⟩ := h
  exact ⟨⟨fun x => s.mem x ∧ c x = b, hb⟩, fun _ hx => hx.1, b, fun _ hx => hx.2⟩

/-- The next pool may depend on the current selected point. -/
theorem fusion (s : Pool) (gap : Nat → Nat) (P : Nat → Nat → Pool → Prop)
    (step : ∀ n x (u : Pool), ∃ v : Pool, (∀ y, v.mem y → u.mem y) ∧ P n x v) :
    ∃ f : Nat → Nat, (∀ i, s.mem (f i)) ∧
      (∀ i j, i < j → f i < f j ∧ gap (f i) < f j) ∧
      ∀ i, ∃ t : Pool, P i (f i) t ∧ ∀ j, i < j → t.mem (f j) := by
  let pick := fun (u : Pool) => Classical.choose (u.large 0)
  have hp (u : Pool) : u.mem (pick u) := (Classical.choose_spec (u.large 0)).2
  let thin := fun n (u : Pool) => Classical.choose (step n (pick u) u)
  let cut := fun n (u : Pool) => Pool.mk
    (fun y => (thin n u).mem y ∧ pick u < y ∧ gap (pick u) < y)
    (by
      intro k
      obtain ⟨y, hy, ht⟩ := (thin n u).large (max k (max (pick u) (gap (pick u))))
      exact ⟨y, by omega, ht, by omega, by omega⟩)
  let r : Nat → Pool := Nat.rec s cut
  have down (i j : Nat) (h : i ≤ j) (y : Nat) (hy : (r j).mem y) : (r i).mem y := by
    induction h with
    | refl => exact hy
    | @step j _ ih =>
      exact ih ((Classical.choose_spec (step j (pick (r j)) (r j))).1 y hy.1)
  have later (i j : Nat) (h : i < j) : (cut i (r i)).mem (pick (r j)) :=
    down (i+1) j h _ (hp (r j))
  exact ⟨fun i => pick (r i), fun i => down 0 i (Nat.zero_le i) _ (hp (r i)),
    fun i j h => (later i j h).2, fun i => ⟨thin i (r i),
      (Classical.choose_spec (step i (pick (r i)) (r i))).2, fun j h => (later i j h).1⟩⟩

theorem rowStabilization (s : Pool) (c : Nat → Nat → Bool) (gap : Nat → Nat) :
    ∃ f : Nat → Nat, (∀ i, s.mem (f i)) ∧
      (∀ i j, i < j → f i < f j ∧ gap (f i) < f j) ∧
      ∀ i, ∃ b, ∀ j, i < j → c (f i) (f j) = b := by
  obtain ⟨f, hs, hg, h⟩ := fusion s gap
    (fun _ x t => ∃ b, ∀ y, t.mem y → c x y = b) (fun _ x u => splitPool u (c x))
  refine ⟨f, hs, hg, fun i => ?_⟩
  obtain ⟨_, ⟨b, hb⟩, ht⟩ := h i
  exact ⟨b, fun j hj => hb _ (ht j hj)⟩

theorem pairPool (s : Pool) (c : Nat → Nat → Bool) (gap : Nat → Nat) :
    ∃ t : Pool, (∀ x, t.mem x → s.mem x) ∧
      ∃ b, ∀ x y, t.mem x → t.mem y → x < y → c x y = b ∧ gap x < y := by
  obtain ⟨f, hs, hg, h⟩ := rowStabilization s c gap
  obtain ⟨u, _, b, hb⟩ := splitPool ⟨fun _ => True, fun k => ⟨k+1, by omega, trivial⟩⟩
    (fun i => Classical.choose (h i))
  have hf (i : Nat) : i ≤ f i := by
    induction i with
    | zero => omega
    | succ i ih => have := (hg i (i+1) (by omega)).1; omega
  let t := Pool.mk (fun x => ∃ i, u.mem i ∧ f i = x) (by
    intro k
    obtain ⟨i, hi, hu⟩ := u.large k
    exact ⟨f i, Nat.lt_of_lt_of_le hi (hf i), i, hu, rfl⟩)
  refine ⟨t, ?_, b, ?_⟩
  · rintro _ ⟨i, _, rfl⟩
    exact hs i
  · rintro _ _ ⟨i, hi, rfl⟩ ⟨j, _, rfl⟩ hlt
    have hij : i < j := by
      by_cases e : j < i
      · have := (hg j i e).1
        omega
      · have : i ≠ j := fun eq => Nat.ne_of_lt hlt (congrArg f eq)
        omega
    exact ⟨(Classical.choose_spec (h i) j hij).trans (hb i hi), (hg i j hij).2⟩

theorem diagonalPairs (c : Nat → Nat → Nat → Bool) (gap : Nat → Nat) : ∃ f : Nat → Nat, (∀ i j, i < j → f i < f j ∧ gap (f i) < f j) ∧ ∀ n, ∃ b, ∀ i j, n < i → i < j → c n (f i) (f j) = b := by
  obtain ⟨f, _, hg, h⟩ := fusion ⟨fun _ => True, fun k => ⟨k+1, by omega, trivial⟩⟩ gap
    (fun n _ t => ∃ b, ∀ x y, t.mem x → t.mem y → x < y → c n x y = b ∧ gap x < y)
    (fun n _ u => pairPool u (c n) gap)
  refine ⟨f, hg, fun n => ?_⟩
  obtain ⟨_, ⟨b, hb⟩, ht⟩ := h n
  exact ⟨b, fun i j hi hj => (hb _ _ (ht i hi) (ht j (by omega)) (hg i j hj).1).1⟩

end RMPair
