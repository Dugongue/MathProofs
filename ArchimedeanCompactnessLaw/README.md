# The archimedean compactness law

Status: **informal, not independently audited.** Theorems A, C and D are proved below (C by citation of a prior package's reduction); Theorem B is a classification theorem relying on cited local–global theorems; the average-case clause and Conjectures E–F are labelled as such.

## The pattern

Across the complexity results of this repository on integral problems, one bit of real geometry keeps deciding the complexity class:

- quadric families over O_K: isotropic at one archimedean place ⇒ NP ∩ coNP; totally definite ⇒ NP-complete (QuadricRepresentationOverNumberRingsRealPlacesDecide, 32973d9);
- maps to CP²: indefinite intersection forms ⇒ P; definite ⇒ NP, with NP-complete bounded definite subfamilies (MapsToTheComplexProjectivePlaneAndIntersectionFormComplexity, 9d6d22c);
- Manin's bilinear systems: unbounded ⇒ Σ⁰₁-complete; in a box ⇒ NP-complete (FeasibleManinBilinearSystems, 0eaa0f3);
- on average: definite families fail the Hasse principle almost always above a threshold, indefinite ones never (DefiniteQuadricFamiliesOnAverage, 5dac7cd); random linking matrices are universal (RandomLinkingMatricesAndRandomQuadraticEquationsAreGenericallyEasy, 1adf3e9); random definite 4-manifolds hit every degree above a cutoff (MapDegreesToCP2FromRandomDefiniteFourManifolds, 29051c3).

The law below says these are one phenomenon: **a compact real locus is what makes an integral problem land in NP, and it confines every integral local–global mechanism to an asymptotic window, below which NP-hardness lives; a noncompact real locus is needed for a uniform local–global drop below NP, which happens when the stabiliser has strong approximation, the variety has enough variables for the circle method, or it fibres with affine-linear fibres.**

## Setting

An *integral family* is a polynomial-time map a ↦ X_a from inputs to affine schemes of finite type over O_K (K a fixed number field, O_K its integers), given by integer polynomials; the problem is "X_a(O_K) ≠ ∅?". The *archimedean type* of an instance is: **compact** if X_a(K_v) is bounded for every archimedean v, **noncompact** otherwise. The *log-radius* ρ(a) is the least ρ with X_a(K_v) ⊆ ball of radius 2^ρ for all archimedean v (∞ if noncompact).

## Theorem A (compact side: upper bounds)

(i) If every instance is compact, the problem is decidable, uniformly: ρ(a) is computable and bounded by τ·d^{O(n)}, where τ is the coefficient bit size, d the degree and n the number of variables (classical bound for bounded semialgebraic sets; Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, bound on the radius of a ball meeting every bounded connected component, applied to X_a(R) over all real embeddings, after restriction of scalars for complex places).

(ii) If moreover ρ(a) ≤ poly(|a|), the problem is in NP.

*Proof.* Integral points lie in X_a(K_v) for each archimedean v, hence have all conjugates bounded by 2^{ρ(a)}; an integral basis turns this into a box of side 2^{O(ρ(a) + log disc)} for the coordinates, which is enumerable (i) or guessable with polynomially many bits and verified by evaluation (ii). ∎

Positive definite quadrics have ρ = O(log A − log λ_min), polynomial; constant and polynomial boxes have polynomial ρ by definition. Iterated squaring x_{i+1} = x_i², x_1 = 2 shows that (i) cannot be improved to (ii) in general: the real locus is one point, with integer coordinate 2^{2^{n−1}}.

## Theorem B (noncompact side: the three local–global mechanisms)

In this repository three integral local–global mechanisms produce every drop below NP on integral families:

- **(SA) strong approximation:** X_a a homogeneous space of a group whose simply connected part G is isotropic at some archimedean place (equivalently G(K_∞) noncompact); for quadrics of rank ≥ 4 the integral Hasse principle holds (Eichler, Kneser; Hsia–Kitaoka–Kneser; Colliot-Thélène–Xu), so solvability is a finite set of local conditions at primes dividing 2·disc·a: **NP ∩ coNP, and P given the factorisation**;
- **(CM) circle method:** many variables relative to degree and singular locus (Birch): local solvability implies global for nonsingular forms of degree d in > (d−1)2^d variables;
- **(FS) fibration and sieve:** fibrations with affine-linear fibres plus the Ekedahl sieve give integral Hasse for generic members of wide fixed shapes (GenericDecidabilityOfManinSystemsAtFixedShape, 99cdf2c; ProductSystemsFixedShapeBand, d0951a1).

**What compactness does to each mechanism.** (SA) needs a noncompact archimedean group by hypothesis, so it is unavailable on compact instances. (FS) needs unbounded affine-linear fibres, also unavailable. (CM) survives on compact instances but only *asymptotically*: for a definite form F of rank ≥ 5, F(x) = A is solvable whenever it is locally solvable and A exceeds a power of the coefficients (Tartakowsky; the Kloosterman refinement in rank 4), because the singular integral, i.e. the real volume of X_A(R) near the shell, is then ≫ the error term. On a compact family the expected number of integral points is the real volume times the local densities, and the circle method needs this to be large. On noncompact families (SA) and (FS) work uniformly in the coefficients.

**Law (archimedean compactness).** For an integral family:
1. compact type with polynomial log-radius ⇒ in NP (Theorem A);
2. a drop strictly below NP (into NP ∩ coNP, P, or generic decidability) by a local–global argument holds uniformly only on noncompact subfamilies carrying (SA) or (FS) or (CM); on compact subfamilies it holds only in the **asymptotic window**, where the real volume of X_a(R) exceeds a power of the coefficient size, and the NP-hard instances of a compact family live in the complementary **pre-asymptotic window**;
3. noncompact type without any of the three mechanisms leaves the problem unconstrained: tori (Pell, norm forms) have exponential least solutions and need succinct certificates; general bilinear systems stay Σ⁰₁-complete.

Clause 2 is a statement about the local–global mechanisms used in this repository, not about all algorithms. Its compact half is visible in rows 5 and 6 below: the threshold b ≈ √A of 5dac7cd and the cutoff ≈ m/2πe of 29051c3 are both the point where the real volume crosses one expected point.

## Theorem C (compact side: lower bounds)

Let Q be a positive definite integral form over O_K, K totally real with infinitely many inert primes, that represents every totally positive integer of O_K (for K = Q: x² + y² + z² + w²). Then the family x² + b·Q(z) = A, with (A, b) in the input, is NP-complete.

*Proof.* Compact type, ρ = O(log A), so in NP (Theorem A). Solvability is ∃x: x² ≺ A, x² ≡ A (mod b), totally positive quotient (A − x²)/b; NP-hardness of the bounded square-root problem with prescribed primes is Theorem C′ of 32973d9 (Manders–Adleman for K = Q). ∎

So in the compact regime hardness needs a **free coefficient** (b in the input). Without it the compact problem can be easy: Q fixed and universal gives P outright. This explains the smooth definite row of 9d6d22c: by Donaldson the form is diagonal ±1, no coefficient is free, and the problem is in P.

## Theorem D (new case: sphere versus hyperboloid for Manin systems)

Fix a nonzero bilinear B over Z. Consider B-systems together with one extra quadratic constraint q(u, v) + slack = R on the unknowns, R in the input.

(i) **Sphere.** With q = Σ‖u_i‖² + Σ‖v_j‖² and slack s₁² + s₂² + s₃² + s₄² (a ball constraint, by Lagrange), the problem is NP-complete for every nonzero B.

(ii) **Hyperboloid.** With q = Σ‖u_i‖² − Σ‖v_j‖² and slack w₁² − w₂² + w₃² − w₄², the problem is Σ⁰₁-complete for every nonzero B.

*Proof.* (i) Compact type with ρ = O(log R): in NP. Hardness: take the 3-CNF image S_φ of 0eaa0f3; its integer solutions lie in [−N_B, N_B] (Theorem 2.1(a) there), so with R = (number of coordinates)·N_B² the ball contains all of them, and any solution in the ball is an integer solution of S_φ, hence φ is satisfiable. (ii) Every integer is w₁² − w₂² + w₃² − w₄²: integers ≢ 2 (mod 4) are differences of two squares, and M = (M − 1) + 1 splits any M ≡ 2 (mod 4) into two such. So the hyperboloid constraint is satisfiable for every (u, v) and every R, and the problem is equivalent to plain B-systems, which are Σ⁰₁-complete (Manin 7.2). ∎

Theorem D is the law in its smallest form: the same B, the same extra quadratic, and only the archimedean signature of the added constraint decides between NP-complete and Σ⁰₁-complete. Clause 3 of the law is visible in (ii): noncompact without a local–global mechanism leaves the wall where it was.

## Instance table

| # | Prior result (package, commit) | Type | Clause | How it is the special case |
|---|---|---|---|---|
| 1 | QuadricRepresentationOverNumberRingsRealPlacesDecide, 32973d9: isotropic archimedean place ⇒ NP ∩ coNP; totally definite ⇒ NP-complete | both | 1, 2 (SA), Thm C | its Thm A is (SA); its Thm C is Thm C here |
| 2 | MapsToTheComplexProjectivePlaneAndIntersectionFormComplexity, 9d6d22c: indefinite P; topological definite NP; bounded definite 2-handlebodies NP-complete; smooth definite P | both | 1, 2, Thm C | indefinite unimodular forms are classified and universal on the right parity class (SA in explicit form); definite ⇒ Thm A(ii); free coefficients only in the handlebody family |
| 3 | FeasibleManinBilinearSystems, 0eaa0f3: constant box NP-complete | compact (external) | 1 | a box is a compact real locus with ρ = O(1) |
| 4 | Manin 7.2 (BilinearDiophantineUndecidability): unbounded Σ⁰₁-complete | noncompact | 3 | no group action, no mechanism |
| 5 | DefiniteQuadricFamiliesOnAverage, 5dac7cd: definite Hasse failures → density 1 above b ≈ √A, failures not Brauer–Manin, from the compact real place; indefinite twin never fails | both | 2 (average) | the compact family loses local–global where the number of admissible x (|x| ≤ √A) per residue class mod b drops below one, i.e. b ≳ √A: the pre-asymptotic window of clause 2 |
| 6 | MapDegreesToCP2FromRandomDefiniteFourManifolds, 29051c3: degree set {0} ∪ ≈[m/2πe, ∞) | compact | 2 (asymptotic) | Tartakowsky: definite rank ≥ 5 forms represent every large locally represented integer; the cutoff is where the real volume becomes large |
| 7 | RandomLinkingMatricesAndRandomQuadraticEquationsAreGenericallyEasy, 1adf3e9: random linking matrices universal w.p. 1 − O(θ^N) via Eichler–Kneser | noncompact | 2 (SA) | random symmetric matrices are indefinite with probability → 1 |
| 8 | GenericDecidabilityOfManinSystemsAtFixedShape, 99cdf2c, and ProductSystemsFixedShapeBand, d0951a1: generic integral Hasse for wide shapes, k ≥ 2n + 1 | noncompact | 2 (FS) | fibres are affine-linear, real points unbounded |
| 9 | RandomSixManifoldsAndDegreesOfMapsToCP3, e1bc378: D(M, CP³) = Z generically, local for b₂ ≥ 17 (Birch) | noncompact (odd degree) | 2 (CM) | a real cubic form is never definite, so every CP³ instance is noncompact; the generic easy case is (CM) |
| 10 | MapsToComplexProjectiveSpaceSumsOfPowersAndCubicForms, 40ba796: degree 12 NP-hard on spin 6-manifolds | noncompact, degenerate | 3 | hardness sits on singular cubic forms with small h-invariant, where (CM) does not apply |
| 11 | TwoProductSystemsAreInNP, b2ee67a; TwoUnknownEquationsWitnessSizeByGenus, 6a25002: Pell gives exponential least solutions, H₂ ∈ NP by succinct certificates | noncompact torus | 3 | norm-one tori lack strong approximation; regulators make witnesses long |
| 12 | RealBilinearSystemsCentroidDichotomy, 89c0675: boxed complex-type real B-systems ∃R-complete versus unboxed HN_C | compact vs noncompact over R | 1 (over R) | the real box is a compact real locus; over R the compact side is ∃R, not NP (see CompactnessIsCertificateLength) |

Twelve prior results; Theorem D is a new case.

## Exception: orbit problems

CouplingRepairForIntegralCubeIsomorphism (eb97c39): 2×2×2 integral tensor isomorphism is in P for D < 0 and in BQP for D > 0. Here the compact case (definite binary forms, compact stabiliser SO(2)) is the *easy* one. This is not a counterexample to the law, which concerns representation (existence of an integral point), but it shows the dual behaviour for orbit-equivalence problems in fixed dimension: compactness gives Gauss reduction (finitely many reduced forms, found in polynomial time), noncompactness gives a torus with a regulator (clause 3). In unbounded dimension the orbit problem for definite lattices is the lattice isomorphism problem, with no known polynomial algorithm, while indefinite unimodular lattices are classified (P): the representation-side direction returns.

## Open flag

Rank 3 is outside clause 2 (SA): spinor exceptions break the integral Hasse principle for ternary forms. The repository's claim that indefinite ternary families are in NP ∩ coNP has not been compared with Hartung and Schnorr (2008), who study the complexity of representation by indefinite ternary forms; the law predicts that any NP-hardness there lives on spinor-exceptional classes.

## Conjectures

**E (topological definite CP²).** Deciding whether a closed topological 4-manifold with definite intersection form (input: the Gram matrix of a definite unimodular lattice) admits a map of degree n to CP² is NP-complete. Evidence: compact type (clause 1); the bounded definite 2-handlebody subfamily (non-unimodular) is NP-complete (row 2); the only missing ingredient is a gadget making the free coefficient unimodular, e.g. gluing L ⊕ L' to a unimodular overlattice without creating new short vectors.

**F (totally real fields without inert primes).** Over every totally real K with [K:Q] ≥ 2, some totally definite rank-4 family is NP-complete (open question 1 of 32973d9). The law predicts it because compactness and a free coefficient are present; the gap is only the bounded square-root lemma with split primes.

## Credits

M. Eichler; M. Kneser; J. S. Hsia, Y. Kitaoka and M. Kneser; J.-L. Colliot-Thélène and F. Xu; W. Tartakowsky; B. J. Birch; T. Ekedahl; K. Manders and L. Adleman; S. Basu, R. Pollack and M.-F. Roy; S. Donaldson; M. Freedman; C. T. C. Wall; F. Manin (Conjecture 7.2); R. Hartung and C.-P. Schnorr; and the prior packages listed in the table.
