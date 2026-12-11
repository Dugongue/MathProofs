# Proofs

Notation as in the README. G_K = Gal(ℚ̄/K).

## 0. What 31 gives

`HeightGap` (LangSilvermanConjecture.lean) applies to every number field F, every abelian variety A′/F, every embedding c′ of A′, with B(F) = (2[F:ℚ])^{ack(32, dim A′)}. It says:

- (gap) every non-torsion P ∈ A′(F) has ĥ_{c′}(P) ≥ 1/B(F);
- (count) for every subgroup Γ ⊂ A′(F) of rank ≤ r and every T ∈ ℕ, #{P ∈ Γ : ĥ_{c′}(P) ≤ T} ≤ B(F)·(⌊√(B(F)T)⌋ + 1)^r.

Take Γ = A′(F)_tors, r = 0 and T = 0. Torsion points have ĥ = 0, so #A′(F)_tors ≤ B(F). Hence every torsion point of A′(F) has order ≤ B(F).

We apply this to A′ = A_N and c′ = c_N, the base changes to a finite extension N of K. Canonical heights are computed from absolute heights, so ĥ_{c_N}(P) = ĥ_c(P) for P ∈ A(N).

**Properties of ĥ.** ĥ(P) = lim h(nP)/n² is the quadratic part of a Weil height for an ample class, so q = ĥ is a positive semidefinite quadratic form on A(ℚ̄)⊗ℝ. It vanishes on torsion, and q(a + τ) = q(a) for τ torsion. The embedding is defined over K, so h(σP) = h(P) for σ ∈ G_K, hence q(σP) = q(P). The parallelogram law gives q(a − b) ≤ 2q(a) + 2q(b).

## 1. Lemma (Galois-small points descend)

Let x ∈ A(ℚ̄), [K(x):K] ≤ m, and let N be the Galois closure of K(x) over K. Then [N:K] ≤ m!, so [N:ℚ] ≤ d·m! and B(N) ≤ B_m. For σ ∈ G_K, σx ∈ A(N), so t_σ := σx − x ∈ A(N).

(a) If ĥ(t_σ) < 1/B_m ≤ 1/B(N), the gap clause forces t_σ to be torsion. Its order is ≤ B(N) ≤ B_m, so it divides M_m. Hence σ(M_m x) = M_m x for all σ, and M_m x ∈ A(K).

(b) Suppose x = y′ + z with y′ ∈ A(K)_div and ĥ(z) < ε_m = 1/(4B_m). If ny′ ∈ A(K), then n(σy′ − y′) = 0, so σy′ − y′ is torsion. Hence

  ĥ(t_σ) = q((σy′ − y′) + (σz − z)) = q(σz − z) ≤ 2q(σz) + 2q(z) = 4q(z) < 1/B_m. ∎

## 2. Theorem A

Let x be in the set. By the Lemma, M_m x ∈ J(K). By Lemma 1(b),(c) of DivisionHullPointsOverTheCMCompositumUniformly (Abel–Jacobi embedding with a K-rational base point), either x ∈ C(K) or x ∈ C ∩ (C + t) for some 0 ≠ t ∈ J[M_m]. There are at most 2(M_m^{2g} − 1) points of the second kind. By 23 (`Count`), #C(K) ≤ ack(11, g + d + 5). ∎

## 3. Theorem B

By the Lemma, y := M_m x ∈ A(K) ∩ [M_m](X). Steps 2–5 of the proof of Theorem B in DivisionHullPointsOverTheCMCompositumUniformly, with M replaced by M_m, give the following:

- X_{M_m} = [M_m](X) contains no abelian translate, so all its subvarieties are of general type (Ueno);
- X_{M_m} has degree ≤ M_m^{2(g−1)}δ, so on each affine chart it is cut out by polynomials of degree ≤ σ in n ≤ σ variables;
- 28 (`Count`, with no transcendental parameters) gives #X_{M_m}(K) ≤ (n + 1)·ack(23, σ + 1).

Each y has at most #A[M_m] = M_m^{2g} preimages. ∎

## 4. Self-check

- The gap is applied over N, the Galois closure of K(x), and not over K. This is why the degree bound m is needed and why ε_m depends on m. Over an infinite field, 31 gives nothing.
- Torsion translation invariance q(a + τ) = q(a) holds for the quadratic part only. That is the limit defining ĥ in the Lean file (`canon`).
- When dim X = 1 and X is a smooth genus-g′ curve in its own Jacobian, Theorem A gives the sharper additive bound. Theorem B's bound is multiplicative in M^{2g}.
