import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.CharP.Reduced
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Rigidity at the dimension bound for group multiplication

The group tensors of Alexeev, Forbes and Tsimerman and the modular group
algebra problem of Pospelov motivate the question of when the dimension
bound itself is attained. See the two Open Math targets
alexeev-1102.0072-nonabelian-grouptensor and
pospelov-1003.4679-modular-group-algebra-rank at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0 of kolinhuang0427/open-math-results.

Here a single list of input products must express every function of xy,
with coefficients allowed to depend on the function. The list has exactly
as many entries as the group. Evaluating at the unit identifies the
coefficient space with the function space, forcing every term to be a
nonzero multiple of a character. This threshold differs from the
Alder–Strassen bound for a general algebra.
-/

namespace GroupProductRigidity

variable {G K : Type*} [Group G] [Fintype G] [Field K]

def Universal (A B : G → G → K) : Prop :=
  ∀ f : G → K, ∃ c : G → K, ∀ x y, f (x*y) = ∑ i, c i * (A i x * B i y)

/-- Every column product of an optimal decomposition is itself a function
of xy and has a nonvanishing value at the unit pair. -/
theorem term_rigidity {A B : G → G → K} (h : Universal A B) :
    ∃ χ : G → G →* K, Function.Injective χ ∧
      (∀ i, A i 1 * B i 1 ≠ 0) ∧
      ∀ i x y, A i x * B i y = (A i 1 * B i 1) * χ i (x*y) := by
  classical
  let U (i x : G) := A i x * B i 1
  let L : (G → K) →ₗ[K] (G → K) := {
    toFun := fun c x => ∑ i, c i * U i x
    map_add' := by
      intro a b
      funext x
      simp [add_mul, Finset.sum_add_distrib]
    map_smul' := by
      intro r a
      funext x
      simp [Finset.mul_sum, mul_assoc] }
  have sur : Function.Surjective L := by
    intro f
    obtain ⟨c,hc⟩ := h f
    refine ⟨c,funext fun x => ?_⟩
    change (∑ i, c i * (A i x * B i 1)) = f x
    simpa only [mul_one] using (hc x 1).symm
  have inj : Function.Injective L := LinearMap.injective_iff_surjective.mpr sur
  let δ : G → G → K := fun i t => if t = i then 1 else 0
  have eval (i : G) : L (δ i) = U i := by
    funext x
    change (∑ t, δ i t * U t x) = _
    simp [δ]
  have nz (i : G) : U i ≠ 0 := by
    intro hz
    have bad := inj ((eval i).trans (hz.trans (map_zero L).symm))
    have hh := congrFun bad i
    simp [δ] at hh
  have pair (i x y : G) : U i (x*y) = A i x * B i y := by
    obtain ⟨c,hc⟩ := h (U i)
    have he : c = δ i := by
      apply inj
      rw [eval]
      funext t
      change (∑ j, c j * (A j t * B j 1)) = U i t
      simpa only [mul_one] using (hc t 1).symm
    rw [hc,he]
    simp [δ]
  have nz1 (i : G) : U i 1 ≠ 0 := by
    intro hz
    apply nz i
    funext t
    change U i t = 0
    change A i 1 * B i 1 = 0 at hz
    rcases mul_eq_zero.mp hz with ha | hb
    · rw [← one_mul t, pair, ha, zero_mul]
    · exact (show A i t * B i 1 = 0 by rw [hb, mul_zero])
  have mul (i x y : G) : U i (x*y) * U i 1 = U i x * U i y := by
    have hy : U i y = A i 1 * B i y := by simpa using pair i 1 y
    rw [pair, hy]
    unfold U
    ring
  let χ : G → G →* K := fun i => {
    toFun := fun t => U i t / U i 1
    map_one' := div_self (nz1 i)
    map_mul' := by
      intro x y
      change U i (x*y) / U i 1 = (U i x / U i 1) * (U i y / U i 1)
      rw [div_mul_div_comm, ← mul, mul_div_mul_right _ _ (nz1 i)] }
  have norm (i t : G) : U i t = U i 1 * χ i t := by
    change U i t = U i 1 * (U i t / U i 1)
    field_simp [nz1 i]
  refine ⟨χ,?_,nz1,fun i x y => (pair i x y).symm.trans (norm i (x*y))⟩
  intro i j he
  have equal : (U j 1) • δ i = (U i 1) • δ j := by
    apply inj
    rw [map_smul, map_smul, eval, eval]
    funext x
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [norm i x, norm j x, he]
    ring
  by_contra hn
  have bad := congrFun equal i
  exact nz1 j (by simpa [δ, hn] using bad)

/-- A list of length |G| exists exactly when the field supplies |G|
distinct scalar characters, including the trivial character. -/
theorem minimal_iff :
    (∃ A B : G → G → K, Universal A B) ↔
    ∃ χ : G → G →* K, Function.Injective χ := by
  classical
  constructor
  · rintro ⟨A,B,h⟩
    obtain ⟨χ,hinj,_⟩ := term_rigidity h
    exact ⟨χ,hinj⟩
  · rintro ⟨χ,hinj⟩
    have lin : LinearIndependent K (fun i => (χ i : G → K)) :=
      (linearIndependent_monoidHom G K).comp χ hinj
    let b := basisOfPiSpaceOfLinearIndependent lin
    have hb : (⇑b) = (fun i => (χ i : G → K)) := coe_basisOfPiSpaceOfLinearIndependent lin
    refine ⟨fun i => χ i, fun i => χ i, fun f => ⟨fun i => b.repr f i, ?_⟩⟩
    intro x y
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hb, map_mul] using
      congrFun (b.sum_repr f).symm (x*y)

private theorem separate {A B : G → G → K} (h : Universal A B) {x y : G}
    (he : ∀ χ : G →* K, χ x = χ y) : x = y := by
  classical
  obtain ⟨χ,_,_,hm⟩ := term_rigidity h
  obtain ⟨c,hc⟩ := h (fun t => if t = x then 1 else 0)
  have e := hc x 1
  have f := hc y 1
  have hxy (i : G) : A i x * B i 1 = A i y * B i 1 := by
    rw [hm i x 1, hm i y 1, mul_one, mul_one, he]
  simp_rw [hxy] at e
  by_contra hn
  have bad := e.trans f.symm
  simp [Ne.symm hn] at bad

theorem commutes {A B : G → G → K} (h : Universal A B) (x y : G) :
    x*y = y*x :=
  separate h fun ψ => by rw [map_mul, map_mul, mul_comm]

theorem coprime_characteristic {A B : G → G → K} (h : Universal A B)
    (p : ℕ) [Fact p.Prime] [CharP K p] : ¬ p ∣ Fintype.card G := by
  intro hp
  obtain ⟨g,hg⟩ := exists_prime_orderOf_dvd_card p hp
  have he : g = 1 := by
    apply separate h
    intro χ
    apply frobenius_inj K p
    change χ g ^ p = χ 1 ^ p
    rw [← map_pow, ← map_pow, one_pow, ← hg, pow_orderOf_eq_one]
  rw [he,orderOf_one] at hg
  exact (Fact.out : Nat.Prime p).ne_one hg.symm

end GroupProductRigidity
