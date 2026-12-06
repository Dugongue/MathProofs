import OddCorpusCore

namespace OddCert.Packed

structure Mask where
  positives : Nat
  negatives : Nat
  deriving Repr

def empty : Mask := ⟨0, 0⟩

def single (a : Lit) : Mask :=
  if a.positive then ⟨2 ^ a.row, 0⟩ else ⟨0, 2 ^ a.row⟩

def join (a b : Mask) : Mask :=
  ⟨a.positives ||| b.positives, a.negatives ||| b.negatives⟩

def put (a : Lit) (m : Mask) : Mask := join (single a) m

def has (m : Mask) (a : Lit) : Bool :=
  if a.positive then m.positives.testBit a.row else m.negatives.testBit a.row

def pack : Context → Mask := List.foldr put empty

def Realizes (R : Red) (m : Mask) : Prop := ∀ a, has m a = true → Holds R a

theorem has_join (a b : Mask) (x : Lit) :
    has (join a b) x = (has a x || has b x) := by
  obtain ⟨v,h⟩ := x
  cases h <;> simp [has,join,Nat.testBit_or]

theorem has_single (a b : Lit) : has (single a) b = true ↔ b = a := by
  obtain ⟨u,p⟩ := a
  obtain ⟨v,q⟩ := b
  cases p <;> cases q <;>
    simp [has,single,Nat.testBit_two_pow,eq_comm]

theorem has_pack (c : Context) (a : Lit) :
    has (pack c) a = true ↔ a ∈ c := by
  induction c with
  | nil =>
    obtain ⟨u,p⟩ := a
    cases p <;> simp [pack,empty,has,Nat.zero_testBit]
  | cons b c ih =>
    change has (join (single b) (pack c)) a = true ↔ a ∈ b :: c
    rw [has_join, Bool.or_eq_true_iff, has_single, ih, List.mem_cons]

theorem realizes_pack {R : Red} {c : Context} :
    Realizes R (pack c) ↔ Models R c :=
  ⟨fun h a ha => h a ((has_pack c a).mpr ha),
   fun h a ha => h a ((has_pack c a).mp ha)⟩

theorem realizes_join {R : Red} {a b : Mask}
    (ha : Realizes R a) (hb : Realizes R b) : Realizes R (join a b) := by
  intro x h
  rw [has_join] at h
  rcases Bool.or_eq_true_iff.mp h with h | h
  · exact ha x h
  · exact hb x h

def covers (m : Mask) (c : Context) : Bool := c.all (has m)

theorem covers_sound {R : Red} {m : Mask} {c : Context}
    (h : covers m c = true) (hm : Realizes R m) : Models R c :=
  fun a ha => hm a (List.all_eq_true.mp h a ha)

theorem covers_pack {m : Mask} {c : Context} {x : Lit}
    (h : has (pack c) x = true) (hc : covers m c = true) : has m x = true :=
  List.all_eq_true.mp hc x ((has_pack _ _).mp h)

def knows (m : Mask) (a : Nat) : Bool := has m (yes a) || has m (no a)

def liveRows (m : Mask) (s : List Nat) : List Nat :=
  s.filter fun a => !(knows m a)

def action (m : Mask) (r : Rule) : Bool :=
  !(covers m r.guard) || r.choices.any (covers m)

def checkFace (length : Nat) (m : Mask)
    (vertices : List Nat) (rules : List Rule) (out : Context) : Bool :=
  rules.all (fun r => r.valid length && r.on vertices) &&
  (assignments (liveRows m vertices)).all (fun c =>
    let full := join (pack c) m
    !(rules.all (action full)) || covers full out)

theorem available {R : Red} {m : Mask} {vertices : List Nat} (hr : Realizes R m)
    {a : Lit} (ha : a.row ∈ vertices) (hp : Holds R a) :
    has (join (pack (actual R (liveRows m vertices))) m) a = true := by
  rw [has_join]
  apply Bool.or_eq_true_iff.mpr
  cases hk : knows m a.row with
  | false =>
    left
    have h : a.row ∈ liveRows m vertices := List.mem_filter.mpr ⟨ha,by simp [hk]⟩
    exact (has_pack _ _).mpr (actual_complete h hp)
  | true =>
    right
    unfold knows at hk
    have known : ∃ b : Lit, a.row = b.row ∧ has m b = true := by
      rcases Bool.or_eq_true_iff.mp hk with h | h
      · exact ⟨yes a.row,rfl,h⟩
      · exact ⟨no a.row,rfl,h⟩
    obtain ⟨b, e, h⟩ := known
    exact (equal_of_same_row_and_hold e hp (hr b h)).symm ▸ h

