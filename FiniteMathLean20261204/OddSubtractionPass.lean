import Mathlib.Data.Set.Insert
import Mathlib.Data.Nat.Basic

namespace OddSubtractionPass

def IsMex (options : Set ℕ) (value : ℕ) : Prop :=
  value ∉ options ∧ ∀ j < value, j ∈ options

def Moves (a : ℕ) (T : Set ℕ) (x y : ℕ) : Prop :=
  ∃ t ∈ T, y + a * t = x

def SubOptions (a : ℕ) (T : Set ℕ) (v : ℕ → ℕ) (x : ℕ) : Set ℕ :=
  {j | ∃ y, Moves a T x y ∧ v y = j}

def ForwardOptions (a : ℕ) (T : Set ℕ) (v : ℕ → ℕ) (x : ℕ) : Set ℕ :=
  {j | ∃ t ∈ T, v (x + a * t) = j}

def PassOptions (a : ℕ) (T : Set ℕ) (g h : ℕ → ℕ) (x : ℕ) : Set ℕ :=
  {j | j ∈ SubOptions a T h x ∨ ((∃ y, Moves a T x y) ∧ g x = j)}

def Ordinary (n : ℕ) : ℕ := n % 2

noncomputable def WithPass (T : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact if n = 0 then 0 else if n % 2 = 0 then 1 else if n ∈ T then 2 else 0

private theorem parity_neighbor {T : Set ℕ} (hodd : ∀ t ∈ T, t % 2 = 1)
    {x y : ℕ} (h : Moves 1 T x y) : y % 2 = 1 - x % 2 := by
  obtain ⟨t, ht, hx⟩ := h
  have h := hodd t ht
  simp only [Nat.one_mul] at hx
  omega

private theorem one_sub_options {T : Set ℕ} (hone : 1 ∈ T)
    (hodd : ∀ t ∈ T, t % 2 = 1) (x : ℕ) :
    IsMex (SubOptions 1 T Ordinary x) (Ordinary x) := by
  constructor
  · rintro ⟨y, hm, hv⟩
    have hp := parity_neighbor hodd hm
    unfold Ordinary at hv
    omega
  · intro j hj
    change j < x % 2 at hj
    have hpos : x > 0 := by omega
    have hj0 : j = 0 := by omega
    have hm : Moves 1 T x (x-1) := ⟨1, hone, by omega⟩
    exact ⟨x-1, hm, by unfold Ordinary; omega⟩

private theorem one_pass_options {T : Set ℕ} (hone : 1 ∈ T)
    (hodd : ∀ t ∈ T, t % 2 = 1) (x : ℕ) :
    IsMex (PassOptions 1 T Ordinary (WithPass T) x) (WithPass T x) := by
  classical
  by_cases hx : x = 0
  · subst x
    have hempty : ¬ ∃ y, Moves 1 T 0 y := by
      rintro ⟨y, t, ht, hyt⟩
      have ht' := hodd t ht
      simp only [Nat.one_mul] at hyt
      omega
    constructor
    · rintro (⟨y, hm, _⟩ | ⟨hm, _⟩)
      · exact hempty ⟨y, hm⟩
      · exact hempty hm
    · simp [WithPass]
  have hm1 : Moves 1 T x (x-1) := ⟨1, hone, by omega⟩
  have hlegal : ∃ y, Moves 1 T x y := ⟨x-1, hm1⟩
  by_cases he : x % 2 = 0
  · rw [show WithPass T x = 1 by simp [WithPass, hx, he]]
    constructor
    · rintro (⟨y, hm, hv⟩ | ⟨_, hv⟩)
      · have hp : y % 2 = 1 := by simpa [he] using parity_neighbor hodd hm
        have hyn : y ≠ 0 := by omega
        by_cases hy : y ∈ T <;> simp [WithPass, hyn, hp, hy] at hv
      · simp [Ordinary, he] at hv
    · intro j hj
      exact Or.inr ⟨hlegal, by unfold Ordinary; omega⟩
  have ho : x % 2 = 1 := by omega
  have hEvenOption {y} (hm : Moves 1 T x y) : y % 2 = 0 := by
    simpa [ho] using parity_neighbor hodd hm
  by_cases ht : x ∈ T
  · rw [show WithPass T x = 2 by simp [WithPass, hx, he, ht]]
    constructor
    · rintro (⟨y, hm, hv⟩ | ⟨_, hv⟩)
      · have hy := hEvenOption hm
        by_cases hzero : y = 0 <;> simp [WithPass, hzero, hy] at hv
      · simp [Ordinary, ho] at hv
    · intro j hj
      have h : j = 0 ∨ j = 1 := by omega
      rcases h with rfl | rfl
      · exact Or.inl ⟨0, ⟨x, ht, by simp⟩, by simp [WithPass]⟩
      · exact Or.inr ⟨hlegal, ho⟩
  · rw [show WithPass T x = 0 by simp [WithPass, hx, he, ht]]
    constructor
    · rintro (⟨y, hm, hv⟩ | ⟨_, hv⟩)
      · have hy := hEvenOption hm
        have hzero : y ≠ 0 := by
          rintro rfl
          obtain ⟨t, hs, htx⟩ := hm
          simp only [Nat.zero_add, Nat.one_mul] at htx
          exact ht (htx ▸ hs)
        simp [WithPass, hzero, hy] at hv
      · simp [Ordinary, ho] at hv
    · omega

private theorem quotient_moves {a x : ℕ} (ha : 0 < a) {T : Set ℕ} (z : ℕ) :
    (∃ y, Moves a T x y ∧ y / a = z) ↔ Moves 1 T (x / a) z := by
  constructor
  · rintro ⟨y, ⟨t, ht, rfl⟩, rfl⟩
    exact ⟨t, ht, by simpa [Nat.mul_comm a t] using
      (Nat.add_mul_div_left y t ha).symm⟩
  · rintro ⟨t, ht, hzt⟩
    have htq : t ≤ x / a := by simpa using (show t ≤ z + 1 * t by omega).trans_eq hzt
    have hta : a * t ≤ x := by
      simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le ha).mp htq
    let y := x - a * t
    have hy : y + a * t = x := Nat.sub_add_cancel hta
    have hq : y / a + t = x / a := by
      calc
        y / a + t = (y + a * t) / a := (Nat.add_mul_div_left y t ha).symm
        _ = x / a := congrArg (fun z => z / a) hy
    exact ⟨y, ⟨t, ht, hy⟩, by omega⟩

