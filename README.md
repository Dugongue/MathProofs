


<!-- realisability-recognition-dichotomy-20261207:start -->
### RealisabilityRecognitionDichotomy
Three decidable/undecidable "can this combinatorial datum be realised geometrically / is this class algebraic?" problems — integral-Hodge-class algebraicity on Heavy Sack Fermat fourfolds (`85b8ffa`), line-scheme/algebraic-matroid realisability (`3efa3e5`, `63180ad`), and product-encoding collapse in algebraic `K_0(Var)` (`7b509dc`) — are shown to be one phenomenon, governed by a single integer invariant: the *concurrence degree* of the defining incidence system (= point-degree in incidence geometry). Dichotomy: concurrence degree `≤ 2` is decidable (realisation locus rational / a conic, rational coordinates over any infinite field; the `d ≤ 1` floor is lattice membership and permutation rigidity, so the Hodge island and the product no-collapse live there); concurrence degree `3` is HTP-hard — three objects through one point force the von Staudt coordinatisation that embeds an arbitrary Diophantine system, undecidable for `k = ℚ` (unconditional) and `k = 𝔽_p(x)` (Boege–Yashfe). Degree 3 is minimal: no undecidable realisability family of concurrence degree `≤ 2`. Recombination of four 2026-12-07 crossover packages; written synthesis, not independently audited; the Fermat–Hodge finite-group compression is CONDITIONAL on unaudited hexagon arXiv:2612.00772 (decidability of that island survives unconditionally via Smith normal form). [Package](RealisabilityRecognitionDichotomy/)
<!-- realisability-recognition-dichotomy-20261207:end -->


<!-- concurrence-degree-master-theorem-20261207:start -->
### ConcurrenceDegreeMasterTheorem
The bilinear master theorem (arXiv:2612.00484; Manin 7.2 / Q-BLIN solvability, formalized as `ManinKP.Manin72Unconditional`) is stratified by *concurrence degree* (= point-degree of the incidence presentation), answering geometrically *where* its HTP-hardness enters. Writing `MT_{≤d}` for the solvability predicate on schemes of concurrence degree `≤ d`: (1) `MT_{≤2}` is decidable — number-field/`p`-adic bases unconditionally (conic + lattice arithmetic), `F_q((t))`/`F_q[[t]]` under char-`p` embedded resolution via Denef–Schoutens (re-deriving the conditional tier of `d9e82e5`); (2) `MT_{=3} ≡_m HTP`, the minimal undecidable fibre — three concurrent incidences implement von Staudt coordinatisation, embedding an arbitrary Diophantine system (undecidable for `k = ℚ` unconditionally, `k = 𝔽_p(x)` via Boege–Yashfe); (3) the resolution hypothesis buys decidability *exactly* up to degree 2 and provably no further, since the degree-3 hardness is intrinsic (von Staudt/HTP), not a resolution gap. So the master theorem's HTP-hardness enters precisely at point-degree 3 — the first concurrence / von Staudt threshold — and nowhere below; the concurrence-degree filtration is a graded refinement with the jump between strata 2 and 3. Combines `d9e82e5`, `63180ad`, `3efa3e5` with a fresh master-theorem argument. Written synthesis, not independently audited; `F_q((t))` decidability CONDITIONAL on `EmbRes_p`. [Package](ConcurrenceDegreeMasterTheorem/)
<!-- concurrence-degree-master-theorem-20261207:end -->


<!-- genericity-scope-below-the-wall-20261207:start -->
### GenericityAndScopeBelowTheConcurrenceWall
Honest negative companion to the concurrence-degree dichotomy: a census of mechanisms that do NOT create undecidability in Manin-type solvability problems. Combining K3MonodromyGenericityCertificate (`e132ca3`), ProductAutomorphismRigidityEncodings (`7b509dc`), and TwoManinsScopeSeparation (`a3b5d42`): (1) full `S_N` geometric monodromy (`N = 176256, 1073720`) gives a *finite-Galois* genericity certificate — Hilbert-irreducible `S_N`-specialisations, no definable block system — with no unbounded recursion parameter, hence NOT a `Σ¹₁` reduction (concurrence degree `≤ 1`); (2) Krull–Schmidt + `Aut(∏ X_i^{m_i}) = ∏_i(Aut(X_i) ≀ S_{m_i})` makes the factor multiset a permutation invariant, so product "collapse" is a decidable class-equality check answering *no* — growing `n` or `m_i` never crosses the wall (degree `≤ 1`); (3) the Batyrev–Tschinkel / thin-set / exceptional-set Manin counterexamples modify only the height-*counting* asymptotic above the coarsening `N→∞ ⟹ X(k)≠∅`, so they are logically orthogonal to the solvability predicate and carry no concurrence degree. Census: undecidability of the master-theorem solvability predicate is created by concurrence degree `≥ 3` and by nothing else on offer — the only road is the von Staudt / concurrence road. Written synthesis, not independently audited; no AI-produced input relied on; depends on the companion `RealisabilityRecognitionDichotomy` for the location of the wall. [Package](GenericityAndScopeBelowTheConcurrenceWall/)
<!-- genericity-scope-below-the-wall-20261207:end -->


