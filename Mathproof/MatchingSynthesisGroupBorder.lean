import Mathproof.MatchingSynthesisBorder
import Mathproof.MatchingSynthesisGap

/-!
# Diagonal degenerations of the group multiplication tensor

For an arbitrary extension of A by an elementary abelian group of
rank n, over fields of the same characteristic, the cubed diagonal
size is bounded by |G|³ (27/32)ⁿ. The maps may mix all entries using
polynomial coefficients. The bound is independent of the order of
the degeneration. The extension may be nonsplit.
-/

namespace PrimeMatching.Border

open Finset Polynomial

variable {p : ℕ} [Fact p.Prime] {I : Type} [Fintype I]

private theorem low_linear (L : Transform p I) (i : I)
    (F : Word p I → Word p I → Word p I → Word p I)
    (h : ∀ j, Low (fun _ => 1) 1 (fun x y z => F x y z j)) :
    Low (fun _ => 1) 1 (fun x y z => L (F x y z) i) := by
  classical
  have expand (u : Word p I) : L u i = ∑ j, L (Pi.single j 1) i * u j := by
    have reconstruct : (∑ j, u j • (Pi.single j 1 : Word p I)) = u := by
      funext k
      simp [Finset.sum_apply, Pi.single_apply, mul_ite]
    have he := congrArg (fun v => L v i) reconstruct
    simpa only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mul_comm]
      using he.symm
  conv =>
    arg 3
    ext x y z
    rw [expand]
  exact Low.sum univ _ (fun j => (h j).scale (L (Pi.single j 1) i))

private theorem affine_test (R : Transform p I) (h : Word p I) :
    Low (fun _ => 1) ((p - 1) * ∑ _ : I, 1)
      (fun x y z => ∏ i, (1 + (-1 : ZMod p) * (x i + R y i + h i + (-1) * z i) ^ (p - 1))) := by
  let d : I → ℕ := fun _ => 1
  let f (i : I) (x y z : Word p I) := x i + R y i + h i + (-1) * z i
  have low (i : I) : Low d 1 (f i) := by
    have hr := low_linear R i (fun _ y _ => y) (Low.middle d)
    exact (((Low.left d i).add hr).add ((Low.const d (h i)).mono (Nat.zero_le 1))).add
      ((Low.right d i).scale (-1))
  rw [mul_sum]
  refine Low.prod univ (fun _ => (p - 1) * 1)
    (fun i x y z => 1 + (-1) * (f i x y z) ^ (p - 1)) ?_
  intro i
  exact ((Low.const d 1).mono (Nat.zero_le _)).add (((low i).pow (p - 1)).scale (-1))

private theorem detector (x y z h : Word p I) :
    (∏ i, (1 + (-1 : ZMod p) * (x i + y i + h i + (-1) * z i) ^ (p - 1))) =
      if x + y + h = z then 1 else 0 := by
  classical
  by_cases e : x + y + h = z
  · rw [if_pos e]
    refine prod_eq_one fun i _ => ?_
    have hi : x i + y i + h i = z i := congrFun e i
    simp [hi, ZMod.pow_card_sub_one]
  · rw [if_neg e]
    obtain ⟨i, hi⟩ := not_forall.mp (fun a => e (funext a))
    have hn : x i + y i + h i ≠ z i := hi
    exact prod_eq_zero (mem_univ i) (by simp [ZMod.pow_card_sub_one, ← sub_eq_add_neg, sub_eq_zero, hn])

private theorem save {N B p m : ℕ} (hp : 2 ≤ p)
    (h : N * ((p - 1) * p ^ 2) ^ ((p - 1) * m) ≤
      B * ((∑ j : Fin p, (p - 1) ^ j.val * p ^ (p - 1 - j.val)) ^ 3) ^ m) :
    N * 32 ^ m ≤ B * (27 * p ^ 3) ^ m := by
  let q := ((p - 1) * p ^ 2) ^ (p - 1)
  have pos : 0 < q :=
    pow_pos (Nat.mul_pos (by omega) (pow_pos (by omega) _)) _
  rw [pow_mul] at h
  apply Nat.le_of_mul_le_mul_right _ (pow_pos pos m)
  rw [mul_right_comm N, mul_assoc B, ← mul_pow]
  refine (Nat.mul_le_mul_right _ h).trans ?_
  rw [mul_assoc, ← mul_pow]
  exact Nat.mul_le_mul_left B (Nat.pow_le_pow_left ((mul_comm _ 32).le.trans (price_gap p hp)) m)

