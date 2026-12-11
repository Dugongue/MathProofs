# Proofs

Notation as in README.md. All reductions are many-one and uniform in the instance. "Raw row" means an equation Σ a_{ij} B(u_i,v_j) = c with integer a_{ij} and integer constant vector c. A raw row is legal in LIT.

## 0. Two facts used throughout

**(F1) Homomorphisms transport solutions.** If φ: R → R′ is a ring map, a solution over R of a system with coefficients in P maps to a solution over R′. So H10_P(R) has the same yes-instances for any two rings with maps both ways ("hom-equivalent" rings).

**(F2) Lemma 7.4 over any ring (Manin).** Manin's proof of Lemma 7.4 uses only ring axioms. It introduces x₀, y₀ with x₀y₀ = 1 and x_i y₀ − x₀ y_i = 0, and replaces z_i z_j by x_i y_j. It turns a P-coefficient system into Q-DIFF = LIT(R, xy) with integer coefficients and integer constants. So H10_P(R) ≤_m LIT(R, xy). Conversely LIT(R,B) ≤_m H10_P(R) for every B, since a LIT instance is a system of integer polynomials.

Also: **coefficients from a ring S can be traded for constants from S.** For a ring element s, add a pair (x_s, y_s) with x_s y₀ = s and x_s y₀ − x₀ y_s = 0. Then z_s := x_s y₀ = s. A monomial s·z_i z_j becomes z_s w with w = z_i z_j, where w is introduced by one more quadratic row. This is used in the companion table package.

## 1. Theorem 1 (p = 1 over a domain)

Write B = S·D·T with S ∈ GL_m(Z), T ∈ GL_n(Z) and D the Smith form, diagonal entries d_1 | d_2 | … | d_k. Substituting u ↦ Sᵀu and v ↦ Tv is a bijection on R^m and R^n, since S and T are invertible over Z and hence over R. So LIT(R,B) = LIT(R,D). Let J = {ℓ ≤ k : d_ℓ ≠ 0 in R}. Coordinates outside J never occur, so LIT(R,D) = LIT(R,D′) with D′ = diag(d_ℓ)_{ℓ∈J}. If J = ∅, every row reads 0 = c_q in R, which is decidable because the characteristic of R is fixed. Assume J ≠ ∅ and reindex J = {1..k′}. In a domain each d_ℓ ≠ 0 is a non-zero-divisor, and so is det D′.

Given a Q-DIFF instance Σ a^{(q)}_{ij} x_i y_j = c_q, form Manin's system (7.15). It has unknowns u_i, v_j ∈ R^{k′} and the columns z_ℓ, w_ℓ of matrices Z, W. Its rows are:
- Σ a^{(q)}_{ij} u_iᵀD′v_j = d_1 c_q;
- z_kᵀD′w_ℓ = (D′)_{kℓ} (that is, ZᵀD′W = D′);
- (u_iᵀD′W)_ℓ = 0 and (ZᵀD′v_j)_ℓ = 0 for ℓ ≥ 2.

Each of these rows is a raw row with integer constants.

*Completeness.* Take Z = W = I, u_i = x_i e_1 and v_j = y_j e_1.

*Soundness.* From ZᵀD′W = D′ we get det Z · det W · det D′ = det D′, so det Z · det W = 1 and Z, W ∈ GL(R). Put ũ_i = Z^{-1}u_i and ṽ_j = W^{-1}v_j. Since D′ = Z^{-ᵀ}D′W^{-1}, we have ũ_iᵀD′ṽ_j = u_iᵀD′v_j. Also ũ_iᵀD′ = u_iᵀZ^{-ᵀ}D′ = u_iᵀD′W, whose coordinates ℓ ≥ 2 vanish. So d_ℓ ũ_{iℓ} = 0, hence ũ_{iℓ} = 0 for ℓ ≥ 2, and likewise for ṽ_j. The first rows now read d_1 Σ a ũ_{i1}ṽ_{j1} = d_1 c_q, and cancelling the non-zero-divisor d_1 gives a Q-DIFF solution. Together with (F2), LIT(R,B) ≡_m H10_P(R). ∎

## 2. Theorem 2 (Frobenius invariance)

