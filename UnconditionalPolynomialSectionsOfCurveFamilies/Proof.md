# Polynomial sections of curve families without a standing hypothesis: proofs

Written proof, not independently audited.

## 0. What was conditional, and on what

The repository packages `PolynomialSectionsOfHyperbolicCurveFamilies` (Theorem 1, Corollary 2, Theorem 3) and `PolynomialPointsOnTwistedTori` (Corollary C) prove that Hilbert's tenth problem over C[z] and over the ring O(C) of entire functions is decidable for systems (coefficients in Q̄[z]) whose generic fibre over K = Q̄(z) has dimension ≤ 1, "conditional on effective Mordell". Reading the proofs, the condition is used in exactly one place:

> (EM) Let C' be a smooth projective curve over an algebraically closed field k of characteristic 0 and W̄ → C' a non-isotrivial family whose generic fibre is a smooth projective curve of genus ≥ 2. Then the heights of the k(C')-rational points of the generic fibre are bounded by a constant computable from the family.

It is applied to finitely many explicitly constructed families W̄_j → C'_j (Case 1 of Theorem 1 there). It is **not** used for any number field, and nothing about Q̄-points of curves over Q̄ (Faltings' theorem, ineffective in heights) enters anywhere. We show that (EM) is a published theorem with an explicit bound, and we supply the one step that turns that bound into a bound for the degrees of polynomial coordinates. All decidability statements of the two packages thereby become unconditional (modulo cited theorems, none of them conjectural).

Notation: k = Q̄ (or C), K = k(z). For a smooth projective surface X with a surjection f: X → Y onto a smooth projective curve Y, a section σ: Y → X, and a divisor A on X, write A·σ for the intersection number A·σ(Y).

## 1. The cited theorem

**Theorem 1.1 (Esnault–Viehweg 1990, Theorem 1).** Let f: X → Y be a relatively minimal, non-isotrivial fibration of a smooth projective complex surface over a smooth projective curve Y of genus q, with connected fibres of genus g ≥ 2, and let s be the number of singular fibres of f. Then for every section σ of f,

    h(σ) := deg σ*ω_{X/Y} ≤ 2(2g − 1)²(2q − 2 + 2s),

and, if f is semistable, h(σ) ≤ 2(2g − 1)²(2q − 2 + s).

(H. Esnault, E. Viehweg, *Effective bounds for semipositive sheaves and for the height of points on curves over complex function fields*, Compositio Math. 76 (1990) 69–85. The displayed constants are read from the proof in §4 there: the inequality (2g − 1)^{−2}·h ≤ 2·sld(f_*ω²_{X/Y}(C)) together with sld ≤ 2q − 2 + 2s in general and ≤ 2q − 2 + s in the semistable case. Only the fact that the bound is an explicit function of (g, q, s) is used below. Earlier explicit bounds: Parshin 1968, Szpiro 1981; later Vojta 1991, Tan 1995, Moriwaki, Kim 1997.)

The theorem is stated over C; it holds over k = Q̄ because the families we apply it to are defined over Q̄, and non-isotriviality, relative minimality, s, q, g and h(σ) do not change under extension of the algebraically closed base field, and every Q̄(C')-point is a C(C')-point, so the bound over C applies to it.

## 2. From the canonical height to coordinate degrees

**Lemma 2.1 (comparison).** Let f: X → Y be as in Theorem 1.1, A a divisor on X, F a fibre. One can compute integers m ≥ 1, c ≥ 0 and a finite set Σ_0 of sections such that for every section σ ∉ Σ_0,

    A·σ ≤ m·h(σ) + c.

*Proof.* ω_{X/Y} restricts to the generic fibre X_η with degree 2g − 2 > 0, so it is ample there; choose m with deg(mω − A)|_{X_η} ≥ g, so that by Riemann–Roch H⁰(X_η, (mω − A)|_{X_η}) ≠ 0, i.e. f_*O_X(mω − A) is a non-zero torsion-free (hence locally free) sheaf on Y. Twisting by a sufficiently positive divisor on Y, i.e. adding a multiple jF of a fibre, gives a global section: a computable j with H⁰(X, mω − A + jF) ≠ 0 exists, and a non-zero section is found by linear algebra on a Riemann–Roch space (all objects are explicit). Let E ≥ 0 be its divisor, E ∼ mω_{X/Y} − A + jF. E has finitely many horizontal components; let Σ_0 be the (finitely many, computable) sections among them. For σ ∉ Σ_0, σ(Y) is not a component of E, so E·σ ≥ 0, i.e. A·σ ≤ m·ω·σ + j·F·σ = m·h(σ) + j. Take c = j. ∎

**Lemma 2.2 (degrees).** Let V be an integral model over A¹ = Spec k[z] of a smooth affine curve over K, x_1, …, x_n its coordinates, and suppose the completion X → Y = P¹ (a smooth projective surface, after resolution) of a model of the smooth completion of V_η is as in Theorem 1.1. Then there is a computable D such that every polynomial point P ∈ V(k[z]) whose section σ_P ∉ Σ_0 has deg x_i(P) ≤ D for all i.

