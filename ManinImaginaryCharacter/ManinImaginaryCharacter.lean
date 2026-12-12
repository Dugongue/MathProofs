import Mathproof.ManinImaginarySystem

/-!
# Manin undecidability from an imaginary quadratic character

An arbitrary unital homomorphism of the reduced adjoint center into
ℤ[√d] with d negative suffices. The image is a finite free subring of
that order. We transport gate undecidability from the image back along
the quotient map and then through the adjoint center compiler.
-/

namespace ManinBilinear

theorem gate_pullback {R S : Type*} [CommRing R] [CommRing S] {k l : ℕ}
    (b : Module.Basis (Fin k) ℤ R) (c : Module.Basis (Fin l) ℤ S)
    (φ : R →+* S) (hφ : Function.Surjective φ)
    (hs : ¬ ComputablePred (gateSat (basisDecode c))) :
    ¬ ComputablePred (gateSat (basisDecode b)) := by
  choose v hv using fun i => hφ (c i)
  obtain ⟨j,g,hg⟩ := finite_ideal_generators b (RingHom.ker φ)
  let code := basisEncode b ∘ g
  let lift := basisEncode b ∘ scaledDecode v
  have hl (t : List ℤ) : φ (basisDecode b (lift t)) = basisDecode c t := by
    simp only [lift, Function.comp_apply, basisDecode_basisEncode]
    simp only [scaledDecode, basisDecode, map_sum, map_zsmul, hv]
  have hcode : basisDecode b ∘ code = g :=
    funext fun i => basisDecode_basisEncode b _
  have hker : Ideal.span (Set.range (basisDecode b ∘ code)) = RingHom.ker φ := by
    rw [hcode, hg]
  have hc := (primrec_compileQuotientGates (basisEncode b 0) code lift
    (primrec_basisEncode_scaledDecode b v)).to_comp
  intro h
  exact hs (computablePred_pullback hc (fun gs =>
    (gateSat_compileQuotientGates φ hφ _ _ _ (basisDecode_basisEncode b 0)
      code lift hker hl gs).symm) h)

theorem gate_of_imaginary_character {R : Type*} [CommRing R] {k : ℕ}
    (b : Module.Basis (Fin k) ℤ R) {d : ℤ} (hd : d < 0) (φ : R →+* Zsqrtd d) :
    ¬ ComputablePred (gateSat (basisDecode b)) := by
  letI : NoZeroDivisors (Zsqrtd d) := {
    eq_zero_or_eq_zero_of_mul_eq_zero := by
      intro x y h
      have he := congrArg Zsqrtd.norm h
      rw [Zsqrtd.norm_mul,Zsqrtd.norm_zero] at he
      exact (mul_eq_zero.mp he).imp
        (Zsqrtd.norm_eq_zero_iff hd x).mp (Zsqrtd.norm_eq_zero_iff hd y).mp }
  letI : IsDomain (Zsqrtd d) := NoZeroDivisors.to_isDomain _
  letI : Module.Finite ℤ R := Module.Finite.of_basis b
  letI : Module.Finite ℤ φ.range :=
    Module.Finite.of_surjective φ.rangeRestrict.toAddMonoidHom.toIntLinearMap
      φ.rangeRestrict_surjective
  let c := Module.basisOfFiniteTypeTorsionFree' (R := ℤ) (M := φ.range)
  exact gate_pullback b c.2 φ.rangeRestrict φ.rangeRestrict_surjective
    (ManinKP.ImaginaryOrder.gate_undecidable hd φ.range.subtype Subtype.val_injective c.2)

theorem manin_bilinear_of_imaginary_character {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    {d : ℤ} (hd : d < 0) (φ : Center (reduced B) →+* Zsqrtd d) :
    ¬ ComputablePred (rawSat B) := by
  apply rawSat_reduced_undecidable B
  let C := reduced B
  let (e, f) := reducedBasis B
  have hright (v : RightReduced B) (hv : ∀ u : LeftReduced B, C u v = 0) : v = 0 := by
    have he : (reduced B).flip v = (reduced B).flip 0 :=
      LinearMap.ext (fun u => by simpa [C] using hv u)
    exact reduced_right_injective B he
  obtain ⟨s, g, hg⟩ := adjointGenerators (β := C)
  let b := centerBasis (β := C) hright
  have hneg : Primrec (fun x : ℤ => -x) :=
    (Ripple.BoundedUniversality.BGP.primrec2_int_mul.comp
      (Primrec.const (-1 : ℤ)) Primrec.id).of_eq (fun x => by simp)
  have hcomp := (compileCenterSystem_primrec_of_int
    Ripple.BoundedUniversality.BGP.primrec2_int_add
    Ripple.BoundedUniversality.BGP.primrec2_int_mul hneg C e.2 f.2 g b.2).to_comp
  intro h
  apply gate_of_imaginary_character b.2 hd φ
  exact computablePred_pullback hcomp
    (fun gs => (compileCenterSystem_correct C e.2 f.2 g b.2
      (reduced_left_injective B) (reduced_right_injective B) hg gs).symm) h

end ManinBilinear
