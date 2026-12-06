import Lean

namespace OddCert

abbrev Red := Nat → Prop

structure Lit where
  row : Nat
  positive : Bool
  deriving BEq, ReflBEq, LawfulBEq, DecidableEq, Repr

abbrev Context := List Lit

def yes (row : Nat) : Lit := ⟨row, true⟩
def no (row : Nat) : Lit := ⟨row, false⟩
def Lit.flip (a : Lit) : Lit := ⟨a.row, !a.positive⟩

def Holds (R : Red) (a : Lit) : Prop :=
  if a.positive then R a.row else ¬ R a.row

def Models (R : Red) (s : Context) : Prop := ∀ a ∈ s, Holds R a

def Entails (R : Red) (guard : Context) (choices : List Context) : Prop :=
  Models R guard → ∃ c ∈ choices, Models R c

theorem holds_flip (R : Red) (a : Lit) : Holds R a.flip ↔ ¬ Holds R a := by
  classical
  obtain ⟨row, polarity⟩ := a
  cases polarity <;> simp [Holds, Lit.flip]

theorem models_cons {R : Red} {a : Lit} {s : Context} :
    Models R (a :: s) ↔ Holds R a ∧ Models R s := by
  simp only [Models, List.mem_cons]
  constructor
  · intro h
    exact ⟨h a (Or.inl rfl), fun l hl => h l (Or.inr hl)⟩
  · rintro ⟨ha, hs⟩ l (rfl | hl)
    · exact ha
    · exact hs _ hl

theorem models_append {R : Red} {s t : Context} :
    Models R (s ++ t) ↔ Models R s ∧ Models R t := by
  simp only [Models, List.mem_append]
  constructor
  · intro h
    exact ⟨fun l hl => h l (Or.inl hl), fun l hl => h l (Or.inr hl)⟩
  · rintro ⟨hs, ht⟩ l (hl | hl)
    · exact hs _ hl
    · exact ht _ hl

def axes : List Nat := List.range 8

def xor (x y : Nat) : Nat := Nat.xor x y

def bit (a : Nat) : Nat := 2 ^ a

def weight (x : Nat) : Nat := (axes.filter x.testBit).length

def distance (x y : Nat) : Nat := weight (xor x y)

def sameFace (free x y : Nat) : Bool :=
  axes.all fun a => free.testBit a || (x.testBit a == y.testBit a)

def inside (x : Nat) : Bool := x < 256

def odd (x : Nat) : Bool := inside x && weight x % 2 == 1

def even (x : Nat) : Bool := inside x && weight x % 2 == 0

def redPath (free x y : Nat) (walk : List Nat) : Bool :=
  (walk.head? == some x) && (walk.getLast? == some y) &&
  walk.all (fun u => odd u && sameFace free x u) &&
  (walk.zip walk.tail).all (fun (u,v) => distance u v == 2)

def shorten (length : Nat) (walk : List Nat) : Bool :=
  redPath 255 4 11 walk && walk.length - 1 < length

def pinned (a : Nat) (walk : List Nat) : Bool :=
  ((a < 8) && (4 ≤ a)) && redPath (xor 255 (bit a)) 4 11 walk

def shortChoices (free x y : Nat) : List Context :=
  axes.filterMap fun a =>
    if !(free.testBit a) then none
    else if (xor x y).testBit a then some [yes (xor x (bit a))]
    else some [yes (xor x (bit a)), yes (xor y (bit a))]

structure Bridge where
  free : Nat
  start : Nat
  finish : Nat
  parentStart : Nat
  parentFinish : Nat
  walk : List Nat
  deriving Repr

def Bridge.precheck (b : Bridge) : Bool :=
  (b.free < 255) && even b.start && even b.finish &&
  (distance b.start b.finish == 2) &&
  (distance b.start b.parentStart == 1) &&
  (distance b.finish b.parentFinish == 1) &&
  sameFace b.free b.parentStart b.start && sameFace b.free b.parentStart b.finish

def Bridge.valid (b : Bridge) : Bool :=
  b.precheck && redPath b.free b.parentStart b.parentFinish b.walk

def redRows (s : List Nat) : Context := s.map yes

structure Hypotheses (R : Red) (length : Nat) : Prop where
  noShort : ∀ c ∈ shortChoices 255 0 3, ¬ Models R c
  shortest : ∀ w, shorten length w = true → ¬ Models R (redRows w)
  proper : ∀ b : Bridge, b.valid = true →
    Entails R (redRows b.walk) (shortChoices b.free b.start b.finish)


