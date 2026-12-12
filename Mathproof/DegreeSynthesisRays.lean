import Mathproof.DegreeSynthesisSpan
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.LinearAlgebra.Finsupp.Span

/-!
# One coherent lift for all homogeneous equations

An integral combination of degree one suffices to choose a single system
of compatible representatives of exact degree one. For each prime there
is a fixed generator whose multiples represent this system at every power
of that prime. Thus every congruence-preserving integer test that vanishes
on the generating rays vanishes on the system modulo every modulus.

This includes homogeneous polynomial equations of any degree in lattice
coordinates, all at once. The representatives do not depend on the
equations. The generating set may be infinite.
-/

namespace IntegralCone

open Finsupp

variable {V : Type*} [AddCommGroup V]

private noncomputable def evaluate (S : Set V) : (S →₀ ℤ) →ₗ[ℤ] V :=
  linearCombination ℤ (fun i : S => i.1)

private noncomputable def concentrate (S : Set V) :
    (S →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ) →ₗ[ℤ] (S → V) :=
  (AddMonoidHom.mk' (fun c : S →₀ ℤ =>
    (AddMonoidHom.mk' (fun d : S →₀ ℤ => fun i : S =>
      c i • (evaluate S d - d i • i.1))
      (by
        intro d e
        funext i
        simp only [map_add,add_apply,add_smul,Pi.add_apply,add_sub_add_comm,smul_add])).toIntLinearMap)
    (by
      intro c d
      apply LinearMap.ext
      intro e
      funext i
      exact add_smul (c i) (d i) (evaluate S e - e i • i.1))).toIntLinearMap

private theorem on_basis (S : Set V) (i : S) (a : ℤ) :
    concentrate S (single i a) (single i a) = 0 := by
  classical
  funext j
  change single i a j • (evaluate S (single i a) - single i a j • j.1) = 0
  by_cases h : i = j
  · subst i
    simp [evaluate]
  · simp [single_eq_of_ne (Ne.symm h)]

private theorem unit_index (L : V →ₗ[ℤ] ℤ) (S : Set V)
    (c : S →₀ ℤ) (h : L (evaluate S c) = 1) {p : ℕ} (hp : p.Prime) :
    ∃ i : S, ¬(p : ℤ) ∣ c i := by
  by_contra! hn
  have hd : (p : ℤ) ∣ L (evaluate S c) := by
    rw [evaluate,linearCombination_apply,Finsupp.sum,map_sum]
    apply Finset.dvd_sum
    intro i _
    rw [map_smul,smul_eq_mul]
    exact dvd_mul_of_dvd_left (hn i) _
  rw [h,Int.natCast_dvd] at hd
  exact hp.not_dvd_one hd

private theorem cancel_unit {a b : ℤ} {x y : V}
    (h : IsCoprime a b) (he : a • x = b • y) : ∃ z : V, x = b • z := by
  obtain ⟨u,v,hv⟩ := h
  refine ⟨u • y + v • x,?_⟩
  calc
    x = (u*a + v*b) • x := by rw [hv,one_smul]
    _ = u • (a • x) + v • (b • x) := by rw [add_smul,smul_smul,smul_smul]
    _ = b • (u • y + v • x) := by rw [he,smul_add,smul_comm u b,smul_comm v b]

