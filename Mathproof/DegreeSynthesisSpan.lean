import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Choose

/-!
# The exact degree image of compatible isotropic representatives

Let S be any family of integral zeros of a bilinear system on the diagonal.
Every degree in its integral span is attained by a single coherent system
of zeros modulo all positive integers, with integral representatives in
the same span and the prescribed degree exactly. Thus one may use a family
with degrees 6, 10 and 15 even though no two of those degrees are coprime.

A Bézout identity alone produces unwanted mixed quadratic terms. We split
each modulus at the prime divisors of the first normalized degree. The two
resulting coefficients annihilate one another modulo the modulus even
when chosen at different levels of the divisibility order.
-/

namespace IntegralCone

private theorem split_at (a : ℤ) (m : ℕ) (hm : 0 < m) :
    ∃ r s : ℤ, (m : ℤ) = r*s ∧ (∃ k : ℕ, r ∣ a^k) ∧ IsCoprime a s := by
  induction m using induction_on_primes with
  | zero => exact (lt_irrefl _ hm).elim
  | one => exact ⟨1,1,by simp,⟨0,one_dvd _⟩,isCoprime_one_right⟩
  | prime_mul p m hp ih =>
    obtain ⟨r,s,he,⟨k,hk⟩,hs⟩ := ih (Nat.pos_of_mul_pos_left hm)
    rw [Nat.cast_mul,he]
    by_cases h : (p : ℤ) ∣ a
    · refine ⟨p*r,s,by ring,⟨k+1,?_⟩,hs⟩
      rw [pow_succ']
      exact mul_dvd_mul h hk
    · have hc : IsCoprime (p : ℤ) a := by
        rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs_gcd_natAbs,Int.natAbs_natCast]
        exact hp.coprime_iff_not_dvd.mpr (fun hd => h (Int.natCast_dvd.mpr hd))
      exact ⟨r,p*s,by ring,⟨k,hk⟩,hc.symm.mul_right hs⟩

private structure Selector (a b : ℤ) (m : ℕ) (u v : ℤ) : Prop where
  bezout : a*u + b*v = 1
  first : ∀ r : ℤ, r ∣ (m : ℤ) → (∃ k : ℕ, r ∣ a^k) → r ∣ u
  second : ∀ s : ℤ, s ∣ (m : ℤ) → IsCoprime a s → s ∣ v

