# The closing-algebra law under abc, and the Büchi test of Conjecture D

**Status: §1–§2 conditional on effective abc over Q (§2 on explicit abc over number fields, through an earlier package); §3 unconditional; §4 conditional on the Bombieri–Lang conjecture for one explicit surface (no abc needed); §5 conjectural. Informal, not independently audited.**

This package takes the closing-algebra law (ClosingAlgebraLawForRealisationSpaces, `33720e7`) and the concurrence wall into a world where abc is a theorem. Two things happen. Closing loci of dimension ≤ 1 stop carrying any open arithmetic except genus one. And the law's own frontier conjecture (Conjecture D, the atom dichotomy) turns out to be the wrong shape: a calculus that forces neither atom can still be universal, by Büchi's mechanism, as soon as Bombieri–Lang holds for one surface. abc does not decide that surface.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | In any universal realisation calculus, realisability over Q of programs whose closing locus has dimension ≤ 1 is decidable relative to an oracle for rational points on genus-one curves; the genus-one oracle is the only residue | effective abc over Q | proved conditionally |
| 1′ | Every Diophantine problem over Z whose instances all define curves (any number of unknowns) is decidable | effective abc over Q | proved conditionally (extends the two-unknown case of `a6fca3b`) |
| 2 | Integral realisations with a surface closing locus fibred over a curve with general-type orbifold base are decidable | explicit abc over number fields (via `7a1145e`) | corollary of an earlier conditional package |
| 3 | Relations pp-definable from diagonal quadratic relations are invariant under every coordinate sign change (and under scaling if homogeneous); so the Pythagorean and diagonal calculi force none of Σ, Π, 𝟙 | none | proved |
| 4 | Bombieri–Lang for the Büchi surface X₈ over Q ⇒ Büchi's problem over Q ⇒ the diagonal calculus is ≡_m H10(Q). Hence BL(X₈) + Conjecture D ⇒ H10(Q) decidable; and BL(X₈) alone refutes the Z-form of Conjecture D | BL for one surface | proved conditionally |
| 5 | abc does not reach Theorem 4's hypothesis (X₈ is a surface of general type; abc controls its curves, not their number). In the function-field "abc world" the analogue of Büchi's problem is a theorem, which predicts universality over Q | — | status statement |
| 6 | Amended Conjecture D*: dichotomy by existential interpretability, not by pp-definability on designated coordinates; the pure Pythagorean calculus is its open test case | — | conjecture |

## 1. Curve closing loci

Notation as in `33720e7`: a gluing-closed calculus 𝒞 with Σ, Π, 𝟙 forceable is *universal*; every program π has X_π ≅ U × V(F) with U a rational cell, computably in π.

**Theorem 1 (conditional on effective abc over Q).** Let 𝒞 be universal. Restrict to programs whose closing locus V(F) has all components of dimension ≤ 1. Then "X_π(Q) ≠ ∅" is decidable relative to an oracle answering "C(Q) ≠ ∅?" for smooth projective genus-one curves C over Q. The oracle is needed only for genus-one components.

*Proof.* U(Q) ≠ ∅, so X_π(Q) ≠ ∅ ⟺ V(F)(Q) ≠ ∅. Decompose V(F) over Q (computable). Zero-dimensional components: decide rationality of finitely many algebraic points. A one-dimensional component Y that is not geometrically irreducible has Y(Q) contained in the intersection of its geometric components, a finite computable set. If Y is geometrically irreducible, Y(Q) consists of the images of the rational points of its normalisation Ỹ, plus finitely many computable singular points. Genus 0: Ỹ is a conic, decided by Legendre and Hasse–Minkowski. Genus ≥ 2: effective abc over Q gives effective Mordell for Ỹ (Belyi map plus Elkies, ABC implies Mordell, 1991, with computable constant), so Ỹ(Q) is computable. Genus 1: ask the oracle. ∎

The oracle cannot be removed by abc in any form known: it is the genus-one core Γ of quadratic systems in four unknowns, decidable unconditionally for analytic rank ≤ 1 (GammaCoreDecidableInAnalyticRankAtMostOne `4a4fa31`) and 2-Selmer rank 0 (`a81acad`), and in general needing one Sha bound (GammaCoreTorsorDescentAndMinimalShaInput `673fef7`). Theorem 1 upgrades prediction P1(c) of SpecialCoreLawForDiophantineDecision (`46e6077`) from "announced effective Mordell" to "effective abc over Q".

