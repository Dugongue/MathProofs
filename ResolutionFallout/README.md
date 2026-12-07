# Fallout of resolution of singularities in positive and mixed characteristic

**Status: informal, for review. Written proofs, not independently audited. Every result marked PROVED-MOD-RES is
conditional on the source described below.**

## Source and what the label means

On 6 December 2026 Bhargav Bhatt and János Kollár posted a Lean 4 project, sent to them by an anonymous author, that
proves resolution of singularities and semistable reduction in positive and mixed characteristic
(https://www.math.ias.edu/~bhatt/resolutions/). They report that the code, about 4.5 million lines, compiled. The page
also carries five PDF expositions written by an LLM from the Lean code, which they do not vouch for.

We did not have the Lean code. Every statement of that project used here is taken from the PDF expositions. The four
detailed PDFs print their main theorems as conditional on internal theorems (called PF, SC, LU and F-finite variants);
only the overview PDF says the Lean closes them.

- **PROVED**: unconditional, proof written out here.
- **PROVED-MOD-RES**: proof written out here, using a named statement of the Resolution project in the form the PDFs
  give it (Lean name and PDF location cited). It is a theorem exactly when that statement is what the Lean proves.
- **CONDITIONAL**: depends on another named hypothesis.

`StatementAudit.md` lists the statements with their hypotheses and, importantly, what they do not assert: outside
characteristic 0 no regular centres (except in weak factorization), F-finite residue fields required, semistable
reduction over one-dimensional bases only, nothing for non-reduced schemes.

## Fifth pass: the questions left by the fourth

| Result | Status | File |
|---|---|---|
| The det_3 orbit closure is not normal over F̄₂ (hence neither is per_3's); the scheme stabiliser of det_m is smooth in every characteristic; exceptional primes E(m) ⊆ {p ≤ a·m²}, so E(3) ⊆ {3,5,7,11,13,17}; char 3 reduced to a finite linear system | PROVED (char 3 OPEN) | [OrbitClosuresFifthPass.md](OrbitClosuresFifthPass.md) |
| e_HK(det_m) ≤ m²/(2m−1); F-signature and Hilbert–Kunz multiplicity cannot separate VNP from VP_ws | PROVED (no-go) | OrbitClosuresFifthPass.md §5 |
| H10 over the Tate algebra K⟨z⟩ is undecidable for every complete discretely valued K; its complement is not c.e. | PROVED given Denef | [DecidabilityFifthPass.md](DecidabilityFifthPass.md) §1 |
| The characteristic-p Thue problem is decidable; BLIN_2(F_q[T]) is decidable for every q | PROVED given Mason–Silverman | DecidabilityFifthPass.md §2 |
| Th_∃2(F_q(t)) ≡_T (rank > 0 for elliptic curves) ⊕ (points on genus-one curves), so BLIN_3(F_q(t)) too; decidable under Tate's conjecture plus Manin's theorem for p-primary classes | PROVED / CONDITIONAL | DecidabilityFifthPass.md §3 |
| Second independent proof that K₀(Var_k) is not reduced for every char-0 field; nilpotents of every order; minimal witness dimension over ℝ is exactly 8 | PROVED on cited inputs | [GrothendieckRingNotReduced/SecondProofAndLines.md](../GrothendieckRingNotReduced/SecondProofAndLines.md) |
| Smooth hypersurfaces in characteristic p with nowhere generically reduced F₁ and d < N: degree q+1 in every P^N, N ≥ 4 (e.g. a quartic in P⁵ over F̄₃) | PROVED | same, §3 |
| Liang's non-invariance of weak approximation over function fields; an unconditional 3-fold version (Creutz–Voloch replaces Stoll's conjecture); effectivity of Poonen's undecidability for p ≥ 5 without Szpiro/Kim | PROVED given Tian and cited | [ChateletFunctionFields/NonInvariance.md](../ChateletFunctionFields/NonInvariance.md) |

Corrections to fourth-pass files are noted at the top of ComplexityCharP.md, DecidabilityFourthPass.md and
ChateletFunctionFields/WeakApproximation.md.

Open after the fifth pass: normality of the det_3 orbit closure over F̄₃ (and p = 5, …, 17); Manin's theorem for
p-primary classes over F_q(t) (computability of flat Selmer groups), the last input for BLIN_3(F_q(t)); an
unconditional monoid-ring-valued invariant of K₀(Var) in characteristic p; non-reduced F₁ with d < N when d − 1 is
not a power of p; statement (N′) for a smooth hypersurface beyond étale-Brauer–Manin over F_q(B).

## Fourth pass: other research areas

| Result | Status | File |
|---|---|---|
| Equivariant resolution in characteristic p: every reduced G-variety over a perfect field (G smooth) or over Z has a G-equivariant tower of invariant blowups ending regular; covers det/perm/Pfaffian/IMM/tensor orbit closures and boundaries; one invariant blowup for p ≥ p₀(dim) | PROVED-MOD-RES | [ComplexityCharP.md](ComplexityCharP.md) §1 |
| Non-normality of an orbit closure over C transfers to F̄_p for all but finitely many p (det_m, per_m for m ≥ 3, padded permanent, unit tensor, matrix multiplication); char-free rank criterion for normality of the det orbit closure | PROVED given Kumar, Bürgisser–Ikenmeyer, EGA IV | ComplexityCharP.md §2 |
| det, per, Pf, IMM, HC and every multilinear form have fpt = lct = 1 in every characteristic: these thresholds cannot separate VP_ws, VP, VNP | PROVED (no-go) | ComplexityCharP.md §3 |
| In every characteristic, n ≥ 5: (n−3)-dimensional families of non-isomorphic pencil tensors in k²⊗kⁿ⊗kⁿ with isomorphic orbits; motivic classes, point counts and cohomology of orbits never separate tensor isomorphism | PROVED (no-go) | ComplexityCharP.md §4 |
| Over F̄_2 the padded permanent lies in the det orbit closure | PROVED | ComplexityCharP.md §5 |
| BLIN_{n+1}(K) and the existential n-variable theory of K are mutually reducible over every field | PROVED | [DecidabilityFourthPass.md](DecidabilityFourthPass.md) §1 |
| BLIN_5 and systems in ≤ 4 unknowns decidable over every completion of F_q(t), uniformly in the place; BLIN_2 decidable over F_q(t), Q, number fields, F_q((t)); BLIN_3(F_q(t)) ≡_T two-variable existential theory, which contains rank questions for elliptic curves | PROVED (Anscombe–Fehm, Cossart–Piltant) | DecidabilityFourthPass.md §1 |
| H10 over κ[[t]] (and henselian, algebraic, convergent power series) equivalent to H10 over κ | PROVED given strong Artin approximation | DecidabilityFourthPass.md §2 |
| H10 over C(Z_p, Q_p) and C(Q_p, Q_p) decidable (p-adic analogue of the C(C,C) theorem) | PROVED on cited theorems | DecidabilityFourthPass.md §3.1 |
| Non-polynomial Pell solutions on the Tate algebra K⟨z⟩ kill the Pell route on the closed disc; BLIN undecidable over non-archimedean entire functions for some fixed r₀ | PROVED | DecidabilityFourthPass.md §3 |
| BLIN_2 over F_q[T] reduces to a characteristic-p Thue problem; Thue finiteness fails (Mahler form) | PROVED (reduction, kill) | DecidabilityFourthPass.md §4 |
| K₀(Var_k) not reduced for every field of characteristic 0; scheme of lines in characteristic p | PROVED on cited inputs | [GrothendieckRingNotReduced/AllFieldsCharZero.md](../GrothendieckRingNotReduced/AllFieldsCharZero.md) |
| Weak approximation for all Châtelet surfaces over global function fields of odd characteristic | PROVED given Tian | [ChateletFunctionFields/WeakApproximation.md](../ChateletFunctionFields/WeakApproximation.md) |

Open after the fourth pass: the exceptional primes for normality of the det_3 orbit closure (is it normal over F̄_2,
F̄_3?); the two-variable existential theory of F_q(t) (= BLIN_3 there); the complement half of H10 over the Tate
algebra; a smooth hypersurface with non-reduced F₁ and d < N in characteristic p (test case char 3, (N,d) = (5,4));
unconditional ν ≠ 0 in characteristic p; a curve-avoidance statement giving a smooth hypersurface beyond
étale-Brauer–Manin over F_q(B).

## Third pass

| Result | Status | File |
|---|---|---|
| K₀(Var_Q) is not reduced (explicit abelian 4-fold); K₀(Var_k) not reduced for many characteristic-0 fields, with an abelian surface over Q(i); the C case without Shimura; Q̄; nilpotents of every order; minimal dimensions | PROVED (Q̄ on cited classical inputs) | [GrothendieckRingNotReduced](../GrothendieckRingNotReduced/README.md) |
| Brauer–Manin is the only obstruction to the Hasse principle for all Châtelet surfaces over global function fields of odd characteristic | PROVED given Tian's theorem | [ChateletFunctionFields](../ChateletFunctionFields/README.md) |
| Poonen §11 over function fields: generic-smoothness step repaired, non-isotriviality proved; effectivity rests on Szpiro/Kim, primary texts not read | see that package | ChateletFunctionFields/BrauerManin.md §B |
| Hasse invariant of the Pfaffian–Grassmannian Calabi–Yau threefolds is nonzero for general W, for every p (Frobenius splitting of G(2,7) by the cyclic Plücker coordinates) | PROVED | MotivesThirdPass.md §1 |
| L is a zero divisor in K₀(Var_{F̄_p}) for every p | PROVED-MOD-RES | MotivesThirdPass.md §2 |
| The p-part of Geisser–Schmidt's tame class field theory, all dimensions | PROVED-MOD-RES | MotivesThirdPass.md §3 |
| The existential theories of Q_p(p^{1/p^∞}), Q_p(ζ_{p^∞}), Q_p^ab, (F_p((t))^{1/p^∞}, t) and of the ring F_p[t^{1/p^∞}]/(t) with constants are Turing-equivalent (existential case of Kuhlmann's 2025 Open Problem 4, with parameter t); all are decidable iff the existential theory of ⋃_n F_p[u]/(u^{p^n}) with constants u^{p^{n−m}} is | PROVED (on Jahnke–Kartas and Kartas; no resolution) | ValuedFieldsThirdPass.md, Thm A1, A2 |
| Th(A_K, K) for a global function field K is equivalent to the full theory of all completions plus that of almost all completions; the first contains Th(F_q((t)), t) | PROVED (on Derakhshan–Macintyre) | ValuedFieldsThirdPass.md, Thm C |
| (R4) is equivalent to "a variety with a rational place has a smooth rational point"; its transfer needs parameters only in an F-finite subfield over which the field is separable | PROVED / PROVED-MOD-RES | ValuedFieldsThirdPass.md, Prop B2, B3 |
| Positive existential theory of function-field adèles is NP-hard; Igusa zeta functions are not computable in polynomial time unless #P ⊆ FP | PROVED | ValuedFieldsThirdPass.md, D1, D2 |
| The exponential lower bound of RegularityAndMotives.md §6 is an artefact of sparse encoding (degree-1 centres with auxiliary variables); for reduced curves, blowing up the conductor gives the normalization | PROVED | MotivesThirdPass.md §4 |

Corrections to RegularityAndMotives.md (second pass), from MotivesThirdPass.md:

- Prior art: Bachmann–Elmanto–Morrow (arXiv 2508.09915) already construct, unconditionally and integrally in
  characteristic p, a cdh-local motivic cohomology agreeing with Bloch's cycle complex on smooth varieties. What §3
  still adds is Ext-vanishing for every homotopy-invariant sheaf with transfers.
- Duality, MVW 19.18 for general i and the embedding of Chow motives (MVW 20.1) are NOT delivered: MVW cites the
  needed Friedlander–Voevodsky results without proof, and Kelly's Z[1/p] argument does not work integrally. Open.
- A one-blowup resolution is not by itself a cdh cover; MVW 13.26, 16.15, 16.19 need the non-isomorphism locus and
  an induction on dimension. Repaired (PROVED-MOD-RES).
- "Suslin homology = higher Chow groups" holds for proper X only; in general it is the Borel–Moore version.

## Second pass: the open questions

A second pass attacked the open questions listed at the end of the first. Two of its results do not depend on the
Resolution project at all, and have their own folders:
[GrothendieckRingNotReduced](../GrothendieckRingNotReduced/README.md) and
[ChateletFunctionFields](../ChateletFunctionFields/README.md).

| Result | Status | File |
|---|---|---|
| K₀(Var_C) is not reduced: x = [A_I] − [A] is a nonzero square-zero element, for A a complex abelian 6-fold with End(A) a maximal order of a definite quaternion algebra of class number 2 and I a non-principal ideal. Inputs: Shimura 1963, strong approximation, Larsen–Lunts. Prior art searched, none found | PROVED on classical inputs; not independently checked | GrothendieckRingNilpotents.md, Thm 3 |
| Nilpotents in K₀(Var_k) for k ⊇ F̄_p for every prime p | x² = 0 PROVED; x ≠ 0 PROVED-MOD-RES | GrothendieckRingNilpotents.md, Thm 4 |
| Hasse principle for Châtelet surfaces y² − az² = P(x), P an irreducible quartic, over global function fields of characteristic > 2 (elementary descent, linear sections, then Tian, Duke 2017) | PROVED given Tian's theorem | ChateletAndRationalPoints.md, Thm A |
| Poonen's undecidability over such fields: no algorithm for projective geometrically integral varieties all of whose rational points are smooth | PROVED (Poonen's §11 effectivity remarks taken from his text) | ChateletAndRationalPoints.md, Cor B |
| The same for regular projective varieties, with no Châtelet hypothesis left | PROVED-MOD-RES | ChateletAndRationalPoints.md, Cor B(iii) |
| Decidable region for smooth hypersurfaces over F_q(t): degree ≤ 2, n + 1 > d², cubics with n ≥ 5 and p ≥ 7 | PROVED | ChateletAndRationalPoints.md, Thm D |
| Existential theory of the adèle ring of a global function field with constants from the field is decidable; bilinear systems are decidable over the adèles and undecidable over the field, so the undecidability sits in the failure of the Hasse principle | PROVED-MOD-RES (uses Dittmann–Fehm, arXiv 2401.11930) | ModelTheoryRound2.md, Thm A1, A2 |
| Igusa's zeta function over F_q((t)) is computable for f over F_q(t) | PROVED for n ≤ 3; PROVED-MOD-RES for n ≥ 4 | ModelTheoryRound2.md, Thm D |
| (R4) for large fields that are locally F-finite-separable | PROVED-MOD-RES | ModelTheoryRound2.md, Thm B1 |
| The singular locus of a finite-type scheme over Z, O_K or a finitely generated field is computable (Hochster–Jeffries criterion) | PROVED | RegularityAndMotives.md, §1 |
| Arithmetic resolution over Z and O_K is computable by certificate search | PROVED-MOD-RES | RegularityAndMotives.md, §2 |
| Voevodsky's Theorem 4.1.2 holds integrally in characteristic p (resolution makes schemes cdh-locally smooth; Cisinski's cdh descent replaces towers of smooth blowups) | PROVED-MOD-RES on cited machinery; each downstream consequence needs a line-by-line check | RegularityAndMotives.md, §3–§4 |
| Hacon–Witaszek's resolution input for the 4-fold MMP is met by strict log resolution | PROVED-MOD-RES | RegularityAndMotives.md, §5 |
| Lower bound: every resolving centre of y² = x^(2k+1) has a generator of degree ≥ k | PROVED | RegularityAndMotives.md, §6 |

