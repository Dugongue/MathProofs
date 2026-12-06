import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Data.List.Sort
import Mathlib.Tactic.Ring

namespace IntegerGadgetSynthesis

/-- Finite syntax for integer polynomial constraints. -/
inductive Expr where
  | const : ℤ → Expr
  | var : ℕ → Expr
  | add : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  | neg : Expr → Expr

def Expr.same : Expr → Expr → Bool
  | .const a, .const b => a == b
  | .var a, .var b => a == b
  | .add a b, .add c d => a.same c && b.same d
  | .mul a b, .mul c d => a.same c && b.same d
  | .neg a, .neg b => a.same b
  | _, _ => false

@[simp] theorem Expr.same_iff (a b : Expr) : a.same b = true ↔ a = b := by
  induction a generalizing b <;> cases b <;> simp_all [Expr.same]

def Expr.eval (x : ℕ → ℤ) : Expr → ℤ
  | .const c => c
  | .var i => x i
  | .add a b => a.eval x + b.eval x
  | .mul a b => a.eval x * b.eval x
  | .neg a => -(a.eval x)

def Expr.power (a : Expr) : ℕ → Expr
  | 0 => .const 1
  | n + 1 => .mul (a.power n) a

@[simp] theorem eval_power (x : ℕ → ℤ) (a : Expr) (n : ℕ) :
    (a.power n).eval x = a.eval x ^ n := by
  induction n with
  | zero => simp [Expr.power, Expr.eval]
  | succ n ih => simp [Expr.power, Expr.eval, ih, pow_succ]

abbrev Term := List ℕ × ℤ

def monomial (x : ℕ → ℤ) (m : List ℕ) : ℤ := (m.map x).prod

def termValue (x : ℕ → ℤ) (t : Term) : ℤ := t.2 * monomial x t.1

def value (x : ℕ → ℤ) : List Term → ℤ
  | [] => 0
  | t :: ts => termValue x t + value x ts

@[simp] theorem value_append (x : ℕ → ℤ) (p q : List Term) :
    value x (p ++ q) = value x p + value x q := by
  induction p with
  | nil => simp [value]
  | cons t ts ih => simp [value, ih, add_assoc]

private def mulRow (a : Term) (q : List Term) : List Term :=
  q.map fun b => (a.1 ++ b.1, a.2 * b.2)

private theorem value_mulRow (x : ℕ → ℤ) (a : Term) (q : List Term) :
    value x (mulRow a q) = termValue x a * value x q := by
  induction q with
  | nil => simp [mulRow, value]
  | cons b bs ih =>
    simp only [mulRow, List.map_cons, value] at ih ⊢
    rw [ih, mul_add]
    congr 1
    simp only [termValue, monomial, List.map_append, List.prod_append]
    ac_rfl

private theorem value_mul (x : ℕ → ℤ) (p q : List Term) :
    value x (p.flatMap fun a => mulRow a q) = value x p * value x q := by
  induction p with
  | nil => simp [value]
  | cons a as ih => simp [value, value_mulRow, ih, add_mul]

private theorem value_neg (x : ℕ → ℤ) (p : List Term) :
    value x (p.map fun a => (a.1, -a.2)) = -value x p := by
  induction p with
  | nil => simp [value]
  | cons a as ih => simp [value, termValue, ih, add_comm]

def Expr.expand : Expr → List Term
  | .const c => [([], c)]
  | .var i => [([i], 1)]
  | .add a b => a.expand ++ b.expand
  | .mul a b => a.expand.flatMap fun t => mulRow t b.expand
  | .neg a => a.expand.map fun t => (t.1, -t.2)

theorem expand_eval (x : ℕ → ℤ) (a : Expr) : value x a.expand = a.eval x := by
  induction a with
  | const c => simp [Expr.expand, Expr.eval, termValue, monomial, value]
  | var i => simp [Expr.expand, Expr.eval, termValue, monomial, value]
  | add a b ha hb => simp [Expr.expand, Expr.eval, ha, hb]
  | mul a b ha hb => simp [Expr.expand, Expr.eval, value_mul, ha, hb]
  | neg a ha => simp [Expr.expand, Expr.eval, value_neg, ha]

def collect (t : Term) : List Term → List Term
  | [] => [t]
  | a :: as =>
    if t.1 == a.1 then (a.1, t.2 + a.2) :: as else a :: collect t as

private theorem value_collect (x : ℕ → ℤ) (t : Term) (p : List Term) :
    value x (collect t p) = termValue x t + value x p := by
  induction p with
  | nil => rfl
  | cons a as ih =>
    by_cases h : t.1 = a.1
    · simp [collect, h, value, termValue, add_mul, add_assoc]
    · simp [collect, h, value, ih]
      ac_rfl

private def orderInsert (a : ℕ) : List ℕ → List ℕ
  | [] => [a]
  | b :: bs => if a ≤ b then a :: b :: bs else b :: orderInsert a bs

