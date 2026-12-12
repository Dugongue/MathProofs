import Mathproof.ManinFixedMarks
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Choose

/-!
# Compatible degree-one solutions at every finite modulus

Section 3 of SharpSixRetractions uses degree three at the prime two and
degree two at all odd primes. Here a single pair of integer coefficient
sequences implements that choice simultaneously for any integral bilinear
system with two such witnesses. Every representative has degree one over
the integers. Its quadratic error is a multiple of the modulus, and the
representatives agree after reduction along every divisibility relation.

This is the arithmetic assertion only.
-/

namespace ManinBilinear.FixedMarks

open FixedImage

private structure Selects (m : ℕ) (u v : ℤ) : Prop where
  degree : 2*u + 3*v = 1
  evenPart : ∀ k : ℕ, (2 : ℤ)^k ∣ (m : ℤ) → (2 : ℤ)^k ∣ u
  oddPart : ∀ d : ℤ, IsCoprime 2 d → d ∣ (m : ℤ) → d ∣ v

private theorem split_modulus (m : ℕ) (hm : 0 < m) :
    ∃ (k : ℕ) (d : ℤ), IsCoprime 2 d ∧ (m : ℤ) = 2^k*d := by
  obtain ⟨k,d,⟨j,hj⟩,he⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  refine ⟨k,d,⟨-(j : ℤ),1,?_⟩,?_⟩
  · rw [hj]
    push_cast
    ring
  · exact_mod_cast he

private theorem choose_pair (m : ℕ) : ∃ u v, 0 < m → Selects m u v := by
  by_cases hm : 0 < m
  · obtain ⟨k,d,hd,he⟩ := split_modulus m hm
    have h23 : IsCoprime (2 : ℤ) 3 := ⟨-1,1,by decide⟩
    have hc : IsCoprime ((2 : ℤ)^(k+1)) (3*d) := (h23.mul_right hd).pow_left
    obtain ⟨a,b,hab⟩ := hc
    refine ⟨2^k*a,d*b,fun _ => ⟨?_,?_,?_⟩⟩
    · rw [pow_succ] at hab
      linear_combination hab
    · intro l hl
      rw [he] at hl
      exact dvd_mul_of_dvd_left ((hd.pow_left (m := l)).dvd_of_dvd_mul_right hl) _
    · intro r hr h
      rw [he] at h
      exact dvd_mul_of_dvd_left ((hr.symm.pow_right (n := k)).dvd_of_dvd_mul_left h) _
  · exact ⟨0,0,fun h => (hm h).elim⟩

private theorem Selects.restrict {m n : ℕ} {u v : ℤ} (h : Selects n u v) (hd : m ∣ n) :
    Selects m u v := by
  have hd' : (m : ℤ) ∣ (n : ℤ) := Int.natCast_dvd_natCast.mpr hd
  exact ⟨h.degree,fun k hk => h.evenPart k (dvd_trans hk hd'),
    fun d h₂ hk => h.oddPart d h₂ (dvd_trans hk hd')⟩

private theorem Selects.cross {m : ℕ} {u v a b : ℤ} (h : Selects m u v)
    (h' : Selects m a b) (hm : 0 < m) : (m : ℤ) ∣ u*b := by
  obtain ⟨k,d,hd,he⟩ := split_modulus m hm
  have hu := h.evenPart k (by rw [he]; exact dvd_mul_right _ _)
  have hb := h'.oddPart d hd (by rw [he]; exact dvd_mul_left _ _)
  rw [he]
  exact mul_dvd_mul hu hb

private theorem Selects.unique_mod {m : ℕ} {u v a b : ℤ} (h : Selects m u v)
    (h' : Selects m a b) (hm : 0 < m) :
    (m : ℤ) ∣ u-a ∧ (m : ℤ) ∣ v-b := by
  have hz := dvd_sub (h.cross h' hm) (h'.cross h hm)
  have hu : u-a = 3*(u*b-a*v) := by linear_combination a * h.degree - u * h'.degree
  have hv : v-b = -2*(u*b-a*v) := by linear_combination b * h.degree - v * h'.degree
  rw [hu,hv]
  exact ⟨dvd_mul_of_dvd_right hz _,dvd_mul_of_dvd_right hz _⟩

/-- Universal integer coefficients. The vanishing mixed term is essential
since the two integral solutions need not be orthogonal. -/
theorem coherent_coefficients :
    ∃ u v : ℕ → ℤ,
      (∀ m : ℕ, 0 < m → 2*u m + 3*v m = 1 ∧ (m : ℤ) ∣ u m * v m) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n →
        (m : ℤ) ∣ u n - u m ∧ (m : ℤ) ∣ v n - v m := by
  choose u v h using choose_pair
  exact ⟨u,v,fun m hm => ⟨(h m hm).degree,(h m hm).cross (h m hm) hm⟩,
    fun m n hm hn hd => ((h n hn).restrict hd).unique_mod (h m hm) hm⟩

section Bilinear

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]


/-- A representative of each finite residue class is chosen in the
original lattice. Agreement modulo m means that the difference is an
integer multiple of m in the lattice. -/
def Compatible (B : V →ₗ[ℤ] V →ₗ[ℤ] W) (L : V →ₗ[ℤ] ℤ) : Prop :=
  ∃ X : ℕ → V,
    (∀ m : ℕ, 0 < m → L (X m) = 1 ∧ ∃ z, B (X m) (X m) = (m : ℤ) • z) ∧
    ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z

theorem compatible_of_two_three (B : V →ₗ[ℤ] V →ₗ[ℤ] W) (L : V →ₗ[ℤ] ℤ)
    {x y : V} (hx : B x x = 0) (hy : B y y = 0) (h₂ : L x = 2) (h₃ : L y = 3) :
    Compatible B L := by
  obtain ⟨u,v,h,hc⟩ := coherent_coefficients
  refine ⟨fun m => u m • x + v m • y,?_,?_⟩
  · intro m hm
    obtain ⟨he,a,ha⟩ := h m hm
    constructor
    · rw [map_add,map_smul,map_smul,h₂,h₃,smul_eq_mul,smul_eq_mul,mul_comm (u m),mul_comm (v m)]
      exact he
    · refine ⟨a • (B x y + B y x),?_⟩
      simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
        hx,hy,smul_zero,zero_add,add_zero,smul_smul,smul_add,mul_comm (v m) (u m),ha]
      exact add_comm _ _
  · intro m n hm hn hd
    obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := hc m n hm hn hd
    refine ⟨a • x + b • y,?_⟩
    rw [add_sub_add_comm,← sub_smul,← sub_smul,ha,hb,smul_add,smul_smul,smul_smul]

end Bilinear

theorem compatible_marks (G : Program) (j : ℕ) : Compatible (system G) (mark G j) := by
  obtain ⟨x,hx,h₂⟩ := large G j 2 (by decide)
  obtain ⟨y,hy,h₃⟩ := large G j 3 (by decide)
  exact compatible_of_two_three (system G) (mark G j) hx hy h₂ h₃

theorem compatible_spectrum {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, (∀ j, Function.Surjective (mark G j)) ∧
      (∀ j : ℕ, Compatible (system G) (mark G j)) ∧
      ∀ n d, realizes G n d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ R n := by
  obtain ⟨G,hp,hr⟩ := realization h
  exact ⟨G,hp,compatible_marks G,hr⟩

end ManinBilinear.FixedMarks
