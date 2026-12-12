import Mathproof.MatchingSynthesisMatrixGap

/-!
# A uniform bound for rectangular matrix products in group tensors

Cyclically permute three copies of a degeneration and combine them.
Each side of the resulting square is the product of the three initial
side lengths. The group may be noncommutative, since the rotation acts
on the relation u v w = 1, with an inversion on the output leg.
-/

namespace PrimeMatching.Border

open Finset Polynomial

/-- A rectangular multiplication site with adjacent index types. -/
abbrev Pair (B E F : Type) := B × E × F

/-- The three tests close the matrix multiplication triangle in one block. -/
abbrev rectangle {B E F J : Type} (u : Pair B E F) (v : Pair B F J) (w : Pair B J E) :=
  u.1 = v.1 ∧ v.1 = w.1 ∧ u.2.2 = v.2.1 ∧ v.2.2 = w.2.1 ∧ w.2.2 = u.2.1

section

variable {G T K : Type} [Group G] [Group T] [Fintype G] [Fintype T] [Field K]

private noncomputable def tri (f g h : G → Polynomial K) :=
  ∑ x : G × G, f x.1 * (g x.2 * h (x.1 * x.2)⁻¹)

private theorem rotate (f g h : G → Polynomial K) : tri g h f = tri f g h := by
  let e : (G × G) ≃ (G × G) :=
    { toFun := fun x => ((x.1 * x.2)⁻¹, x.1)
      invFun := fun x => (x.2, (x.1 * x.2)⁻¹)
      left_inv := by rintro ⟨u,v⟩; apply Prod.ext <;> dsimp; group
      right_inv := by rintro ⟨u,v⟩; apply Prod.ext <;> dsimp; group }
  refine Fintype.sum_equiv e _ _ ?_
  rintro ⟨u,v⟩
  dsimp [e]
  rw [show ((u * v)⁻¹ * u)⁻¹ = v by group]
  ac_rfl

private noncomputable def pair (f : G → Polynomial K) (g : T → Polynomial K) (x : G × T) :=
  f x.1 * g x.2

private theorem join (f g h : G → Polynomial K) (u v w : T → Polynomial K) :
    tri (pair f u) (pair g v) (pair h w) = tri f g h * tri u v w := by
  let e : ((G × T) × (G × T)) ≃ ((G × G) × (T × T)) :=
    { toFun := fun x => ((x.1.1,x.2.1), (x.1.2,x.2.2))
      invFun := fun x => ((x.1.1,x.2.1), (x.1.2,x.2.2))
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  unfold tri
  rw [sum_mul]
  simp only [mul_sum]
  rw [← Fintype.sum_prod_type' (fun (x : G × G) (y : T × T) =>
    f x.1 * (g x.2 * h (x.1 * x.2)⁻¹) * (u y.1 * (v y.2 * w (y.1 * y.2)⁻¹)))]
  refine Fintype.sum_equiv e _ _ ?_
  intro x
  dsimp [e, pair]
  ac_rfl

end

private abbrev Big (B E F J : Type) := Site (B × B × B) (E × F × J)

variable {B E F J : Type}

private def first (b : B) (i : Big B E F J) := (b, i.2.1.1, i.2.2.2.1)
private def second (b : B) (i : Big B E F J) := (b, i.2.1.2.1, i.2.2.2.2)
private def third (b : B) (i : Big B E F J) := (b, i.2.1.2.2, i.2.2.1)

private theorem recognition (i j k : Big B E F J) :
    (rectangle (first i.1.1 i) (second j.1.1 j) (third k.1.1 k) ∧
      rectangle (first k.1.2.1 k) (second i.1.2.1 i) (third j.1.2.1 j) ∧
      rectangle (first j.1.2.2 j) (second k.1.2.2 k) (third i.1.2.2 i)) ↔ cycle i j k := by
  simp only [cycle, rectangle, first, second, third, Prod.ext_iff]
  grind