**Corollary 1′ (integral points, conditional on effective abc over Q).** Let 𝒳 be a computable family of affine schemes over Z, every member of dimension ≤ 1. Then "X(Z) ≠ ∅" is decidable on 𝒳.

*Proof.* As above, reduce to a geometrically irreducible affine curve Y over Q. Project to the plane by a generic integral linear map (birational onto the image, integral points to integral points, finitely many exceptional points handled directly). Genus ≥ 2: Y(Z) ⊆ Ỹ(Q), computable under effective abc. Genus 1: Baker–Coates (unconditional). Genus 0 with at least three points at infinity: Baker (S-unit equations, unconditional). Genus 0 with at most two points at infinity: A¹ or a norm-one torus; integral points on conics are decided by reduction of binary quadratic forms (Gauss, Lagrange). ∎

The two-unknown case was recorded in AnnouncedAbcCrossoverIndexAndDependencyWeb (`a6fca3b`); the point here is that the number of unknowns is irrelevant, only the dimension. Together with the T3(ii) row of the law, this says: **under effective abc, a bounded-gluing parametric calculus over Z is undecidable only through closing loci of dimension ≥ 2**.

## 2. Surface closing loci with general-type orbifold base

EffectiveOrbifoldMordellAndNonSpecialSurfaces (`7a1145e`) proves, from explicit abc over number fields, an effective orbifold Mordell theorem: integral points on a variety fibred over a curve whose Campana orbifold base is of general type lie over finitely many computable base points. Applied to closing loci:

**Corollary 2 (conditional on explicit abc over number fields).** In a universal calculus over Z, programs whose closing locus is a surface admitting a fibration onto a curve with general-type orbifold base have decidable integral realisation problem: the integral points lie over finitely many computable base points, and the fibres over them are curves, handled by Corollary 1′. No rank oracle is needed for integral points.

So under abc the possible carriers of undecidability in dimension 2 are exactly the Campana-special surfaces (rational, A¹- or G_m-fibred over special bases, log Calabi–Yau, abelian type), as predicted by the special-core law, *but now with abc in place of Lang–Vojta for the fibred part*.

## 3. Sign and scale invariance of diagonal calculi

The *diagonal calculus* 𝒟 has as programs finite systems Σ_j a_{ij} x_j² = b_i (a_{ij}, b_i ∈ Z), coordinates the x_j, gluing by identifying variables. The *Pythagorean calculus* 𝒫 is the sub-calculus generated by x² + y² = z² (glued systems of Pythagorean triples: Euler bricks, perfect cuboids, rational-distance configurations), with faithfulness conditions x ≠ 0 or x² ≠ y² allowed.

**Proposition 3.** Let k be a field of characteristic ≠ 2. Every relation pp-definable (conjunction, identification, existential projection) over k from relations Σ a_j x_j² = b and inequations x_i ≠ ±x_j, x_i ≠ 0 is invariant under each single-coordinate sign change. If every b is 0 it is moreover invariant under scaling by k^×. Consequently Σ = {x + y = z}, Π = {xy = z} and 𝟙 = {x = 1} are not pp-definable in 𝒟 or 𝒫, and in particular are not forceable there.

*Proof.* Each atomic relation depends on its free variables only through their squares, and so does each inequation listed. If (a, w) satisfies the matrix of a pp-formula with witnesses w, then flipping the sign of one coordinate of a (and leaving w alone) satisfies every atom. Projection preserves the invariance. Homogeneous atoms are preserved by common scaling. Finally (1, 1, 2) ∈ Σ but (−1, 1, 2) ∉ Σ; (1, 1, 1) ∈ Π but (−1, 1, 1) ∉ Π; 1 ∈ 𝟙 but −1 ∉ 𝟙. ∎

Therefore Conjecture D of `33720e7` ("either the pp-closure of the forceable atoms contains Σ and Π and Real_𝒞(Q) ≡ H10(Q), or Real_𝒞(Q) is decidable"), applied literally to 𝒟 or 𝒫, **predicts that both are decidable over Q**. For 𝒫 this would decide every glued Pythagorean question, including the perfect cuboid with a parameter-free description.

## 4. The Büchi test

For n ≥ 3 the *Büchi variety* X_n ⊂ A^n is {x_{k+2}² − 2x_{k+1}² + x_k² = 2, 0 ≤ k ≤ n − 3}, a surface. A point is *trivial* if x_k² = (x + k)² for all k and some x. *Büchi(K, M)* says: every point of X_M(K) is trivial.

