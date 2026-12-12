import Mathproof.ManinCompatibleMarks
import Mathlib.Data.Int.ModEq

/-!
# Simultaneous degree profiles for integral quadratic cones

Three distinct markings recover the three visible coordinates. Congruences
at every positive modulus already imply an integral moment representation,
even if the witnesses at different moduli were chosen independently. This
representation upgrades to compatible witnesses with all degrees exact.

The integral criterion differs only at leading coefficient 1 or −1.
There the remaining condition is precisely the original gate system with
input given by the product of the first two coordinates.
-/

namespace ManinBilinear.FixedMarks

open FixedImage

private theorem determined {a b : ℤ} (h : ∀ m : ℤ, m ≠ 0 → a ≡ b [ZMOD m]) :
    a = b := by
  let n := (b-a).natAbs
  have hm : ((n+1 : ℕ) : ℤ) ≠ 0 := by omega
  have hd : n+1 ∣ n := Int.natCast_dvd.mp (h _ hm).dvd
  have : n = 0 := by
    by_contra hne
    have := Nat.le_of_dvd (Nat.pos_of_ne_zero hne) hd
    omega
  exact (sub_eq_zero.mp (Int.natAbs_eq_zero.mp this)).symm

private theorem reconstruct {D : ℤ} (hn : D ≠ 0) (x : ℤ → ℤ) (c : ℤ)
    (h : ∀ m : ℤ, m ≠ 0 → D*x m ≡ c [ZMOD m]) :
    ∃ a : ℤ, ∀ m : ℤ, m ≠ 0 → x (D*m) ≡ a [ZMOD m] := by
  obtain ⟨a,ha⟩ := (h D hn).dvd_iff.mp (dvd_mul_right _ _)
  refine ⟨a,fun m hm => Int.ModEq.mul_left_cancel' hn ?_⟩
  rw [← ha]
  exact h _ (mul_ne_zero hn hm)