Corrections to the first pass:

- MotivicFallout.md, remark after Theorem 2.4: the claim that an integral Chow-motive measure detects the
  supersingular class is false (every measure additive on abelian varieties kills it). The theorem itself stands.
- Rationality of Igusa's zeta function over F_q((t)) was already available for n ≤ 3 from Cossart–Jannsen–Saito;
  the first-pass theorem is new only for n ≥ 4.
- Effectivity.md's two conditional scope items (regularity over F_q(t) and over Z) are now proved.
- "What does not follow" below lists integral Friedlander–Voevodsky motives as not delivered. The tower hypothesis
  is indeed not delivered, but RegularityAndMotives.md §3 argues the theory does not need it.

Still open after the second pass: an unconditional proof that the characteristic-p nilpotents are nonzero (needs an
Albanese homomorphism on K₀(Var) built without weak factorization); whether L is a zero divisor in K₀(Var) over F̄_p
(one statement about Frobenius on H³(O) of the Pfaffian–Grassmannian threefolds); the existential theory of the
perfect hull of F_p((t)) with t, to which Q_p(p^{1/p^∞}) and Q_p(ζ_{p^∞}) reduce; the F_q(t) analogue of Poonen's
question on smooth hypersurfaces; rational points on rationally connected varieties over Q_p^nr in dimension ≥ 3;
the p-part of Geisser–Schmidt; principalization with regular centres in characteristic p.

