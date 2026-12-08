# Proofs

Conventions. C is an irreducible curve over a number field K ⊂ Q̄ (given by equations). D ∈ K(C)[x] is squarefree of degree 2g + 2 with g ≥ 2. H_D : y² = D(x) is the hyperelliptic curve over the function field, with two points ∞⁺, ∞⁻ at infinity (over a quadratic extension if the leading coefficient is not a square). P_D = [∞⁺ − ∞⁻] ∈ J_D. C⁰ ⊂ C is the open set of "good" c: the coefficients of D are regular at c, the degree does not drop, and D(c) is squarefree. Its complement is finite and computable. For c ∈ C⁰(C) we write D(c), P_{D(c)}, J_{D(c)}.

Masser–Zannier, Acta Math. 225 (2020), Theorem 1.1:
(a) if P_D is not torsion and no elliptic curve in J_D (over an algebraic closure of Q̄(C)) contains a positive multiple of P_D, then only finitely many c ∈ C(C) make Pell's equation for D(c) solvable;
(b) if some elliptic curve E_D ⊂ J_D contains nP_D (n ≥ 1), there are infinitely many such c, unless an isogeny from E_D to a constant elliptic curve E_0 sends nP_D to a non-torsion constant point, in which case there are none;
(c) if P_D is torsion, all but finitely many c work.
In the remark after the theorem they say that which case holds is effectively decidable from D, and that in case (a) it is not known how to find the finite set effectively.

## 0. Two classical facts

**Fact 0.1 (Abel, Chebyshev).** Let D ∈ C[x] be squarefree of degree 2g + 2. Then A² − DB² = 1 has a solution with B ≠ 0 iff P_D is torsion, and the least degree of A over such solutions equals the order of P_D.

*Proof.* If A² − DB² = 1 and B ≠ 0, then f = A + B√D is a unit of C[x, √D]. Its divisor is supported at ∞^±. Since f · f^ι = 1 for the hyperelliptic involution ι, div f = n(∞⁻ − ∞⁺) with n = deg A ≥ 1 (the pole order of f at ∞⁺ is deg A). So the order m of P_D divides n. Conversely, if m P_D = 0, choose f with div f = m(∞⁻ − ∞⁺). Then f · f^ι has trivial divisor, hence is a constant κ. Replacing f by f/√κ gives f f^ι = 1, and writing f = A + B√D gives a solution with deg A = m. ∎

**Fact 0.2.** For a single D ∈ Q̄[x] (squarefree or not), solvability of Pell's equation with B ≠ 0, also with finitely many prescribed jet conditions on A and B, is decidable. This is Theorem B of the package PolynomialPointsOnTwistedTori; for squarefree D without jets it is also classical, via a computable bound on torsion orders on abelian varieties over number fields obtained by reduction modulo two primes of good reduction.

## 1. The Kuga-variety picture and optimal points (Lemma 1)