private theorem moment_recovery (G : Program) (S : Set ℤ) (d : ℤ → ℤ)
    {i j k : ℤ} (hi : i ∈ S) (hj : j ∈ S) (hk : k ∈ S)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (h : ∀ m : ℕ, 0 < m → ∃ x : Ambient G,
        (∀ r ∈ S, mark G r x ≡ d r [ZMOD (m : ℤ)]) ∧
        ∃ z, system G x x = (m : ℤ) • z) :
    ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
      ∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r := by
  have get (m : ℤ) : ∃ x : Ambient G, m ≠ 0 →
      (∀ r ∈ S, mark G r x ≡ d r [ZMOD m]) ∧
      x.1*x.2.2.1 ≡ x.2.1*x.2.1 [ZMOD m] ∧
      x.1*x.2.2.2.1 ≡ x.2.2.1*x.2.2.1 [ZMOD m] := by
    by_cases hm : m = 0
    · exact ⟨0,fun hn => (hn hm).elim⟩
    obtain ⟨x,hx,z,hz⟩ := h m.natAbs (Int.natAbs_pos.mpr hm)
    have e₁ : x.1*x.2.2.1 - x.2.1*x.2.1 = (m.natAbs : ℤ) * z.1 :=
      congrArg Prod.fst hz
    have e₂ : x.1*x.2.2.2.1 - x.2.2.1*x.2.2.1 = (m.natAbs : ℤ) * z.2.1 :=
      congrArg (fun q : Out G => q.2.1) hz
    exact ⟨x,fun _ => ⟨fun r hr => Int.modEq_natAbs.mp (hx r hr),
      Int.modEq_natAbs.mp (Int.modEq_iff_dvd.mpr ⟨z.1,e₁⟩).symm,
      Int.modEq_natAbs.mp (Int.modEq_iff_dvd.mpr ⟨z.2.1,e₂⟩).symm⟩⟩
  choose X hX using get
  let D := 2*(i-j)*(i-k)*(j-k)
  have hn : D ≠ 0 := mul_ne_zero (mul_ne_zero
    (mul_ne_zero (by decide) (sub_ne_zero.mpr hij)) (sub_ne_zero.mpr hik)) (sub_ne_zero.mpr hjk)
  have row (p q r : ℤ) (f : Ambient G → ℤ)
      (he : ∀ x, D*f x = p * mark G i x + q * mark G j x + r * mark G k x) :
      ∃ a : ℤ, ∀ m : ℤ, m ≠ 0 → f (X (D*m)) ≡ a [ZMOD m] := by
    apply reconstruct hn (fun m => f (X m)) (p*d i + q*d j + r*d k)
    intro m hm
    rw [he]
    have e := (hX m hm).1
    exact (((e i hi).mul_left p).add ((e j hj).mul_left q)).add ((e k hk).mul_left r)
  have formula (x : Ambient G) (r : ℤ) :
      mark G r x = (1+r^2)*x.1 - 2*r*x.2.1 + x.2.2.1 := rfl
  obtain ⟨a,ha⟩ := row (2*(j-k)) (2*(k-i)) (2*(i-j)) (fun x => x.1)
    (by intro x; simp only [D,formula]; ring)
  obtain ⟨t,ht⟩ := row ((j+k)*(j-k)) ((k+i)*(k-i)) ((i+j)*(i-j)) (fun x => x.2.1)
    (by intro x; simp only [D,formula]; ring)
  obtain ⟨u,hu⟩ := row (2*(j*k-1)*(j-k)) (2*(k*i-1)*(k-i))
    (2*(i*j-1)*(i-j)) (fun x => x.2.2.1) (by intro x; simp only [D,formula]; ring)
  have e₁ : a*u = t*t := by
    apply determined
    intro m hm
    have e := (hX _ (mul_ne_zero hn hm)).2.1.of_mul_left D
    exact ((ha m hm).mul (hu m hm)).symm.trans (e.trans ((ht m hm).mul (ht m hm)))
  have e₂ (m : ℤ) (hm : m ≠ 0) : a*(X (D*m)).2.2.2.1 ≡ u*u [ZMOD m] := by
    have e := (hX _ (mul_ne_zero hn hm)).2.2.of_mul_left D
    exact ((ha m hm).symm.mul_right _).trans (e.trans ((hu m hm).mul (hu m hm)))
  have hw : a ∣ u*u := by
    by_cases hz : a = 0
    · have he : 0 = u*u := determined (fun m hm => by simpa only [hz,zero_mul] using e₂ m hm)
      rw [← he]
      exact dvd_zero _
    exact (e₂ a hz).dvd_iff.mp (dvd_mul_right _ _)
  obtain ⟨w,hw⟩ := hw
  refine ⟨a,t,u,w,e₁,hw.symm,fun r hr => determined ?_⟩
  intro m hm
  have e := ((hX _ (mul_ne_zero hn hm)).1 r hr).of_mul_left D
  exact ((((ha m hm).mul_left (1+r^2)).sub ((ht m hm).mul_left (2*r))).add
    (hu m hm)).symm.trans e

theorem integral_profile (G : Program) (S : Set ℤ) (d : ℤ → ℤ) :
    (∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = d r) ↔
    ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
      (∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r) ∧
      (a*a = 1 → ∃ f : ℕ → ℤ, f 0 = a*t ∧
        ∀ g ∈ G, g.Holds (id : ℤ → ℤ) f) := by
  constructor
  · rintro ⟨⟨a,t,u,w,x⟩,h,hd⟩
    have e : form G x x - (a*a,a*a,a*t,0) = 0 :=
      congrArg (fun q : Out G => q.2.2) h
    refine ⟨a,t,u,w,sub_eq_zero.mp (congrArg Prod.fst h),
      sub_eq_zero.mp (congrArg (fun q : Out G => q.2.1) h),hd,fun ha => ?_⟩
    rw [ha] at e
    exact (first G (a*t)).mp ⟨x,sub_eq_zero.mp e⟩
  · rintro ⟨a,t,u,w,he,hf,hd,hg⟩
    have hf' : ∃ x, form G x x = (a*a,a*a,a*t,0) := by
      by_cases ha : a*a = 1
      · rw [ha]
        exact (first G (a*t)).mpr (hg ha)
      by_cases hz : a = 0
      · subst a
        exact ⟨0,by simp; rfl⟩
      have hp := mul_self_pos.mpr hz
      exact full G (a*a) (by omega) (a*a,a*t,0)
    obtain ⟨x,hx⟩ := hf'
    refine ⟨(a,t,u,w,x),?_,hd⟩
    change equations G _ _ = _
    simp [equations,he,hf,hx]

