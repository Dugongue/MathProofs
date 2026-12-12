import Mathproof.DegreeSynthesisProfiles

/-!
# Two fixed markings and the exact finite exception set

A third observation determines the entire quadratic degree profile.
With only two observations the leading coefficient can have a second
value. For translated unit profiles, the fourth moment restricts every
second value to a finite arithmetic list, uniformly in the gate system.

Write D = 4 + (i − j)² and e = 2n − i − j. The only possible extra
solution has leading coefficient a = e² / D and first moment
t = ((i + j)a + e) / 2. It exists precisely when a and t are integers,
a ≥ 2 and a³ divides t⁴. These conditions force e² to divide D³.
-/

namespace ManinBilinear.FixedMarks

open FixedImage

private theorem fourth_bound {a t u w s D e : ℤ}
    (hu : a*u = t*t) (hw : a*w = u*u)
    (hd : 4*u + s^2*a - 4*s*t = D) (he : a*D = e^2) :
    e^2 ∣ D^3 := by
  have htu : a ∣ u*t := by
    apply (Int.pow_dvd_pow_iff (n := 2) (by decide)).mp
    refine ⟨w*u,?_⟩
    rw [mul_pow,sq u,sq t,← hw,← hu]
    ring
  obtain ⟨z,hz⟩ := htu
  have hd' : a ∣ D^2 := by
    refine ⟨16*w + s^4*a + 24*s^2*u - 32*s*z - 8*s^3*t,?_⟩
    rw [← hd]
    linear_combination -16*hw - 16*s^2*hu - 32*s*hz
  rw [← he,pow_succ]
  exact mul_dvd_mul hd' dvd_rfl