Over a finite étale cover C' → C⁰, of degree at most |Sp_{2g}(F_3)| and computable, the Jacobians J_{D(c)} acquire principal polarisation and full level-3 structure. We get a classifying map φ : C' → A := A_{g,3} and a lift ψ : C' → X, where X → A is the universal abelian scheme. ψ(c') is the point P_{D(c)} of the fibre over φ(c'). X is a mixed Shimura variety, a Kuga variety (Pink), with underlying group GSp_{2g} ⋉ V_{2g}.

We use three standard properties of special subvarieties of X (Pink 2005; Gao 2017, for Kuga varieties):
- (P1) the image in A of a special subvariety of X is a special subvariety of A;
- (P2) if S ⊂ A is special and t is a torsion multisection of X|_S, every irreducible component of t is special;
- (P3) a special subvariety Y of X with image S is an irreducible component of t + B, with B an abelian subscheme of X|_S and t a torsion multisection.

For a subvariety W, ⟨W⟩ is the smallest special subvariety containing it, and the defect is δ(W) = dim⟨W⟩ − dim W. W ⊂ V is optimal in V if every W' with W ⊊ W' ⊂ V has δ(W') > δ(W).

If ψ is constant, the pair (J_{D(c)}, P_{D(c)}) is constant up to isomorphism. Then P_{D(c)} is torsion either for all c or for none, and in case (a) it is torsion for none. Otherwise let V be the Zariski closure of ψ(C'), an irreducible curve, with ψ : C' → V finite of degree e', which is computable.

**Lemma 1.** Let c ∈ C⁰ with P_{D(c)} torsion, let c' lie over c, x = ψ(c') and b = φ(c').
(i) In case (a), x is an optimal point of V.
(ii) If P_D generates an elliptic subscheme (up to multiples), then x is optimal only if ⟨b⟩ ⊊ ⟨φ(C')⟩. In particular, for b outside a proper special subvariety, x is never optimal.

*Proof.* By (P2) the component of the torsion multisection through x over S_b := ⟨b⟩ is special, so δ(x) ≤ dim S_b. Let Y = ⟨V⟩ with image S_Y. By (P1), S_Y is special and contains φ(C'), so S_Y ⊇ S_b. By (P3), Y is a component of t + B. Hence, after a finite base change C'' → C' over which t becomes a section of some order m, the section mP lies in B|_{C''}. So the generic fibre of B is an abelian subvariety of J_D containing a positive multiple of P_D.

(i) In case (a), P_D is not torsion and no elliptic curve contains a positive multiple of it, so B has relative dimension r ≥ 2. Then δ(V) = dim S_Y + r − 1 ≥ dim S_Y + 1 > dim S_b ≥ δ(x). The only subvariety of the curve V strictly containing x is V itself, so x is optimal.

(ii) If B can have relative dimension 1, then δ(V) can equal dim S_Y, and δ(x) = dim S_b can equal dim S_Y when S_b = S_Y. ∎

**Consistency with Masser–Zannier (reverse direction).** Lemma 1 reproduces the trichotomy.
- In case (a) the torsion values are optimal points of a curve, so they are finite under Zilber–Pink.
- In case (b) torsion values over base points that are not more special than the image are not optimal, so Zilber–Pink predicts nothing and infinitely many values do occur.
- For g = 1 (D of degree 4), J_D is itself an elliptic curve, so case (a) never occurs. This matches the classical fact that Pellian quartics are dense in every non-trivial family, and Masser–Zannier's examples x⁴ + x + t and x⁶ + x² + t (the latter has J_D containing an elliptic curve).
So the announced Zilber–Pink statement, read through Lemma 1, is consistent with Theorem 1.1 of Masser–Zannier in every case.

## 2. Effective computation in case (a) (Theorem 2)

**Reading of the announced statements.**

*ZilberPinkConjecture.lean, MixedShimuraBounds.EffectiveBound.* The datum is a Lie lattice with weight grading 0, 1, 2 (here weight 2 is zero), a base point and an arithmetic subgroup Γ ⊂ GL_n(Z) of index ≤ s among the automorphisms, with structure constants and size ≤ s. For every closed set V cut out by forms of weight ≤ δ, the set of optimal subvarieties of V has at most ack(26, δ + s + 1) elements, and each is a component of a set cut out in weight ≤ ack(26, δ + s + 1).

We read "closed set", "subvariety" and "special" in the Lean statement as the analytic preimages of algebraic subvarieties and of special subvarieties of Pink's mixed Shimura variety. We did not verify this encoding line by line.

This statement gives a count. For zero-dimensional optimal subvarieties the weight clause carries no information (a point is always an isolated zero of forms vanishing there, once the weight is large enough to separate points). No height bound is given. A count by itself does not yield an algorithm: one can enumerate candidates, but cannot stop if fewer than the bound exist.

*TorsionConjecture.lean, Torsion, second conjunct.* For every number field K ⊂ Q̄ with [K : Q] ≤ d and every abelian variety A/K of dimension ≤ g, #A(K)_tors ≤ bound(g, d) = (ack(6, g + 9)·d)^{ack(6, g + 9)}.

**Theorem 2.** Assume both statements. In case (a), the finite set T = {c ∈ C⁰(C) : Pell's equation for D(c) is solvable} is computable from (K, C, D).

*Proof.*

Step 1 (count). By Lemma 1(i), every c ∈ T gives optimal points ψ(c') of V. Distinct c have disjoint fibres in C', and each point of V has at most e' preimages. Hence |T| ≤ e'·N with N = ack(26, δ + s + 1). Here s is computable from g and the level (the datum sp_{2g} ⋉ Q^{2g} and the index of the level-3 group). δ is any weight in which the closed analytic set V is cut out. An upper bound for δ follows from the degree of V in an explicit projective model of the (compactified) Kuga variety given by modular and Jacobi forms of known weight: V is cut out by forms of weight ≤ (degree of V)·(weight of the embedding). This is the weakest step; see the README.

Step 2 (degree). C, D and C⁰ are defined over K. For σ ∈ Gal(Q̄/K), applying σ to the coefficients of a solution (A, B) for D(c) gives a solution for D(σc). So T is Gal(Q̄/K)-stable, and in particular consists of algebraic points. The orbit of c ∈ T lies in T, so [K(c) : K] ≤ |T| ≤ e'N.

Step 3 (order). For c ∈ T, J_{D(c)} is an abelian variety of dimension g over F = K(c) (up to the quadratic extension needed to make ∞^± rational, which at most doubles the degree), and P_{D(c)} ∈ J_{D(c)}(F) is torsion. By Torsion its order is at most M := bound(g, 2[K : Q]e'N).

Step 4 (elimination). By Fact 0.1, c ∈ C⁰ lies in T iff there is a solution with 1 ≤ deg A ≤ M. For each n ≤ M, the conditions "A of degree n, B of degree n − g − 1, A² − D(c)B² = 1 coefficientwise, c ∈ C⁰" form a polynomial system in finitely many unknowns over K. Elimination computes the projection Z_n ⊂ C⁰ as a constructible set. Then T = ⋃_{n ≤ M} Z_n, computed exactly. ∎

*Variant without the torsion statement.* Step 3 can be replaced by Silverman's specialisation theorem. Since P_D is not torsion, the c with P_{D(c)} torsion have height ≤ h_0, with h_0 computable from explicit height comparisons. With the degree bound of Step 2, Northcott gives a finite, enumerable list of candidates, each tested by Fact 0.2. This uses the Zilber–Pink count and only known results. We have not checked that the constants in Silverman's theorem are explicit for families of hyperelliptic Jacobians; the Torsion route avoids heights.

## 3. Decision procedures (Corollaries 3, 4)

**Corollary 3.** Under the two statements, given (K, C, D) with D squarefree of degree ≥ 6, one can decide whether some c ∈ C(C) makes A² − D(c)B² = 1, B ≠ 0, solvable in C[x].

*Proof.* The finitely many c ∉ C⁰ are computed and each is tested by Fact 0.2. On C⁰, first decide which of the cases (a), (b), (c) holds (Masser–Zannier, remark after Theorem 1.1; this includes the two sub-cases of (b)).
- In case (c) the answer is yes.
- In case (b) it is yes, except in the constant-isogeny sub-case, where C⁰ contributes nothing.
- In case (a), compute T by Theorem 2.
∎

**Corollary 4 (fibre dimension 2 over C[z]).** Consider systems over C[z] with:
- two constant unknowns c₁, c₂, constrained to an affine plane curve G(c₁, c₂) = 0 over Q̄;
- two unknowns A, B ∈ C[z] with A² − D(c, z)B² = 1 and B ≠ 0, where D ∈ Q̄[c₁, c₂][z] is in case (a) over the function field of {G = 0};
- finitely many jet conditions: polynomial relations, with coefficients in Q̄[c], among finitely many Taylor coefficients of A and B at finitely many points z₀ ∈ Q̄.

Under the two statements, solvability of such a system is decidable.

Written over C[z], each constant unknown is cut out by c_i(c_i u_i − 1) = 0. The main component of the generic fibre over C(z) is the curve {G = 0} in the torus G_m², times a non-split one-dimensional torus, so it has dimension 2.

*Proof.* Every solution has c ∈ T or c ∉ C⁰, a finite computable set of algebraic points (Theorem 2). For each such c, the specialised system is a single twisted torus over Q̄[z] with jet conditions, which Fact 0.2 decides. ∎

In cases (b) and (c) with jets, c ranges over an infinite set. The jet conditions then become a family, in the parameter c, of exponential conditions in the Pell exponent. We leave this OPEN.

**Comparison with products of tori.** ProductsOfPellToriOverPolynomialRings shows that a product of two Pell tori linked by one jet condition already contains every problem "integer zero of P(n₁, n₂)". In the class of Corollary 4 the two directions of the fibre are a curve of constants and one torus, and the only coupling is through the constant point. This is why the unlikely-intersection structure (finitely many special parameters) is available here but not there.

## 4. Products of two Pell tori with a polynomial link (Proposition 5)

Theorem 1 of ProductsOfPellToriOverPolynomialRings: for P ∈ Z[n₁, n₂], the system a_i² − (z² − 1)b_i² = 1 (i = 1, 2), (z − 1)h = P(b₁, b₂) is C[z]-solvable iff P has an integer zero.

**Proposition 5.** Assume the announced statement EffectiveMordell.lean, CurveHeights.Plane. Then "does P ∈ Z[n₁, n₂] have an integer zero?" is decidable. Hence so is the two-torus system above.

*Reading.* CurveHeights.Plane says: for a number field K of degree d and G ∈ K[X, Y] of total degree ≤ δ, irreducible over Q̄ with smooth projective model of genus ≥ 2, and with coefficients of absolute log height ≤ H, every K-point of G = 0 has coordinates of absolute log height
≤ (15δd)^{2·10⁹ d}(1 + H + log|disc K|) + (15δd)^{4·10¹⁶ d}.

*Proof.* Factor P over Q and treat each irreducible factor F.
- If F is not absolutely irreducible, its rational points lie on the intersection of two distinct conjugate components: a finite, computable set.
- If F is absolutely irreducible, compute the geometric genus.
  - Genus ≥ 2: the statement with K = Q bounds the height of all rational points. Enumerate them and test integrality.
  - Genus 1: integral points are effectively bounded (Baker–Coates, KNOWN).
  - Genus 0: integral points are effectively decidable. With ≥ 3 points at infinity they are bounded, by Baker's method via S-unit equations; with ≤ 2 points at infinity there are parametric or norm-form algorithms (Poulakis–Voskresenskaya). This is KNOWN; we cite it and did not re-verify it.
∎

This makes the polynomial-link two-torus stratum decidable conditionally. The general two-torus links of Proposition 4 there also involve exponential terms γ^{n_i} from jets at split points. They lead to two-exponent exponential–polynomial equations, which remain OPEN here.

## 5. Self-check

- Quantifiers. N depends on δ and s, both determined by the input. M depends on N. All bounds are computable functions of the input.
- Which statement is used. Only MixedShimura EffectiveBound (a count) and the K-rational part of Torsion. The Zilber–Pink finiteness itself is not needed, since case (a) finiteness is Masser–Zannier.
- Galois step. This uses only that the Pell condition is algebraic with coefficients in K, not any Galois-equivariance of the Lean "forms".
- Field. The Lean Zilber–Pink is a statement over C. The finite set is automatically algebraic.
- Weakest steps.
  1. A computable bound for δ, which needs an explicit automorphic model of the Kuga variety.
  2. The fidelity of the Lean encoding of mixed Shimura varieties.
  3. (P1)–(P3), quoted from the literature for Kuga varieties.