private theorem select_pair {a b : ℤ} (hab : IsCoprime a b) (m : ℕ) :
    ∃ u v, 0 < m → Selector a b m u v := by
  by_cases hm : 0 < m
  · obtain ⟨r,s,he,⟨k,hk⟩,hs⟩ := split_at a m hm
    have hc := hab.mul_right hs
    have hr : IsCoprime r (b*s) :=
      (hc.pow_left (m := k)).of_isCoprime_of_dvd_left hk
    obtain ⟨x,y,hxy⟩ := hc.mul_left hr
    refine ⟨r*x,s*y,fun _ => ⟨by linear_combination hxy,?_,?_⟩⟩
    · rintro d hd ⟨l,hl⟩
      rw [he] at hd
      have hd' := (hs.pow_left (m := l)).of_isCoprime_of_dvd_left hl
      exact dvd_mul_of_dvd_left (hd'.dvd_of_dvd_mul_right hd) _
    · intro d hd had
      rw [he] at hd
      have hd' := (had.pow_left (m := k)).of_isCoprime_of_dvd_left hk
      exact dvd_mul_of_dvd_left (hd'.symm.dvd_of_dvd_mul_left hd) _
  · exact ⟨0,0,fun h => (hm h).elim⟩

private theorem Selector.cross {a b u v x y : ℤ} {m n l : ℕ}
    (h : Selector a b m u v) (g : Selector a b n x y)
    (hl : 0 < l) (hm : l ∣ m) (hn : l ∣ n) : (l : ℤ) ∣ u*y := by
  obtain ⟨r,s,he,hr,hs⟩ := split_at a l hl
  have h₁ : r ∣ (l : ℤ) := by rw [he]; exact dvd_mul_right _ _
  have h₂ : s ∣ (l : ℤ) := by rw [he]; exact dvd_mul_left _ _
  rw [he]
  exact mul_dvd_mul (h.first _ (h₁.trans (Int.natCast_dvd_natCast.mpr hm)) hr)
    (g.second _ (h₂.trans (Int.natCast_dvd_natCast.mpr hn)) hs)

/-- Compatible Bézout coefficients with vanishing cross product. -/
theorem coherent_bezout {a b : ℤ} (hab : IsCoprime a b) :
    ∃ u v : ℕ → ℤ,
      (∀ m : ℕ, 0 < m → a*u m + b*v m = 1 ∧ (m : ℤ) ∣ u m * v m) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n →
        (m : ℤ) ∣ u n - u m ∧ (m : ℤ) ∣ v n - v m := by
  choose u v h using select_pair hab
  refine ⟨u,v,fun m hm => ⟨(h m hm).bezout,
    (h m hm).cross (h m hm) hm dvd_rfl dvd_rfl⟩,?_⟩
  intro m n hm hn hd
  have hz := dvd_sub ((h n hn).cross (h m hm) hm hd dvd_rfl)
    ((h m hm).cross (h n hn) hm dvd_rfl hd)
  have hu : u n - u m = b*(u n*v m-u m*v n) := by
    linear_combination u m * (h n hn).bezout - u n * (h m hm).bezout
  have hv : v n - v m = -a*(u n*v m-u m*v n) := by
    linear_combination v m * (h n hn).bezout - v n * (h m hm).bezout
  rw [hu,hv]
  exact ⟨dvd_mul_of_dvd_right hz _,dvd_mul_of_dvd_right hz _⟩

section Patching

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]
  {B : V →ₗ[ℤ] V →ₗ[ℤ] W} {L : V →ₗ[ℤ] ℤ} {M : Submodule ℤ V}

private def Coherent (B : V →ₗ[ℤ] V →ₗ[ℤ] W) (L : V →ₗ[ℤ] ℤ)
    (M : Submodule ℤ V) (d : ℤ) : Prop :=
  ∃ X : ℕ → V,
    (∀ m : ℕ, 0 < m → X m ∈ M ∧ L (X m) = d ∧ ∃ w, B (X m) (X m) = (m : ℤ) • w) ∧
    ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z

private theorem constant_family {x : V} (hx : x ∈ M) (h : B x x = 0) :
    Coherent B L M (L x) :=
  ⟨fun _ => x,fun _ _ => ⟨hx,rfl,0,by simp [h]⟩,fun _ _ _ _ _ => ⟨0,by simp⟩⟩

private theorem scale_family {d : ℤ} (h : Coherent B L M d) (c : ℤ) :
    Coherent B L M (c*d) := by
  obtain ⟨X,hX,hc⟩ := h
  refine ⟨fun m => c • X m,?_,?_⟩
  · intro m hm
    obtain ⟨h₁,h₂,w,hw⟩ := hX m hm
    refine ⟨M.smul_mem _ h₁,by rw [map_smul,h₂,smul_eq_mul],(c*c) • w,?_⟩
    simp only [map_smul,LinearMap.smul_apply,hw,smul_smul]
    rw [← mul_assoc,mul_comm (c*c)]
  · intro m n hm hn hd
    obtain ⟨z,hz⟩ := hc m n hm hn hd
    exact ⟨c • z,by rw [← smul_sub,hz,smul_comm]⟩

private theorem scalar_difference {x y z : V} {a b m : ℤ}
    (h : x - y = m • z) (hd : m ∣ a - b) :
    ∃ t, a • x - b • y = m • t := by
  obtain ⟨k,hk⟩ := hd
  refine ⟨a • z + k • y,?_⟩
  rw [smul_add,smul_comm m a,← h,smul_smul,← hk,smul_sub,sub_smul,sub_add_sub_cancel]

private theorem patch {a b g : ℤ} (hab : IsCoprime a b)
    (hx : Coherent B L M (g*a)) (hy : Coherent B L M (g*b)) :
    Coherent B L M g := by
  obtain ⟨X,hX,hx'⟩ := hx
  obtain ⟨Y,hY,hy'⟩ := hy
  obtain ⟨u,v,h,hc⟩ := coherent_bezout hab
  refine ⟨fun m => u m • X m + v m • Y m,?_,?_⟩
  · intro m hm
    obtain ⟨h₁,h₂,w,hw⟩ := hX m hm
    obtain ⟨h₃,h₄,z,hz⟩ := hY m hm
    obtain ⟨he,k,hk⟩ := h m hm
    refine ⟨M.add_mem (M.smul_mem _ h₁) (M.smul_mem _ h₃),?_,?_⟩
    · rw [map_add,map_smul,map_smul,h₂,h₄,smul_eq_mul,smul_eq_mul]
      linear_combination g * he
    · refine ⟨((u m * u m) • w + k • B (Y m) (X m)) +
        (k • B (X m) (Y m) + (v m * v m) • z),?_⟩
      simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
        hw,hz,smul_add,smul_smul,mul_comm (v m) (u m),hk]
      rw [← mul_assoc (u m),← mul_assoc (v m),mul_comm (u m * u m),mul_comm (v m * v m)]
  · intro m n hm hn hd
    obtain ⟨h₁,h₂⟩ := hc m n hm hn hd
    obtain ⟨_,ha⟩ := hx' m n hm hn hd
    obtain ⟨_,hb⟩ := hy' m n hm hn hd
    obtain ⟨z,hz⟩ := scalar_difference ha h₁
    obtain ⟨w,hw⟩ := scalar_difference hb h₂
    exact ⟨z+w,by rw [add_sub_add_comm,hz,hw,smul_add]⟩

