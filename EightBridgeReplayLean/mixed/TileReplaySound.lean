import Mathlib.Data.List.Basic
import Lean.Elab.Tactic.Omega

namespace CoreTileLean

abbrev Vertex := BitVec 8

/-- Toggle coordinate i in the integer-mask coding of the cube. -/
def flip (x : Vertex) (i : Fin 8) : Vertex :=
  x ^^^ ((1 : Vertex) <<< i.val)

/-- The low bit is the sign. The remaining bits identify an atom. -/
abbrev Lit := Nat

def pos (a : Nat) : Lit := 2*a + 1
def neg (a : Nat) : Lit := 2*a

def compl (p : Nat) : Nat := if p % 2 = 0 then p + 1 else p - 1

def TrueLit (assignment : Nat → Bool) (p : Nat) : Prop :=
  assignment (p / 2) = (p % 2 == 1)

def TrueClause (assignment : Nat → Bool) (c : List Lit) : Prop :=
  ∃ p ∈ c, TrueLit assignment p

theorem trueLit_compl_false {assignment : Nat → Bool} {p : Nat}
    (a : TrueLit assignment p) (b : TrueLit assignment (compl p)) : False := by
  unfold TrueLit compl at *
  split at b
  · rename_i hp
    have hdiv : (p + 1) / 2 = p / 2 := by omega
    have hmod : (p + 1) % 2 = 1 := by omega
    simp [hp] at a
    simp [hdiv,hmod,a] at b
  · rename_i hp
    have hdiv : (p - 1) / 2 = p / 2 := by omega
    have hmod : (p - 1) % 2 = 0 := by omega
    have hp' : p % 2 = 1 := by omega
    simp [hp'] at a
    simp [hdiv,hmod,a] at b

structure Step where
  rule : Nat
  goal : Option Lit
  supports : List Lit
  deriving Inhabited

/-- The supports of a step are true literals established by previous steps. -/
def stepValid (get : Nat → Option (List Lit)) (previous : List Lit) (s : Step) : Bool :=
  s.supports.all previous.contains &&
    match get s.rule with
    | none => false
    | some c => c.all (fun p => s.goal == some p || s.supports.contains (compl p))

def replay (get : Nat → Option (List Lit)) (previous : List Lit) (steps : List Step) : Bool :=
  match steps with
  | [] => false
  | s :: rest => stepValid get previous s &&
    match s.goal with
    | none => true
    | some p => replay get (p :: previous) rest

theorem step_sound {get : Nat → Option (List Lit)} {assignment : Nat → Bool}
    (sound : ∀ {i c}, get i = some c → TrueClause assignment c)
    {previous : List Lit} (hprevious : ∀ p ∈ previous, TrueLit assignment p)
    {s : Step} (h : stepValid get previous s = true) :
    ∃ p, s.goal = some p ∧ TrueLit assignment p := by
  unfold stepValid at h
  obtain ⟨support, check⟩ := Bool.and_eq_true_iff.mp h
  cases r : get s.rule with
  | none => simp [r] at check
  | some c =>
    rw [r] at check
    obtain ⟨p, hp, ht⟩ := sound r
    have hc := List.all_eq_true.mp check p hp
    rcases Bool.or_eq_true_iff.mp hc with hg | hneg
    · exact ⟨p,beq_iff_eq.mp hg,ht⟩
    · have hmem := List.contains_iff_mem.mp hneg
      have ht' := hprevious _ (List.contains_iff_mem.mp (List.all_eq_true.mp support _ hmem))
      exact (trueLit_compl_false ht ht').elim

theorem replay_sound {get : Nat → Option (List Lit)} {assignment : Nat → Bool}
    (sound : ∀ {i c}, get i = some c → TrueClause assignment c)
    {previous : List Lit} (hprevious : ∀ p ∈ previous, TrueLit assignment p)
    {steps : List Step} (h : replay get previous steps = true) : False := by
  induction steps generalizing previous with
  | nil => simp [replay] at h
  | cons s rest ih =>
    unfold replay at h
    obtain ⟨current,remaining⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨p,goal,truth⟩ := step_sound sound hprevious current
    rw [goal] at remaining
    exact ih (by simpa using And.intro truth hprevious) remaining

/-- Atoms 1 through 256 express membership. Atoms 257 through 512 express
membership in the outer boundary. -/
def cAtom (x : Vertex) : Nat := x.toNat + 1
def hAtom (x : Vertex) : Nat := x.toNat + 257

def labeling (C H : Vertex → Bool) (a : Nat) : Bool :=
  if a ≤ 256 then C (BitVec.ofNat 8 (a - 1)) else H (BitVec.ofNat 8 (a - 257))

@[simp] theorem labeling_c (C H : Vertex → Bool) (x : Vertex) :
    labeling C H (cAtom x) = C x := by
  have hx := x.isLt
  simp [labeling,cAtom,show x.toNat + 1 ≤ 256 by omega]

@[simp] theorem labeling_h (C H : Vertex → Bool) (x : Vertex) :
    labeling C H (hAtom x) = H x := by
  have hx := x.isLt
  simp [labeling,hAtom,show ¬ (x.toNat + 257 ≤ 256) by omega]

@[simp] theorem true_pos (assignment : Nat → Bool) (a : Nat) :
    TrueLit assignment (pos a) ↔ assignment a = true := by
  unfold TrueLit pos
  rw [show (2*a+1)/2=a by omega, show (2*a+1)%2=1 by omega]
  rfl

@[simp] theorem true_neg (assignment : Nat → Bool) (a : Nat) :
    TrueLit assignment (neg a) ↔ assignment a = false := by
  unfold TrueLit neg
  rw [show (2*a)/2=a by omega, show (2*a)%2=0 by omega]
  rfl

def cp (x : Vertex) : Lit := pos (cAtom x)
def cn (x : Vertex) : Lit := neg (cAtom x)
def hp (x : Vertex) : Lit := pos (hAtom x)
def hn (x : Vertex) : Lit := neg (hAtom x)

@[simp] theorem true_cp {C H : Vertex → Bool} {x : Vertex} :
    TrueLit (labeling C H) (cp x) ↔ C x = true := by simp [cp]

@[simp] theorem true_cn {C H : Vertex → Bool} {x : Vertex} :
    TrueLit (labeling C H) (cn x) ↔ C x = false := by simp [cn]

@[simp] theorem true_hp {C H : Vertex → Bool} {x : Vertex} :
    TrueLit (labeling C H) (hp x) ↔ H x = true := by simp [hp]

@[simp] theorem true_hn {C H : Vertex → Bool} {x : Vertex} :
    TrueLit (labeling C H) (hn x) ↔ H x = false := by simp [hn]

end CoreTileLean