private theorem alternatives {a t u w i j n : ℤ} (hij : i ≠ j)
    (hu : a*u = t*t) (hw : a*w = u*u)
    (hi : (1+i^2)*a - 2*i*t + u = 1+(i-n)^2)
    (hj : (1+j^2)*a - 2*j*t + u = 1+(j-n)^2) :
    (a = 1 ∧ t = n ∧ u = n^2) ∨
    ((2*n-i-j)^2 ∣ (4+(i-j)^2)^3 ∧ 2 ≤ a ∧
      a*(4+(i-j)^2) = (2*n-i-j)^2 ∧
      2*t = (i+j)*a + (2*n-i-j) ∧ a^3 ∣ t^4) := by
  have ht : 2*t = (i+j)*a + (2*n-i-j) := by
    apply mul_left_cancel₀ (sub_ne_zero.mpr hij)
    linear_combination hj - hi
  have hf : (a-1)*(a*(4+(i-j)^2) - (2*n-i-j)^2) = 0 := by
    linear_combination 4*a*hi - 4*hu - (2*t+(i+j)*a+(2*n-i-j)-4*i*a)*ht
  by_cases ha1 : a = 1
  · left
    subst a
    have ht' : t = n := by linarith
    subst t
    exact ⟨rfl,rfl,by simpa [sq] using hu⟩
  right
  have he' := sub_eq_zero.mp ((mul_eq_zero.mp hf).resolve_left (sub_ne_zero.mpr ha1))
  have hd : 4*u + (i+j)^2*a - 4*(i+j)*t = 4+(i-j)^2 := by
    linear_combination 4*hi + (2*i-2*j)*ht - he'
  have ha0 : a ≠ 0 := by
    rintro rfl
    have ht0 : t = 0 := by simpa using hu.symm
    have hu0 : u = 0 := by simpa using hw.symm
    rw [ht0,hu0] at hi
    nlinarith [sq_nonneg (i-n)]
  have hpos : 0 ≤ a := by
    apply nonneg_of_mul_nonneg_left _ (show 0 < 4+(i-j)^2 by nlinarith [sq_nonneg (i-j)])
    rw [he']
    exact sq_nonneg _
  refine ⟨fourth_bound hu hw hd he',by omega,he',ht,w,?_⟩
  rw [show t^4 = (t*t)*(t*t) by ring,← hu]
  linear_combination -a^2*hw

private theorem second_solution (G : Program) {i j n a t : ℤ}
    (ha : 2 ≤ a) (he : a*(4+(i-j)^2) = (2*n-i-j)^2)
    (ht : 2*t = (i+j)*a + (2*n-i-j)) (hw : a^3 ∣ t^4) :
    ∃ x, system G x x = 0 ∧ mark G i x = 1+(i-n)^2 ∧ mark G j x = 1+(j-n)^2 := by
  have hu : a ∣ t*t := by
    apply (Int.pow_dvd_pow_iff (n := 2) (by decide)).mp
    rw [show (t*t)^2 = t^4 by ring]
    exact dvd_trans (pow_dvd_pow _ (by decide : 2 ≤ 3)) hw
  obtain ⟨u,hu⟩ := hu
  obtain ⟨w,hw⟩ := hw
  have hd : a*w = u*u := by
    apply mul_left_cancel₀ (show a^2 ≠ 0 by nlinarith)
    rw [show t^4 = (t*t)*(t*t) by ring,hu] at hw
    linear_combination -hw
  obtain ⟨x,hx⟩ := full G (a*a) (by nlinarith) (a*a,a*t,0)
  refine ⟨(a,t,u,w,x),?_,?_,?_⟩
  · change equations G _ _ = _
    simp [equations,hx,hu,hd]
  · change (1+i^2)*a - 2*i*t + u = _
    apply mul_left_cancel₀ (show 4*a ≠ 0 by omega)
    linear_combination (a-1)*he - 4*hu + (2*t+(i+j)*a+(2*n-i-j)-4*i*a)*ht
  · change (1+j^2)*a - 2*j*t + u = _
    apply mul_left_cancel₀ (show 4*a ≠ 0 by omega)
    linear_combination (a-1)*he - 4*hu + (2*t+(i+j)*a+(2*n-i-j)-4*j*a)*ht

theorem two_fixed_marks {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, ∀ i j : ℤ, i ≠ j → ∀ n : ℕ,
      (∃ X : ℕ → Ambient G,
        (∀ m : ℕ, 0 < m →
          mark G i (X m) = 1+(i-n)^2 ∧ mark G j (X m) = 1+(j-n)^2 ∧
          ∃ z, system G (X m) (X m) = (m : ℤ) • z) ∧
        ∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z) ∧
      ((∃ x, system G x x = 0 ∧ mark G i x = 1+(i-n)^2 ∧ mark G j x = 1+(j-n)^2) ↔
        R n ∨ ((2*(n : ℤ)-i-j)^2 ∣ (4+(i-j)^2)^3 ∧
          ∃ a t : ℤ, 2 ≤ a ∧ a*(4+(i-j)^2) = (2*(n : ℤ)-i-j)^2 ∧
            2*t = (i+j)*a + (2*(n : ℤ)-i-j) ∧ a^3 ∣ t^4)) := by
  obtain ⟨G,hG⟩ := universal_fixed_marks h
  refine ⟨G,fun i j hij n => ?_⟩
  obtain ⟨⟨X,hX,hc⟩,hR⟩ := hG Set.univ (i := 0) (j := 1) (k := 2)
    (Set.mem_univ _) (Set.mem_univ _) (Set.mem_univ _) (by decide) (by decide) (by decide) n
  refine ⟨⟨X,fun m hm => ⟨(hX m hm).1 i (Set.mem_univ _),
    (hX m hm).1 j (Set.mem_univ _),(hX m hm).2⟩,hc⟩,?_⟩
  constructor
  · rintro ⟨x,hx,hi,hj⟩
    have hu : x.1*x.2.2.1 - x.2.1*x.2.1 = 0 := congrArg Prod.fst hx
    have hw : x.1*x.2.2.2.1 - x.2.2.1*x.2.2.1 = 0 :=
      congrArg (fun q : Out G => q.2.1) hx
    rcases alternatives (n := n) hij (sub_eq_zero.mp hu) (sub_eq_zero.mp hw) hi hj with
      ⟨ha,ht,hu'⟩ | ⟨hd,h'⟩
    · left
      apply hR.mp
      refine ⟨x,hx,fun r _ => ?_⟩
      change (1+r^2)*x.1 - 2*r*x.2.1 + x.2.2.1 = _
      rw [ha,ht,hu']
      ring
    · exact .inr ⟨hd,x.1,x.2.1,h'⟩
  · rintro (hr | ⟨_,a,t,ha,he,ht,hw⟩)
    · obtain ⟨x,hx,hd⟩ := hR.mpr hr
      exact ⟨x,hx,hd i (Set.mem_univ _),hd j (Set.mem_univ _)⟩
    · exact second_solution G ha he ht hw

end ManinBilinear.FixedMarks