private theorem quotient_sub_options {a : ℕ} (ha : 0 < a)
    (T : Set ℕ) (v : ℕ → ℕ) (x : ℕ) :
    SubOptions a T (fun y => v (y / a)) x = SubOptions 1 T v (x / a) := by
  ext j
  constructor
  · rintro ⟨y, hm, hv⟩
    exact ⟨y/a, (quotient_moves ha (y/a)).mp ⟨y, hm, rfl⟩, hv⟩
  · rintro ⟨z, hm, hv⟩
    obtain ⟨y, hy, hq⟩ := (quotient_moves ha z).mpr hm
    exact ⟨y, hy, by dsimp; rw [hq, hv]⟩

private theorem quotient_pass_options {a : ℕ} (ha : 0 < a)
    (T : Set ℕ) (g h : ℕ → ℕ) (x : ℕ) :
    PassOptions a T (fun y => g (y / a)) (fun y => h (y / a)) x =
      PassOptions 1 T g h (x / a) := by
  have hlegal : (∃ y, Moves a T x y) ↔ ∃ z, Moves 1 T (x/a) z := by
    constructor
    · rintro ⟨y, hm⟩
      exact ⟨y/a, (quotient_moves ha (y/a)).mp ⟨y, hm, rfl⟩⟩
    · rintro ⟨z, hm⟩
      obtain ⟨y, hy, _⟩ := (quotient_moves ha z).mpr hm
      exact ⟨y, hy⟩
  ext j
  simp only [PassOptions, Set.mem_ofPred_eq, quotient_sub_options ha, hlegal]

/-- The ordinary and pass-available Grundy sequences for every set of odd moves
containing 1, and for every positive integral scaling of the move set. -/
theorem grundy_formulas {a : ℕ} (ha : 0 < a) {T : Set ℕ} (hone : 1 ∈ T)
    (hodd : ∀ t ∈ T, t % 2 = 1) (x : ℕ) :
    IsMex (SubOptions a T (fun y => Ordinary (y / a)) x) (Ordinary (x / a)) ∧
    IsMex (PassOptions a T (fun y => Ordinary (y / a))
      (fun y => WithPass T (y / a)) x) (WithPass T (x / a)) := by
  rw [quotient_sub_options ha, quotient_pass_options ha]
  exact ⟨one_sub_options hone hodd _, one_pass_options hone hodd _⟩

