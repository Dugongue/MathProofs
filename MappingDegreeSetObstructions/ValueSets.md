# Value sets of π₁-surjective degrees: tori die, cubic forms are primitive

Status: written proofs, self-checked, not refereed. Classical theorems (Thue, Mahler, the nilpotent-generation lemma) are quoted. This file continues [TransferRigidity.md](TransferRigidity.md); notation is the same.

## 1. Torus targets give only finite sets or unions of ideals

**Theorem V.** Let n ≥ 2, let X be a closed oriented n-manifold, and let r be the rank of H¹(X; Z).
- If r = n, then D_surj(X, Tⁿ) ⊆ {0, ±c} for a single c.
- If r ≥ n + 1, then D_surj(X, Tⁿ) is a union of ideals gZ.

Proof.
- H¹(X; Z) = Hom(H₁X, Z) is free. A map X → Tⁿ is an n-tuple (a_1, …, a_n) of classes. It is π₁-surjective exactly when the tuple is saturated, that is, extends to a basis. Its degree is μ(a_1, …, a_n), where μ is the cup form.
- If r = n, a saturated tuple is a basis. Two bases differ by GL_n(Z), so the value is ±c.
- If r ≥ n + 1, fix a saturated tuple with value c ≠ 0 and complete it to a basis a_1, …, a_n, b_1, …, b_{r−n}. Let M be the span of a_n and the b_j, which has rank m = r − n + 1 ≥ 2. Let λ = μ(a_1, …, a_{n−1}, ·) restricted to M. Write λ = g·ℓ with ℓ a primitive covector on M; then c = λ(a_n) ∈ gZ.
- Choose a basis w_1, …, w_m of M with ℓ(w_1) = 1 and ℓ(w_j) = 0 for j ≥ 2. For any k, the vector w = k w_1 + w_2 is primitive in M. So (a_1, …, a_{n−1}, w) is saturated, and its value is λ(w) = kg. Thus gZ ⊆ D_surj, and every nonzero element of D_surj lies in such an ideal. ∎

**Corollary.**
- If A and B are both tori, the split degree set D_surj ∩ D_surj is finite or a union of ideals. Such a set is closed under multiplication by every integer, so the torus-piece route of TransferRigidity can never give a primitive set.
- More generally, a torus factor can only cut the other factor down by an ideal-union filter.

## 2. Stabilization kills primitivity

**Lemma S.** Let A be aspherical, and let m be at least the number of generators of π₁A. If X = X₀ # m(S¹ × S^{n−1}), then

  D_surj(X, A) = D(X, A) = D(X₀, A).

Proof.
- The neck sphere maps trivially, because π_{n−1}(A) = 0. So degrees add over the summands.
- A map from #m(S¹ × S^{n−1}) to A is classified by a homomorphism from a free group. It factors through a wedge of circles, so it has degree 0. Hence D(X, A) = D(X₀, A).
- Given f₀: X₀ → A of degree d, make it constant on a ball. Send the m circle factors to generators of π₁A. The result has degree d and is π₁-surjective. ∎

So D_surj(X, A) is closed under D(A, A) as soon as X has spare free π₁. A primitive split set needs sources with small fundamental group.

## 3. Nilpotent targets: the degree is a form in the H¹ classes

**Fact N** (standard). For a finitely generated nilpotent group G, a subgroup that maps onto G^{ab} is all of G. So a map X → A to a nilmanifold is π₁-surjective exactly when it is surjective on H₁.

**Heisenberg target** (Euler number 1). A homomorphism π₁X → H is a saturated pair (a, b) with a ∪ b = 0, together with a lift. Write θ for a cochain with dθ = a ∪ b. The degree is ⟨a ∪ b ∪ θ, [X]⟩, and it does not depend on the choice of θ.
- Under a ↦ sa and b ↦ tb, the degree scales by s²t², the squares seen in D(H, H).
- Fix a. Then the degree is a quadratic form q_a in b on W_a = {b : a ∪ b = 0}, taken modulo Za.
- If W_a / Za has rank 1, there are only two values ±c for this a.

