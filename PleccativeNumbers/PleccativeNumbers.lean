import Mathlib.Algebra.GroupWithZero.WithZero
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Tauto

/-!
# Three-ray pleccative arithmetic

Snowval's three-ray diagram motivates the carrier. Distances from zero are
positive real numbers. On one ray we add lengths. On different rays we cancel
the shorter length against the longer, with an exact tie giving zero.

The product `realProduct` extends ordinary real multiplication. If `p` is
the length-one pleccative point, then (-1) times p and p times p both equal p.
The comparison product `*` cycles signs, so the length-one negative point has
order three. With this product the model is the three-sign real instance of
multisign algebra, described by Sebastián Aliaga-Rojas, Pamela Landero-Sepúlveda
and Mario Inostroza-Ponta (arXiv:2512.05421).

References:
* https://x.com/kittenfacerb/status/2127567883794628648
* https://arxiv.org/abs/2512.05421

Subtraction is the inverse relation of addition. Theorems below describe
exactly when two parenthesizations agree and how to solve additive equations.
-/

namespace Pleccative

abbrev Ray := ZMod 3
abbrev Magnitude := {r : ℝ // 0 < r}
abbrev Number := WithZero (Multiplicative Ray × Magnitude)

abbrev positive : Ray := 0
abbrev negative : Ray := 1
abbrev pleccative : Ray := 2

def point (s : Ray) (a : Magnitude) : Number := some (Multiplicative.ofAdd s, a)

@[simp] theorem point_ne_zero (s : Ray) (a : Magnitude) : point s a ≠ 0 :=
  Option.some_ne_none _

@[simp] theorem zero_ne_point (s : Ray) (a : Magnitude) : (0 : Number) ≠ point s a :=
  (point_ne_zero s a).symm

@[simp] theorem point_inj {s t : Ray} {a b : Magnitude} :
    point s a = point t b ↔ s = t ∧ a = b := by
  change some (s, a) = some (t, b) ↔ _
  simp

@[elab_as_elim] theorem cases_number {P : Number → Prop}
    (hz : P 0) (hp : ∀ s a, P (point s a)) (x : Number) : P x := by
  rcases x with _ | ⟨s, a⟩
  · exact hz
  · exact hp s.toAdd a

noncomputable def addPoints (s : Ray) (a : Magnitude) (t : Ray) (b : Magnitude) : Number :=
  if s = t then point s (a + b)
  else if h : a.val < b.val then point t ⟨b.val - a.val, sub_pos.mpr h⟩
  else if h : b.val < a.val then point s ⟨a.val - b.val, sub_pos.mpr h⟩
  else 0

noncomputable def plus : Number → Number → Number
  | none, y => y
  | some x, none => some x
  | some (s, a), some (t, b) => addPoints s.toAdd a t.toAdd b

noncomputable instance : Add Number := ⟨plus⟩

@[simp] theorem zero_plus (x : Number) : 0 + x = x := rfl

@[simp] theorem plus_zero (x : Number) : x + 0 = x := by cases x <;> rfl

theorem point_add (s t : Ray) (a b : Magnitude) :
    point s a + point t b = addPoints s a t b := rfl

@[simp] theorem point_mul (s t : Ray) (a b : Magnitude) :
    point s a * point t b = point (s + t) (a * b) := rfl

theorem multiplication_laws (x y z : Number) :
    (x * y) * z = x * (y * z) ∧ x * y = y * x ∧ 1 * x = x ∧
    0 * x = 0 ∧ (x ≠ 0 → x * x⁻¹ = 1) :=
  ⟨mul_assoc .., mul_comm .., one_mul _, zero_mul _, mul_inv_cancel₀⟩

theorem point_div (s t : Ray) (a b : Magnitude) :
    point s a / point t b = point (s - t) (a / b) := rfl

@[simp] theorem same_ray (s : Ray) (a b : Magnitude) :
    point s a + point s b = point s (a + b) := by simp [point_add, addPoints]

theorem plus_comm (x y : Number) : x + y = y + x := by
  induction x using cases_number <;> induction y using cases_number <;> try simp
  rename_i s a t b
  by_cases h : s = t
  · subst t
    simp [add_comm]
  · rcases lt_trichotomy a.val b.val with hab | hab | hab
    · simp [point_add, addPoints, h, Ne.symm h, hab, not_lt_of_gt hab]
    · simp [point_add, addPoints, h, Ne.symm h, hab]
    · simp [point_add, addPoints, h, Ne.symm h, hab, not_lt_of_gt hab]

theorem point_add_eq_zero_iff (s t : Ray) (a b : Magnitude) :
    point s a + point t b = 0 ↔ s ≠ t ∧ a = b := by
  by_cases h : s = t
  · subst t
    simp
  · rcases lt_trichotomy a.val b.val with hab | hab | hab
    · simp [point_add, addPoints, h, hab, ne_of_lt (show a < b from hab)]
    · have e : a = b := Subtype.ext hab
      subst b
      simp [point_add, addPoints, h]
    · simp [point_add, addPoints, h, hab, not_lt_of_gt hab, ne_of_gt (show b < a from hab)]

private theorem other_labels (s t : Ray) : t ≠ s ↔ t = s + 1 ∨ t = s + 2 := by
  revert s t
  decide

theorem additive_inverses (s : Ray) (a : Magnitude) (y : Number) :
    point s a + y = 0 ↔ y = point (s + 1) a ∨ y = point (s + 2) a := by
  induction y using cases_number with
  | hz => simp
  | hp t b =>
    rw [point_add_eq_zero_iff]
    simp only [point_inj]
    rw [ne_comm, other_labels, eq_comm (a := a) (b := b)]
    tauto

theorem two_distinct_inverses (s : Ray) (a : Magnitude) :
    point (s + 1) a ≠ point (s + 2) a := by
  simp [show (1 : Ray) ≠ 2 by decide]

/-- Relabel the rays and multiply all lengths by the same positive real. -/
noncomputable def rescale (f : Ray → Ray) (c : Magnitude) : Number → Number
  | none => 0
  | some (s, a) => point (f s.toAdd) (c * a)

@[simp] theorem rescale_zero (f : Ray → Ray) (c : Magnitude) : rescale f c 0 = 0 := rfl

@[simp] theorem rescale_point (f : Ray → Ray) (c : Magnitude) (s : Ray) (a : Magnitude) :
    rescale f c (point s a) = point (f s) (c * a) := rfl

theorem rescale_add (f : Ray → Ray) (hf : Function.Injective f) (c : Magnitude) (x y : Number) :
    rescale f c (x + y) = rescale f c x + rescale f c y := by
  induction x using cases_number with
  | hz => simp
  | hp s a =>
    induction y using cases_number with
    | hz => simp
    | hp t b =>
      by_cases h : s = t
      · subst t
        simp [mul_add]
      · rcases lt_trichotomy a.val b.val with hab | hab | hab
        · simp [point_add, addPoints, hf.eq_iff, h, hab, mul_lt_mul_iff_right₀ c.property,
            mul_sub, Subtype.ext_iff]
        · have e : a = b := Subtype.ext hab
          subst b
          simp [point_add, addPoints, hf.eq_iff, h]
        · simp [point_add, addPoints, hf.eq_iff, h, hab, not_lt_of_gt hab,
            mul_lt_mul_iff_right₀ c.property, mul_sub, Subtype.ext_iff]

theorem left_distrib (x y z : Number) : x * (y + z) = x * y + x * z := by
  induction x using cases_number with
  | hz => simp
  | hp s a =>
    have eqn (w : Number) : point s a * w = rescale (s + ·) a w := by
      induction w using cases_number <;> simp
    simpa only [← eqn] using rescale_add (s + ·) (fun _ _ h => add_left_cancel h) a y z

theorem right_distrib (x y z : Number) : (x + y) * z = x * z + y * z := by
  rw [mul_comm (x + y) z, left_distrib, mul_comm z x, mul_comm z y]

/-- All possible differences `v - x`, including each possible additive inverse. -/
def differences (v x : Number) : Set Number := {y | x + y = v}

/-- An explicit test for every nonzero solution of a nonzero-target additive equation. -/
theorem point_sum_iff (s t u : Ray) (a b c : Magnitude) :
    point s a + point t b = point u c ↔
      (s = t ∧ s = u ∧ a.val + b.val = c.val) ∨
      (s ≠ t ∧ ((s = u ∧ a.val = b.val + c.val) ∨
                (t = u ∧ b.val = a.val + c.val))) := by
  have ha := a.property
  have hb := b.property
  have hc := c.property
  by_cases h : s = t
  · subst t
    simp [Subtype.ext_iff]
  · rcases lt_trichotomy a.val b.val with hab | hab | hab
    · simp [point_add, addPoints, h, hab, Subtype.ext_iff]
      grind
    · simp [point_add, addPoints, h, hab]
      grind
    · simp [point_add, addPoints, h, hab, not_lt_of_gt hab, Subtype.ext_iff]
      grind

/-- Every subtraction problem has a solution. -/
theorem differences_nonempty (v x : Number) : (differences v x).Nonempty := by
  change ∃ y, x + y = v
  induction x using cases_number with
  | hz => exact ⟨v, zero_plus v⟩
  | hp s a =>
    induction v using cases_number with
    | hz => exact ⟨_, (additive_inverses s a _).2 (Or.inl rfl)⟩
    | hp t b =>
      by_cases h : s = t
      · subst t
        rcases lt_trichotomy a.val b.val with hab | hab | hab
        · refine ⟨point s ⟨b.val - a.val, sub_pos.mpr hab⟩, ?_⟩
          simp [Subtype.ext_iff]
        · exact ⟨0, by simp [Subtype.ext hab]⟩
        · refine ⟨point (s + 1) ⟨a.val - b.val, sub_pos.mpr hab⟩, ?_⟩
          apply (point_sum_iff ..).2
          exact Or.inr ⟨by simp, Or.inl ⟨rfl, by dsimp; abel⟩⟩
      · refine ⟨point t (a + b), (point_sum_iff ..).2 ?_⟩
        exact Or.inr ⟨h, Or.inr ⟨rfl, rfl⟩⟩

/-- The three possible choices of which pair to combine first. -/
def totals (x y z : Number) : Set Number :=
  {w | w = (x + y) + z ∨ w = (y + z) + x ∨ w = (z + x) + y}

theorem equal_length_totals (a : Magnitude) :
    totals (point positive a) (point negative a) (point pleccative a) =
      {point positive a, point negative a, point pleccative a} := by
  have cancel (s t : Ray) (h : s ≠ t) : point s a + point t a = 0 :=
    (point_add_eq_zero_iff ..).2 ⟨h, rfl⟩
  ext w
  simp only [totals, Set.mem_ofPred_eq, cancel positive negative (by decide),
    cancel negative pleccative (by decide), cancel pleccative positive (by decide),
    zero_plus, Set.mem_insert_iff, Set.mem_singleton_iff]
  tauto

set_option maxHeartbeats 12000000 in
/-- Exactly when parentheses can be moved in a sum of three nonzero points. -/
theorem associativity_iff (s t u : Ray) (a b c : Magnitude) :
    (point s a + point t b) + point u c = point s a + (point t b + point u c) ↔
      s = t ∨ t = u ∨ s = u ∨ a.val + c.val ≤ b.val := by
  have ha := a.property
  have hb := b.property
  have hc := c.property
  by_cases hst : s = t <;> by_cases htu : t = u <;> by_cases hsu : s = u <;>
    try subst_vars
  all_goals try contradiction
  all_goals
    repeat' first
      | simp_all only [point_add, addPoints, zero_plus, plus_zero, point_inj, point_ne_zero, zero_ne_point,
          Positive.coe_add, Subtype.ext_iff, ↓reduceIte, not_false_eq_true,
          eq_self, true_and, false_and, true_or, or_true, false_or,
          iff_true, true_iff]
      | split
    all_goals grind

/-- No injective addition-preserving map to any associative additive system exists. -/
theorem no_add_embedding {A : Type*} [AddSemigroup A] (f : Number → A)
    (preserves : ∀ x y, f (x + y) = f x + f y) : ¬ Function.Injective f := by
  intro inj
  have assoc (x y z : Number) : (x + y) + z = x + (y + z) := by
    apply inj
    simp only [preserves, add_assoc]
  have h := (associativity_iff positive negative pleccative 1 1 1).mp (assoc ..)
  norm_num [positive, negative, pleccative, show (0 : Ray) ≠ 1 by decide,
    show (1 : Ray) ≠ 2 by decide, show (0 : Ray) ≠ 2 by decide] at h

/-- The product of ray labels that extends ordinary multiplication of real signs. -/
def realSign (s t : Ray) : Ray :=
  if s = pleccative ∨ t = pleccative then pleccative
  else if s = t then positive else negative

private theorem ray_cases (s : Ray) : s = positive ∨ s = negative ∨ s = pleccative := by
  revert s
  decide

/-- The ordinary sign table determines its entire commutative monoid extension on three rays. -/
theorem realSign_unique (m : Ray → Ray → Ray)
    (unit : ∀ s, m positive s = s)
    (comm : ∀ s t, m s t = m t s)
    (assoc : ∀ s t u, m (m s t) u = m s (m t u))
    (square : m negative negative = positive) : m = realSign := by
  have invol (r : Ray) : m negative (m negative r) = r := by
    rw [← assoc, square, unit]
  have fixed : m negative pleccative = pleccative := by
    rcases ray_cases (m negative pleccative) with h | h | h
    · have e := invol pleccative
      rw [h, comm negative positive, unit] at e
      exact False.elim ((by decide : negative ≠ pleccative) e)
    · have e := invol pleccative
      rw [h, square] at e
      exact False.elim ((by decide : positive ≠ pleccative) e)
    · exact h
  have squareP : m pleccative pleccative = pleccative := by
    have e : m negative (m pleccative pleccative) = m pleccative pleccative := by
      rw [← assoc, fixed]
    rcases ray_cases (m pleccative pleccative) with h | h | h
    · rw [h, comm negative positive, unit] at e
      exact False.elim ((by decide : negative ≠ positive) e)
    · rw [h, square] at e
      exact False.elim ((by decide : positive ≠ negative) e)
    · exact h
  have unitR (r : Ray) := (comm r positive).trans (unit r)
  have fixedR := (comm pleccative negative).trans fixed
  funext s t
  rcases ray_cases s with rfl | rfl | rfl <;> rcases ray_cases t with rfl | rfl | rfl <;>
    simp only [unit, unitR, square, fixed, fixedR, squareP] <;> decide

/-- Real-compatible multiplication. The separate cyclic product is denoted by `*`. -/
noncomputable def realProduct : Number → Number → Number
  | some (s, a), some (t, b) => point (realSign s.toAdd t.toAdd) (a * b)
  | _, _ => 0

@[simp] theorem realProduct_point (s t : Ray) (a b : Magnitude) :
    realProduct (point s a) (point t b) = point (realSign s t) (a * b) := rfl

@[simp] theorem realProduct_zero_left (x : Number) : realProduct 0 x = 0 := by cases x <;> rfl
@[simp] theorem realProduct_zero_right (x : Number) : realProduct x 0 = 0 := by
  induction x using cases_number <;> rfl

private theorem sign_comm (s t : Ray) : realSign s t = realSign t s := by revert s t; decide
private theorem sign_assoc (s t u : Ray) :
    realSign (realSign s t) u = realSign s (realSign t u) := by revert s t u; decide
private theorem sign_unit (t : Ray) : realSign positive t = t := by revert t; decide

theorem realProduct_comm (x y : Number) : realProduct x y = realProduct y x := by
  induction x using cases_number <;> induction y using cases_number <;> simp [sign_comm, mul_comm]

theorem realProduct_assoc (x y z : Number) :
    realProduct (realProduct x y) z = realProduct x (realProduct y z) := by
  induction x using cases_number <;> induction y using cases_number <;>
    induction z using cases_number <;> simp [sign_assoc, mul_assoc]

theorem realProduct_one (x : Number) : realProduct (point positive 1) x = x := by
  induction x using cases_number <;> simp [sign_unit]

/-- All quotients, defined also when the denominator is zero. -/
def quotients (v x : Number) : Set Number := {y | realProduct x y = v}

theorem quotient_point_iff (s t u : Ray) (a b c : Magnitude) :
    point t b ∈ quotients (point u c) (point s a) ↔ realSign s t = u ∧ b = c / a := by
  change realProduct _ _ = _ ↔ _
  simp only [realProduct_point, point_inj]
  rw [eq_div_iff_mul_eq'']

@[simp] theorem quotient_zero_denominator (v y : Number) :
    y ∈ quotients v 0 ↔ v = 0 := by
  change realProduct 0 y = v ↔ v = 0
  rw [realProduct_zero_left, eq_comm]

/-- Dividing a nonzero value by a pleccative point gives either three answers or none. -/
theorem quotient_by_pleccative (u : Ray) (c a : Magnitude) (y : Number) :
    y ∈ quotients (point u c) (point pleccative a) ↔
      u = pleccative ∧ ∃ t, y = point t (c / a) := by
  induction y using cases_number with
  | hz =>
    change realProduct _ 0 = _ ↔ _
    simp
  | hp t b =>
    rw [quotient_point_iff]
    simp [realSign, eq_comm (a := u) (b := pleccative)]

/-- Real numbers occupy the first two rays, with zero at their common origin. -/
noncomputable def ofReal (r : ℝ) : Number :=
  if hp : 0 < r then point positive ⟨r, hp⟩
  else if hn : r < 0 then point negative ⟨-r, neg_pos.mpr hn⟩ else 0

noncomputable def realCoordinate : Number → ℝ
  | none => 0
  | some (s, a) => if s.toAdd = negative then -a.val else a.val

@[simp] theorem realCoordinate_ofReal (r : ℝ) : realCoordinate (ofReal r) = r := by
  rcases lt_trichotomy r 0 with h | rfl | h
  · simp [ofReal, realCoordinate, point, h, not_lt_of_gt h]
  · simp [ofReal, realCoordinate, show (0 : Number) = none by rfl]
  · simp [ofReal, realCoordinate, point, h, show positive ≠ negative by decide]

theorem ofReal_injective : Function.Injective ofReal :=
  Function.LeftInverse.injective realCoordinate_ofReal

theorem ofReal_add (r q : ℝ) : ofReal (r + q) = ofReal r + ofReal q := by
  have hp : positive ≠ negative := by decide
  simp only [ofReal]
  split_ifs <;> simp_all [point_add, addPoints, Subtype.ext_iff] <;>
    (try split_ifs) <;> (try simp_all [Subtype.ext_iff]) <;> grind

theorem ofReal_mul (r q : ℝ) : ofReal (r * q) = realProduct (ofReal r) (ofReal q) := by
  have hpp : realSign positive positive = positive := by decide
  have hpn : realSign positive negative = negative := by decide
  have hnp : realSign negative positive = negative := by decide
  have hnn : realSign negative negative = positive := by decide
  rcases lt_trichotomy r 0 with hr | rfl | hr <;> rcases lt_trichotomy q 0 with hq | rfl | hq <;>
    simp_all [ofReal, not_lt_of_gt, mul_pos_iff, mul_neg_iff, Subtype.ext_iff]

theorem pleccative_outside_real_image (a : Magnitude) (r : ℝ) :
    point pleccative a ≠ ofReal r := by
  simp only [ofReal]
  split_ifs <;> simp [show pleccative ≠ positive by decide, show pleccative ≠ negative by decide]

/-- Distributivity holds precisely for the two ordinary rays and zero. -/
theorem realProduct_distributes_iff (x : Number) :
    (∀ y z, realProduct x (y + z) = realProduct x y + realProduct x z) ↔
      ∀ a, x ≠ point pleccative a := by
  induction x using cases_number with
  | hz => simp
  | hp s c =>
    have eqn (w : Number) : realProduct (point s c) w = rescale (realSign s) c w := by
      induction w using cases_number <;> simp
    constructor
    · intro law a he
      obtain ⟨rfl, rfl⟩ := point_inj.mp he
      have eq := law (point positive 1) (point negative 1)
      have hc := (point_add_eq_zero_iff positive negative 1 1).2 ⟨by decide, rfl⟩
      rw [hc, realProduct_zero_right, realProduct_point, realProduct_point] at eq
      have hp : realSign pleccative positive = pleccative := by decide
      have hn : realSign pleccative negative = pleccative := by decide
      rw [hp, hn, same_ray] at eq
      exact point_ne_zero _ _ eq.symm
    · intro h y z
      have hs : s ≠ pleccative := by rintro rfl; exact h c rfl
      have perm : ∀ r : Ray, r ≠ pleccative → ∀ i j, realSign r i = realSign r j → i = j := by
        decide
      simpa only [eqn] using rescale_add (realSign s) (fun _ _ h' => perm s hs _ _ h') c y z

end Pleccative
