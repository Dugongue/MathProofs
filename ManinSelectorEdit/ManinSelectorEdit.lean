import Mathproof.ManinProductEdit
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-!
# Checking a finite list of tests by unit edits

Use a selector sᵢ for each integer test Bᵢ(x), and sum the terms
sᵢ(sᵢ − 1) + 4sᵢ Bᵢ(x). From a Boolean selector vector on the zero
set, the only possible selector edits are Boolean flips at passing tests.
Suppose the tests sum to zero, and any mixture of on and off selectors
prevents editing x. The all-off and all-on endpoints with zero data are
then connected precisely when all tests pass at some common x.

The next construction enforces the freeze using a linear checksum.
-/

namespace ManinBilinear.SelectorEdit

open ProductEdit (Step)

variable {S I : Type}

abbrev State (S I : Type) := S ⊕ I → ℤ

def point (s : S → ℤ) (x : I → ℤ) : State S I := Sum.elim s x

def switches (u : State S I) (i : S) := u (.inl i)
def data (u : State S I) (i : I) := u (.inr i)

def bit (s : S → ℤ) := ∀ i, s i = 0 ∨ s i = 1
def flat (s : S → ℤ) (a : ℤ) := ∀ i, s i = a

def flip (s t : S → ℤ) := Step s t ∨ Step t s

theorem split_step {u v : State S I} (h : Step u v) :
    (Step (switches u) (switches v) ∧ data u = data v) ∨
    (switches u = switches v ∧ Step (data u) (data v)) := by
  obtain ⟨i,hi,hj⟩ := h
  cases i with
  | inl i =>
    exact .inl ⟨⟨i,hi,fun j h => hj (.inl j) (by simp [h])⟩,
      funext fun j => (hj (.inr j) (by simp)).symm⟩
  | inr i =>
    exact .inr ⟨funext fun j => (hj (.inl j) (by simp)).symm,
      ⟨i,hi,fun j h => hj (.inr j) (by simp [h])⟩⟩

theorem split_flip {u v : State S I} (h : flip u v) :
    (flip (switches u) (switches v) ∧ data u = data v) ∨
    (switches u = switches v ∧ flip (data u) (data v)) := by
  rcases h with h|h
  · rcases split_step h with ⟨e,g⟩|⟨g,e⟩
    · exact .inl ⟨.inl e,g⟩
    · exact .inr ⟨g,.inl e⟩
  · rcases split_step h with ⟨e,g⟩|⟨g,e⟩
    · exact .inl ⟨.inr e,g.symm⟩
    · exact .inr ⟨g.symm,.inr e⟩

variable [Fintype S] (B : (I → ℤ) → S → ℤ)

def term (b a : ℤ) := a * (a - 1) + 4 * a * b

def score (s : S → ℤ) (x : I → ℤ) := ∑ i, term (B x i) (s i)

def ok (u : State S I) := score B (switches u) (data u) = 0

def Frozen : Prop :=
  ∀ s, bit s → ¬ flat s 0 → ¬ flat s 1 →
    ∀ x y, Step x y → score B s x = 0 → score B s y = 0 → False

private theorem single_change {a b c : ℤ} (h : a = 0 ∨ a = 1)
    (e : b = a + 1 ∨ a = b + 1) (v : term c a = term c b) :
    (b = 0 ∨ b = 1) ∧ c = 0 := by
  rcases h with rfl|rfl
  · rcases e with h|h
    · subst b; norm_num [term] at v; omega
    · have h' : b = -1 := by omega
      subst b; norm_num [term] at v; omega
  · rcases e with h|h
    · subst b; norm_num [term] at v; omega
    · have h' : b = 0 := by omega
      subst b; norm_num [term] at v; omega

theorem sum_change {s t : S → ℤ} {i : S} (h : ∀ j, j ≠ i → t j = s j)
    (hs : ∑ j, s j = ∑ j, t j) : s i = t i := by
  classical
  have he : ∑ j ∈ Finset.univ.erase i, t j = ∑ j ∈ Finset.univ.erase i, s j :=
    Finset.sum_congr rfl fun j hj => h j (Finset.mem_erase.mp hj).1
  rw [← Finset.sum_erase_add _ s (Finset.mem_univ i),
    ← Finset.sum_erase_add _ t (Finset.mem_univ i),he] at hs
  exact add_left_cancel hs

def ready (s : S → ℤ) (x : I → ℤ) :=
  bit s ∧ ∀ i, s i = 1 → B x i = 0

private theorem select {s t : S → ℤ} {x : I → ℤ}
    (h : ready B s x) (hs : score B s x = 0) (ht : score B t x = 0)
    (e : flip s t) : ready B t x := by
  obtain ⟨i,hi,hj⟩ : ∃ i, (t i = s i + 1 ∨ s i = t i + 1) ∧
      ∀ j, j ≠ i → t j = s j := by
    rcases e with ⟨i,hi,hj⟩|⟨i,hi,hj⟩
    · exact ⟨i,.inl hi,hj⟩
    · exact ⟨i,.inr hi,fun j hn => (hj j hn).symm⟩
  have he : term (B x i) (s i) = term (B x i) (t i) :=
    sum_change (s := fun j => term (B x j) (s j)) (t := fun j => term (B x j) (t j))
      (i := i) (fun j hn => by simp [hj j hn]) (hs.trans ht.symm)
  obtain ⟨hb,hz⟩ := single_change (h.1 i) hi he
  constructor
  · intro j
    by_cases hn : j = i
    · subst j; exact hb
    · rw [hj j hn]; exact h.1 j
  · intro j hj'
    by_cases hn : j = i
    · subst j; exact hz
    · rw [hj j hn] at hj'; exact h.2 j hj'