R is reduced, so Frobenius is injective and R ⊂ R^{1/p} ⊂ … ⊂ R^perf = ⋃_k R^{1/p^k}. A solution in R is a solution in R^perf. Conversely, a solution of a finite system lies in some R^{1/p^k}. Apply the ring map R^{1/p^k} → R, y ↦ y^{p^k}. It fixes F_p, hence every coefficient, so it carries the solution into R. ∎

## 3. Theorem 3 (End(R_p))

U = Spec R_p = P¹ ∖ P¹(F_p), and R_p is the ring of functions regular on U (a localisation of F_p[x], hence normal). Its elements algebraic over F_p form F_p, because R_p ⊂ F_p(x).

Let φ be an endomorphism and t = φ(x). Then t^p − t = φ(x^p − x) is a unit. A constant t ∈ F_p has t^p − t = 0, so t is non-constant. Let k be maximal with t ∈ F_p(x)^{p^k}. Write t = g^{p^k} with g ∉ F_p(x)^p, so F_p(x)/F_p(g) is separable. The function g has the same poles as t, so g ∈ R_p.

For a geometric point P of U, t(P) = g(P)^{p^k}. The value t(P) is finite and not in F_p, because t ∈ R_p and t^p − t is a unit. Frobenius fixes P¹(F_p) setwise and is bijective on P¹(F̄_p), so g(P) ∉ P¹(F_p). Hence g^{-1}(P¹(F_p)) ⊂ P¹(F_p). Since g is surjective on geometric points, g permutes the p + 1 points of P¹(F_p), and each of them has a single preimage, of ramification index d = deg g.

The Hurwitz formula for the separable map g: P¹ → P¹ gives −2 = −2d + deg(Diff) with deg(Diff) ≥ Σ_P (e_P − 1) ≥ (p + 1)(d − 1). Hence (p − 1)(d − 1) ≤ 0 and d = 1. So g is a Möbius map with coefficients in F_p (g ∈ F_p(x)) preserving P¹(F_p), that is, g = σ(x) with σ ∈ PGL_2(F_p).

Each σ ∈ PGL_2(F_p) defines an automorphism of R_p, because it preserves U. Frobenius is an endomorphism, and the two commute because σ has F_p coefficients. ∎

## 4. Theorem 4

LIT(R_p, xy) ≡ H10_{F_p}(R_p) by Theorem 1. Also H10_{F_p}(R_p) = H10_{F_p}(R_p^perf) by Theorem 2, and the latter is a special case of H10(R_p^perf; x).

It remains to reduce H10(R_p^perf; x) to H10_{F_p}(R_p). Constants of R_p^perf are polynomials in x^{1/p^k} and 1/(x^p − x). Add an unknown z with z^{p^k} = x and an unknown w with w(x^p − x) = 1, so that the only remaining parameter is x. Now take an instance D(y; x) and map it to

  E := D(y; t) ∧ (t^p − t)s = 1, with t and s new unknowns.

(⇐) Suppose D(y; x) has a solution in R_p^{1/p^k}. Applying Frobenius^k gives a solution of D(y; x^{p^k}) in R_p. Then t = x^{p^k} satisfies t^p − t = (x^p − x)^{p^k}, a unit, so E is solvable.

(⇒) If E is solvable, then t^p − t is a unit, so x ↦ t defines an endomorphism, and by Theorem 3 t = σ(x)^{p^k}. Apply the automorphism σ^{-1}, which fixes F_p, to get a solution of D(y; x^{p^k}) in R_p. The isomorphism R_p → R_p^{1/p^k}, r ↦ r^{1/p^k}, sends x^{p^k} to x, so D(y; x) is solvable in R_p^{1/p^k} ⊂ R_p^perf. ∎

## 5. Theorem 5

*Decidable case.* We have B_A ⊗ R_p = multiplication in A ⊗ R_p = F_{p²}[x, 1/(x^p − x)] =: R′, and integer constants c ∈ Z² map onto F_{p²}. So LIT(R_p, B_A) is Q-DIFF over R′ with F_p coefficients and F_{p²} constants. Pick β ∈ F_{p²} ∖ F_p. The map x ↦ β is an F_{p²}-algebra retraction R′ → F_{p²}, because β^p − β ≠ 0. Since F_{p²} ⊂ R′, a system is solvable over R′ iff it is solvable over F_{p²}, which is a finite search. The ideal I = R′ is infinite.

