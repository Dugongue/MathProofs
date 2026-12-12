import Mathproof.MatchingSynthesisRectangle

/-!
# Arbitrary rectangular blocks in tensor powers

The direct summands may have different triples of dimensions. In a
power of the tensor, select any collection of block words with the same
three products of side lengths. Each such collection yields simultaneous
matrix products with the kernel discount at every coordinate.
-/

namespace PrimeMatching.Border

open Finset Polynomial

/-- Each block may have a different pair of adjacent dimensions. -/
abbrev Port {B : Type} (a b : B → ℕ) := Σ i, Fin (a i) × Fin (b i)

/-- The three local indices occur together in the indicated block. -/
abbrev matched {B : Type} {a b c : B → ℕ} (u : Port a b) (v : Port b c) (w : Port c a) :=
  u.1 = v.1 ∧ v.1 = w.1 ∧ u.2.2.val = v.2.1.val ∧
    v.2.2.val = w.2.1.val ∧ w.2.2.val = u.2.1.val

variable {B : Type} {m : ℕ} (S : Finset (Fin m → B))

private noncomputable def digits (d : B → ℕ) (n : ℕ)
    (h : ∀ u ∈ S, (∏ r, d (u r)) = n) (u : S) :
    Fin n ≃ (∀ r, Fin (d (u.val r))) :=
  (Fintype.equivFinOfCardEq (show Fintype.card (∀ r, Fin (d (u.val r))) = n by
    simpa only [Fintype.card_pi, Fintype.card_fin] using h u.val u.property)).symm