/-- Contractions of the full multiplication tensor into a diagonal
at arbitrary order, over any extension of the prime field. -/
theorem group_gap {p : ℕ} [Fact p.Prime] {A I U G K : Type}
    [Field K] [Fintype G] [DecidableEq U]
    [Fintype A] [Fintype I] [Fintype U] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (L M N : G → U → Polynomial K) (H : U → U → U → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if i = j ∧ j = k then 1 else 0) :
    Fintype.card U ^ 3 * 32 ^ Fintype.card I ≤
      Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I := by
  classical
  choose s hs using onto
  let read := Function.invFun ι
  have recover (g : G) (hg : π g = 1) : ι (read g) = g := by
    obtain ⟨v, rfl⟩ := (kernel g).mp hg
    exact congrArg ι (Function.leftInverse_invFun inj v)
  have proj (v : Word p I) : π (ι v) = 1 := (kernel _).mpr ⟨v, rfl⟩
  let word (g : G) := read (g * (s (π g))⁻¹)
  have decode (g : G) : ι (word g) = g * (s (π g))⁻¹ :=
    recover _ (by rw [map_mul, map_inv, hs, mul_inv_cancel])
  let shift (a b : A) := read (s a * s b * (s (a * b))⁻¹)
  have twist (a b : A) : ι (shift a b) = s a * s b * (s (a * b))⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, hs, hs, hs, mul_inv_cancel])
  let action (a : A) (v : Word p I) := read (s a * ι v * (s a)⁻¹)
  have conj (a : A) (v : Word p I) : ι (action a v) = s a * ι v * (s a)⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, proj, mul_one, mul_inv_cancel])
  have zero : ι 0 = 1 := by
    have h := add 0 0
    rw [zero_add] at h
    exact mul_left_cancel (h.symm.trans (mul_one (ι 0)).symm)
  let act (a : A) : Word p I →+ Word p I :=
    { toFun := action a
      map_zero' := by apply inj; rw [conj, zero]; group
      map_add' := by
        intro v w
        apply inj
        rw [conj, add, add, conj, conj]
        group }
  have word_mul (g h : G) :
      word g + action (π g) (word h) + shift (π g) (π h) = word (g * h) := by
    apply inj
    rw [add, add, conj, twist, decode, decode, decode, map_mul]
    group
  let chart (a : A) := (act a).toZModLinearMap p
  let test (e : A × A × A) (x y z : Word p I) : ZMod p :=
    if e.1 * e.2.1 = e.2.2 then
      ∏ i, (1 + (-1 : ZMod p) *
        (x i + chart e.1 y i + shift e.1 e.2.1 i + (-1) * z i) ^ (p - 1))
    else 0
  have low (e : A × A × A) : Low (fun _ => 1) ((p - 1) * ∑ _ : I, 1) (test e) := by
    by_cases he : e.1 * e.2.1 = e.2.2
    · simp only [test, if_pos he]
      exact affine_test (chart e.1) (shift e.1 e.2.1)
    · simp only [test, if_neg he]
      exact (Low.const _ 0).mono (Nat.zero_le _)
  have hit (u v w : G) : test (π u, π v, π w) (word u) (word v) (word w) =
      if u * v = w then 1 else 0 := by
    simp only [test, detector, ← map_mul]
    have hword : word u + chart (π u) (word v) + shift (π u) (π v) = word (u * v) :=
      word_mul u v
    rw [hword]
    by_cases he : u * v = w
    · simp [he]
    · by_cases hp : π (u * v) = π w
      · have hw : word (u * v) ≠ word w := by
          intro e
          have eq := congrArg ι e
          rw [decode, decode, hp] at eq
          exact he (mul_right_cancel eq)
        simp [hp, hw, he]
      · rw [if_neg hp, if_neg he]
  have source (i j k : U) :
      (∑ u, ∑ v, ∑ w, C (φ (test (π u, π v, π w) (word u) (word v) (word w))) *
        (L u i * (M v j * N w k))) = Polynomial.X ^ h * H i j k := by
    rw [← factor]
    refine sum_congr rfl fun u _ => sum_congr rfl fun v _ => ?_
    rw [Fintype.sum_eq_single (u * v)]
    · rw [hit, if_pos rfl, map_one, map_one, one_mul]
    · intro w hw
      simp [hit, Ne.symm hw]
  have bound := border_bound φ (fun _ => 1) π π π word word word test low L M N H h
    source limit (p - 1) p (Nat.sub_le p 1)
  simp only [sum_const, card_univ, smul_eq_mul, mul_one, one_mul, prod_const] at bound
  rw [mul_pow _ _ 3, ← pow_mul _ (Fintype.card I) 3, mul_comm (Fintype.card I) 3,
    pow_mul _ 3 (Fintype.card I)] at bound
  exact save (Fact.out : p.Prime).two_le bound

end PrimeMatching.Border

#print axioms PrimeMatching.Border.group_gap
