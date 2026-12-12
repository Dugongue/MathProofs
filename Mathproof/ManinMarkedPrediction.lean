import Mathproof.ManinSquareAgreement
import Mathproof.DegreeSynthesisProfiles

/-!
# Long runs of agreement and disagreement for marked integral solvability

Fix any three or more distinct markings. On one quadratic cone, all the
translated parabolic profiles have compatible modular solutions with
exact degrees. For every computable predictor of integral solvability,
every starting index N is followed by a run of correct predictions and
a run of incorrect ones. Each run contains at least 2⌊√N⌋ + 1 consecutive
indices and starts within C(⌊√N⌋ + 1) of N.
-/

namespace ManinBilinear.MarkedPrediction

open FixedMachine FixedImage FixedMarks SquareAgreement SquareBlocks

def realized (G : Program) (S : Set ℤ) (n : ℕ) :=
  ∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = 1+(r-n)^2

def locallyExact (G : Program) (S : Set ℤ) (n : ℕ) :=
  ∃ X : ℕ → Ambient G,
    (∀ m : ℕ, 0 < m → (∀ r ∈ S, mark G r (X m) = 1+(r-n)^2) ∧
      ∃ z, system G (X m) (X m) = (m : ℤ) • z) ∧
    ∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z

theorem near (e : ℕ) : ∃ C : ℕ, ∀ N : ℕ,
    ∃ b, N ≤ b ∧ b ≤ N + C * (N.sqrt + 1) ∧
      ∀ a : ℕ, b ≤ a → a ≤ b + 2*N.sqrt → band e a := by
  let p := 2^e
  let d := 2*p
  let k := d+p
  have hp : 0 < p := pow_pos (by decide) _
  have hd : 0 < d := by unfold d; omega
  refine ⟨2*k + k^2,fun N => ?_⟩
  let q := N.sqrt / d
  let t := slot e (q+1)
  have et : t = d*q + k := by
    change p*(2*(q+1)+1) = d*q + k
    unfold k d
    ring
  have lo : N.sqrt < t := by
    have hm := Nat.mod_lt N.sqrt hd
    have he : N.sqrt % d + d*q = N.sqrt := Nat.mod_add_div _ _
    rw [et]
    unfold k
    omega
  have hi : t ≤ N.sqrt + k := by
    rw [et]
    exact Nat.add_le_add_right (Nat.mul_div_le _ _) _
  refine ⟨t^2,(Nat.sqrt_lt'.mp lo).le,?_,?_⟩
  · refine (Nat.pow_le_pow_left hi 2).trans ?_
    nlinarith [Nat.sqrt_le' N, Nat.zero_le (k^2 * N.sqrt)]
  · intro a ha hb
    refine ⟨q+1, Eq.symm (Nat.eq_sqrt'.mpr ⟨ha,?_⟩)⟩
    change a < (t+1)^2
    nlinarith

theorem follows {D : ℕ → Prop} (h : REPred D) : ∃ C : ℕ, ∀ N : ℕ,
    ∃ b, N ≤ b ∧ b ≤ N + C * (N.sqrt + 1) ∧
      ∀ a : ℕ, b ≤ a → a ≤ b + 2*N.sqrt → (V a ↔ D a) := by
  have h' : REPred (fun z : ℕ × ℕ => D z.2) := Partrec.comp h Computable.snd
  obtain ⟨f,_,_,hf⟩ := track h'
  obtain ⟨C,hC⟩ := near (f 0)
  refine ⟨C,fun N => ?_⟩
  obtain ⟨b,hb,hb',ha⟩ := hC N
  exact ⟨b,hb,hb',fun a h₁ h₂ => hf 0 a (ha a h₁ h₂)⟩

theorem predictor_intervals :
    ∃ G : Program, ∀ (S : Set ℤ) {i j k : ℤ}, i ∈ S → j ∈ S → k ∈ S →
      i ≠ j → i ≠ k → j ≠ k →
      (∀ n : ℕ, locallyExact G S n) ∧
      ∀ D : ℕ → Prop, ComputablePred D → ∃ C : ℕ, ∀ N : ℕ,
        (∃ b, N ≤ b ∧ b ≤ N + C * (N.sqrt + 1) ∧
          ∀ a : ℕ, b ≤ a → a ≤ b + 2*N.sqrt → (realized G S a ↔ D a)) ∧
        (∃ b, N ≤ b ∧ b ≤ N + C * (N.sqrt + 1) ∧
          ∀ a : ℕ, b ≤ a → a ≤ b + 2*N.sqrt → (realized G S a ↔ ¬D a)) := by
  obtain ⟨G,hG⟩ := universal_fixed_marks V_re
  refine ⟨G,?_⟩
  intro S i j k hi hj hk hij hik hjk
  have hg := hG S hi hj hk hij hik hjk
  refine ⟨fun n => (hg n).1,?_⟩
  intro D hD
  obtain ⟨C,hC⟩ := follows hD.to_re
  obtain ⟨E,hE⟩ := follows hD.not.to_re
  refine ⟨max C E,fun N => ?_⟩
  obtain ⟨b,hb,hb',h⟩ := hC N
  obtain ⟨c,hc,hc',g⟩ := hE N
  exact ⟨⟨b,hb,hb'.trans (Nat.add_le_add_left (Nat.mul_le_mul_right _
      (le_max_left C E)) _),fun a ha ha' => (hg a).2.trans (h a ha ha')⟩,
    ⟨c,hc,hc'.trans (Nat.add_le_add_left (Nat.mul_le_mul_right _
      (le_max_right C E)) _),fun a ha ha' => (hg a).2.trans (g a ha ha')⟩⟩

end ManinBilinear.MarkedPrediction
