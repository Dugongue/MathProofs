import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# Uniform pair decompositions for group tensors

The question of Alexeev, Forbes and Tsimerman on group tensor rank and
the pair contraction in the Open Math treatment motivate this result.
See kolinhuang0427/open-math-results, revision
313fcff443d5470f67193aefae7e4f8baecf1ca0,
targets/alexeev-1102.0072-nonabelian-grouptensor.

For any finite group of even order n, the same (3 n² / 4)^d separated
products work for every function of d ordered pair products. Only the
coefficients depend on the function. The coefficient ring can have
characteristic two. We choose a single element of order two and put
the two copies of it next to one another in the middle of each product.
-/

namespace GroupPairTensor

universe u
variable {G : Type u} [Group G] [Fintype G]
variable {K : Type*} [CommRing K]

private theorem split (g : G) (hg : g * g = 1) (hne : g ≠ 1) :
    ∃ (I : Type u) (_ : Fintype I) (r : I → G) (e : G ≃ I × Bool),
      ∀ x, x = r (e x).1 * (if (e x).2 then g else 1) := by
  classical
  let f := Fintype.equivFin G
  let I := {x : G // f x < f (x * g)}
  let t : I × Bool → G := fun a => a.1.val * (if a.2 then g else 1)
  have flip (x : G) : x * g * g = x := by rw [mul_assoc, hg, mul_one]
  have inj : Function.Injective t := by
    rintro ⟨⟨x,hx⟩,a⟩ ⟨⟨y,hy⟩,b⟩ he
    change f x < f (x * g) at hx
    change f y < f (y * g) at hy
    cases a <;> cases b <;> simp only [t, Bool.false_eq_true, ↓reduceIte, mul_one] at he
    · subst y; rfl
    · rw [he, flip] at hx
      exact (lt_asymm hx hy).elim
    · rw [← he, flip] at hy
      exact (lt_asymm hx hy).elim
    · have h := mul_right_cancel he
      subst y
      rfl
  have sur : Function.Surjective t := by
    intro x
    have hne' : f x ≠ f (x * g) := fun h =>
      hne (mul_left_cancel ((f.injective h).symm.trans (mul_one x).symm))
    rcases lt_or_gt_of_ne hne' with h | h
    · exact ⟨(⟨x,h⟩,false), mul_one x⟩
    · have h' : f (x*g) < f (x*g*g) := by rwa [flip]
      exact ⟨(⟨x*g,h'⟩,true),flip x⟩
  let e := Equiv.ofBijective t ⟨inj,sur⟩
  exact ⟨I, inferInstance, Subtype.val, e.symm, fun x => (e.apply_symm_apply x).symm⟩

/-- Input factors are independent of the output functional. -/
theorem pair_decomposition (K : Type*) [CommRing K] (he : 2 ∣ Fintype.card G) :
    ∃ (D : Type u) (_ : Fintype D) (A B : D → G → K),
      4 * Fintype.card D = 3 * Fintype.card G ^ 2 ∧
      ∀ f : G → K, ∃ c : D → K, ∀ x y, f (x*y) = ∑ i, c i * (A i x * B i y) := by
  classical
  obtain ⟨g,hg⟩ := exists_prime_orderOf_dvd_card 2 he
  have hgg : g * g = 1 := by rw [← sq, ← hg, pow_orderOf_eq_one]
  have hn : g ≠ 1 := by intro h; simp [h] at hg
  obtain ⟨I,inst,r,e,rep⟩ := split g hgg hn
  let D := I × I × Fin 3
  let a : Fin 3 → Bool → K := fun k b =>
    if k = 2 then 1 else if b then (if k = 1 then 1 else 0) else (if k = 0 then 1 else 0)
  let A : D → G → K := fun d x => if d.1 = (e x).1 then a d.2.2 (e x).2 else 0
  let B : D → G → K := fun d y => if d.2.1 = (e y⁻¹).1 then a d.2.2 (e y⁻¹).2 else 0
  refine ⟨D,inferInstance,A,B,?_,?_⟩
  · have hc := Fintype.card_congr e
    simp only [Fintype.card_prod,Fintype.card_bool] at hc
    simp only [D,Fintype.card_prod,Fintype.card_fin,hc]
    ring
  intro f
  let w (i j : I) := f (r i * g * (r j)⁻¹)
  let c : D → K := fun d =>
    if d.2.2 = 2 then w d.1 d.2.1 else f (r d.1 * (r d.2.1)⁻¹) - w d.1 d.2.1
  refine ⟨c, fun x y => ?_⟩
  let i := (e x).1
  let j := (e y⁻¹).1
  rw [Fintype.sum_prod_type, Finset.sum_eq_single i]
  · rw [Fintype.sum_prod_type, Finset.sum_eq_single j]
    · have hxy : x*y = (r i * (if (e x).2 then g else 1)) *
          (r j * (if (e y⁻¹).2 then g else 1))⁻¹ :=
        congrArg₂ (· * ·) (rep x) ((inv_inv y).symm.trans (congrArg Inv.inv (rep y⁻¹)))
      have hi : g⁻¹ = g := inv_eq_of_mul_eq_one_right hgg
      rw [hxy]
      cases hx : (e x).2 <;> cases hy : (e y⁻¹).2 <;>
        simp [Fin.sum_univ_succ, A, B, c, a, i, j, w, hx, hy, hi, mul_assoc,
          show ∀ z : G, g * (g * z) = z by intro z; rw [← mul_assoc, hgg, one_mul]]
    · intro l _ hl
      simp [B, show l ≠ (e y⁻¹).1 from hl]
    · simp
  · intro l _ hl
    simp [A, show l ≠ (e x).1 from hl]
  · simp

/-- Lift pair channels to any finite family. Arbitrary interactions between
the products are allowed. No ordering or commutativity of G is required. -/
theorem uniform_decomposition (K : Type*) [CommRing K]
    (he : 2 ∣ Fintype.card G) (J : Type*) [Fintype J] [DecidableEq J] :
    ∃ (D : Type u) (_ : Fintype D) (A B : D → G → K),
      4 * Fintype.card D = 3 * Fintype.card G ^ 2 ∧
      ∀ f : (J → G) → K, ∃ c : (J → D) → K, ∀ x y : J → G,
        f (fun j => x j * y j) =
          ∑ h : J → D, c h * ∏ j, (A (h j) (x j) * B (h j) (y j)) := by
  classical
  obtain ⟨D,inst,A,B,hc,hp⟩ := pair_decomposition K he
  let δ (z t : G) : K := if z = t then 1 else 0
  have hv (z : G) := hp (δ z)
  let w (z : G) := (hv z).choose
  refine ⟨D,inst,A,B,hc,?_⟩
  intro f
  refine ⟨fun h => ∑ z : J → G, f z * ∏ j, w (z j) (h j), ?_⟩
  intro x y
  let v : J → G := fun j => x j * y j
  have key (z : J → G) :
      (∏ j, δ (z j) (v j)) =
      ∑ h : J → D, (∏ j, w (z j) (h j)) * ∏ j, (A (h j) (x j) * B (h j) (y j)) := by
    calc
      _ = ∏ j, ∑ d : D, w (z j) d * (A d (x j) * B d (y j)) :=
        Finset.prod_congr rfl (fun j _ => (hv (z j)).choose_spec (x j) (y j))
      _ = _ := by rw [Fintype.prod_sum]; simp only [Finset.prod_mul_distrib]
  calc
    _ = ∑ z : J → G, f z * ∏ j, δ (z j) (v j) := by
      rw [Finset.sum_eq_single v]
      · simp [δ,v]
      · intro z _ hz
        have hh : ∃ j, z j ≠ v j := by
          by_contra! hh
          exact hz (funext hh)
        obtain ⟨j,hj⟩ := hh
        rw [Finset.prod_eq_zero (Finset.mem_univ j) (by simp [δ,hj]), mul_zero]
      · simp
    _ = _ := by
      simp only [key,Finset.mul_sum,Finset.sum_mul,mul_assoc]
      rw [Finset.sum_comm]

end GroupPairTensor
