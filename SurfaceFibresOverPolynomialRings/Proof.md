# Surface fibres over polynomial rings: proofs

Written proof, not independently audited.

## 0. Setting

k = Q̄ (or C), K = k(z). A finite system S ⊂ k[z][x_1, …, x_n] defines V ⊂ A^n_{k[z]}. A polynomial solution is a point P ∈ V(k[z]); it lies on a horizontal irreducible component Z of V (one dominating A¹), and Z_η denotes its generic fibre over K. The *fibre dimension* of S is max dim Z_η. Hilbert's tenth problem over C[z] in fibre dimension ≤ 1 is decidable unconditionally (`UnconditionalPolynomialSectionsOfCurveFamilies`, Corollary 3.2, building on `PolynomialSectionsOfHyperbolicCurveFamilies` and `PolynomialPointsOnTwistedTori`); it is undecidable in fibre dimension 11 (`ProductsOfPellToriOverPolynomialRings`; 9 conditional on a preprint, `PellExponentialLinksOverPolynomialRings`). This note maps fibre dimension 2.

We use repeatedly that for each horizontal component Z one can compute Z_η, its singular and non-normal loci, and the polynomial points lying on any closed subset of Z of smaller fibre dimension can be decided by the fibre-dimension-≤ 1 algorithm applied to S plus the equations of that subset.

**Height of a rational function.** For α ∈ K, H(α) := the degree of α as a rational function, i.e. its total pole order on P¹. For a polynomial, H = degree.

## 1. The degree principle

Call an affine K-variety Y *degree-bounded* if for every finite B ⊂ A¹ and every finite set of generators y_1, …, y_m of K[Y] one can compute H_0 such that every point y ∈ Y(K) with all y_i(y) regular on A¹ ∖ B has H(y_i(y)) ≤ H_0 for all i.

**Lemma 1.1.** (a) A smooth geometrically integral affine curve Y over K of hyperbolic type (2g − 2 + r > 0, g the genus of the completion, r the number of points at infinity over K̄) is degree-bounded.
(b) A split torus G_m^d over K is degree-bounded in the following weaker but sufficient sense: if y_1, …, y_d and their inverses all have numerators dividing a fixed c ∈ k[z] ∖ 0 (with denominators c), then H(y_i) ≤ 2 deg c.
(c) Products of degree-bounded varieties are degree-bounded.

*Proof.* (a) This is Theorem 3.1 of `UnconditionalPolynomialSectionsOfCurveFamilies` together with Lemma 2.2 there: the proof first removes a finite set B of bad points and works over U = A¹ ∖ B, so it applies verbatim to points integral over A¹ ∖ B for any finite B, and the total pole order of a coordinate along the section is bounded by the intersection number (y_i)_∞·σ, which Lemma 2.1 and the Esnault–Viehweg bound control. (b) If c·y = u and c·y^{−1} = v with u, v ∈ k[z], then uv = c², so u | c² and H(y) = H(u/c) ≤ max(deg u, deg c) ≤ 2 deg c. (c) Coordinates of a product are the union of coordinates. ∎

(We state (b) separately because a split torus is not degree-bounded in the sense of the definition: S-units with S = B ∪ {∞} have unbounded exponents at B. What saves the argument is that the inverse coordinates are also regular on Z_η, which bounds the exponents.)

**Lemma 1.2 (roots of monic equations).** If x ∈ k[z] satisfies x^d + α_1 x^{d−1} + … + α_d = 0 with α_l ∈ K, then deg x ≤ max_l H(α_l)/l.

*Proof.* With v = v_∞ (v(z) = −1), if v(x) < min_l v(α_l)/l then v(x^d) < v(α_l x^{d−l}) for every l, so the term x^d cannot cancel. Hence −v(x) ≤ max_l (−v(α_l))/l ≤ max_l H(α_l)/l. ∎