theorem shortChoices_subset_full {free x y : Nat} :
    ∀ c ∈ shortChoices free x y, c ∈ shortChoices 255 x y := by
  intro c hc
  obtain ⟨a, ha, he⟩ := List.mem_filterMap.mp hc
  have lt : a < 8 := by simpa [axes] using ha
  have fixed : (255 : Nat).testBit a = true := by
    have ranges : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
    rcases ranges with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  have good : free.testBit a = true := by
    cases ht : free.testBit a
    · simp [ht] at he
    · rfl
  exact List.mem_filterMap.mpr ⟨a,ha,by simpa only [fixed,good] using he⟩

theorem pinned_no_path {R : Red} {length a : Nat} {w : List Nat}
    (H : Hypotheses R length) (h : pinned a w = true) : ¬ Models R (redRows w) := by
  obtain ⟨bounds, path⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨ha,hb⟩ := Bool.and_eq_true_iff.mp bounds
  have hlt : a < 8 := of_decide_eq_true ha
  have hge : 4 ≤ a := of_decide_eq_true hb
  let b : Bridge := ⟨xor 255 (bit a),0,3,4,11,w⟩
  have hb : b.valid = true := by
    refine Bool.and_eq_true_iff.mpr ⟨?_,path⟩
    have cases_a : a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
    rcases cases_a with rfl | rfl | rfl | rfl
    · change (Bridge.mk 239 0 3 4 11 []).precheck = true
      decide
    · change (Bridge.mk 223 0 3 4 11 []).precheck = true
      decide
    · change (Bridge.mk 191 0 3 4 11 []).precheck = true
      decide
    · change (Bridge.mk 127 0 3 4 11 []).precheck = true
      decide
  intro hm
  obtain ⟨c,hc,m⟩ := H.proper b hb hm
  exact H.noShort c (shortChoices_subset_full c hc) m

inductive Rule where
  | full (choice : Context)
  | shorter (walk : List Nat)
  | pinned (axis : Nat) (walk : List Nat)
  | bridge (b : Bridge)
  deriving Repr

def Rule.valid (length : Nat) : Rule → Bool
  | .full c => (shortChoices 255 0 3).contains c
  | .shorter w => shorten length w
  | .pinned a w => OddCert.pinned a w
  | .bridge b => b.valid

def Rule.guard : Rule → Context
  | .full c => c
  | .shorter w | .pinned _ w => redRows w
  | .bridge b => redRows b.walk

def Rule.choices : Rule → List Context
  | .bridge b => shortChoices b.free b.start b.finish
  | _ => []

theorem rule_sound {R : Red} {length : Nat} (H : Hypotheses R length)
    {r : Rule} (checked : r.valid length = true) :
    Entails R r.guard r.choices := by
  cases r with
  | full c =>
    exact fun hr => False.elim (H.noShort c (List.contains_iff_mem.mp checked) hr)
  | shorter w =>
    exact fun hr => False.elim (H.shortest w checked hr)
  | pinned a w =>
    exact fun hr => False.elim (pinned_no_path H checked hr)
  | bridge b => exact H.proper b checked

def includes (s t : Context) : Bool := t.all s.contains

theorem includes_sound {R : Red} {s t : Context}
    (h : includes s t = true) (ms : Models R s) : Models R t := by
  intro a ha
  exact ms a (List.contains_iff_mem.mp (List.all_eq_true.mp h a ha))

def assignments : List Nat → List Context
  | [] => [[]]
  | a :: t =>
      (assignments t).map (List.cons (yes a)) ++
      (assignments t).map (List.cons (no a))

noncomputable def actual (R : Red) (s : List Nat) : Context := by
  classical
  exact s.map fun a => if R a then yes a else no a

theorem actual_member (R : Red) (s : List Nat) : actual R s ∈ assignments s := by
  classical
  induction s with
  | nil => simp [actual, assignments]
  | cons a s ih =>
    by_cases h : R a
    · have eq : actual R (a :: s) = yes a :: actual R s := by simp [actual, h]
      rw [eq]
      exact List.mem_append_left _ (List.mem_map_of_mem ih)
    · have eq : actual R (a :: s) = no a :: actual R s := by simp [actual, h]
      rw [eq]
      exact List.mem_append_right _ (List.mem_map_of_mem ih)

theorem actual_models (R : Red) (s : List Nat) : Models R (actual R s) := by
  classical
  intro a ha
  obtain ⟨v, _, rfl⟩ := List.mem_map.mp ha
  by_cases hv : R v <;> simp [Holds, yes, no, hv]

theorem actual_complete {R : Red} {s : List Nat} {a : Lit} (hr : a.row ∈ s)
    (hp : Holds R a) : a ∈ actual R s := by
  classical
  rcases a with ⟨v, polarity⟩
  apply List.mem_map.mpr
  refine ⟨v, hr, ?_⟩
  cases polarity <;>
    simp [Holds] at hp <;> simp [yes, no, hp]

