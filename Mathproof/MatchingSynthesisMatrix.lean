import Mathproof.MatchingSynthesisGroupBorder
import Mathproof.TensorGeometry.NetworkProgressions

/-!
# Matrix multiplication degenerations of finite group tensors

A local polynomial degeneration may yield a direct sum of square
matrix products. Tensor the degeneration and select progression-free
triangle diagonals in every block. This gives finite estimates across
all powers, retaining the uniform price of the elementary abelian kernel.
-/

namespace PrimeMatching.Border

open Finset Polynomial

/-- A site sees the block label and two adjacent matrix indices. -/
abbrev Site (B Q : Type) := B × Q × Q

/-- Support of a direct sum of square matrix multiplication tensors. -/
abbrev cycle {B Q : Type} (u v w : Site B Q) :=
  u.1 = v.1 ∧ v.1 = w.1 ∧ u.2.2 = v.2.1 ∧ v.2.2 = w.2.1 ∧ w.2.2 = u.2.1

/-- Diagonal estimates for every tensor power. The selected local
coordinates can depend jointly on the whole word. -/
theorem powered_gap {p : ℕ} [Fact p.Prime] {A I U G K V : Type}
    [Field K] [Fintype G] [DecidableEq U]
    [Fintype A] [Fintype I] [Fintype U] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (L M N : G → V → Polynomial K) (H : V → V → V → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (m : ℕ) (a b c : U → Fin m → V)
    (diag : ∀ i j k, (∏ r, (H (a i r) (b j r) (c k r)).eval 0) =
      if i = j ∧ j = k then 1 else 0) :
    Fintype.card U ^ 3 * (32 ^ Fintype.card I) ^ m ≤
      (Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I) ^ m := by
  classical
  let pr : (Fin m → G) →* (Fin m → A) :=
    { toFun := fun g i => π (g i)
      map_one' := by ext; simp
      map_mul' := by intros; ext; simp }
  have surj : Function.Surjective pr := by
    intro a
    choose g hg using fun r => onto (a r)
    exact ⟨g, funext hg⟩
  let inc (v : Word p (I × Fin m)) (r : Fin m) := ι (fun i => v (i,r))
  have hi : Function.Injective inc := by
    intro v w hv
    funext e
    exact congrFun (inj (congrFun hv e.2)) e.1
  have ha (v w : Word p (I × Fin m)) : inc (v + w) = inc v * inc w := by
    funext r
    exact add (fun i => v (i,r)) (fun i => w (i,r))
  have hk (g : Fin m → G) : pr g = 1 ↔ ∃ v, inc v = g := by
    constructor
    · intro he
      choose v hv using fun r => (kernel (g r)).mp (congrFun he r)
      exact ⟨fun e => v e.2 e.1, funext hv⟩
    · rintro ⟨v, rfl⟩
      exact funext fun r => (kernel _).mpr ⟨fun i => v (i,r), rfl⟩
  let lift (L : G → V → Polynomial K) (a : U → Fin m → V) (u : Fin m → G) (i : U) :=
    ∏ r, L (u r) (a i r)
  let P (i j k : U) := ∏ r, H (a i r) (b j r) (c k r)
  have fac (i j k : U) :
      (∑ u, ∑ v, lift L a u i * (lift M b v j * lift N c (u * v) k)) =
        Polynomial.X ^ (h * m) * P i j k := by
    let F (r : Fin m) (u v : G) := L u (a i r) * (M v (b j r) * N (u * v) (c k r))
    have inner (u : Fin m → G) : (∑ v : Fin m → G, ∏ r, F r (u r) (v r)) =
        ∏ r, ∑ v, F r (u r) v := (Fintype.prod_sum (fun r v => F r (u r) v)).symm
    simp only [lift, Pi.mul_apply, ← prod_mul_distrib]
    change (∑ u : Fin m → G, ∑ v : Fin m → G, ∏ r, F r (u r) (v r)) = _
    simp only [inner]
    rw [← Fintype.prod_sum (fun r u => ∑ v, F r u v)]
    simp only [F, factor, prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, ← pow_mul, P]
  have lim (i j k : U) : (P i j k).eval 0 = if i = j ∧ j = k then 1 else 0 := by
    simpa only [P, eval_prod] using diag i j k
  have bound := group_gap pr surj inc hi ha hk φ (lift L a) (lift M b) (lift N c) P (h * m) fac lim
  rw [Fintype.card_fun, Fintype.card_prod, Fintype.card_fin, pow_mul, pow_mul,
    pow_right_comm (Fintype.card A) m 3, ← mul_pow] at bound
  exact bound

/-- A finite constraint on every power of a degeneration to equal
square matrix products. -/
theorem matrix_powers {p : ℕ} [Fact p.Prime] {A I B Q G K : Type}
    [Field K] [Fintype G] [DecidableEq B] [DecidableEq Q]
    [Fintype A] [Fintype I] [Fintype B] [Fintype Q] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (L M N : G → Site B Q → Polynomial K)
    (H : Site B Q → Site B Q → Site B Q → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if cycle i j k then 1 else 0)
    (m n : ℕ) (fits : 2 * n + 1 ≤ Fintype.card Q ^ m) :
    (Fintype.card B ^ m * ((2 * n + 1) * rothNumberNat n)) ^ 3 *
      (32 ^ Fintype.card I) ^ m ≤
      (Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I) ^ m := by
  classical
  obtain ⟨S, hS, size, _⟩ := TensorGeometry.Progressions.optimal.2 n
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (2*n+1)) ≤ Fintype.card (Fin m → Q) by
      simpa [Fintype.card_fun] using fits)
  let T := (Fin m → B) × Fin (2*n+1) × S
  let a (i : T) (r : Fin m) : Site B Q :=
    (i.1 r, e i.2.1 r, e (i.2.1 + i.2.2.val) r)
  let b (i : T) (r : Fin m) : Site B Q :=
    (i.1 r, e (i.2.1 + i.2.2.val) r, e (i.2.1 + i.2.2.val + i.2.2.val) r)
  let c (i : T) (r : Fin m) : Site B Q :=
    (i.1 r, e (i.2.1 + i.2.2.val + i.2.2.val) r, e i.2.1 r)
  have support (i j k : T) : (∀ r, cycle (a i r) (b j r) (c k r)) ↔ i = j ∧ j = k := by
    constructor
    · intro hh
      have ij : i.1 = j.1 := funext fun r => (hh r).1
      have jk : j.1 = k.1 := funext fun r => (hh r).2.1
      have he := (hS i.2 j.2 k.2).mp
        ⟨e.injective (funext fun r => (hh r).2.2.1),
         e.injective (funext fun r => (hh r).2.2.2.1),
         e.injective (funext fun r => (hh r).2.2.2.2)⟩
      exact ⟨Prod.ext ij he.1, Prod.ext jk he.2⟩
    · rintro ⟨rfl,rfl⟩ r
      exact ⟨rfl,rfl,rfl,rfl,rfl⟩
  have diag (i j k : T) : (∏ r, (H (a i r) (b j r) (c k r)).eval 0) =
      if i = j ∧ j = k then 1 else 0 := by
    simp only [limit]
    by_cases he : i = j ∧ j = k
    · rw [if_pos he]
      exact prod_eq_one fun r _ => if_pos ((support _ _ _).mpr he r)
    · obtain ⟨r, hr⟩ := not_forall.mp (fun h => he ((support i j k).mp h))
      rw [if_neg he]
      exact prod_eq_zero (mem_univ r) (if_neg hr)
  have bound := powered_gap π onto ι inj add kernel φ L M N H h factor m a b c diag
  simpa only [T, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, Fintype.card_coe, size]
    using bound

end PrimeMatching.Border

#print axioms PrimeMatching.Border.powered_gap
#print axioms PrimeMatching.Border.matrix_powers
