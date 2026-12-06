import Mathlib.Data.Nat.Digits.Lemmas
import Mathlib.Tactic

namespace BinaryKummerFibre

variable {G : Type*} [AddCommMonoid G]

/-- Lists are stored least-significant first, the reverse of traversal order. -/
def Accept (r k m : ℕ) (P z Q : G) (ds : List ℕ) : Prop :=
  ds.length = k ∧ (∀ a ∈ ds, a < r) ∧
  Nat.ofDigits r ds • P = m • P ∧ Nat.ofDigits r ds • z = Q

private theorem padded {r k m : ℕ} (hr : 1 < r) (hm : m < r^k)
    {P z Q : G} (hz : m • z = Q) :
    Accept r k m P z Q (Nat.digitsAppend r k m) := by
  obtain ⟨hl,hb⟩ := Nat.mapsTo_digitsAppend hr k hm
  exact ⟨hl,hb,by simp [Nat.digitsAppend, Nat.ofDigits_digits],by simpa [Nat.digitsAppend, Nat.ofDigits_digits] using hz⟩

private theorem canonical {r k m : ℕ} (hr : 1 < r) (hm : m < r^k)
    {P z Q : G} (hP : Function.Injective (fun n : ℕ => n • P))
    {s : List ℕ} (hs : Accept r k m P z Q s) :
    s = Nat.digitsAppend r k m := by
  obtain ⟨hl,hb⟩ := Nat.mapsTo_digitsAppend hr k hm
  apply Nat.ofDigits_inj_of_len_eq hr (hs.1.trans hl.symm) hs.2.1 hb
  simpa [Nat.digitsAppend, Nat.ofDigits_digits] using hP hs.2.2.1

theorem unique_shortest_words (m : ℕ) (P z Q : G)
    (hP : Function.Injective (fun n : ℕ => n • P)) :
    (∃! w : List ℕ × List ℕ,
      Accept 2 (Nat.digits 2 m).length m P z Q w.1 ∧
      Accept 3 (Nat.digits 2 m).length m P z Q w.2) ↔ m • z = Q := by
  let k := (Nat.digits 2 m).length
  have hb : m < 2^k := Nat.lt_base_pow_length_digits (by decide)
  have ht : m < 3^k := lt_of_lt_of_le hb (Nat.pow_le_pow_left (by decide) k)
  constructor
  · rintro ⟨w,⟨hw,_⟩,_⟩
    have he := hP hw.2.2.1
    simpa only [he] using hw.2.2.2
  · intro hz
    refine ⟨(Nat.digitsAppend 2 k m, Nat.digitsAppend 3 k m),
      ⟨padded (by decide) hb hz, padded (by decide) ht hz⟩, ?_⟩
    rintro ⟨s,t⟩ ⟨hs,ht'⟩
    exact Prod.ext (canonical (by decide) hb hP hs) (canonical (by decide) ht hP ht')

end BinaryKummerFibre
