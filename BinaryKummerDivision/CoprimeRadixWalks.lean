import Mathlib.Tactic
import Mathlib.RingTheory.Coprime.Lemmas

namespace BinaryKummer

variable {G : Type*} [AddCommGroup G]

/-- One radix register; the natural index counts backward moves. -/
inductive Walk (r : ℤ) (p : G) : G → ℕ → Prop
  | start : Walk r p 0 0
  | forward {x k} (hw : Walk r p x k) (b : ℤ) : Walk r p (r • x + b • p) k
  | backward {x k} (b : ℤ) (hw : Walk r p (r • x + b • p) k) :
      Walk r p x (k+1)

theorem cleared_walk {r : ℤ} {p x : G} {k : ℕ} (h : Walk r p x k) :
    ∃ c : ℤ, (r^k) • x = c • p := by
  induction h with
  | start => exact ⟨0, by simp⟩
  | @forward x k _ b ih =>
    obtain ⟨c,hc⟩ := ih
    refine ⟨r*c + r^k*b, ?_⟩
    rw [smul_add, ← mul_smul, mul_comm (r^k) r, mul_smul, hc,
      ← mul_smul, ← mul_smul, add_smul]
  | @backward x k b _ ih =>
    obtain ⟨c,hc⟩ := ih
    rw [smul_add, ← mul_smul, ← mul_smul] at hc
    exact ⟨c-r^k*b, by rw [pow_succ, sub_smul]; exact eq_sub_of_add_eq hc⟩

theorem endpoint_error {P z : G} (hp : Function.Injective (fun a : ℤ => a • P))
    {r m : ℤ} {k : ℕ} (hw : Walk r (P,z) (m • P,P) k) :
    (r^k) • (P-m • z) = 0 := by
  obtain ⟨c,hc⟩ := cleared_walk hw
  have h₁ : (r^k) • (m • P) = c • P := congrArg Prod.fst hc
  have h₂ : (r^k) • P = c • z := congrArg Prod.snd hc
  rw [← mul_smul] at h₁
  have he := hp h₁
  rw [smul_sub, h₂, ← mul_smul, he, sub_self]

theorem simultaneous_walks_force_division {G : Type*} [AddCommGroup G] {P z : G}
    (hp : Function.Injective (fun a : ℤ => a • P)) {m : ℤ} {i j : ℕ}
    (h₂ : Walk 2 (P,z) (m • P,P) i) (h₃ : Walk 3 (P,z) (m • P,P) j) :
    m • z = P := by
  have e₂ := endpoint_error hp h₂
  have e₃ := endpoint_error hp h₃
  have base : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  obtain ⟨a,b,hab⟩ := (base.pow_left (m := i)).pow_right (n := j)
  have hz : P-m • z = 0 := calc
    P-m • z = (1:ℤ) • (P-m • z) := by simp
    _ = (a*2^i+b*3^j) • (P-m • z) := by rw [hab]
    _ = 0 := by rw [add_smul, mul_smul, mul_smul, e₂, e₃]; simp
  exact (sub_eq_zero.mp hz).symm

end BinaryKummer