**Theorem A (degree principle).** Let Z be a horizontal component with Z_η affine, and suppose there is a finite K-morphism φ: Z_η → Y_1 × … × Y_r where each Y_i is either a smooth geometrically integral affine curve of hyperbolic type or a split torus G_m^{d_i}. Then there is a computable D such that every polynomial point on Z has all coordinates of degree ≤ D. Consequently the existence of polynomial points on Z is decidable.

*Proof.* The coordinates of φ are regular functions on Z_η: φ^*y = f_y/c with f_y ∈ k[z][Z] (the coordinate ring of the model) and one common c ∈ k[z] ∖ 0. For a polynomial point P, c·y(φ(P)) = f_y(P) ∈ k[z].

Hyperbolic factors: the point φ_i(P) ∈ Y_i(K) is integral over A¹ ∖ Z(c), so Lemma 1.1(a) bounds the heights of its coordinates. Split-torus factors: the coordinates t and t^{−1} are both regular on Y_i, hence on Z_η, so Lemma 1.1(b) applies with this c. Hence every coordinate of φ(P) has height ≤ H_1, computable.

Since φ is finite, K[Z_η] is integral over K[Y_1 × … × Y_r]: each x_j satisfies a monic equation x_j^d + Σ_l a_{jl} x_j^{d−l} = 0 with a_{jl} ∈ K[Y_1 × … × Y_r], computable. Each a_{jl}(φ(P)) is a fixed polynomial (coefficients in K) in the coordinates of φ(P), so its height is ≤ H_2, computable from H_1 and the coefficients. Lemma 1.2 gives deg x_j(P) ≤ H_2.

Decision: polynomial points of degree ≤ D form the k-points of an explicit affine variety in the coefficients; non-emptiness is decided by Gröbner bases. ∎

**Corollary A1.** The following components have polynomial points of computably bounded degree, so C[z]-solvability through them is decidable, in every fibre dimension:
1. Z_η a closed subvariety of a split torus G_m^d (more generally, finite over one). In particular, **for systems all of whose horizontal components are of this kind, H10 over C[z] is decidable whatever the fibre dimension.** (Directly: the units of k[z] are the constants, so polynomial points are γ·m(z) with γ ∈ (k^*)^d and m in a finite computable list.)
2. Z_η finite over a product of hyperbolic affine curves, e.g. a product of two hyperbolic curves, or a surface of general type that is a finite cover of such a product.
3. Z_η finite over a product of hyperbolic curves and split tori (e.g. hyperbolic curve × G_m).

*Proof.* Theorem A. ∎

What Theorem A excludes is exactly what can carry unbounded degrees: factors A¹ (polynomials are free) and non-split one-dimensional tori with the place ∞ split (Pell tori, whose integral points are u^n, n ∈ Z).

## 2. The lower bound in fibre dimension 2

**Theorem B (from `ProductsOfPellToriOverPolynomialRings`, restated).** For P ∈ Z[n_1, n_2], the system

    a_1² − (z² − 1) b_1² = 1,  a_2² − (z² − 1) b_2² = 1,  (z − 1)·h = P(b_1, b_2)

has generic fibre a two-dimensional torus (h is determined by the other unknowns) and has a solution in C[z] iff P(n_1, n_2) = 0 has a solution in Z².

*Proof.* Polynomial solutions of a² − (z² − 1)b² = 1 are ±(T_n(z), U_{n−1}(z)), n ∈ Z (Denef 1978), and U_{n−1}(1) = n; so (z − 1) | P(b_1, b_2) iff P(±n_1, ±n_2) = 0 for the indices, and the sign choices range over all of Z². ∎