/-- Uniform kernel discount for simultaneous rectangular matrix products. -/
theorem rectangle_gap {p : ℕ} [Fact p.Prime] {A I B E F J G K : Type}
    [Field K] [Fintype G] [DecidableEq B] [DecidableEq E] [DecidableEq F] [DecidableEq J]
    [Fintype A] [Fintype I] [Fintype B] [Fintype E] [Fintype F] [Fintype J] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (L : G → Pair B E F → Polynomial K) (M : G → Pair B F J → Polynomial K)
    (N : G → Pair B J E → Polynomial K)
    (H : Pair B E F → Pair B F J → Pair B J E → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if rectangle i j k then 1 else 0) :
    Fintype.card B ^ 3 * (Fintype.card E * Fintype.card F * Fintype.card J) ^ 2 *
      32 ^ Fintype.card I ≤ Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I := by
  classical
  let pr : (G × G × G) →* (A × A × A) :=
    { toFun := fun x => (π x.1, π x.2.1, π x.2.2)
      map_one' := by simp
      map_mul' := by intros; simp }
  have surj : Function.Surjective pr := by
    rintro ⟨a,b,c⟩
    obtain ⟨u,rfl⟩ := onto a
    obtain ⟨v,rfl⟩ := onto b
    obtain ⟨w,rfl⟩ := onto c
    exact ⟨(u,v,w), rfl⟩
  let inc (x : Word p (I ⊕ I ⊕ I)) :=
    (ι (fun i => x (.inl i)), ι (fun i => x (.inr (.inl i))), ι (fun i => x (.inr (.inr i))))
  have hi : Function.Injective inc := by
    intro x y e
    funext i
    rcases i with i | i | i
    · exact congrFun (inj (congrArg Prod.fst e)) i
    · exact congrFun (inj (congrArg (fun t => t.2.1) e)) i
    · exact congrFun (inj (congrArg (fun t => t.2.2) e)) i
  have ha (x y : Word p (I ⊕ I ⊕ I)) : inc (x + y) = inc x * inc y :=
    Prod.ext (add _ _) (Prod.ext (add _ _) (add _ _))
  have hk (g : G × G × G) : pr g = 1 ↔ ∃ v, inc v = g := by
    constructor
    · intro he
      obtain ⟨x,hx⟩ := (kernel g.1).mp (congrArg Prod.fst he)
      obtain ⟨y,hy⟩ := (kernel g.2.1).mp (congrArg (fun t => t.2.1) he)
      obtain ⟨z,hz⟩ := (kernel g.2.2).mp (congrArg (fun t => t.2.2) he)
      exact ⟨Sum.elim x (Sum.elim y z), Prod.ext hx (Prod.ext hy hz)⟩
    · rintro ⟨v,rfl⟩
      have ok (u : Word p I) : π (ι u) = 1 := (kernel _).mpr ⟨u,rfl⟩
      exact Prod.ext (ok _) (Prod.ext (ok _) (ok _))
  let f i u := L u i
  let g i u := M u i
  let l i (u : G) := N u⁻¹ i
  have step (i j k) : tri (f i) (g j) (l k) = Polynomial.X ^ h * H i j k := by
    rw [tri, Fintype.sum_prod_type]
    simpa only [f, g, l, inv_inv] using factor i j k
  let F₁ (i : Big B E F J) := pair (f (first i.1.1 i))
    (pair (g (second i.1.2.1 i)) (l (third i.1.2.2 i)))
  let F₂ (j : Big B E F J) := pair (g (second j.1.1 j))
    (pair (l (third j.1.2.1 j)) (f (first j.1.2.2 j)))
  let F₃ (k : Big B E F J) := pair (l (third k.1.1 k))
    (pair (f (first k.1.2.1 k)) (g (second k.1.2.2 k)))
  let P (i j k : Big B E F J) :=
    H (first i.1.1 i) (second j.1.1 j) (third k.1.1 k) *
    (H (first k.1.2.1 k) (second i.1.2.1 i) (third j.1.2.1 j) *
     H (first j.1.2.2 j) (second k.1.2.2 k) (third i.1.2.2 i))
  have fac (i j k : Big B E F J) :
      (∑ u, ∑ v, F₁ i u * (F₂ j v * F₃ k (u * v)⁻¹)) =
        Polynomial.X ^ (h + (h + h)) * P i j k := by
    rw [← Fintype.sum_prod_type' (fun u v => F₁ i u * (F₂ j v * F₃ k (u * v)⁻¹))]
    change tri (F₁ i) (F₂ j) (F₃ k) = _
    unfold F₁ F₂ F₃ P
    rw [join, join, rotate (f _) (g _) (l _), rotate (g _) (l _) (f _),
      rotate (f _) (g _) (l _), step, step, step, pow_add, pow_add]
    ac_rfl
  have lim (i j k : Big B E F J) :
      (P i j k).eval 0 = if cycle i j k then 1 else 0 := by
    simp only [P, eval_mul, limit, ← recognition, ite_mul, one_mul, zero_mul, ite_and]
  have bound := matrix_gap pr surj inc hi ha hk φ
    (fun u i => F₁ i u) (fun v j => F₂ j v) (fun w k => F₃ k w⁻¹) P _ fac lim
  simp only [Fintype.card_prod, Fintype.card_sum] at bound
  apply (Nat.pow_le_pow_iff_left (by decide : 3 ≠ 0)).mp
  convert bound using 1 <;> simp only [pow_add] <;> ring

end PrimeMatching.Border

#print axioms PrimeMatching.Border.rectangle_gap