theorem action_sound {R : Red} {length : Nat} (H : Hypotheses R length)
    {m : Mask} (hm : Realizes R m) {v : List Nat} {r : Rule}
    (valid : r.valid length = true) (on : r.on v = true)
    (complete : ∀ a : Lit, a.row ∈ v → Holds R a → has m a = true) :
    action m r = true := by
  unfold action
  cases h : covers m r.guard with
  | false => simp
  | true =>
    simp only [Bool.not_true, Bool.false_or]
    obtain ⟨choice,hc,mchoice⟩ := rule_sound H valid (covers_sound h hm)
    refine List.any_eq_true.mpr ⟨choice,hc,List.all_eq_true.mpr ?_⟩
    intro a ha
    have hh := List.all_eq_true.mp (Bool.and_eq_true_iff.mp on).2 choice hc
    exact complete _ (List.contains_iff_mem.mp (List.all_eq_true.mp hh a ha)) (mchoice a ha)

theorem checkFace_sound {R : Red} {length : Nat} (H : Hypotheses R length)
    {m : Mask} (hm : Realizes R m) {v : List Nat} {rules : List Rule} {out : Context}
    (h : checkFace length m v rules out = true) : Models R out := by
  obtain ⟨checks,cases⟩ := Bool.and_eq_true_iff.mp h
  let c := actual R (liveRows m v)
  let full := join (pack c) m
  have hr : Realizes R full := realizes_join (realizes_pack.mpr (actual_models R _)) hm
  have hv : (rules.all (action full)) = true := by
    apply List.all_eq_true.mpr
    intro r hmem
    obtain ⟨valid,on⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checks r hmem)
    exact action_sound H hr valid on (fun _ => available hm)
  have hx : (!(rules.all (action full)) || covers full out) = true :=
    List.all_eq_true.mp cases c (actual_member R (liveRows m v))
  rw [hv, Bool.not_true, Bool.false_or] at hx
  exact covers_sound hx hr

def check (length : Nat) : Nat → Mask → Certificate → Bool
  | 0, _, _ => false
  | _fuel + 1, m, .clash a => has m a && has m a.flip
  | fuel + 1, m, .use r branches =>
      (r.valid length && covers m r.guard) &&
      r.choices.all (fun c => branches.any
        (fun z => covers (pack c) z.1 && check length fuel (join (pack z.1) m) z.2))
  | fuel + 1, m, .infer a opposite more =>
      check length fuel (put a.flip m) opposite && check length fuel (put a m) more
  | fuel + 1, m, .localStep rows rules out more =>
      checkFace length m rows rules out && check length fuel (join (pack out) m) more

theorem realizes_put {R : Red} {a : Lit} {m : Mask}
    (h : Holds R a) (hm : Realizes R m) : Realizes R (put a m) :=
  realizes_join (fun b he => by rw [(has_single _ _).mp he]; exact h) hm

theorem sound_mask {R : Red} {length : Nat} (H : Hypotheses R length)
    {fuel : Nat} {m : Mask} {c : Certificate}
    (hc : check length fuel m c = true) : ¬ Realizes R m := by
  intro hm
  induction fuel generalizing m c with
  | zero => simp [check] at hc
  | succ fuel ih =>
    cases c with
    | clash a =>
      obtain ⟨ha,hb⟩ := Bool.and_eq_true_iff.mp hc
      exact (holds_flip R a).mp (hm _ hb) (hm _ ha)
    | use r branches =>
      obtain ⟨pre, options⟩ := Bool.and_eq_true_iff.mp hc
      obtain ⟨valid,guard⟩ := Bool.and_eq_true_iff.mp pre
      obtain ⟨o,ho,holds⟩ := rule_sound H valid (covers_sound guard hm)
      obtain ⟨branch,_,ok⟩ := List.any_eq_true.mp (List.all_eq_true.mp options o ho)
      obtain ⟨covered,closed⟩ := Bool.and_eq_true_iff.mp ok
      have hb := covers_sound covered (realizes_pack.mpr holds)
      exact ih closed (realizes_join (realizes_pack.mpr hb) hm)
    | infer a opposite more =>
      obtain ⟨hn,hp⟩ := Bool.and_eq_true_iff.mp hc
      by_cases h : Holds R a
      · exact ih hp (realizes_put h hm)
      · exact ih hn (realizes_put ((holds_flip R a).mpr h) hm)
    | localStep rows rules out more =>
      obtain ⟨h, replay⟩ := Bool.and_eq_true_iff.mp hc
      exact ih replay (realizes_join (realizes_pack.mpr (checkFace_sound H hm h)) hm)

theorem check_sound {R : Red} {length fuel : Nat} {s : Context} {c : Certificate}
    (H : Hypotheses R length) (h : check length fuel (pack s) c = true) :
    ¬ Models R s := fun hs => sound_mask H h (realizes_pack.mpr hs)

end OddCert.Packed

#print axioms OddCert.Packed.check_sound