private theorem keep (hf : Frozen B) (hno : ¬ ∃ x, ∀ i, B x i = 0)
    {u v : State S I} (hu : ok B u) (hv : ok B v) (e : flip u v)
    (h : ready B (switches u) (data u)) : ready B (switches v) (data v) := by
  unfold ok at hu hv
  rcases split_flip e with ⟨es,ex⟩|⟨es,ex⟩
  · rw [← ex] at hv ⊢
    exact select B h hu hv es
  · rw [← es] at hv ⊢
    by_cases h₀ : flat (switches u) 0
    · exact ⟨h.1,fun i hi => by have he := h₀ i; omega⟩
    have h₁ : ¬ flat (switches u) 1 := fun he => hno ⟨_,fun i => h.2 i (he i)⟩
    exfalso
    rcases ex with e|e
    · exact hf _ h.1 h₀ h₁ _ _ e hu hv
    · exact hf _ h.1 h₀ h₁ _ _ e hv hu

theorem sound (hf : Frozen B)
    (w : ProductEdit.Chain (ok B) (point 0 0) (point 1 0)) : ∃ x, ∀ i, B x i = 0 := by
  classical
  by_contra hno
  have keepBoth {u v : State S I} (p : ProductEdit.Chain (ok B) u v) :
      ready B (switches u) (data u) ↔ ready B (switches v) (data v) := by
    induction p with
    | stay _ => rfl
    | step h k e => exact ⟨keep B hf hno h k (.inl e),keep B hf hno k h (.inr e)⟩
    | rev _ ih => exact ih.symm
    | join _ _ ih jk => exact ih.trans jk
  have v := (keepBoth w).mp ⟨fun _ => .inl rfl,fun i hi => by
    change (0 : ℤ) = 1 at hi
    omega⟩
  exact hno ⟨_,fun i => v.2 i rfl⟩

private theorem write [Fintype I] (s : S → ℤ) (h : ∀ x, score B s x = 0) (x : I → ℤ) :
    ProductEdit.Chain (ok B) (point s 0) (point s x) := by
  classical
  let f (t : Finset I) (i : I) := if i ∈ t then x i else 0
  have go (t : Finset I) : ProductEdit.Chain (ok B) (point s 0) (point s (f t)) := by
    induction t using Finset.induction_on with
    | empty =>
      have e : f ∅ = 0 := by funext i; simp [f]
      rw [e]
      exact .stay (h 0)
    | @insert i t hi ih =>
      let g (a : ℤ) := point s (Function.update (f t) i a)
      have p := ProductEdit.line (ok B) g (fun a => h (Function.update (f t) i a))
        (fun a => by
          refine ⟨.inr i,?_,?_⟩
          · change Function.update (f t) i (a+1) i = Function.update (f t) i a i + 1
            rw [Function.update_self,Function.update_self]
          rintro (j|j) hj
          · rfl
          · have hn : j ≠ i := by simpa using hj
            change Function.update (f t) i (a+1) j = Function.update (f t) i a j
            rw [Function.update_of_ne hn,Function.update_of_ne hn]) 0 (x i)
      have h₀ : g 0 = point s (f t) := by
        unfold g
        have e : Function.update (f t) i 0 = f t := by
          rw [Function.update_eq_self_iff]
          simp [f,hi]
        rw [e]
      have h₁ : g (x i) = point s (f (insert i t)) := by
        unfold g
        congr 1
        funext j
        by_cases hn : j = i
        · subst j; simp [f]
        · simp [f,hn]
      rw [h₀,h₁] at p
      exact ih.join p
  simpa [f] using go Finset.univ

private theorem switch_all (x : I → ℤ) (h : ∀ i, B x i = 0) :
    ProductEdit.Chain (ok B) (point 0 x) (point 1 x) := by
  classical
  let f (t : Finset S) (i : S) : ℤ := if i ∈ t then 1 else 0
  have pass (t) : ok B (point (f t) x) := by
    change score B (f t) x = 0
    apply Finset.sum_eq_zero
    intro i _
    by_cases hi : i ∈ t <;> simp [term,h,f,hi]
  have go (t : Finset S) : ProductEdit.Chain (ok B) (point 0 x) (point (f t) x) := by
    induction t using Finset.induction_on with
    | empty =>
      have e : f ∅ = 0 := by funext i; simp [f]
      rw [← e]
      exact .stay (pass ∅)
    | @insert i t hi ih =>
      refine ih.join (.step (pass t) (pass _) ⟨.inl i,by simp [point,f,hi],?_⟩)
      rintro (j|j) hj
      · have hn : j ≠ i := by simpa using hj
        simp [point,f,hn]
      · rfl
  have e : f Finset.univ = 1 := by funext i; simp [f]
  rw [← e]
  exact go Finset.univ

theorem path_iff [Fintype I] (hf : Frozen B) (hb : ∀ x, ∑ i, B x i = 0) :
    ProductEdit.Chain (ok B) (point 0 0) (point 1 0) ↔ ∃ x, ∀ i, B x i = 0 := by
  refine ⟨sound B hf,?_⟩
  rintro ⟨x,hx⟩
  have h₀ (d) : score B 0 d = 0 := by simp [score,term]
  have h₁ (d) : score B 1 d = 0 := by simp [score,term,← Finset.mul_sum,hb]
  exact ((write B 0 h₀ x).join (switch_all B x hx)).join (write B 1 h₁ x).rev

end ManinBilinear.SelectorEdit
