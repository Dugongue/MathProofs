import Mathproof.ManinImaginaryWitness
import Mathproof.ManinKPDenef
import Mathproof.ManinKPSystemGates
import Mathproof.ManinKPFinal
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Integer definitions for subrings of imaginary quadratic orders

The two-Pell test contains every natural number and detects only integers.
Taking differences gives all integers, including −1. The five equations
are uniform in the order. No surjectivity assumption on the embedding is
needed.
-/

namespace ManinKP.ImaginaryOrder

open ManinBilinear

section System

variable {R S : Type*} [CommRing R] [CommRing S]

theorem map_test (f : R →+* S) {z : R} (h : Test z) : Test (f z) := by
  obtain ⟨a,b,x,y,r,s,t,w,hab,hxy,hg,hy,hw⟩ := h
  have h₂ : f 2 = 2 := by simpa using (map_natCast f 2)
  have h₃ : f 3 = 3 := by simpa using (map_natCast f 3)
  refine ⟨f a,f b,f x,f y,f r,f s,f t,f w,?_,?_,?_,?_,?_⟩
  · simpa [h₃] using congrArg f hab
  · simpa [h₃] using congrArg f hxy
  · simpa [h₂,h₃] using congrArg f hg
  · simpa using congrArg f hy
  · simpa [h₂] using congrArg f hw

open MvPolynomial in
theorem test_system (R : Type*) [CommRing R] :
    SystemDiophantine.{_,0} {z : R | Test z} := by
  let v (i : Fin 8) : MvPolynomial (Unit ⊕ Fin 8) R := X (Sum.inr i)
  let u : MvPolynomial (Unit ⊕ Fin 8) R := X (Sum.inl ())
  let p : Fin 5 → MvPolynomial (Unit ⊕ Fin 8) R :=
    ![v 0*v 0 - 3*v 1*v 1 - 1,
      v 2*v 2 - 3*v 3*v 3 - 1,
      (2*v 4-1)*(3*v 4-1) - v 5*v 1,
      v 3 - v 1*(u+(v 0-1)*v 6),
      v 0-1 - 2*(u+1)*v 7]
  refine ⟨Fin 5, Fin 8, inferInstance, inferInstance, p, ?_⟩
  intro z
  constructor
  · rintro ⟨a,b,x,y,r,s,t,w,hab,hxy,hg,hy,hw⟩
    refine ⟨![a,b,x,y,r,s,t,w], ?_⟩
    intro j
    fin_cases j
    · simpa [p,v,sub_eq_zero] using hab
    · simpa [p,v,sub_eq_zero] using hxy
    · simpa [p,v,sub_eq_zero] using hg
    · simpa [p,u,v,sub_eq_zero] using hy
    · simpa [p,u,v,sub_eq_zero] using hw
  · rintro ⟨q,hq⟩
    refine ⟨q 0,q 1,q 2,q 3,q 4,q 5,q 6,q 7,?_,?_,?_,?_,?_⟩
    · simpa [p,v,sub_eq_zero] using hq 0
    · simpa [p,v,sub_eq_zero] using hq 1
    · simpa [p,v,sub_eq_zero] using hq 2
    · simpa [p,u,v,sub_eq_zero] using hq 3
    · simpa [p,u,v,sub_eq_zero] using hq 4

theorem integer_system {d : ℤ} (hd : d < 0) (f : R →+* Zsqrtd d)
    (hf : Function.Injective f) : SystemDiophantine.{_,0} (integerImage R) := by
  apply Denef.systemDiophantine_integers_of_naturals_subset (test_system R)
  · rintro _ ⟨n,rfl⟩
    exact test_nat n
  · intro z hz
    obtain ⟨m,hm⟩ := sound hd (map_test f hz)
    exact ⟨m,hf (by simpa using hm)⟩

theorem order_system {d : ℤ} (hd : d < 0) :
    SystemDiophantine.{0,0} (integerImage (Zsqrtd d)) :=
  integer_system hd (RingHom.id (Zsqrtd d)) Function.injective_id

theorem gate_undecidable [CharZero R] {d : ℤ} (hd : d < 0)
    (f : R →+* Zsqrtd d) (hf : Function.Injective f) {k : ℕ}
    (b : Module.Basis (Fin k) ℤ R) : ¬ ComputablePred (gateSat (basisDecode b)) :=
  KPDPRM.not_computablePred_gateSat_of_intGateDefinable b
    KPDPRM.not_computablePred_integerGateSat
    (KPDPRM.intGateDefinable_of_systemDiophantine _ (basisDecode_surjective b)
      (integer_system hd f hf))

end System
end ManinKP.ImaginaryOrder