<!-- symmetry-gap-box-csp-20261207:start -->
### The symmetry gap of box-CSP solvability
[`SymmetryGapForBoxCSPSolvability`](SymmetryGapForBoxCSPSolvability/README.md) — Synthesis recombining four 2026-12-07 crossover packages: `cfi-count` (fc32a75), `dag-npd-s12` (4f84cca), `almost-bipartite-box-csp` (f966852), `planar-treewidth-encoding` (e90f80f). The box-CSP / CFI solvability predicate SOLV_m is read on two effectivity axes — asymmetric/feasible (polynomial time, with a polynomial-size S¹₂ proof of correctness, the shared-subterm twist-sum certified by Yamagata's DAG-like acyclic congruence) and symmetric (rank logic IFP+R, symmetric threshold/arithmetic circuits, symmetric LP/SDP lifts). Theorem: the same family, with one structural width parameter w(Φ) = Θ(treewidth) = Θ(odd-cycle transversal) as dial, sits at the easy end of the first axis and the exponential end of the second — at width O(log N) both axes collapse to poly; at width Θ(N) (the expander CFI core) SOLV_m is still P with a feasible S¹₂ proof of correctness yet needs 2^{Ω(N)} in every symmetric model. An unconditional witness that asymmetric feasibility and symmetric complexity diverge exponentially, dialled by width. Lower half unconditional (refereed CFI / Grädel–Pakusa / Lichter / Anderson–Dawar + the independently reproved count identity); feasible-upper half is our informal S¹₂ work. Not a P≠NP or FPC≠P claim: SOLV_m ∈ P unconditionally. Written proof, not independently audited.
<!-- symmetry-gap-box-csp-20261207:end -->


<!-- admissible-instruments-sign-wedge-20261207:start -->
### Admissible lower-bound instruments for the permanent–determinant sign wedge
[`AdmissibleInstrumentsForTheSignWedge`](AdmissibleInstrumentsForTheSignWedge/README.md) — Synthesis recombining `hyperbolicity-sign-wedge` (4d4bb03) and `cfi-count` (fc32a75) with Dawar–Wilsenach (*Symmetric Arithmetic Circuits*, ICALP 2020). Since per − det = 2|·|⁻ and Valiant's conjecture is |·|⁻ ∉ VP, an instrument μ hopes to prove per ∉ VP by comparing μ(per), μ(det). Theorem 1: μ can do so (non-vacuously) iff it is (S) a subadditive R≥0 measure, (T) sign-sensitive, and (P) projection-monotone — and then the quantity to lower-bound is μ(|·|⁻). This kills the two leading candidate families, each at a different clause: geometric real-rootedness (hyperbolicity, stability, Lorentzian) fails (S) — 0/1 cone predicates, not additive measures; symmetric arithmetic circuit size satisfies (S) and (T) with an UNCONDITIONAL 2^{Ω(n)} separation of per from det (Dawar–Wilsenach), yet fails (P) because projections break symmetry, so some VP-member has super-polynomial symmetric size. Corollary 4: no symmetry-restricted measure (symmetric arithmetic/Boolean circuits, rank logic, symmetric LP/SDP lifts — the cfi-count instruments) is admissible — one corollary rules out the whole family. Both families already "point the right way" (single out det as easy); Theorem 1 shows that is not enough. The surviving admissible candidates are general circuit size and the subadditive projection-monotone measures of GCT / shifted partials. Written proof, not independently audited.
<!-- admissible-instruments-sign-wedge-20261207:end -->


<!-- absoluteness-complexity-separations-20261207:start -->
### The complexity-separation questions of this project are absolute
[`AbsolutenessOfTheComplexitySeparationQuestions`](AbsolutenessOfTheComplexitySeparationQuestions/README.md) — Synthesis / placement note recombining `indep-vs-decid` (4e767d4) and `dag-npd-s12` (4f84cca); touches `cfi-count` (fc32a75) and `hyperbolicity-sign-wedge` (4d4bb03). `indep-vs-decid` showed the project's decidability problems are Shoenfield-absolute, so not forcing-independent; this note carries the ceiling to the complexity-separation questions the W4 lanes touch — P = NP, NP = coNP, MRDP, per ∉ VP, the cfi-count symmetric circuit lower bound. All are at worst Π⁰₂ arithmetic (finite circuits/proofs/witnesses coded by integers), hence Shoenfield-absolute: one definite truth value across V, L and every forcing extension. So their only possible unprovability is Gödelian (independence from a fixed base theory T ⊇ S¹₂), never set-theoretic; dag-npd-s12 pins this to provability strength over S¹₂ (S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP, and (Y) adds no separation). The complexity-side mirror of indep-vs-decid: forcing-independence lives above the Shoenfield ceiling, these separations below it. Caveat: breaks only for a reformulation quantifying over uncountable objects. Placement note, no new deep theorem, not independently audited.
<!-- absoluteness-complexity-separations-20261207:end -->


<!-- ellcondnp-20261207:start -->
### ExistenceOfEllipticCurvesWithGivenConductorIsInNP

"Is there an elliptic curve over Q of conductor N?" is in NP, using the announced Szpiro inequality: a curve of conductor N has a minimal model with O(log N)-bit coefficients, and the conductor is verified in deterministic polynomial time from the factorisation of N. "Minimal discriminant Δ" is in NP from the announced effective Mordell bound; the number of curves of conductor N is at most C_ε N^ε (Brumer–Silverman, via the announced class-group bounds), so all of them can be listed with 2^{εn} NP-oracle queries. Written proof, not independently audited. [Package](ExistenceOfEllipticCurvesWithGivenConductorIsInNP/)
<!-- ellcondnp-20261207:end -->


<!-- linear-triangular-germs-20261207:start -->
### LinearAndTriangularDifferentiableGermProblems
C^k germ solvability at 0 in R^n, for every n and every finite k, is decidable for systems linear in the unknowns and for triangular systems (a rigid block with finite generic fibres followed by a block entering linearly). The proof writes the Fefferman–Luli Glaeser-refinement criterion as a first-order sentence and combines it with the finitely many rigid sheets. This decides every system that separates the known necessary and sufficient jet conditions in the plane; what remains open is nonlinear equations with positive-dimensional fibres. Written proof, not independently audited. [Package](LinearAndTriangularDifferentiableGermProblems/)
<!-- linear-triangular-germs-20261207:end -->


<!-- k2-factorial-20261207:start -->
### PolynomialFactorialEquationsInPolynomialTime
Under the announced explicit abc over Q, every solution of P(x) = M n! (deg P = d >= 2) has n bounded linearly in the height of P and log|M| (constant 2^(2^(24d+90))), so the problem is in P for each fixed degree; n! + A = y^m with y, m, n all unknown is decidable in polynomial time in A. Pure powers are handled unconditionally. Written proof, not independently audited. [Package](PolynomialFactorialEquationsInPolynomialTime/)
<!-- k2-factorial-20261207:end -->


<!-- ratdist-20261207:start -->
### RationalDistanceProblemsAndCuboidsModuloRanks
Points at rational distance from r given rational points: for r <= 3 non-empty implies dense and the question is decided by a ternary quadratic form (Corvaja-Turchet-Zannier); for r >= 4 points in general position, conditional on the announced effective Bombieri-Lang heights, the solution set is a computable finite set plus points on finitely many computable curves of genus <= 1, so existence, exact counts and infinitude are decidable relative to Mordell-Weil ranks, uniformly in the centres and over every number field. The perfect cuboid problem becomes one finite search plus finitely many Mordell-Weil questions about explicit curves. Written proof, not independently audited. [Package](RationalDistanceProblemsAndCuboidsModuloRanks/)
<!-- ratdist-20261207:end -->


<!-- graded-symmetry-degree-signs-20261207:start -->
### OrientationReversingGradedSymmetriesAndNilmanifoldDegreeSigns
A graded automorphism of negative determinant of a nilmanifold's Carnot algebra (in particular odd total weight, or an odd multiweight component) forces every pure-weight degree polynomial to take both signs or vanish, killing the sign condition behind the nilmanifold route to the degree set Z_{≤1}. Filiform targets survive only for Carnot algebra L_n with n ≡ 3 mod 4 or Q_n with n ≡ 2 mod 4. Dyer's algebra as printed in the literature fails Jacobi; reading the table as leading terms gives total weight 29, so the route fails for Dyer's target (conditional on that reading). Written proof, not independently audited. [Package](OrientationReversingGradedSymmetriesAndNilmanifoldDegreeSigns/)
<!-- graded-symmetry-degree-signs-20261207:end -->


<!-- normiqo-20261207:start -->
### NormEquationsInImaginaryQuadraticOrdersAreNPHard

"Is a = x² + 4^k y²?" (k in unary, a in binary) is NP-complete under Las Vegas reductions, using the announced ERH: the ring class group of Z[2^k i] is cyclic of order 2^{k−1} generated by the class of 1 + 2i, conjugate Gaussian primes have inverse classes, and PARTITION is encoded by a product of random Gaussian primes in prescribed ray classes. So representation by the principal form of a given negative discriminant, and norm equations in imaginary quadratic orders, are NP-complete under such reductions, while each fixed order is in P given the factorisation. Written proof, not independently audited. [Package](NormEquationsInImaginaryQuadraticOrdersAreNPHard/)
<!-- normiqo-20261207:end -->


<!-- pseudoexp-truearith-20261207:start -->
### PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink
Using the announced Zilber–Pink statement (which contains CIT) and Kirby–Zilber's axiomatisation of exponentially closed fields, the complete theory of Zilber's pseudo-exponential field B_exp is Turing equivalent to true arithmetic; a Pi_1-verification trick removes any need for effective CIT bounds. The existential theory of B_exp is Sigma_1-hard (Laczkovich-type definition of Z) and lies in Sigma_2; under Zilber's conjecture the same degree holds for C_exp. Written proof, not independently audited. [Package](PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink/)
<!-- pseudoexp-truearith-20261207:end -->


<!-- blin2npc-fix-20261207:start -->
### TwoLeftUnknownBilinearSystemsAreNPComplete (correction)

Threshold table corrected: membership in NP is known for H_n with n ≤ 2 (and for free H_3 instances), not for all of H_3. Written proof, not independently audited. [Package](TwoLeftUnknownBilinearSystemsAreNPComplete/)
<!-- blin2npc-fix-20261207:end -->


<!-- perfect-pheidas-20261207:start -->
### PerfectFunctionFieldsInterpretPheidasArithmeticWithPDenominators
Over the perfect closure K^perf of a global function field of odd characteristic, the p-power graph {f = h^{p^s}, s ≥ 0} is Diophantine (Daans' Frobenius-orbit formula plus Eisenträger's valuation ring). The valuation method then interprets exactly (Z[1/p]_{≥0}; 0, 1, +, |_p), so H10 with parameters over K^perf is undecidable if that structure's positive-existential theory is; the main question stays open. Written proof, not independently audited. [Package](PerfectFunctionFieldsInterpretPheidasArithmeticWithPDenominators/)
<!-- perfect-pheidas-20261207:end -->


<!-- genus-one-abelian-lgp-20261207:start -->
### GenusOneCurvesAndTheAbelianLocalGlobalPrinciple
For genus-one curves, the local–global hypothesis over Q^ab (under which Hilbert's tenth problem over Q^ab reduces to its local fields) is equivalent to capitulation of Tate–Shafarevich groups of elliptic curves over abelian fields inside Q^ab. p-primary classes can only die in p-power abelian extensions, which over Q are totally real and ramified only at p and at primes 1 mod p. The 2-part over Q capitulates in quadratic fields; the first open case is Ш(E/Q)[3], with Selmer's curve as the test case. Written proof, not independently audited. [Package](GenusOneCurvesAndTheAbelianLocalGlobalPrinciple/)
<!-- genus-one-abelian-lgp-20261207:end -->


<!-- k2-sqfvalues-20261207:start -->
### SquarefreeValuesOfPolynomialsDecisionProblem
Does a polynomial take a squarefree value? With the Granville and Poonen density theorems discharged by the announced abc, for polynomials squarefree as polynomials the answer is decided by computable local conditions plus one squarefreeness test of the content: the one-variable problem is decidable, in NP cap coNP, and polynomial-time equivalent to integer squarefreeness. With a repeated factor and 11 unknowns the problem is undecidable unconditionally, so the boundary is exact. Written proof, not independently audited. [Package](SquarefreeValuesOfPolynomialsDecisionProblem/)
<!-- k2-sqfvalues-20261207:end -->


<!-- isog-orbit-decidable-20261207:start -->
### IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink
Scanlon (arXiv 2508.17485) proved (C,+,*,CM) decidable and (C,+,*,Isog_a) stable, leaving decidability open for algebraic a. Using the announced Zilber–Pink heights statement, the Zariski closure of X intersected with the n-th power of the isogeny orbit of an algebraic j-invariant is computable (recursion over optimal subvarieties of X x {a}, every target point having defect 1), so Th(C,+,*,Isog_a) is decidable for every algebraic a, and with CM and finitely many orbits jointly (sketch). Written proof, not independently audited. [Package](IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink/)
<!-- isog-orbit-decidable-20261207:end -->


<!-- affine-quartic-dp-two-conics-20261207:start -->
### AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics
Integer points on affine quartic del Pezzo surfaces V(q_1, q_2) in A^4 (the hardest core of quadratic systems in four unknowns): decidable when the boundary splits into two conics meeting at non-real points (an explicit Runge-type bound min(|u|,|v|) <= V_0 leaves finitely many conic fibres), and when a rational singular point at infinity has no line of the surface running into the affine part (Nullstellensatz bound). The real-crossing case reduces to a Vieta-type divisibility and stays open. Written proof, not independently audited. [Package](AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/)
<!-- affine-quartic-dp-two-conics-20261207:end -->


<!-- ratdist-int-20261207:start -->
### RationalDistanceProblemsAndCuboidsModuloRanks (update: integral version)
Added: for r >= 4 integral centres containing four in general position, the integral points at integral distance from all centres are computable outright, with no rank oracle (log general type surface; conditional on the announced logarithmic height inequality and effective Siegel). Written proof, not independently audited. [Package](RationalDistanceProblemsAndCuboidsModuloRanks/)
<!-- ratdist-int-20261207:end -->


<!-- ratdist-r3-20261207:start -->
### RationalDistanceProblemsAndCuboidsModuloRanks (update: integral threshold r = 3)
Added: for any three or more distinct centres the surface governing integral points at integral distance is of log general type (A1 points over the circular points), so, conditional on the announced logarithmic height inequality and effective Siegel, those integral points are computable outright and not Zariski dense; two centres give a log Calabi-Yau surface with dense integral points over Z[i] and Z[sqrt(d)] (Corvaja-Turchet-Zannier). Integral threshold 3 versus rational threshold 4. Written proof, not independently audited. [Package](RationalDistanceProblemsAndCuboidsModuloRanks/)
<!-- ratdist-r3-20261207:end -->


<!-- ratdist-sq-20261207:start -->
### RationalDistanceProblemsAndCuboidsModuloRanks (update: all distinct centres, unit square)
Added: the rational-distance surface is of general type for every four or more distinct centres (simple elliptic singularities at the circular points), so the decision modulo Mordell-Weil ranks needs no general-position hypothesis; the unit-square rational distance problem becomes, conditionally on the announced effective Bombieri-Lang heights, a finite search plus finitely many Mordell-Weil questions about explicit curves. Written proof, not independently audited. [Package](RationalDistanceProblemsAndCuboidsModuloRanks/)
<!-- ratdist-sq-20261207:end -->


<!-- concurrence-placement-20261207:start -->
### ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns
Locates QS(4) and its three cores Γ, Σ, Δ on the concurrence-degree filtration of the master theorem (ConcurrenceDegreeMasterTheorem aa09927/f85aaa9). QS(4) is a degree-2 presentation (MT_{≤2} at the level of relations) whose decidability the local MT_{≤2} procedure does not deliver, because the residual arithmetic sits on the genus-one Hasse axis (Γ) and the integrality axis (Σ, Δ); and QS(4) does not reach the HTP-complete MT_{=3} stratum, realising von Staudt only at chain length 1 — the single cone vertex of Γ, confirming the QS(4) package Remark 3 "finite rational vertex" as the von Staudt concurrence. Γ = one un-iterated concurrence (Sha-conditional); Σ, Δ = off the concurrence map, on the integral-Siegel / integral-Brauer–Manin axis. Extracts a QS(v) dichotomy: a finite threshold v* ≥ 5 (conjecturally ≥ 6) where decidability-modulo-standard-conjectures turns into unconditional HTP-undecidability, exactly when A^v first admits an unbounded von Staudt chain. Written proof, not independently audited. [Package](ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns/)
<!-- concurrence-placement-20261207:end -->


<!-- core-fibration-20261207:start -->
### FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores
Do the three cores of QS(4) collapse? The del Pezzo core Δ carries, over Q, an elliptic fibration by hyperplane pencils (generic fibre a genus-one Γ-quartic) and, when a rational conic bundle exists, a genus-zero fibration; in both cases integer points decompose fibrewise into unconditional Baker–Coates / Pell problems indexed by t in P^1(Q). But the P^1(Q) quantifier is irreducible: this gives a semi-decision through genus-one fibres, not a finite reduction of Δ to Γ, isolating all of Δ's conditional hardness in the surface-level integral Brauer–Manin set. The conical/non-conical split of Γ vs Δ is exactly concurrence (cone vertex) vs no concurrence, so Γ is the conical limit of Δ while Δ does not reduce to Γ. Γ does not reduce to the integral core Σ (unramified covers of genus one stay genus one by Riemann–Hurwitz; the mod-D congruence is a level structure, not genus-raising). Reduction-lattice conclusion: the only geometric reduction is Γ = conical limit of Δ; the decomposition into three cores is geometrically irredundant. Complements AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics. Written proof, not independently audited. [Package](FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores/)
<!-- core-fibration-20261207:end -->


<!-- random-plane-curve-window-20261207:start -->
### IntegerZerosOfRandomPlaneCurvesAUniquenessWindow
A resultant bound shows that an integer point of size beyond C_d H^{2d} lies on at most one primitive irreducible curve of height H (up to sign), so curves with such zeros are counted by points: almost all random plane curves of degree d have no integer zero with C_d H^{2d} < |P| ≤ H^{(d+1)(d+2)/4 − ε} (nonempty for d ≥ 5), in addition to the known small range up to H^{(d+1)/2 − ε}. Curves with infinitely many integer points are O(H^{N−1}). Whether the solvable density tends to 0 remains open; the middle and far ranges are identified exactly. Written proof, not independently audited. [Package](IntegerZerosOfRandomPlaneCurvesAUniquenessWindow/)
<!-- random-plane-curve-window-20261207:end -->


<!-- logdp4-ibm:start -->
- [The integral Brauer–Manin picture for the quartic del Pezzo core of QS(4)](IntegralBrauerManinForLogQuarticDelPezzo/README.md). The third residual core (Δ) of QuadraticSystemsInFourUnknownsThreeHardCores (3fac23e): integer points on V = W̄ ∖ H_∞ for a smooth quartic del Pezzo W̄. The organising fact is K_{W̄} + H_∞ ∼ 0, so V is log Calabi–Yau and (Δ) is an integral — not rational — del Pezzo problem. Computes Br(W̄)/Br(Q) ∈ {0, Z/2, (Z/2)²} (Kunyavskiĭ–Skorobogatov–Tsfasman), the algebraic Br₁(V)/Br₀ ≅ H¹(Q, Pic W̄/Z·K) with its finite vertical quotient, and the transcendental Br(V̄) ⊆ (Q/Z)² supported on the genus-one curve at infinity — so core (Γ)'s arithmetic re-enters (Δ) through the boundary. Honest negative: integral BM is insufficient in general (log-CY). Conditional theorem: under integral-BM-is-the-only-obstruction + strong approximation off ∞ + effective transcendental part, (Δ) is decidable. Written proofs for independent review.
<!-- logdp4-ibm:end -->


<!-- qs4-gamma-filter-20261207:start -->
### GammaCoreCongruenceFilterIsEffective
The QS(4) genus-one core (Γ) — rational points on a smooth genus-one quartic E_0 ⊂ P^3 in prescribed residue classes of primitive vectors mod D — is shown to be an unconditionally effective computation relative to a single oracle: Mordell–Weil generators of Jac(E_0) (or a proof E_0(Q)=∅). The scalar congruence p ≡ μw (mod D) factors by CRT into local clopen conditions U_ℓ, each the preimage of an explicit finite set in E_0(Z/ℓ^{a_ℓ}); given generators, (Γ) is a finite coset check in ∏_{ℓ|D} E_0(Q_ℓ)/H_ℓ with index dividing ∏ #(E_0(Q_ℓ)/H_ℓ), with no Sha hypothesis in the post-processing. So the parent package's Sha dependence for (Γ) is relocated entirely into the classical Mordell–Weil computation (Swanson's equivalence), while the residue-class filter special to QS(4) is unconditional. Not everywhere-locally-soluble E_0 gives an unconditional NO; period(E_0) | 4, so Sha[2^∞]=0 forces E_0(Q)≠∅. Written proof, not independently audited. [Package](GammaCoreCongruenceFilterIsEffective/)
<!-- qs4-gamma-filter-20261207:end -->


<!-- r9index-20261207:start -->
### DischargedCatalogueCrossoverIndexAndTierMap
Index of the nine packages crossing the catalogue of conditional literature discharged by the announced statements with the decidability, complexity and Hilbert tenth work of this repository, and an updated tier map: two-unknown fragments over Z all decidable, RH an explicit no-instance, density thresholds for rational (r = 4) and integral (r = 3) distance problems, new rows for pseudo-exponentiation and isogeny orbits; no undecidability threshold moves, for a structural reason recorded here. Written proof, not independently audited. [Package](DischargedCatalogueCrossoverIndexAndTierMap/)
<!-- r9index-20261207:end -->


<!-- plain-language-order-bounds-20261207:start -->
### PlainLanguageSufficesUnderOrderBounds
Under an order bound the units are e^p with deg p bounded, so the exponential family {(c, e^{cz})} is Diophantine from z alone and named exponentials add nothing. Running the existing line constructions with an unknown nonzero period (lines at (1/k)Z, data certified by four squares) shows that Hilbert's tenth problem over entire functions on C^2 of order at most rho (any type) in the plain language {z_1, z_2} is Sigma^1_1-complete, and Sigma^0_2-complete under finite-type bounds; finite order, all entire functions and the one-variable level stay open. Written proof, not independently audited. [Package](PlainLanguageSufficesUnderOrderBounds/)
<!-- plain-language-order-bounds-20261207:end -->


<!-- qs4-gamma-analytic-rank-20261207:start -->
### GammaCoreDecidableInAnalyticRankAtMostOne
The QS(4) genus-one core (Γ) — rational points on a smooth genus-one quartic E_0 ⊂ P^3 in prescribed residue classes mod D — is proved **unconditionally** decidable whenever J = Jac(E_0) has analytic rank 0 or 1. Analytic rank 0 is a decidable test (L(J,1)/Ω ∈ Q via modular symbols); analytic rank 1 is certifiable with a non-torsion Heegner point (Gross–Zagier). In both cases Sha(J/Q) is finite by a theorem (Kolyvagin; Rubin for CM rank 0) and Mordell–Weil generators are effectively computable, so the parent package's Sha[2^∞]-finite hypothesis is discharged; existence E_0(Q)≠∅ is then decided by terminating descent and the congruence filter of qs4-gamma-filter-20261207 finishes the problem. Only the cited theorems (modularity, Gross–Zagier, Kolyvagin) are used — no conjecture. CM and small-conductor curves are subsumed; analytic rank ≥ 2 is not covered. Written proof, not independently audited. [Package](GammaCoreDecidableInAnalyticRankAtMostOne/)
<!-- qs4-gamma-analytic-rank-20261207:end -->


<!-- qs4-gamma-two-selmer-20261207:start -->
### GammaCoreAndTwoSelmerRankZero
On the subfamily where E_0 is everywhere locally soluble and the 2-Selmer rank s = dim Sel^2(Jac E_0/Q) − dim J(Q)[2] is 0, the QS(4) genus-one core (Γ) is decided by a **single 2-descent with no Sha hypothesis at all**. The identity s = rank J(Q) + dim Sha(J)[2] makes s=0 force, unconditionally, rank J(Q)=0 and Sha(J)[2]=0; since a 2-group has 2-torsion, Sha(J)[2^∞]=0; and since period(E_0) | 4, the ELS class [E_0] ∈ Sha(J)[2^∞] vanishes, so E_0(Q)≠∅ and E_0(Q)=J(Q)_tors is finite computable. The congruence filter of qs4-gamma-filter-20261207 then finishes. Not-ELS gives an unconditional NO. Finiteness of Sha is replaced by an outright vanishing the descent verifies. The s=1 case is semi-decided (fully decided once a non-torsion point is found); the classical nontrivial-Sha rank-0 case is not covered. Written proof, not independently audited. [Package](GammaCoreAndTwoSelmerRankZero/)
<!-- qs4-gamma-two-selmer-20261207:end -->


<!-- infinite-concurrence-analytical-hierarchy:start -->
### InfiniteConcurrenceAnalyticalHierarchy
The concurrence-degree wall for *infinite* point–line configurations. Transfer theorem: for every field `k`, realisability of periodic chains of a finite gadget is many-one equivalent (reductions independent of `k`) to `H10(k^ℕ, σ)`, via total weak-realisation von Staudt gadgets and perspectivity transport. Below the wall (point-degree `Δ ≤ 2`) realisability over infinite fields is combinatorial, field-independent, of finite character (`Π⁰₁`) and decidable for periodic chains. At the wall (`Δ ≥ 3`): periodic chains over `ℝ`, `ℚ`, `ℝ_alg` are `Σ¹₁`-complete (over `ℚ` without needing Bhargava–Burungale; finite configurations over `ℚ` are `≡ H10(ℚ)`, hence `Σ⁰₁`-complete by Bhargava–Burungale, arXiv:2611.16130), decidable over finite and algebraically closed fields, open between `Π⁰₁` and `Σ¹₁` over `ℚ_p`; computable systems are `Π⁰₁` wherever finite character holds. Over `ℝ` the jump from decidable to `Σ¹₁`-complete needs both moves, finite → periodic and `Δ ≤ 2` → `Δ ≥ 3`. Builds on `f85aaa9`, `aa09927`, `94e617f`, `ec9e764`. Informal, not independently audited. [Package](InfiniteConcurrenceAnalyticalHierarchy/)
<!-- infinite-concurrence-analytical-hierarchy:end -->


<!-- selmer-cyclic-cubic-20261207:start -->
### SelmersCubicOverCyclicCubicFields
Reduces the question whether Selmer's curve 3x^3+4y^3+5z^3=0 has a point over a cyclic cubic field to an explicit, equivalent pair of cube conditions in Q(sqrt(-3)): every cubic point is a line cut, and a line gives a cyclic field iff a K3 double plane over the dual sextic has a rational point. The K3 has no local obstruction, and any such field forces Mordell-Weil rank at least 2 for the Jacobian; existence remains open. Written proof, not independently audited. [Package](SelmersCubicOverCyclicCubicFields/)
<!-- selmer-cyclic-cubic-20261207:end -->


<!-- sigma-genus-census:start -->
### QS4SigmaCoreGenusCensus
Genus and gonality census of the (Σ) core of QS(4) (the hardest core of `QuadraticSystemsInFourUnknownsThreeHardCores`, `3fac23e`): the geometrically irreducible affine curves of geometric genus 2–5 arising as quadratic-system components have degree d ∈ {6,7,8}, arithmetic genus pinned by liaison through a CI(2,2,2) to the Castelnuovo maxima (2,3,5), and geometric genus g = p_a − δ. The realised (d,g,gonality) strata are enumerated; the smooth degree-8 curve is forced to be the canonical genus-5 complete intersection of three quadrics of gonality exactly 4 — the single hard kernel of the core, every other stratum being hyperelliptic, trigonal, or Runge at infinity. Written proof, not independently audited. [Package](QS4SigmaCoreGenusCensus/)
<!-- sigma-genus-census:end -->


<!-- sigma-method-map:start -->
### QS4SigmaCoreDecidabilityByMethod
Complete method-by-method map of decidable subfamilies of the (Σ) core of QS(4) (effective Siegel in genus ≤5). Unconditional: Runge whenever the boundary divisor splits into ≥2 Galois orbits over Q, and Baker (linear forms in logs) for every hyperelliptic/superelliptic curve — in particular all genus-2 strata — after transferring A^4-integrality to S-integrality on y²=f(x); plus Thue/S-unit-reducible trigonal instances. Conditional on a provable Mordell–Weil rank computation (Sha-type finiteness): Chabauty–Coleman (rank<g), quadratic Chabauty (rank=g, Néron–Severi rank ≥2), elliptic Chabauty (elliptic quotient of rank <[k:Q]). The QS(4) origin constrains no rank; the residual hard kernel is exactly the smooth canonical genus-5 complete-intersection stratum of rank ≥5. Written proof, not independently audited. [Package](QS4SigmaCoreDecidabilityByMethod/)
<!-- sigma-method-map:end -->


<!-- sigma-abc-siegel:start -->
### QS4SigmaCoreAbcEffectiveMordellSiegel
The conditional theorem for the (Σ) core of QS(4), written out: an explicit/effective abc conjecture implies (Σ) is decidable for every genus g ≥ 2 (hence genus ≤5), via Belyi + Elkies' "ABC implies Mordell" — the Riemann–Hurwitz ramification surplus 2g−2>0 is the only genus input — with height functoriality through the computable normalisation turning the Mordell bound into an explicit box in Z^4. Effective Mordell alone suffices since C(Z) ⊆ C̄(Q); no separate effective Siegel is needed. Assembled with the census and method-map companions into a layered statement: (Σ) is unconditional on the Runge and hyperelliptic strata, conditional on Sha-type rank finiteness on the Chabauty strata, and needs abc only on the high-rank canonical genus-5 stratum. Sharpens Corollary 2 of the parent package. Written proof, not independently audited. [Package](QS4SigmaCoreAbcEffectiveMordellSiegel/)
<!-- sigma-abc-siegel:end -->


<!-- sums-two-squares-germs-20261207:start -->
### SumsOfTwoSquaresOfDifferentiableGermsInThePlane

Hilbert's tenth problem for C^k germs at 0 in R^2: the equation y1^2 + y2^2 = f(x) is solvable iff f >= 0 near 0, for every k including smooth and analytic, so it is decidable; the same holds for every quadratic equation in two unknowns with non-degenerate quadratic part. The proof is the classical fact that non-negative two-variable analytic germs are sums of two squares, proved here in full. For binary quartic forms the answer depends on k: y1^4 + y2^4 = (x1^2 + x2^2)^2 has a continuous but no C^1 solution. Written proof, not independently audited. [Package](SumsOfTwoSquaresOfDifferentiableGermsInThePlane/)
<!-- sums-two-squares-germs-20261207:end -->


<!-- dp4-decidable-subfamilies:start -->
- [Decidable subfamilies of the quartic del Pezzo core (Δ): rationality criteria and the genus census](DecidableSubfamiliesOfTheQuarticDelPezzoCore/README.md). Complements the two sibling (Δ) packages (AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics; FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores). V(Z) is finitely and unconditionally decidable when W̄ is Q-rational — a Q-rational line gives a conic bundle with a section, so W̄ ≅_Q a rational ruled surface decided by the parent's bounded-denominator (Lemma 2) + Thue–Pell (Lemma 3) engine — or when W̄ has a Q-rational ADE singular point (projection to a rational surface; resolution over Q is unconditional by Hironaka, so d9e82e5's char-p caveat does not bind). Genus census (adjunction + the 10 conic classes + lattice signature): every pencil/fibration of a smooth dP4 has genus ≤ 1, so core (Σ) never arises from the surface core — it is confined to curve components. The residual smooth non-rational case is the semi-decision of FibrationsAndNonReductions (not a finite reduction to Γ; fibres are unconditional Baker–Coates/Pell), with all hardness in the integral Brauer–Manin set computed in IntegralBrauerManinForLogQuarticDelPezzo. Written proofs for independent review.
<!-- dp4-decidable-subfamilies:end -->


<!-- godelian-configurations-concurrence-three:start -->
### GodelianConfigurationsAtConcurrenceThree
Independence, absoluteness and witness complexity at the concurrence wall. Over `ℝ`, `ℂ`, `ℚ_p`, `F_q` ZFC decides every finite point–line configuration, and over every infinite field every periodic chain of point-degree `Δ ≤ 2`. At `Δ ≥ 3`: explicit finite configurations over `ℚ(t)` and, unconditionally by Bhargava–Burungale (arXiv:2611.16130), over `ℚ` that are non-realisable iff `Con(T)`; and unconditional periodic real configurations of both polarities, `Real_ℝ(G_T^+) ⟺ Con(T)`, `Real_ℝ(G_T^-) ⟺ ¬Con(T)`, so the concurrence wall over `ℝ` is a provability wall. Realisability is `Σ¹₁`, hence forcing-absolute (Mostowski); some realisable periodic `Δ ≥ 3` chains have no hyperarithmetical realisation, while below the wall computable rational realisations exist. Builds on `fd386c0`, `94e617f`, `aa09927`, `f85aaa9`. Informal, not independently audited. [Package](GodelianConfigurationsAtConcurrenceThree/)
<!-- godelian-configurations-concurrence-three:end -->


<!-- concurrence-two-stratum-20261207:start -->
### ConcurrenceTwoStratumFieldFreeAndFeasible
Exact complexity of the concurrence-degree-`≤ 2` stratum of point-line realisability (every point on at most two prescribed lines), extending ConcurrenceDegreeMasterTheorem (`aa09927`) and RealisabilityRecognitionDichotomy (`f85aaa9`). Explicit tangent-line realisation `ℓ_a = (1, a, a²)`, `p_{xy} = (xy, −(x+y), 1)`, from the identity `p_{xy}·ℓ_a = (a−x)(a−y)`: (A) such a configuration is realisable over every infinite field iff it is a partial linear space, with integer coordinates of height `≤ N²` computed in logspace, over `F_q` once `q ≥ N`; (B) every simple rank-3 matroid in the stratum is realisable over every field with more than `N + n³` elements; (C) the stratum is first-order definable (`AC⁰`) uniformly over all infinite fields — no arithmetic of the base field, no Hasse principle and no embedded-resolution hypothesis for `F_q((t))` is needed; (D) `PV_1` (hence `S¹₂`) proves the decidability with the explicit realiser; (E) corrections: "degree-`≤ 2` residual equations ⇒ decidable" is false in general (Skolem), and maximal concurrence degree does not create hardness. Informal, not independently audited. [Package](ConcurrenceTwoStratumFieldFreeAndFeasible/)
<!-- concurrence-two-stratum-20261207:end -->


<!-- triple-point-slicewise-20261207:start -->
### TriplePointSlicewiseRealisability
How many concurrence points does undecidability need? None suffices. Let `τ` be the number of points on at least three prescribed lines. (A) For every infinite field `K` and every `k`, realisability of point-line configurations (incidence or matroid model) with `τ ≤ k` is first-order definable on the incidence structure (`AC⁰`, time `O((n+m)³ poly(k))` from a finite table): the instance reduces to its pattern on the `τ` concurrence points plus a finite set of local open-condition types, the rest being an irreducible `K`-rational tower. A single point on arbitrarily many lines is easy. (B) Over `ℝ` and algebraically closed fields the tables are computable, so realisability is fixed-parameter tractable in `τ` though `∃ℝ`-complete in general; over `ℚ` the tables are uniformly computable iff `H10(ℚ)` is decidable (Sturmfels 1987), so by Bhargava–Burungale (arXiv:2611.16130) they are not. No finite hardness kernel, in contrast with Sun's 11 unknowns for Diophantine equations. (C) `τ ≤ 6`: answer depends only on the characteristic; `τ = 7` Fano (characteristic 2); `τ = 8` Möbius–Kantor (needs a root of `x² − x + 1`). (D) Configurations with empty 3-core (ruler constructions) are characteristic-0 field-independent and in `RP` via identity testing. Extends ConcurrenceDegreeMasterTheorem (`aa09927`) and RealisabilityRecognitionDichotomy (`f85aaa9`). Informal, not independently audited. [Package](TriplePointSlicewiseRealisability/)
<!-- triple-point-slicewise-20261207:end -->


<!-- concurrence-wall-tiers:start -->
### ConcurrenceWallInTheTiersOfUndecidability
Places the concurrence-degree wall in the five-axis tiers theory. Size-controlled reductions, independent of the field, show `Real_k^{Δ≥3} ≡_m H10(k)` as filtered problems, so concurrence degree is a presentation invariant: the wall has exactly the degree, level, uniformity and source of `H10(k)`. Over computable fields every c.e. degree is the height of a wall; over a computable pseudo-finite field the wall is soft (every bounded-size piece decidable, the whole 1-complete) and owes nothing to a model of `ℤ`. Threshold law: `3` or `∞`, `3` iff `H10(k)` undecidable (so `θ(ℚ) = 3` by Bhargava–Burungale, arXiv:2611.16130); for periodic chains iff `H10(k^ℕ, σ)` undecidable, so over `ℝ` the wall exists only for infinite configurations. Builds on `fd386c0`, `f26e069`, `5f66670`, `df6a4ff`, `09a6809`. Informal, not independently audited. [Package](ConcurrenceWallInTheTiersOfUndecidability/)
<!-- concurrence-wall-tiers:end -->


<!-- pheidas-restricted-criterion-20261207:start -->
### PheidasPredicatesFromTheRestrictedSquareDenominatorCriterion
Pasten–Vidaux's route to ℤ Diophantine in a number field runs on the published (v2) square-denominator criterion of Bhargava–Burungale: a 16-fold twist plus real and 2-adic elliptic approximation reaches the restricted converse class. For totally real fields a four-squares condition reduces the abc-type input to the finite part of the height, and integral irrational elements need nothing; that remaining input still forces a power-type radical bound for polynomial values. Written proof, not independently audited. [Package](PheidasPredicatesFromTheRestrictedSquareDenominatorCriterion/)
<!-- pheidas-restricted-criterion-20261207:end -->


<!-- modular-cut-wall-every-rank-20261207:start -->
### ModularCutConcurrenceWallInEveryRank
Extends the concurrence-degree dichotomy (`f85aaa9`, `aa09927`) from rank-3 point-line configurations to linear incidence of every rank. The invariant that works in every rank is the number of flats generating the modular cut of each newly placed element. (1) If every step is 2-generated, the realisation space is empty or a smooth, irreducible, prime-field-rational open subset of a tower of vector bundles. Realisability over infinite fields is then decidable and depends only on the characteristic. The reason is Grassmann's formula, and Dedekind's theorem that two subspaces generate a distributive lattice while three need not. (2) The threshold "3" is dimension-free when counted in generators, but the geometric count is not: j concurrent lines with no three coplanar never form a wall in rank ≥ 4. (3) One assertion carries the whole wall: an explicit von Staudt ruler program, free of degeneracies, with a single forced concurrence has realisations PGL_3(k) × {f = 0} over every field k, so it is ≡_m H10(k), and over ℚ it is undecidable, unconditionally, since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130). This is consistent with the bounded-triple-point decidability of `15fb9dd`, because the program has unboundedly many constructive triple points. Informal, not independently audited. [Package](ModularCutConcurrenceWallInEveryRank/)
<!-- modular-cut-wall-every-rank-20261207:end -->