## Results of the first pass

| Result | Status | File |
|---|---|---|
| Hypothesis (R4) of Anscombe–Dittmann–Fehm holds for every large F-finite field (Kuhlmann 2025 survey, Open Problem 14) | PROVED-MOD-RES | Decidability.md, Thm 1 |
| Denef–Schoutens for every henselian equicharacteristic DVR with arbitrary residue field, from resolution over F_p(t) alone | PROVED-MOD-RES | Decidability.md, Thm 2 |
| The Anscombe–Dittmann–Fehm axiomatization with parameters for finite imperfection degree; completions of F_q(t) decidable uniformly in the place | PROVED-MOD-RES | Decidability.md, Thm 3 |
| Kartas's Conjecture R for excellent DVRs with F-finite residue field; existential decidability of Q_p^tr, F_p((t))^tr | PROVED-MOD-RES | Decidability.md, Thm 4 |
| For p ≥ p₀(n), the n-variable fragment of (R4) for every field of characteristic p | PROVED-MOD-RES | Decidability.md, Thm 5 |
| Bilinear Diophantine systems over F_q[[t]], F_q[t]^h, F_q[[x_1..x_n]] are decidable (no resolution needed) | PROVED | Decidability.md, Thm 6 |
| Bilinear systems with r left unknowns over the field F_q((t)): decidable for r ≤ 4 | PROVED | Decidability.md, Thm 7.2(a) |
| The same for all r, and over every completion of F_q(t): the analogue of Manin's Conjecture 7.2 fails locally, while F_q(t) and F_q[t] stay undecidable | PROVED-MOD-RES | Decidability.md, Thm 7.2(b,c), Prop 8 |
| Esnault–Levine–Wittenberg in every residue characteristic: ind(X) divides χ(X, E); rationally connected varieties over Q_p^nr have index 1 for all p; hypersurface zero-cycle threshold for all p | PROVED-MOD-RES | ArithmeticGeometry.md, R1 |
| Poonen (JEMS 2009, §11): "regular" added to undecidability of rational points over global function fields | CONDITIONAL (on the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem over function fields) | ArithmeticGeometry.md, R2 |
| Regular proper snc models in all dimensions; unramified Brauer group with p-torsion via regular models; birational invariance of R-equivalence over perfect fields of characteristic p | PROVED-MOD-RES | ArithmeticGeometry.md, R3–R6 |
| Local solubility of smooth hypersurfaces over global function fields is decidable | PROVED | ArithmeticGeometry.md, R7 |
| Bittner's presentation of K₀(Var_k) and Larsen–Lunts K₀(Var_k)/(L) ≅ Z[SB] over perfect fields of characteristic p | PROVED-MOD-RES | MotivicFallout.md |
| K₀(Var_k) has nonzero nilpotents for k ⊇ F̄_p, p = 11 or p ≥ 17 (difference of two supersingular elliptic curves) | PROVED-MOD-RES | MotivicFallout.md |
| Igusa's local zeta function over F_q((t)) is rational | PROVED-MOD-RES | MotivicFallout.md |
| p-part of Kato's conjecture for projective X (Kerz–Saito Thm 8.1) | PROVED-MOD-RES | MotivicFallout.md |
| Resolution, principalization, embedded resolution and weak factorization over F_q are computable by certificate search (no complexity bound) | PROVED-MOD-RES | Effectivity.md |
| Resolution does not change integral-point problems over a Dedekind base | PROVED | Effectivity.md |