**Remark Q (one quadratic slice is never primitive).** Let q be a primitive binary quadratic form of fundamental discriminant D. Let p ∤ 2D be a prime represented by the principal form, so that p = 𝔭𝔭̄ with 𝔭 narrowly principal. Then the set R(q) of values on primitive vectors satisfies p²·R(q) ⊆ R(q).

Proof. A value n is in R(q) when n is the norm of a primitive ideal I in the class of q. At most one of 𝔭, 𝔭̄ divides I. Multiply by the square of one that does not, or by 𝔭² if 𝔭 already divides I. The class does not change, the norm becomes p²n, and the ideal stays primitive. ∎

This is the composition mechanism. It explains why Heisenberg slices behave like cones. Over infinitely many slices a, no single p need work, so a union over all a is not settled by Remark Q.

## 4. Degree ≥ 3 forms are primitive (Thue–Mahler)

**Lemma TM.** Let F ∈ Z[x, y] be a binary form with at least three pairwise non-proportional linear factors over C, for example x³ + 2y³. Let S_1, …, S_t be subsets of the values of finitely many such forms F_1, …, F_t on primitive vectors, and let E be a finite set. Then no integer a with |a| ≥ 2 satisfies aT ⊆ T for any nonempty T ⊆ E ∪ S_1 ∪ … ∪ S_t outside {0}.

Moreover, the whole value set of one such F on primitive vectors is infinite.

Proof.
- Suppose aT ⊆ T and pick n₀ ∈ T, n₀ ≠ 0. Then a^k n₀ ∈ T for all k ≥ 0, and these values are pairwise distinct.
- All but finitely many of them lie in some S_i. By pigeonhole, one form F_i takes infinitely many values n₀a^k on primitive vectors.
- That gives infinitely many primitive solutions of F_i(x, y) = n₀·p₁^{e₁}⋯p_s^{e_s}, where the p_j are the primes dividing a. Mahler's theorem forbids this.
- Infinitude: by Thue, each nonzero value is taken by only finitely many primitive vectors. F has only finitely many primitive zeros. So infinitely many primitive vectors give infinitely many values. ∎

**Consequence.** Suppose that for some target A, the π₁-surjective degrees X → A are, apart from finitely many, values on primitive vectors of finitely many forms of degree ≥ 3 with three distinct linear factors. Then D_surj(X, A) is an infinite primitive set. So is its intersection with any union of ideals that keeps infinitely many values, for example a torus factor as in §1.

## 5. Where degree ≥ 3 can come from

- In dimension 3 the aspherical nilmanifolds are tori (forms linear in each class) and Heisenberg manifolds (quadratic slices, §3). Neither reaches the Thue–Mahler regime.
- Nilmanifolds of nilpotency class ≥ 3 can. Take the 4-dimensional filiform algebra with dx₃ = x₁x₂ and dx₄ = x₁x₃. A map is given by classes (a, b) and cochains θ₃, θ₄ with dθ₃ = ab and dθ₄ = aθ₃. The degree ⟨a b θ₃ θ₄, [X]⟩ scales as s⁴t³. With a fixed, it is cubic in b.
- So the mechanism needs dimension ≥ 4 and a target of class ≥ 3. This is a scaling heuristic, not a computed degree formula.

## 6. Status

- **Settled.** The torus value-set route is dead (Theorem V). Spare free π₁ kills primitivity (Lemma S). A single Heisenberg slice is closed under composition (Remark Q).
- **New positive tool.** Lemma TM: once the π₁-surjective degrees are governed by finitely many binary forms of degree ≥ 3, the set is infinite and primitive. This is the first unconditional source of primitive sets in this programme, but it is number theory, not yet topology.
- **Open.**
  1. Build X and a class-≥3 nilmanifold A so that, after normalizing by Aut(π₁A), the π₁-surjective maps X → A are finitely many families whose degree is a binary cubic in b with three distinct roots. This needs a realization theorem for Massey-product data, analogous to Sullivan's theorem for cup forms.
  2. Show that non-split maps add nothing to the connected sum (TransferRigidity, open step 2). Only then is D itself primitive, which is needed for the c.e. conjecture question.