<!-- free-nilpotent-filiform-degree-zero-20261207:start -->
### FreeNilpotentSourcesHaveDegreeZeroIntoFiliformNilmanifolds
For any Carnot target, the pure-weight free-nilpotent route to the degree set Z_{<=1} works iff the volume class survives pull-back to the free nilpotent algebra of the same class; a multidegree separation criterion decides this. For targets with Carnot algebra L_n (n >= 4), including Favre's inflexible chiral 7-dimensional nilmanifold, the pull-back vanishes, so these sources have degree set {0}. Written proof, not independently audited. [Package](FreeNilpotentSourcesHaveDegreeZeroIntoFiliformNilmanifolds/)
<!-- free-nilpotent-filiform-degree-zero-20261207:end -->


<!-- curved-incidence-wall-at-two-20261207:start -->
### CurvedIncidenceWallAtTwo
Where does the concurrence wall sit for curved incidence (points, lines, conics, quadrics)? For linear incidence it is the third object through a point (`f85aaa9`, `5e724bc`). With conics it moves to **two** objects as soon as a line meets a conic in a residually quadratic way and the prime field contains a non-square of k. For every f ∈ Z[t], an assertion-free program with a single line·conic step (the parabola yz = x² meeting the line y = b·f(t)², b a non-square) has realisation space PGL_3(k) × {f = 0}. So it is ≡_m H10(k): undecidable over F_p(t) and, unconditionally, over Q, since Z is Diophantine in Q (Bhargava–Burungale, arXiv:2611.16130). With only residually linear conic steps, the realisation space is an open subset of an affine space defined over the prime field, so realisability is decidable and characteristic-only. Over quadratically closed fields, conic steps add nothing and the wall returns to three. Threshold formula: the wall is set by the Bezout residual degree of two-object intersections and by the square classes of k, not by dimension or object degree. Informal, not independently audited. [Package](CurvedIncidenceWallAtTwo/)
<!-- curved-incidence-wall-at-two-20261207:end -->


<!-- murphys-law-at-the-wall-20261207:start -->
### MurphysLawAtTheConcurrenceWall
Which schemes occur as incidence realisation spaces on each side of the concurrence wall (`f85aaa9`, `aa09927`), and how many concurrences does a scheme need? (1) Exact Murphy's law: for f_1, …, f_m ∈ Z[t], an explicit degeneracy-free von Staudt ruler program with m assertions has realisation functor PGL_3 × Spec Z[t]/(f_1, …, f_m) over every ring. Each equation costs exactly one non-constructive incidence. (2) Below the wall nothing is singular: assertion-free programs, programs with only residually linear conic steps, and matroids with modular-cut generator number ≤ 2 have smooth realisation spaces. (3) Lower bound: c assertions can only produce germs with at most c local equations (ε ≤ c), so the concurrence demand of a scheme lies between its maximal local equation count and its global equation count, and it is unbounded. (4) Schemes of lines: germs of F_1 on smooth degree-d hypersurfaces have demand ≤ d − 3, and this is sharp. Non-reduced F_1 (d ≥ N ≥ 4, first at the Fermat quartic threefold) has demand exactly 1 for quartics. Informal, not independently audited. §4 rests on SchemeOfLinesSharpBounds (unaudited) and on an unrefereed corollary of Yu. [Package](MurphysLawAtTheConcurrenceWall/)
<!-- murphys-law-at-the-wall-20261207:end -->


<!-- bounded-degree-concurrence-universality-20261207:start -->
### BoundedDegreeConcurrenceUniversality
First bounded-degree universality theorem for line-schemes (rank-3 matroid realisability). An explicit reduction, uniform over **every infinite field `K`**, sends each integer polynomial system `F` to a line-scheme `S_F` with **every point on ≤ 4 lines** and every line of ≤ 5 points, such that `S_F` is faithfully realisable over `K` ⟺ `F` has a `K`-solution. Hence degree-≤4 realisability ≡_m `Th_∃⁰(K)` (Hilbert's tenth problem over `K` with prime-ring coefficients) for every infinite `K`; with the linear-time degree-≤2 island (`3efa3e5`) the concurrence wall sits at point-degree **3 or 4**; over ℚ degree-≤4 realisability is Σ⁰₁-complete, unconditionally, since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130). Method: cross-ratio calculus (four collinear points carry a value, a five-point line multiplies, anharmonic reorderings give 1−t and 1/t free, negation `−u = (u/(u−1))(1−u)` needs no constants in any characteristic), masked straight-line programs, and relays with 4-ray centres that are always constructible after the node lines are placed generically. Also: a no-go explaining why this method cannot reach degree 3 (open), and corrections to `f85aaa9`/`aa09927` (polynomial-degree reading collapses; their degree-3 claim was unproved; Boege–Yashfe concerns algebraic, not linear, matroids). Informal, not independently audited. [Package](BoundedDegreeConcurrenceUniversality/)
<!-- bounded-degree-concurrence-universality-20261207:end -->


<!-- no-copy-integers-pheidas-p-denominators-20261207:start -->
### NoCopyOfTheIntegersInPheidasArithmeticWithPDenominators
In (Z[1/p]_{≥0}; 0, 1, +, |_p), every positive-existentially definable set with bounded denominators is polylogarithmically sparse, because density of Z[1/p] lets unpinned witnesses be perturbed. So N, the graph of c ↦ p^c and multiplication on N are not definable there, which closes the direct route to Hilbert's tenth problem over perfect closures of global function fields. Undecidability (p ≥ 5) still follows if one sparse gadget such as {(p^j, p^{p^j})} is definable; the theory is a parametrised Z[1/p]-feasibility problem containing exponential divisibility questions. Written proof, not independently audited. [Package](NoCopyOfTheIntegersInPheidasArithmeticWithPDenominators/)
<!-- no-copy-integers-pheidas-p-denominators-20261207:end -->


<!-- relative-concurrence-wall-every-field-20261207:start -->
### RelativeConcurrenceWallEveryField
The concurrence (point-degree) wall relativised to every field and domain. For every infinite field `K`: degree-≤2 realisability is linear-time by one `K`-independent test, and degree-≤4 realisability ≡_m full realisability ≡_m `Th_∃⁰(K)` (existential theory with integer coefficients) by one `K`-independent reduction; domains collapse to fraction fields (the wall over ℤ is H10(ℚ), not H10(ℤ), and is undecidable by Bhargava–Burungale); point-degree-4 schemes classify infinite fields up to existential equivalence. Because configurations carry no constants, there is **no wall at any degree** over algebraically closed fields and every field containing one (ℂ(t), ℂ((t))), real closed and formally real extensions (ℝ(t)), ℚ_p, **F_q((t)) unconditionally** (Anscombe–Fehm — no resolution hypothesis needed) and **ℚ^tr** (Fried–Haran–Völklein), hence ℤ^tr, F_q[[t]]. For number fields and ℚ^ab, ℚ^{ab,+} the wall ≡ H10 with coefficients (Galois conjugation); ℚ and totally real number fields Σ⁰₁-complete, unconditionally, since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130, and its totally-real form), while ℚ^ab, ℚ^{ab,+} stay open; F_p(t) reduces to the open parameter-free Th_∃⁰(F_p(t)). Kahn's characteristic-set theorem holds at point-degree 4. Corrections: `aa09927`'s EmbRes_p tier is an artefact of mixing parametered and parameter-free problems; `d869ea2`'s pivot IFU(ℚ^tr) is false (Th(ℚ^tr) decidable), shrinking the field-level open middle to {ℚ^{ab,+}, ℚ^ab}. Informal, not independently audited. [Package](RelativeConcurrenceWallEveryField/)
<!-- relative-concurrence-wall-every-field-20261207:end -->


<!-- free-nilpotent-inflexible-20261207:start -->
### FreeNilpotentSourcesMissEveryInflexibleNilmanifold
A Lie algebra Gysin argument shows the volume class of a nilpotent Lie algebra G dies in the cohomology of any free nilpotent algebra mapping onto it unless G is itself free nilpotent of that class. Hence manifolds with free nilpotent fundamental group have only degree 0 into every inflexible nilmanifold, for pure and mixed weight classes alike; this settles the Q_n targets and closes the free-nilpotent route to the degree set Z_{<=1}. Written proof, not independently audited. [Package](FreeNilpotentSourcesMissEveryInflexibleNilmanifold/)
<!-- free-nilpotent-inflexible-20261207:end -->


<!-- concurrence-wall-extensions-index:start -->
### ConcurrenceWallExtensionsIndex
Index of ten packages extending and correcting the concurrence-degree dichotomy (`f85aaa9`, `aa09927`, `c311205`). Corrected picture: point-degree ≤2 is a field-free AC⁰ test; point-degree ≤4 is universal over every infinite field (degree 3 open); the wall equals the parameter-free existential theory of the fraction field (none over C, R, Q_p, F_q((t)), Q^tr; H10 over number fields and Q^ab); bounded triple-point slices are decidable; conics move the wall to two; periodic configurations are Σ¹₁-complete, unconditionally over Q. Records six corrections to the base packages. Informal, not independently audited. [Package](ConcurrenceWallExtensionsIndex/)
<!-- concurrence-wall-extensions-index:end -->


<!-- free-nilpotent-sources-only-free-20261207:start -->
### FreeNilpotentSourcesSeeOnlyFreeNilpotentTargets
A closed oriented manifold with free nilpotent fundamental group (any rank, any class) maps with nonzero degree to a nilmanifold only if the target's Lie algebra is itself free nilpotent of the same class (rational H_2 surjectivity plus Hopf's formula). Free nilpotent nilmanifolds are flexible, so the sign condition (S) fails for every inflexible target and the free-source route to the degree set Z_{<=1} is closed for all nilmanifold targets, Dyer's and Favre's included, pure or mixed weight. Written proof, not independently audited. [Package](FreeNilpotentSourcesSeeOnlyFreeNilpotentTargets/)
<!-- free-nilpotent-sources-only-free-20261207:end -->


<!-- multiplicative-local-set-elliptic-20261207:start -->
### TheMultiplicativeLocalSetIsTheEllipticSet
The peripheral group of an I_n fibre of a punctured Weierstrass fibration is the HNN extension <t, b : [t, b^-1 t b] = 1> of Z^2, and the I_n local set of continuous sections is exactly its set of tree-elliptic elements of t-exponent n. For every n >= 2 the n-nodal smoothing has hyperbolic boundary loops, so sections of nodal surfaces do not transfer to I_n surfaces in general; the existence question for N >= 2 stays open. Written proof, not independently audited. [Package](TheMultiplicativeLocalSetIsTheEllipticSet/)
<!-- multiplicative-local-set-elliptic-20261207:end -->


<!-- selmer-third-point-cover-20261207:start -->
### SelmersCubicCapitulationAndTheThirdPointCover
The K3 criterion for points of Selmer's cubic over cyclic cubic fields is recast through the Jacobian. The surface is the cyclic quotient of C × C by the third-point map, and it is an E[3]-cover of the corresponding surface for E. Its fibres are controlled by trace-zero points R ∈ E(K), and capitulation groups are 𝔽₃^{rank/2} with local conditions at ramified primes. The existence question remains open. Written proof, not independently audited. [Package](SelmersCubicCapitulationAndTheThirdPointCover/)
<!-- selmer-third-point-cover-20261207:end -->


<!-- hilbert-tenth-frontier-index-ii-20261207:start -->
### HilbertTenthDecidabilityFrontierIndexII

Index of 43 packages from a further sweep over open Hilbert-tenth and decidability questions: quadratic systems in three unknowns decidable over Z, four unknowns reduced to three hard cores; integer-coefficient H10 1-complete for every finitely generated ring with an algebraic-integer point; H10 undecidable over perfect closures of curve rings over F_q (p odd); congruent numbers and 2-coverings inside product systems; order-bounded entire functions Σ¹₁-complete in the plain language; free-nilpotent routes to the degree set Z_{≤1} closed. Written proof, not independently audited. [Package](HilbertTenthDecidabilityFrontierIndexII/)
<!-- hilbert-tenth-frontier-index-ii-20261207:end -->


<!-- gamma-torsor-descent-20261207:start -->
### GammaCoreTorsorDescentAndMinimalShaInput
QS(4) core (Γ), does it need full Mordell–Weil? No. **(W3-A)** the residue-class congruence filter U = ∏U_ℓ factors through the M-Kummer image δ_M(E_0(Q)): U-membership is membership in a finite admissible set A — a Selmer condition on the torsor, no MW input. **(W3-B)** the answer NO is **semi-decided unconditionally** by descent on the torsor E_0 refined by A (Sel^{(M)}_A empty, or Cassels–Tate / Brauer–Manin obstruction on it) — computable from Selmer data alone, no generators and no Sha hypothesis; one-sided (surviving ≠ YES). **(W3-C)** full decidability needs only a single integer B with Sha(J)[2^∞] = Sha(J)[2^B] (2-primary, since period(E_0)|4): 2-power descent self-terminates at level 2^{B+1}, outputs the rank r and the exact mod-M image of E_0(Q), decides (Γ) — no generators produced; and B is **strictly weaker** than effective Mordell–Weil (generators ⇒ B, but no computable B ↦ generators, heights unbounded at fixed rank/trivial Sha). Net: closing (Γ) for all inputs ⟺ uniform effective finiteness of Sha(J)[2^∞] for genus-one-quartic Jacobians; a theorem where that is known (analytic rank ≤ 1; 2-Selmer rank 0 = the B=0 case). Informal, not audited. Builds on 173c0da/4a4fa31/a81acad.
<!-- gamma-torsor-descent-20261207:end -->


<!-- tropical-concurrence-wall-20261207:start -->
### TropicalConcurrenceWall
The concurrence wall over idempotent semifields and valued fields. Over every tropical semifield T_Γ, realisability of point–line configurations with incidences and non-incidences does not depend on Γ, lies in NP, and has polyhedral realisation spaces, so the wall and Mnëv universality vanish. Positive incidences alone are always tropically realisable. Over a valued field, constant-coefficient tropical data move the wall to the residue field: realisable over (K, v) implies realisable over k, with equivalence when a coefficient field exists and failure in mixed characteristic (Fano over Q_2). Q-valuated matroid realisability over k((t^Q)) is equivalent to Th_∃⁰(k); the upper bound is via Anscombe–Fehm. Point-degree ≤2 lifts over every infinite residue field. Informal, not independently audited. [Package](TropicalConcurrenceWall/)
<!-- tropical-concurrence-wall-20261207:end -->


<!-- cliffback:start -->
### CliffordSemilatticeBackEnds
Strong semilattices of groups (Clifford semigroups) and of rings as back ends for the bilinear undecidability theorem. Push-down lemma: a system whose right sides lie in one component is solvable in the semilattice iff it is solvable in that component, so every bridge into a component is a bridge into the whole. Over a finite semilattice: with finitely generated virtually nilpotent components, equations with constants are decidable iff every component is virtually abelian (structure maps absorbed by finite-index lattices), otherwise coefficient-free systems with fixed finite right sides are Sigma_1-complete; with rings of finitely generated additive group, bilinear systems are decidable iff every component has finite product group. The semilattice is invisible to decidability in these classes; finiteness of the semilattice is needed. Written proof, informal, not independently audited. [Package](CliffordSemilatticeBackEnds/)
<!-- cliffback:end -->