*Rank-one case.* After changes of basis over F_p (GL(F_p) ⊂ GL(R_p)), λ∘B_{F_p} = c u_1v_1 with c ∈ F_p^× and λ the first coordinate. Integer constants reach every vector of F_p^p. Manin's system (7.8), Σ a B(u_i,v_j) = c_q B(e_1,e_1), is a raw row. Completeness: take u_i = x_i e_1 and v_j = y_j e_1. Soundness: the first coordinate reads c Σ a u_{i1}v_{j1} = c c_q, and c is a unit. So Q-DIFF over R_p ≤ LIT(R_p, B), and Theorems 1 and 4 apply. ∎

## 6. Theorem 6 and Proposition 6′

**Proposition 6′.** Let R = Z[x, 1/f] with f ∈ Z[x] primitive, and suppose that:
- (i) f(c) ≠ ±1 for all c ∈ Z;
- (ii) every t ∈ R with f(t) ∈ R^× satisfies x ∈ Z[t, 1/f(t)].

Then every endomorphism of R is an automorphism, and H10_Z(R) ≡_m H10(R; x). In particular H10_Z(R) is undecidable.

*Proof.* By Gauss's lemma (f primitive), R ∩ Q = Z: if r f^k ∈ Z[x] with r ∈ Q, then r ∈ Z. So a constant t = φ(x) would be an integer c with f(c) a unit of Z, which (i) excludes. Hence t is transcendental, and φ: Z[x] → R, x ↦ t, is injective. It extends injectively to the localisation R, since f(t) is a unit. By (ii) φ is surjective, so φ ∈ Aut(R).

Reduction: given D(y; x), output D(y; t) ∧ f(t)s = 1. If this is solvable, x ↦ t is an automorphism ψ, and applying ψ^{-1} gives a solution of D(y; x). The converse is trivial (take t = x). Coefficients in R reduce to coefficients in Z[x] by naming 1/f. H10(R; x) is H10 over R with coefficients in R, which is undecidable by Koymans–Pagano, Theorem 1.1, because R is infinite and finitely generated. ∎

**Theorem 6 (f = x² − x).** Condition (i) holds because c(c − 1) is even. For (ii): t(t − 1) is a unit, so t and t − 1 are units. Over Q̄ this means t: P¹ → P¹ satisfies t^{-1}{0, 1, ∞} ⊂ {0, 1, ∞}. Riemann–Hurwitz in characteristic 0 gives −2 = −2d + Σ(e_P − 1) ≥ −2d + 3d − 3, so d = 1. Then t is one of the six Möbius maps permuting {0, 1, ∞}: x, 1 − x, 1/x, 1/(1 − x), x/(x − 1), (x − 1)/x. In each case x ∈ Z[t, 1/(t² − t)], via respectively x = t, 1 − t, 1/t, 1 − 1/t, t/(t − 1), 1/(1 − t); the denominators t and t − 1 divide t² − t.

R has no map to Z (by (i)), no finite subring, and is not a finitely generated Z-module, so it lies in subcase (d). For p = 1, Theorem 1 gives LIT(R,B) ≡ H10_Z(R), which is undecidable. For B with an integral functional λ (choose it primitive) such that λ∘B = c·abᵀ has rank one, c ≠ 0 is a non-zero-divisor in the torsion-free ring R. Manin's Proposition 7.7 then runs verbatim: complete λ to a basis, and cancel c in the λ-coordinate. ∎

## 7. Self-check notes

- Theorem 1 uses "domain" only to make every nonzero d_ℓ and det D′ non-zero-divisors. Repository item (c) is the torsion-free special case.
- Theorem 4 needs Theorem 3 for all ring endomorphisms; every ring endomorphism fixes the prime field F_p, so Theorem 3 covers them all.
- Theorem 5 shows that "named multiples do not survive" (repository item (d)) is a real phenomenon and not an artefact of the proof.
- What is not claimed: undecidability for R_p, which is open question 1.
