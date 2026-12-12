import Mathproof.ManinKPFinal
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.Tactic.Ring

/-!
# A rank-one output slice gives a Manin character

The group tensors of Alexeev, Forbes and Tsimerman and the modular
multiplication problem of Pospelov motivate an integral question. See
kolinhuang0427/open-math-results at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0, targets
alexeev-1102.0072-nonabelian-grouptensor and
pospelov-1003.4679-modular-group-algebra-rank.

One nonzero scalar projection with vanishing two by two minors gives
an integer character on the full adjoint ring. The proof normalizes by
a generator of an image ideal. It requires no unit value and the original
map need not be multiplication in an algebra.

As an application, every nonempty finite multiplication table gives
an undecidable integral system problem through its convolution tensor.
This includes tables with no identity or associativity.
-/

namespace ManinBilinear.ScalarSlice

section General

variable {U V W : Type*} [AddCommGroup U] [AddCommGroup V] [AddCommGroup W]


/-- The scalar matrix has rank one, specified without choosing factors. -/
def RankOne (B : U →ₗ[ℤ] V →ₗ[ℤ] W) (ℓ : W →ₗ[ℤ] ℤ) : Prop :=
  (∃ u v, ℓ (B u v) ≠ 0) ∧
    ∀ x y u v, ℓ (B x y) * ℓ (B u v) = ℓ (B x v) * ℓ (B u y)

theorem adjoint_character (B : U →ₗ[ℤ] V →ₗ[ℤ] W) (ℓ : W →ₗ[ℤ] ℤ)
    (h : RankOne B ℓ) : Nonempty (Adjoint B →+* ℤ) := by
  obtain ⟨⟨u₀,v,hv⟩,minor⟩ := h
  let L : U →ₗ[ℤ] ℤ := ℓ.comp (B.flip v)
  let I : Ideal ℤ := LinearMap.range L
  let k := Submodule.IsPrincipal.generator I
  have div (x : U) : k ∣ ℓ (B x v) :=
    (Submodule.IsPrincipal.mem_iff_generator_dvd I).mp ⟨x,rfl⟩
  have hk : k ≠ 0 := by
    intro h0
    have hd := div u₀
    rw [h0,zero_dvd_iff] at hd
    exact hv hd
  obtain ⟨u,hu⟩ : ∃ u, ℓ (B u v) = k := Submodule.IsPrincipal.generator_mem I
  let t (a : Adjoint B) := ℓ (B (left a u) v)
  let f (a : Adjoint B) := (div (left a u)).choose
  have hf (a : Adjoint B) : t a = k * f a := (div (left a u)).choose_spec
  have prod (a b : Adjoint B) : t (a*b) * k = t b * t a := by
    change ℓ (B (left a (left b u)) v) * k = ℓ (B (left b u) v) * ℓ (B (left a u) v)
    rw [adjoint_spec a, adjoint_spec a, ← hu, minor]
  refine ⟨{ toFun := f, map_one' := ?_, map_mul' := ?_,
            map_zero' := ?_, map_add' := ?_ }⟩
  · apply mul_left_cancel₀ hk
    rw [← hf, mul_one]
    exact hu
  · intro a b
    have e := prod a b
    rw [hf, hf, hf] at e
    apply mul_left_cancel₀ hk
    apply mul_right_cancel₀ hk
    rw [e]
    ring
  · apply mul_left_cancel₀ hk
    rw [← hf, mul_zero]
    simp [t]
  · intro a b
    apply mul_left_cancel₀ hk
    rw [← hf, mul_add, ← hf, ← hf]
    simp [t]

end General

section Manin

variable {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (ℓ : (Fin p → ℤ) →ₗ[ℤ] ℤ)

theorem rankOne_reduced (h : RankOne B ℓ) : RankOne (reduced B) ℓ := by
  obtain ⟨⟨x,y,hxy⟩,minor⟩ := h
  refine ⟨⟨Submodule.Quotient.mk x,Submodule.Quotient.mk y,hxy⟩, ?_⟩
  intro a b c d
  obtain ⟨a,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) a
  obtain ⟨b,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) b
  obtain ⟨c,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) c
  obtain ⟨d,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) d
  exact minor a b c d

theorem center_character (h : RankOne B ℓ) :
    Nonempty (Center (reduced B) →+* ℤ) := by
  obtain ⟨φ⟩ := adjoint_character (reduced B) ℓ (rankOne_reduced B ℓ h)
  exact ⟨φ.comp (centerRing (reduced B)).subtype⟩

theorem undecidable (h : RankOne B ℓ) : ¬ ComputablePred (rawSat B) :=
  manin_bilinear_of_center_integer_quotient B (center_character B ℓ h).some

end Manin

section Tables

variable {m n p : ℕ} (op : Fin m → Fin n → Fin p)

def conv (x : Fin m → ℤ) (y : Fin n → ℤ) (k : Fin p) : ℤ :=
  ∑ i, ∑ j, x i * y j * (if op i j = k then 1 else 0)

def table : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (conv op x) (by
      intro y z
      funext k
      simp only [conv, Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib])).toIntLinearMap)
    (by
      intro x y
      apply LinearMap.ext
      intro z
      change conv op (x+y) z = conv op x z + conv op y z
      funext k
      simp only [conv, Pi.add_apply, add_mul, Finset.sum_add_distrib])).toIntLinearMap

def mass (r : ℕ) : (Fin r → ℤ) →ₗ[ℤ] ℤ :=
  (AddMonoidHom.mk' (fun x : Fin r → ℤ => ∑ i, x i)
    (by intro a b; simp [Finset.sum_add_distrib])).toIntLinearMap

theorem mass_table (x : Fin m → ℤ) (y : Fin n → ℤ) :
    mass p (table op x y) = mass m x * mass n y := by
  change (∑ k, ∑ i, ∑ j, x i * y j * (if op i j = k then 1 else 0)) =
    (∑ i, x i) * ∑ j, y j
  rw [Finset.sum_comm, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm, Finset.mul_sum]
  simp [mul_ite]

theorem table_rankOne [NeZero m] [NeZero n] : RankOne (table op) (mass p) := by
  constructor
  · refine ⟨Pi.single 0 1,Pi.single 0 1,?_⟩
    rw [mass_table]
    change (∑ i : Fin m, (Pi.single 0 (1 : ℤ)) i) *
      (∑ j : Fin n, (Pi.single 0 (1 : ℤ)) j) ≠ 0
    simp [Pi.single_apply]
  · intro x y u v
    simp only [mass_table]
    ring

theorem table_undecidable [NeZero m] [NeZero n] :
    ¬ ComputablePred (rawSat (table op)) :=
  undecidable _ _ (table_rankOne op)

end Tables
end ManinBilinear.ScalarSlice