private theorem prime_rays (L : V →ₗ[ℤ] ℤ) (S : Set V)
    (C : ℕ → S →₀ ℤ)
    (h : ∀ m : ℕ, 0 < m → L (evaluate S (C m)) = 1 ∧
      ∃ w, concentrate S (C m) (C m) = (m : ℤ) • w)
    (hc : ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, C n - C m = (m : ℤ) • z)
    (p : ℕ) (hp : p.Prime) :
    ∃ x ∈ S, ∀ k m : ℕ, 0 < m → p^k ∣ m →
      ∃ (c : ℤ) (z : V), evaluate S (C m) = c • x + (p : ℤ)^k • z := by
  obtain ⟨i,hi⟩ := unit_index L S (C p) (h p hp.pos).1 hp
  refine ⟨i.1,i.2,fun k m hm hd => ?_⟩
  by_cases hk : k = 0
  · subst k
    exact ⟨0,evaluate S (C m),by simp⟩
  obtain ⟨z,hz⟩ := hc p m hp.pos hm (dvd_trans (dvd_pow_self p hk) hd)
  have hmod : C p i ≡ C m i [ZMOD (p : ℤ)] :=
    Int.modEq_iff_dvd.mpr ⟨z i,congrArg (fun f : S →₀ ℤ => f i) hz⟩
  have hcop : IsCoprime (p : ℤ) (C m i) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs_gcd_natAbs,Int.natAbs_natCast]
    exact hp.coprime_iff_not_dvd.mpr
      (fun hv => hi (hmod.dvd_iff.mpr (Int.natCast_dvd.mpr hv)))
  obtain ⟨w,hw⟩ := (h m hm).2
  have he : C m i • (evaluate S (C m) - C m i • i.1) = (m : ℤ) • w i :=
    congrFun hw i
  obtain ⟨q,hq⟩ : (p : ℤ)^k ∣ (m : ℤ) := by exact_mod_cast hd
  rw [hq,← smul_smul] at he
  obtain ⟨t,ht⟩ := cancel_unit hcop.symm.pow_right he
  exact ⟨C m i,t,by rw [← ht,add_sub_cancel]⟩

theorem universal_ray_lifting {V : Type*} [AddCommGroup V]
    (L : V →ₗ[ℤ] ℤ) (S : Set V) :
    (∃ z ∈ Submodule.span ℤ S, L z = 1) ↔
    ∃ X : ℕ → V,
      (∀ m : ℕ, 0 < m → X m ∈ Submodule.span ℤ S ∧ L (X m) = 1) ∧
      (∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z) ∧
      (∀ p : ℕ, p.Prime → ∃ x ∈ S, ∀ k m : ℕ, 0 < m → p^k ∣ m →
        ∃ (c : ℤ) (z : V), X m = c • x + (p : ℤ)^k • z) ∧
      ∀ F : V → ℤ, (∀ x ∈ S, ∀ c : ℤ, F (c • x) = 0) →
        (∀ (x y : V) (b : ℤ), F (x + b • y) ≡ F x [ZMOD b]) →
        ∀ m : ℕ, 0 < m → (m : ℤ) ∣ F (X m) := by
  constructor
  · rintro ⟨z,hz,hL⟩
    obtain ⟨c,hc⟩ := (Finsupp.mem_span_iff_linearCombination ℤ S z).mp hz
    let T : Set (S →₀ ℤ) := {single i a | (i : S) (a : ℤ)}
    have ht : ∀ d ∈ T, concentrate S d d = 0 := by
      rintro _ ⟨i,a,rfl⟩
      exact on_basis S i a
    have hc' : c ∈ Submodule.span ℤ T := by
      unfold T
      rw [Finsupp.span_single_eq_top]
      exact Submodule.mem_top
    obtain ⟨C,hC,hcompat⟩ := (coherent_span_iff (concentrate S)
      (L.comp (evaluate S)) T ht 1).mp ⟨c,hc',(congrArg L hc).trans hL⟩
    have rays := prime_rays L S C (fun m hm => (hC m hm).2) hcompat
    refine ⟨fun m => evaluate S (C m),?_,?_,rays,?_⟩
    · intro m hm
      exact ⟨(Finsupp.mem_span_iff_linearCombination ℤ S _).mpr ⟨C m,rfl⟩,(hC m hm).2.1⟩
    · intro m n hm hn hd
      obtain ⟨v,hv⟩ := hcompat m n hm hn hd
      exact ⟨evaluate S v,by rw [← map_sub,hv,map_smul]⟩
    · intro F hF hmod m hm
      rw [Int.natCast_dvd,Nat.dvd_iff_prime_pow_dvd_dvd]
      intro p k hp hd
      obtain ⟨x,hx,h⟩ := rays p hp
      obtain ⟨b,v,hv⟩ := h k m hm hd
      have e := hmod (b • x) v ((p : ℤ)^k)
      rw [hF x hx b,Int.modEq_zero_iff_dvd] at e
      rw [← hv] at e
      rw [← Int.natCast_dvd,Nat.cast_pow]
      exact e
  · rintro ⟨X,hX,_⟩
    exact ⟨X 1,hX 1 (by decide)⟩

end IntegralCone