*Proof.* x_i is a rational function on X whose polar divisor (x_i)_∞ is supported on horizontal curves lying over the boundary V̄_η ∖ V_η and on vertical curves over finitely many points of P¹ (including ∞). Since P is a polynomial point, x_i∘σ_P is a polynomial in z, and its degree is the order of its pole at ∞, which is ≤ (x_i)_∞·σ_P. Put A := Σ_i (x_i)_∞. By Lemma 2.1, A·σ_P ≤ m·h(σ_P) + c, and Theorem 1.1 bounds h(σ_P) explicitly. ∎

Sections in Σ_0 are finitely many explicit points; they are tested directly.

## 3. The repaired theorems

Recall from `PolynomialSectionsOfHyperbolicCurveFamilies`, Theorem 1: for a hyperbolic horizontal surface component Z of the solution variety, a polynomial point lying on Z is pulled back, via a constructive finite étale cover and effective Riemann existence, to a k(C'_j)-rational point Q of a curve W̄ of genus ≥ 2 over one of finitely many computable curves C'_j; and coordinate degrees on Z are controlled by heights of Q up to computable constants. The non-isotrivial case invoked (EM).

**Theorem 3.1.** For every hyperbolic horizontal component Z there is a computable D(Z) bounding the degrees of all polynomial points lying on Z. No hypothesis is needed.

*Proof.* In the non-isotrivial case replace (EM) by Theorem 1.1 applied to the relatively minimal smooth model of W̄ over C'_j: its fibre genus g, base genus q = g(C'_j) and number of singular fibres s are computable (a resolution of a projective model and contraction of (−1)-curves in fibres are effective; s is read off the discriminant). Lemma 2.1 converts the bound on h(Q) into a bound on the pull-back of the pole divisors of the coordinates, and the computable comparison of heights under the finite map W̄ → Ȳ (as in the original proof) carries it to Z. Finitely many exceptional sections (Σ_0 of Lemma 2.1, for each j) are explicit points and are added to the search. The isotrivial case was already unconditional (Riemann–Hurwitz for non-constant maps C'' → W̄_0, and constant maps have bounded height). ∎

**Corollary 3.2.** Unconditionally:
1. Q̄[z]- (equivalently C[z]-) solvability of systems through hyperbolic and 0-dimensional components is decidable.
2. **H10 over C[z], coefficients in Q̄[z], is decidable for systems whose generic fibre has dimension ≤ 1** (Corollary C of `PolynomialPointsOnTwistedTori`, whose only conditional input was Theorem 3.1).
3. **H10 over O(C), coefficients in Q̄[z], is decidable for systems whose generic fibre has dimension ≤ 1** (Theorem 3 of `PolynomialSectionsOfHyperbolicCurveFamilies`; its remaining inputs, the companion packages `EntireSolutionsOfTranscendenceDegreeOne` and `PellEquationsOverEntireFunctions`, cite the big Picard theorem for families of curves, a theorem).

*Proof.* Theorem 3.1 plus the cited proofs, in which (EM) was the only conditional step. ∎

## 4. The isotrivial part, isolated exactly

The worry that isotrivial families send one back to Mordell over number fields does not materialise, for a structural reason: over C[z] (or Q̄[z]) the constants are all of k, which is algebraically closed. If W̄ ≅ W̄_0 ⊗ K'' with W̄_0 a genus-γ ≥ 2 curve over k, the points are morphisms φ: C'' → W̄_0. Non-constant φ: deg φ ≤ (2g(C'') − 2)/(2γ − 2) by Riemann–Hurwitz. Constant φ: a point of W̄_0(k), of height 0 in the constant model; the polynomial points of Z coming from them form a family of bounded degree (possibly infinite), and existence among them is a Nullstellensatz question over k. No arithmetic height of algebraic numbers is involved.

What does require number-field arithmetic is a different problem: H10 over Z[z] or Q[z] (solutions with rational coefficients), or over C[z] with the constants restricted to Z. These are not the problems treated here.

## 5. Coefficients beyond Q̄

If the coefficients lie in F[z] for a finitely generated field F ⊂ C given by an explicit presentation, the same algorithm runs over the algebraic closure of F: Theorem 1.1 is geometric (its bound depends only on g, q, s), Lemma 2.1 is linear algebra over F̄(z), and the final Nullstellensatz step is Gröbner bases over F. This answers open question 3 of `PolynomialSectionsOfHyperbolicCurveFamilies` for finitely generated coefficient fields, at the level of the proof structure (not re-checked line by line for the torus and entire-function companions).

## 6. Weakest steps

1. The exact constant of Theorem 1.1 is read from the proof text of the cited paper; only its explicit dependence on (g, q, s) is used.
2. Lemma 2.1 uses that a Riemann–Roch space on a surface can be computed; this is standard (e.g. via adjoint ideals or explicit normalisation) but not written out.
3. The reduction of Theorem 1 of the earlier package (étale cover, Riemann existence, height functoriality) is taken as written there; this note audits only the conditional step.