private theorem add_family {x y : ℤ}
    (hx : Coherent B L M x) (hy : Coherent B L M y) : Coherent B L M (x+y) := by
  let g : ℤ := Int.gcd x y
  obtain ⟨a,ha⟩ : g ∣ x := Int.gcd_dvd_left x y
  obtain ⟨b,hb⟩ : g ∣ y := Int.gcd_dvd_right x y
  by_cases hg : g = 0
  · rw [hg,zero_mul] at ha
    rwa [ha,zero_add]
  have hab : IsCoprime a b := by
    refine ⟨Int.gcdA x y,Int.gcdB x y,?_⟩
    apply mul_left_cancel₀ hg
    have e : g = x * x.gcdA y + y * x.gcdB y := Int.gcd_eq_gcd_ab x y
    linear_combination -e - x.gcdA y * ha - x.gcdB y * hb
  rw [ha] at hx
  rw [hb] at hy
  rw [ha,hb,← mul_add,mul_comm]
  exact scale_family (patch hab hx hy) _

end Patching

/-- For any set of integral zeros, the image of the generated lattice
equals the exact degrees of coherent modular zeros in that lattice. -/
theorem coherent_span_iff {V W : Type*} [AddCommGroup V] [AddCommGroup W]
    (B : V →ₗ[ℤ] V →ₗ[ℤ] W) (L : V →ₗ[ℤ] ℤ) (S : Set V)
    (hS : ∀ x ∈ S, B x x = 0) (d : ℤ) :
    (∃ z ∈ Submodule.span ℤ S, L z = d) ↔
    ∃ X : ℕ → V,
      (∀ m : ℕ, 0 < m → X m ∈ Submodule.span ℤ S ∧ L (X m) = d ∧
        ∃ w, B (X m) (X m) = (m : ℤ) • w) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z := by
  constructor
  · rintro ⟨z,hz,rfl⟩
    change Coherent B L (Submodule.span ℤ S) (L z)
    refine Submodule.span_induction
      (p := fun x _ => Coherent B L (Submodule.span ℤ S) (L x))
      (fun x hx => constant_family (Submodule.subset_span hx) (hS x hx))
      (constant_family (Submodule.zero_mem _) (by simp)) ?_ ?_ hz
    · intro x y _ _ hx hy
      rw [map_add]
      exact add_family hx hy
    · intro a x _ hx
      rw [map_smul,smul_eq_mul]
      exact scale_family hx a
  · rintro ⟨X,hX,_⟩
    exact ⟨X 1,(hX 1 (by decide)).1,(hX 1 (by decide)).2.1⟩

end IntegralCone