private theorem mex_unique {S : Set ℕ} {a b : ℕ}
    (ha : IsMex S a) (hb : IsMex S b) : a = b := by
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  · exact ha.1 (hb.2 _ h)
  · exact hb.1 (ha.2 _ h)

/-- Since the options decrease the heap (or use the pass), the formula is the unique
solution of the game's defining mex recurrences. -/
theorem unique_grundy_formulas {a : ℕ} (ha : 0 < a) {T : Set ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    {g h : ℕ → ℕ}
    (hg : ∀ x, IsMex (SubOptions a T g x) (g x))
    (hh : ∀ x, IsMex (PassOptions a T g h x) (h x)) (x : ℕ) :
    g x = Ordinary (x/a) ∧ h x = WithPass T (x/a) := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    have hlt {y} (hy : Moves a T x y) : y < x := by
      obtain ⟨t, ht, hyt⟩ := hy
      have hp := hodd t ht
      have hmul : 0 < a * t := Nat.mul_pos ha (by omega)
      omega
    have hSub (v w : ℕ → ℕ) (he : ∀ y < x, v y = w y) :
        SubOptions a T v x = SubOptions a T w x := by
      ext j
      change (∃ y, Moves a T x y ∧ v y = j) ↔ (∃ y, Moves a T x y ∧ w y = j)
      constructor
      · rintro ⟨y, hm, hv⟩
        exact ⟨y, hm, (he y (hlt hm)).symm.trans hv⟩
      · rintro ⟨y, hm, hv⟩
        exact ⟨y, hm, (he y (hlt hm)).trans hv⟩
    have hG := hg x
    rw [hSub _ _ (fun y hy => (ih y hy).1)] at hG
    have hEq := mex_unique hG (grundy_formulas ha hone hodd x).1
    refine ⟨hEq, ?_⟩
    have hP := hh x
    have hpEq : PassOptions a T g h x =
        PassOptions a T (fun y => Ordinary (y/a)) (fun y => WithPass T (y/a)) x := by
      ext j
      simp only [PassOptions, Set.mem_ofPred_eq, hEq,
        hSub _ _ (fun y hy => (ih y hy).2)]
    rw [hpEq] at hP
    exact mex_unique hP (grundy_formulas ha hone hodd x).2


private theorem quotient_forward_options {a : ℕ} (ha : 0 < a)
    (T : Set ℕ) (v : ℕ → ℕ) (x : ℕ) :
    ForwardOptions a T (fun y => v (y/a)) x = ForwardOptions 1 T v (x/a) := by
  ext j
  change (∃ t ∈ T, v ((x + a*t)/a) = j) ↔ ∃ t ∈ T, v (x/a + 1*t) = j
  simp only [Nat.one_mul, Nat.add_mul_div_left _ _ ha]

private theorem mex_singleton_parity (q : ℕ) : IsMex {1 - q % 2} (q % 2) := by
  constructor
  · simp only [Set.mem_singleton_iff]
    omega
  · intro j hj
    simp only [Set.mem_singleton_iff]
    omega

private theorem opposite_parity (q t : ℕ) (ht : t % 2 = 1) :
    (q+t) % 2 = 1 - q % 2 := by omega

theorem ordinary_reverse_mex {a : ℕ} (ha : 0 < a) {T : Set ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1) (x : ℕ) :
    IsMex (ForwardOptions a T (fun y => Ordinary (y/a)) x) (Ordinary (x/a)) := by
  rw [quotient_forward_options ha]
  let q := x/a
  have he : ForwardOptions 1 T Ordinary q = {1-q%2} := by
    ext j
    change (∃ t ∈ T, Ordinary (q+1*t) = j) ↔ j = 1-q%2
    constructor
    · rintro ⟨t, ht, rfl⟩
      simpa [Ordinary] using opposite_parity q t (hodd t ht)
    · rintro rfl
      exact ⟨1, hone, by simpa [Ordinary] using opposite_parity q 1 rfl⟩
  change IsMex (ForwardOptions 1 T Ordinary q) (q%2)
  rw [he]
  exact mex_singleton_parity q

theorem pass_tail_formula {T : Set ℕ} {M q : ℕ} (hbound : ∀ t ∈ T, t ≤ M)
    (hq : M < q) : WithPass T q = 1 - q % 2 := by
  classical
  have hpos : q ≠ 0 := by omega
  have hn : q ∉ T := fun ht => by have := hbound q ht; omega
  by_cases he : q % 2 = 0
  · simp [WithPass, hpos, he]
  · have ho : q % 2 = 1 := by omega
    simp [WithPass, hpos, hn, ho]

theorem pass_reverse_options {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    (hbound : ∀ t ∈ T, t ≤ M) {x : ℕ} (hx : M ≤ x/a) :
    IsMex (ForwardOptions a T (fun y => WithPass T (y/a)) x) (1 - (x/a)%2) := by
  rw [quotient_forward_options ha]
  let q := x/a
  have hstep (t : ℕ) (ht : t ∈ T) : WithPass T (q+1*t) = q%2 := by
    have ht' := hodd t ht
    have hgt : M < q+1*t := by omega
    rw [pass_tail_formula hbound hgt, Nat.one_mul, opposite_parity q t ht']
    omega
  have he : ForwardOptions 1 T (WithPass T) q = {q%2} := by
    ext j
    change (∃ t ∈ T, WithPass T (q+1*t) = j) ↔ j = q%2
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact hstep t ht
    · rintro rfl
      exact ⟨1, hone, hstep 1 hone⟩
  rw [he]
  constructor
  · simp only [Set.mem_singleton_iff]
    omega
  · intro j hj
    simp only [Set.mem_singleton_iff]
    omega

theorem pass_reverse_mex {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    (hbound : ∀ t ∈ T, t ≤ M) {x : ℕ} (hx : M < x/a) :
    IsMex (ForwardOptions a T (fun y => WithPass T (y/a)) x) (WithPass T (x/a)) := by
  rw [pass_tail_formula hbound hx]
  exact pass_reverse_options ha hone hodd hbound (by omega)

theorem pass_period_tail {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hbound : ∀ t ∈ T, t ≤ M) {x : ℕ} (hx : M < x/a) :
    WithPass T ((x+a*2)/a) = WithPass T (x/a) := by
  rw [Nat.add_mul_div_left _ _ ha]
  rw [pass_tail_formula hbound (by omega : M < x/a + 2), pass_tail_formula hbound hx]
  omega

theorem pass_backward_mex_tail {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    (hbound : ∀ t ∈ T, t ≤ M) {x : ℕ} (hx : M + 1 < x/a) :
    IsMex (SubOptions a T (fun y => WithPass T (y/a)) x) (WithPass T (x/a)) := by
  classical
  rw [quotient_sub_options ha]
  let q := x/a
  have hq : M + 1 < q := hx
  change IsMex (SubOptions 1 T (WithPass T) q) (WithPass T q)
  rw [pass_tail_formula hbound (by omega : M < q)]
  by_cases he : q%2 = 0
  · rw [he]
    constructor
    · rintro ⟨y, hm, hv⟩
      have hy := parity_neighbor hodd hm
      have hyo : y%2 = 1 := by omega
      have hpos : y ≠ 0 := by omega
      by_cases ht : y ∈ T <;> simp [WithPass, hpos, hyo, ht] at hv
    · intro j hj
      have hj0 : j = 0 := by omega
      subst j
      have hy : M < q-1 := by omega
      exact ⟨q-1, ⟨1, hone, by omega⟩, by rw [pass_tail_formula hbound hy]; omega⟩
  · have hvalue : 1-q%2 = 0 := by omega
    rw [hvalue]
    constructor
    · rintro ⟨y, hm, hv⟩
      obtain ⟨t, ht, hyt⟩ := hm
      have hy := parity_neighbor hodd (show Moves 1 T q y from ⟨t, ht, hyt⟩)
      have hy0 : y%2 = 0 := by omega
      have hle := hbound t ht
      have hpos : y ≠ 0 := by omega
      simp [WithPass, hpos, hy0] at hv
    · omega

/-- At the first heap quotient in the periodic tail, the pass option can be erased
from the backward mex precisely when some reflection of a move is missing. -/
theorem pass_backward_mex_boundary {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hodd : ∀ t ∈ T, t % 2 = 1) (hbound : ∀ t ∈ T, t ≤ M)
    (hM : M ∈ T) {x : ℕ} (hx : x/a = M+1) :
    IsMex (SubOptions a T (fun y => WithPass T (y/a)) x) (WithPass T (x/a)) ↔
      ∃ t ∈ T, M+1-t ∉ T := by
  classical
  rw [quotient_sub_options ha, hx, pass_tail_formula hbound (Nat.lt_succ_self M)]
  have hp := hodd M hM
  have he : (M+1)%2 = 0 := by omega
  rw [he]
  have hvalue {t y : ℕ} (ht : t ∈ T) (hy : y+1*t = M+1) :
      WithPass T y = if y ∈ T then 2 else 0 := by
    have hpos : y ≠ 0 := by have := hbound t ht; omega
    have ht' := hodd t ht
    have hyo : y%2 ≠ 0 := by omega
    simp [WithPass, hpos, hyo]
  constructor
  · intro hm
    obtain ⟨y, ⟨t, ht, hy⟩, hv⟩ := hm.2 0 (by omega)
    have hyt : y = M+1-t := by omega
    have hn : y ∉ T := by
      intro hyT
      simp [hvalue ht hy, hyT] at hv
    exact ⟨t, ht, hyt ▸ hn⟩
  · rintro ⟨t, ht, hn⟩
    constructor
    · rintro ⟨y, ⟨s, hs, hy⟩, hv⟩
      by_cases hyT : y ∈ T <;> simp [hvalue hs hy, hyT] at hv
    · intro j hj
      have hj0 : j = 0 := by omega
      subst j
      have hle := hbound t ht
      have hy : M+1-t + 1*t = M+1 := by omega
      exact ⟨M+1-t, ⟨t, ht, hy⟩, by simp [hvalue ht hy, hn]⟩


theorem pass_forward_last_failure {a : ℕ} (ha : 0 < a) {T : Set ℕ} {M : ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    (hbound : ∀ t ∈ T, t ≤ M) (hM : M ∈ T) {x : ℕ} (hx : x/a = M) :
    ¬ IsMex (ForwardOptions a T (fun y => WithPass T (y/a)) x) (WithPass T (x/a)) := by
  intro h
  have h0 := pass_reverse_options ha hone hodd hbound (by omega : M ≤ x/a)
  have hv := mex_unique h h0
  rw [hx] at hv
  have hp := hodd M hM
  have hn : M ≠ 0 := by omega
  simp [WithPass, hM, hn, hp] at hv

theorem pass_reverse_barrier_scaled {a : ℕ} (ha : 1 < a) {T : Set ℕ} {M : ℕ}
    (hone : 1 ∈ T) (hodd : ∀ t ∈ T, t % 2 = 1)
    (hbound : ∀ t ∈ T, t ≤ M) (hM : M ∈ T) :
    let x := a*M+1
    ¬ IsMex (ForwardOptions a T (fun y => WithPass T (y/a)) x) (WithPass T (x/a)) := by
  have ha' : 0 < a := by omega
  have hx : (a*M+1)/a = M := by
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ ha', Nat.div_eq_of_lt ha]
    simp
  exact pass_forward_last_failure ha' hone hodd hbound hM hx

theorem printed_backward_counterexample :
    ¬ IsMex (SubOptions 1 ({1, 3, 5} : Set ℕ) (WithPass {1, 3, 5}) 6)
      (WithPass {1, 3, 5} 6) := by
  have hb : ∀ t ∈ ({1, 3, 5} : Set ℕ), t ≤ 5 := by
    intro t ht
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ht
    omega
  have ho : ∀ t ∈ ({1, 3, 5} : Set ℕ), t % 2 = 1 := by
    intro t ht
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ht
    omega
  intro h
  have hm : (5 : ℕ) ∈ ({1, 3, 5} : Set ℕ) := by simp
  have h' := (pass_backward_mex_boundary (a:=1) (x:=6) (by decide) ho hb hm (by decide)).mp
    (by simpa only [Nat.div_one] using h)
  obtain ⟨t, ht, hn⟩ := h'
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ht hn
  omega

end OddSubtractionPass
