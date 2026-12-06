import Mathlib.Data.ZMod.Basic
import Mathlib.Data.List.Basic

namespace DirectedPancakeEleven

abbrev Stack := List (Nat × ZMod 6)

def flip (shift : ZMod 6) (length : Nat) (stack : Stack) : Stack :=
  ((stack.take length).reverse.map fun p => (p.1, p.2 + shift)) ++ stack.drop length

def applyWord (shift : ZMod 6) : List Nat → Stack → Stack
  | [], stack => stack
  | length :: rest, stack => applyWord shift rest (flip shift length stack)

def identityStack : Stack := [(0, 0), (1, 0), (2, 0), (3, 0)]

def legalLengths : List Nat := [1, 2, 3, 4]

private lemma flip_inverse (length : Nat) (stack : Stack) :
    flip (-1) length (flip 1 length stack) = stack := by
  let front : Stack := (stack.take length).reverse.map fun p => (p.1, p.2 + 1)
  let back : Stack := stack.drop length
  change ((front ++ back).take length).reverse.map
    (fun p => (p.1, p.2 + (-1))) ++ (front ++ back).drop length = stack
  by_cases h : length ≤ stack.length
  · have hprefix : front.length = length := by simp [front, Nat.min_eq_left h]
    rw [List.take_left' hprefix, List.drop_left' hprefix]
    simp [front, back, List.map_map, Function.comp_def, add_assoc]
  · have hstack := Nat.le_of_not_ge h
    have ht : (front ++ back).length ≤ length := by
      simp [front, back, List.take_of_length_le hstack, List.drop_of_length_le hstack, hstack]
    rw [List.take_of_length_le ht, List.drop_of_length_le ht, List.append_nil]
    simp [front, back, List.take_of_length_le hstack, List.drop_of_length_le hstack,
      List.map_map, Function.comp_def, add_assoc]

private lemma applyWord_append (shift : ZMod 6) (left right : List Nat) (stack : Stack) :
    applyWord shift (left ++ right) stack = applyWord shift right (applyWord shift left stack) := by
  induction left generalizing stack with
  | nil => rfl
  | cons a left ih => simp only [List.cons_append, applyWord, ih]

private lemma applyWord_inverse (word : List Nat) (stack : Stack) :
    applyWord (-1) word.reverse (applyWord 1 word stack) = stack := by
  induction word generalizing stack with
  | nil => rfl
  | cons a word ih =>
    rw [List.reverse_cons, applyWord_append]
    change flip (-1) a (applyWord (-1) word.reverse (applyWord 1 word (flip 1 a stack))) = stack
    rw [ih, flip_inverse]

private def endpoints (shift : ZMod 6) : Nat → Stack → List Stack
  | 0, stack => [stack]
  | length + 1, stack =>
      legalLengths.flatMap fun k => endpoints shift length (flip shift k stack)

private lemma applyWord_mem_endpoints (shift : ZMod 6) (word : List Nat) (stack : Stack)
    (hword : ∀ k ∈ word, k ∈ legalLengths) :
    applyWord shift word stack ∈ endpoints shift word.length stack := by
  induction word generalizing stack with
  | nil => simp [applyWord, endpoints]
  | cons a word ih =>
    exact List.mem_flatMap.mpr
      ⟨a, hword a List.mem_cons_self, ih _ fun k hk => hword k (List.mem_cons_of_mem a hk)⟩

private def code (stack : Stack) : Nat :=
  stack.foldl (fun code p => code * 24 + p.1 * 6 + p.2.val) 0

private def mask : List Stack → Nat
  | [] => 0
  | stack :: rest => (1 <<< code stack) ||| mask rest

private lemma testBit_mask_of_mem (stack : Stack) (states : List Stack)
    (h : stack ∈ states) : (mask states).testBit (code stack) = true := by
  induction states with
  | nil => simp at h
  | cons s states ih =>
    rcases List.mem_cons.mp h with h | h
    · subst s
      simp [mask]
    · simp [mask, ih h]

private def forwardMask : Nat := mask (endpoints 1 5 identityStack)

private def noCollision : Bool :=
  (endpoints (-1) 6 identityStack).all fun s => !(forwardMask.testBit (code s))

set_option maxRecDepth 40000 in
set_option maxHeartbeats 0 in
private lemma noCollision_checked : noCollision = true := by decide

theorem no_eleven_forward_flips_return (word : List Nat)
    (hlen : word.length = 11) (hword : ∀ k ∈ word, k ∈ legalLengths) :
    applyWord 1 word identityStack ≠ identityStack := by
  intro hreturn
  let u := word.take 5
  let v := word.drop 5
  have huv : u ++ v = word := List.take_append_drop 5 word
  have hu : u.length = 5 := by simp [u, hlen]
  have hv : v.length = 6 := by simp [v, hlen]
  have hmiddle : applyWord (-1) v.reverse identityStack = applyWord 1 u identityStack := by
    have hfinish : applyWord 1 v (applyWord 1 u identityStack) = identityStack := by
      rwa [← applyWord_append, huv]
    exact (congrArg (applyWord (-1) v.reverse) hfinish.symm).trans (applyWord_inverse _ _)
  have hforward : applyWord 1 u identityStack ∈ endpoints 1 5 identityStack := by
    rw [← hu]
    exact applyWord_mem_endpoints _ _ _ fun k hk => hword k (List.mem_of_mem_take hk)
  have hbackward : applyWord 1 u identityStack ∈ endpoints (-1) 6 identityStack := by
    have h := applyWord_mem_endpoints (-1) v.reverse identityStack fun k hk =>
      hword k (List.mem_of_mem_drop (List.mem_reverse.mp hk))
    simpa only [List.length_reverse, hv, hmiddle] using h
  have hmiss :=
    (List.all_eq_true.mp noCollision_checked) _ hbackward
  have hhit := testBit_mask_of_mem _ _ hforward
  change forwardMask.testBit (code (applyWord 1 u identityStack)) = true at hhit
  simp [hhit] at hmiss

#print axioms no_eleven_forward_flips_return

end DirectedPancakeEleven
