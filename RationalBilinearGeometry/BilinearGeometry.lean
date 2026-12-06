import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Rat.Defs

namespace BilinearCycle

abbrev Vec := ℚ × ℚ
def Nonzero (x : Vec) := x.1 ≠ 0 ∨ x.2 ≠ 0
def wedge (x y : Vec) := x.1 * y.2 - x.2 * y.1
def scale (k : ℚ) (x : Vec) : Vec := (k*x.1,k*x.2)

structure Transfer where
  a : ℚ
  b : ℚ
  c : ℚ
  d : ℚ

def Transfer.det (M : Transfer) := M.a*M.d-M.b*M.c
def Transfer.act (M : Transfer) (x : Vec) : Vec :=
  (M.a*x.1+M.b*x.2, M.c*x.1+M.d*x.2)
def Transfer.comp (M N : Transfer) : Transfer :=
  ⟨M.a*N.a+M.b*N.c, M.a*N.b+M.b*N.d,
   M.c*N.a+M.d*N.c, M.c*N.b+M.d*N.d⟩
def product : List Transfer → Transfer
  | [] => ⟨1,0,0,1⟩
  | M::ms => (product ms).comp M

/-- Each internal projective vector satisfies the bilinear edge equation.
The empty path identifies its endpoints projectively. -/
def Along : List Transfer → Vec → Vec → Prop
  | [], x, y => wedge x y = 0
  | M::ms, x, y => ∃ z, Nonzero z ∧ wedge (M.act x) z = 0 ∧ Along ms z y

def UnitEdges (ms : List Transfer) := ∀ M ∈ ms, M.det ≠ 0

private theorem act_nonzero {M : Transfer} {x : Vec}
    (hM : M.det ≠ 0) (hx : Nonzero x) : Nonzero (M.act x) := by
  by_contra! h
  have h0 : (M.act x).1 = 0 ∧ (M.act x).2 = 0 := by
    simpa [Nonzero] using h
  rcases h0 with ⟨h1,h2⟩
  dsimp [Transfer.act] at h1 h2
  have e1 : M.det*x.1 = 0 := by
    dsimp [Transfer.det]; linear_combination M.d*h1 - M.b*h2
  have e2 : M.det*x.2 = 0 := by
    dsimp [Transfer.det]; linear_combination M.a*h2 - M.c*h1
  exact hx.elim (fun h => h ((mul_eq_zero.mp e1).resolve_left hM))
    (fun h => h ((mul_eq_zero.mp e2).resolve_left hM))

private theorem wedge_scale {u z : Vec} (hu : Nonzero u) (hz : Nonzero z)
    (h : wedge u z = 0) : ∃ k : ℚ, k ≠ 0 ∧ z = scale k u := by
  dsimp [wedge] at h
  rcases hu with h₁ | h₂
  · have eq : z = scale (z.1/u.1) u := by
      apply Prod.ext <;> (dsimp [scale]; field_simp <;> linarith)
    refine ⟨_, ?_, eq⟩
    intro hk
    rw [hk] at eq
    simp [scale] at eq
    simp [eq, Nonzero] at hz
  · have eq : z = scale (z.2/u.2) u := by
      apply Prod.ext <;> (dsimp [scale]; field_simp <;> linarith)
    refine ⟨_, ?_, eq⟩
    intro hk
    rw [hk] at eq
    simp [scale] at eq
    simp [eq, Nonzero] at hz

private theorem comp_act (M N : Transfer) (x : Vec) :
    (M.comp N).act x = M.act (N.act x) := by
  apply Prod.ext <;> dsimp [Transfer.comp,Transfer.act] <;> ring

private theorem act_scale (M : Transfer) (x : Vec) (k : ℚ) :
    M.act (scale k x) = scale k (M.act x) := by
  apply Prod.ext <;> dsimp [Transfer.act,scale] <;> ring

private theorem wedge_scale_left (k : ℚ) (x y : Vec) :
    wedge (scale k x) y = k * wedge x y := by dsimp [wedge,scale]; ring