private def put {a b : B → ℕ} {e f : ℕ}
    (A : ∀ u : S, Fin e ≃ (∀ r, Fin (a (u.val r))))
    (B' : ∀ u : S, Fin f ≃ (∀ r, Fin (b (u.val r))))
    (i : Pair S (Fin e) (Fin f)) (r : Fin m) : Port a b :=
  ⟨i.1.val r, A i.1 i.2.1 r, B' i.1 i.2.2 r⟩

private theorem separate {a b c : B → ℕ} {e f j : ℕ}
    (A : ∀ u : S, Fin e ≃ (∀ r, Fin (a (u.val r))))
    (B' : ∀ u : S, Fin f ≃ (∀ r, Fin (b (u.val r))))
    (C : ∀ u : S, Fin j ≃ (∀ r, Fin (c (u.val r))))
    (x : Pair S (Fin e) (Fin f)) (y : Pair S (Fin f) (Fin j)) (z : Pair S (Fin j) (Fin e)) :
    (∀ r, matched (put S A B' x r) (put S B' C y r) (put S C A z r)) ↔
      rectangle x y z := by
  rcases x with ⟨u,x₁,x₂⟩
  rcases y with ⟨v,y₁,y₂⟩
  rcases z with ⟨w,z₁,z₂⟩
  simp only [matched, put, rectangle]
  constructor
  · intro h
    have h₁ : u = v := Subtype.ext (funext fun r => (h r).1)
    have h₂ : v = w := Subtype.ext (funext fun r => (h r).2.1)
    subst v w
    exact ⟨rfl, rfl,
      (B' u).injective (funext fun r => Fin.ext (h r).2.2.1),
      (C u).injective (funext fun r => Fin.ext (h r).2.2.2.1),
      (A u).injective (funext fun r => Fin.ext (h r).2.2.2.2)⟩
  · rintro ⟨rfl,rfl,rfl,rfl,rfl⟩ r
    exact ⟨rfl,rfl,rfl,rfl,rfl⟩

/-- All block words with given products of side lengths can be counted
simultaneously, independent of the number of shapes in the source. -/
theorem profile_bound {p : ℕ} [Fact p.Prime] {A I B G K : Type}
    [Field K] [Fintype G] [DecidableEq B]
    [Fintype A] [Fintype I] [Fintype B] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (a b c : B → ℕ)
    (L : G → Port a b → Polynomial K) (M : G → Port b c → Polynomial K)
    (N : G → Port c a → Polynomial K)
    (H : Port a b → Port b c → Port c a → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if matched i j k then 1 else 0)
    (m : ℕ) (S : Finset (Fin m → B)) (e f j : ℕ)
    (ha : ∀ u ∈ S, (∏ r, a (u r)) = e)
    (hb : ∀ u ∈ S, (∏ r, b (u r)) = f)
    (hc : ∀ u ∈ S, (∏ r, c (u r)) = j) :
    S.card ^ 3 * (e * f * j) ^ 2 * (32 ^ Fintype.card I) ^ m ≤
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
  have hadd (v w : Word p (I × Fin m)) : inc (v + w) = inc v * inc w := by
    funext r
    exact add (fun i => v (i,r)) (fun i => w (i,r))
  have hk (g : Fin m → G) : pr g = 1 ↔ ∃ v, inc v = g := by
    constructor
    · intro he
      choose v hv using fun r => (kernel (g r)).mp (congrFun he r)
      exact ⟨fun e => v e.2 e.1, funext hv⟩
    · rintro ⟨v, rfl⟩
      exact funext fun r => (kernel _).mpr ⟨fun i => v (i,r), rfl⟩
  let X₁ := digits S a e ha
  let X₂ := digits S b f hb
  let X₃ := digits S c j hc
  let L' (u : Fin m → G) i := ∏ r, L (u r) (put S X₁ X₂ i r)
  let M' (v : Fin m → G) i := ∏ r, M (v r) (put S X₂ X₃ i r)
  let N' (w : Fin m → G) i := ∏ r, N (w r) (put S X₃ X₁ i r)
  let P i l k := ∏ r, H (put S X₁ X₂ i r) (put S X₂ X₃ l r) (put S X₃ X₁ k r)
  have fac (i l k) : (∑ u, ∑ v, L' u i * (M' v l * N' (u * v) k)) =
        Polynomial.X ^ (h * m) * P i l k := by
    let F (r : Fin m) (u v : G) := L u (put S X₁ X₂ i r) *
      (M v (put S X₂ X₃ l r) * N (u * v) (put S X₃ X₁ k r))
    have inner (u : Fin m → G) : (∑ v : Fin m → G, ∏ r, F r (u r) (v r)) =
        ∏ r, ∑ v, F r (u r) v := (Fintype.prod_sum (fun r v => F r (u r) v)).symm
    simp only [L', M', N', Pi.mul_apply, ← prod_mul_distrib]
    change (∑ u : Fin m → G, ∑ v : Fin m → G, ∏ r, F r (u r) (v r)) = _
    simp only [inner]
    rw [← Fintype.prod_sum (fun r u => ∑ v, F r u v)]
    simp only [F, factor, prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, ← pow_mul, P]
  have lim (i l k) : (P i l k).eval 0 = if rectangle i l k then 1 else 0 := by
    simp only [P, eval_prod, limit]
    have ok := separate S X₁ X₂ X₃ i l k
    by_cases he : rectangle i l k
    · rw [if_pos he]
      exact prod_eq_one fun r _ => if_pos (ok.mpr he r)
    · obtain ⟨r, hr⟩ := not_forall.mp (fun h => he (ok.mp h))
      rw [if_neg he]
      exact prod_eq_zero (mem_univ r) (if_neg hr)
  have bound := rectangle_gap pr surj inc hi hadd hk φ L' M' N' P _ fac lim
  rw [Fintype.card_fun, Fintype.card_prod, Fintype.card_fin, Fintype.card_coe,
    Fintype.card_fin, Fintype.card_fin, Fintype.card_fin, pow_mul, pow_mul,
    pow_right_comm (Fintype.card A) m 3, ← mul_pow] at bound
  exact bound

end PrimeMatching.Border

#print axioms PrimeMatching.Border.profile_bound