Note on Effectivity.md: it leaves computability over F_q(t) conditional on deciding regularity there. That point is
settled by spreading out: a finite-type F_q(t)-algebra is a localization of a finite-type F_q-algebra, so regularity
reduces to the Jacobian criterion over the perfect field F_q (used in Decidability.md, Thm 2, and
ArithmeticGeometry.md, Lemma R2.2). Over Z and rings of integers it remains conditional.

## What does not follow

- Anything needing a tower of blowups in smooth centres in characteristic p: Friedlander–Voevodsky integral motives,
  cdh-based results, the p-part of Geisser–Schmidt. The project gives one blowup with a possibly non-regular centre,
  or weak factorization with blowdowns interleaved.
- The open range 3 ≤ r ≤ 11 of left unknowns over Z, hypersurface étale-Brauer–Manin over Q, non-reducedness of the
  scheme of lines: untouched, with reasons recorded in each file.
- "Resolve, then decide" as a decision method; undecidability from toric weak factorization; functorial resolution
  by search.

## Open questions after the first pass

- Adèles of F_q(t) with t as a constant. (Settled mod resolution in the second pass.)
- The Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem over global function fields. (The irreducible-quartic case is
  proved in the second pass; the general theorem is not.)
- A decision procedure for regularity of finite-type Z-schemes. (Settled in the second pass.)
- An unconditional proof that the supersingular class [E₁] − [E₂] is nonzero in K₀(Var). (Still open.)
- Principalization with regular centres in characteristic p. (Still open; shown not to follow from the project's statements.)
- Checking the used statements against the Lean source. (Not done; we did not have the code.)

## Credits

The Resolution Lean project is by its anonymous author, hosted by Bhargav Bhatt and János Kollár. The arguments here
adapt published proofs of Anscombe–Dittmann–Fehm, Anscombe–Fehm, Denef–Schoutens, Kartas, Kuhlmann,
Esnault–Levine–Wittenberg, Poonen, Bittner, Larsen–Lunts, Igusa, Kerz–Saito and others, cited in each file.