def Rule.on (s : List Nat) (r : Rule) : Bool :=
  r.guard.all (fun a => s.contains a.row) &&
  r.choices.all (fun c => c.all (fun a => s.contains a.row))

def Rule.holdsOn (c : Context) (r : Rule) : Bool :=
  !(includes c r.guard) || r.choices.any (includes c)

theorem rule_holds_partial {R : Red} {length : Nat} (H : Hypotheses R length)
    {s : List Nat} {r : Rule} {localRows : Context} (hv : r.valid length = true)
    (hon : r.on s = true) (hm : Models R localRows)
    (cover : ∀ a : Lit, a.row ∈ s → Holds R a → a ∈ localRows) :
    r.holdsOn localRows = true := by
  unfold Rule.holdsOn
  cases he : includes localRows r.guard with
  | false => simp
  | true =>
    simp only [Bool.not_true, Bool.false_or]
    obtain ⟨c,hc,hmc⟩ := rule_sound H hv (includes_sound he hm)
    apply List.any_eq_true.mpr
    refine ⟨c,hc,List.all_eq_true.mpr ?_⟩
    intro a ha
    have hor : r.choices.all (fun c => c.all (fun a => s.contains a.row)) = true :=
      (Bool.and_eq_true_iff.mp hon).2
    have hloc := List.all_eq_true.mp (List.all_eq_true.mp hor c hc) a ha
    exact List.contains_iff_mem.mpr (cover a (List.contains_iff_mem.mp hloc) (hmc a ha))

def restrict (rows : List Nat) (s : Context) : Context := s.filter fun a => rows.contains a.row

def assigned (s : Context) (a : Nat) : Bool := s.contains (yes a) || s.contains (no a)

def unassigned (rows : List Nat) (s : Context) : List Nat :=
  rows.filter fun a => !(assigned s a)

theorem equal_of_same_row_and_hold {R : Red} {a b : Lit} (row : a.row = b.row)
    (ha : Holds R a) (hb : Holds R b) : a = b := by
  obtain ⟨v, p⟩ := a
  obtain ⟨w, q⟩ := b
  change v = w at row
  subst w
  cases p <;> cases q <;> simp_all [Holds]

theorem local_complete {R : Red} {rows : List Nat} {s : Context} (ms : Models R s)
    {a : Lit} (ha : a.row ∈ rows) (hp : Holds R a) :
    a ∈ actual R (unassigned rows s) ++ restrict rows s := by
  cases hs : assigned s a.row with
  | false =>
    have hn : a.row ∈ unassigned rows s := List.mem_filter.mpr ⟨ha,by simp [hs]⟩
    exact List.mem_append_left _ (actual_complete hn hp)
  | true =>
    have hx : ∃ b ∈ s, a.row = b.row := by
      unfold assigned at hs
      rcases Bool.or_eq_true_iff.mp hs with h | h
      · exact ⟨yes a.row, List.contains_iff_mem.mp h, rfl⟩
      · exact ⟨no a.row, List.contains_iff_mem.mp h, rfl⟩
    obtain ⟨b, hb, he⟩ := hx
    have e : a = b := equal_of_same_row_and_hold he hp (ms b hb)
    exact List.mem_append_right _
      (List.mem_filter.mpr ⟨e.symm ▸ hb,List.contains_iff_mem.mpr ha⟩)

def localCheck (length : Nat) (s : Context) (rows : List Nat)
    (rules : List Rule) (out : Context) : Bool :=
  let known := restrict rows s
  rules.all (fun r => r.valid length && r.on rows) &&
  (assignments (unassigned rows s)).all (fun c =>
    let full := c ++ known
    !(rules.all (Rule.holdsOn full)) || includes full out)

theorem local_sound {R : Red} {length : Nat} (H : Hypotheses R length)
    {s : Context} {rows : List Nat} {rules : List Rule} {out : Context}
    (hc : localCheck length s rows rules out = true) (ms : Models R s) :
    Models R out := by
  obtain ⟨valids, checks⟩ := Bool.and_eq_true_iff.mp hc
  let full := actual R (unassigned rows s) ++ restrict rows s
  have hcheck : (!(rules.all (Rule.holdsOn full)) || includes full out) = true :=
    List.all_eq_true.mp checks _ (actual_member R (unassigned rows s))
  have hmod : Models R full := models_append.mpr
    ⟨actual_models R _,fun a ha => ms a (List.mem_filter.mp ha).1⟩
  have hrules : rules.all (Rule.holdsOn full) = true := by
    apply List.all_eq_true.mpr
    intro r hr
    obtain ⟨hv,hon⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valids r hr)
    exact rule_holds_partial H hv hon hmod (fun _ hrow hholds => local_complete ms hrow hholds)
  rw [hrules] at hcheck
  simp only [Bool.not_true, Bool.false_or] at hcheck
  exact includes_sound hcheck hmod