private theorem orderInsert_perm (a : ℕ) (m : List ℕ) :
    (orderInsert a m).Perm (a :: m) := by
  induction m with
  | nil => rfl
  | cons b bs ih =>
    unfold orderInsert
    split
    · rfl
    · exact (ih.cons b).trans (.swap a b bs)

private def order : List ℕ → List ℕ
  | [] => []
  | a :: as => orderInsert a (order as)

private theorem order_perm (m : List ℕ) : (order m).Perm m := by
  induction m with
  | nil => rfl
  | cons a as ih => exact (orderInsert_perm a (order as)).trans (ih.cons a)

def normalize : List Term → List Term
  | [] => []
  | a :: as => collect (order a.1, a.2) (normalize as)

private theorem value_normalize (x : ℕ → ℤ) (p : List Term) :
    value x (normalize p) = value x p := by
  induction p with
  | nil => rfl
  | cons a as ih =>
    rw [normalize, value_collect, ih]
    have hp := order_perm a.1
    have hm : monomial x (order a.1) = monomial x a.1 :=
      (hp.map x).prod_eq
    simp [value, termValue, hm]

def checkZero (a : Expr) : Bool :=
  (normalize a.expand).all fun t => decide (t.2 = 0)

private theorem value_zero (x : ℕ → ℤ) (p : List Term)
    (h : p.all (fun t => decide (t.2 = 0)) = true) : value x p = 0 := by
  induction p with
  | nil => rfl
  | cons t ts ih =>
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    simp [value, termValue, h.1, ih h.2]

theorem checkZero_sound {a : Expr} (h : checkZero a = true) (x : ℕ → ℤ) :
    a.eval x = 0 := by
  simpa only [value_normalize, expand_eval] using value_zero x _ h

abbrev System := List Expr

def Holds (s : System) (x : ℕ → ℤ) : Prop :=
  ∀ f ∈ s, f.eval x = 0

/-- A scaled power of a target row is expressed as a sum of polynomial multiples
of source rows. All certificates are checked over the integers. -/
structure Cert where
  scale : ℤ
  power : ℕ
  terms : List (Expr × Expr)

def combination : List (Expr × Expr) → Expr
  | [] => .const 0
  | (f,g) :: ts => .add (.mul f g) (combination ts)

def Cert.check (src : System) (f : Expr) (c : Cert) : Bool :=
  decide (c.scale ≠ 0) && decide (c.power ≠ 0) &&
  c.terms.all (fun t => src.any (fun g => g.same t.2)) &&
  checkZero (.add (.mul (.const c.scale) (f.power c.power)) (.neg (combination c.terms)))

private theorem combination_eval {src : System} {x : ℕ → ℤ} (hs : Holds src x)
    (ts : List (Expr × Expr)) (h : ts.all (fun t => src.any (fun g => g.same t.2)) = true) :
    (combination ts).eval x = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [List.all_cons, Bool.and_eq_true, List.any_eq_true, Expr.same_iff] at h
    rcases t with ⟨f,g⟩
    obtain ⟨g', hg', he⟩ := h.1
    have hg : g ∈ src := by simpa [he] using hg'
    simp [combination, Expr.eval, hs g hg, ih h.2]

