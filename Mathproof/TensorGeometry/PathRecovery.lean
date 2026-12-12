import Mathproof.TensorGeometry.PathProbes

/-!
# Recovering path dimensions from the rates of all single-path probes

Group the summands of a direct sum by their left-to-right dimension ratio.
The total right dimension in each class is an exact invariant for equality
of asymptotic rates after tensoring with arbitrary single paths.
-/

namespace PathRecovery

open Real Finset PathTilt PathProbes JointCapacity

noncomputable def ratio {I : Type} (a b : I → ℕ) (i : I) : ℝ := (a i : ℝ) / b i

noncomputable def mass {I : Type} [Fintype I] (a b : I → ℕ) (x : ℝ) : ℕ :=
  ∑ i, if ratio a b i = x then b i else 0


/-- Translating by half the interval and subtracting eliminates one frequency. -/
private lemma unique (s : Finset ℝ) (hs : ∀ x ∈ s, 0 < x) (w : ℝ → ℝ)
    (u : ℝ) (hu : 0 < u)
    (h : ∀ t ∈ Set.Icc (0 : ℝ) u, ∑ x ∈ s, w x * exp (t * log x) = 0) :
    ∀ x ∈ s, w x = 0 := by
  induction s using Finset.induction_on generalizing w u with
  | empty => simp
  | @insert a s ha ih =>
    simp only [sum_insert ha] at h
    have hu' : 0 < u / 2 := by linarith
    let W (x : ℝ) := w x * (exp (u/2 * log x) - exp (u/2 * log a))
    have step (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) (u/2)) :
        ∑ x ∈ s, W x * exp (t * log x) = 0 := by
      have H := h (t + u/2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
      have G := h t ⟨ht.1, by linarith [ht.2]⟩
      rw [show (∑ x ∈ s, W x * exp (t * log x)) =
        (∑ x ∈ s, w x * exp ((t + u/2) * log x)) -
        (∑ x ∈ s, w x * exp (t * log x)) * exp (u/2 * log a) by
          rw [sum_mul, ← sum_sub_distrib]
          refine sum_congr rfl fun x _ => ?_
          rw [add_mul, exp_add]
          unfold W
          ring]
      rw [add_mul, exp_add] at H
      linarith [congrArg (fun z => z * exp (u/2 * log a)) G]
    have hw (x : ℝ) (hx : x ∈ s) : w x = 0 := by
      have z := ih (fun y hy => hs y (mem_insert_of_mem hy)) W _ hu' step x hx
      apply (mul_eq_zero.mp z).resolve_right
      intro e
      have he := mul_left_cancel₀ hu'.ne' (exp_injective (sub_eq_zero.mp e))
      have eq := congrArg exp he
      rw [exp_log (hs x (mem_insert_of_mem hx)), exp_log (hs a (mem_insert_self _ _))] at eq
      exact ha (eq ▸ hx)
    intro x hx
    rcases mem_insert.mp hx with rfl | h'
    · have g := h 0 ⟨le_rfl, hu.le⟩
      rw [sum_eq_zero (fun y hy => by rw [hw y hy, zero_mul])] at g
      simpa using g
    · exact hw x h'


variable {I : Type} [Fintype I]

private lemma group (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (s : Finset ℝ) (hs : ∀ i, ratio a b i ∈ s) (t : ℝ) :
    price a b t = ∑ x ∈ s, mass a b x * exp (t * log x) := by
  simp only [mass, Nat.cast_sum, Nat.cast_ite, Nat.cast_zero, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_ite_eq (s := s), if_pos (hs i)]
  have h₁ : 0 < (a i : ℝ) := Nat.cast_pos.mpr (ha i)
  have h₂ : 0 < (b i : ℝ) := Nat.cast_pos.mpr (hb i)
  rw [weight, ratio, log_div h₁.ne' h₂.ne']
  conv_rhs => lhs; rw [← exp_log h₂]
  rw [← exp_add]
  congr 1
  ring

private lemma missing (a b : I → ℕ) (s : Finset ℝ) (hs : ∀ i, ratio a b i ∈ s)
    {x : ℝ} (hx : x ∉ s) : mass a b x = 0 := by
  unfold mass
  refine sum_eq_zero fun i _ => ?_
  have hne : ratio a b i ≠ x := fun he => hx (he ▸ hs i)
  rw [if_neg hne]

theorem recovery {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    (∀ p q : ℕ, 0 < p → 0 < q → ∃ r,
      Rate (scale p a) (scale q b) r ∧ Rate (scale p c) (scale q d) r) ↔
    ∀ x : ℝ, mass a b x = mass c d x := by
  let s := univ.image (ratio a b) ∪ univ.image (ratio c d)
  have hl (i : I) : ratio a b i ∈ s := mem_union_left _ (mem_image_of_mem _ (mem_univ i))
  have hr (j : J) : ratio c d j ∈ s := mem_union_right _ (mem_image_of_mem _ (mem_univ j))
  have hs (x : ℝ) (hx : x ∈ s) : 0 < x := by
    rcases mem_union.mp hx with h | h
    · obtain ⟨i, _, rfl⟩ := mem_image.mp h
      exact div_pos (Nat.cast_pos.mpr (ha i)) (Nat.cast_pos.mpr (hb i))
    · obtain ⟨j, _, rfl⟩ := mem_image.mp h
      exact div_pos (Nat.cast_pos.mpr (hc j)) (Nat.cast_pos.mpr (hd j))
  have L := comparison a b c d ha hb hc hd
  have R := comparison c d a b hc hd ha hb
  constructor
  · intro h
    have le := L.mpr (by
      intro p q hp hq
      obtain ⟨r, h₁, h₂⟩ := h p q hp hq
      exact ⟨r,r,h₁,h₂,le_rfl⟩)
    have ge := R.mpr (by
      intro p q hp hq
      obtain ⟨r, h₁, h₂⟩ := h p q hp hq
      exact ⟨r,r,h₂,h₁,le_rfl⟩)
    have v (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
        ∑ x ∈ s, ((mass a b x : ℝ) - mass c d x) * exp (t * log x) = 0 := by
      simp only [sub_mul, sum_sub_distrib]
      rw [← group a b ha hb s hl, ← group c d hc hd s hr]
      exact sub_eq_zero.mpr (le_antisymm (le t ht) (ge t ht))
    intro x
    by_cases hx : x ∈ s
    · have eq := unique s hs (fun y => (mass a b y : ℝ) - mass c d y) 1 one_pos v x hx
      exact_mod_cast (sub_eq_zero.mp eq)
    · rw [missing a b s hl hx, missing c d s hr hx]
  · intro h p q hp hq
    have he (t : ℝ) : price a b t = price c d t := by
      rw [group a b ha hb s hl, group c d hc hd s hr]
      simp only [h]
    obtain ⟨r,v,hr₁,hv₁,h₁⟩ := L.mp (fun t _ => (he t).le) p q hp hq
    obtain ⟨v',r',hv₂,hr₂,h₂⟩ := R.mp (fun t _ => (he t).ge) p q hp hq
    rw [tendsto_nhds_unique hv₂ hv₁, tendsto_nhds_unique hr₂ hr₁] at h₂
    exact ⟨r,hr₁,(le_antisymm h₁ h₂).symm ▸ hv₁⟩

end PathRecovery