**Lemma 4.1 (window lemma).** For any solution of the recurrence, X_k := x_k² equals p(k) for a monic quadratic p(k) = k² + βk + γ, and the solution is trivial iff disc p = β² − 4γ = 0. Hence a sequence is trivial iff one (equivalently every) window of 8 consecutive terms is trivial, and two different windows of one non-trivial sequence give different points of X₈ even up to signs.

*Proof.* The recurrence X_{k+2} − 2X_{k+1} + X_k = 2 has general solution k² + βk + γ. Triviality means p(k) = (k + x)², i.e. zero discriminant; shifting k does not change the discriminant. Windows starting at i ≠ j agree up to signs iff p(k + i) = p(k + j) for 8 values of k, hence identically, which compares the linear coefficients 2i + β and 2j + β. ∎

**Lemma 4.2 (BL ⇒ Büchi over Q).** Assume the Bombieri–Lang conjecture for the surface X₈ over Q (its rational points are not Zariski dense). Then Büchi(Q, M) holds for some M.

*Proof.* Vojta (2000) showed that for n ≥ 8 the only curves of geometric genus ≤ 1 on (the projective closure of) X_n are the trivial lines x_k = ±(x + k). Under BL the rational points of X₈ lie in a finite union of curves and points. Curves of genus ≥ 2 contribute finitely many points (Faltings). So the non-trivial rational points of X₈ form a finite set F. By Lemma 4.1 a non-trivial sequence of length n yields n − 7 distinct elements of F (modulo signs), so n ≤ |F| + 7; take M = |F| + 8. ∎

(The same argument over Z is Vojta's theorem that BL implies Büchi's problem; the uniform version over number fields from the announced uniform Bombieri–Lang statement is BuchiProblemUniformOverNumberFields `a2ae318`.)

**Theorem 4.** Assume BL for X₈ over Q. Then Real_𝒟(Q) ≡_m H10(Q), while by Proposition 3 the pp-closure of the forceable systems of 𝒟 contains none of Σ, Π, 𝟙. Hence:

- (a) BL(X₈/Q) together with Conjecture D implies that H10(Q) is decidable;
- (b) if moreover H10(Q) is undecidable (for instance from a Diophantine definition of Z in Q), Conjecture D is false;
- (c) over Z, BL(X₈/Q) alone refutes the Z-form of Conjecture D: Real_𝒟(Z) is Σ⁰₁-complete (Büchi, Matiyasevich), yet 𝒟 forces no atom.