<!-- monoid-scheme-shadow-manin-20261207:start -->
### MonoidSchemeShadowOfManinsTheorem
The F_1 (monoid-scheme) shadow of Manin's bilinear theorem. Binomial systems over Z and over fields are controlled by a support semilattice: admissible zero-patterns are union-closed (dual-Horn) with a computable top, and solvability equals torus-solvability at that top. Consequences: binomial H10 over Z is NP-complete (exact cover); over Q it is in NP ∩ coNP; over any field it reduces to power-residue queries. Three monomials carry full H10. For Manin systems the pairing-term threshold depends on whether B is itself monomial (F_1-definable): for monomial B, one pairing is in NP and two are undecidable; for the dot product on Z⁵, one pairing per equation is already undecidable. Informal, not independently audited. [Package](MonoidSchemeShadowOfManinsTheorem/)
<!-- monoid-scheme-shadow-manin-20261207:end -->


<!-- cliffglue:start -->
### CliffordGluingCreatesBilinearHardness
Clifford monoids with top component a free group F_k and abelian lower components: equations with constants are Sigma_1-complete when the joint abelian shadow of F_k has rank at least 2, decidable when it is finite, open at rank 1 (the free-group analogue of word equations with length constraints). The smallest case F_2 glued onto Z^2 along the abelianisation is undecidable although both components are decidable. The lower component supplies the injective read-out (G3) that free groups lack; the bilinear map is integer multiplication read from cyclic centralisers, (a^n b)^m, so only DPRM is needed. Rank is additive across incomparable components. Written proof, informal, not independently audited. [Package](CliffordGluingCreatesBilinearHardness/)
<!-- cliffglue:end -->


<!-- slnogo:start -->
### SemilatticeRowGadgetNoGo
No normal band (semilattices, rectangular and left/right-zero bands included), of any cardinality and with any constants, admits even a one-term bilinear row gadget: the identity T(x1,y1)T(x2,y2) = A T(x1,y2) T(x2,y1) B of normal bands plus the sign trick (u,v) -> (-u,-v) forces the pairing to vanish, so (G4) is the unique failing clause of the bridge criterion. Separately, a computable locally finite semilattice has Sigma_1-complete equations with constants, so "locally finite implies decidable" is false for infinite semilattices; row-gadget hardness and undecidability come apart for idempotent targets. Written proof, informal, not independently audited. [Package](SemilatticeRowGadgetNoGo/)
<!-- slnogo:end -->


<!-- diophantine-lattice-of-fp-rings:start -->
### DiophantineLatticeOfFinitelyPresentedRings
Hilbert's tenth problem with integer coefficients, over every commutative ring at once, is an ideal of one bounded distributive lattice `𝔇`: finitely presented `ℤ`-algebras up to hom-equivalence, join `⊗`, meet `×`. Every ideal is the `H10`-set of a countable ring. Products give intersections and directed colimits give unions; tensor and fibre products are strict. Connected rings give prime ideals, and the Pierce sheaf is a prime decomposition. A pure lattice lemma (finite irredundant prime decomposition gives `I ≡ ⊕ P_i`) yields `H10(R) ≡_T ⊕` over the minimal connected components of every Noetherian ring. For connected `T_1, T_2`, `H10(T_1 × T_2)` is the join when the two sets are incomparable and the smaller set when they are comparable, so the decidability profile is not a join-semilattice map (`ℤ × K_X`). Manin's frame normalisation for the multiplication map gives raw systems hom-equivalent to arbitrary systems over every base ring, so all of this holds for Manin's bilinear problem with `B = ·`. Directed colimits are not degree-continuous (`ℤ̄ = ⋃ 𝒪_K`). Informal, not independently audited. [Package](DiophantineLatticeOfFinitelyPresentedRings/)
<!-- diophantine-lattice-of-fp-rings:end -->


<!-- idempotent-semiring-bilinear:start -->
### IdempotentSemiringBilinearSystems
Manin's bilinear systems (Conjecture 7.2 format) over additively idempotent semirings. Frame theorem: over every finite commutative semiring the coefficient-only format is equivalent to the format with named basis vectors. Unknown frames need not be invertible, but an idempotent power A^N replaces the inverse, since B(A^N u, v) = B(u, v). Consequence: over the Boolean semiring every fixed nonzero integral B is NP-complete and B = 0 is in P. By retraction onto the Boolean semiring the same holds for finite bounded distributive lattices and for the tropical semirings (N, Z, Q, R with max and +), where membership is by guessing maximisers and then solving an integer or rational linear program. Idempotence plays the role of the box in the integer NP-completeness theorem. Informal, not independently audited. [Package](IdempotentSemiringBilinearSystems/)
<!-- idempotent-semiring-bilinear:end -->


<!-- pierce-stalk-transfer-manin:start -->
### PierceStalkTransferForManinBilinearSystems
Is Hilbert's tenth problem (or Manin's bilinear problem) over a ring undecidable exactly when it is undecidable over some Pierce stalk? No, in either direction, unless there are finitely many stalk types. (A) For every `Y ⊆ ℕ` there is a countable ring whose Pierce stalks are prime fields `𝔽_p` (over a sparse computable set of totally split primes) and `ℤ̄`, all with uniformly decidable `H10`, yet `H10` and Manin's problem for `B = ·` have degree exactly `Y`. A von Neumann regular version `∏ 𝔽_p` has all stalks fields. (B) With finitely many stalk theories, `H10` is the Turing join of the minimal ones; a computable ring with a computable, uniformly decidable family of stalk theories is decidable. (C) A stalk of any degree is compatible with a decidable whole (`𝔽_p × 𝔽_{p^N}`). (D) Over Boolean powers `A[𝔅]` of finitely generated rings, Manin's problem for every fixed finitely presented `B` is the join of finitely many problems over `A`, and is decidable iff the image is finite at every stalk. The global finite-image criterion fails off the Noetherian case (infinite Boolean rings). Builds on DiophantineLatticeOfFinitelyPresentedRings (`a15279c`). Informal, not independently audited. [Package](PierceStalkTransferForManinBilinearSystems/)
<!-- pierce-stalk-transfer-manin:end -->


<!-- idempotence-wall:start -->
### BooleanGroupSemiringsAndTheIdempotenceWall
There is no idempotence wall for Hilbert's tenth problem or for Manin's bilinear systems. In the Boolean group semiring B[G] (finite subsets of an abelian group, union and Minkowski sum), positive-existential solvability is Sigma_1-complete as soon as G has torsion-free rank at least 2. A chain lemma makes "e is in N·g" positive-existential, and a second independent direction reads off multiplication. Scalar Manin systems over B[Z^2] are equivalent to this, so they are Sigma_1-complete too. Finite G gives NP-complete, and rank 1 (B[Z]) is open. In this family the dividing line is the rank of the unit group, not idempotence. A semiring ladder places the Boolean, tropical, selective-cancellative, (N, max, ·) (open) and B[G] cases. Only DPRM is used. Informal, not independently audited. [Package](BooleanGroupSemiringsAndTheIdempotenceWall/)
<!-- idempotence-wall:end -->


<!-- tropical-shadows-manin:start -->
### TropicalShadowsOfManinSystems
What tropicalisation keeps of Manin's bilinear systems. The p-adic shadow (coefficient valuations, with "minimum attained twice" over the tropical hyperfield) gives a necessary test that is decidable in NP. Fix any nonzero integral B and any finite set of primes. Then one fixed shadow has a Sigma_1-complete fibre: a fixed-shape family whose only varying datum is one right side (1 + N n)·delta, solvable iff n is in the halting set (via the fixed-pair construction of ManinExtensions). Finite-place shadows therefore forget exactly the undecidable part. The archimedean shadow, or all places together, determines the data up to sign. Informal, not independently audited. [Package](TropicalShadowsOfManinSystems/)
<!-- tropical-shadows-manin:end -->


<!-- semilattice-methods-manin-index-20261207:start -->
### SemilatticeMethodsForManinIndex
Index of ten packages applying semilattices, idempotent semirings, Clifford monoids, Pierce sheaves, F_1 / monoid schemes and tropical semifields to the Manin bilinear-undecidability programme (`ff2d8ac`, `c817a36`, `4e6d39e`, `654d426`, `5840f41`, `ca29aa3`, `a15279c`, `8d8ed83`, `85a7245`, `9038dd0`). Dividing line: purely multiplicative or idempotent data are decidable (binomial systems, tropical incidence, finite idempotent semirings at NP), and undecidability needs one additive relation of length 3, from a second pairing term, dot-product width, Minkowski sums over rank ≥ 2, Clifford gluing of rank ≥ 2, or infinitely many Pierce stalk types. There is no idempotence wall. Rank-1 cases are open throughout. Informal, not independently audited. [Package](SemilatticeMethodsForManinIndex/)
<!-- semilattice-methods-manin-index-20261207:end -->


<!-- bilinear-readout-ignition-law-20261208:start -->
### BilinearReadOutIgnitionLaw
One minimal model explains the "rank 0 decidable / rank 1 open / rank >= 2 undecidable" pattern across the Manin programme. In (Z^rho, +, C), with C(u, w) meaning u is in Z.w (cyclic membership with a variable generator), every two of the three ingredients (addition, membership, rank >= 2) give a decidable positive-existential theory: Presburger, a line-and-content decision procedure, and Lipshitz's existential addition-with-divisibility. All three together are Sigma_1-complete. Instances: Boolean group semirings (c817a36), Clifford gluing (5840f41), virtually nilpotent back ends (654d426), the finite-image dichotomy, binomial systems (9038dd0). Rank-one ceiling: shadow-only hardness proofs at rank 1 land in a decidable theory. New: powers in Skolem arithmetic are Sigma_1-complete; every torsion-free hyperbolic group glued onto Z^rho along a basis-compatible map has undecidable equations. Informal, not independently audited. [Package](BilinearReadOutIgnitionLaw/)
<!-- bilinear-readout-ignition-law-20261208:end -->


<!-- closing-algebra-law-20261208:start -->
### ClosingAlgebraLawForRealisationSpaces
A single law for the geometric side of the Manin decidability programme. Realisation spaces of incidence, matroid, scheme-of-lines, Hodge-class, tensor and monoid calculi are built from rational free steps and forceable closing conditions. If the atoms x + y = z, xy = z and 1 are forceable and can be glued, the calculus is universal and its realisation problem is ≡_m Th_∃⁰(k) for every infinite field k at once. With only the additive atom the spaces are linear (Smith normal form). With only the multiplicative atom they are toric or polyhedral (NP). With nothing forceable they are rational cells (field-free). Bounded gluing depth gives slice-wise decidability for parameter-free calculi, but leaves bounded-dimension arithmetic cores for parametric ones. An 18-row instance table recovers the concurrence-wall, line-scheme, tropical, binomial, Hodge-lattice, conic, QS(4), B-system and tensor results. Two new cases are proved: bipartite orthogonality patterns and point–circle incidences in the inversive plane are both ≡_m Th_∃⁰(k). False candidate laws (equation degree, local concurrence, bounded dimension, idempotence) are refuted from earlier packages. The general atom dichotomy is conjectured, with the Pythagorean calculus as its test case. Informal, not independently audited. [Package](ClosingAlgebraLawForRealisationSpaces/)
<!-- closing-algebra-law-20261208:end -->


<!-- boolean-gadget-transfer-law-20261208:start -->
### BooleanGadgetTransferLaw
Why bounded versions of Manin's bilinear problem keep coming out NP-hard. Every NP-hardness result for a bounded Manin-family problem in this repository has exactly one of two sources: (G) a self-bounding 3-CNF gadget carried by Z, F_q or the Boolean semiring and transferred along any split retraction, so the unrestricted problem is already NP-hard and the device only affects the upper bound; or (L) an ℓ∞ bound on a lattice coset of unbounded dimension, which makes NP-hard a problem whose unbounded version is in P. The diagnostic is whether the unbounded problem is easy. 14 prior results are sorted (box Manin, idempotent and tropical semirings, finite fields, nilpotent groups, lex-leaders, box TI, bounded-height isomorphism, BLIN_1 in a box, binomial H10). An idempotent semiring retracts onto the Boolean semiring iff it has a strong prime ideal; hence B-systems over 𝔹[Z] and (N, max, ·), whose decidability is open, are NP-hard. Informal, not independently audited. [Package](BooleanGadgetTransferLaw/)
<!-- boolean-gadget-transfer-law-20261208:end -->


<!-- dioph-lattice-transfer-laws:start -->
### DiophantineLatticeTransferLaws
How Hilbert's tenth problem (integer coefficients) moves between rings, as one table of laws on the Diophantine lattice. (I) The operations on families of H10-ideals that are pointwise determined are exactly filter limits, and each is realised by a reduced product (Łoś for pp-sentences); products, directed colimits, Boolean products, Pierce sheaves, Boolean powers and ultrapowers are instances. (II) Tensor product is exactly the ideal join, correcting an earlier strictness claim; with a finite free factor this is Weil restriction, giving many-one going-down. (III) Sharp logical levels: countable products Π⁰₂-complete, products of finite fields Π⁰₁-complete, Fréchet reduced products Σ⁰₃-complete. (IV) pp-embeddings preserve the set (retracts, large fields, trace law, push-down lemma). (V) Fibre products, fraction fields, completions are not functions of the ideal. (VI) Naturality of the Manin compiler fails for non-primitive B. Informal, not independently audited. [Package](DiophantineLatticeTransferLaws/)
<!-- dioph-lattice-transfer-laws:end -->


<!-- length-three-closing-relation-law-20261208:start -->
### LengthThreeClosingRelationLaw
A second, independent axis of the decidability dividing lines. Atoms of length at most 2 (two monomials, one pairing for monomial B, two-generated modular cuts, point-degree 2) live in a single operation and are decidable. A cancellative length-3 relation is where undecidability enters: three monomials carry full H10, two pairing terms are Sigma_1-complete for every fixed B, and a third modular-cut generator is the first closing condition. Corrections from the programme's own results: tropical and idempotent length-3 relations do not ignite, and with conics the wall moves to 2 because a residual-degree-2 step hides a term. Independence theorem: no single parameter (terms, rank, unknowns, dimension, special points) determines decidability on the stock, so ignition needs two keys. Predictions: dot product on Z^2 needs one pairing; point-degree-3 configurations are universal. Level-two conjecture: over finitely generated data no threshold family is fully decidable at level 3. Constructed PAC fields refute it without that hypothesis. Informal, not independently audited. [Package](LengthThreeClosingRelationLaw/)
<!-- length-three-closing-relation-law-20261208:end -->


<!-- special-core-law-20261208:start -->
### SpecialCoreLawForDiophantineDecision
The Kodaira-axis law of the Manin decidability programme. Conditional on announced effective log Lang–Vojta (statements only), a recursion on exceptional sets reduces integral- or rational-point existence for any computable family to point existence on its log-special core. Consequences: hereditarily log general type families are decidable, with bounded ambiguity; curves never carry undecidability of integral points; every Σ⁰₁-complete family needs log-special components of dimension ≥ 2. There are two regimes. Unconditionally, general type is as hard as everything one dimension down (dimension-shift lift). Conditionally, all openness migrates to special loci. The QS(4) cores show both: abc closes the general-type core Σ and leaves the special cores Γ (genus one) and Δ (log Calabi–Yau) untouched. A 16-row instance table spans the announced-statement crossovers, the Vojta/Bombieri–Lang packages, essential fibres and QS(4). Joint prediction with the closing-algebra law: in a universal incidence calculus over Q, curve closing loci are decidable at genus 0 (unconditional), modulo Sha at genus 1, and under announced effective Mordell at genus ≥ 2. Refuted: "special ⇒ hard" and "Kodaira class determines complexity". Informal, not independently audited. [Package](SpecialCoreLawForDiophantineDecision/)
<!-- special-core-law-20261208:end -->


<!-- archimedean-compactness-law-20261208:start -->
### ArchimedeanCompactnessLaw
One bit of real geometry sorts the complexity of integral problems below the bilinear wall. A compact real locus with polynomial log-radius puts a family in NP and confines every integral local–global mechanism (strong approximation, circle method, fibration and sieve) to an asymptotic window, below which NP-hardness lives once a coefficient is free; a uniform drop to NP ∩ coNP, P or generic decidability needs a noncompact real locus plus one of those mechanisms; noncompact without a mechanism (tori, general bilinear systems) is unconstrained. 12 prior results are instances (quadrics over O_K, CP² and CP³ degree problems, boxed Manin systems, Pell and H₂, real B-systems, the average-case thresholds b ≈ √A and m/2πe, random linking matrices, generic wide shapes). New case: Manin B-systems plus one ball constraint are NP-complete for every nonzero B, plus one hyperboloid constraint they stay Σ⁰₁-complete. Orbit problems (2×2×2 integral cubes) behave dually. Informal, not independently audited. [Package](ArchimedeanCompactnessLaw/)
<!-- archimedean-compactness-law-20261208:end -->


<!-- create-transmit-import-channels-20261208:start -->
### CreateTransmitImportChannelsOfUndecidability
Every undecidability result of the Manin programme enters through one of three channels. Create: decidable pieces glued so that the ignition model (Z^2, +, cyclic membership) appears, as in free group plus Z^2, B[Z^2], real functions on R^2 and entire functions of two variables; this always gives 0' or higher and is invisible to every local invariant. Transmit: a realisation problem with a finite-type upper bound and Murphy universality is many-one equivalent to the positive-existential theory of the base field, uniformly. This covers the concurrence wall, modular-cut programs, the conic wall, valuated matroids and the left-unknown threshold, and such problems have no wall of their own. Import: degrees copied from infinitely many local types (Pierce stalks, pseudo-finite F_X, PRC fields K_A, computable semilattices). Impossible for finite-type commutative rings, possible for finitely presented groups (Fridman-Clapham-Boone). Conjecture: finite-type commutative data give only 0 or 0'. Prediction for one-variable entire functions: any undecidability proof needs a second discrete read-out. Informal, not independently audited. [Package](CreateTransmitImportChannelsOfUndecidability/)
<!-- create-transmit-import-channels-20261208:end -->


<!-- compactness-is-certificate-length-20261208:start -->
### CompactnessIsCertificateLength
A negative law. The candidate "every bounding device turns Manin's Σ⁰₁-complete bilinear problem into an NP-complete one or easier" is false: 11 counterexamples from this repository (idempotent 𝔹[Z²] and a fixed p-adic shadow stay Σ⁰₁-complete, finite stalks give any c.e. degree, a real box gives ∃R, bounded degree over C[z] gives the Nullstellensatz problem and FPSPACE counting, polynomial-time witnesses give Σ⁰₂, continuity gives 2-EXPTIME, bounded concurrence gives only non-uniform decidability, genericity coexists with Levin-complete distributions, few unknowns stops bounding at three, real compactness allows exponential witnesses). What survives: NP-membership arises exactly from witness length, polyhedral vertices, succinct certificates (Pell) or effective height bounds; real-size bounds give the existential theory of the field; algebraic restrictions alone give nothing. New case: B-systems over 𝔹[G] with unknowns in a unary-radius ball are NP-complete for every finitely generated abelian G, including rank ≥ 2 where the unbounded problem is Σ⁰₁-complete. Informal, not independently audited. [Package](CompactnessIsCertificateLength/)
<!-- compactness-is-certificate-length-20261208:end -->


<!-- compactness-law-infinite-diophantine:start -->
### CompactnessLawForInfiniteDiophantineProblems
One placement law for the arithmetical and analytical levels found across the Manin and Hilbert-tenth programme. A finite instance is Σ⁰₁. With finite character (ω-saturation, or compact witnesses with closed conditions) an infinite instance is Π⁰₁ relative to the existential theory. Uncoupled infinite blocks are Π⁰₂, σ-compact function witnesses Σ⁰₂, and coupled witnesses without finite character Σ¹₁. A computable basis of witnesses collapses the level to Σ⁰₁. Every row is attained by an earlier result (products of finite fields, concurrence degree ≤2, uncoupled pointwise systems, growth bounds, witness ladder, O(C²) with exponentials, periodic chains over ℝ and ℚ, the ceiling ring). Predicted and proved: over the hyperreals *ℝ (same theory as ℝ) periodic concurrence-degree-3 realisability drops from Σ¹₁-complete to Π⁰₁, and over *ℚ to Π⁰₂. H10 of compact difference rings (ℤ_p^ℕ, σ) is Π⁰₁. Informal, not independently audited. [Package](CompactnessLawForInfiniteDiophantineProblems/)
<!-- compactness-law-infinite-diophantine:end -->


