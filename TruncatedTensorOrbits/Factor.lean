import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Algebra.Module.Equiv.Basic

theorem multiplication_isotopy_iff {K R S : Type*} [Field K] [CommRing R] [CommRing S]
    [Algebra K R] [Algebra K S] (A B C : R ≃ₗ[K] S) :
    (∀ x y, C (x * y) = A x * B y) ↔
      ∃ (u v : Sˣ) (f : R ≃ₐ[K] S), ∀ x,
        A x = (u : S) * f x ∧ B x = (v : S) * f x ∧
        C x = ((u * v : Sˣ) : S) * f x := by
  constructor
  · intro h
    obtain ⟨z, hz⟩ := C.surjective 1
    have hu : A 1 * B z = 1 := by simpa only [← h, one_mul] using hz
    have hv : B 1 * A z = 1 := by simpa only [mul_comm (B 1), ← h, mul_one] using hz
    let u : Sˣ := ⟨A 1, B z, hu, (mul_comm _ _).trans hu⟩
    let v : Sˣ := ⟨B 1, A z, hv, (mul_comm _ _).trans hv⟩
    let L := A.trans (Units.mulLeftLinearEquiv K S u⁻¹)
    have hA (x : R) : A x = (u : S) * L x := by
      change A x = (u : S) * ((↑u⁻¹ : S) * A x)
      rw [← mul_assoc, Units.mul_inv, one_mul]
    have hC (x : R) : C x = ((u * v : Sˣ) : S) * L x := by
      calc
        C x = A x * (v : S) := by simpa using h x 1
        _ = _ := by rw [hA, Units.val_mul]; ac_rfl
    have hB (x : R) : B x = (v : S) * L x := by
      apply (Units.mulLeft u).injective
      change (u : S) * B x = (u : S) * ((v : S) * L x)
      calc
        _ = C x := by simpa using (h 1 x).symm
        _ = _ := by rw [hC, Units.val_mul, mul_assoc]
    have h1 : L 1 = 1 := by
      change (↑u⁻¹ : S) * (u : S) = 1
      simp
    have hm (x y : R) : L (x * y) = L x * L y := by
      apply (Units.mulLeft (u * v)).injective
      change ((u * v : Sˣ) : S) * L (x * y) = ((u * v : Sˣ) : S) * (L x * L y)
      rw [← hC, h, hA, hB, Units.val_mul]
      ac_rfl
    exact ⟨u, v, AlgEquiv.ofLinearEquiv L h1 hm, fun x => ⟨hA x, hB x, hC x⟩⟩
  · rintro ⟨u, v, f, h⟩ x y
    rw [(h (x * y)).2.2, (h x).1, (h y).2.1, map_mul, Units.val_mul]
    ac_rfl