*Proof.* Real_𝒟(Q) ≤_m H10(Q) is trivial. Conversely (Büchi's reduction, valid over Q given Büchi(Q, M)): for each unknown u of a system over Z introduce a block x_{u,0..M−1} with the Büchi equations. By Büchi(Q, M), X_{u,k} = (x_u + k)² for a unique x_u = (X_{u,1} − X_{u,0} − 1)/2, a linear form in squares; conversely every value x_u ∈ Q is realised by x_{u,k} = x_u + k. Addition u + v = s is a linear relation among the squared coordinates of three blocks. Multiplication uv = w is expressed through a block for s = u + v as 2w = X_{s,0} − X_{u,0} − X_{v,0}, again linear in squares. Constants come from the constant terms. So every polynomial system over Z is translated, computably, into a diagonal system with the same solvability over Q. (c) is the same construction over Z with Vojta's integral version of Lemma 4.2 (or Lemma 4.2 itself, since integral sequences are rational). ∎

**What this says about the law.** Büchi's mechanism is an *existential interpretation*: the ring is rebuilt on the derived coordinates X = x², not on the designated coordinates x. Conjecture D as stated in `33720e7` only sees pp-definitions on designated coordinates, and Proposition 3 shows that designated-coordinate definitions can be blocked by a symmetry (sign changes) that the derived coordinates do not have. Conjecture D is therefore false in its Z-form under BL for one surface, and over Q it is incompatible with BL plus undecidability of H10(Q).

## 5. Where abc stands, and the amended conjecture

**Proposition 5.** (i) X₈ contains infinitely many curves of genus ≥ 2 (for instance its general hyperplane sections, since by Vojta only the trivial lines have genus ≤ 1), so abc in any of its forms (ineffective, effective, uniform over number fields with discriminant term) yields, through Elkies and Vojta's inequality for curves, only the computability of points on each given curve of genus ≥ 2. No known consequence of abc bounds the set of curves carrying the points, so abc alone neither proves Büchi(Q, M) nor refutes it. (ii) Over function fields of characteristic 0, where abc is a theorem (Mason–Stothers), the analogue of Büchi's problem is a theorem (Vojta 2000 for function fields; further positive-characteristic and p-adic versions by Pheidas–Vidaux and Pasten). So the "abc world" is a world in which the diagonal calculus does interpret the ring; this is evidence for universality of 𝒟 over Q, i.e. against the literal Conjecture D.

*On (i):* Vojta's classification of the genus ≤ 1 curves on X_n is unconditional; the missing input is exactly non-density of X₈(Q), which is a surface statement. ∎

**Conjecture D\* (interpretation form).** Let 𝒞 be a gluing-closed calculus over Z with polynomial closing conditions. Either the pp-closure of 𝔄(𝒞), allowing derived coordinates (pp-definable functions of the designated ones, such as x ↦ x²), existentially interprets (Q; +, ·), and then Real_𝒞(Q) ≡_m H10(Q); or Real_𝒞(Q) is decidable.

Status: consistent with every row of the instance table of `33720e7` (there all interpretations are definitions on designated coordinates) and with Theorem 4 (𝒟 interprets under BL). **Test case: the Pythagorean calculus 𝒫.** 𝒫 is homogeneous with coefficients ±1, and each of its linear relations in squared coordinates arises as X_i + X_j = X_k with all three terms squares, so the Büchi blocks (which need the coefficient 2 and a constant) are not available directly: x² + x² = z² has no non-zero rational solution. Whether 𝒫 interprets (Q; +, ·) is open; its one-parameter programs are generalized Humbert curves (PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC `16a61e1`), decidable under effective abc for n ≥ 5, so any interpretation must use programs of dimension ≥ 2.

## 6. Fermat-type atoms

For a hyperbolic signature (1/p + 1/q + 1/r < 1) the relation x^p + y^q = z^r on primitive integer triples is finite (Darmon–Granville, unconditional, ineffective), computable under effective abc, and finite uniformly over all hyperbolic signatures under abc (Fermat–Catalan). In the closing-algebra language a primitive hyperbolic Fermat relation is a zero-dimensional atom: every glued system of such atoms (with primitivity imposed) has a finite closing locus, the Root-type row 18 of `33720e7`. The variable-exponent version and its reduction to the three Euclidean cells (3,3,3), (2,4,4), (2,3,6) are VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc (`86643e0`); those cells are genus-one cores, untouched by abc, exactly as Theorem 1 predicts.

## 7. Open questions

1. Prove Conjecture D* for any calculus that is not already a definitional one, or find a counterexample.
2. Does the Pythagorean calculus interpret (Q; +, ·)? A positive answer would make Pythagorean configuration questions ≡ H10(Q); a negative one would put the perfect cuboid into a decidable class.
3. Is there a surface Y with BL(Y) ⇒ Büchi(Q, M) such that BL(Y) follows from abc (for instance a surface fibred over a curve with general-type orbifold base, where `7a1145e` applies)? This would put the universality of diagonal systems over Q on abc alone.
4. The genus-one oracle of Theorem 1 is the residue of the abc world. Is "closing loci of dimension ≤ 1 + genus-one oracle" already Turing-equivalent to H10(Q) restricted to curves, i.e. is RANK-type information all that separates curves from decidability?

## 8. Credits and prior art

Büchi (the n-squares problem and its reduction, as reported by Lipshitz and by Mazur); Vojta (Diagonal quadratic forms and Hilbert's tenth problem, 2000: Bombieri–Lang ⇒ Büchi, curve classification on X_n, function-field case); Pheidas and Vidaux, Pasten (Büchi-type problems over function fields and p-adic fields); Matiyasevich, Davis–Putnam–Robinson; Elkies (ABC implies Mordell); Belyi; Baker, Baker–Coates; Faltings; Mason–Stothers; Darmon–Granville; Campana (orbifold bases); Bodirsky and coauthors (pp-definability and interpretations in infinite-domain constraint satisfaction). Repository packages are cited by commit and are informal and unaudited. The use of Büchi's mechanism to refute a dichotomy stated in terms of designated coordinates is ours; Büchi's reduction and Vojta's conditional theorem are not.