<!-- laws-of-the-manin-programme-20261208:start -->
### LawsOfTheManinProgramme
Index of nine law packages that unify the results built on Manin's Conjecture 7.2 into general laws. Axis I, where undecidability enters: BilinearReadOutIgnitionLaw `2eb5f05`, LengthThreeClosingRelationLaw `8d55ded`, CreateTransmitImportChannelsOfUndecidability `0eeaddc`. Axis II, complexity below the wall: BooleanGadgetTransferLaw `5671756`, ArchimedeanCompactnessLaw `0732197`, CompactnessIsCertificateLength `1949efd`. Axis III, transfer and hierarchy: DiophantineLatticeTransferLaws `930e733`, CompactnessLawForInfiniteDiophantineProblems `aa8f85e`. Axis IV, realisation spaces: ClosingAlgebraLawForRealisationSpaces `33720e7`, SpecialCoreLawForDiophantineDecision `46e6077`. Each entry gives the law, an instance summary, its status and new cases. The index also covers how the laws fit together (two keys: a cancellative length-3 relation with multiplication, and an undecidable Th_∃⁰ of the base), the false patterns refuted from the programme's own results, and nine top conjectures (atom dichotomy, point-degree-3 universality, 0-or-0′, level two, rank one, ν(Z) = 3, QS(v), periodic Q_p, complexity). Informal, not independently audited. [Package](LawsOfTheManinProgramme/)
<!-- laws-of-the-manin-programme-20261208:end -->