inductive Certificate where
  | clash (a : Lit)
  | use (r : Rule) (branches : List (Context × Certificate))
  | infer (a : Lit) (opposite more : Certificate)
  | localStep (rows : List Nat) (rules : List Rule) (out : Context) (more : Certificate)
  deriving Repr

def check (length : Nat) : Nat → Context → Certificate → Bool
  | 0, _, _ => false
  | _fuel + 1, s, .clash a => s.contains a && s.contains a.flip
  | fuel + 1, s, .use r branches =>
      (r.valid length && includes s r.guard) &&
      r.choices.all (fun c => branches.any (fun z => includes c z.1 && check length fuel (z.1 ++ s) z.2))
  | fuel + 1, s, .infer a opposite more =>
      check length fuel (a.flip :: s) opposite && check length fuel (a :: s) more
  | fuel + 1, s, .localStep rows rules out more =>
      localCheck length s rows rules out && check length fuel (out ++ s) more

theorem check_sound {R : Red} {length : Nat} (H : Hypotheses R length)
    {fuel : Nat} {s : Context} {c : Certificate}
    (hc : check length fuel s c = true) : ¬ Models R s := by
  intro ms
  induction fuel generalizing s c with
  | zero => simp [check] at hc
  | succ fuel ih =>
    cases c with
    | clash a =>
      obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp hc
      exact (holds_flip R a).mp (ms _ (List.contains_iff_mem.mp h2))
        (ms _ (List.contains_iff_mem.mp h1))
    | use r branches =>
      obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp hc
      obtain ⟨hv,hg⟩ := Bool.and_eq_true_iff.mp h1
      obtain ⟨choice, hm, hcmodel⟩ := rule_sound H hv (includes_sound hg ms)
      obtain ⟨branch,hbranch,hs⟩ := List.any_eq_true.mp (List.all_eq_true.mp h2 choice hm)
      obtain ⟨heq,hcheck⟩ := Bool.and_eq_true_iff.mp hs
      exact ih hcheck (models_append.mpr ⟨includes_sound heq hcmodel,ms⟩)
    | infer a opposite more =>
      obtain ⟨hno, hyes⟩ := Bool.and_eq_true_iff.mp hc
      by_cases ha : Holds R a
      · exact ih hyes (models_cons.mpr ⟨ha,ms⟩)
      · exact ih hno (models_cons.mpr ⟨(holds_flip R a).mpr ha,ms⟩)
    | localStep rows rules out more =>
      obtain ⟨hlocal, hmore⟩ := Bool.and_eq_true_iff.mp hc
      exact ih hmore (models_append.mpr ⟨local_sound H hlocal ms,ms⟩)

end OddCert

#print axioms OddCert.check_sound
#print axioms OddCert.pinned_no_path


namespace OddCert

structure RootCase where
  length : Nat
  ctx : Context

def RootCase.Sound (c : RootCase) : Prop :=
  ∀ R, Hypotheses R c.length → ¬ Models R c.ctx

def CorpusSound (cs : List RootCase) : Prop := ∀ c ∈ cs, c.Sound

theorem root_nil : CorpusSound [] := by simp [CorpusSound]

theorem root_cons {c : RootCase} {cs : List RootCase} (hc : c.Sound)
    (hs : CorpusSound cs) : CorpusSound (c :: cs) := by
  intro t ht
  rcases List.mem_cons.mp ht with e | h
  · simpa [e] using hc
  · exact hs t h

theorem root_append {cs ds : List RootCase} (hc : CorpusSound cs)
    (hd : CorpusSound ds) : CorpusSound (cs ++ ds) := by
  intro c h
  rcases List.mem_append.mp h with h | h
  · exact hc c h
  · exact hd c h

theorem Hypotheses.weaken {R : Red} {m n : Nat} (H : Hypotheses R n)
    (bound : m ≤ n) : Hypotheses R m := by
  refine ⟨H.noShort, ?_, H.proper⟩
  intro w h
  have hp := Bool.and_eq_true_iff.mp h
  exact H.shortest w (Bool.and_eq_true_iff.mpr ⟨hp.1,
    decide_eq_true (Nat.lt_of_lt_of_le (of_decide_eq_true hp.2) bound)⟩)



set_option maxRecDepth 20000
set_option maxHeartbeats 20000000




end OddCert