private theorem coherent_profile (G : Program) (S : Set ℤ) (d : ℤ → ℤ)
    (h : ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
      ∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r) :
    ∃ X : ℕ → Ambient G,
      (∀ m : ℕ, 0 < m → (∀ r ∈ S, mark G r (X m) = d r) ∧
        ∃ z, system G (X m) (X m) = (m : ℤ) • z) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z := by
  obtain ⟨a,t,u,w,he,hf,hd⟩ := h
  have lift (b : ℤ) (hb : 2 ≤ b) :
      ∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = b*d r := by
    apply (integral_profile G S (fun r => b*d r)).mpr
    refine ⟨b*a,b*t,b*u,b*w,?_,?_,?_,?_⟩
    · linear_combination b^2*he
    · linear_combination b^2*hf
    · intro r hr
      linear_combination b * hd r hr
    · intro hh
      have ha : b*a = 1 ∨ b*a = -1 := sq_eq_one_iff.mp (by rw [sq]; exact hh)
      rcases (show a ≤ -1 ∨ a = 0 ∨ 1 ≤ a by omega) with h | h | h <;>
        rcases ha with h' | h' <;> nlinarith
  obtain ⟨x,hx,h₂⟩ := lift 2 (by decide)
  obtain ⟨y,hy,h₃⟩ := lift 3 (by decide)
  obtain ⟨p,q,h,hc⟩ := coherent_coefficients
  refine ⟨fun m => p m • x + q m • y,?_,?_⟩
  · intro m hm
    obtain ⟨e,k,hk⟩ := h m hm
    constructor
    · intro r hr
      rw [map_add,map_smul,map_smul,h₂ r hr,h₃ r hr,smul_eq_mul,smul_eq_mul]
      linear_combination d r * e
    · refine ⟨k • (system G y x + system G x y),?_⟩
      simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
        hx,hy,smul_zero,zero_add,add_zero,smul_smul,smul_add,mul_comm (q m) (p m),hk]
  · intro m n hm hn hmn
    obtain ⟨⟨v,hv⟩,⟨z,hz⟩⟩ := hc m n hm hn hmn
    refine ⟨v • x + z • y,?_⟩
    rw [add_sub_add_comm,← sub_smul,← sub_smul,hv,hz,smul_add,smul_smul,smul_smul]

