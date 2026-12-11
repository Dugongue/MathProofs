# Proofs

G_K = Gal(ℚ̄/K). L = K·ℚ^{CM}.

## 0. The field L

Let S be the set of "CM numbers" in the Lean sense: x ∈ ℚ̄ such that there is y with e(y) = conj(e(x)) for every embedding e: ℚ̄ → ℂ. If x ∈ S has witness y and τ ∈ Aut(ℚ̄), then τy is a witness for τx, because e(τy) = (e∘τ)(y) = conj((e∘τ)(x)) = conj(e(τx)). So S is Aut(ℚ̄)-stable, the field ℚ(S) is Galois over ℚ, and L = K(S) is Galois over K.

The clause `TorsionCM` of 32 bounds the set of torsion points fixed by every K-automorphism of ℚ̄ that fixes S pointwise. That set is A(L)_tors. So #A(L)_tors ≤ T(g, d) when dim A ≤ g and [K:ℚ] ≤ d. The clause `CMFieldProperties` puts every root of unity and every element of a totally real or CM number field in S, so L ⊃ K·ℚ^{ab}·ℚ^{tr}.

## 1. Lemma 1

**(a)** Let L/K be Galois and suppose every element of A(L)_tors has order dividing M. Let x ∈ A(L) with nx ∈ A(K). For σ ∈ G_K, σx ∈ A(L) because L is Galois over K, and n(σx − x) = σ(nx) − nx = 0. So t_σ := σx − x ∈ A(L)_tors and Mt_σ = 0. Hence σ(Mx) = Mx for all σ ∈ G_K, i.e. Mx ∈ A(K).

**(b)** Let C/K have genus g ≥ 2 and P_0 ∈ C(K), and let j: C → J, P ↦ [P − P_0], be the Abel–Jacobi embedding, a closed immersion over K. Identify C with j(C). Let x ∈ C(ℚ̄) with y := Mx ∈ J(K).

- If x is the only point of C in x + J[M], then for σ ∈ G_K we have σx ∈ C and Mσx = σy = y, so σx − x ∈ J[M]. Hence σx ∈ C ∩ (x + J[M]) = {x}. So x ∈ C(K).
- Otherwise there is x′ ∈ C, x′ ≠ x, with t := x − x′ ∈ J[M] ∖ {0}. Then x ∈ C ∩ (C + t).

**(c) Claim:** #(C ∩ (C + t)) ≤ 2 for t ≠ 0. Points of C ∩ (C + t) correspond to pairs (P, Q) of points of C with [P − Q] = t, and P ≠ Q since t ≠ 0. Suppose (P_1, Q_1) and (P_2, Q_2) are two such pairs with P_1 ≠ P_2. Then P_1 + Q_2 ~ P_2 + Q_1. These two effective divisors are different: equality would force P_1 = Q_1, since P_1 ≠ P_2. So C has a g^1_2, hence is hyperelliptic with involution ι, and both divisors are fibres of the unique g^1_2. This gives Q_2 = ιP_1 and Q_1 = ιP_2. A third pair (P_3, Q_3) with P_3 ∉ {P_1, P_2} would give Q_1 = ιP_3 in the same way, so ιP_2 = ιP_3, a contradiction. So there are at most two pairs, and at most one if C is not hyperelliptic.

Summing over t ∈ J[M] ∖ {0} gives at most 2(M^{2g} − 1) points of the second type. ∎

## 2. Theorem A

Let x ∈ C(L) ∩ J(K)_div. By §0, every element of J(L)_tors has order ≤ T(g,d), hence order dividing M = lcm(1..T). By Lemma 1(a), Mx ∈ J(K). By Lemma 1(b), x ∈ C(K) or x lies in the second-type set. By 23 (`Count`), #C(K) ≤ ack(11, g + [K:ℚ] + 5) ≤ ack(11, g + d + 5), since ack(11, ·) is increasing. With Lemma 1(c) this gives

  #(C(L) ∩ J(K)_div) ≤ ack(11, g + d + 5) + 2M^{2g}. ∎

## 3. Theorem B

**Step 1: Mx ∈ A(K).** Let x ∈ X(L) ∩ A(K)_div. As in Theorem A, by 32 and Lemma 1(a), y := Mx ∈ A(K), and y ∈ [M](X) =: X_M.