**Corollary B1.** An algorithm deciding H10 over C[z] for systems of fibre dimension 2 (even only for those whose generic fibre is a product of two Pell tori) would decide whether a polynomial equation f(x, y) = 0 over Z has an integer solution. That two-unknown problem is listed as open (W. Gasarch, *Hilbert's tenth problem: refinements and variants*, arXiv:2104.07220, open problem on plane curves; already the cubic case is open there). So **full decidability in fibre dimension 2 cannot be proved without solving that open problem**.

Note the contrast with Theorem A: the generic fibre in Theorem B is the product of two norm-one tori with ∞ split, rank 2 (`PellExponentialLinksOverPolynomialRings`, Proposition D), the opposite extreme from split tori.

## 3. Log general type, conditionally

**Hypothesis (EV2) — effective function-field Vojta for surfaces.** For every smooth geometrically integral affine surface X over K of log general type and every finite B ⊂ A¹, given a model of X over A¹ ∖ B, one can compute a proper Zariski-closed subset Z_X ⊂ X and a bound H such that every point of X(K) integral over A¹ ∖ B and not in Z_X has coordinate heights ≤ H.

This is a precise effective form of Vojta's conjecture over the function field C(z) (exceptional set allowed). Known instances include the complement in P² of a conic and two lines (Corvaja–Zannier, J. Algebraic Geom. 17 (2008)); the general statement is open.

**Theorem C.** Assume (EV2). Then polynomial-point existence on any horizontal component Z of fibre dimension 2 whose generic fibre has a smooth locus of log general type is decidable.

*Proof.* Let X ⊂ Z_η be the smooth locus (computable; its complement has dimension ≤ 1). Polynomial points on Z whose generic point lies in X ∖ Z_X have bounded degree by (EV2) (the model of X over A¹ ∖ B is obtained by inverting a computable c ∈ k[z] that cuts out the bad fibres; a polynomial point of Z not in the singular locus is integral over A¹ ∖ B for this model), and are found by a bounded search. Polynomial points whose generic point lies in Z_X ∪ Sing(Z_η) lie on closed subsets of fibre dimension ≤ 1, decided unconditionally (§0). ∎

So, under (EV2), all fibre-dimension-2 difficulty lives in components of log Kodaira dimension ≤ 1. The Pell products of Theorem B have log Kodaira dimension 0.

## 4. Rank-one tori: a Skolem-type layer

Let T be the norm-one torus a² − d(z) b² = 1 with deg d even and d not a square (∞ split, rank one), and consider components whose generic fibre is T × G_m^e (any model).

**Theorem D.** (i) Existence of polynomial points on such a component reduces, computably, to finitely many problems of the form

    ∃ n ∈ Z with (n, λ_1^n, …, λ_k^n) ∈ E,

E ⊂ k^{1+k} a constructible set and λ_1, …, λ_k ∈ k^* algebraic, all computable.
(ii) Conversely, for every e ≥ 1 and all algebraic c_1, …, c_{e+1}, λ_1, …, λ_{e+1} ∈ Q̄^*, there is an explicit system of fibre dimension 1 + e (generic fibre T × G_m^e with T: a² − (z² − 1)b² = 1) that is solvable in C[z] iff Σ_{j=1}^{e+1} c_j λ_j^n = 0 for some n ∈ Z.

*Proof.* (i) By `PolynomialPointsOnTwistedTori`, Lemma 1, and `PellExponentialLinksOverPolynomialRings`, Proposition D (valuations at bad places are bounded on both sides), the T-coordinate of a polynomial point is ε·w·u^n with u a fundamental norm-one unit, ε = ±1, w from a finite computable list, n ∈ Z; by Lemma 1.1(b) above the G_m^e-coordinates are γ·m(z) with γ ∈ (k^*)^e and m from a finite list. A polynomial point is a K-point of Z_η that is integral at the finitely many bad points β (outside them the model is the standard one and integrality is automatic, up to enlarging the bad set computably). Integrality at β is a condition on finitely many Taylor coefficients at β of the coordinates. At a point β where T splits, u = λ_β·exp(ℓ_β) in k[[z − β]] with λ_β := u(β) ∈ k^* and ℓ_β ∈ (z − β); so the Taylor coefficients of u^n up to any order are λ_β^n times polynomials in n. At a ramified point β, u reduces to ±1 and the coefficients of u^n are (±1)^n times polynomials in n (in a uniformiser √(z − β)). Hence integrality at all bad points is a constructible condition on (n mod 2, n, (λ_β^n)_β, γ); eliminating γ (Chevalley, effective quantifier elimination over k) leaves a constructible condition on (n, (λ_β^n)_β), for each parity class, coset representative w and choice of m.

(ii) Put z_j := (λ_j + λ_j^{−1})/2 and s_j := (λ_j − λ_j^{−1})/2, so z_j + s_j = λ_j and s_j² = z_j² − 1. Consider

    a² − (z² − 1) b² = 1,  (z − 1) | (a − 1),
    γ_i δ_i = 1,  (z − z_i) | (a + s_i b − γ_i)   (i = 1, …, e),
    (z − z_{e+1}) | ( c_{e+1}(a + s_{e+1} b) + Σ_{i ≤ e} c_i γ_i ),

each divisibility written with a new quotient unknown. Over K the quotients are determined, so the generic fibre is T × G_m^e. Polynomial points of T are ±(T_n(z), U_{n−1}(z)); the condition at z = 1 forces the sign + (a(1) = ±1). Units of k[z] are constants, so γ_i ∈ k^*. Since (t + √(t² − 1))^n = T_n(t) + √(t² − 1)·U_{n−1}(t), evaluating at z_j with the branch s_j gives (a + s_j b)(z_j) = λ_j^n. So the conditions say γ_i = λ_i^n and Σ_j c_j λ_j^n = 0. (When z_j = ±1, i.e. λ_j = ±1, s_j = 0 and the formula still holds; coinciding z_j are allowed, the conditions are imposed at the same point.) Conversely, given n, take the corresponding points and γ_i := λ_i^n. ∎

**Corollary D1.** Generic fibre dimension 1 + e over C[z], restricted to components with a single free integer, already contains the bi-infinite zero problem for simple linear recurrences with e + 1 characteristic roots. For e + 1 ≥ 5 the corresponding one-sided Skolem problem is open (decidable up to order 4 for algebraic sequences: Mignotte–Shorey–Tijdeman, Vereshchagin, Bacik arXiv:2409.01221). We do not know a statement in the literature on the bi-infinite version separately; we do not claim it is open. In fibre dimension 2 (e = 1) the instances of (ii) are trivial ((λ_1/λ_2)^n = const); whether all rank-one components T × G_m of fibre dimension 2 are decidable is open (the problems of (i) that arise there are constrained by a single eliminated constant, and we have not classified them).

So two distinct sources of difficulty coexist in fibre dimension 2 and above: the number of free integers (rank of tori, Theorem B: two integers give plane curves over Z) and the number of free constants coupling exponential values at different points (Theorem D: Skolem-type).

## 5. What is not covered

- Abelian-scheme factors: surfaces inside non-isotrivial abelian schemes over A¹ (or affine opens of abelian surfaces). Function-field Lang-type finiteness (e.g. Buium's effective results) should give degree-bounded classes; not checked.
- Components with an A¹-factor or an A¹-fibration (log Kodaira dimension −∞), elliptic fibrations, and twisted 2-tori of rank 1 other than T × G_m.
- Lowering the undecidable bound 9: nothing here lowers it. Theorem D shows that extra constants add Skolem-type power, but Skolem-type problems are not known to be undecidable.

## 6. Weakest steps

1. Lemma 1.1(a) uses the earlier package's Theorem 1 (étale cover, Riemann existence, height functoriality) taken as written, now unconditional.
2. Theorem D(i): the claim that outside finitely many computable points integrality is automatic and that the bad-point conditions are on finitely many Taylor coefficients is standard but written briefly.
3. Corollary B1 depends on the literature status of two-unknown integer equations, as recorded in the cited survey.