<!-- abc-levels-20261208:start -->
### ABCLogicalStrengthAndDecisionBarrier
Where the abc conjecture sits in the arithmetical hierarchy, and what no form of it can decide. Explicit abc (e.g. Baker's 2004 shape) is Π⁰₁, effective abc with a named algorithm Π⁰₂, ineffective and uniform number-field abc Π⁰₃. Under ineffective abc the exception-bound function m(ε) is limit computable, and effective abc ⟺ m computable ⟺ m computably dominated (no intermediate status). Soundness barrier: no form of abc proves decidable any problem provably ≥ H10(ℤ), so every Σ⁰₁-complete row of the Manin programme is out of reach. Finite-fold barrier: under effective abc, the undecidability of any finite-fold Diophantine representation lives on fibres of dimension ≥ 2. Level-drop table against the compactness placement law, with Fermat–Catalan as the Σ⁰₂ row that drops. Conditional on abc in the form named per statement; informal, not independently audited. [Package](ABCLogicalStrengthAndDecisionBarrier/)
<!-- abc-levels-20261208:end -->


<!-- mabc-cuboid-humbert:start -->
### PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC
Perfect cuboids with a prescribed Pythagorean face are the non-trivial rational points of a smooth genus-5 Humbert curve (three diagonal quadrics in P⁴, 16 trivial points) whose Jacobian is Q-isogenous to five explicit elliptic curves, one of them the Euler-brick curve of the face. More generally, one-parameter Pythagorean systems are generalized Humbert curves of genus 1 + 2ⁿ⁻³(n − 4) (0, 1, 5, 17, 49, ...). Unconditionally, a face is decided whenever one of its elliptic quotients has L(E,1) ≠ 0 (decidable). Conditional on effective abc over Q, every face, and every Pythagorean pencil with n ≥ 5, is decidable (Elkies via Belyi). The face problem sits in the canonical genus-5 hard-kernel stratum of the curve core of quadratic systems in four unknowns, while the Euler-brick face problem is a genus-one core that abc does not touch. Global existence of a perfect cuboid stays open under abc; Bombieri–Lang for the cuboid surface plus effective abc would make it a finite computation. Conditional on effective abc over Q where marked; informal, not independently audited. [Package](PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC/)
<!-- mabc-cuboid-humbert:end -->


<!-- abc-fields-20261208:start -->
### UniformABCCurvesNumberFieldsAndTowers
What uniform abc over number fields (Vojta's form) does to rational points and Hilbert's tenth problem over number fields and infinite algebraic extensions. Under uniform effective abc: points on curves of genus ≥ 2 and integral points on all affine curves over O_{K,S} are computable uniformly in K, and rational points on all curves reduce to genus one (decidable with finite Ш). Slack law: abc bounds points with slack −χ = 2g − 2 + #D, so it stops exactly at elliptic curves and at 𝔾_m, the two channels of all known undecidability. Unconditional: y² = x⁶ + 1 has infinitely many integral points over ℤ^tr and ℤ^(2), so discriminant-free abc over quadratic fields is false and no abc form reaches ℚ^(2), ℚ^ab, ℚ^tr or any large field. abc occupies one cell of the H10 field laws (non-large fields, algebraic coordinate, dimension one); undecidable families need fibre dimension ≥ 2, giving 2 ≤ d(ℤ) ≤ 10 under effective abc (upper bound corrected 2026-12-08). Conditional on uniform (effective) abc over number fields, other hypotheses named; informal, not independently audited. [Package](UniformABCCurvesNumberFieldsAndTowers/)
<!-- abc-fields-20261208:end -->


<!-- mabc-a2-np:start -->
### EffectiveABCPutsHyperbolicThreeTermFamiliesInNP
Conditional on effective abc (computable C(eps)). One compression inequality: from abc with exponent eta, every solution of a x^p + b y^q = c has log H <= (log K + eta log|abc|)/(1 - eta(1/p+1/q)), so exactly the hyperbolic signatures are controlled. Complexity consequences: perfect-power differences (decidability open unconditionally) are in NP; n! + A = y^m (contains Brocard's problem) is in P; Mordell curves drop from NEXP to NP with Hall's exponent 2 (sharp for all-solution bounds); the elliptic-conductor problem drops from EXP to NP; S-unit equations with S as input are in NP, and in P for fixed |S|; under uniform effective abc over sextic fields the cubic Thue branch of BLIN_2 closes, leaving the Pell branch, where abc is vacuous, as the only obstacle to BLIN_2 in NP. Pillai with given bases is the control row (already in P unconditionally). Informal, not independently audited. [Package](EffectiveABCPutsHyperbolicThreeTermFamiliesInNP/)
<!-- mabc-a2-np:end -->


<!-- mabc-closing-buchi:start -->
### ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD
The closing-algebra law in a world where abc holds. Conditional on effective abc over Q, realisation problems whose closing locus has dimension ≤ 1 are decidable relative to a genus-one oracle, and every Diophantine problem over Z whose instances are curves (any number of unknowns) is decidable; with explicit abc over number fields, surface closing loci fibred over a general-type orbifold base are decidable too, so undecidability can only live on Campana-special surfaces. Unconditionally, relations pp-definable from diagonal quadratic relations are invariant under coordinate sign changes, so diagonal and Pythagorean calculi force neither ring atom. Yet Bombieri–Lang for the single Büchi surface X₈ makes diagonal systems over Q equivalent to H10(Q) (Büchi's reduction; a window lemma gives Büchi over Q from Vojta's curve classification). Hence the law's Conjecture D, read literally, would make H10(Q) decidable under Bombieri–Lang, and its Z-form is refuted by Bombieri–Lang alone. abc does not reach that surface. An interpretation form D* is proposed, with the Pythagorean calculus as the open test. Conditional on the stated forms of abc and on Bombieri–Lang where marked; informal, not independently audited. [Package](ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD/)
<!-- mabc-closing-buchi:end -->


<!-- abc-ff-20261208:start -->
### MasonStothersWorldFunctionFieldComparison
Function fields as the unconditional "abc world" for the Manin programme. Frobenius-depth abc: over a perfect field of characteristic p, max deg ≤ p^v(n₀(abc) − 1) with v the Frobenius depth, sharp, so abc fails exactly through Frobenius. Table: k[t], F_q[t], ℝ(t), F_q(t), ℂ(t₁,t₂), K(t) all satisfy abc and have undecidable H10, each through a slack-zero channel (Pell torus, elliptic curves), an order, quadratic forms, or Frobenius depth. ℚ̄[t] is a computable counterexample to "effective abc + height bounds ⇒ decidable". Over ℂ(t), Ш ≅ Br(S) is infinite when p_g > 0, so the genus-one layer is not closed by abc-type inputs. Channel bookkeeping for the open case ℂ(t), and predictions P1–P5 for ℤ and ℚ. Function-field statements unconditional; predictions conditional on abc over ℚ; informal, not independently audited. [Package](MasonStothersWorldFunctionFieldComparison/)
<!-- abc-ff-20261208:end -->


<!-- mabc-a2-lines:start -->
### DividingLinesOfComplexityUnderABC
Conditional on effective abc where classes drop; unconditional where rows are shown immovable. Crosses abc with the certificate-length, archimedean-compactness and Boolean-gadget laws. Lacunarity law: under effective abc a hyperbolic three-term family is in NP, and in P exactly when its witness set is lacunary below the abc height (factorials, given bases, fixed S). abc is precisely the effective-height certificate route, so it never yields coNP. It gives NP on non-compact real loci (an arithmetic twin of the compact-locus clause) but no drop below NP for any polynomial family in the repository. Hyperbolic families become self-boxed, so the bounded/unbounded diagnostic degenerates. Six lines no form of abc crosses (signature (2,2)/Pell, four-term relations such as sums of three cubes, Mordell-Weil, surfaces, imposed boxes, Sigma^0_1-completeness), plus the Belyi line (decidable but only NEXP-type witnesses by the known route), and the full map of repository rows. Informal, not independently audited. [Package](DividingLinesOfComplexityUnderABC/)
<!-- mabc-a2-lines:end -->


<!-- abc-core-law:start -->
### AbcCoreLawForDiophantineDecision
The special-core law with effective abc in place of Lang–Vojta. An orbifold form of Elkies' argument shows that abc acts on a decision problem only through morphisms to curves whose log orbifold base is hyperbolic. Varieties cut down to curves by towers of such morphisms form a class on which integral-point existence is decidable. Every undecidable family therefore has infinitely many members with an abc-core of dimension ≥ 2. Inertness theorems: curves are inert exactly when log-special (so genus-one curves are inert), log-special varieties are inert (Campana), and every smooth surface in A³ transversal at infinity is gcd-inert, including the log general type ones of degree ≥ 4. A Riemann–Hurwitz bound reduces the inf-multiplicity case to a finite check. A row-by-row boundary on the special-core table follows. abc settles the QS(4) core Σ, curve closing loci of genus ≥ 2 and two-unknown equations (ν(Z) ≥ 3). It leaves Γ, Δ, the H_3 strata and generic three-unknown surfaces untouched. Conditional on effective abc over Q (uniform number-field abc where stated); informal, not independently audited. [Package](AbcCoreLawForDiophantineDecision/)
<!-- abc-core-law:end -->


<!-- mabc-szpiro-alpoge:start -->
### SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC
If abc is a theorem, which of the arithmetic statements announced without proof in December 2026, and used conditionally across this repository, become theorems? A dependency table matches each input to the form of abc that implies it (effective Mordell and Siegel, Vojta's inequality for curves, Szpiro and modified Szpiro, Hall, Lang's height lower bound, conductor bounds, Siegel zeros for imaginary quadratic fields), and sorts the earlier packages into those that now rest on abc alone (curve-level and elliptic inputs) and those that still need Lang–Vojta or Bombieri–Lang in dimension ≥ 2. With BSD added, effective abc makes Mordell–Weil and the genus-one core polynomially explicit (basis heights ≤ N^C, Sha ≪ N^{3/4+ε} in rank 0). The special cores stay untouched: log Calabi–Yau integral points admit no general-type orbifold base, and over C(t), where abc is a theorem, Sha of elliptic K3 surfaces is infinite, a model barrier against abc ⇒ Sha-finiteness. ERH gains only the Siegel-zero piece. Conditional on the stated forms of abc (and BSD where marked); informal, not independently audited. [Package](SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC/)
<!-- mabc-szpiro-alpoge:end -->


<!-- mabc-a2-explicit:start -->
### ExplicitABCCertificateBounds
Conditional on Baker's explicit abc conjecture (2004). From Baker's form and Robin's bound for omega(N): c < 1.2 N^2 always and c < 1.2 N^{1+eps(N)} with eps(N) = 1.3841(0.675 + log log log N)/log log N. Explicit linear certificate bounds: integer points on y^2 = x^3 + k have log|x| <= 48 log|k| + 7.2e12; perfect-power differences log max <= 143 log|k| + 2.2e13; n! + A = y^m forces n <= max(6000, 5 log|A| + 2), so Brocard's equation has only n = 4, 5, 7 given the published search to 10^9; S-unit heights <= 2 log(N_S|alpha beta gamma|) + O(1). Exponent table: abc with exponent eta controls a x^p + b y^q = c iff eta(1/p+1/q) < 1; the 6/5 barrier at signature (2,3) (Mordell, elliptic conductors) is not reached by the 7/4 form. Informal, not independently audited. [Package](ExplicitABCCertificateBounds/)
<!-- mabc-a2-explicit:end -->


<!-- decid-map-abc:start -->
### ManinDecidabilityMapUnderEffectiveAbc
Every open decidability question of the Manin programme, with its verdict under effective abc over Q. The decided cases: integral points on all curves over Z, and two-unknown equations over Z, so ν(Z) ≥ 3. Further: D₂(Q) ≡_tt the genus-one rational-point oracle G1, QS(4) ≡_tt Γ ⊕ Δ, curve closing loci of genus ≥ 2, and rational solutions of the curve shape of H_n. BLIN_3 reduces to log-special pieces ⊕ G1, the same residue as under the announced height statements. Untouched, with the reason (genus-one or log Calabi–Yau inertness, or gcd-inertness of tame surfaces in A³): the cores Γ and Δ, H_3, congruent numbers, sums of three cubes, the concurrence rows ≡ H10(Q), the thresholds r* ∈ [3, 6] and m*(H) ∈ [3, 99] (corrected 2026-12-08), and ν(Z) ≥ 4. The one-variable analytic rings are unaffected. Dividing line: under effective abc the open part of the programme is exactly G1 plus abc-inert surfaces. Conditional on effective abc over Q (other hypotheses named per row); informal, not independently audited. [Package](ManinDecidabilityMapUnderEffectiveAbc/)
<!-- decid-map-abc:end -->


<!-- three-term-abc:start -->
### ThreeTermPowerRelationsUnderAbc
What abc does to the cancellative length-three relation with base-and-exponent read-out. Explicit uniform bounds hold for all hyperbolic signatures: primitive solutions of A x^p + B y^q = C z^r with χ < 1 satisfy max|term| ≤ C(1/83)^83·|ABC|^84. In the two-terms-plus-constant case, every unbounded family is Pell-type. The decision problems follow a signature trichotomy. Hyperbolic signatures are decidable under effective abc. Euclidean ones reduce to the genus-one oracle with local conditions, the shape of the QS(4) core Γ, and are abc-inert. Spherical ones are decidable unconditionally. So abc moves the wall from "length three" to "length three and χ ≥ 1, or a common factor", and each of the four escape routes carries an infinite family. Unconditional comparison: in C[t], where abc holds, H10 is undecidable through the Pell channel X² − (t² − 1)Y² = 1 that abc leaves open. Extreme statement: under effective abc, every undecidable Diophantine family over Z needs abc-inert surfaces, and every exponent read-out it routes through primitive three-term power relations is Pell-type, spherical or Euclidean. Conditional on abc over Q (effective where decidability is claimed); informal, not independently audited. [Package](ThreeTermPowerRelationsUnderAbc/)
<!-- three-term-abc:end -->


<!-- mabc-index:start -->
### ManinProgrammeUnderABC
Index of twelve packages that assume abc as a hypothesis, each labelled with the form used (ineffective, effective, explicit, or uniform over number fields), and push the Manin programme's laws to their limit. Dividing lines: under effective abc every curve problem is decidable, so undecidability needs fibres of dimension ≥ 2 (ν(Z) ≥ 3, QS(4) ≡ Γ ⊕ Δ). abc decides exactly where −χ > 0. Hyperbolic three-term families drop to NP, or to P when lacunary (Brocard), but never below NP or into coNP. The closing-algebra Conjecture D needs an interpretation form. Perfect-cuboid faces become decidable. Proved barriers: soundness (no true abc form decides anything ≥ H10(Z)), method, field and function-field barriers. Open under abc: the genus-one oracle (Sha), log Calabi–Yau cores, Bombieri–Lang for surfaces, H10(Q), BLIN₂'s Pell branch, ranks and ERH. Conditional on the stated forms of abc; informal, not independently audited. [Package](ManinProgrammeUnderABC/)
<!-- mabc-index:end -->


<!-- thue-blin2-20261208:start -->
### CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses
Exact hypotheses for NP-membership of two-left-unknown integer bilinear systems (BLIN_2), branch by branch. Cubic Thue equations are in NP under an effective polynomial Hall bound for Mordell curves alone, which follows from effective abc over Q: the Hessian syzygy 4H³ = G² + 27DF² sends a solution to an integral point on Y² = X³ − 432Dm², and a resultant then bounds the solution. This replaces uniform abc over sextic fields. The Pell-in-residue-class branch is in NP unconditionally (Lagarias, after substituting a = a₀ + Qs, b = b₀ + Qt), correcting the claim that it is open and out of reach of abc. BLIN_2 is NP-complete under exactly one hypothesis, polynomial height bounds for Thue equations with the form in the input. That hypothesis follows from the announced plane-curve bound, but no standard form of abc is known to supply it. Conditional as labelled per result; informal, not independently audited. [Package](CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses/)
<!-- thue-blin2-20261208:end -->


<!-- pell-residue-certificates:start -->
### PellResidueClassesHaveShortCertificates
Unconditional: deciding whether an indefinite binary quadratic form takes a given value at a primitive point in a given residue class (Pell orbits in residue classes) is in NP. Witnesses may need exponentially many bits, but compact representations in Z[sqrt D] have polynomial size, and they can be reduced modulo any integer with integrality checked along the way. This closes the Pell branch of the two-left-unknown bilinear problem BLIN_2 with no hypothesis, which abc could not do. Its fragment with quadratic branches only is NP-complete. BLIN_2 is NP-complete conditional on uniform effective abc over sextic fields (cubic Thue branch) and the announced effective Mordell bound. Builds on Shanks, Lagarias, Buchmann-Thiel-Williams. Informal, not independently audited. [Package](PellResidueClassesHaveShortCertificates/)
<!-- pell-residue-certificates:end -->


<!-- ineffective-abc-squarefree-values:start -->
### IneffectiveABCDecidesSquarefreeValues
Conditional on abc in its ineffective form (through Granville's theorem). Whether a polynomial takes a squarefree value is decided in polynomial time for primitive squarefree polynomials, by a local criterion that only checks primes up to the degree. For all primitive polynomials the problem is polynomial-time equivalent to recognising squarefree integers, so it lies in NP and coNP. The reduction from squarefree recognition is unconditional, and in degree 3 or less everything is unconditional (Erdős, Hooley). This is a third way abc lowers complexity, besides height bounds and lacunarity: existence by density. It reaches coNP and needs no effectivity, while the search problem stays unbounded. Informal, not independently audited. [Package](IneffectiveABCDecidesSquarefreeValues/)
<!-- ineffective-abc-squarefree-values:end -->


<!-- radical-deficiency-powerful-triples:start -->
### RadicalDeficiencyAndPowerfulTriplesUnderABC
Refines the lacunarity law: under effective abc, w_n + A = y^m has polynomially bounded witnesses for every m with rho + 1/m < 1, where rad(w_n) is at most C w_n^rho (P for lacunary sequences such as n!). abc is provably silent on radical-saturated sequences such as the primorial and lcm(1..n). Yet p# + A = y^2 is decided unconditionally by residues, and in P under GRH. Under effective abc, three powerful numbers in arithmetic progression (k = 1 is Erdős-Mollin-Walsh) is in NP with n at most K k^(6+o(1)). Under Baker's explicit abc, three consecutive powerful numbers have n < exp(1.4e9). Fermat-Catalan with coefficients is in NP. Each result names its hypothesis. Informal, not independently audited. [Package](RadicalDeficiencyAndPowerfulTriplesUnderABC/)
<!-- radical-deficiency-powerful-triples:end -->


<!-- inf-inert-hypersurfaces:start -->
### InfMultiplicityInertnessOfAffineHypersurfaces
Answers the inf-multiplicity question left open by AbcCoreLawForDiophantineDecision. Theorem: if X̄ is smooth projective with H¹(X̄, O) = 0 and D is a smooth irreducible ample divisor, then every morphism from X = X̄ ∖ D to a curve with hyperbolic inf-orbifold base comes from a base-point-free fibration X̄ → P¹. The proof: dg generates a line subsheaf of log 1-forms that would be big, contradicting Bogomolov–Sommese vanishing. Consequences (unconditional): every smooth surface in A³ transversal at infinity of degree ≤ 4, every one with Picard number 1 (so the very general one of each degree), and every smooth hypersurface transversal at infinity in A^N, N ≥ 4, is abc-inert for inf-multiplicities. For degree ≥ 5 surfaces there is a dichotomy: inert, or the closure is fibred over P¹ with hyperbolic inf-base, in which case integral points are decidable under effective abc. Unconditional except the abc corollary; informal, not independently audited. [Package](InfMultiplicityInertnessOfAffineHypersurfaces/)
<!-- inf-inert-hypersurfaces:end -->


<!-- mfall-lattice-20261208:start -->
### HypothesisLatticeOfTheManinProgramme
Which combinations of hypotheses settle which open rows of the Manin programme, and whether the law packages and the abc packages are consistent with each other. The hypotheses are abc (ineffective, effective, explicit, uniform over number fields), BSD, Sha finiteness, GRH, Bombieri–Lang, Lang–Vojta and the level-two conjecture. Proved here: rational points on genus-one curves are Turing-equivalent to Mordell–Weil ranks, which reconciles two earlier equivalences. Either finiteness of Sha[p^∞] for some p, or the rank part of BSD alone, decides the whole genus-one layer, and with effective abc all curves over Q. The level-two conjecture forces BLIN_3 undecidable and ν(Z) ≤ 3, and with effective abc ν(Z) = 3 and d(Z) = 2, so it is an arithmetic conjecture refuted by any decidability proof for three-unknown equations. Even all hypotheses together leave the log Calabi–Yau rows and every lower-bound question untouched. The 22-row consistency table finds no abc result contradicting a law; three abc-series statements and one earlier statement are corrected. Conditional as labelled; informal, not independently audited. [Package](HypothesisLatticeOfTheManinProgramme/)
<!-- mfall-lattice-20261208:end -->


<!-- mfall-ledger-20261208:start -->
### ManinLawsAndAbcCorrectionsLedger
Corrections ledger for the 2026-12-08 law and abc packages of the Manin programme, with dated correction notes added to the affected packages. Propagated: the literal atom-dichotomy Conjecture D is refuted in its Z-form under Bombieri–Lang for the Büchi surface (replaced by the interpretation form D*), and tensor products give the Diophantine-lattice join exactly. "Every bounding device gives NP" was a summary pattern, never a theorem. No package uses discriminant-free uniform abc. New: d(Z) ≤ 8 was derived from a theorem over N, and the justified bound is 1 ≤ d(Z) ≤ 10 (2 ≤ d(Z) ≤ 10 under effective abc). The product-system threshold m*(H) ≤ 107 is stale; the bound is 99. The Pell branch of BLIN_2 is in NP unconditionally, contrary to its listing as open under abc. "7 of 8 branches under abc" silently used an announced bound. Hypotheses as in the corrected originals; informal, not independently audited. [Package](ManinLawsAndAbcCorrectionsLedger/)
<!-- mfall-ledger-20261208:end -->


<!-- lambda-ring-points-ladder:start -->
### LambdaRingPointsComplexityLadder
Borger's F₁ (Λ-rings) against Diophantine problems. Frobenius-fixed elements of a toric Λ-ring Z[M] are exactly ±M ∪ 0, so the F₁-model is definable from the Adams operations. F₁-points with values in Z: P for relations with at most two terms (Horn), NP-complete once a three-term relation is allowed, Σ⁰₁-complete for free λ-generators. Witt vectors of a Λ-ring have the same H10 as the ring; p-typical W(k) is decidable for decidable perfect k. Buium's p-derivation on Z is the Fermat-quotient polynomial, so it adds no definability; its integrality detects primes only up to Carmichael numbers. Informal, not independently audited. [Package](LambdaRingPointsComplexityLadder/)
<!-- lambda-ring-points-ladder:end -->


<!-- circle-method-window:start -->
### CircleMethodWindowForInertHypersurfaces
Inert is not hard. Birch's circle-method theorem, written as a decision procedure: an integral polynomial of degree d with nonsingular leading form in n > (d − 1)2^d unknowns has an integral zero iff it has an integral singular zero (finitely many, computable) or nonsingular real and p-adic zeros everywhere; this is decidable. All smooth hypersurfaces transversal at infinity in that range are abc-inert, yet decidable. What remains is a finite window 3 ≤ n ≤ (d − 1)2^d per degree d ≥ 3 (n ≤ 16 for cubics, ≤ 24 for quartics), which contains sums of three cubes and the tame surfaces; the least undecidable degree is 3 or 4 (Siegel, Skolem). Also a correction: the bound d(Z) ≤ 8 on the least fibre dimension of an undecidable family over Z rests on a theorem over N; over Z the citable bound is d(Z) ≤ 10 (eleven integer unknowns). Unconditional except where effective abc is named; informal, not independently audited. [Package](CircleMethodWindowForInertHypersurfaces/)
<!-- circle-method-window:end -->


<!-- f1m-adams:start -->
**AdamsFrobeniusDescentAndTheArchimedeanGap.** Where the Frobenius mechanism of the function-field undecidability proofs (Pheidas, Videla, Shlapentokh, Eisenträger) dies over number fields. In a number field no subring has a ring endomorphism that is an exact m-th power on an element of positive height. The Adams Frobenius q -> q^m of Borger's F₁-model Z[q^{±1}] descends along q -> a (a algebraic) iff a is a root of unity of order prime to m, where it is the Artin symbol with finite orbits; so it reaches algebraic numbers only inside Q^ab, and is trivial on the copy of Spec Z at q = 1. On the q-line the full mechanism (additive Frobenius, Artin–Schreier telescoping, integer pole law) exists. In characteristic 0 no nonzero additive group obeys an integer pole law at an archimedean place; characteristic one has no Artin–Schreier operator; Viro's tropical hyperfield escapes both. The gap an absolute-shtuka structure must fill, stated as five requirements. Unconditional; informal, not independently audited. [Package](AdamsFrobeniusDescentAndTheArchimedeanGap/)
<!-- f1m-adams:end -->


<!-- hyperfield-diophantine-problems:start -->
### HyperfieldDiophantineProblems
Polynomial systems over hyperfields (Krasner, sign, tropical, phase, triangle, quadratic classes of Q). Every hyperfield has NP-hard H10, already with coefficients 0, ±1 and four terms per equation (Schaefer). Every finite hyperfield is NP-complete. Quotient lemma: zeros over F/G are G-twisted zeros over F, one twist per term. Tropical NP-complete, phase and triangle decidable, sign NP-complete against ∃R for the reals, Krasner and sign quotients of Q NP-complete against undecidable H10(Q). Over Q/Q^{×2}, torus points of systems with equations of length ≤ 2 or ≥ 5 are NP-complete; lengths 3 and 4 remain open. Informal, not independently audited. [Package](HyperfieldDiophantineProblems/)
<!-- hyperfield-diophantine-problems:end -->


<!-- genus-one-turing-ladder-20261208:start -->
### GenusOneLayerTuringEquivalencesAndHypothesisLadder
The genus-one layer, which is the residue that effective abc leaves in every curve problem of the Manin programme, is one problem. Deciding whether a genus-one curve over Q has a rational point is Turing-equivalent to computing ranks of elliptic curves and to computing Mordell–Weil generators. It is also equivalent to the same question with congruence conditions, to each fixed-degree version (binary quartics, ternary cubic forms, pairs of quaternary quadratic forms) and to homogeneous quadratic systems in four unknowns. None of this needs finiteness of Sha. Ladder: finiteness of some Sha[p^∞] for each curve, or weak BSD, makes the layer decidable. The parity conjecture adds nothing beyond earlier stopping, and no form of abc changes the degree. Unconditionally the layer is decided over Jacobians of analytic rank ≤ 1, which by quoted results is a majority of curves. Contrapositive: if the layer were Σ⁰₁-complete, weak BSD would fail and some curve would have infinite p-primary Sha at every p. The package corrects an earlier claim that closing the QS(4) genus-one core is equivalent to Sha finiteness. Unconditional except the hypothesis ladder, where each hypothesis is named; informal, not independently audited. [Package](GenusOneLayerTuringEquivalencesAndHypothesisLadder/)
<!-- genus-one-turing-ladder-20261208:end -->


<!-- f1-boolean-laurent:start -->
### BooleanLaurentSemiringIsUndecidable
The Boolean Laurent semiring 𝔹[t, t⁻¹] (finite subsets of Z under union and Minkowski sum, the base change of the F₁-torus to 𝔹) has a Σ⁰₁-complete positive-existential theory with constants {0}, {1}. A non-singleton "window" set [0, A] + MZ forbids overflow along a chain with step y + M, so base-M digits read off products. Extends to every 𝔹[G] with G non-torsion, and by retraction to K[G] for every idempotent zero-sum-free entire K (formal tropical Laurent polynomials). Scalar Manin systems over 𝔹[Z] are Σ⁰₁-complete. Settles the rank-1 case left open in BooleanGroupSemiringsAndTheIdempotenceWall; selective quotients (T_Z) stay NP. Informal, not independently audited. [Package](BooleanLaurentSemiringIsUndecidable/)
<!-- f1-boolean-laurent:end -->


<!-- counting-manin-q1:start -->
### CountingManinSystemsAtQEqualsOne
What the q -> 1 (field with one element) limit does to counting Manin bilinear systems. The Tits count P(1) is a rank-0 truncation: identically 0 on every Manin system with a nonzero right side (free G_m action), trivial on toric monoid schemes, #P-complete once idempotent monoid relations appear. Stanley-Reisner monoid schemes: Tits count 1 while every fixed-q count, Deitmar's naive F_1 count (= the q = 2 count) and every integer box count are #P-complete. The reduced count #V(F_q)/(q-1) keeps the hardness: for B = uv an explicit system has (q-1)#SAT points over every F_q and 2#SAT integer solutions. F_1-shadows of k-term Manin systems are finite CSPs with a P/NP-c and FP/#P-c dichotomy depending on B, unlike Manin's uniform integer theorem; the k = 1 shadow is NP-hard exactly where the pairing threshold is 1 in all known cases (prediction: dot products on Z^3, Z^4 need one pairing). Informal, not independently audited; unconditional. [Package](CountingManinSystemsAtQEqualsOne/)
<!-- counting-manin-q1:end -->


<!-- coregularity-logcy-cores:start -->
### CoregularityOfLogCalabiYauDiophantineCores
The log Calabi–Yau surfaces that no form of abc can touch, sorted by the curve at infinity: a cycle of rational curves (coregularity 0) or a smooth genus-one curve (coregularity 1). Theorem (unconditional): for the whole family x² + y² + z² + xyz = ax + by + cz + d, Vieta descent moves every integral point to one with a coordinate of size ≤ 3 + 2√max(1, abs(a), abs(b), abs(c), abs(d)), so integral-point existence is decidable uniformly by finitely many binary quadratic problems. These surfaces are inert and often have dense integral points, yet are decidable. Sums of three cubes is the coregularity-one core with constant boundary (the CM Fermat cubic, rank 0), so it carries no genus-one residue. It reduces to quadratic systems in five unknowns, and is decidable under Heath-Brown's conjecture (prior art). Conjecture: coregularity 0 is always decidable, so the hard log Calabi–Yau cores are exactly the coregularity-one ones. Includes a conditional extreme statement for three unknowns (effective abc, effective log Lang–Vojta, the conjecture). Hypotheses named per result; informal, not independently audited. [Package](CoregularityOfLogCalabiYauDiophantineCores/)
<!-- coregularity-logcy-cores:end -->


<!-- frobenius-logically-inert:start -->
### FrobeniusStructuresAreLogicallyInert
No Frobenius structure examined carries Diophantine undecidability. In characteristic p it is a polynomial. In characteristic one (Connes–Consani) rational Frobenii are semiring-definable, and the arithmetic site with each Frobenius as a separate unary map is decidable. Globally, Z has only the identity lift and Buium's δ is polynomial. Locally, (W(F̄_p), δ) is decidable (via Bélair–Macintyre–Scanlon). Making the Frobenius index a variable reproduces the index ring's multiplication: Σ⁰₁-complete over N, undecidable over Q, decidable over R. Conditional corollary: an absolute-shtuka structure with Diophantine-definable Frobenius adds no Diophantine content, so any effect must be archimedean. Informal, not independently audited. [Package](FrobeniusStructuresAreLogicallyInert/)
<!-- frobenius-logically-inert:end -->


<!-- f1-rank3-completion:start -->
### RankThreeIntegerFactorizationCompletion
One pairing per equation suffices for the dot product on Z³: systems u_i·v_j = c with u_i, v_j ∈ Z³ are Σ⁰₁-complete, so τ(B_n) = 1 for all n ≥ 3 (was n ≥ 5). Matrix form: deciding whether a partial integer matrix has a completion LᵀR with L, R integer of inner dimension 3 is undecidable; inner dimension 1 is in NP; 2 is open. Three coordinate roles (left-affine, data, right-affine) carry every gadget. Over any commutative ring the problem is at least as hard as H10 of the ring (Q: undecidable by Bhargava–Burungale). Scalar forms: rank 1 gives τ = 2, rank ≥ 3 with equal leading invariant factors gives τ = 1. Informal, not independently audited. [Package](RankThreeIntegerFactorizationCompletion/)
<!-- f1-rank3-completion:end -->


<!-- f1m-transport:start -->
**FunctionFieldUndecidabilityTransportDictionary.** The dictionary F_q(t) ↔ Q that an F₁-curve structure on Spec Z would supply, tool by tool, for the function-field proofs that Hilbert's tenth problem is undecidable (Denef, Pheidas, Videla, Shlapentokh, Eisenträger). Valuation, constant, local-global, Weil-type and elliptic-curve tools exist over number fields unconditionally; Frobenius, Artin–Schreier, Cartier and integer order at infinity exist over none. One-relation reduction: H10(K) is undecidable as soon as v_p(y) = m^s v_p(x) is existentially definable in K. H10(Q) is not conditional on an absolute-shtuka structure: it is a theorem (arXiv 2612.08971 + MRDP). A table of which conclusions about H10(O_K), H10(K) and Q^ab follow from which named properties (AS-F, AS-P, AS-∞, AS-D, AS-W, AS-KS, AS-Def). Q^ab sits in the F̄_q(t) column (both have Br = 0, and the Adams Frobenius acts on Q^ab only as Galois). Dictionary and reductions unconditional; AS-labelled rows conditional on the named properties, abc_K rows on announced abc over number fields; informal, not independently audited. [Package](FunctionFieldUndecidabilityTransportDictionary/)
<!-- f1m-transport:end -->


<!-- f1-common-basis-audit:start -->
### FieldWithOneElementCommonBasisAudit
Is F_1-geometry the common basis of the December 2026 announced results and the Manin results? A 27-row table (result -> minimal F_1 ingredient -> named hypothesis -> status) with seven unconditional propositions. F_1 is a genuine basis for the feasible side: bounded NP-hardness, #P counts and the binomial, tropical and idempotent fragments are F_1-point problems times a torus factor or transferred along {0,1} in R. It is not a basis for undecidability: Deitmar F_1-schemes have decidable integer points, length-3 blueprints already contain all rings, and characteristic one is undecidable only via a group element of infinite order (B[Z] already is). For the announced analytic results (sharp arithmetic Arakelov inequality, abc via Kodaira-Spencer, ERH via Stepanov), every F_1 ingredient identified so far is equivalent to the conclusion, Lambda-structures cannot carry the field-uniform rows, and Adams-only structures cannot give Stepanov multiplicity. AS-conditional chains: effective Kodaira-Spencer interface => effective abc => Mordell curves in NP and the 1-dimensional H10 layer decidable away from genus one. Informal, not independently audited. [Package](FieldWithOneElementCommonBasisAudit/)
<!-- f1-common-basis-audit:end -->


<!-- euclidean-cm-genus-one-20261208:start -->
### EuclideanSignaturesAndTheCMGenusOneLayer
Under abc the primitive solutions of Ax^p + By^q = Cz^r are decidable in every hyperbolic signature. The Euclidean signatures (2,3,6), (2,4,4), (3,3,3) are what remains, and they live on the two CM j-invariants 0 and 1728, not on the whole genus-one layer. Signature (2,4,4) is Turing-equivalent to computing ranks of the curves y² = x³ + Dx, by a truth-table 2-isogeny descent. All Euclidean signatures reduce to ranks of CM curves. For j = 0 only one half of the 3-isogeny descent is Euclidean, so the converse is open, and the earlier summary "Euclidean ≡ genus-one oracle" is not established. Congruent numbers, sums of two rational cubes and Mordell curves are exactly positivity-of-rank questions inside this layer. Unconditionally decided are all instances whose Jacobian has analytic rank ≤ 1, and by quoted results 100% of squarefree n ≡ 1, 2, 3 mod 8 (non-congruent), positive proportions of both kinds for sums of two cubes, and a positive proportion of Mordell curves. Weak BSD or finite Sha closes the layer, with Tunnell as the special case. Abc plays no role, since the signatures are slack zero. Unconditional except where weak BSD or Sha finiteness is named; informal, not independently audited. [Package](EuclideanSignaturesAndTheCMGenusOneLayer/)
<!-- euclidean-cm-genus-one-20261208:end -->


<!-- f1m-surface:start -->
**ArithmeticSurfaceOverF1AndManinSections.** What the Manin-hierarchy results say about Diophantine geometry on Spec Z ×_{F₁} Spec Z, with rational points read as sections. In the available models the surface collapses (Borger, Durov) or has infinite rank (monoid model); only the q-line is a genuine surface. Sections of F₁-defined (binomial) families are NP-complete over Z, and one relation of blueprint length 3 gives all of H10: undecidability starts at the first non-isotrivial relation. The two-keys law reads as "a non-F₁ cancellative relation acting on an F₁-torus of rank ≥ 2". Conditional: a Kodaira–Spencer property of an absolute-shtuka structure gives effective abc over number fields, hence Z existentially definable in every multiquadratic field and the effective-abc Manin map; a trace-formula plus Cartier property gives ERH and Nullstellensatz in AM; no such property changes a row already proved undecidable, and the genus-one layer needs a Tate-type input. §§1–3 unconditional; §4 conditional on the named properties (and Mazur–Rubin where stated); informal, not independently audited. [Package](ArithmeticSurfaceOverF1AndManinSections/)
<!-- f1m-surface:end -->


<!-- f1-blueprint-length:start -->
### BlueprintRelationLengthAndTheManinHierarchy
Which Diophantine problems are defined over F₁? In blueprint language, relations of length ≤ 2 are exactly the F₁-defined level and are decidable for finitely generated data (sign blueprints have confluent cancellation, so every system is a disjunction of binomial ones). Length 3 is necessary for undecidability but not sufficient: the ideal semiring Id(Z) = (N, gcd, ·) shares its multiplicative monoid with (N, +, ·) yet is NP-complete. Length-3 types: cancellative and free idempotent (non-torsion) ignite, selective and locally selective stay NP; selectivity, not idempotence, protects. The Boolean shadow of the naive F₁-model of Spec Z[1/N] is undecidable; a conditional form lists the properties an announced F₁-structure would need. No-go: no finite-type length-≤2 F₁-model, and no invariant of the divisor monoid of Spec Z, can carry H10(Z). Informal, not independently audited. [Package](BlueprintRelationLengthAndTheManinHierarchy/)
<!-- f1-blueprint-length:end -->


<!-- cuboid-face-twist-pairs-20261208:start -->
### PerfectCuboidFaceQuotientsTwistPairsAndTorsion
The five elliptic quotients of the genus-5 perfect-cuboid face curve are two −1 twist pairs and one extra curve. The pairs are the Euler-brick curve EB(a,b): y² = x(x+a²)(x+b²) with its twist, and EB(b,d) with its twist EB(a,d). The extra curve F(a⁴,b⁴): y² = x(x+a⁴)(x+b⁴) is exactly the universal family of elliptic curves over Q with torsion Z/2 × Z/8. Unconditionally, the twist of EB(a,b) always has positive rank, because a trivial cuboid point maps to a point of infinite order. So the analytic-rank-zero criterion can use at most four quotients (correcting a five-quotient heuristic), and every Pythagorean face extends to infinitely many Euler bricks over Q(i). A face extends to an Euler brick iff rank EB(a,b) ≥ 1, and a perfect cuboid on the face forces positive rank on EB(a,b), EB(a,d) and EB(b,d). The package gives explicit root-number formulas for the semistable quotients and a decision table per hypothesis: unconditional, parity, weak BSD or finite Sha, effective abc, Bombieri–Lang. On cuboid faces abc is stronger than Sha finiteness; on Euler-brick faces it is the reverse. Unconditional except the labelled ladder and the heuristic density section; informal, not independently audited. [Package](PerfectCuboidFaceQuotientsTwistPairsAndTorsion/)
<!-- cuboid-face-twist-pairs-20261208:end -->


<!-- f1-manin-index:start -->
### FieldWithOneElementAndTheManinHierarchy
Index of twelve packages that test whether geometry over the field with one element is the common basis of the December 2026 announced results (absolute shtukas, ERH) and of the Manin hierarchy. Over F_1 proper (monoid schemes, sign blueprints, Lambda-ring points with short relations, hyperfields, selective characteristic-one semirings, Frobenius structures) everything is decidable, at most NP. Undecidability enters via a cancellative length-3 relation, a non-selective idempotent semiring with an element of infinite order (the Boolean Laurent semiring B[t,1/t] is Sigma_1-complete), free lambda-generators, or a variable Frobenius index. tau(B_3) = 1. The q -> 1 count is a rank-0 truncation blind to #P-hardness. On Spec Z, Adams Frobenius descent and an archimedean pole-law theorem locate the missing archimedean component; H10(Q) needs no AS hypothesis. Every F_1 ingredient for the announced analytic results is equivalent to its conclusion. AS-conditional chains are named property by property. Informal, not independently audited. [Package](FieldWithOneElementAndTheManinHierarchy/)
<!-- f1-manin-index:end -->


<!-- mfall-index-20261208:start -->
### ManinAbcFalloutIndex
Index of twelve packages and three correction commits that work out the fallout of the Manin laws and the abc packages. Unconditional: the genus-one layer is one Turing degree, with rational points on genus-one curves, homogeneous QS(4) and Mordell–Weil ranks all equivalent and no Sha input. Pell orbits in residue classes have polynomial certificates, which closes the Pell branch of BLIN_2. Smooth tame hypersurfaces in A^N (N ≥ 4) are abc-inert in the strongest sense, while Birch-range and Markoff-type cores are inert yet decidable. Conditional: effective abc plus finite Sha[p^∞] (or the BSD rank part) decides every curve-type problem. Ineffective abc puts squarefree values in NP ∩ coNP. Cubic Thue equations are in NP from a Hall bound. The level-two conjecture with effective abc gives ν(Z) = 3. Corrections: d(Z) ≤ 10 (not 8); m*(H) ≤ 99; Conjecture D replaced by D*; tensor = join; Γ-core equivalence; Euclidean only ≤ G1; cuboid heuristic 1/16. Hypotheses named per row; informal, not independently audited. [Package](ManinAbcFalloutIndex/)
<!-- mfall-index-20261208:end -->


<!-- dml-unipotent-manin-crossover:start -->
### DynamicalMordellLangUnipotentManinCrossover
Crosses the dynamical Mordell–Lang decidability/undecidability frontier (`hexagon:2612.00876`) and the transvection/bireflection stratification (`arXiv:2612.12845`) with the Manin bilinear and Diophantine hierarchy. Unconditionally: proves an exact $k$-for-$k$ many-one equivalence $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S) \equiv_m \mathrm{H10}_k(S)$ via the binomial-basis shift representation on $\mathrm{UT}_M(\mathbb{Z})$, transferring functorially to $\mathbb{G}_a^M$, $\mathbb{G}_m^M$, and $E^M$ with fixed codimension-$1$ subgroup target (giving $\Sigma^0_1$-completeness at $k=9$ over $\mathbb{N}$ and $k=11$ over $\mathbb{Z}$); proves an exact rank $1 \mid 2$ wall separating commuting transvections (affine-linear, decidable for all $k$) from commuting unipotent bireflections (joint nilpotency index $3$, $\Sigma^0_1$-complete); translates joint-index-$3$ commuting unipotents bidirectionally into $\mathrm{BLIN}_r$ and fixed projective ambient varieties with logarithmic slice length $O(D\log(2+\|\mathbf{n}\|_\infty))$; and proves $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2;\mathbb{Z}) \equiv_m \mathrm{H10}_2(\mathbb{Z}) \le_m \mathrm{BLIN}_3$. Conditionally on `hexagon:2612.00876`: derives decidability of $\mathrm{H10}_2(\mathbb{Z})$ (removing the plane-curve obstruction to $\mathrm{BLIN}_3$) and frames the Jordan–Chevalley decidability dichotomy (semisimple vs. unipotent) and split-polynomial/abelian DML against the Two-Keys Law. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00876`. [Package](DynamicalMordellLangUnipotentManinCrossover/)
<!-- dml-unipotent-manin-crossover:end -->


<!-- effective-pell-sunit-blueprint-manin-20261208:start -->
### EffectivePellSUnitAndBlueprintManinCrossover
Crosses effective $S$-unit enumeration and fixed-support generalized Fermat bounds (`hexagon:2612.00881`) and effective uniform Manin–Mumford and Abel's (1826) polynomial Pell problem (`hexagon:2612.00889`) with the $\mathbb{F}_1$ blueprint relation-length dichotomy and the Pell branch of $\mathrm{BLIN}_2$. Unconditional: every polynomial predicate on a finite-rank $S$-unit group $\mathcal{O}_{K,S}^\times$ collapses to a finite union of binomial cosets; removing either finite rank ($K^\times$) or non-closure of addition ($\mathcal{O}_{K,S}$) ignites $\Sigma^0_1$-completeness via a single 3-term relation $x+y=z$ (using a 6-atom $t$-shift encoding and `arXiv:2611.16130` / `arXiv:2612.08971`); fixed-$D$ polynomial Pell and $\mathrm{PELLRES}_{K[t]}$ are decidable over every number field $K$ via Artinian decomposition, Kronecker's theorem, characteristic-$0$ logarithms, and Néron–Tate heights. Conditional on `hexagon:2612.00881`: full first-order decidability of $(\mathcal{O}_{K,S}^\times; \cdot, 1, \{c\}, \{Z_P\})$ and variable-exponent hyperbolic generalized Fermat decidability. Conditional on `hexagon:2612.00889`: effective 1-parameter family Abel's Pell and parametric $\mathrm{PELLRES}_{K[t]}$, plus existential subvariety-torsion decidability on $A(\bar{K})_{\mathrm{tors}}$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00889` or `hexagon:2612.00881`. [Package](EffectivePellSUnitAndBlueprintManinCrossover/)
<!-- effective-pell-sunit-blueprint-manin-20261208:end -->


<!-- rank2-sha-bl-fourcube:start -->
### RankTwoShaBombieriLangAndFourCubeInertCrossover
Crosses tame theta elements for rank-two CM curves (hexagon:2612.00903), Serre uniformity under weak Bombieri-Lang (arXiv:2612.13015, Turcas), and the exact free-parameter threshold for the four-cube equation (hexagon:2612.00896) with the genus-one layer G1 and abc-inert cores of the Manin programme. Unconditionally, all five elliptic quotients of every perfect-cuboid face curve are non-CM (disjoint from the CM stratum of G1), and every affine cone over a smooth projective hypersurface of degree <= 4 in P^3 (in particular the Q-rational four-cube cone V_0) or any degree in P^{N-1} (N >= 5) is inf-inert. Conditional on hexagon:2612.00903, rank-two class-number-one CM curves with C_{E,p} != 0 at one admissible prime p >= 5 collapse G1, G1^loc, Gamma, and PRIM_Eucl to level-1 p-descent (with all torsors of E_{34} decided). Conditional on weak Bombieri-Lang via arXiv:2612.13015, uniform Sah's-lemma descent injectivity and big image hold for all non-CM curves over bounded-degree number fields (including all perfect-cuboid face quotients) for p > max(P(d), 2), without collapsing the Turing degree of G1. Conditional on hexagon:2612.00896, V_0 exhibits +8 parametric-dimension inflation (11 vs 3), uniform integer-valued polynomial parametrization of the coregularity-one three-cubes family x^3+y^3+z^3=k requires at least 10 free integer parameters (even for k=-w^3), and polynomial elimination of V_0 cannot compress 4-unknown systems below 11 unknowns. Informal written proof, not independently audited; unconditional except where marked conditional on hexagon:2612.00903, hexagon:2612.00896, or weak Bombieri-Lang. [Package](RankTwoShaBombieriLangAndFourCubeInertCrossover/)
<!-- rank2-sha-bl-fourcube:end -->


<!-- existential-rank-isolated-points-manin:start -->
- **[ExistentialRankAndIsolatedPointsManinCrossover](ExistentialRankAndIsolatedPointsManinCrossover/)** — Unconditional uniform-dimension projective-hypersurface compression ($N_{\mathrm{proj}} = 8(\operatorname{rk}^{\exists}(\mathbb{Q})+1)$) and existential-degree collapse over $\mathbb{Q}$ from Fehm–Hu (`arXiv:2612.13457`), plus conditional (on `hexagon:2612.00905`) finite existential rank for all DPRM/totally real number fields, bounded-degree curve decidability with unconditional $\mathrm{G1}$ re-entry at degree $2$ on genus-$3$ curves, an $abc$-free fiber-dimension $\ge 2$ wall, and a bounded-degree Brody-hyperbolic special-core obstruction.
<!-- existential-rank-isolated-points-manin:end -->


<!-- kronecker-weber-ff-abelian-surface-manin-20261209:start -->
### KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover
Crosses the multivariable function-field Kronecker–Weber shadow/transfer theorem (`arXiv:2612.12482`, Nguyen), the $303$-equation universal family of $(3,3)$-polarized abelian surfaces in Heisenberg normal form (`arXiv:2612.13041`, Hollering–Lotter–Pavlov–Sturmfels), and uniform polylogarithmic/Wronskian singularity bounds for curves in abelian varieties (`arXiv:2612.13526`, Dolce–Zucconi) with the Manin Diophantine and field-laws hierarchy. Proves five theorems: (1) over any pseudofinite field $K$ (char $0$ or $p$), $\overline{K} \subseteq F^{\mathrm{ab}}$ collapses parameter-free $\mathrm{H10}(F^{\mathrm{ab}})$ and Manin projective-scheme solvability to decidability (collapsing the full Turing spectrum of $\mathrm{H10}(K(t_1,\dots,t_d))$ in char $0$ to $\mathbf{0}$), shuts off valuation-ignition and residue-core reductions, and separates $F^{\mathrm{ab}}$ from $\mathbb{Q}^{\mathrm{ab}}$ (`arXiv:2611.19103`); (2) componentwise shadow transfer via `arXiv:2612.12482` for bounded-degree solutions over finite abelian $L/F$ and exact iff transfer for zero-dimensional schemes $\mathrm{Root}_F(F^{\mathrm{ab}})$, pinning positive-dimensional transfer to $F^{\mathrm{ab}} \preceq_{\exists} \prod_s F_s^{\mathrm{ab}}/\mathcal{U}$; (3) uniform $303$-equation degree-$18$ projective witnesses in $\mathbb{P}^8$ for principally polarized abelian surfaces and genus-$2$ Jacobians, $O(r\log(2+B))$-step Mordell–Weil closing witnesses, and Two-Keys $\Sigma^0_1$-completeness channels via $A^M \subset (\mathbb{P}^8)^M$ or varying Heisenberg moduli (`arXiv:2611.16130`); (4) $O(\log\log N)$-bit torsion-order certificates for bounded-genus curves over number fields and a stretched-exponential degree lower bound $N \ge r^{-1}\exp(c_g |S|^{1/\kappa(g)})$ for infinite-order translation return sets on genus-$\ge 2$ curves in any polarized complex abelian variety of any dimension; (5) uniting `arXiv:2612.13041` and `arXiv:2612.13526`, an explicit Wronskian ceiling $M(C) \le 27 \cdot 2^{1/3} d_H^{2/3}(g-1)^{1/3}$ ($27 \cdot 18^{1/3} d_H^{4/3}$ genus-free) and uniform singularity-dispersion lower bound $\#\mathrm{Sing}(C) \gg_g d_H^2/(1+\log d_H)^{c(g)}$ for irreducible degree-$d_H$ hypersurface sections on $(3,3)$-polarized abelian surfaces, plus a function-field GCD/Vojta obstruction on simple abelian surfaces. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover/)
<!-- kronecker-weber-ff-abelian-surface-manin-20261209:end -->


<!-- four-term-sidon-sum-product-manin:start -->
### FourTermSidonSumProductAndSparseManinCrossover
Crosses eventual-Sidon rigidity for four-term equal-power equations (`hexagon:2612.00882`) and bounded-degree sum-product expansion plus the square-sum translate bound (`hexagon:2612.00884`) with the sparse Diophantine hierarchy, the Two-Keys Law, and finite-box quadratic-sum complexity of the Manin programme. Unconditionally: characterizes the exact exponent phase transition of $S_r: x^r+y^r=z^r+w^r$ ($r=1$ hyperplane, $r=2$ Fano quadric, $r=3$ $\mathbb{Q}$-rational del Pezzo cubic via skew Galois-conjugate lines over $\mathbb{Q}(\omega)$ with Zariski-dense positive solutions, $r=4$ K3 quartic, $r \ge 5$ general type); proves $\Sigma^0_1$-completeness of $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$ via $P_4^{(2)}(x, 2u, x+1, 1) \iff 4u^2 = 2x+2$; proves a quantitative Two-Keys separation between single-key 3-term read-outs ($|f(A^3)| = 3|A|-2$) and coupled affine-bilinear read-outs $\Phi_+(x,y,z) = x+yz$, $\Phi_\times(x,y,z) = x(y+z)$ ($|A+AA|, |A(A+A)| \gg |A|^{3/2}$ over every number field); and proves the exact $m = 3 \mid 4$ phase transition for quadratic-sum translate systems $b + a_i = x_i^2$ from genus $1$ (unbounded integer solutions, inside `G1`) to a smooth genus-$5$ complete intersection of three quadrics in $\mathbb{P}^4$. Conditionally on `hexagon:2612.00882`: the full first-order theory $\mathrm{Th}(\mathbb{Z}_{>0}; +, 1, <, \{\equiv_m\}, P_4^{(\ge k_0)})$ with quantified exponent $r \ge k_0$ collapses effectively to Presburger arithmetic and is decidable, and 4-set power-sum collision detection reduces to set intersection in time $O(\sum_i |A_i|\log|A_i|)$ independent of $r$. Conditionally on `hexagon:2612.00884`: every affine-bilinear read-out $\alpha x + \beta yz + \gamma$ and $\alpha x(y+z) + \gamma$ over $[F : \mathbb{Q}] \le d$ has image size $> |A|^{2-\varepsilon}$ and asymptotically optimal average fiber size $< |A|^{1+\varepsilon}$ (anti-compression $|T| > |A|^{2-\varepsilon}$), and single-clause quadratic-sum finite-box solutions obey $\#\{(a,b,z) \in A \times B \times \mathbb{Z}_{\ge 0} : a+b=z^2\} \le (k-1)^{1/4}\min(|A||B|^{3/4}+3|B|, |B||A|^{3/4}+3|A|)$ with height-independent bound $(k-1)\binom{|A|}{m}$ for $m \ge 4$ shifts over all $b \in \mathbb{Z}$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00882` or `hexagon:2612.00884`. [Package](FourTermSidonSumProductAndSparseManinCrossover/)
<!-- four-term-sidon-sum-product-manin:end -->


<!-- polar-cylinders-griffiths-manin-r-equiv:start -->
### PolarCylindersGriffithsGroupAndManinREquivalenceCrossover
Crosses polar cylinders on smooth degree-$2$ del Pezzo surfaces (`arXiv:2612.13538`), rationally connected Mori fibre spaces with non-trivial mod-$2$ codimension-$3$ Griffiths group (`arXiv:2612.13540`), and the non-toric-degenerating determinantal Fano fourfold (`hexagon:2612.00892`) with the Manin $R$-equivalence and $\mathbb{F}_1$/$\mathrm{BLIN}$ hierarchy. Unconditionally: proves arithmetic descent of the $\lambda > 3$ polar $\mathbb{A}^2$-cylinder over any characteristic-$0$ field admitting a $k$-rational $(-1)$-section via explicit $k$-affine modification of $\mathbb{F}_1$; proves dimensional reduction $X(k)/R \xrightarrow{\sim} \bar{Z}(k)/R$ under $k$-cylinders and pins down dimension $2$ as the exact threshold where $k$-cylindricity forces $R$-triviality on geometrically rational varieties (with a sharp 2×2 separation against geometric polar cylinders and Brauer–Manin obstructions on degree-$2$ del Pezzo surfaces); proves that $\mathrm{Griff}^3(X_5)/2 \neq 0$ (`arXiv:2612.13540`) obstructs both pure Tate $\mathbb{Z}_{(2)}$-Chow motives and affine pavings despite $X_5(\mathbb{C})/R = \{*\}$ and $\mathrm{CH}_0(X_5) \cong \mathbb{Z}$, and separates $\mathrm{Griff}^{\ge 3}$ from universal $\mathrm{CH}_0$-triviality and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$; and proves $\Sigma^0_1$-completeness of projective quadratic/bilinear ($\mathrm{BLIN}$) $\mathbb{Q}$-point existence (via a $2$-adic anisotropic projective encoding $a_{j,1}^2+a_{j,2}^2+a_{j,3}^2 = 28t_j^2+z_0^2$ and Bhargava–Burungale `2611.16130`) and affine $3\times 3$ determinantal schemes against $\mathbb{F}_1$/binomial decidability. Conditionally on `hexagon:2612.00892`: establishes that the toric/$\mathbb{F}_1$ vs. determinantal/$\mathrm{BLIN}$ wall persists geometrically inside the rational, $R$-trivial Fano fourfold locus at $Y = V(I_3(M)) \subset \mathbb{P}^8$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00892`. [Package](PolarCylindersGriffithsGroupAndManinREquivalenceCrossover/)
<!-- polar-cylinders-griffiths-manin-r-equiv:end -->


<!-- shimura-rigid-malle-galois-manin:start -->
### ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover
Crosses rigid-type points on curves in Hodge-type Shimura varieties (hexagon:2612.00900), power-saving Strong Malle asymptotics for concentrated abelian-kernel extensions and critical products (hexagon:2612.00875), the non-injective supersingular Galois symbol map for E x E (arXiv:2612.13266, Hiranouchi), and the Birch-Tate formula for totally real fields and tori (arXiv:2612.06070, Chen) with the Manin Diophantine hierarchy. Unconditionally, rigidity is upward-closed and coincides on Y(1)^2 precisely with codimension-2 simultaneous-CM loci; every iterated abelian wreath product admits infinitely many pairwise linearly disjoint totally real realizations (all H10-undecidable via arXiv:2612.08971); Severi-Brauer splitting and smooth quadric solvability are finite local conditions; T(E x E)/m embeds in CH_0(E x E)/m; and polynomial loci on arbitrary non-split algebraic tori T(O_{k,S}) collapse to finite unions of subgroup cosets. Conditional on hexagon:2612.00900, rigid loci on Hodge-generic curves (dim S_1 >= 2) extend the unlikely-intersection floor with a Masser-Wustholz height-bound oracle equivalence and a CM-specialization obstruction. Conditional on hexagon:2612.00875, totally real H10-undecidable fields occupy positive Tamagawa density with power-saving lower bounds in concentrated abelian-kernel Malle families, alongside dual power-saving average-case Hasse-solvability laws. Modulo arXiv:2612.13266, Br(E x E)[p] is blind to a nonzero class in T(E x E)/p at good supersingular primes (sharply separating G2 from G1's perfect Tate pairing), while modulo arXiv:2612.06070 the tame-kernel order |K_2(O_F)| is effectively computable across the entire H10-undecidable totally real stratum. Informal written proof, not independently audited; unconditional except where marked conditional on hexagon:2612.00900 or hexagon:2612.00875. [Package](ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover/)
<!-- shimura-rigid-malle-galois-manin:end -->


<!-- one-relator-hopf-geomorphisms-group-manin:start -->
- **[OneRelatorHopfGeomorphismsAndGroupManinCrossover](OneRelatorHopfGeomorphismsAndGroupManinCrossover/)** — Unconditional group-Manin crossover theorems from Nyberg-Brodda (`arXiv:2612.13546`), Hausmann (`arXiv:2612.12762`), and Xue–Yang–Yao (`arXiv:2612.13383`): amenable vs. SQ-universal/$H^2_b$-infinite quotient-Diophantine dichotomy and unbounded-genus commutator wall for one-relator subgroups; $\Sigma^0_1$-completeness of fixed-target geomorphism-image realizability for $\pi_1(M)\cong F_2\times F_2$, $\Sigma^0_1$-hardness of degree-$1$ geomorphism kernel-triviality for all $M^n$ ($n\ge 4$), and $\mathrm{BS}(2,3)$ as a simultaneous wildness witness; and a nilpotent ($d(G)=1$, polynomial circuits, $\mathrm{P}$) vs. non-nilpotent ($d(G)\ge 2$, unconditionally exponential circuits, $\mathrm{NP}$-complete) dichotomy with unbounded integer growth bases $d(\mathbb{F}_p\rtimes C_q)\ge q$.
<!-- one-relator-hopf-geomorphisms-group-manin:end -->


<!-- legendrian-cubic-polar-quadrics-manin:start -->
### LegendrianCubicFormsPolarQuadricsAndLineSchemeManinCrossover
Crosses Yun-Gang Ye's classification of Legendrian varieties via lines, cubic forms, codegree, and Freudenthal triple systems (`arXiv:2612.13561`, `arXiv:2612.13558`) and binary polar quadric orthogonal-rank / normal-projector rigidity (`hexagon:2612.00868`) with the Manin scheme-of-lines, concurrence-degree-$3/4$, and bilinear/quadric walls. Unconditionally: constructs an explicit cubic form $F(y,s,t)$ whose osculating Legendrian variety $X_F \subset \mathbb{P}^{2n+1}_k$ realizes any homogeneous quadratic system identically on $k$-points as $F_1(X_F, p_0)(k) \cong V(q_1,\dots,q_r)(k)$ over every formally real field $k$, proving $|F_1(X_F, p_0)(K)| \ge 2$ is $\Sigma^0_1$-complete over $\mathbb{Q}$ and totally real number fields and $\exists\mathbb{R}$-complete over $\mathbb{R}$; establishes a sharp Legendrian codegree stratification (empty at codegree $1,2,3$; **decidable** at codegree $4$ over every number field via Ye's subadjoint/Freudenthal classification and Harder's Hasse principle for projective homogeneous spaces; $\Sigma^0_1$-complete at unbounded codegree above Ye's exponential bound $3\cdot 2^n - 2$); proves the polar degree $2 \mid 3$ wall and the Freudenthal-vs-general quartic dichotomy ($\Sigma^0_1$-complete for general quartics via $\sum q_j^2$ vs. decidable rank-$1$ stratum for Freudenthal quartics); and proves a sharp dimension $2 \mid 3$ wall for faithful orthogonal representations ($\mathrm{FORTH}_2 \in \mathrm{AC}^0$, $\mathrm{ORTH}_2 \in \mathrm{L}$, whereas $\mathrm{FORTH}_d(G; k) \equiv_m \mathrm{H10}(k)$ for every fixed $d \ge 3$ over every formally real field $k$ via projective polarity and $K_{d-3}$-join). Conditionally on `hexagon:2612.00868`: frames the binary polar quadrics ($Q^-(5,2), Q(6,2), Q^+(7,2), V_{126}$) as witnessing both $E_7$ root-system compression ($\xi_{\mathbb{C}}(Q(6,2)) = 7 < 11 = \chi$) and rigid chromatic saturation ($\xi_{\mathbb{C}} = \xi_{\mathbb{R}} = \chi = 16$), and expresses the open $Q^+(7,2)/\mathbb{C}^{16}$ and $V_{126}/\mathbb{C}^{15}$ instances as compact rank-$r$ ($4 \le r \le 9$) normal-projector Manin bilinear systems inside $\Sigma^0_1$-complete / $\exists\mathbb{R}$-complete uniform rank-$d$ families. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00868`. [Package](LegendrianCubicFormsPolarQuadricsAndLineSchemeManinCrossover/)
<!-- legendrian-cubic-polar-quadrics-manin:end -->


<!-- biregular-cancellation-k-stability-wilson-rigidity-manin:start -->
### BiregularCancellationKStabilityAndWilsonRigidityManinCrossover
Crosses characteristic-$0$ biregular cancellation (`arXiv:2612.13509`), large-$\alpha$ $K$-unstable $\mathbb{Q}$-Fano hypersurfaces (`arXiv:2612.13662`), tame quasi-torsor covers of local splinters (`arXiv:2612.13485`), and Wilson rigidity for Fano fourfolds (`hexagon:2612.00902`) with the Manin variety-isomorphism undecidability (`cb0fdcd`), $K_0(\mathrm{Var}_k)$, and Fano/general-type stratification. Unconditionally: proves $\Sigma^0_1$-completeness of both fixed-rank $\mathbb{A}^r$-stabilized isomorphism and existential stable isomorphism ($\exists r \ge 0,\; V_w \times \mathbb{A}^r \cong V_0 \times \mathbb{A}^r$) on smooth affine varieties of fixed dimension over every characteristic-$0$ field (and on the fixed-normalization singular affine family $Y_w$); proves simultaneous $K_0(\mathrm{Var}_k)$ and $\pi_1^{\mathrm{et}}$ blindness on all three $\Sigma^0_1$-complete families $Y_w, U_w, V_w$; proves exact Makar-Limanov factorization $\operatorname{ML}(B \times A) = \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$ over $\bar{\kappa}(B^{\mathrm{norm}}) \ge 0$ bases, giving $\Sigma^0_1$-complete transfer through flexible fibres of `arXiv:2612.13509` versus cylinder absorption ($V_w \times M \cong V_w \times N$) and the $([M]-[N])\mathbb{L} = 0$ $K_0$-dichotomy for `arXiv:2612.13509` cancellation counterexamples; pins the Fujita–Odaka threshold of the `arXiv:2612.13662` $K$-unstable $\mathbb{Q}$-Fano hypersurfaces into $1 - 1/n^2 < \delta(X_n) < 1$ and proves they cannot be birationally superrigid via Stibitz–Zhuang; and proves automatic purity of finite unipotent (constant $p$-group, $\alpha_p$) quasi-torsors over characteristic-$p$ local splinters via `arXiv:2612.13485` and Nagata's theorem. Conditionally on `hexagon:2612.00902`: proves $\alpha$-ordering inversion at $\mathbb{P}^4$ ($b_4 = 1$, $\alpha = 1/5$) against $X_4$ ($\alpha \in (3/4, 4/5)$), decidability of deformation equivalence on the 36-family $b_4 = b_2$ smooth Fano fourfold locus, and a $\mathbb{P}^8$-embedding obstruction for all $b_4 = 1$, $\kappa \ge 0$ compact Kähler fourfolds. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00902`. [Package](BiregularCancellationKStabilityAndWilsonRigidityManinCrossover/)
<!-- biregular-cancellation-k-stability-wilson-rigidity-manin:end -->


<!-- genus3-siegel-view-obstruction-diophantine-manin:start -->
- **[GenusThreeSiegelFormsViewObstructionAndDiophantineManinCrossover](GenusThreeSiegelFormsViewObstructionAndDiophantineManinCrossover/)** — Unconditional genus-$3$ $\chi_{18}$ hyperelliptic vs. plane-quartic decidability dichotomy and Cohen–Macaulay projective/Hilbert-series transfer to $\mathcal{A}_3^{\mathrm{Sat}}$ from Cléry–van der Geer (`arXiv:2612.13191`), plus exact positive odd finite-box certificates, the $n = 15$ unit-ball phase transition, and three-regime $8 \le n \le 16$ complexity/covering-radius bounds from Kahlon (`arXiv:2612.13569`), alongside conditional crossovers on linear-form period sign decidability (`hexagon:2612.00901`) and $p$-adic double-Hasse-root stabilization-height compression (`hexagon:2612.00906`).
<!-- genus3-siegel-view-obstruction-diophantine-manin:end -->


<!-- infinitary-ae-zerosum-halfspace-manin-crossover:start -->
### InfinitaryAEApproximationsZeroSumAndHalfspaceManinCrossover
Crosses four recent results—first-order approximations of infinitary $\forall\exists!$-sentences (`arXiv:2612.11608`), Harman–Snowden theta rings on $K_n$-free and $\overline{K}_m$-free Henson graphs (`arXiv:2612.11673`), the universal formula for the weak-regular zero-sum invariant $\mathsf{N}(C_n)$ (`arXiv:2612.13067`), and exponential correlation bounds for inner product against linearly many halfspaces (`hexagon:2612.00861`)—with the Manin compactness, generic-decidability, modular-threshold, and bilinear-hardness hierarchy. Unconditionally: proves first-order collapse and $\Sigma^0_1$ validity caps for unique-lifting algebraic classes alongside a three-way preservation obstruction (subalgebra intersections, torsion-free homomorphic images, direct products) separating existential/Hasse, integrally closed, and Archimedean Manin classes and a no-universal-FO-schema theorem (`arXiv:2612.11608`); proves non-finite generation of universal fiber-measure invariants on $K_n$-free and $\overline{K}_m$-free interaction graphs ($n, m \ge 4$) and separates signed Euler-characteristic measures on $\widehat{\Theta}(\mathcal{R}) \neq 0$ from Erdős–Rényi $0$–$1$ collapse (`arXiv:2612.11673`); establishes the exact three-regime phase diagram (NP-complete / solvable / boundary-tight solvable) and $O(\log^2 n)$ threshold test for modular $\{0,1\}$-box linear Manin systems, rank-$1$ bilinear slices, and $\mathbb{F}_1$-blueprint $\mu_n$-relations at $\mathsf{N}(C_n) = 2n - \lceil 2\sqrt{n+1}\rceil + \mathbf{1}_{n \notin \mathcal{S}}$ (`arXiv:2612.13067`); and proves the exact operator norm $\|M_A\|_{\mathrm{op}} = 2^{N - r/2}$ and rank-$r$ bipartite-comparison upper bound for bilinear parity forms $x^\top A y \bmod 2$. Conditionally on `hexagon:2612.00861`: proves a universal exponential halfspace correlation wall at arbitrary circuit depth for single-row evaluations of every fixed nonzero Manin bilinear map $B$ and a rank-controlled correlation dichotomy for general bilinear parity forms. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00861`. [Package](InfinitaryAEApproximationsZeroSumAndHalfspaceManinCrossover/)
<!-- infinitary-ae-zerosum-halfspace-manin-crossover:end -->


<!-- low-depth-tfnp-unique-nash-semialgebraic-manin:start -->
### LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover
Crosses four complexity and logic preprints — Ghosh–Goldberg–Hollender on unique Nash equilibrium complexity (`arXiv:2612.13114`), Liao–Sotiraki–Zampetakis on low-depth total search (`arXiv:2612.13413`), Panja–Platzer on complete local-egress semialgebraic ODE invariance (`arXiv:2612.13161`), and Chi on variable-free $\mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ (`arXiv:2612.13640`) — with the Manin bilinear, essential-fibre ($D_1 = \mathrm{UP}$), real-algebraic dynamical, and finite-box proof-complexity frontiers. Proves: (1) every unique Nash equilibrium of a rational bimatrix game is rational of polynomial bit-length (singleton-polyhedron bound), giving an exact bijection with rational simplex-box bilinear complementarity $\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$, $\mathrm{UPPAD}$-completeness of $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$, the inclusion $\mathrm{UPPAD} \subseteq \mathrm{FP}^{\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})}_{\parallel} = \mathrm{FP}^{\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)}_{\parallel}$, and the Symmetry-Breaking Parsimony Principle separating $\mathbb{Z}/2$-symmetric Manin boxes from simplex-cone bilinear systems; (2) an exact auxiliary-free $k$-junta multilinear polynomial realization lemma yielding a sharp constant-locality dichotomy on $\{0, 1\}^n$ (degree-$\le 4$ polynomial `PIGEON`, `EMPTY`, `LOCALOPT` retain $\mathrm{PPP}$-, $\mathrm{PEPP}$-, $\mathrm{PLS}$-completeness with zero auxiliary variables while `LONELY`, standard `END-OF-LINE`, `ITER`, `EOPL`, `LOSSY` collapse to $\mathrm{FP}$) and a sharp degree $1 \mid 4$ wall for auxiliary-free `PIGEON` over $\mathbb{F}_2^n$; (3) a four-regime parameterized semialgebraic ODE invariance dichotomy (**decidable** and $\exists\mathbb{R}$-hard over $\mathbb{R}^k$, **$\Sigma^0_1$-complete** / $\Pi^0_1$-complete over $\mathbb{Z}^k$, $\mathbb{Q}^k$, and totally real number fields $K^k$ via `arXiv:2611.16130` and `arXiv:2612.08971`, and **$\mathrm{NP}$-complete** / $\mathrm{coNP}$-complete over $\{0, 1\}^k$ in fixed state dimension), with all lower bounds achieved by 1-D constant-field gadgets $\dot{x} = P(a)^2$ on $S = (-\infty, 0]$ and $T_a$ on $\dot{x} = 1$; and (4) exact native-variable CNF encodings of bounded-width finite-box Manin bilinear and $\mathrm{DEF}_4$ systems on which $\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSPR}^- \equiv_p \mathrm{DPR}^- \equiv_p \mathrm{DSR}^-$ without new variables, polynomial-size native-variable $\mathrm{DRAT}^-$ refutations for bounded-width mod-$p$ linear Manin systems and bounded-degree graph-pigeonhole instances, and the exact extension-variable recycling criterion for $\mathrm{DEF}_4$. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover/)
<!-- low-depth-tfnp-unique-nash-semialgebraic-manin:end -->


<!-- ore-extensions-laurent-phenomenon-skew-braces-manin-crossover:start -->
### OreExtensionsLaurentPhenomenonSkewBracesManinCrossover
Crosses four `math.RA`/`math.RT` preprints (`arXiv:2612.12057`, `arXiv:2612.13493`, `arXiv:2612.12820`, `arXiv:2612.13243`) with the Manin Diophantine hierarchy. Proves: (1) an exact socle-rank Two-Keys dichotomy for rank-$2$ free-abelian skew braces—all $16$ cofinite-socle isomorphism classes of `arXiv:2612.12057` are definable in Presburger arithmetic (full first-order theory decidable, $\mathrm{Th}_\exists \in \mathrm{NP}$), whereas every rank-$1$-socle skew brace on $\mathbb{Z}^2$ (including the family $B_k$ with $(B_k, +) \cong (B_k, \circ_k) \cong \mathbb{Z}^2$) has $\Sigma^0_1$-complete existential theory, yielding a complete dichotomy for all two-sided braces on $\mathbb{Z}^2$; (2) for Ore extensions $R[x; \sigma, \delta]$, a $1$-equation centralizer retraction $\mathrm{H10}(R) \le_m \mathrm{H10}(R[x; \sigma, \delta])$ in infinite-orbit and char-$0$ differential regimes, and an exact equivalence $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$ in the root-of-unity quantized Weyl and char-$p$ restricted differential regimes of `arXiv:2612.13493` (globally $\Sigma^0_1$-complete, collapsing to decidable fiber problems on both Azumaya and ramified loci); (3) for Laurent phenomenon algebras (`arXiv:2612.12820`), unconditional decidability of the multiplicative ($\mathbb{F}_1$ / binomial) fragment for UFD LP algebras versus universal $\Sigma^0_1$-completeness of $\mathrm{H10}(S)$ across the entire characteristic-$0$ Laurent sandwich $R[x_1] \subseteq S \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$ via the $x_1$-ramified Pell equation $X^2 - x_1(x_1-1)Y^2 = 1$; and (4) unconditional decidability of single-orbit Coxeter hitting against any $\mathbb{Q}$-variety for selfinjective algebras and the singular Coxeter part of gentle algebras via the cyclotomic/$(t-1)^c$ theorems of `arXiv:2612.13243`. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](OreExtensionsLaurentPhenomenonSkewBracesManinCrossover/)
<!-- ore-extensions-laurent-phenomenon-skew-braces-manin-crossover:end -->


<!-- interleaved-codes-qac0-forcing-bilinear-manin:start -->
### InterleavedCodesQAC0ForcingAndBilinearManinCrossover
Crosses interleaved-code local testing (`arXiv:2612.13557`), $\mathrm{QAC}^0$ limitations (`arXiv:2612.13584`), graph forcing/anti-forcing complexity (`arXiv:2612.13418`), and random linear code list recovery (`hexagon:2612.00865`) with finite-field and $\{0,1\}$-box bilinear Manin systems. Unconditionally (modulo the three arXiv preprints and $\mathrm{NL} = \mathrm{UL}$): proves a syndrome-vs.-rank local-testability dichotomy for interleaved bilinear-syndrome systems $X Y H^\top = 0$ ($r$-independent robust local testability of the linear hull $C^{(r)}$ via `arXiv:2612.13557` vs. an unconditional zero-error local indistinguishability wall at query complexity $t \le \rho$ for the rank-$\le \rho$ subvariety $C^{(r)}_{\le \rho}$); proves an average-case $\mathrm{QAC}^0/\infty$ correlation wall for $\{0,1\}$-box bilinear forms $x^\top M y \bmod 2$ of rank $N^{\Omega(1)}$ and trilinear forms with high-rank generic slices, together with a no-$\mathrm{QAC}^0$-PRG wall and coherent-lookup separation via `arXiv:2612.13584`; proves that the pure bilinear $\{0,1\}$-box system $X Y^\top = I_n$ on $\{0,1\}^E \times \{0,1\}^E$ automatically forces $X = Y = P_M$, giving a parsimonious bijection with perfect matchings of $G$ and an exact $\mathrm{P}/\mathrm{UL} \subsetneq \mathrm{NP}\text{-complete} \subsetneq \Sigma_2^p\text{-complete}$ stratification for unique-witness verification, minimum/maximum coordinate pinning ($\Delta \le 3$), and minimum single-fold projection dimension ($\Delta \le 5$) via `arXiv:2612.13418`. Conditionally on `hexagon:2612.00865`: derives sharp $1/\varepsilon$ worst-case fibre-multiplicity coefficients for $p$-tolerant $\ell$-box random linear syndrome systems and a strict $\mathbb{F}_4$ pair-box separation ($\ge 1 + \frac{1}{2}\log_4 3$) over unstructured codebooks. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00865`. [Package](InterleavedCodesQAC0ForcingAndBilinearManinCrossover/)
<!-- interleaved-codes-qac0-forcing-bilinear-manin:end -->