theorem Cert.sound {src : System} {f : Expr} {c : Cert}
    (h : c.check src f = true) {x : ℕ → ℤ} (hs : Holds src x) : f.eval x = 0 := by
  simp only [Cert.check, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hn, hk⟩, hm⟩, hp⟩ := h
  have hv := checkZero_sound hp x
  simp only [Expr.eval, eval_power, combination_eval hs _ hm, neg_zero, add_zero] at hv
  have hz := (mul_eq_zero.mp hv).resolve_left hn
  by_contra he
  exact (pow_ne_zero c.power he) hz

def checkImp (src : System) : System → List Cert → Bool
  | [], [] => true
  | f :: fs, c :: cs => c.check src f && checkImp src fs cs
  | _, _ => false

theorem checkImp_sound {src dst : System} {cs : List Cert} (h : checkImp src dst cs = true)
    {x : ℕ → ℤ} (hs : Holds src x) : Holds dst x := by
  induction dst generalizing cs with
  | nil => simp [Holds]
  | cons f fs ih =>
    cases cs with
    | nil => simp [checkImp] at h
    | cons c cs =>
      simp only [checkImp, Bool.and_eq_true] at h
      intro g hg
      rcases List.mem_cons.mp hg with rfl | hg
      · exact Cert.sound h.1 hs
      · exact ih h.2 g hg

structure Candidate where
  equations : System
  forward : List Cert
  backward : List Cert

def Candidate.accept (src : System) (c : Candidate) : Bool :=
  checkImp src c.equations c.forward && checkImp c.equations src c.backward

theorem Candidate.sound {src : System} {c : Candidate} (hc : c.accept src = true)
    (x : ℕ → ℤ) : Holds c.equations x ↔ Holds src x := by
  simp only [Candidate.accept, Bool.and_eq_true] at hc
  exact ⟨checkImp_sound hc.2, checkImp_sound hc.1⟩

/-- Select a shortest certified presentation among the proposals and the source. -/
def optimize (src : System) : List Candidate → System
  | [] => src
  | c :: cs =>
    let best := optimize src cs
    if c.accept src && decide (c.equations.length < best.length) then c.equations else best

theorem optimize_spec (src : System) (cs : List Candidate) :
    (∀ x, Holds (optimize src cs) x ↔ Holds src x) ∧
    (optimize src cs).length ≤ src.length ∧
    ∀ c ∈ cs, c.accept src = true → (optimize src cs).length ≤ c.equations.length := by
  induction cs with
  | nil => simp [optimize]
  | cons c cs ih =>
    obtain ⟨hs, hl, hm⟩ := ih
    dsimp [optimize]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      refine ⟨Candidate.sound hc.1, hc.2.le.trans hl, ?_⟩
      intro d hd hda
      rcases List.mem_cons.mp hd with rfl | hd
      · exact le_rfl
      · exact hc.2.le.trans (hm d hd hda)
    · rename_i hc
      refine ⟨hs, hl, ?_⟩
      intro d hd hda
      rcases List.mem_cons.mp hd with rfl | hd
      · apply le_of_not_gt
        intro hlt
        apply hc
        simp [hda, hlt]
      · exact hm d hd hda

/-- A unit anchor and one proportionality equation per column imply every
two-column minor. This works without adding equations for the minors. -/
theorem unit_anchor_minor {a b xi xj yi yj : ℤ}
    (hab : a * b = 1) (hi : xi * b = a * yi) (hj : xj * b = a * yj) :
    xi * yj - xj * yi = 0 := by
  have hb : b ≠ 0 := by
    intro h
    simp [h] at hab
  have he : b * (xi * yj - xj * yi) =
      yj * (xi * b - a * yi) - yi * (xj * b - a * yj) := by ring
  rw [hi, hj, sub_self, sub_self, mul_zero, mul_zero, sub_self] at he
  exact (mul_eq_zero.mp he).resolve_left hb

namespace FourColumns

def sub (f g : Expr) : Expr := .add f (.neg g)
def a : Expr := .var 0
def b : Expr := .var 1
def left (i : ℕ) : Expr := .var (2 + i)
def right (i : ℕ) : Expr := .var (6 + i)
def anchor : Expr := sub (.mul a b) (.const 1)
def ratio (i : ℕ) : Expr := sub (.mul (left i) b) (.mul a (right i))
def minor (i j : ℕ) : Expr := sub (.mul (left i) (right j)) (.mul (left j) (right i))

def kept : System := [anchor, ratio 0, ratio 1, ratio 2, ratio 3]
def pairs : List (ℕ × ℕ) := [(0,1), (0,2), (0,3), (1,2), (1,3), (2,3)]
def full : System := kept ++ pairs.map fun (i,j) => minor i j

def sameRow (f : Expr) : Cert := ⟨1, 1, [(.const 1, f)]⟩

/-- For f = minor i j, the identity is
f = a * (right j * ratio i - right i * ratio j) - f * anchor. -/
def minorCert (i j : ℕ) : Cert :=
  ⟨1, 1, [(.mul a (right j), ratio i), (.neg (.mul a (right i)), ratio j),
    (.neg (minor i j), anchor)]⟩

def candidate : Candidate :=
  ⟨kept, kept.map sameRow, kept.map sameRow ++ pairs.map (fun (i,j) => minorCert i j)⟩

theorem reflection_accepts : candidate.accept full = true := by decide +kernel

theorem optimize_four_columns :
    (optimize full [candidate]).length = 5 ∧ full.length = 11 ∧
    ∀ x, Holds (optimize full [candidate]) x ↔ Holds full x := by
  refine ⟨?_, rfl, (optimize_spec full [candidate]).1⟩
  change (if candidate.accept full && decide (5 < 11) then kept else full).length = 5
  rw [reflection_accepts]
  rfl

/-- The dropped row is not a function of the evaluated retained residuals.
The multipliers in the certificate must have access to more than those residuals. -/
theorem minor_not_residual_function :
    ¬ ∃ F : List ℤ → ℤ, ∀ x : ℕ → ℤ, (minor 0 1).eval x = F (kept.map (Expr.eval x)) := by
  rintro ⟨F, hF⟩
  let x : ℕ → ℤ := fun i => if i = 2 ∨ i = 7 then 1 else 0
  let y : ℕ → ℤ := fun i => if i = 2 then 1 else 0
  have hsame : kept.map (Expr.eval x) = kept.map (Expr.eval y) := by decide
  have hdiff : (minor 0 1).eval x ≠ (minor 0 1).eval y := by decide
  rw [hF, hF, hsame] at hdiff
  exact hdiff rfl

end FourColumns

end IntegerGadgetSynthesis