/-- At three or more distinct marks, modular solvability already gives
coherent witnesses with exact degrees. Only the integral test can depend
on the choice of program. -/
theorem profile_classification (G : Program) (S : Set ℤ) (d : ℤ → ℤ)
    {i j k : ℤ} (hi : i ∈ S) (hj : j ∈ S) (hk : k ∈ S)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    ((∀ m : ℕ, 0 < m → ∃ x : Ambient G,
        (∀ r ∈ S, mark G r x ≡ d r [ZMOD (m : ℤ)]) ∧
        ∃ z, system G x x = (m : ℤ) • z) ↔
      ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
        ∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r) ∧
    ((∃ X : ℕ → Ambient G,
        (∀ m : ℕ, 0 < m → (∀ r ∈ S, mark G r (X m) = d r) ∧
          ∃ z, system G (X m) (X m) = (m : ℤ) • z) ∧
        ∀ m n : ℕ, 0 < m → 0 < n → m ∣ n → ∃ z, X n - X m = (m : ℤ) • z) ↔
      ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
        ∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r) ∧
    ((∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = d r) ↔
      ∃ a t u w : ℤ, a*u = t*t ∧ a*w = u*u ∧
        (∀ r ∈ S, (1+r^2)*a - 2*r*t + u = d r) ∧
        (a*a = 1 → ∃ f : ℕ → ℤ, f 0 = a*t ∧
          ∀ g ∈ G, g.Holds (id : ℤ → ℤ) f)) := by
  have forward := moment_recovery G S d hi hj hk hij hik hjk
  have backward := coherent_profile G S d
  have forget : ∀ X : ℕ → Ambient G,
      (∀ m : ℕ, 0 < m → (∀ r ∈ S, mark G r (X m) = d r) ∧
        ∃ z, system G (X m) (X m) = (m : ℤ) • z) →
      ∀ m : ℕ, 0 < m → ∃ x : Ambient G,
        (∀ r ∈ S, mark G r x ≡ d r [ZMOD (m : ℤ)]) ∧
        ∃ z, system G x x = (m : ℤ) • z :=
    fun X h m hm => ⟨X m,fun r hr => by rw [(h m hm).1 r hr],(h m hm).2⟩
  refine ⟨⟨forward,?_⟩,⟨?_,backward⟩,integral_profile G S d⟩
  · intro h
    obtain ⟨X,hX,_⟩ := backward h
    exact forget X hX
  · rintro ⟨X,hX,_⟩
    exact forward (forget X hX)

/-- The marks themselves may be fixed once and for all. For the prescribed
profile of a translated parabola, coherent local representatives always
exist while integral solvability realizes any recursively enumerable set. -/
theorem universal_fixed_marks {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, ∀ (S : Set ℤ) {i j k : ℤ}, i ∈ S → j ∈ S → k ∈ S →
      i ≠ j → i ≠ k → j ≠ k → ∀ n : ℕ,
      (∃ X : ℕ → Ambient G,
        (∀ m : ℕ, 0 < m → (∀ r ∈ S, mark G r (X m) = 1+(r-n)^2) ∧
          ∃ z, system G (X m) (X m) = (m : ℤ) • z) ∧
        ∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z) ∧
      ((∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = 1+(r-n)^2) ↔ R n) := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨G,?_⟩
  intro S i j k hi hj hk hij hik hjk n
  have shape (r : ℤ) (_ : r ∈ S) :
      (1+r^2)*1 - 2*r*n + (n : ℤ)^2 = 1+(r-n)^2 := by ring
  constructor
  · exact coherent_profile G S (fun r => 1+(r-n)^2)
      ⟨1,n,(n : ℤ)^2,(n : ℤ)^4,by ring,by ring,shape⟩
  constructor
  · rintro ⟨x,hx,hd⟩
    have e (r : ℤ) (hr : r ∈ S) :
        (1+r^2)*x.1 - 2*r*x.2.1 + x.2.2.1 = 1+(r-n)^2 := hd r hr
    have hn : mark G n x = 1 := by
      change (1+(n : ℤ)^2)*x.1 - 2*n*x.2.1 + x.2.2.1 = 1
      apply mul_left_cancel₀ (mul_ne_zero
        (mul_ne_zero (sub_ne_zero.mpr hij) (sub_ne_zero.mpr hik)) (sub_ne_zero.mpr hjk))
      linear_combination
        (n-j)*(n-k)*(j-k)*e i hi + (n-k)*(n-i)*(k-i)*e j hj + (n-i)*(n-j)*(i-j)*e k hk
    obtain ⟨y,hy⟩ := (unit_iff G n).mp ⟨x,hx,hn⟩
    exact (hG n).mpr ((first G n).mp ⟨y,hy⟩)
  · intro hn
    apply (integral_profile G S (fun r => 1+(r-n)^2)).mpr
    refine ⟨1,n,(n : ℤ)^2,(n : ℤ)^4,by ring,by ring,shape,fun _ => ?_⟩
    rw [one_mul]
    exact (hG n).mp hn

end ManinBilinear.FixedMarks