**Step 2: X_M contains no translate of a positive-dimensional abelian subvariety.** Suppose z + B ⊂ X_M with B ≠ 0. Then X ∩ [M]^{−1}(z + B) maps onto z + B, so some irreducible component Z of it dominates z + B. Now [M]^{−1}(z + B) is a finite union of translates of B̃, the identity component of [M]^{−1}(B), and [M]: B̃ → B is an isogeny. So Z lies in one translate z′ + B̃. Also dim Z ≥ dim B = dim B̃. Hence Z = z′ + B̃ ⊂ X, a contradiction.

**Step 3: every subvariety of X_M is of general type.** By Ueno's theorem (cited by name), a closed subvariety Y of an abelian variety is of general type iff its stabiliser is finite. If Stab(Y) were infinite, Y would contain a translate of Stab(Y)°, which Step 2 excludes. Zero-dimensional subvarieties satisfy the Lean predicate vacuously, since a field has no discrete valuation rings containing it.

**Step 4: equations.** O(1)|_A is ample and [M]^*O(1) is numerically equivalent to O(1)^{⊗M²}. Hence

  deg(X_M)·deg([M]|_X) = M^{2 dim X}·δ,

so deg X_M ≤ M^{2(g−1)}δ (dim X ≤ g − 1, because X ≠ A). An irreducible Y ⊂ ℙ^n of degree e and dimension r is the set-theoretic intersection of hypersurfaces of degree ≤ e. For q ∉ Y, choose a linear space Λ of dimension n − r − 2 such that the span ⟨Λ, q⟩ (dimension n − r − 1) misses Y. A general choice works, since r + (n − r − 1) < n. The cone over the projection of Y from Λ is a hypersurface of degree ≤ e that contains Y and not q. On the chart U_i ≅ 𝔸^n, X_M ∩ U_i is therefore cut out by polynomials of degree ≤ σ in n ≤ σ variables.

**Step 5: count.** Each K-point of X_M lies in some chart U_i with K-coordinates. Statement 28, clause `Count`, applies with no transcendental parameters (t = ∅), the number field K of degree ≤ σ, and X_M ∩ U_i, which is hereditarily of general type by Step 3. It gives at most ack(23, σ + 1) K-points per chart. So #X_M(K) ≤ (n + 1)·ack(23, σ + 1). Each y has at most #A[M] = M^{2g} preimages x. ∎

## 4. Corollary C

Take K = ℚ, d = 1. Then ℚ^{ab} and ℚ^{tr} are contained in L = ℚ^{CM} (§0). ∎

## 5. Proposition D

(i) If the conclusion of Theorem A holds with some bound G(g, d), then C(K) ⊂ C(L) ∩ J(K)_div, because points of C(K) map into J(K). So #C(K) ≤ G(g, d) for pointed curves. Conversely, Theorem A derives the division-hull bound from 32 and any uniform pointed Mordell bound. Only the K-point count of 23 enters the proof.

(ii) J(K)_div has finite rank, so C ∩ J(K)_div is finite by Mordell–Lang for finite-rank groups (Faltings plus Hindry/McQuillan; cited). For y² = f(x) over ℚ with deg f ≥ 5 squarefree, each x_0 ∈ ℚ gives the point (x_0, √f(x_0)) over ℚ(√f(x_0)) ⊂ ℚ^{ab}. ∎

## 6. Proposition E

The second-type set is contained in ⋃_{t ∈ J[M]∖0} C ∩ (C + t). This is a finite set of algebraic points computable from equations for C and J (explicit Riemann–Roch on C: solve [P − Q] = t). For each candidate x:

- test Mx ∈ J(K) by computing Mx and checking G_K-invariance;
- test x ∈ C(L), that is, the coordinates of x lie in K·ℚ(S). Let N be the Galois closure over ℚ of K(x). An element lies in K·ℚ(S) iff it is fixed by every element of Gal(N/K) that fixes N ∩ ℚ(S). The subfield N ∩ ℚ(S) of N is the largest subfield on which all complex conjugations (the conjugates of a fixed complex conjugation in Gal(N/ℚ)) induce the same automorphism, so it is computable from Gal(N/ℚ).

C(K) is supplied by any effective Mordell statement. ∎

## 7. Self-check

- Lemma 1(c) uses the Abel–Jacobi embedding. For a general curve in a general abelian variety, Theorem B replaces it by the fibre count M^{2g}.
- The constant in Theorem A uses 23 at the field K itself, not at a field of growing degree. This is the point: the infinite field enters only through torsion.
- In Theorem B, the uniformity of 28 in the coefficients (they range over an algebraically closed k) is essential: the equations of X_M are not controlled in height.