theorem along_iff (ms : List Transfer) (hm : UnitEdges ms) (x y : Vec)
    (hx : Nonzero x) :
    Along ms x y ↔ wedge ((product ms).act x) y = 0 := by
  induction ms generalizing x with
  | nil => simp [Along,product,Transfer.act]
  | cons M ms ih =>
    have hM : M.det ≠ 0 := hm M (by simp)
    have hms : UnitEdges ms := fun N h => hm N (by simp [h])
    have ha := act_nonzero hM hx
    simp only [Along,product,comp_act]
    constructor
    · rintro ⟨z,hz,hxz,ht⟩
      obtain ⟨k,hk,rfl⟩ := wedge_scale ha hz hxz
      have ht' := (ih hms _ hz).mp ht
      rw [act_scale,wedge_scale_left] at ht'
      exact (mul_eq_zero.mp ht').resolve_left hk
    · intro h
      exact ⟨M.act x, ha, by simp [wedge,mul_comm], (ih hms _ ha).mpr h⟩

def discr (M : Transfer) := (M.a-M.d)^2+4*M.b*M.c
def equation (M : Transfer) (t : ℚ) := M.c*t^2+(M.d-M.a)*t-M.b

theorem common_cycles_iff {I : Type*} (cycles : I → List Transfer)
    (hm : ∀ i, UnitEdges (cycles i)) :
    (∃ x, Nonzero x ∧ ∀ i, Along (cycles i) x x) ↔
      (∀ i, (product (cycles i)).c = 0) ∨
      (∃ t : ℚ, ∀ i, equation (product (cycles i)) t = 0) := by
  constructor
  · rintro ⟨⟨x,y⟩,hn,h⟩
    by_cases hy : y = 0
    · subst y
      have hx : x ≠ 0 := by simpa [Nonzero] using hn
      left
      intro i
      have e := (along_iff _ (hm i) _ _ hn).mp (h i)
      simp [wedge,Transfer.act,hx] at e
      exact e
    · right
      refine ⟨x/y, fun i => ?_⟩
      have e := (along_iff _ (hm i) _ _ hn).mp (h i)
      dsimp [wedge,Transfer.act] at e
      dsimp [equation]
      field_simp
      linear_combination -e
  · rintro (h | ⟨t,h⟩)
    · have hn : Nonzero ((1,0) : Vec) := by simp [Nonzero]
      exact ⟨(1,0),hn, fun i => (along_iff _ (hm i) _ _ hn).mpr (by simp [wedge,Transfer.act,h i])⟩
    · have hn : Nonzero ((t,1) : Vec) := by simp [Nonzero]
      refine ⟨(t,1),hn,fun i => (along_iff _ (hm i) _ _ hn).mpr ?_⟩
      have e := h i
      dsimp [wedge,Transfer.act,equation] at *
      linear_combination -e

/-- A nonzero lower-left entry excludes the point at infinity. Its two
possible square roots give all candidate common projective points. -/
theorem common_cycles_square_filter {I : Type*} (cycles : I → List Transfer)
    (hm : ∀ i, UnitEdges (cycles i)) (j : I) (hc : (product (cycles j)).c ≠ 0) :
    (∃ x, Nonzero x ∧ ∀ i, Along (cycles i) x x) ↔
      ∃ s : ℚ, s^2 = discr (product (cycles j)) ∧
        ∀ i, equation (product (cycles i))
          (((product (cycles j)).a-(product (cycles j)).d+s)/(2*(product (cycles j)).c)) = 0 := by
  rw [common_cycles_iff cycles hm]
  let M := product (cycles j)
  change M.c ≠ 0 at hc
  constructor
  · rintro (h | ⟨t,h⟩)
    · exact (hc (h j)).elim
    · refine ⟨2*M.c*t+M.d-M.a, ?_, ?_⟩
      · have e : equation M t = 0 := h j
        dsimp [equation] at e
        change _ = discr M
        dsimp [discr]
        linear_combination 4*M.c*e
      · have eq : (M.a-M.d+(2*M.c*t+M.d-M.a))/(2*M.c) = t := by field_simp; ring
        exact fun i => eq.symm ▸ h i
  · rintro ⟨s,_,h⟩
    exact Or.inr ⟨_,h⟩

/-- A closed sequence of nonsingular binary bilinear edges has a rational
projective point precisely when its transfer discriminant is a rational square. -/
theorem cycle_iff_square (ms : List Transfer) (hm : UnitEdges ms) :
    (∃ x, Nonzero x ∧ Along ms x x) ↔ ∃ s : ℚ, s^2 = discr (product ms) := by
  let M := product ms
  have h := common_cycles_iff (I := Unit) (fun _ => ms) (fun _ => hm)
  simp only [forall_const] at h
  rw [h]
  change (M.c = 0 ∨ ∃ t : ℚ, equation M t = 0) ↔ ∃ s : ℚ, s^2 = discr M
  constructor
  · rintro (hc | ⟨t,h⟩)
    · exact ⟨M.a-M.d, by simp [discr,hc]⟩
    · refine ⟨2*M.c*t+M.d-M.a, ?_⟩
      dsimp [equation] at h
      dsimp [discr]
      linear_combination 4*M.c*h
  · rintro ⟨s,h⟩
    by_cases hc : M.c = 0
    · exact Or.inl hc
    · refine Or.inr ⟨(M.a-M.d+s)/(2*M.c),?_⟩
      dsimp [equation,discr] at *
      field_simp
      linear_combination h

/-- A singular affine-bilinear edge with a nonzero mixed coefficient
splits into a disjunction of two unary rational equations. -/
theorem singular_edge_iff (a b c d x y : ℚ) (ha : a ≠ 0) (h : a*d = b*c) :
    a*x*y+b*x+c*y+d = 0 ↔ a*x+c = 0 ∨ a*y+b = 0 := by
  have hf : (a*x+c)*(a*y+b) = a*(a*x*y+b*x+c*y+d) := by
    linear_combination -h
  rw [← mul_eq_zero, hf, mul_eq_zero]
  simp [ha]

/-- Equality literals have one owner and one required value. An edge asks that
at least one of its two literals hold. A Boolean model needs only positive edge
clauses, unary feasibility clauses, and pairwise incompatibility clauses. -/
theorem equality_clauses_iff {V A L E : Type*} (allowed : V → A → Prop)
    (owner : L → V) (value : L → A) (left right : E → L) :
    (∃ x : V → A, (∀ v, allowed v (x v)) ∧ ∀ e,
      x (owner (left e)) = value (left e) ∨ x (owner (right e)) = value (right e)) ↔
    (∀ v, ∃ a, allowed v a) ∧ ∃ s : L → Bool,
      (∀ i, s i = true → allowed (owner i) (value i)) ∧
      (∀ i j, s i = true → s j = true → owner i = owner j → value i = value j) ∧
      (∀ e, s (left e) = true ∨ s (right e) = true) := by
  classical
  constructor
  · rintro ⟨x,hx,he⟩
    refine ⟨fun v => ⟨_,hx v⟩, fun i => decide (x (owner i) = value i), ?_, ?_, ?_⟩
    · simpa using fun i (h : x (owner i) = value i) => h ▸ hx (owner i)
    · simp only [decide_eq_true_eq]
      intro i j hi hj ho
      rw [← hi, ← hj, ho]
    · simpa using he
  · rintro ⟨hdom,s,hallow,hcompat,hedge⟩
    let chosen v := ∃ i, s i = true ∧ owner i = v
    let x (v : V) := if hv : chosen v then value (Classical.choose hv)
      else Classical.choose (hdom v)
    have hi : ∀ i, s i = true → x (owner i) = value i := by
      intro i h
      have hc : chosen (owner i) := ⟨i,h,rfl⟩
      simp only [x,dif_pos hc]
      obtain ⟨hp,ho⟩ := Classical.choose_spec hc
      exact hcompat _ _ hp h ho
    refine ⟨x, ?_, fun e => (hedge e).imp (hi _) (hi _)⟩
    intro v
    by_cases hc : chosen v
    · obtain ⟨hp,ho⟩ := Classical.choose_spec hc
      simp only [x,dif_pos hc]
      exact (congrArg (fun w => allowed w (value (Classical.choose hc))) ho).mp (hallow _ hp)
    · simpa only [x,dif_neg hc] using Classical.choose_spec (hdom v)

end BilinearCycle