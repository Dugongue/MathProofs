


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


<!-- group-stability-assembly-k1-obstruction-manin:start -->
### GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover
Crosses quantitative quasi-representation stability for amenable groups (`arXiv:2612.12327`, Lily Zhang), reduced-vs-maximal Baum–Connes, Farrell–Jones, Novikov, and Stable Gromov–Lawson–Rosenberg assembly conjectures (`arXiv:2612.09636`, Wolfgang Lück & Thomas Schick), and proper infiniteness without $K_1$-injectivity (`arXiv:2612.11305`, Alexander G. Ravnanger, Mikael Rørdam & Ryo Toyota) with the Manin programme's approximate-vs-exact matrix-equation decidability, manifold/homotopy-equivalence cutoffs, and stable-vs-unstable $K_1$ obstructions. Unconditionally (modulo the cited arXiv preprints): proves that Zhang's $Ck/\eta$ bound collapses quantitative $(F_0, \varepsilon_0/2, \eta)$-stable equivalence of algebraic-entry quasi-representations of amenable groups from $\Sigma^0_1$ to $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ via positive-semidefinite factorization, with optimal $\Omega(k/\eta)$ rank barrier whenever $F_0 \neq \{e\}$; proves a three-way separation on finitely presented amenable groups with unsolvable word problem (such as Kharlampovich's solvable group): exact finite-dimensional unitary separation fails on $\ker_{\mathrm{rf}}(\Gamma) \neq \{1\}$ (forcing operator-norm non-stability), asymptotic operator-norm quasi-representation separation faithfully characterizes $w \neq 1$ ($\Pi^0_1$-complete) via Tikuisis–White–Winter quasidiagonality and polar decomposition, while quantitative stable equivalence remains decidable in $\exists\mathbb{R}$; proves $\ker(\lambda_* : K_*(C^*_{\max}(\Gamma_{\mathrm{inj}})) \to K_*(C^*_r(\Gamma_{\mathrm{inj}}))) \cap \operatorname{im}(\mu_{\max}) \neq 0$ (failure of $K$-amenability) on the OpenAI injectivity counterexamples while Full Farrell–Jones, Novikov, and SGLR persist; constructs via amenable retraction on $\Gamma_{\mathrm{Kh}} \times \Gamma_{\mathrm{OAI}}$ groups simultaneously satisfying Full Farrell–Jones and Novikov, failing reduced Baum–Connes (injectivity or surjectivity), and having $\Sigma^0_1$-complete word and $n$-manifold ($n \ge 4$) loop-contractibility problems; and proves exact rank-$2$ unitary stabilization collapse ($u \oplus 1_A \in U_0(M_2(A))$ and corner compression $s_1 u s_1^* + (1_A - s_1 s_1^*) \in U_0(A)$) for every properly infinite unital $C^*$-algebra, yielding exact stabilization index $\mathrm{stab}_1(u) = 2$ on `arXiv:2612.11305` and extending it via character retractions to $A \otimes_{\min} B$ for every unital $C^*$-algebra $B$ admitting a character (including $C^*_{\max}(\Gamma)$ for every discrete group $\Gamma$, $C^*_r(\Gamma)$ for every amenable $\Gamma$, and $C(X)$). Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover/)
<!-- group-stability-assembly-k1-obstruction-manin:end -->


<!-- mass-action-toric-ode-f-pure-determinantal-and-motivic-manin:start -->
### MassActionToricODEFPureDeterminantalAndMotivicManinCrossover
Crosses weakly reversible deficiency-zero mass-action systems (`arXiv:2612.13307`), $F$-pure threshold and $a$-invariant bounds for cogenerated determinantal rings (`arXiv:2612.12059`), $G$-cellular motivic spaces (`arXiv:2612.12265`), and integral Künneth/slope factorization for derived preprojective stacks (`arXiv:2612.13185`) with the Manin $\mathbb{F}_1$/$\mathrm{BLIN}$ hierarchy. Proves that weakly reversible $\delta = 0$ mass-action systems form the exact dynamical analogue of the length-$2$ $\mathbb{F}_1$/toric floor (polynomial-time certification and $\mathrm{GAS}$ via `arXiv:2612.13307`, purely binomial positive equilibrium locus with decidable $\mathbb{Q}_{>0}$-solvability), while breaking weak reversibility at $\delta = 0$ eliminates all positive equilibria, $\delta = 1$ (Schlögl) already admits cubic multi-stationarity, and unrestricted deficiency yields $\Sigma^0_1$-completeness of positive $\mathbb{Q}$-equilibria via an explicit catalytic realization and `2611.16130`. Proves the universal local-cohomology bound $\operatorname{fpt}(\mathfrak{m}_R) \le -a(R) = d - \operatorname{reg}(R)$ for standard graded $F$-pure Cohen–Macaulay rings, deriving regularity bounds and a sharp $\mathbb{F}_q$-point congruence $|Y(\mathbb{F}_q)| \equiv 1 \pmod{p}$ for cogenerated determinantal complete intersections of degree sum $< -a(R)$ (calibrating $V(I_3(M)) \subset \mathbb{P}^8_{\mathbb{F}_q}$ against characteristic-$0$ determinantal $\Sigma^0_1$-completeness). Proves via Neeman compact generation and Bondarko's Chow weight structure that $\mathrm{Griff}^r(X) \neq 0$ obstructs stably $G$-motivic cellularity (`arXiv:2612.12265`) and $G$-affine pavings (catching Lange's $X_5$ of `arXiv:2612.13540` and a faithfully $\mu_d$-acted rational fivefold invisible modulo $(\mathbb{L}, \mathbb{L}_\chi)$ in $K_0^G(\mathrm{Var}_\mathbb{C})$), contrasted with $m$-fold integral $K_T$-Künneth rigidity and slope factorization for preprojective bilinear-matrix stacks (`arXiv:2612.13185`). Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](MassActionToricODEFPureDeterminantalAndMotivicManinCrossover/)
<!-- mass-action-toric-ode-f-pure-determinantal-and-motivic-manin:end -->


<!-- linking-forms-brieskorn-metric-moduli-manin:start -->
### LinkingFormsBrieskornSpheresAndMetricModuliManinCrossover
Crosses higher branched-cover linking-form rigidity (arXiv:2612.12781, Politarczyk), infinite-component positive-curvature metric moduli on homotopy spheres (arXiv:2612.12971, Fang-Liu-Zhang), first eigenfunctions and horizontal Heegaard splittings of Brieskorn homology spheres (arXiv:2612.13559, Cadavid-Velez), and weaving-knot slice genus (hexagon:2612.00897) with finite-torsion bilinear-form decidability, manifold-classification cutoffs, and the (p,q,r) generalized-Fermat trichotomy. Unconditionally (modulo the cited arXiv preprints): ordinary and equivariant finite-torsion linking-form equivalence are decidable and the entire finite-homology cyclic branched-cover linking-form tower of a knot (with fixed Alexander module) collapses to a single decidable test at k = 2 (unlike links); positive-curvature and conformal metric moduli on simply connected homotopy (4b+3)-spheres exhibit infinite pi_0 (with full Kreck-Stolz s-invariant saturation in dims 7, 11) despite finite smooth type and vanishing pi_1-obstructions, yielding a sharp four-regime manifold-classification cutoff; and on pairwise coprime Brieskorn links, (2,3,5) is uniquely spherical, the Euclidean CM stratum is empty, lambda_1 attains its unique global maximum 42 at the Hurwitz triple (2,3,7) with gap <= 66/25, strong irreducibility for g >= 3 is equivalent to lambda_1 < (g-1)/(g-2)^2, and (lambda_1, MorseSig) uniquely and effectively recovers (p,q,r). Conditional on hexagon:2612.00897, weaving knots W(p,q) obey a sharp slice-to-Seifert parity dichotomy (g_4/g -> 0 for odd p vs. 1/(p-1) for even p, contrasting with g_4/g = 1 for torus knots T(p,q)), imposing uniform obstruction ceilings for odd p and metabolic tower rigidity for W(7,2). Informal written proof, not independently audited; unconditional except where marked conditional on hexagon:2612.00897. [Package](LinkingFormsBrieskornSpheresAndMetricModuliManinCrossover/)
<!-- linking-forms-brieskorn-metric-moduli-manin:end -->


<!-- witt-standard-identities-braided-hopf-hall-kl-manin:start -->
### WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover
Crosses weak standard identities in quotients of the Witt enveloping algebra (`arXiv:2612.12139`), $AV$-envelopes of simple $\mathfrak{sl}_2$-modules (`arXiv:2612.13555`), noetherian braided Hopf algebras and Gorenstein properties (`arXiv:2612.12991`), and the Lusztig–Schiffmann–Hubery conjecture / inverse $\hat{A}_{n-1}^{(1)}$ Kazhdan–Lusztig polynomials (`arXiv:2612.13397`) with noncommutative $\mathrm{H10}$, PI-degree walls, and Manin counting complexity at $q \to 1$. Unconditionally (modulo the cited arXiv preprints and house facts): proves $Z(U(\mathfrak{w})) = k$ is $2$-equation (for $W_1$) / $3$-equation (for $W$) quantifier-free definable, giving $\Sigma^0_1$-completeness of $\mathrm{H10}(U(\mathfrak{w}))$ over $\mathbb{Q}$ and totally real fields; proves the sharp weak-standard-identity dichotomy ($I \neq 0 \iff U(\mathfrak{w})/I$ satisfies a weak standard identity on $\overline{\mathfrak{w}}$) via explicit lacunary PBW evaluation of $s_{2m}(e_4, \dots, e_{4^{2m}})$; proves total PI collapse of $U(\mathfrak{w})$ (via Kaplansky and Braun) vs. non-PI $\Sigma^0_1$-completeness of $\mathrm{H10}(U(W_1)/I_{\mathrm{Weyl}})$; proves universal Pell–Chebyshev $\mathrm{H10}$ ignition in connected $\mathbb{N}$-graded characteristic-$0$ domains, yielding a sharp $\operatorname{injdim}(R) = 0$ (decidable) vs. $\operatorname{injdim}(R) \ge 1$ (undecidable, even over $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$, and ascending to $R\# kG$) wall for noetherian PI braided Hopf algebras (`arXiv:2612.12991`); and proves exact $q \to 1$ vanishing orders $|\mathbf{d}| - \ell(\mu)$, $\mathrm{FP}$ multinomial reduced shadows $(\prod d_i!)/(\prod m_k!)$ (specializing to $(r!/\prod m_l!)^n$ on the completely periodic locus of `arXiv:2612.13397`), Tits $q = 1$ collapse $P(1) = 1$ with $P'(1) = \sum d_i d_{i+1} \in \mathrm{FP}$ vs. positive IC/KL stalk Betti numbers $P_{\mu,\lambda}(1) \ge 1$, and a symmetry-breaking `#P`-completeness cliff on linear slices $L_G \cap \mathcal{N}_2(\Delta_3, (m,m,m))$. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover/)
<!-- witt-standard-identities-braided-hopf-hall-kl-manin:end -->


<!-- kobayashi-hyperbolicity-syz-mirror-calabi-yau-manin:start -->
### KobayashiHyperbolicitySYZMirrorAndCalabiYauManinCrossover
Crosses the sharp Kobayashi hyperbolicity preprint (`arXiv:2612.13488`), Elmi's SYZ mirror construction for a compact Calabi–Yau threefold (`arXiv:2612.13084`), and Junbang Liu's complete Ricci-flat Kähler metrics with prescribed asymptotic cones (`arXiv:2612.13279`) with the Manin programme's $\mathcal{O}(\mathbb{C})$-rigidity, Brody-hyperbolic special-core obstruction (`ExistentialRankAndIsolatedPointsManinCrossover` Thms 1 & 6), log-Calabi–Yau coregularity (`9c14cc7`), and affine-cone inf-inertness (`RankTwoShaBombieriLangAndFourCubeInertCrossover` Thm 4). Unconditionally: proves exact equivalences between Kobayashi/Brody hyperbolicity of $X \subset \mathbb{P}^n$ (resp. $\mathbb{P}^n \setminus X$) and projective (resp. affine-unit $F = 1$) $\mathcal{O}(\mathbb{C})$-rigidity collapsing to decidable $\mathrm{H10}(\mathbb{C})$; proves via Schubert calculus on $\mathrm{Gr}(2,n+1)$ that every degree-$d$ hypersurface in $\mathbb{P}^n$ ($n \ge 3, d \le 2n - 3$) contains a line; proves every fiber of the uniform-dimension $\Sigma^0_1$-complete family of `ExistentialRankAndIsolatedPointsManinCrossover` Thm 1 contains $\mathbb{P}^{2M-1}_{\mathbb{C}}$ at $Z_0 = 0$ despite $V_{\mathbf{x}}(\mathbb{Q}) \cap \{Z_0 = 0\} = \emptyset$; establishes dual $\mathcal{O}(\mathbb{C})$-non-rigidity across the SYZ mirror pair $(X_{2,2,2,2}, Y)$ ($512$ lines on $X_{2,2,2,2}$ vs. Zariski-dense transcendental entire curves in generic abelian fibers $E_t \times \widetilde{E}_t$ of Elmi's mirror $Y$), universal line-containment for all CY hypersurfaces $X_{n+1} \subset \mathbb{P}^n$ ($n \ge 4$), and $[X_{2,2,2,2}] \neq [Y]$ in $K_0(\mathrm{Var}_{\mathbb{C}})[\mathbb{L}^{-1}]$; proves a four-regime asymptotic-cone stratification of smooth affine hypersurfaces $U_F = \{F = 1\} \subset \mathbb{A}^{n+1}$ combining `arXiv:2612.13279` (complete RFK metrics with Euclidean volume growth on K-polystable Fano cones $d \le n$, including four cubes $V_1 \rightsquigarrow V_0$, with explicit affine lines $\mathbb{A}^1 \hookrightarrow U_F$), universal inf-inertness, and the strict width-$n$ intermediate gap $n + 1 \le d \le 2n$ anchored by the log-CY core $d = n + 1$; and proves crepant-resolution $\mathcal{O}(\mathbb{C})$-non-rigidity and affine/positive-genus inf-inertness transfer for smooth models $X \to X'$ in `arXiv:2612.13279`. Conditionally on `arXiv:2612.13488` (and `hexagon:2612.00905` for the arithmetic obstruction): pinpoints the sharp $\mathcal{O}(\mathbb{C})$-rigidity cutoffs at $d = 2n - 2$ and $d = 2n + 1$ ($n \ge n_0$) and proves $\Sigma^0_1$-complete degree-$d$ hypersurface families concentrate infinitely many solvable fibers inside a measure-zero exceptional locus of real Hausdorff codimension $2(d - 2n + 3)$. Informal written proof, not independently audited; unconditional except where marked conditional on `arXiv:2612.13488` or `hexagon:2612.00905`. [Package](KobayashiHyperbolicitySYZMirrorAndCalabiYauManinCrossover/)
<!-- kobayashi-hyperbolicity-syz-mirror-calabi-yau-manin:end -->


<!-- algebraic-smoothing-schur-agler-matroid-zpoly-manin-crossover:start -->
### AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover
Crosses algebraic local smoothing characterizations (`arXiv:2612.13529`), Bohr–Agler radii for the Schur–Agler class (`arXiv:2612.13534`), Schubert matroid $Z$-polynomial zeros (`hexagon:2612.00869`), and Maynard–Tao sieve operator spectral/convex geometry (`hexagon:2612.00877`) with the Manin algebraic–analytic decidability hierarchy. Unconditionally: proves the bordered-Hessian Schur-complement identity $\mathrm{rank}(B_F(\xi)) = \mathrm{rank}(\mathrm{II}_{H \cap S^{n-1}}(\xi)) + 2$, collapsing full-locus local smoothing to polynomial divisibility $F \mid M_I$ ($\mathrm{P}$ for fixed $n,m$), proves exact $\exists\mathbb{R}$-completeness of semialgebraic-patch local smoothing failure ($\forall\mathbb{R}$-completeness of holding), and proves $\Sigma^0_1$-completeness of integer/rational-parameter admissibility at $n=5, \deg=2$ (using MRDP and `2611.16130`); proves bounded-degree Agler LMI certificates lie in $\exists\mathbb{R}$ ($\varepsilon$-decidable in $\mathrm{P}$) sandwiched by $O(\text{sparsity})$ Bohr–Agler refutation (`arXiv:2612.13534`) and $\ell^1$ sufficiency, with $\Sigma^0_1$-complete integer/rational-parameter $\mathcal{SA}_d$-membership at $d=1, D=1$; proves explicit truncated-Vandermonde $\mathbb{Q}$-realizability of Schubert matroids in $\mathrm{P}$ vs. Mnëv $\exists\mathbb{R}$/$\Sigma^0_1$ and algebraic-matroid undecidability (`arXiv:2607.14907`); and proves $\Sigma^0_1$-completeness of prime-variable Diophantine equations (at $66$ prime variables via Vinogradov 1937 and Sun 2021). Conditionally on `hexagon:2612.00869`: proves cyclotomic exclusion $\gcd(Z_M, \Phi_d) = 1$ ($d \neq 2$), exact $(-1)$-multiplicity $\mathrm{ord}_{t+1}(Z_M) = n \bmod 2$, and effective real-axis isolation of extreme zeros for Schubert $Z$-polynomials. Conditionally on `hexagon:2612.00877`: proves vertex collapse of polytope sieve maximization, unique strictly convex minimax weights, and exponentially convergent finite-dimensional rational Rayleigh–Ritz approximations for $M(u)$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00869` or `hexagon:2612.00877`. [Package](AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover/)
<!-- algebraic-smoothing-schur-agler-matroid-zpoly-manin-crossover:end -->


<!-- clutter-persistence-e8-chromatic-difference-constraint-manin:start -->
### ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover
Crosses clutter persistence failure (`arXiv:2612.13459`), sharpness of the $E_8$ spectral chromatic bound (`arXiv:2612.13430`), asymmetric difference-constraint integer fitting (`hexagon:2612.00863`), and strip integer domination (`hexagon:2612.00870`) with the Manin monomial/$\mathbb{F}_1$, lattice-PCSP, and tropical optimization hierarchy. Unconditionally: proves normality $\implies$ strong persistence $\implies$ persistence, constructs 2-colorable persistence-failing cone clutters for all $n \ge 8$ alongside `arXiv:2612.13459`'s non-2-colorable witnesses ($n \ge 7$), and proves that persistence failure separates Brodmann stabilization from monotone primary-decomposition growth while certifying dual Newton-polyhedron ($\overline{I^k} \supsetneq I^k$) and symbolic-power ($I^{(k)} \supsetneq I^k$) integrality gaps; proves $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^k} \in \mathrm{P}$ versus $\mathrm{NP}$-completeness of $\mathbf{x}^{\mathbf{a}} \in I(\mathcal{C})^k$; proves a self-contained Følner Hoffman bound, Fourier witness $-16$, and explicit $\mathbb{F}_2^4$-coloring $\chi(G(E_8)) \le 16$ that combine with `arXiv:2612.13430` to collapse $\text{Hoffman} = \vartheta = \chi_f = \chi = 16$ on $G(E_8)$ and $G_N(E_8)$, contrasted with BG graph-PCSP hardness on general integral quadratic-form distance graphs $Q_H(x) = x^\top(cI_m + A(H))x$; proves an exact $O(n^3)$ TU/tropical min-max budget and pointwise least envelope for asymmetric difference-constraint fitting (with fixed-budget small-weight feasibility in $\mathrm{NL} = \mathrm{UL}$) and min-plus transfer-matrix eventual quasi-linearity for fixed-width strip integer domination. Conditionally on `hexagon:2612.00863` and `hexagon:2612.00870`: places their asymmetric-budget three-site witness and explicit $(3,3)$ / $(5,2)$ strip domination formulas on the tropical $\mathbb{F}_1$ floor beneath the 3-variable IP ($\mathrm{NP}$) and Diophantine ($\Sigma^0_1$) walls. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00863` or `hexagon:2612.00870`. [Package](ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover/)
<!-- clutter-persistence-e8-chromatic-difference-constraint-manin:end -->


<!-- erdos-straus-witness-moduli-thin-bases-powerful-part-manin:start -->
### ErdosStrausWitnessModuliThinBasesAndPowerfulPartManinCrossover
Crosses Erdős–Straus Type II witness-modulus obstructions (`hexagon:2612.00878`), thin asymptotic bases with sublogarithmic representation functions (`hexagon:2612.00888`), cubic bounds for prime-like additive complements (`hexagon:2612.00864`), and square-root powerful-part counting (`hexagon:2612.00899`) with the Manin cubic-surface certificate-length, sparse-encoding, prime-Diophantine, and $abc$-radical-strata hierarchy. Unconditionally: proves that for every $n \ge 1$ the projective Erdős–Straus surface $\overline{S}_n : 4XYZ = nW(XY+XZ+YZ)$ is $\mathbb{Q}$-isomorphic to the $4$-nodal Cayley cubic $\mathcal{C}_4$ ($\kappa = -\infty$, $\mathbb{Q}$-rational), bounds all positive solutions by $\max(x,y,z) \le \frac{9}{8}n^4$ (placing $S_n^{\mathrm{aff}}(\mathbb{Z}_{>0}) \neq \emptyset$ in $\mathrm{NP}$ with $O(\log n)$-bit certificates), and gives the exact Type I ($4abc=pm+1$) / Type II ($4abc=p+m$) parametrization for odd primes $p$; proves universal $24$-variable $\Sigma^0_1$-hardness and the $(1-o(1))\sqrt{x}$ density floor for every order-$2$ asymptotic basis $B$, and $12+12=24$-variable mixed $(A,B)$ $\Sigma^0_1$-hardness for any prime-like set $A$ with additive complement $B$; proves that $h_{\mathrm{rad}}(n)=n/\operatorname{rad}(n)$ is multiplicative with $h_{\mathrm{rad}}(p)=1$, forces $m_a m_b m_c \le \operatorname{rad}(abc) < c^{1/(1+\varepsilon)}$ and $k_a k_b k_c > ab\,c^{\varepsilon/(1+\varepsilon)}$ for every $abc$-triple with $q(a,b,c)>1+\varepsilon$, proves $44$-variable $\Sigma^0_1$-completeness over positive powerful numbers, and gives a self-contained Dirichlet-series proof of the exact powerful-part counting identity and the coreful pullback $\sigma_c(n)/n = \sigma(h_{\mathrm{rad}}(n))/h_{\mathrm{rad}}(n)$. Conditionally: on `hexagon:2612.00878` + GRH, derives a witness-size ($O(\log p)$) vs. Type II modular-covering-depth ($\Omega(\exp((\log p)^\alpha))$, $\alpha<1/4$) dichotomy on $X^{1-o(1)}$ primes $p \equiv 1 \pmod{840}$; on `hexagon:2612.00888`, obtains $24$-variable $\Sigma^0_1$-hardness with sublogarithmic pointwise fiber multiplicity $O(\log n/\log\log n)$ and near-Sidon energy $O(X\log X/\log\log X)$; on `hexagon:2612.00864`, obtains sub-cubic $o((\log x)^3)$ auxiliary ignition against a sharp $(\log x)^3/\omega(x)$ wall for relative-density-$1$ prime subsets; and on `hexagon:2612.00899`, obtains $O(\sqrt{X}\log X)$-time, $O(\sqrt{X})$-space counting of $abc$-radical-compression, exponential, and coreful strata. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00878` (plus GRH), `hexagon:2612.00888`, `hexagon:2612.00864`, or `hexagon:2612.00899`. [Package](ErdosStrausWitnessModuliThinBasesAndPowerfulPartManinCrossover/)
<!-- erdos-straus-witness-moduli-thin-bases-powerful-part-manin:end -->


<!-- shifted-quantum-rtt-terminal-bialgebras-overgroup-roots-manin:start -->
### ShiftedQuantumRTTTerminalBialgebrasAndOvergroupRootsManinCrossover
Crosses three December 2026 arXiv preprints — shifted quantum affine superalgebras in RTT form (`arXiv:2612.13601`, Leung–Tsymbaliuk), two graded terminal bialgebras (`arXiv:2612.13228`, Foissy), and sharp minimum overgroup orders for finite-group root extraction (`arXiv:2612.12724`, Galt) — with the Manin project's bilinear/quadratic matrix-equation ($\mathrm{BLIN}$) hierarchy, $\mathbb{N}$-graded Pell–Chebyshev Diophantine walls, and finite-group equation frontier. Unconditionally: proves mode-level homogeneous $\mathrm{BLIN}$ equivalence and a $\mathbb{Z}/2$-parity-invariant diagonal multiplication gate $z = xy$ for finite-truncation Perk–Schultz super-RTT systems, plus universal char-$0$ $\mathrm{H10}$ undecidability via scalar-series retractions for truncated RTT superalgebras and unshifted/uniformly shifted $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ (with shifted-coproduct deformation and augmentation transfer for arbitrary antidominant shifts); proves terminal-object Diophantine functoriality and a grading-character retraction $\Psi_\chi : A \to R[x]$ establishing $\Sigma^0_1$-completeness over $\mathbb{Z}$ and universal char-$0$ undecidability (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$) for both of Foissy's graded terminal bialgebras $\mathcal{B}_{\mathrm{term}}, \mathcal{D}_{\mathrm{term}}$ despite non-connectedness; and establishes the sharp overgroup root-extraction witness dichotomy ($\le k|G|$ for central/abelian targets vs. $k|A_m|^k$ for large alternating groups), an exact abelian-factor obstruction $\mu_k(A \times B) \le k|A||B|^k$, and simultaneous root-extraction tower bounds contrasted with $\mathsf{POW}(G)$ and Goldmann–Russell's $\mathsf{EQN}(G)$ dichotomy. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](ShiftedQuantumRTTTerminalBialgebrasAndOvergroupRootsManinCrossover/)
<!-- shifted-quantum-rtt-terminal-bialgebras-overgroup-roots-manin:end -->


<!-- persistent-homotopy-merge-tree-interleaving-metric-manin:start -->
### PersistentHomotopyMergeTreeInterleavingAndMetricManinCrossover
Crosses persistent homotopy $Q$-rank and corank (`arXiv:2612.13321v1`, Kanaginhal–Song–Ren–Ferry–Monod) together with merge-tree interleaving minimax (`hexagon:2612.00867v1`), sharp interleaving bounds and concave transport (`hexagon:2612.00893v1`), and descendant-mass Gromov–Wasserstein inverse stability (`hexagon:2612.00904v1`, Santiago Pineda Montoya) with the Manin programme's semialgebraic sublevel-set topology, group-homotopy decidability cutoffs, ultrametric/tropical $\mathbb{F}_1$ complexity walls, and metric moduli rigidity. Unconditionally (modulo `arXiv:2612.13321v1` and classical theorems): proves a $\mathrm{P}$-vs-$\mathrm{NP}$-complete dichotomy for persistent $Q$-rank (poly-time via Smith normal form for finite abelian $Q$; $\mathrm{NP}$-complete for $Q = A_5$ via an exact 3-coloring reduction with $|\operatorname{im}(\varphi_{s,t}^*)| \in \{1, 121\}$); constructs via Higman-amalgamated groups $\widetilde{\Gamma}$ with no nontrivial finite quotients explicit 2-step finite 2-complex filtrations where all persistent $H_k$-ranks ($k \ge 1$) and all persistent $Q$-ranks for every finite group $Q$ simultaneously vanish, yet persistent $\pi_1$-triviality is $\Sigma^0_1$-complete and persistent image-corank $\ge r$ is $\Pi^0_1$-hard ($\Pi^0_1$-complete for $r = 1$); and lifts this sharp decidability wall to integer polynomial sublevel filtrations $\{f \le t\} \cap \overline{B_R(0)}$ in $\mathbb{R}^5$ via smooth 5-manifold handlebodies and $C^1$ Bernstein approximation, contrasting with single-exponential decidability of persistent homology, merge trees, and $Q$-rank. Conditionally on `hexagon:2612.00867v1` and `hexagon:2612.00893v1`: establishes continuous-to-discrete collapse and $\mathrm{NP}$-completeness of exact rational merge-tree interleaving $d_I(T_1, T_2) \le \varepsilon$, an ultrametric sandwich $d_B \le d_I \le \Phi_{\mu_{\min}, p}(\mathrm{GW}_p)$, scaled-permutation $\mathrm{NP}$-certificates for $p > 1$, polynomial-time $O(m^2 \log m)$ collapse on common hierarchies without height-order reversals, and a sharp measure-floor dichotomy as $\mu_{\min} \to 0$. Proves unconditionally a power-law descendant-mass lower bound $\mu_f(T_p) \ge c_X(\ell/L)^n$ for $L$-Lipschitz and bounded-degree/height polynomial sublevel trees on Ahlfors $n$-regular compact geodesic probability spaces, and conditionally on `hexagon:2612.00904v1` and `hexagon:2612.00867v1` deduces exact Hölder inverse stability and zero-distortion moduli rigidity ($\mathrm{GW}_p = 0 \iff d_I = 0 \iff T_1 \cong T_2$), contrasted with unconditional $O(m \log m)$ exact tree-isomorphism testing. Informal written proof, not independently audited; Part 1 and Theorem 3.1(a)/3.2(b) unconditional modulo `arXiv:2612.13321v1` and classical theorems, Parts 2 and 3.1(b)/3.2(a) conditional on unaudited Hexagon works `hexagon:2612.00867v1`, `2612.00893v1`, and `2612.00904v1`. [Package](PersistentHomotopyMergeTreeInterleavingAndMetricManinCrossover/)
<!-- persistent-homotopy-merge-tree-interleaving-metric-manin:end -->


<!-- julia-homeomorphism-backward-flat-tl-subfactors-manin-crossover:start -->
### JuliaHomeomorphismGroupsBackwardFlatDynamicsAndTLSubfactorsManinCrossover
Crosses hyperbolic quadratic Julia-set homeomorphism classification (`arXiv:2612.13260`, Bruno Duchesne & Matteo Tarocchi), geometric codistribution characterization of backward-flat nonlinear discrete-time systems (`arXiv:2612.13286`, Bernd Kolar, Johannes Schrotshamer & Markus Schöberl), dynamical intricacy and average sample complexity of free semigroup actions (`arXiv:2612.13410`, Jinna Huang, Zubiao Xiao & Yun Zhao), and Temperley–Lieb subfactors of $R$ (`hexagon:2612.00874`, Teo Banica) with the Manin dynamical decidability hierarchy (`DynamicalMordellLangUnipotentManinCrossover`) and $\mathrm{H10}(\mathbb{Q})$ (`arXiv:2611.16130`). Unconditionally (modulo the three arXiv preprints and `arXiv:2611.16130`): proves $\mathcal{H} \cap (\mathbb{Q}+i\mathbb{Q}) \in \Sigma^0_1$, effective attracting-period and real hyperbolic-component kneading decidability on $\mathcal{H} \cap \mathbb{Q}$, and oligomorphic finite $n$-tuple orbit complexity (via `arXiv:2612.13260`) versus $\Sigma^0_1$-completeness of multivariable polynomial rational fixed-point/periodic-point existence; proves universal $(r+1)$-step horizon collapse for globally polynomially backward-flat systems, placing semialgebraic reachability over $\mathbb{R}$ in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ (and affine-parameterization reachability over $\mathbb{Q},\mathbb{R}$ in $\mathrm{P}$) while general polynomial static-inversion reachability over $\mathbb{Q}$ remains $\Sigma^0_1$-complete, together with an effective rational-function Frobenius codistribution test for `arXiv:2612.13286`; proves zero dynamical intricacy and zero average sample complexity for all commuting unipotent toral actions (including the $\Sigma^0_1$-complete $k=9/11$ systems of `DynamicalMordellLangUnipotentManinCrossover`) versus an explicit positive lower bound $\ge \frac{1}{2}\log(3/2) > 0$ for the two non-commuting rank-$1$ transvections $A = \binom{1\;2}{0\;1}$, $B = \binom{1\;0}{2\;1} \in \mathrm{SL}_2(\mathbb{Z})$ on $\mathbb{T}^2$ via `arXiv:2612.13410`; and proves the Niven rational Jones-spectrum collapse $\mathcal{J} \cap \mathbb{Q} = \{1, 2, 3\} \cup (\mathbb{Q} \cap [4, \infty))$ ($\mathrm{P}$-decidable) and $\exists\mathbb{R}$ finite-dimensional matrix/commuting-square realizability. Conditionally on `hexagon:2612.00874`: combines its rational-coefficient commuting-square $A_\infty$ Temperley–Lieb subfactors for all integers $N \ge 4$, the accumulation family $N_d = d + 1/(d-2)$ ($d \ge 4$), and $5.04891\ldots$ with the $\{1,2,3\}$ wall below $4$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00874`. [Package](JuliaHomeomorphismGroupsBackwardFlatDynamicsAndTLSubfactorsManinCrossover/)
<!-- julia-homeomorphism-backward-flat-tl-subfactors-manin-crossover:end -->


<!-- peirce-vanishing-sc-ideals-poset-manin:start -->
- **[PeirceVanishingPolynomialsSCIdealsAndPosetManinCrossover](PeirceVanishingPolynomialsSCIdealsAndPosetManinCrossover/)** — Unconditional filtered-nilpotent blindness and order-$1$ vs. order-$\ge 2$ square-root $\Sigma^0_1$-completeness wall for $p$-th order Peirce-vanishing identities (`arXiv:2612.11387`), SC-ideal linear collapse vs. amalgamation regular-kernel $\Sigma^0_1$-completeness (`arXiv:2612.12189`), random-poset $\mathrm{NP}$-complete existential theory, $\mathrm{UL}$-computable stabilizer-product bounds, and continuum-index symmetry breaking (`arXiv:2612.13409`), plus bounded-width linear-extension DP and two-arm balanced-pair certification (conditional on `hexagon:2612.00879`).
<!-- peirce-vanishing-sc-ideals-poset-manin:end -->


<!-- rank4-coxeter-fusion-cubic-bisection-manin-crossover:start -->
### RankFourCoxeterAutomorphismsFusionSystemsAndCubicBisectionManinCrossover
Crosses rank-$4$ Coxeter group automorphisms (`arXiv:2612.13222`), saturated fusion systems on groups of order $2^{10}$ (`arXiv:2612.12978`), exact bisections of bridgeless cubic graphs (`hexagon:2612.00887`), and generalized Petersen graph monoid/retract conjectures (`hexagon:2612.00890`) with the Manin bilinear-form rigidity, finite-group equation complexity, and cubic $\{0,1\}$-box hierarchies. Unconditionally (modulo `arXiv:2612.13222`, `arXiv:2612.12978`, `arXiv:2612.13383`, `arXiv:2612.13418`): proves effective $4 \times 4$ bilinear Gram recovery, inertia decidability, square-diagram $\operatorname{Out}(W)$ finiteness ($|\operatorname{Out}(W)| \mid 8$) and $O(1)$ Coxeter-isomorphism reduction vs. an explicit rank-$4$ paw Coxeter group $W = \tilde{A}_2 *_{\langle s_3 \rangle} (C_2 \times C_2)$ with $\mathbb{Z} \hookrightarrow \operatorname{Out}(W)$; proves that every finite group $G$ realizing a nontrivial saturated fusion system $\mathcal{F} \neq \mathcal{F}_S(S)$ on a finite $2$-group $S$ is non-nilpotent with $\mathsf{EQN}(G)$ $\mathrm{NP}$-complete, $d(G) \ge 2$, and exponential straight-line program complexity, identifying $|S| = 2^{10}$ (via $\mathcal{F}_{\mathrm{Sol}}(3)$) as the exact minimal order where nontrivial $2$-local fusion decouples from realizable $\mathrm{NP}$-complete finite-group equations; and proves the exact linear/bilinear $\{0,1\}$-box formulation of Ban–Linial bisections, automatic isomorphic-matching and $\ge \frac{2}{3}|E|$ cut-floor certificates, $O(n)$ unbalanced greedy solvability, and a self-contained Kneser-graph proof that $P_{10}$ admits no Ban–Linial bisection. Conditionally on `hexagon:2612.00887`: proves $\mathrm{TFNP}$ totality ($\mathrm{P}$ decision) of Ban–Linial bisections on connected bridgeless cubic graphs $\neq P_{10}$, forming a three-tier $\Delta = 3$ stratification alongside $\mathrm{NP}$-complete cubic $\mathsf{MIN\text{-}BISECTION}$ and $\Sigma_2^p$-complete worst-case pinning. Conditionally on `hexagon:2612.00890`: proves $O(\log^2 n)$-time decidability of $2$-generator monoid Cayley realizability and idempotent retract-core collapse for non-bipartite generalized Petersen graphs $G(n, k)$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00887` or `hexagon:2612.00890`. [Package](RankFourCoxeterAutomorphismsFusionSystemsAndCubicBisectionManinCrossover/)
<!-- rank4-coxeter-fusion-cubic-bisection-manin-crossover:end -->


<!-- partial-boolean-stark-certificates-substitution-trees-tuza-manin:start -->
### PartialBooleanSTARKCertificatesSubstitutionTreesAndTuzaManinCrossover
Crosses quantifier-free reasoning over partially defined Boolean functions (`arXiv:2612.13426`), STARK-verified succinct LRAT unsatisfiability certificates (`arXiv:2612.12743`), substitution decomposition trees and $Z$-integrals (`arXiv:2612.13463`), and the $81/29$ Tuza upper bound (`hexagon:2612.00862`) with the Manin finite-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$ refutation, interaction-graph, and $3$-uniform clutter hierarchy. Unconditionally: proves extremal-vertex reduction and quadratic purely bilinear quantifier elimination for $\sigma$-monotone cube specifications ($O(kM^2)$ single-function $\mathrm{P}$-collapse, $\mathrm{NP}$-completeness for coupled unate partial-specification $\mathrm{DEF}_4$/$\mathrm{BLIN}$ vs. $\Sigma^p_2$-completeness for circuit-bounded cube extension and $\Sigma^0_1$-completeness over $\mathbb{Z}, \mathbb{Q}$ via `2611.16130`); proves FRI-IOP (unconditional) and recursive STARK (via `arXiv:2612.12743` in the ROM) verification compression to $\widetilde{O}(M + \mathrm{poly}(\lambda, \log L))$ (certificate size independent of $L$) for finite-box Manin UNSAT, contrasting an exponential $2^{\Omega(n)}$ vs. $\mathrm{poly}(n,\lambda)$ gap on expander-Tseitin $\mathrm{DEF}_4$ with a $\Pi^0_1$ impossibility wall over $\mathbb{Z}^n, \mathbb{Q}^n$; proves an SDT/modular-width elimination hierarchy ($O(2^k kn)$ FPT for $\mathrm{BLIN}_0$, $O(kn^{k+4})$ XP for $\mathrm{BLIN}_{\mathrm{exact}}$, $O(n^2)$ on separable permutations/cographs) contrasted against a prime-padding embedding $\widehat{H}$ establishing $\mathrm{NP}$-completeness on prime interaction graphs; and proves the triangle-clutter Waldschmidt identity $\widehat{\alpha}(J(\mathcal{T}(G))) = \tau^*(G) = \nu^*(G)$ with an explicit $K_5$ obstruction $\mathbf{x}^{\mathbf{1}} \in J^{(3)} \setminus J^3$ ($\alpha/\widehat{\alpha} = 6/5$) and $\mathrm{NP}$-completeness of $\mathcal{M}_\triangle(G,k)$ vs. $\mathrm{P}$ for $\widehat{\alpha}$. Conditionally on `hexagon:2612.00862`: deduces the component-refined integral packing-vs-transversal ceiling $\alpha(J(\mathcal{T}(G))) = \tau(G) \le \frac{81\nu(G) - q}{29}$ and a polynomial-time two-sided LP decision sandwich for $\mathcal{M}_\triangle(G,k)$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00862`. [Package](PartialBooleanSTARKCertificatesSubstitutionTreesAndTuzaManinCrossover/)
<!-- partial-boolean-stark-certificates-substitution-trees-tuza-manin:end -->


<!-- minimum-overlap-vizing-packing-spectral-connectivity-manin:start -->
### MinimumOverlapVizingPackingAndSpectralConnectivityManinCrossover
Crosses mean-preserving subdivisions in Erdős's minimum-overlap problem (`hexagon:2612.00872`), extremal packing profiles for Vizing's domination bound (`hexagon:2612.00871`), asymptotically optimal chord placement for algebraic connectivity on cycles (`arXiv:2612.13631`), and Euler's two-endpoint alternating-sum identity (`arXiv:2612.13144`) with the Manin relaxation, $\{0,1\}$-box integrality, spectral-expansion, and Diophantine hierarchy. Unconditionally: proves the exact $\{0,1\}$-box bilinear min-max form of $M(n)/n$, piecewise linearity of the continuous overlap curve $\Phi_{f_a}$ on $k/m$ grid lags, the exact zero-lag identity $\Phi_{f_{u+\delta}}(0) = \Phi_{f_a}(0) - \frac{1}{mr}\|\delta\|_2^2$, and $\mathrm{P}$-time LP certification of first-order mean-preserving $r$-subdivision descent; proves the fractional Vizing inequality $\gamma_f(G \square H) \ge \gamma_f(G)\gamma_f(H)$ via $A_{G \square H} \le A_G \otimes A_H$, Jacobson–Kinch's $2$-packing bound $\gamma(G \square H) \ge \rho(G)\gamma(H)$, and $\mathrm{NP}$-completeness of deciding $\gamma(G \square K_2) \le k$ on connected split graphs via $\gamma(G \square K_2) = 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$; proves the rank-$1$ Weyl interlacing ceiling $\lambda_2(L_{C_n+F}) \le 4\sin^2(\pi k/n) \le 4\pi^2 k^2/n^2$, exact SDP certification, the necessary $p = \Omega(n)$ chord threshold for $\lambda_2 = \Omega(1)$, and the quantitative treewidth bounds $\mathrm{tw}(C_n+F) \le p+2$ and $\mathrm{tw}(G)+1 \ge \min(\frac{1}{4}, \frac{3\lambda_2}{16\Delta})n$, combining with `arXiv:2612.13631` into a three-regime spectral–CSP trichotomy; and proves Euler's two-endpoint identity $S_N(P) = Q(0) - (-1)^N Q(N)$ separating the Archimedean Abel limit $Q(0)$, odd-$p$-adic limit $2Q(0)$, and even-$p$-adic limit $0$ for all $P \in \mathbb{Q}[x]$ and odd primes $p$, contrasting $\mathrm{P}$-time evaluation against $\Sigma^0_1$-completeness over $\mathbb{Q}$ of parametric Archimedean/$p$-adic endpoint agreement (via `2611.16130`). Conditionally on `hexagon:2612.00872` and `hexagon:2612.00871`: places the local isolated-lag, single-plateau, and multi-plateau refinement obstructions and the extremal split-graph packing-profile / fixed-invariant Cartesian-square blowup obstructions on the $\{0,1\}$-box non-convexity wall. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00872` or `hexagon:2612.00871`. [Package](MinimumOverlapVizingPackingAndSpectralConnectivityManinCrossover/)
<!-- minimum-overlap-vizing-packing-spectral-connectivity-manin:end -->


<!-- characteristic-free-ti-gap-closures:start -->
### CharacteristicFreeTIGapClosures
Closes four characteristic-$2$, characteristic-$3$, and field-extension gaps in the Tensor Isomorphism ($\mathrm{TI}$) literature (`arXiv:1907.00309`, `arXiv:2012.01085`, Agrawal–Saxena STACS 2005/2006): (1) proves unconditional, characteristic-free, root-free $\mathrm{TI}_K$-completeness of **Degree-$d$ Homogeneous Polynomial Equivalence (`d-hPI`)** (including **Cubic Form Equivalence** at $d = 3$) for every fixed $d \ge 3$ over every field $K$ (including $\operatorname{char}(K) \in \{2, 3\}$, $\mathbb{F}_2$, $\mathbb{F}_3$, and $\mathbb{F}_4$), replacing $1/d!$ polarization and $d$-th root extraction by a multi-block colored symmetric-power multiplication ladder (`d-hPI` $\le_P$ `3TI_K`) paired with a single-layer multilinear Hasse–Schmidt differential cubic gadget (`3TI_K` $\le_P$ `d-hPI`); (2) closes the $p = 2$ group isomorphism exclusion of `arXiv:1907.00309` (Main Theorem 1.1(1)) by proving zero-cocycle equivalence between Frattini-elementary class-$2$ (exponent-$4$) $2$-groups ($\Phi(G) \le Z(G)$, $\Phi(G)^2 = 1$) and $\mathbb{F}_2$-quadratic maps $q_G \colon G/\Phi(G) \to \Phi(G)$, reducing $K$-quadratic map equivalence over every field $K$ to `3TI_K`, and proving $\mathrm{TI}_{\mathbb{F}_2}$-completeness of Frattini-elementary class-$2$ matrix $2$-groups in $\mathrm{GL}_n(\mathbb{F}_{2^e})$ in deterministic $\mathrm{poly}(n, r, e)$ time (via Luks 1992); (3) proves $\mathrm{TI}_K$-completeness for exact divided-power degree-$d$ form equivalence on $\Gamma^d(V^*)$ and unmarked isomorphism of succinct Macaulay Gorenstein split local algebras of every fixed socle degree $d \ge 3$ in all characteristics; and (4) partially resolves Open Question 6.2 of `arXiv:1907.00309` via Galois-rigidified field descent `3TI_L` $\le_P$ `3TI_K` for every finite field extension $L/K$, establishing $\mathrm{TI}_{\mathbb{F}_{p^e}} \subseteq \mathrm{TI}_{\mathbb{F}_p}$ (and reducing $\mathbb{F}_{2^e}$ matrix-code and alternating-trilinear equivalence to prime-field $\mathrm{TI}_{\mathbb{F}_2}$). Written proof, not independently audited. [Package](CharacteristicFreeTIGapClosures/)
<!-- characteristic-free-ti-gap-closures:end -->


<!-- field-bases-choice-ellentuck-baire-partition-zeros-manin:start -->
### FieldBasesChoiceEllentuckBaireAndPartitionZerosManinCrossover
Crosses fixed-field Hamel bases and the Axiom of Choice (`arXiv:2612.11596`), functions with the Baire property on Ellentuck cubes (`arXiv:2612.13318`), exact second-order asymptotics for discrete Hardy inequalities in $\ell_p$ (`arXiv:2612.13332`), and large-block set-partition polynomial zeros (`hexagon:2612.00873`) with the Manin algebraic–analytic decidability hierarchy. Unconditionally: proves choice-free effective Weil descent in $\mathrm{ZF}$ for explicit countable/computable field towers ($\mathrm{H10}(L) \le_T \mathrm{H10}(K)$ via a $\Sigma^0_1$ oracle reduction, with $\Sigma^0_1$-completeness for finite totally real extensions via `2611.16130` and `2612.08971`) versus full $\mathrm{AC}$-equivalence in $\mathrm{ZF}$ of uniform global Weil-restriction coordinates $\mathrm{UWR}(K)$ over any fixed field $K$ (via choice-free codimension-$1$ basis extraction on $K \oplus V$ and `arXiv:2612.11596`, plus $\mathrm{ZFA}$ separation from $\mathrm{AC}_2$); proves $\Sigma^1_1$-completeness of sequence-parameterized shift-polynomial systems over $(\mathbb{Z}^\mathbb{N}, S, e_0)$ directly via Cantor pairing, MRDP, and Lagrange four-squares, together with a Ramsey-generic dichotomy and classically continuous finite-lookahead witness extraction on $[\omega]^\omega$ and comeager classical continuity / subcube stabilization on $([\omega]^\omega)^k$ and $([\omega]^\omega)^\omega$ (via Nikodym, Jankov–von Neumann, and `arXiv:2612.13318`); proves $\exists\mathbb{R}$/$\forall\mathbb{R}$ decidability and real-algebraicity of finite-truncation Hardy constants $d_n(p)$ for rational $p > 1$ ($\mathrm{P}$ for $p=2$) alongside the infinite-dimensional $\ell_p$ non-attainment wall and exact stretched-exponential witness-support law $\ln N_p(\varepsilon) = \pi\sqrt{2}(p/(p-1))^{(p+1)/2}\varepsilon^{-1/2}(1+o(1))$ ($\ln N_2(\varepsilon) = (4\pi+o(1))\varepsilon^{-1/2}$ via `arXiv:2612.13332`); and proves $\mathrm{P}$-decidability of real-rootedness and nonreal-root counting via Hermite/Sturm plus a parameterized trichotomy ($\mathrm{P}$ for single polynomials, decidable in $\exists\mathbb{R}$ for nonreal roots of monic $\mathbb{Q}$-families vs. $\Sigma^0_1$-complete for multiple roots over $\mathbb{Q}$ and nonreal roots over $\mathbb{Z}$). Conditionally on `hexagon:2612.00873`: establishes the sharp Sturm/Hermite real-rootedness phase transition for $P_{n,j}(x)$ at $j_{\max}(n) \sim \tfrac{1}{2}W(n)^{3/2} \sim \tfrac{1}{2}(\ln n)^{3/2}$. Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00873`. [Package](FieldBasesChoiceEllentuckBaireAndPartitionZerosManinCrossover/)
<!-- field-bases-choice-ellentuck-baire-partition-zeros-manin:end -->


<!-- quantum-k-theory-string-dilaton-syntomic-chromatic-manin:start -->
### QuantumKTheoryStringDilatonSyntomicAndChromaticManinCrossover
Crosses permutation-equivariant String and Dilaton equations in quantum K-theory (arXiv:2612.09614, Amini-Chou-Herr-Lee), the mod-(p,v_1) syntomic cohomology of ku (arXiv:2612.08918, Schrimpel), H* M_1^1 via Devinatz-Hopkins (arXiv:2612.13530, Peterson-VanKoughnett), and the metric dimension of growing-alphabet Hamming graphs (hexagon:2612.00866, Peng-Wu) with the Manin enumerative, chromatic K-theoretic, and finite-alphabet box hierarchies. Unconditionally, we prove a normal-form dynamic-programming elimination theorem for S_n-equivariant String-Dilaton algebras, a Schur-Weyl state-space compression theorem from r^n and p(n) to Theta(n^{r-1}) with exact unstable-range boundary characterization, #P-completeness of projective F_2-point counting on degree-<=2 intersections vs. Sigma^0_1-completeness of H10(Q) (arXiv:2611.16130), zero-extension-ambiguity dimension computability under E_2-collapse, stable-homotopy blindness of all generalized (co)homology theories (including ku, K(1), BP) to finitely presented acyclic groups with Sigma^0_1-complete word problem, and sharp pigeonhole/constructive bounds A - 1 <= beta <= sum(a_i - 1) + 1[min a_i = 2] for finite-alphabet Manin box Hamming resolving sets. Modulo arXiv:2612.09614, all-genus permutation-equivariant String/Dilaton descendants reduce effectively to reduced correlators (and are computable in genus 0 on P^r and smooth toric Fano targets); modulo arXiv:2612.08918 and arXiv:2612.13530, dim_{F_p} V(1)_n K(ku_p^) (for all odd primes p >= 3, closing p = 3) and dim_{F_p} H^s(M_1^1)_t are uniformly effectively computable. Conditional on hexagon:2612.00866, 4-variable boxes exhibit an exact dominant-alphabet collapse to beta = A - 1 at A >= 2v + 1 with diagonal rate 32a/19, and fixed-dimension boxes saturate the 2a barrier super-exponentially at rate 2 - c_d = d^{-Theta(d)}. Informal written proof, not independently audited; unconditional except where marked conditional on hexagon:2612.00866. [Package](QuantumKTheoryStringDilatonSyntomicAndChromaticManinCrossover/)
<!-- quantum-k-theory-string-dilaton-syntomic-chromatic-manin:end -->


<!-- seifert-open-books-lipschitz-contact-stereographic-manin:start -->
### SeifertOpenBooksLipschitzContactAndStereographicManinCrossover
Crosses three refereed-track arXiv preprints (`arXiv:2612.11957` by Eric Stenhede, `arXiv:2612.12231` by Stefan Matijević, and `arXiv:2612.13180` by Ritwick Maity) with Seifert/Brieskorn 3-manifold decidability, piecewise-linear vs. smooth contact-dynamical decidability, and rational-point compactification of $\mathrm{H10}(\mathbb{Q})$. Unconditionally (modulo the cited arXiv preprints and house facts): proves an exact open-book homology surjection $\mathbb{Z}^{2h+r-1} \twoheadrightarrow H_1(Y;\mathbb{Z})$ forcing linear binding-number growth $b^{(1)} \ge 2g - 1$ (and $\ge 2g$ for Boothby–Wang $M(g;-m)$, $m \ge 2$) under Stenhede's genus-one collapse, together with a sharp support-genus $0 \mid 1$ Stein-filling Euler-characteristic wall, monodromy-entropy decoupling, and polynomial-time Seifert-invariant certification; proves exact constant facet Reeb vectors $R_j = \frac{2}{c_j}J_0 n_j$, **Itinerary Action Rigidity** ($A(\sigma) \in \mathbb{Q}_{>0}$ constant on each itinerary), LP-decidability of bounded-length polyhedral Reeb orbits, $\mathcal{A}_{\mathrm{fin}}(\partial P) \subset \mathbb{Q}_{>0}$, computability/rationality of $c_{\mathrm{EHZ}}(P) \in \mathbb{Q}_{>0}$, and a four-regime contact-dynamical separation culminating in continuous rational-polytope approximation of transcendental ellipsoid capacities $c_{\mathrm{EHZ}}(E) = \pi a_1$; and proves exact chordal-distance density $\rho_\sigma(w) = \frac{2}{1+\|w\|^2}$, the sharp logarithmic height window $h(w) - \log 2 \le h(\sigma(w)) \le 2h(w) + \log(e+1)$, the $a, b \in \mathbb{Q}(i)$ criterion for conformal $\mathrm{H10}(\mathbb{Q})$-compactifications in $\mathbb{R}^3$, a Gauss-curvature obstruction forbidding constant density on $U \subset \mathbb{R}^2 \to S^2$, and a Lindemann–Weierstrass obstruction showing $|\pi(\mathbb{Q}) \cap S^1(\mathbb{Q})| \le 1$ for every $C^1$ constant-density map $\mathbb{R} \to S^1$ with $c \in \mathbb{Q}_{>0}$. Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts. [Package](SeifertOpenBooksLipschitzContactAndStereographicManinCrossover/)
<!-- seifert-open-books-lipschitz-contact-stereographic-manin:end -->


<!-- topology-by-example-open-problems:start -->
### Topology by Example open problems (informal proofs and audits)

- [Overview and scorecard](TopologyByExampleOpenProblems/README.md) summarizes four audited investigations of open problems from Topology by Example.
- [Vietoris zero multi-selections on compact Hausdorff spaces](TopologyByExampleOpenProblems/TBE_OP_4514_4515_VietorisZeroMultiSelection.md) proves TBE-OP-4514 (`GutevCompactContZeroMultiSelectionOrdinal`) in ZFC and refutes TBE-OP-4515 (`GutevCompactUscZeroMultiSelectionOrdinal`) in ZFC.
- [Division ring topologies without coarser division ring topologies](TopologyByExampleOpenProblems/TBE_OP_4174_DivisionRingCoarserTopology.md) refutes TBE-OP-4174 (`DivisionRingTopologyCoarserDivisionRingTopology`, Arnautov's Problem 3.8) in ZFC via a Malcev–Neumann division ring and prefix-free code construction.
- [Countable dispersion sets in metrizable biconnected spaces](TopologyByExampleOpenProblems/TBE_OP_4858_4853_MetrizableBiconnectedDispersion.md) proves TBE-OP-4858 (`SharpnessSeparableBiconnectedCountableDispersionSet`) is independent of ZFC (`CH` vs. `MA + (𝔠 = ℵ₂)`) and documents the non-ccc obstruction for TBE-OP-4853.
- [Homotopically unstable points in metric spaces](TopologyByExampleOpenProblems/TBE_OP_4673_4674_HomotopicallyUnstableAudit.md) audits TBE-OP-4673 and TBE-OP-4674, proving the reverse implication in all metric spaces and refuting Kuperberg's intermediate condition `(A+)` on a non-locally-compact $\ell^2$ space.
<!-- topology-by-example-open-problems:end -->


<!-- mumford-square-torelli-cm-algebraicity:start -->
### MumfordSquareTorelliAndCMAlgebraicity
Establishes four theorems on Galluzzi's exceptional rational $(2,2)$ Hodge classes on powers of Mumford-type abelian fourfolds (Mumford 1969; Galluzzi 2000) following Markman's 2025 proof of the Hodge Conjecture for all abelian fourfolds (`arXiv:2502.03415`) and the explicit genus-$4$ Torelli–Shimura curve models of Bouchet, Hanselman, Pieper, and Schiavone (`arXiv:2510.00093`): (1) proves the real Hodge splitting $H^2(A_t, \mathbb{R}) = \mathbb{R}\theta \oplus W_1 \oplus W_2 \oplus W_3$ into types $(0,9,0)$, $(3,3,3)$, $(3,3,3)$, proves via odd-$E_0$-degree vanishing on $A_{\tau_0} \sim E_0 \times B_0$ that $\mathrm{Sym}^2 \mathrm{NS}(A_{\tau_0}^2)$ ($\dim = 100$ inside $\dim \mathrm{Hdg}^2(A_{\tau_0}^2) = 132$) has trivial intersection with Galluzzi's $2$-dimensional space $\Gamma_{\mathrm{Gal}}(A_{\tau_0}^2)$, and deduces from Mukai's exponential Chern-character theorem that no linear combination of semi-homogeneous vector bundles on $A_{\tau_0}^2$ can realize any nonzero class in $\Gamma_{\mathrm{Gal}}$; (2) proves via $3$-cube antipodal-pair character geometry that for every $m \ge 1$ and every CM point $\tau_0 \in S$ of any Mumford-type Shimura curve, $\mathrm{Hdg}^2(A_{\tau_0}^m, \mathbb{Q})$ is generated over $\mathbb{Q}$ by $\mathrm{Sym}^2 \mathrm{NS}(A_{\tau_0}^m)_{\mathbb{Q}}$ and $\mathrm{Hom}_{\mathbb{Q}}(A_{\tau_0}^m, A_{\tau_0})$-pullbacks of $\mathrm{Hdg}^2(A_{\tau_0}, \mathbb{Q})$, establishing (modulo Markman's fourfold theorem `arXiv:2502.03415`) the **full codimension-$2$ Hodge Conjecture for $A_{\tau_0}^m$ ($m \ge 1$)** at all CM fibers (and dense CM algebraicity of Galluzzi's classes across $S$); (3) proves for any Mumford-type Shimura curve in the genus-$4$ Torelli locus (`arXiv:2510.00093`) that $\gamma_t \in \Gamma_{\mathrm{Gal}}(A_t^2)$ is algebraic on the $8$-fold $A_t^2$ iff $\iota_t^*(\gamma_t)$ is algebraic on the $4$-fold $Y_t = \mathrm{Sym}^2(C_t)^2$, and that self-dualizing zero-rank perfect CM complexes on $Y_{\tau_0}$ achieves $\mathrm{ch}(\mathcal{E}_0) = (0, 0, \tilde{\gamma}_{\tau_0}, 0, c_4[\mathrm{pt}])$ and total Gauss–Manin horizontality $\nabla_{\mathrm{GM}}(v(\mathcal{E}_0)) = 0$ in all degrees; and (4) proves via Schur's lemma that the intersection pairing on $(\tilde{g}_1, \tilde{g}_2)$ on $Y_t$ is $9\,C_{A_2} = \bigl(\begin{smallmatrix}18 & -9 \\ -9 & 18\end{smallmatrix}\bigr)$, deduces from $\int_{Y_t} \tilde{\gamma}_t \wedge H_Y^2 = 0$ and Simpson's Bogomolov equality theorem that no uncushioned slope-semistable torsion-free sheaf can realize $\tilde{\gamma}_t$, and proves at the cyclotomic CM fiber $L = \mathbb{Q}(\zeta_7)$ that $H^{0,2}(A_{\tau_7}^2)^{\mathbb{Z}/7\mathbb{Z} \times (\mathbb{Z}/2\mathbb{Z})^2} = 0$ fiberwise while the Kodaira–Spencer shift $+5 \pmod 7$ moves $k$-th order orbifold obstructions to weight $5k \pmod 7$. Written proof, not independently audited; Theorems 2.1 and 3.1 are modulo the explicitly cited results of `arXiv:2502.03415` and `arXiv:2510.00093`. [Package](MumfordSquareTorelliAndCMAlgebraicity/)
<!-- mumford-square-torelli-cm-algebraicity:end -->


<!-- frobenius-stable-equations-have-fone-points:start -->
- [FrobeniusStableEquationsHaveFOnePoints](FrobeniusStableEquationsHaveFOnePoints/) — a closed system stable under one power map x ↦ x^m has a rational point iff it has an F₁-point (coordinates in μ ∪ {0}); NP-complete over Z, finite Λ-rings always have Λ-points, and the Connes–Consani square HZ ∧_S HZ has exactly the complexity of H10(Z)
<!-- frobenius-stable-equations-have-fone-points:end -->


<!-- weak-width-three-promise-cspdegree-and-symmetry-crossover:start -->
- [WeakWidthThreePromiseCSPDegreeAndSymmetryCrossover](WeakWidthThreePromiseCSPDegreeAndSymmetryCrossover/) — Boolean weak-width-three promise CSPs with bounded F₂-degree are constant, exactly affine (⊕L-complete, outside FPC, linear SoS/Sherali–Adams degree and counting width), or NP-complete; plus a complexity-class map of the tractable rows, sr ≤ 12·epr for cubic polars, and uniform NP-completeness of every box-to-Z relaxation of Manin systems.
<!-- weak-width-three-promise-cspdegree-and-symmetry-crossover:end -->


<!-- kronecker-squares-and-four-by-four-permanent-ranks:start -->
- [KroneckerSquaresAndFourByFourPermanentRanks](KroneckerSquaresAndFourByFourPermanentRanks/) — Kronecker-square transfer of the 4×4 coefficient-tensor bound 52: the x1x2x3x4 tensor has ordinary border rank exactly 8 (char 0, 3), perm_4 has border product rank 7 or 8 and Waring rank in [52, 64], and improved n×n bounds.
<!-- kronecker-squares-and-four-by-four-permanent-ranks:end -->


<!-- hasse-barrier-and-uniformity-for-few-unknown-definitions:start -->
- [HasseBarrierAndUniformityForFewUnknownDefinitions](HasseBarrierAndUniformityForFewUnknownDefinitions/) — Q\Z needs 2 to 4 unknowns, no single quadratic or Hasse-principle family defines K\O_S, and no polynomial defines Z or K\O_K uniformly across number fields or totally real fields.
<!-- hasse-barrier-and-uniformity-for-few-unknown-definitions:end -->


<!-- lines-on-complete-intersections:start -->
- [LinesOnCompleteIntersections](LinesOnCompleteIntersections/) — Every projective scheme is the scheme of lines of a smooth complete intersection of any codimension; cones of lines exist only in codimension one; degree < dimension forces dim F ≥ dim X (via Barth–Ionescu, sharp); rational lines on codimension-c complete intersections are undecidable.
<!-- lines-on-complete-intersections:end -->


<!-- curve-layer-moving-invariants-and-brauer-finiteness:start -->
**CurveLayerMovingInvariantsAndBrauerFiniteness**: Hilbert's tenth problem restricted to curves over a number field or over C(t) is Turing-equivalent to computing two moving invariants, Mordell-Weil ranks and the finite sets of points on curves of genus at least 2; over C(t) it is equivalent to computing Picard numbers of elliptic surfaces and is decidable unconditionally over rational and K3 elliptic surfaces, although Sha is infinite there. In every case the decisive hypothesis is finiteness of a Brauer group one level below the field (Sha over O_K, Br over F_q, Galois-invariant Br over the number field of definition). Informal, not independently audited.
<!-- curve-layer-moving-invariants-and-brauer-finiteness:end -->


<!-- unconditional-genus-one-decidability-over-ct:start -->
- [UnconditionalGenusOneDecidabilityOverCt](UnconditionalGenusOneDecidabilityOverCt/) — Genus-one H10 over C(t) is unconditionally decidable for chi <= 2 (Hasse principle exactly for chi <= 1) and on the Tate locus (isotrivial, Delsarte, Berger-type families of unbounded chi); in general G1 is Turing-equivalent to the c.e. set {rho >= m}.
<!-- unconditional-genus-one-decidability-over-ct:end -->


<!-- hilbert-tenth-for-curves-over-ct-and-picard-numbers:start -->
- [HilbertTenthForCurvesOverCtAndPicardNumbers](HilbertTenthForCurvesOverCtAndPicardNumbers/) — Hilbert's tenth problem over ℂ(t) restricted to curves is truth-table equivalent to computing Picard numbers of Weierstrass elliptic surfaces over ℚ̄, and is unconditionally decidable when all Jacobian surfaces are constant, rational or K3.
<!-- hilbert-tenth-for-curves-over-ct-and-picard-numbers:end -->


<!-- mazur-conjecture-fails-for-smooth-projective-varieties:start -->
- [MazurConjectureFailsForSmoothProjectiveVarieties](MazurConjectureFailsForSmoothProjectiveVarieties/) — Using Bhargava–Burungale and Poonen 2009, a smooth projective geometrically integral X/ℚ with X(ℚ) Zariski dense inside one real component C whose rational closure has continuum many components, with matching Cantor limit sets at every prime and adelically.
<!-- mazur-conjecture-fails-for-smooth-projective-varieties:end -->


<!-- where-mazur-conjecture-survives:start -->
- [WhereMazurConjectureSurvives](WhereMazurConjectureSurvives/) — Classes where Mazur's finiteness (or density) of real components of rational points is a theorem, birational invariance of the density form, and the forced shape of counterexamples after Bhargava–Burungale.
<!-- where-mazur-conjecture-survives:end -->


<!-- existential-transmission-theorem:start -->
### ExistentialTransmissionTheorem

A meta-theorem for positive-existential (Diophantine) theories of arbitrary first-order structures. Transmission: a pe-interpretation of an infinite f.g. commutative unital ring gives H10(R) as a lower bound, for every structure (Koymans–Pagano). Creation: a rank-2 pe-definable abelian group plus the cyclic-membership read-out v in Zu (the "two keys") is equivalent to pe-interpreting (Z,+,×); this is the Büchi–Senger trick in general form. Necessity fails in general: a computable, stable unary algebra generated by one element has a Sigma^0_1-complete pe theory but interprets no ring. Necessity holds for rings f.g. as abelian groups, for all f.g. commutative rings in every characteristic, for f.g. nilpotent groups and for polycyclic-by-finite groups with a power predicate. Corollary: equations with a variable-base power constraint x in <y> are Sigma^0_1-hard in every group containing Z^2. AUDITED 2026-12-10 (internal adversarial re-derivation, not human-reviewed). No main theorem is refuted. The NIP remark is false, Theorem 5.2 needs "unital", and gaps in the Th_∃+ vs D(A) step and the parameters are repaired. Q1 is answered via Demeyer. NIP is not a tame class for the equivalence. See AUDIT.md. [Package](ExistentialTransmissionTheorem/)
<!-- existential-transmission-theorem:end -->


<!-- fixed-object-universality-for-decision-problems:start -->
Fixed-object universality for decision problems: a marked decision problem with a pinned bilinear interface (an integral pairing with both arguments unknown, right sides entering the marking linearly) has one fixed object whose answer sets, as one integer marking varies, are exactly all c.e. sets, with exact index-set complexities (finite Σ⁰₂, cofinite Σ⁰₃, Turing-complete Σ⁰₄) for questions about that one object; affine interfaces never suffice (answer sets are cosets or semilinear). Instances: one fixed CW pair for homotopy extension, cross-Gram realisation in a fixed unimodular lattice (complete data decidable, partial data universal), integer matrix completion (rank 1 decidable, rank 3 universal with one fixed pattern), and a fixed rational weak plane configuration with two cross-ratios (corrected 2026-12-10: proved in full for weak configurations; matroid form open). Informal, not independently audited.
<!-- fixed-object-universality-for-decision-problems:end -->


<!-- effective-finiteness-versus-effectivity-for-diophantine-sets:start -->
**EffectiveFinitenessVersusEffectivityForDiophantineSets**: for puncture-closed classes of finite Diophantine sets (rational points on curves of genus at least 2, integral points on affine curves, subvarieties of abelian varieties) deciding non-emptiness is equivalent to an effective height bound, so effective Mordell is the decision problem for punctured curves; an effective bound on the number of solutions (Bombieri-Vojta-Remond) only gives computability with a bounded number of mind changes, and Matiyasevich's single-fold exponential Diophantine representations show that counting can never be upgraded to effectivity by a general argument. Informal, not independently audited.
<!-- effective-finiteness-versus-effectivity-for-diophantine-sets:end -->


<!-- no-dichotomy-for-bounded-existential-problems:start -->
**NoDichotomyForBoundedExistentialProblems** — For structures in a finite language with a polynomially coded bounding device, bounded existential problems realise every conjunction-closed NP degree exactly (A ↦ A^∧, e.g. SAT, graph isomorphism), so a P/NP-complete dichotomy for them is equivalent to P = NP; with slices of linear size it fails under a double-exponential time hypothesis. Finite devices recover the Larose–Zádori/Bulatov–Zhuk dichotomy. Informal, not independently audited.
<!-- no-dichotomy-for-bounded-existential-problems:end -->


<!-- supersymmetric-brane-spectra-are-decidable:start -->
- [SupersymmetricBraneSpectraAreDecidable](SupersymmetricBraneSpectraAreDecidable/) — SUSY chiral-spectrum realisability on T⁶/(ℤ₂×ℤ₂) is decidable with an explicit degree-7 bound and LP moduli; non-SUSY bounded wrapping is NP-complete on T⁶/ΩR.
<!-- supersymmetric-brane-spectra-are-decidable:end -->


<!-- locally-finite-congruence-modular-dichotomy:start -->
**LocallyFiniteCongruenceModularDichotomy** — Bounded equations over a locally finite algebra in a congruence-modular variety (groups, rings, modules, quasigroups, loops, lattices), with growing finite subalgebras as the device, are in P if the algebra is abelian (affine) and NP-complete otherwise, independently of the device; this extends Larose–Zádori from finite to infinite locally finite algebras. Box devices on f.g. abelian groups are NP-complete while the unbounded problem is in P, because the box slice loses the compatible Mal'cev operation x − y + z. Informal, not independently audited.
<!-- locally-finite-congruence-modular-dichotomy:end -->


<!-- rigidity-of-intersecting-brane-spectra-on-the-torus:start -->
- [RigidityOfIntersectingBraneSpectraOnTheTorus](RigidityOfIntersectingBraneSpectraOnTheTorus/) — Factorizable D6-brane spectra on T⁶/ΩR and T⁶/(Z2×Z2) are complete Gram data: bounded-hub rigidity, torus decoupling, triangle finiteness, and a transfer theorem making factorizability free in the hypercharge model; undecidability open.
<!-- rigidity-of-intersecting-brane-spectra-on-the-torus:end -->


<!-- commutator-interface-for-group-equations:start -->
The commutator interface for equations in groups: in class-two nilpotent groups commutator systems with central right sides are exactly linear systems in values of the bilinear commutator map, so fixed-object universality transfers: one fixed system over the Heisenberg group H_3(Z) has, as two exponents of the central generator vary, exactly the c.e. sets as answer sets (self-contained proof), and the same holds in every class-two group with infinite commutator subgroup; in virtually abelian groups every fixed-system answer set is semilinear. Dichotomy for class at most two; single equations in H_3(Z) are decidable (Duchin-Liang-Shapiro), so universality needs systems; conjectures for higher class and metabelian groups. Informal, not independently audited.
<!-- commutator-interface-for-group-equations:end -->


<!-- curve-layer-tower-law-for-function-fields:start -->
**CurveLayerTowerLawForFunctionFields**: for every computable field k of characteristic 0, Hilbert's tenth problem restricted to curves over k(t) reduces to the same problem over k (constant curves) plus Picard numbers of elliptic surfaces over k (non-constant curves), with equivalence when k is algebraically closed; iterating along k(t_1,...,t_n) adds one Neron-Severi oracle per step. Unconditional decision over Q(t) for non-isotrivial curves of genus at least 2 and for genus-one curves with rational or K3 Jacobian surface; modulo Tate, Sha-finiteness and effective Mordell, the undecidability theorems of Denef (Q(t)) and Kim-Roush (C(t_1,t_2)) are carried only by varieties of dimension at least 2. Informal, not independently audited.
<!-- curve-layer-tower-law-for-function-fields:end -->


<!-- unital-hardness-for-bounded-equations:start -->
**UnitalHardnessForBoundedEquations** — One polynomial-time map from 3-CNF to systems of noncommutative polynomial equations works for every ring with 1 ≠ 0 at once (idempotents, complements and a commuting test, then a residue field): satisfying assignments give {0,1}-solutions and any solution in any nonzero ring gives a satisfying assignment. So no nonzero unital ring has a polynomial-time bounded existential problem under any device, and for rings the P/NP-complete question reduces to certificate length; the same holds for zero-sum-free semirings without zero divisors (tropical, 𝔹[G], N). Informal, not independently audited.
<!-- unital-hardness-for-bounded-equations:end -->


<!-- residue-groups-and-differential-undecidability:start -->
### ResidueGroupsAndDifferentialUndecidability

For a differential field (F, d) of characteristic 0, the residue group {n constant : dy/y = n/s solvable in F^x} is pe-definable. Constants transmit their existential theory. A residue group that is a ring creates undecidability (Z or Z[1/S]: MRDP / Koymans–Pagano; Q: Bhargava–Burungale). Computed cases: K(t) for every K of char 0 (Sigma^0_1-hard, parameter-free), K((t)) (contrast with Denef–Lipshitz decidability for power series), Puiseux series and the algebraically closed field K(t)^alg (residue group Q, Sigma^0_1-hard without parameters), and meromorphic functions on C with d/dz (Sigma^0_1-hard without parameters). Boundary: in DCF_0, transseries and Liouville-closed H-fields the residue group equals the constants, matching the classical decidable cases. q-difference fields have multiplicative residue group q^Z (rank-1 regime, open). Written proof, not independently audited. [Package](ResidueGroupsAndDifferentialUndecidability/)
<!-- residue-groups-and-differential-undecidability:end -->


<!-- transcending-the-manin-programme:start -->
**TranscendingTheManinProgramme** (index): general theorems that take the Manin / Hilbert-tenth programme outward: an existential transmission theorem for arbitrary structures; fixed-object universality for decision problems with a bilinear interface (class-two nilpotent groups, arbitrary commutative rings, height pairings on one rational elliptic surface); the failure of a general bounded P / NP-complete dichotomy, unital hardness for every nonzero ring, and dichotomies for locally finite congruence-modular algebras and monoids (commutative Clifford = tractable); residue groups and the cokernel of σ − 1 as the source of undecidability in differential and difference fields; large fields create undecidability only through residue fields, PAC fields only import; rank-two matrix completion decidable over the integers and equivalent to H10 over fields; completion and henselization reduce H10 to the residue field in every characteristic, and at closed points of arithmetic schemes (finite residue fields, e.g. Z_p[[x]]) it is decidable with computable Artin functions; Weil restriction makes H10 monotone, with drops of arbitrary size for PAC fields; bounded equations are NP-hard in every infinite f.g. group at fixed radius, succinct affine problems are residuosity problems, and generic decidability depends on the distribution, not the structure; fixed-object universality for strict matroids (cross-ratio spectra = Diophantine sets); non-henselian ample fields with undecidable existential theory; commutative nilpotent semigroups already NP-complete; translation equations in groups as center problems; rank-two completion over S-integers tied to SL_2(Z[1/p]); and on the arithmetic side the curve layer of Hilbert's tenth problem as moving invariants (ranks, Faltings sets, Picard numbers) over number fields, C(t) and global function fields, with a tower law and a decision = effectivity law. Commits, statuses, how the theorems fit together, top conjectures, closing status (run finished). Informal, not independently audited.
<!-- transcending-the-manin-programme:end -->


<!-- bilinear-interfaces-over-arbitrary-rings:start -->
Bilinear interfaces over arbitrary rings: for every commutative ring R, the answer sets of fixed systems in values of the standard pairing on R^r (one-term already for r at least 3) are exactly the Diophantine subsets of R^m, so fixed-pattern universality over R is equivalent to Hilbert's tenth problem over R (universal over Z, Q, O_K; decidable over R, C, Q_p; open over C(t)). In contrast, integral discrete invariants of objects over C(t) are universal: on the elliptic curve y^2 = x^3 + t^5 + 1 (Mordell-Weil lattice E8) prescribed partial height pairings of points, equivalently intersection data of sections on one rational elliptic surface, realise every c.e. set with one fixed pattern; complete data are decidable; same for a K3 surface with NS = U + 2E8(-1). Informal, not independently audited.
<!-- bilinear-interfaces-over-arbitrary-rings:end -->


<!-- clifford-monoids-are-the-tractable-monoids:start -->
**CliffordMonoidsAreTheTractableMonoids** — Tesson's finite-monoid dichotomy made concrete, uniform and infinite: the tractable pseudovariety is exactly the commutative Clifford monoids (semilattices of abelian groups); systems over them are solved uniformly in the table size (arc consistency for the least component vector, justified by closure of solutions under idempotent component solutions, then Smith normal form); and bounded equations over a locally finite monoid with finite submonoids as device are in P iff it is commutative Clifford, NP-complete otherwise. (N,+) is NP-complete without any device, (Z,+) is in P. Informal, not independently audited.
<!-- clifford-monoids-are-the-tractable-monoids:end -->


<!-- explicit-smooth-projective-counterexample-to-mazur:start -->
- [ExplicitSmoothProjectiveCounterexampleToMazur](ExplicitSmoothProjectiveCounterexampleToMazur/) — From any Diophantine definition of Z with m witnesses, explicit equations of a smooth projective variety of dimension m+3 whose real closure of rational points has infinitely many components (one Châtelet bundle kills the whole boundary); dense version in dim V+2; Poonen's (n+2)-fold question answered.
<!-- explicit-smooth-projective-counterexample-to-mazur:end -->


<!-- curve-layer-over-global-function-fields:start -->
**CurveLayerOverGlobalFunctionFields**: over every global function field, Hilbert's tenth problem restricted to curves is Turing-equivalent to computing Mordell-Weil ranks, uniformly (in genus at least 2 for non-isotrivial curves, modulo effectivity of the characteristic-p height bound, which Szpiro proved in explicit form as reported by Voloch and by Pacheco-Pazuki; original formula unread). Points on isotrivial curves of genus at least 2 form a finite set plus finitely many full Frobenius orbits and are decided unconditionally (revised 2026-12-10: corrected orbit argument). Ranks are computable exactly where the Tate conjecture for the elliptic surface holds (all isotrivial curves, rational and K3 surfaces, Ulmer's curves), so modulo Tate for elliptic surfaces over finite fields the known undecidability of H10 over global function fields is carried only by varieties of dimension at least 2. Informal, not independently audited.
<!-- curve-layer-over-global-function-fields:end -->


<!-- large-fields-and-the-second-key:start -->
### LargeFieldsAndTheSecondKey

Are large fields exactly the fields where existential undecidability cannot be created? Not as stated. The large field k((t)) pe-interprets its residue field with the parameter t (valuation ring = {x : 1 + t x^2 is a square}). So Q((t)) interprets (Z,+,x) existentially by Bhargava–Burungale, and its existential theory with t is Sigma^0_1-complete. With the Anscombe–Fehm existential AKE principle, transmission from the residue field is exact. PAC fields only import: the existential theory of a PAC field is Turing-equivalent to its root data, uniformly in the parameters. Bounded PAC fields interpret no arithmetic, and NIP large fields interpret none either. Corrected conjecture: in a large field, existential undecidability comes only from residue fields of definable henselian valuations and from root data. Written proof, not independently audited. [Package](LargeFieldsAndTheSecondKey/)
<!-- large-fields-and-the-second-key:end -->


<!-- prior-art-and-synthesis-mazur-topology-of-rational-points:start -->
- [PriorArtAndSynthesisMazurTopologyOfRationalPoints](PriorArtAndSynthesisMazurTopologyOfRationalPoints/) — Mazur's conjectures and Poonen 2009 Thm 1.3 quoted at source; the smooth projective failure of Mazur's finiteness conjecture (continuum many components in one real component) is not in print, proved here from Bhargava–Burungale, with a 25-row synthesis table of what is proved, false, conditional and open.
<!-- prior-art-and-synthesis-mazur-topology-of-rational-points:end -->


<!-- rank-two-integer-matrix-completion-is-decidable:start -->
Integer matrix completion of rank at most two is decidable: a partial integer matrix has an integer completion of rank at most 2 iff a system of equations with rational constraints over the virtually free group SL_2(Z) is solvable for one of finitely many guesses (prescribed determinants of primitive vectors become prescribed lower-left entries of A^{-1}B, a rational subset), hence decidable by Diekert-Elder (arXiv 1701.03297, Thm 14.2, checked: covers Boolean formulas, so systems and inequations; exact rank 2 also decidable) / Lohrey-Senizergues. Over Q the same problem is undecidable (RankTwoRationalMatrixCompletionIsUndecidable). With Shitov's rank-3 undecidability this fixes the exact threshold (rank 1, 2 decidable; rank 3 undecidable, with one fixed pattern universal), and shows that for rank-2 integral pairings one-term systems are decidable while two-term systems are universal. Corollaries for the hyperbolic plane and single-commutator equations in the Heisenberg group. Informal, not independently audited.
<!-- rank-two-integer-matrix-completion-is-decidable:end -->


<!-- chiral-spectrum-undecidability-on-every-compactification:start -->
- [ChiralSpectrumUndecidabilityOnEveryCompactification](ChiralSpectrumUndecidabilityOnEveryCompactification/) — On a fixed orientifold with arbitrary integral 3-cycles, full chiral spectra are decidable (rank-b3/2 case on every lattice; all cases for b3 <= 4), while partial spectra are Sigma01-complete once b3 >= 6.
<!-- chiral-spectrum-undecidability-on-every-compactification:end -->


<!-- prior-art-and-rules-for-brane-landscape-decidability:start -->
- [PriorArtAndRulesForBraneLandscapeDecidability](PriorArtAndRulesForBraneLandscapeDecidability/) — On a fixed orientifold the full chiral spectrum is a complete bilinear pattern, so D6-brane spectrum realisability with arbitrary integral classes is decidable, SUSY on T⁶/ΩR is trivial and Douglas–Taylor finiteness is effective; exact model-building rules and prior art.
<!-- prior-art-and-rules-for-brane-landscape-decidability:end -->


<!-- functional-universality-for-bounded-equations:start -->
**FunctionalUniversalityForBoundedEquations** — Bounded equation solving stays universal in a purely functional language: for every language A there is a mono-unary algebra (one operation g with g∘g constant) and a semigroup nilpotent of class 3 (hence locally finite), each with a device of finite subalgebras, whose bounded problem is equivalent to the conjunctive closure of A. Membership is encoded by preimages, which equations can assert but never deny. Consequences: the P / NP-complete dichotomy fails inside both classes unless P = NP; every finite slice is tractable while the union is not; and adjoining an identity element makes the semigroup NP-complete, so for locally finite semigroups the identity is exactly the switch between dichotomy and universality. Informal, not independently audited.
<!-- functional-universality-for-bounded-equations:end -->


<!-- rank-two-rational-matrix-completion-is-undecidable:start -->
Rational matrix completion of rank two is undecidable: over any field K of characteristic not 2, rank-at-most-2 completion of a partial matrix is equivalent (many-one one way, disjunctive truth-table the other) to solving polynomial systems over K. A completion is a configuration of points on the projective line with prescribed multi-ratios around the cycles of the pattern graph; 4- and 8-cycles through infinity encode dilations and multiplication. Hence undecidable over Q (Bhargava-Burungale), totally real fields, Q(t), R(t), F_q(t) (q odd), while integer rank-2 completion is decidable: rank two is exactly where integer and rational low-rank completion separate. Update: generic auxiliary points remove the case split, giving a polynomial-time many-one equivalence, Exists-R-completeness over R, and one fixed rational pattern with two varying entries whose answer sets are exactly the c.e. sets. Corollaries: single-commutator systems in H_3(Q) undecidable (decidable in H_3(Z)); rational cross-Gram data of the hyperbolic plane undecidable. Informal, not independently audited.
<!-- rank-two-rational-matrix-completion-is-undecidable:end -->


<!-- difference-fields-of-rational-functions-interpret-arithmetic:start -->
**[DifferenceFieldsOfRationalFunctionsInterpretArithmetic](DifferenceFieldsOfRationalFunctionsInterpretArithmetic/)**: Let K have characteristic 0 and let q have infinite order.
- **The q-difference field** (K(t), t ↦ qt) positive-existentially defines N among its constants, without parameters.
- **Laurent series.** The same holds for (K((t)), σ_q) and for convergent Laurent series with |q| ≠ 1, via a ratio of two constant terms.
- **Undecidability.** Hence their existential theories are Σ⁰₁-hard, and solvability of nonlinear q-difference systems in rational functions is undecidable.
- **The read-out** is the cokernel of σ − 1, namely the constant term. The multiplicative residue group q^Z is not enough: its induced structure is decidable, and linear q-difference parameter problems are reported decidable (Abramov).
- **The shift field** (K(t), t ↦ t + 1) defines Z both through orbit residue sums and multiplicatively. Its undecidability is prior art (Abramov 2010, linear difference equations with parameters).
- **Boundary.** ACFA, where σ − 1 is onto, is the decidable boundary.

Informal, not independently audited.
<!-- difference-fields-of-rational-functions-interpret-arithmetic:end -->


<!-- completion-collapse-and-weil-restriction:start -->
**CompletionCollapseAndWeilRestriction**: for every field k and every n, solvability of polynomial systems over the formal power series ring k[[x_1,...,x_n]] or the algebraic power series ring (with the variables as parameters) is Turing equivalent to Hilbert's tenth problem over k by one algorithm for all fields of every characteristic (Artin 1969, Theorems 1.10 and 6.1), and many-one equivalent given Lascar's recursive Artin function; so H10 over k[x] is undecidable (Denef) but becomes decidable after henselization or completion whenever it is decidable over k, including F_q[[x]] unconditionally for systems of equations. The local Diophantine problem at a closed point of any variety is equivalent to H10 of the residue field, and Weil restriction gives H10(S) <= H10(R) for finite free extensions, with equality when R is Diophantine in S (rings of integers via Koymans-Pagano; H10(C(t)) <= H10(R(t))). Informal, not independently audited.
<!-- completion-collapse-and-weil-restriction:end -->


<!-- fixed-radius-hardness-for-group-equations:start -->
**FixedRadiusHardnessForGroupEquations** — Bounded equation solving is NP-hard in every infinite finitely generated group, for every finite generating set, at every fixed radius N ≥ 1 of the word metric. Every polymorphism of the ball (with its partial multiplication and constants) is a commuting factorisation of the group. Revised version adds a subgroup dichotomy: for any finite window D ∋ 1 in any group, the slice CSP is polynomial iff D is an abelian subgroup and NP-complete otherwise (proof via Barto–Kozik cyclic polymorphisms: all factors coincide, no character to Z survives p-th roots, and the p-fold sumset stabilises to a subgroup). Recovers Goldmann–Russell and the box case for abelian groups; settles finite abelian groups below the diameter. Citation of the hardness criterion corrected to the relational form. Informal, not independently audited.
<!-- fixed-radius-hardness-for-group-equations:end -->


<!-- quadratic-extensions-can-erase-undecidability:start -->
**QuadraticExtensionsCanEraseUndecidability**: Weil restriction gives H10(L) <= H10(K) for finite extensions L/K, and for rings of integers the two always agree; for fields the drop can be total. For every set X of primes p = 3 mod 4 there is a PAC field K with H10(K) Turing-equivalent to X (so of any degree) while H10(K(i)) is decidable: the algebraic part of K is the fixed field in Q^ab of an involution of the Galois group encoding X, and K(i) has algebraic part Q^ab with decidable root data. Consequently no invariance principle can settle H10(C(t)) from the undecidability of H10(R(t)); a Diophantine definition of R(t) in C(t) is what is needed. Informal, not independently audited.
<!-- quadratic-extensions-can-erase-undecidability:end -->


<!-- affine-bounded-equations-are-residuosity-problems:start -->
**AffineBoundedEquationsAreResiduosityProblems** — Linear systems over exponentially large finite abelian groups given by succinct codes (Z_n^*, Z_{n²}^*, F_q^*, elliptic curve groups) are exactly power-subgroup membership problems: one Smith normal form turns any system into a conjunction of tests "c ∈ dG". Split families with known cyclic factors are polynomial; quadratic residuosity, Paillier's composite residuosity and higher residuosity are each one such test. Over Z_n^* the problem is quadratic-residuosity-hard, reducible to factoring, and in NP ∩ coNP, so it is a natural NP-intermediate candidate among bounded existential problems; the affine side of the bounded dichotomy fails for succinct slices precisely through residuosity. Informal, not independently audited.
<!-- affine-bounded-equations-are-residuosity-problems:end -->


<!-- no-generic-decidability-law:start -->
**NoGenericDecidabilityLaw** — Generic decidability is a property of the instance distribution, not of the structure. A block-coded c.e. set defeats every never-wrong partial algorithm (halting set of lower density 0) and every total algorithm (errors of upper density at least 1/2); through positive-existential interpretations of arithmetic this gives one-parameter Diophantine families over Z, Q (Bhargava–Burungale), every ring of integers (Koymans–Pagano) and inside Q-BLIN that are strongly generically undecidable, while natural coefficient distributions on the same structures are generically decidable. Extends Rybalov's generic undecidability results. Informal, not independently audited.
<!-- no-generic-decidability-law:end -->


<!-- corrections-to-rank-two-integer-matrix-completion-is-decidable:start -->
- [CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable](CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable/) — Line-by-line audit of integer rank-2 completion. Theorem A is correct but is prior art (ManinAIFrontiers/completion, which also proves NP-completeness). The "EXPSPACE for binary entries" correction is itself wrong (PSPACE directly, NP by Lohrey–Zetzsche). The apparent conflict with the field reduction is resolved: its only division is the scalar gadget xu = 1, which over ℤ forces every label to ±1. New: one-term cross-Gram systems are decidable for every integral binary form, and same-set Gram systems for unimodular ones. Informal, not independently audited.
<!-- corrections-to-rank-two-integer-matrix-completion-is-decidable:end -->


<!-- rank-two-completion-and-the-units-of-the-ring:start -->
- [RankTwoCompletionAndTheUnitsOfTheRing](RankTwoCompletionAndTheUnitsOfTheRing/) — Rank-2 matrix completion over a ring R always encodes unit-valued arithmetic of R. Over every local ring with residue field of size ≥ 8 it is equivalent to polynomial systems over R. So ℤ_(p) (p ≥ 11) has rank threshold 2 while ℤ has 3, although ℤ ⊂ ℤ_(p) ⊂ ℚ. Over imaginary quadratic PIDs rank 2 stays decidable (Bianchi groups are virtually special), which refutes "virtually free SL_2 ⇔ decidable". Conjecture: for S-integers, rank 2 is decidable iff the unit group is finite. Informal, not independently audited.
<!-- rank-two-completion-and-the-units-of-the-ring:end -->


<!-- tensor-rank-two-completion-is-undecidable:start -->
- [TensorRankTwoCompletionIsUndecidable](TensorRankTwoCompletionIsUndecidable/) — Over every integral domain, completing a partial 3-tensor to rank ≤ 2 is equivalent to solving polynomial systems. Over ℤ it is undecidable and c.e.-complete, and one fixed partial tensor with a single varying entry realises a c.e.-complete set. Rank 1 is decidable. So over ℤ the first undecidable rank is 3 for matrices (rank 2 is NP-complete) but 2 for 3-tensors. The proof shows why: the third mode lets an unknown be copied between the other two, which a bilinear matrix entry cannot do without inverses. Informal, not independently audited.
<!-- tensor-rank-two-completion-is-undecidable:end -->


<!-- fixed-system-universality-in-nilpotent-groups:start -->
**FixedSystemUniversalityInNilpotentGroups** — Every finitely generated nilpotent group that is not virtually abelian has one fixed system of equations, with two exponent parameters, whose answer sets are exactly the c.e. sets (Conjecture 4.1 of the commutator package). The tool is the second-centre commutator map: ζ_2(G) is defined by equations, and (a, x) ↦ [a, x] is bilinear into the centre. With the affine ceiling this gives a semilinear vs all-c.e. dichotomy for all nilpotent groups. The proof is modulo the bilinear compiler (Manin 7.2 proof plus Koymans–Pagano), and uses DPRM alone in many cases, including free nilpotent groups. The open metabelian cases (BS(1,k), lamplighters, Sol lattices) are exactly the centreless ones. Informal, not independently audited.
<!-- fixed-system-universality-in-nilpotent-groups:end -->


<!-- one-commutator-systems-in-class-two-groups:start -->
**OneCommutatorSystemsInClassTwoGroups** — Prescribed commutators [x_i, x_j] = c_ij in class-two groups. They are decidable when G/Z(G) has rank 2 (Heisenberg type, any torsion; via SL_2(Z) and Diekert–Elder). When the commutator subgroup is infinite cyclic and G/Z(G) has rank ≥ 4 (H_5 and up), one fixed system with two exponent parameters realises every c.e. set (DPRM only). They are decidable in every free nilpotent group N_{r,2}. In H_3, adding commutator-free product equations makes the fragment universal, so "commutators per equation" is not an invariant. The symplectic rank 2 vs 4 is the group form of matrix rank 2 vs 3. Informal, not independently audited.
<!-- one-commutator-systems-in-class-two-groups:end -->


<!-- rank-law-for-integral-bilinear-forms:start -->
**RankLawForIntegralBilinearForms** — For every integral bilinear form B, realising a partial table of values B(u_i, v_j) by integer vectors is decidable when rank B ≤ 2 and has one fixed universal table (every c.e. set as the answer set of two varying entries) when rank B ≥ 3; unimodularity, signature and discriminant play no role. Corollaries: intersection numbers on closed 4-manifolds are decidable iff b_2 ≤ 2, on surfaces iff genus 1; K3 Picard number 2 versus 3; the O(B) form of the "virtually free" law is refuted. Informal, not independently audited; proved modulo Diekert–Elder.
<!-- rank-law-for-integral-bilinear-forms:end -->


<!-- three-mechanisms-phase-diagram:start -->
**ThreeMechanismsPhaseDiagram** — The phase diagram of bilinear systems Σ_{k≤t} a_k⟨u, v⟩ = c by rank r, terms t and ring R: over ℤ decidable iff t = 1 and r ≤ 2; universality arises from exactly three mechanisms, a second term (two terms already universal in rank one, via J. Robinson's identity), a third coordinate (Shitov), or invertibility (rank two is ∃Th(k)-hard over every domain with a field k of constants and a retraction, so undecidable over ℚ[t]). States a Borel-subgroup criterion as a conjecture and lists the open ring cells. Informal, not independently audited.
<!-- three-mechanisms-phase-diagram:end -->


<!-- one-commutator-systems-and-fibres:start -->
**OneCommutatorSystemsAndFibres** — In a class-2 group with infinite cyclic commutator subgroup, systems of one-commutator equations [x_i, y_j] = c are decidable iff G/Z(G) ≅ ℤ² and otherwise contain one fixed universal system (so H_3(ℤ) decidable, every H_{2m+1}(ℤ), m ≥ 2, universal), while two-commutator systems are always universal. In every free nilpotent class-2 group one-commutator systems are decidable, although its central quotient H_5(ℤ) is universal; this refutes the "virtually free automorphism group" form of the law in favour of a fibre form. Informal, not independently audited.
<!-- one-commutator-systems-and-fibres:end -->


<!-- finite-residue-fields-decide-local-diophantine-problems:start -->
**FiniteResidueFieldsDecideLocalDiophantineProblems**: for every scheme of finite type over Z and every closed point, solvability of polynomial systems in the completed (or henselized) local ring is decidable, uniformly; in particular H10(Z_p[[x_1,...,x_n]]; p, x) is decidable for all p and n, answering a question of CompletionCollapseAndWeilRestriction. The proof uses only Artin's 1969 approximation theorem (solvability is witnessed by Hensel data) and compactness (unsolvability is witnessed by a finite truncation). Consequence: the optimal strong Artin function of any system over such a ring is computable, so Artin functions are recursive in mixed characteristic with finite residue field. Together with the equal-characteristic collapse this gives a residue-field principle: the local Diophantine problem at a point is decidable exactly when H10 of its residue field is (proved for closed points of arithmetic schemes and for points of varieties over a field; open for infinite residue fields in mixed characteristic), so on Spec Z[x] the closed points are decidable, the points with residue field Q are undecidable (Bhargava-Burungale), and the global problem is undecidable. Informal, not independently audited.
<!-- finite-residue-fields-decide-local-diophantine-problems:end -->


<!-- single-commutator-equation-and-plucker-sections:start -->
**SingleCommutatorEquationAndPluckerSections** — In a class-two nilpotent group the equation [X, Y] = g asks for an integral decomposable bivector a∧a′ in an affine section of Λ²ℤ^N. Coordinate sections (all class-two graph nilpotent groups, any commutator rank) are decidable via SL_2(ℤ) and virtually free groups; one fixed finitely presented torsion-free class-two group has a single equation [X, Y] = g_0 h_1^e h_2^n in two unknowns whose answer sets are all c.e. sets. The controlling invariant is one-term versus multi-term commutator relations, not the number of commutators or the rank of γ_2. Informal, not independently audited.
<!-- single-commutator-equation-and-plucker-sections:end -->


<!-- fixed-systems-in-arithmetic-groups-and-minimality:start -->
**FixedSystemsInArithmeticGroupsAndMinimality** — For n ≥ 3 an explicit system of equations with elementary-matrix constants defines a Heisenberg subgroup ±H_{2n−3}(ℤ) of SL_n(ℤ) and GL_n(ℤ), so one fixed system over SL_3(ℤ) with two exponent parameters has every c.e. set as answer set, while SL_2(ℤ) is decidable: the group twin of rank-two versus rank-three completion (undecidability itself due to Myasnikov–Sohrabi). Also: bare containment of H_3(ℤ) does not transfer undecidability (computable-real overgroups), no hyperbolic, CAT(0), right-angled Artin, mapping class or braid group contains H_3(ℤ), a completion pattern with one fixed value is never universal ({0,1} is the minimal alphabet), and in class two one equation in two unknowns is the smallest universal shape. Informal, not independently audited.
<!-- fixed-systems-in-arithmetic-groups-and-minimality:end -->


<!-- sharp-threshold-law-index:start -->
**SharpThresholdLawIndex** — Index and synthesis of the rank-two/rank-three threshold for bilinear and commutator decision problems. The affine-readout law: a one-term bilinear or commutator problem is universal (and then with one fixed object realising all c.e. sets) exactly when a product can be read out affinely, which over ℤ comes from a second term, a third free coordinate, or infinitely many units; otherwise it reduces to rational-constraint equations in the virtually free SL_2(ℤ) and is decidable. Phase diagrams across ranks, terms, rings (ℤ, ℚ, ℤ_(p), ℚ[t], imaginary quadratic), arrays (matrices versus 3-tensors), class-two groups (symplectic 2 versus 4; Plücker sections), nilpotent and arithmetic groups; status of every theorem, four refuted candidate laws, prior-art table, open cells, and an assessment. Informal, not independently audited.
<!-- sharp-threshold-law-index:end -->


<!-- commutative-nilpotent-semigroup-equations-are-hard:start -->
**CommutativeNilpotentSemigroupEquationsAreHard** — The four-element commutative nilpotent semigroup {γ, τ, ⊥, 0} with γτ = ⊥ has NP-complete equation satisfiability, although its target-equation problem is GF(2) linear algebra. Consequently the commutative version of the token semigroup that realises every conjunctive degree A^∧ (FunctionalUniversalityForBoundedEquations) is NP-complete for every A in NP: a commutative product does not reveal which factor is the operator, the two orientations give a ternary parity gadget, and parity plus implications is Schaefer-hard. Refutes the conjectured monotone 2-CNF closure description. Informal, not independently audited.
<!-- commutative-nilpotent-semigroup-equations-are-hard:end -->


<!-- fixed-matroid-universality:start -->
**[FixedMatroidUniversality](FixedMatroidUniversality/)**: there is one rank-3 matroid M* with two marked points such that M* has a rational realisation with cross-ratios e + 2 and −(n + 2) iff n ∈ W_e. This is fixed-object Mnëv–Sturmfels in its strict-matroid form. Over every field of characteristic 0, the cross-ratio spectra of matroids are exactly the Diophantine subsets of K ∖ {0, 1}; over ℚ, ℤ ∖ {0, 1} is the spectrum of one matroid. The method is von Staudt gadgets with generic salts (split shifts, per-equation salts), so that the matroid does not depend on the solution. Informal, not independently audited.
<!-- fixed-matroid-universality:end -->


<!-- manin-four-statements-audit:start -->
### ManinFourStatementsAudit

Adversarial audit of four results downstream of Manin's Conjecture 7.2, with partial Lean formalization. S1 finite-image dichotomy over f.g. rings: verified modulo Koymans–Pagano; wording fixed (R-submodule, coefficient-only language); multisorted undecidable half is prior art (GMO + KP). S2 one fixed CW pair realising every c.e. set: verified; simplicial version needs (e,n)-dependent subdivision. S3 c.e. symmetric/one-signed degree sets of 8-manifolds: verified; "mixed-sign open" overstated (2607.27993 realises some). S4 function rings: undecidability between Q[z1,z2] and C(C^2,C) verified; "threshold is dimension 2" overstated (Denef, Pasten in one variable); "solvable implies polynomial solution" false for arbitrary systems. No main theorem refuted. Five Lean files, no sorry, standard axioms only; one sandwich transfer rests on the formalized Manin 7.2. AUDITED 2026-12-10 (internal, not human-reviewed). [Package](ManinFourStatementsAudit/)
<!-- manin-four-statements-audit:end -->


<!-- non-henselian-ample-fields-with-undecidable-existential-theory:start -->
### NonHenselianAmpleFieldsWithUndecidableExistentialTheory

The ample field K = Frac(Z_(p)[[t]]) and its algebraic variant both carry no nontrivial henselian valuation. Yet their existential theories with t are undecidable. A definable set D with Z_(p)[[t]] ⊆ D ⊆ O_v reads off nontrivial rational zeros of forms through the residue field Q of the non-henselian t-adic valuation, and Poonen together with Bhargava–Burungale finishes the argument. For Frac(Q[[s,t]]), Hilbert's tenth problem over Q reduces to the existential theory with s and t, an existential analogue of Fehm's Example 9. Consequence: the large-fields boundary must allow non-henselian residue read-outs; this is proved modulo the decidability of p-integrality of algebraic power series. With Fehm's Corollary 7, creation in perfect ample fields needs non-injective read-outs. Informal, not independently audited. [Package](NonHenselianAmpleFieldsWithUndecidableExistentialTheory/)
<!-- non-henselian-ample-fields-with-undecidable-existential-theory:end -->


<!-- rank-two-completion-over-sintegers:start -->
**[RankTwoCompletionOverSIntegers](RankTwoCompletionOverSIntegers/)**: over a PID with finite residue rings, rank-2 completion has bounded scales and reduces to plain equations in SL_2(R). This gives a second proof that the integer case is decidable. Over ℤ[1/p] the route contains the Diophantine problem of BS(1, p²), which is open after arXiv 2502.09442; over real quadratic O_K it contains a Sol lattice. The unit-rank dichotomy is stated as an open question. Partial result; informal, not independently audited.
<!-- rank-two-completion-over-sintegers:end -->


<!-- zversus-qflip-catalogue:start -->
**ZVersusQFlipCatalogue**: a vetted catalogue of problems that are decidable over the integers and undecidable over the rationals. Rank-2 completion, Heisenberg one-commutator systems, cross-Gram data, equations in Aff/Borel/SL_2/GL_2, and line reachability under 2x2 matrix semigroups (SL_2(Z) decidable, determinant +-p undecidable) are all unit/dilation flips. Boxed polynomial systems and boxed planar piecewise-affine maps are compactness flips, and these vanish under bounded height. New: boxed H10 over Q is equivalent to H10(Q) for every fixed box, via a surjection from the box onto Q with an irrational pole; one-dimensional integer piecewise-affine reachability with interval pieces is decidable; the rank-one groups over any infinite field e-interpret the field. Verdicts on four circulating examples: the real line with + and < plus a predicate for Q is decidable (a dense pair), so that "flip" is false; one-dimensional rational piecewise-affine reachability is open, not undecidable; the arXiv 2611.06562 attribution is wrong (it is about 2x2 mortality, which is the same over Z and Q). Reverse flips survive Bhargava-Burungale only in small fragments. Informal, not independently audited.
<!-- zversus-qflip-catalogue:end -->


<!-- unit-dilation-law:start -->
**UnitDilationLaw**: why equations are decidable in SL_2(ℤ) but not in SL_2(ℚ). If a centraliser in a linear algebraic group G acts by scalars with infinite image on a commutative unipotent subgroup (condition SD), then G(k) interprets the number field k by equations, so DP(G(ℚ)) is undecidable (Bhargava–Burungale). SD holds for Aff, Borel subgroups, quasi-split groups of positive rank, SL_n(D) and isotropic SO(q). Over ℤ every such scale is ±1, a lattice argument. Hence the flip theorem: hyperbolic or virtually free G(ℤ) together with SD gives decidable over ℤ and undecidable over ℚ (Aff, B_2, SL_2, GL_2, PGL_2); above rank one there is no flip. SL_2(ℤ_(p)) is undecidable for p ≥ 5. Open cells: Aff(ℤ[1/S]) (S-unit equations; the claimed decidability of BS(1,p) was withdrawn by its authors), Sol lattices / real quadratic units, and anisotropic groups. Informal, not independently audited.
<!-- unit-dilation-law:end -->


<!-- translation-equations-in-groups-are-center-problems:start -->
**TranslationEquationsInGroupsAreCenterProblems** — Bounded systems of translation equations x = c·y in a finitely generated group are equivalent to the 1-center (ball intersection) problem in its Cayley graph. This is polynomial in virtually nilpotent groups and in free groups (Helly property of subtrees), but NP-complete in the lamplighter Z₂ ≀ Z by reduction from binary Closest String, with sentinel lamps making the walking cost constant. Together with the NP-completeness of full bounded equations in every infinite group, this shows that the complexity of bounded equation solving depends on both the shape and the group, and not on growth or amenability. Informal, not independently audited.
<!-- translation-equations-in-groups-are-center-problems:end -->


<!-- diophantine-sets-over-subrings-of-q:start -->
**DiophantineSetsOverSubringsOfQ**: Matiyasevich's theorem for every ring between ℤ and ℚ. With ℤ Diophantine in ℚ (Bhargava–Burungale), a set X ⊆ ℕ is Diophantine over ℤ[S⁻¹] iff X is enumeration reducible to S, by one uniform polynomial for all S. So HTP(ℤ[S⁻¹]) is computably isomorphic to K_S, and the HTP operator embeds the enumeration degrees into the 1-degrees. Corollaries: every Turing degree ≥ 0′ is an HTP degree. A complement law: for every c.e. U, HTP(ℤ[U⁻¹]) ≅ ∅′ and HTP(ℤ[(P∖U)⁻¹]) ≅ U′. HTP-complete = Diophantine-complete = total. The relative-decidability region is a dense, co-dense, null, meagre tail set. Miller's conditional measure theorems on boundary sets become unconditional, so HTP-generic subrings form a null class. Informal, not independently audited.
<!-- diophantine-sets-over-subrings-of-q:end -->


<!-- phase-diagram-of-subrings-of-q:start -->
**PhaseDiagramOfSubringsOfQ**: decidability over the Cantor space of rings ℤ[S⁻¹]. Sandwich law: for every existential problem that can ask "is p invertible?", S ≤_m P(ℤ[S⁻¹]) ≤_1 K_S. Both ends are attained, by linear systems and rank-one completion at the bottom and by H10 and completion of rank ≥ 3 at the top. Consequences: the decidable rings form a countable, null, meagre set, and when they include ℤ[1/p] for all finite sets of primes their boundary is the whole Cantor axis. Decidability and degree are non-monotone along ℤ ⊂ R ⊂ ℚ (D/U/D; 0′/0″/0′). New table row: the Diophantine problem of R_S ⋊ U_S⁺ is decidable at ℤ, equal to the open BS(1,p) problem at one prime, and undecidable at every cofinite S. Over ℤ there is a triple point P / NP-complete / undecidable in the rank × terms plane. Informal, not independently audited.
<!-- phase-diagram-of-subrings-of-q:end -->


<!-- adelic-compactness-law-for-bounded-equations:start -->
**AdelicCompactnessLawForBoundedEquations**: bounded polynomial equations over a subring of Q are decidable exactly when the box bounds every place (equivalently, bounded height); with an archimedean box every ring Z[1/U], U nonempty, is Sigma01-hard (H10(Q) reduces to it via a nonzero gadget that approximates sqrt 13), so Z is the only subring of Q with decidable bounded H10, while under bounded height all of them are NP-complete. For rational piecewise-affine dynamics, height is space: height-bounded reachability is PSPACE-complete on both the integer and the rational side. Informal, not independently audited.
<!-- adelic-compactness-law-for-bounded-equations:end -->


<!-- scale-sets-and-the-master-flip-law:start -->
**ScaleSetsAndTheMasterFlipLaw**: a forward Z/Q flip happens when the rational problem reads a scale set (units, or a bounded box) that rebuilds Q in boundedly many positive-existential steps while over Z the same scale set is {0,+-1}. The two scale sets have different phase boundaries on the subrings Z[1/U] of Q: boxes become undecidable as soon as one prime is inverted, unit structures stay decidable for finite U (S-unit theorem) and become undecidable for cofinite U with non-inverted primes >= 7, which gives undecidability of rank-2 matrix completion over Z_(7). Rings finitely generated as abelian groups never flip; without a class restriction no two-key iff law can hold. Informal, not independently audited.
<!-- scale-sets-and-the-master-flip-law:end -->


<!-- zqflip-laws-index:start -->
**ZQFlipLawsIndex**: index of six packages on problems that are decidable over Z and undecidable over Q. Two mechanisms explain every vetted flip: units (Z cannot stretch, Q rebuilds multiplication from dilations; intrinsic, already at Z_(p) and Z_(7)) and boxes (finite in Z, infinite in Q; an artefact of measuring rationals at one place, gone under height). Rings finitely generated as abelian groups never flip; reverse flips collapsed under Bhargava-Burungale. Over the subrings Z[1/S] the yes/no phase boundary fills the whole axis, and the real geometry is in degrees between S and K_S. Includes verdicts on four circulating examples (two false or misattributed) and the open cells, chiefly the Z[1/p] layer (the open Diophantine problem of BS(1,p)). Informal, not independently audited.
<!-- zqflip-laws-index:end -->


<!-- oplaw-idempotence-closure:start -->
### [IdempotenceCapsOnlyThroughClosure](IdempotenceCapsOnlyThroughClosure/README.md)
An idempotent operation caps complexity only as a polymorphism (closure of solution sets), and then exactly at the cost of descending to the greatest solution: P for finite domains and residuated one-sided systems (now including Boolean group semirings), mean-payoff class for tropical linear systems, and Σ⁰₁-complete for a finite max-closed language on N. Products of unknowns are never closed in any idempotent semiring, which is why signature idempotence caps nothing. Informal, not independently audited.
<!-- oplaw-idempotence-closure:end -->


<!-- oplaw-discrete-trap:start -->
### DiscreteTrapLaw
Where undecidability enters expansions of fields. Over any field of characteristic 0 the closing pair (+, ×) is free, so ignition needs a trap: a definable infinite finitely generated additive subgroup. Such a trap always gives a definable order in a number field, an undecidable theory, and a Σ⁰₁-hard existential theory when the trap is existentially definable. Finite generation, not discreteness, is the invariant: traps in Q_p are never discrete. In R, Hieronymi's theorem turns any discrete set with consecutive ratios tending to 1 into Z, so Bessel, Airy, Hardy-Z, sin(x^a), sin(log² x), total 1/Γ and total ζ all define Z, with sin∘log as the exact borderline. Finite-rank multiplicative traps are inert in characteristic 0 and ignite in characteristic p through Frobenius. A 22-row instance table, five refuted candidate laws, three conjectures. Informal, not independently audited. [Package](DiscreteTrapLaw/)
<!-- oplaw-discrete-trap:end -->


<!-- oplaw-central-readout:start -->
### CentralBilinearReadOutLawForMaltsevAlgebras
Mal'tsev-type decidability law for Diophantine problems of groups, rings and other Mal'tsev algebras: abelian means linear algebra, and ignition happens exactly at a pp-definable central bilinear read-out of infinite order, by direct reduction from the bilinear Diophantine theorem. Proved dichotomies: rings with finitely generated additive group (any biadditive multiplication) are decidable iff R^2 is finite, else Sigma_1-complete; finitely generated torsion-free nilpotent groups are decidable iff abelian; SL_n(Z) is Sigma_1-complete for n >= 3. Refutes "non-abelian ignites" (free, hyperbolic) and "rank-2 abelian ignites" (RAAGs). Informal, not independently audited. [Package](CentralBilinearReadOutLawForMaltsevAlgebras/)
<!-- oplaw-central-readout:end -->


<!-- oplaw-growth-gaps:start -->
### [GrowthAndGapsDoNotDecidePresburgerExpansions](GrowthAndGapsDoNotDecidePresburgerExpansions/)
Negative law for expansions (N, +, R): no invariant of counting function, consecutive ratios or gaps decides the theory. Natural twin pairs at the scales log x, (log x)², √x and x, e.g. 4^N ∪ {4^c + 2^c} (decidable, Semenov) versus 2^N ∪ 3^N (undecidable, Hieronymi–Schulz) with identical growth invariants. Also: a computable sparse set with Σ⁰₁-complete ∃-theory; a gap lemma for numeration sets; threshold conjecture (polynomial density + gaps → ∞ ⇒ undecidable); a^N ∪ b^N decidable iff a, b multiplicatively dependent. Informal, not independently audited.
<!-- oplaw-growth-gaps:end -->


<!-- oplaw-clifford-linear:start -->
### [CliffordLawForLinearMonoidEquations](CliffordLawForLinearMonoidEquations/README.md)
Linear equations over a finitely generated commutative monoid are in P when it is a union of groups (two-sided, binary coefficients; extends Klíma–Tesson–Thérien beyond finite monoids) and NP-complete as soon as some element has "weight one", i.e. a homomorphism onto T = {0,1,∞} with 1+1 = ∞; the two cases are disjoint, and all f.g. cancellative monoids fall into one of them. Neither cancellation nor idempotence is the dividing line; positivity is. Dichotomy conjectured in general. Informal, not independently audited.
<!-- oplaw-clifford-linear:end -->


<!-- oplaw-scale-comparison:start -->
### ComparisonLawForIndependentScales
When do two scales (αZ, α^Z, Büchi V_k, orbits) ignite? One scale is inert in characteristic 0. Two independent scales ignite the full theory exactly when the ambient can compare them, through an order or through a valuation that reads both discretely. The exception is a purely additive ordered ambient with a quadratic ratio, where the comparison word is automatic (Hieronymi). Multiplication removes the exception, and existential fragments never see two scales. New: the same spiral γ^Z ⊆ C is stable and decidable in the complex field but defines Z in the real field. A logarithm on the scale's domain converts it into an additive trap, so (Q_p^an, (1+p)^Z) is undecidable although both parts are tame. A 20-row instance table, five refuted candidate laws, four conjectures (complex split scales, scale-blind ∃, Skolem, p-adic comparison). Informal, not independently audited. [Package](ComparisonLawForIndependentScales/)
<!-- oplaw-scale-comparison:end -->


<!-- oplaw-terms-vs-polymorphisms:start -->
### TermConditionsVersusPolymorphismConditions
Which identities between operations tame a Diophantine problem? Term conditions (Mal'tsev, majority, semilattice, cyclic, Taylor) never do: each is realised by an algebra with Sigma_1-complete equations. Polymorphism conditions do, but only down to linear algebra: a Mal'tsev polymorphism exists iff the algebra is affine (proved for medial ones and for everything with a monoid reduct; rings: iff zero ring). The trivial polymorphism clone is shared by NP-complete ((N,+), (N,.), F_p, tropical), ER-complete (R) and Sigma_1-complete (Z, Q) problems, so polymorphisms see complexity but not decidability; (N,+) versus (Z,+,x) is a natural witness that the Birkhoff-type correspondence needs omega-categoricity. Informal, not independently audited. [Package](TermConditionsVersusPolymorphismConditions/)
<!-- oplaw-terms-vs-polymorphisms:end -->


<!-- oplaw-positive-shadow:start -->
### [PositiveShadowCancellationLaw](PositiveShadowCancellationLaw/README.md)
A semiring maps onto its Boolean/support shadow exactly when it is positive (zero-sum-free and entire); rings never do. Over every positive semiring, circuit size is bounded below by one universal support complexity (perfect-matching support needs 2^Ω(n), while det over Z is O(n⁴)), zero tests are linear-time and coefficient tests NP-complete, versus PIT and coC=P with cancellation. Cancellation buys exactly the gap between support complexity and true complexity. Informal, not independently audited.
<!-- oplaw-positive-shadow:end -->


<!-- oplaw-ignition-depth:start -->
### [IgnitionDepthOfArithmeticExpansions](IgnitionDepthOfArithmeticExpansions/)
Ignition depth ι = least n with undecidable Σ_n-theory, as the measure of when the ∃-theory and the full theory separate. Germ law: a Σ_k quadratic germ gives ι ≤ k. Extremal operators (lcm, successor in a set) sit at depth 2, so ι(N,+,|) = 2. Depth 1 is Büchi-type rigidity: ι(N,+,p(N)) = 1 under Büchi_p, which holds for squares under Bombieri–Lang. Also: lcm is not ∃-definable in (N,+,|); 𝔹[Z] has undecidable full theory and ι ≤ 3; in (N,+,2^N ∪ 3^N) the successor is ∃-definable yet ι ∈ {2,3}. Depth-trichotomy conjecture. Informal, not independently audited.
<!-- oplaw-ignition-depth:end -->


<!-- exponent-equations-in-virtually-special-groups-and-bianchi-completion:start -->
**ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion** — Rank-two matrix completion (pinned identity block), and every rank-two determinant system, is decidable over the ring of integers of every imaginary quadratic field, of any class number; so are prescribed-commutator systems in the Heisenberg groups H_3(O_K). The proof repairs the finite-extension transfer of Lohrey–Zetzsche for exponent equations with repeated variables (the coset action is a permutation, so one common period serves every occurrence) and uses virtual specialness of Bianchi groups. Corollary: H_3(O_K) is not "coordinate" (every scalar shadow of its commutator form has rank 4, like the universal H_5), so the Plücker criterion for class-two groups is false; the rank must be taken over the ring of scalars. Informal, not independently audited; modulo Lohrey–Zetzsche Thm 14 and Wise.
<!-- exponent-equations-in-virtually-special-groups-and-bianchi-completion:end -->


<!-- product-readout-law-and-the-decidable-side:start -->
**ProductReadoutLawAndTheDecidableSide** — One law for bilinear and commutator decision problems, stated over the ring of scalars Λ of the bilinear map: one-term-or-more systems are undecidable iff the interface pp-interprets (Λ; +, ×), iff there are two terms, or Λ-rank ≥ 3, or rank 2 with an undecidable label fragment of Λ (conjecture; every settled cell agrees). Proved: read-out ⇒ one fixed universal system; a transfer-set metatheorem for the decidable side (finite typing + exponent-expressible transfer sets + a group with decidable exponent systems), which reproves every decidable cell uniformly; and, for every ring of S-integers O, the sandwich LU(O) ≤ rank-2 completion ≤ exponent systems over SL_2(O), which reduces the open cells ℤ[1/p] and real quadratic O_K to one question about an S-arithmetic group. "Virtually free" weakens to "decidable exponent systems". Informal, not independently audited.
<!-- product-readout-law-and-the-decidable-side:end -->


<!-- oplaw-interface-degree:start -->
### InterfaceDegreeLawForCombinedOperationTheories
Combination law: when two decidable operation theories share a sort, operations, a gluing map or a pairing, the existential problem survives iff the interface has degree at most 1. Free sharing over a locally finite interface is classical (Nelson-Oppen, Tinelli-Ringeissen, Ghilardi); affine gluing stays linear; any pp-generated biadditive map of infinite order makes the combination Sigma_1-complete via the bilinear Diophantine theorem. Exact for polynomial interfaces: (Z^m, Z^n; +, +, P) is in P if deg P <= 1 and Sigma_1-complete if deg P >= 2, torsion values harmless. The (Z,+)/(Z,.) ignition and Theorem A of the closing-algebra law are degree-2 instances; 2^x (Semenov) and full-theory ignitions (Robinson, Villemaire) mark the limits. Informal, not independently audited. [Package](InterfaceDegreeLawForCombinedOperationTheories/)
<!-- oplaw-interface-degree:end -->


<!-- oplaw-index:start -->
### OperationLawsIndex
Index of ten law packages on how the structure of operations fixes decidability and complexity. Ignition happens when a closing pair acts on an infinite finitely generated additive read-out. Over discrete bases the read-out is free, and ignition needs a degree-2 (biadditive, infinite-order) interface: InterfaceDegree `b732726`, CentralBilinearReadOut `7b4cf4f`. Over fields the closing pair is free, and ignition needs an additive trap: DiscreteTrap `86ecd8f`. Scales ignite only through comparison and only the full theory: Comparison `d1a51e5`, GrowthAndGaps `cb38e5a`, IgnitionDepth `f49ab54`. Below the wall the operations fix complexity through closure and positivity: IdempotenceCaps `cb1d013`, Clifford `e9857e1`, PositiveShadow `1090147`, TermConditions `8e4dd73`. The index also lists 13 refuted candidate laws and the top 10 conjectures. Informal, not independently audited. [Package](OperationLawsIndex/)
<!-- oplaw-index:end -->


<!-- heisenberg-fragment-law:start -->
**HeisenbergFragmentLaw** — Every bilinear or commutator decision problem of the sharp-threshold study is a fragment of the equations over a Heisenberg group H_3(R), and universality is the ability to express the Heisenberg cocycle w' = w + xy with both factors reusable and the value readable. The pinned fragment (prescribed commutators = rank-2 completion) and the single-use fragment (= Lipshitz's (R,+,|)) are both decidable over Z, and letting commutator values be shared unknowns (no product equations at all) gives one fixed universal system. The third coordinate acts only on the pinned fragment (single-use systems are decidable over Z in every rank); units act on both but in opposite regimes: over Q the pinned fragment is undecidable and the single-use one decidable, over Z[1/p] and real quadratic rings the single-use fragment is undecidable (Martinez-Ranero). So no single ring invariant, and in particular no Borel-subgroup criterion, governs both. Informal, not independently audited.
<!-- heisenberg-fragment-law:end -->


<!-- sinteger-borel-cell:start -->
**SIntegerBorelCell** — Over a principal ideal domain with finite residue rings, rank-two matrix completion is exactly a system of equations over SL_2(R) whose unknowns range over the Borel subgroup: nonzero entries give unipotent double cosets, zero entries give the Borel subgroup itself. Over Z[1/p] this is an exponent-equation problem in the bases T and diag(p,1/p) of SL_2(Z[1/p]), and equivalently the integer problem taken up to the infinite torus of p-power row and column rescalings; over real quadratic rings the Borel subgroup is a Sol lattice. The ambient exponent-equation problem is undecidable (it contains BS(1,p^2), Ganardi-Lohrey-Zetzsche), the Diophantine problem of the Borel group is open (only quadratic equations are known decidable), and the neighbouring divisibility fragment is undecidable at these rings (Martinez-Ranero), so the round-1 Borel criterion's prediction for Z[1/p] and real quadratic rings is sharpened but remains open. Informal, not independently audited.
<!-- sinteger-borel-cell:end -->


<!-- port-number-of-bilinear-interfaces:start -->
**PortNumberOfBilinearInterfaces** — One invariant for one-term bilinear interfaces with several observations: the port number π ∈ {0,1,2,3}. In a one-term product the output shares a carrier vector with one input. π counts how many of the gate's three ports (two inputs, one output) can be read affinely by the other observations. For a single form, π = 0, 1, 3 at rank ≤ 1, 2, ≥ 3. For diagonal families π is a graph property, and π = 3 on a diagonal minor gives one fixed universal instance. That includes a new distributed form of the third coordinate: three rank-two forms with triangle supports. The three mechanisms (second term, third coordinate, units) and tensor order are the ways to supply the two missing ports of the rank-two gate. Port law (π = 3 ⟺ universal): conjectured; proved for single forms, diagonal minors and sign-proportional matchings. The 2-edge path (π = 2) is the decisive open case. Informal, not independently audited.
<!-- port-number-of-bilinear-interfaces:end -->


<!-- support-graph-dichotomy-for-diagonal-interfaces:start -->
**SupportGraphDichotomyForDiagonalInterfaces** — Integer vectors observed through several weighted coordinate pairings Σ_{b∈S} c_b u_b v_b, one value per equation. The answer is read off from the support graph. If some support has ≥ 3 coordinates, or the graph contains a 3-edge path or a triangle, one fixed instance is universal, for any weights. If the graph is a matching with sign-proportional weights, the problem is decidable (modulo Diekert–Elder). Star forests, the smallest being u1v1+u2v2 with u2v2+u3v3, are the open middle: there every product gate has exactly one trapped port. Flattening ranks, slice rank and coupled dimension cannot separate the settled cells from that open one; the port number can. Informal, not independently audited.
<!-- support-graph-dichotomy-for-diagonal-interfaces:end -->


<!-- unit-cosets-and-rank-two-completion:start -->
**UnitCosetsAndRankTwoCompletion** — Rank-two completion over a ring R is equivalent to polynomial systems over R as soon as one congruence class 1 + qR (q an integer, 2q a nonzerodivisor) consists of units. Hence rank two is undecidable over ℤ_(p) for every prime p, including p = 2, 3, 5, 7, where no sum of two units is a unit, and over every semilocal ℤ_S, while it is decidable over ℤ_p. The hypothesis never holds for a finitely generated ring. Over ℤ[1/p], O_K and O_{K,S} the whole label fragment of the unit mechanism is decidable, so the open cells need free coordinates. Refutes the unit-gate law. Informal, not independently audited.
<!-- unit-cosets-and-rank-two-completion:end -->


<!-- positivity-kills-the-product-readout:start -->
**PositivityKillsTheProductReadout** — With nonnegative integer unknowns and nonnegative structure constants, every bilinear system with positive coefficients is decidable (NP) at every rank and every number of terms. So nonnegative integer matrix completion and 3-tensor completion are decidable at every rank, while over ℤ they are undecidable from rank 3 and rank 2. One sign restores universality: signed two-term rank-one systems over ℕ have a fixed universal pattern. Consequence for any unified law: the product readout must be cancellative (infinite fibres). Informal, not independently audited; elementary.
<!-- positivity-kills-the-product-readout:end -->


<!-- retractions-settle-the-polynomial-ring-cells:start -->
**RetractionsSettleThePolynomialRingCells** — If R retracts onto a subring containing all data, every completion or bilinear system over R has the same answer as over that subring. With integer data, ℤ[t] has exactly the phase diagram of ℤ: rank-2 completion is NP-complete and rank 3 is universal. Every problem over F_q[t] is NP, from rank 2 NP-complete, which corrects earlier tables that called F_q[t] undecidable at rank 3. With t named as a constant, rank 3 is universal and rank 2 is open. The decidability of an interface depends on its constants. Informal, not independently audited; elementary.
<!-- retractions-settle-the-polynomial-ring-cells:end -->


<!-- unified-product-readout-law:start -->
**UnifiedProductReadoutLaw** — Synthesis of the second round. A bilinear interface (taken over its ring of scalars, valued in a cancellative group, with named constants) either pp-interprets its ring and is then equivalent to polynomial systems over it, or is decidable through a tame group. The first happens when a product gate has all three ports linked, which happens in three known ways: a signed second term, a third coordinate (possibly spread over several rank-two forms), or unit links that encode the ring (fields, unit cosets 1 + qR). Mechanism-implies-universal is proved in full generality. The converse is proved cell by cell only. The package has a test matrix of five candidate laws against all settled cells, lists fourteen refuted candidates, and gives the open cells (rank-two completion over ℤ[1/p] and real quadratic rings, the 2-edge path). Verdict: one mechanism, three irreducible sources; units are not yet a single ring invariant. Informal, not independently audited.
<!-- unified-product-readout-law:end -->


<!-- generic-schanuel-property-and-countable-fibres:start -->
- [GenericSchanuelPropertyAndCountableFibres](GenericSchanuelPropertyAndCountableFibres/) — Schanuel with full transcendence degree at very general points, sharp Ax-type bound on analytic families, exact fibre theorem (defect drops by one off a countable set), and a barrier: genericity never reaches a prescribed point. Status: PARTIAL; Schanuel's Conjecture remains open.
<!-- generic-schanuel-property-and-countable-fibres:end -->


<!-- schanuel-proved-instances-ledger:start -->
- [SchanuelProvedInstancesLedger](SchanuelProvedInstancesLedger/) — every tuple at which Schanuel's Conjecture is unconditionally known (Hermite–Lindemann, Lindemann–Weierstrass, Nesterenko pairs, Gelfond–Diaz half, density-one integer families, very general tuples) with derivations, plus a concatenation criterion showing why instances do not combine (e, π). Status: PARTIAL; Schanuel's Conjecture remains open.
<!-- schanuel-proved-instances-ledger:end -->


<!-- logical-form-of-schanuels-conjecture:start -->
- [LogicalFormOfSchanuelsConjecture](LogicalFormOfSchanuelsConjecture/) — Schanuel's Conjecture and real SC are each ZFC-equivalent to a Pi03 sentence (a counterexample, if any, can be taken computable); real SC is a first-order scheme over R_exp and transfers to all models of Th(R_exp); truth value absolute under forcing and inner models. Status: PROVED (logical form only; Schanuel's Conjecture remains open).
<!-- logical-form-of-schanuels-conjecture:end -->


<!-- barriers-to-schanuels-conjecture:start -->
- [BarriersToSchanuelsConjecture](BarriersToSchanuelsConjecture/) — Twist barrier: Ax-Schanuel, EAC, o-minimality, decidability, quasiminimality, ignition and Zilber-Pink for tori are invariant under exp(z) -> exp(cz), while SC fails for 3^z, so none of them can imply SC uniformly; Q is existentially definable in C_exp, so its existential theory is Sigma01-hard (via Z Diophantine in Q). Status: NO-GO (proved barriers; Schanuel's Conjecture remains open).
<!-- barriers-to-schanuels-conjecture:end -->


<!-- hodge-no-go-barrier-calculus:start -->
- [HodgeNoGoBarrierCalculus](HodgeNoGoBarrierCalculus/) — Every Hodge no-go typed by its instrument; a charge theorem subsumes ~20 of them; transfer barriers against polarized methods on abelian varieties are impossible unless HC fails; all survivors live in the transport step.
<!-- hodge-no-go-barrier-calculus:end -->


<!-- hodge-sandwich-and-uniform-witness-reductions:start -->
- [HodgeSandwichAndUniformWitnessReductions](HodgeSandwichAndUniformWitnessReductions/) — Bounded-witness loci in families are closed and defined over Q-bar; generic Hodge for Weil classes is equivalent to a uniform witness bound on the dense CM isogeny class of E^{2n} and is a Sigma^0_1 sentence; uniform bounds for all Weil fourfolds via Markman.
<!-- hodge-sandwich-and-uniform-witness-reductions:end -->


<!-- weil-frontier-obstacle-erasure:start -->
- [WeilFrontierObstacleErasure](WeilFrontierObstacleErasure/) — Weil frontier no-gos sorted into genuine, relativized and artefact; a box-product Hodge-locus no-go; Markman's eightfold step reduced to one semiregularity criterion on abelian fourfolds; boundary blindness of all degenerations.
<!-- weil-frontier-obstacle-erasure:end -->


<!-- existential-theories-of-complex-and-pseudo-exponentiation:start -->
- [ExistentialTheoriesOfComplexAndPseudoExponentiation](ExistentialTheoriesOfComplexAndPseudoExponentiation/) — existential theories of C_exp and of Zilber's B_exp are both Sigma_1-hard and in Sigma_2 unconditionally; SC => ExTh(C_exp) in ExTh(B), EAC => reverse, unconditional transfer for additively dominant certificates; under the announced Zilber–Pink (CIT), SC <=> ExTh(C_exp) contained in ExTh(B). Status: PROVED + CONDITIONAL; Schanuel's Conjecture remains open.
<!-- existential-theories-of-complex-and-pseudo-exponentiation:end -->


<!-- real-exponential-decidability-is-zero-recognition:start -->
- [RealExponentialDecidabilityIsZeroRecognition](RealExponentialDecidabilityIsZeroRecognition/) — unconditionally, Th(R,exp) is Turing equivalent to the Pi01 problem of recognising vanishing at certified Khovanskii points, so Th(R,exp) <=_T 0' and is decidable iff such identities are uniformly certifiable (iff Weak Schanuel); ignition map for exponential structures. Status: PARTIAL (reductions proved; Schanuel's Conjecture and Tarski's problem remain open).
<!-- real-exponential-decidability-is-zero-recognition:end -->


<!-- one-exponential-variable-fragment-decidable:start -->
- [OneExponentialVariableFragmentDecidable](OneExponentialVariableFragmentDecidable/) — sentences Qx psi(x, exp(p(x))) with psi any ordered-field formula are decidable in (R,exp) using only Hermite-Lindemann (invariant-curve lemma, simple transcendental zeros); two exponentiated values already encode P(log 2, log 3) = 0 and P(e^e) = 0. Status: PROVED for the fragment (prior one-variable case: Achatz-McCallum-Weispfenning); Schanuel's Conjecture remains open.
<!-- one-exponential-variable-fragment-decidable:end -->


<!-- hodge-obstacle-map-and-synthesis:start -->
- [HodgeObstacleMapAndSynthesis](HodgeObstacleMapAndSynthesis/) — The ten largest Hodge obstacles typed and erased: two genuine with exact kill-sets, the rest relativized or reduced to one uniform witness bound on a dense CM isogeny class of E^{2n} (where HC is known) or one semiregularity criterion on abelian fourfolds; HC remains open.
<!-- hodge-obstacle-map-and-synthesis:end -->


<!-- zilber-pink-cannot-reach-schanuel-exact-gap:start -->
- [ZilberPinkCannotReachSchanuelExactGap](ZilberPinkCannotReachSchanuelExactGap/) — NO-GO: E(x+iy)=exp(x log 2 + iy) is a real-analytic surjective exponential with kernel 2πiZ satisfying every field-theoretic statement (incl. the announced Zilber–Pink) and failing Schanuel at n=1; holomorphy is the minimal extra input. Under the announced ZP: C_exp ≅ B_exp ⇔ SC ∧ EAC, SC ⇔ ExTh(C_exp) ⊆ ExTh(B_exp). Status: NO-GO PROVED + CONDITIONAL; Schanuel's Conjecture remains open.
<!-- zilber-pink-cannot-reach-schanuel-exact-gap:end -->


<!-- schanuel-conjecture-campaign-index:start -->
- [SchanuelConjectureCampaignIndex](SchanuelConjectureCampaignIndex/) — index of the 8 Schanuel campaign packages: SC is Pi03 and forcing-absolute; Ax-Schanuel, EAC, o-minimality, decidability, ignition, field-C statements and Zilber-Pink are blind to it (twist barriers); Th(R,exp) <=_T 0' with decidability = Weak Schanuel; ledger of known cases; priority correction for one theorem. Status: INDEX; Schanuel's Conjecture remains open.
<!-- schanuel-conjecture-campaign-index:end -->


<!-- exponential-unit-equations-inside-rank-two-completion:start -->
**ExponentialUnitEquationsInsideRankTwoCompletion** — Rank-two matrix completion over any domain O contains the exponential-linear unit equations over O. These are systems of linear equations of any length in unknown units, with multiplicative relations among the units, and they are built from a three-entry step gadget and a product gadget. When the unit group has rank one (Z[1/p], real quadratic rings) these unit equations are decidable by a product-formula gap lemma for minimal vanishing sums. When the unit rank is at least two (e.g. Z[1/6]), a decision procedure for rank-two completion would decide S-unit equations in three unknowns, which no known method does. So the S-integer cells of the rank-two completion problem split by unit rank, and at rank at least two the predicted decidability is at least as hard as effective S-unit theory. Informal, not independently audited.
<!-- exponential-unit-equations-inside-rank-two-completion:end -->


<!-- order-relations-and-closed-routes-for-sinteger-completion:start -->
**OrderRelationsAndClosedRoutesForSIntegerCompletion** — Rank-two matrix completion over any domain can force a unit to be congruent to a prescribed residue modulo an unknown entry, a multiplicative-order constraint. Over Z[1/p] and real quadratic rings, this gives divisibility between exponents ((p^{2m}-1) | (p^{2n}-1) iff m | n), so the existential theory of (Z,+,|) is interpreted. That theory is decidable, and so is the combination with the exponential unit equations of the companion package. Mixed order constraints (orders of p modulo sums of p-powers) are also expressible, and their decidability is unknown. Both group-theoretic routes that settle the integer case are closed. In the integral model the transfer constraint "X_21 is a power of p" is not a rational subset of SL_2(Z), shown through a free subgroup of finite index retracting onto the lower unipotent group, so Diekert-Elder does not apply. In the S-arithmetic model the ambient exponent equations are undecidable. The cells remain open, now with an explicit list of what any decision procedure must handle. Informal, not independently audited.
<!-- order-relations-and-closed-routes-for-sinteger-completion:end -->


<!-- two-edge-path-is-universal:start -->
**TwoEdgePathIsUniversal** — Integer vectors observed through u1v1+u2v2 and u2v2+u3v3, with one value per equation, form a universal problem: one fixed instance realises every c.e. set. The predicted decidable "port number 2" shape is therefore universal. The mechanism is a 2×2 block of two-free-coordinate vectors with identity pairings. It forces the column block to be the inverse of the row block, which eliminates the trapped coordinates and leaves b1w1 + b2w2 = 1 on the shared coordinate. That coordinate is readable through the second form, so pinning b2 = 1 gives w2 = 1 − b1w1. Corollary: a diagonal family of integral forms is universal iff a support has ≥ 3 coordinates or the support graph is not a matching. Sign-proportional matchings are decidable, and only twisted matchings remain open. Refutes the port law of this collection. Informal, not independently audited.
<!-- two-edge-path-is-universal:end -->


<!-- dual-pairing-criterion-for-rank-two-blocks:start -->
**DualPairingCriterionForRankTwoBlocks** — A 2×2 block of four one-term equations λ(R_i, C_j) = κδ_ij forces f(R_1)g(C_1) + f(R_2)g(C_2) = κλ*(f, g) for all functionals f, g, where λ* is the dual pairing. With readable f, g this is a product gate exactly when λ*(f, g) ≠ 0. For monomial families this gives an exact universality criterion term by term: the two-edge path of symmetric forms and the alternating triangle (three Plücker coordinates observed separately) are universal; the alternating two-edge path and one-sided readability are degenerate and remain open. Replaces the port number by a block port and corrects the proposal that two-sided readability alone is the invariant. Informal, not independently audited.
<!-- dual-pairing-criterion-for-rank-two-blocks:end -->


<!-- untwisted-split-interfaces-are-decidable:start -->
**UntwistedSplitInterfacesAreDecidable** — A general decidability theorem for one-term bilinear interfaces over ℤ (several integral forms, one observed value per equation, constants allowed). No carrier has a readable functional exactly when the family is *split*: whatever an instance pins on a vector, its 2-dimensional views stay independent, a finite rank condition on the observation spaces. Every split family whose views carry lattices on which all forms are unimodular up to scalars (*untwisted*, a decidable condition, automatic for view forests) is decidable, via rational-constraint equations in GL_2(ℤ). This covers fans, view trees and cycles as well as all earlier rank-two cells. Twisted split families reduce to GL_2(ℤ[1/M]), the group of the ℤ[1/p] completion cell. The escape set is identified exactly. Informal, not independently audited.
<!-- untwisted-split-interfaces-are-decidable:end -->


<!-- one-sided-three-port-gate-is-universal:start -->
**OneSidedThreePortGateIsUniversal** — The observations u·y, u·y′, u·(y+y′) of rows u ∈ ℤ² against columns (y, y′) ∈ ℤ⁴ form a one-term interface with no readable row functional, so it has no two-sided readable block. Yet it has one fixed instance realising every c.e. set: a single-equation product gate whose input and output are read by the other two observations, with all coefficients 1. Every pair of the three observations is decidable. In matrix terms, integer rank-two factorisation completion is decidable but becomes universal when the column factors must come in triples (y, y′, y+y′). The example refutes "one-sided readability ⇒ decidable" and suggests the corrected law: universal iff some gate form has total readable carrier dimension at least 2. Informal, not independently audited.
<!-- one-sided-three-port-gate-is-universal:end -->


<!-- secant-semiregularity-no-go-on-abelian-fourfolds:start -->
- [SecantSemiregularityNoGoOnAbelianFourfolds](SecantSemiregularityNoGoOnAbelianFourfolds/) — (M4) is impossible for simple objects: rank(σ∘κ)=12 on secant planes, ext¹≥8 and χ>0 force ext²≥χ+14, so no simple secant object on an abelian fourfold is semiregular.
<!-- secant-semiregularity-no-go-on-abelian-fourfolds:end -->


<!-- ignition-and-extinction-numbers:start -->
**IgnitionAndExtinctionNumbers** — n-ary decidability tables. Ignition and extinction spectra are defined (the sizes at which a combination first turns undecidable, or first turns decidable). A computable combination never ignites and a monotone one never extinguishes. Under symmetric difference the decidability pattern is a linear subspace of F_2^k, and every subspace occurs. Every set of sizes is an ignition spectrum, and Diophantine systems with one shared unknown ignite at every size k. The monadic theory of the binary tree with one successor and equal level is already undecidable. Natural thresholds: modal products of K and two-variable logic with equivalence relations have threshold 3, Post correspondence 3 to 5, 15×15 mortality 2. Also covered: tables for language, machine, tiling, matrix, presentation and rewriting operations (a unit law that forces the U rows; a tested-store law for intersection emptiness, visibly pushdown over the same versus different partitions; union of relators fully free), and the complexity shadow (union of finite constraint languages is tractable iff a common weak near-unanimity polymorphism exists; which abstract laws survive). Informal, not independently audited.
<!-- ignition-and-extinction-numbers:end -->


<!-- composition-theorems-and-the-table-for-theories:start -->
**CompositionTheoremsAndTheTableForTheories** (informal, not independently audited). Which decidability cells (UU→D, …, DD→U) occur when theories, structures, modal logics or groups are combined. Two properties settle the shape of the table. A composition theorem forces DD→D. Recovery of each factor forces the two undecidable rows. Each of the four combinations is realised by natural operations. An exact dichotomy is proved for a marked sum together with a cross relation R: DD→D is forced iff R has finitely many distinct rows; otherwise two decidable structures combine to interpret arithmetic. Joint expansions of decidable structures can reach second-order arithmetic. Under FO the Cartesian product is tame; under MSO it ignites on grids. Intersections of theories erase undecidability only through Stone complementarity. For a double of a group, WP(G *_A G) ≡ WP(G) ⊕ membership in A. Literature claims are marked recalled, not opened.
<!-- composition-theorems-and-the-table-for-theories:end -->


<!-- eightfold-buchweitz-flenner-step-and-synthesis:start -->
- [EightfoldBuchweitzFlennerStepAndSynthesis](EightfoldBuchweitzFlennerStepAndSynthesis/) — The twisted Buchweitz–Flenner step is dimension-independent (PROVED for sheaves), (M4) needs an extra sheaf hypothesis, and direct sums and pure-tensor boundary lifts are killed.
<!-- eightfold-buchweitz-flenner-step-and-synthesis:end -->


<!-- decidability-tables-for-ring-operations:start -->
- **DecidabilityTablesForRingOperations**: which of the six decidability cells (UU→D, …, DD→U) occur for Hilbert's tenth problem under product rings, tensor products, composita and intersections of fields. For integer coefficients, products never create undecidability. They erase it (UU→D) exactly through a disconnected factor with cross-domination, and they cannot erase it when both factors are connected. Elementary finite-field witness: F_ℓ × F_p^{(X)} and F_p × F_ℓ^{(Y)}. Two real closed subfields of the algebraic numbers in almost every relative position have an undecidable intersection (DD→U). The tensor product erases undecidability (K ⊗ ℤ[i] = K(i)). A conservativity criterion gives the two-out-of-three pattern. A two-key split law covers the minimal DD→U pairs. DD→U for ⊗ and for composita remains open. Informal, not independently audited.
<!-- decidability-tables-for-ring-operations:end -->


<!-- decidability-truth-tables-of-operations:start -->
**DecidabilityTruthTablesOfOperations** (informal, not independently audited): for an operation C on problems, the table records which of UU→D, UU→U, DU→D, DU→U, DD→D, DD→U occur. Laws proved: Turing-bounded operations forbid DD→U; a Baire transfer lemma excludes the table (D,U,D) for every continuous operation; two-out-of-three operations never have exactly one undecidable among A, B, C(A,B); identities force cells (unit gives DU→U, absorbing element gives DU→D, idempotence gives UU→U); an order law makes Turing join (U,U,D) and degree meets (F,D,D), refuting "idempotent operations leave rows free"; finite-basis collapse (one-letter Kleene star, subword closures) gives (D,D,D). Full tables with witnesses for about 25 standard operations, degree spectra, and the classification of the 27 symmetric tables: all are realised at level Δ⁰₄, 7 by Turing functionals, (D,U,D) impossible, (U,D,D) open for Turing functionals.
<!-- decidability-truth-tables-of-operations:end -->


<!-- decidability-truth-tables-index:start -->
**DecidabilityTruthTablesIndex** — overview of four packages on decidability truth tables: for an operation C on problems, which of the cells UU→D, UU→U, DU→D, DU→U, DD→D, DD→U occur. Master statement: the DD row is governed by whether C is a computable or composition-type function of the two problems (Feferman–Vaught operations force DD→D; a cross relation with infinitely many rows gives arithmetic); the U rows are governed by recovery of the inputs (two-out-of-three; linear-subspace law for symmetric difference); undecidability is lost only through six mechanisms (collapse, complementarity, saturation, quotient, domination, finite-basis collapse). Includes a table of about thirty operations on sets, theories, logics, groups, rings, languages and constraint languages, the classification of the 27 symmetric tables, ignition and extinction numbers, six refuted candidate laws and the open cells (tensor and compositum DD→U). Packages: DecidabilityTruthTablesOfOperations, CompositionTheoremsAndTheTableForTheories, DecidabilityTablesForRingOperations, IgnitionAndExtinctionNumbers. Informal, not independently audited.
<!-- decidability-truth-tables-index:end -->


<!-- flat-class-escape-for-weil-witnesses:start -->
- [FlatClassEscapeForWeilWitnesses](FlatClassEscapeForWeilWitnesses/) — Off a proper closed set, bounded Weil witnesses on the CM isogeny class must be flat-class and not divisor products, so Hermitian-lattice reduction cannot prove the uniform bound.
<!-- flat-class-escape-for-weil-witnesses:end -->


<!-- uniformity-and-its-failure-modes-for-weil-witnesses:start -->
- [UniformityAndItsFailureModesForWeilWitnesses](UniformityAndItsFailureModesForWeilWitnesses/) — Weil witness complexity as one-subvariety degree; barriers to refuting generic Weil HC; HC_W on new 6-dimensional loci of non-split sixfold families; (U) at fixed level as a finite check; either (U) or polynomial degree growth of the bounded-witness loci.
<!-- uniformity-and-its-failure-modes-for-weil-witnesses:end -->


<!-- permanent-segre-slice-defect:start -->
- [Slice defects and the Segre border rank of the row permanent](PermanentSegreSliceDefect/README.md). A general-$n$ inequality $r\ge2^{n-1}-\sum\varepsilon$ for border decompositions of the row permanent, exact $2^{n-1}$ under a three-row slice condition on the limit scheme, a Segre reading of Han's Young flattening, and a prior-art survey. The conjecture $b_n=2^{n-1}$ remains open. Written proof, not independently audited.
<!-- permanent-segre-slice-defect:end -->


<!-- permanent-flattening-barriers:start -->
- [Flattening barriers for the Segre border rank of the row permanent](PermanentFlatteningBarriers/README.md). Exterior-algebra and per-row Koszul flattenings certify less than $2^{n-1}$ for $n\ge4$ (asymptotically about $0.64$ and $0.74$ of it); injective per-row exterior flattenings are capped by the Segre cactus rank, with an algebra characterization of that rank. The conjecture remains open. Written proofs, not independently audited.
<!-- permanent-flattening-barriers:end -->


<!-- picard-numbers-from-torsor-points-over-ct:start -->
**PicardNumbersFromTorsorPointsOverCt** (informal, not independently audited). The Picard number of every smooth projective variety over ℚ̄ is computable from one Diophantine problem over ℂ(t): which 2-coverings of Jacobians of Lefschetz-pencil fibres have ℂ(t)-points. In a Lefschetz pencil all Néron component groups vanish, so the Selmer group is purely topological, and a Shioda–Tate formula of any genus with exact 2-torsion bookkeeping recovers ρ. Conversely ρ decides the torsor problem with one query, which gives ρ ≡_T TOR2. Consequences: H10(ℂ(t)) decidable ⇒ ρ computable in all dimensions; under the Tate conjecture, a torsor fragment of H10(ℂ(t)) of unbounded dimension is decidable. This generalises the elliptic-surface equivalence of HilbertTenthForCurvesOverCtAndPicardNumbers.
<!-- picard-numbers-from-torsor-points-over-ct:end -->


<!-- hodge-class-recognition-law:start -->
**HodgeClassRecognitionLaw** (informal, not independently audited). Whether a rational class on a smooth projective variety over ℚ̄ is a Hodge class is Π⁰₁: a few periods vanish. It becomes decidable under the Hodge conjecture in that degree (cycle search with an exact integral class) and, separately, under the Kontsevich–Zagier formal-relation conjecture alone. It is unconditionally decidable in degrees 2 and 2d − 2. Dimension is a different matter: for divisors, membership is decidable but the Picard number is Turing equivalent to a torsor problem over ℂ(t) (PicardNumbersFromTorsorPointsOverCt). The zero-test shape matches real exponentiation, where Weak Schanuel plays the certifying role. Parts are likely folklore.
<!-- hodge-class-recognition-law:end -->


<!-- feasible-shadow-of-undecidability-thresholds:start -->
**FeasibleShadowOfUndecidabilityThresholds** — When does an undecidability threshold of a Diophantine-type problem cast an NP-completeness threshold on bounded boxes? Upward always, given a witness-honest compiler: one compiler gives Σ⁰₁-completeness and NP-completeness of the box problem, and NP = D is needed exactly when the compiler accepts only a fixed shape. Downward never as stated: box hardness starts at or below the undecidability threshold (two unknowns for one equation over ℤ; rank 1 of the rank law is exactly divisor-in-an-interval), and the decidable side is governed by a hidden rank (bounded-rank semilinear lifts give P by Lenstra). For fixed arity the value box is always in P. The algebraic shadow (box enumerators κ·perm, not in VP) is unconditional, while the Boolean one is equivalent to P ≠ NP. Informal, not independently audited.
<!-- feasible-shadow-of-undecidability-thresholds:end -->


<!-- box-shadows-are-not-invariants-of-the-problem:start -->
**BoxShadowsAreNotInvariantsOfTheProblem** — Is the complexity of the bounded-box version of an undecidable Diophantine problem determined by the problem? No: for every nontrivial A ∈ NP the halting set K has a polynomial Diophantine representation whose value-box shadow is polynomial-time equivalent to A, and an exponential Diophantine one whose bit-box shadow is equivalent to A (in particular one in P, via the padding z = 2^h). So K has box shadows in P, NP-complete, GI-complete and, if P ≠ NP, intermediate. "Undecidable ⇒ box NP-complete" is a property of witness-honest compilers, not of problems. Open: polynomial representations with bit boxes. Informal, not independently audited.
<!-- box-shadows-are-not-invariants-of-the-problem:end -->


<!-- desargues-forcing-and-the-concurrence-wall-at-three:start -->
**DesarguesForcingAndTheConcurrenceWallAtThree** — The concurrence wall sits exactly at point-degree 3. Faithful realisability of point–line schemes in which every point lies on exactly 3 lines is equivalent to the existential theory of the field, uniformly over every infinite field: Σ⁰₁-complete over ℚ and ∃ℝ-complete over ℝ. Point-degree ≤ 2 is linear-time. The tool is Desargues forcing: seven points and nine declared 3-point lines force three points to be collinear without declaring their line. Chaining these gives "virtual lines" with any number of points. The dual result says rank-3 linear hypergraphs of point-degree ≤ 8, realised by full lines, are universal. Over ℝ with unbounded degree this, the point-degree-3 dual and a Pappus forcing gadget were already proved by Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985); see CORRECTIONS.md, which also repairs a characteristic-2 step. Bidegree (3,3) stays open for connected (n₃) configurations. Informal, not independently audited.
<!-- desargues-forcing-and-the-concurrence-wall-at-three:end -->


<!-- zero-pattern-wall-for-bilinear-forms:start -->
**ZeroPatternWallForBilinearForms** — This package proves one dimensional wall for the homogeneous shadow of bilinear interfaces, namely exact zero patterns of a nondegenerate form of rank r over an infinite field. Rank ≤ 2 is combinatorial. For rank r ≥ 3 the problem is always solvable below row-degree max(3, r−1), and from that degree on it is equivalent to the existential theory of the field. In particular, in P³ points on just 3 planes are universal. Recognising commuting graphs is linear-time in H₃ but Σ⁰₁-complete in H₅(ℤ). Faithful orthogonality graphs in ℝ³ are ∃ℝ-complete. Zero patterns are scale-invariant, so the unit group never enters. This explains why the homogeneous walls are dimensional, while the valued walls (ℤ versus ℚ at rank 2) are arithmetic. Informal, not independently audited.
<!-- zero-pattern-wall-for-bilinear-forms:end -->


<!-- permanent-borel-normal-form:start -->
- [Borel normal form and a block recursion for the row permanent](PermanentBorelNormalForm/README.md). Border decompositions of the row permanent normalize to a Borel-fixed one-point limit, where the slice-defect criterion becomes a single tensor-membership test; a Laplace-type recursion of the subset matrix isolates the doubling obstruction. The conjecture $b_n=2^{n-1}$ remains open. Written proofs, not independently audited.
<!-- permanent-borel-normal-form:end -->


<!-- permanent-contact-order-class:start -->
- [Contact-order classes for the Segre border rank of the row permanent](PermanentContactOrderClass/README.md). Exact $2^{n-1}$ for arcs satisfying a per-summand contact-order condition, strictly larger than the pole-order class; $r\ge2^{n-1}-(n-2)e$ for arbitrary weights with $e$ violating summands; reduction to anchored flag-normal arcs in residue characteristic 2. The conjecture remains open. Written proofs, not independently audited.
<!-- permanent-contact-order-class:end -->


<!-- murphys-law-for-the-topology-of-rational-points:start -->
**MurphysLawForTheTopologyOfRationalPoints** — Informal, not independently audited. Uses Bhargava–Burungale (ℤ Diophantine in ℚ) and Poonen's Theorem 1.3. The real closures of rational value sets g(Y(ℚ)) of morphisms from regular projective varieties are exactly the c.e. closed sets. One fixed variety realises all of them as fibres. Compactness law: "the closure of Y(ℚ) meets a semialgebraic test set T" is Σ⁰₁ for open T, Π⁰₂ for compact T and Σ⁰₃ for closed T, and each bound is sharp on one fixed variety. Mazur's finiteness question is Σ⁰₃ for every projective variety and Σ⁰₃-complete on value-set fibres. Uncountability is Σ¹₁-complete. Weak approximation at a test set is Π⁰₂-complete. A real-bounded Diophantine-definition lemma gives every affine statement from Bhargava–Burungale alone.
<!-- murphys-law-for-the-topology-of-rational-points:end -->


<!-- murphys-law-for-geometric-decision-problems:start -->
**MurphysLawForGeometricDecisionProblems** — Informal, not independently audited; an organising law. The level of a geometric decision problem in the arithmetical or analytical hierarchy is fixed by the topology of its witness class or test set: discrete or open Σ⁰₁, compact Π⁰₁, σ-compact Σ⁰₂, closure against a compact test Π⁰₂, closure against a closed test Σ⁰₃, computable witnesses Σ⁰₃, all witnesses in a non-σ-compact space Σ¹₁. Tame domains collapse: H10 over ℂ(t) and ℂ[t] is Σ⁰₁. Under a pattern interface over a ring with a Diophantine model of ℕ, one fixed object realises every c.e. set together with all index sets. The earlier fixed-object undecidability results (map extension, R-equivalence, affine isomorphism, sandwich, Σ¹₁ entire functions, Mazur) each sit in their predicted cell. Σ¹₁-hardness forces non-σ-compact, non-computable witnesses. The upper bounds are folklore; the new lower bounds are in MurphysLawForTheTopologyOfRationalPoints.
<!-- murphys-law-for-geometric-decision-problems:end -->


<!-- doubly-exponential-coordinates-at-point-degree-three:start -->
**DoublyExponentialCoordinatesAtPointDegreeThree** — There are explicit configurations with O(n) points, every point on exactly 3 lines and lines of at most 7 points, that are realisable over ℚ but need integer coordinates of size 2^{2^{Ω(n)}}. Over ℝ some declared line must carry a cross-ratio ≥ 2^{2^n−1}. Proof: an integral cross-ratio bound plus the concurrence-wall encoding of repeated squaring. Informal, not independently audited; modulo the unaudited wall construction.
<!-- doubly-exponential-coordinates-at-point-degree-three:end -->


<!-- minimal-collinearity-forcing-gadgets:start -->
**MinimalCollinearityForcingGadgets** — The smallest configuration of declared 3-point lines that forces three points to be collinear in every faithful realisation is the Pappus gadget: 6 new points and 8 lines, versus 7 and 9 for Desargues. It works over every field. In characteristic ≠ 2 no gadget has fewer than 6 new points or fewer than 8 lines. In characteristic 2 the Fano quadrangle (4 points, 6 lines) is optimal. A better triple schedule lowers the concurrence-wall line size at point-degree 3 from 8 to 7. Also corrects a characteristic-2 slip in the doubling step of the wall's size estimate. Informal, not independently audited.
<!-- minimal-collinearity-forcing-gadgets:end -->


<!-- field-classification-of-the-concurrence-wall-at-three:start -->
**FieldClassificationOfTheConcurrenceWallAtThree** — Field-by-field status of realisability for configurations with every point on exactly 3 lines: decidable (HN-equivalent) over algebraically closed fields and C(t), ER-complete over R and R(t), Sigma^0_1-complete over Q, Q(t) and totally real fields, decidable over Q_p, Q_p(t), F_q((t)) and Q^tr, open over F_q(t); over PAC fields it is Turing-equivalent to the set of integer polynomials with a root (every degree occurs); exact-degree-3 configurations classify infinite algebraic fields up to isomorphism; over a fixed finite field the problem is finite while Th_E(F_q) is NP-complete. Corrects the source's size remark in characteristic 2 (repaired by flattening) and two neighbouring lemmas. Informal, not independently audited.
<!-- field-classification-of-the-concurrence-wall-at-three:end -->


<!-- murphys-law-at-point-degree-three:start -->
**MurphysLawAtPointDegreeThree** — For every integer system F there is a line-scheme with every point on exactly 3 lines (lines of at most 7 points) whose faithful realisation scheme is PGL_3 x R_0 with R_0 smooth and surjective over Spec Z[x]/(F); hence Murphy's law (every singularity type over Z) holds already at point-degree three, characteristic-free. Semialgebraic (Mnev) stable equivalence is not obtained and stays open. Completeness inherits BoundedDegreeConcurrenceUniversality. Informal, not independently audited.
<!-- murphys-law-at-point-degree-three:end -->


<!-- concurrence-point-kernel-and-the-sixth-slice:start -->
**ConcurrencePointKernelAndTheSixthSlice** — Just above the concurrence wall, parameterised by the number τ of points on ≥ 3 lines. Two safe deletion rules give a linear-time polynomial kernel (≤ C(τ,2) lines), the same over every infinite field; uniform FPT in τ holds exactly when Th_∃⁰(K) is decidable. Sharp threshold: τ ≤ 5 is purely combinatorial (partial linear space) over every infinite field, τ = 6 too in characteristic ≠ 2, while an explicit 7-point configuration with τ = 6 is realisable exactly outside characteristic 2 — correcting the claim that characteristic enters at τ = 7. Bounded pathwidth does not help: over ℚ, point-degree-3 realisability stays Σ⁰₁-complete at pathwidth ≤ c₀ (modulo the Desargues-forcing package). Informal, not independently audited.
<!-- concurrence-point-kernel-and-the-sixth-slice:end -->


<!-- separated-approximate-realisability-at-the-concurrence-wall:start -->
**SeparatedApproximateRealisabilityAtTheConcurrenceWall** — Approximate point–line realisability needs a separation scale: without one every configuration is ε-realisable (collapse). With δ-separation: exact realisability ⟺ (ε, δ)-realisability for all ε (compactness), with an explicit doubly exponential gap ε₀ from Jeronimo–Perrucci–Tsigaridas. Below the wall (point-degree ≤ 2) approximate realisations are within 6ε/δ of exact ones; above it, at point-degree exactly 3 (lines ≤ 8), the separated gap problem is NP-complete even with 1/poly tolerances, while exact realisability is ∃ℝ-complete — the concurrence wall is also a stability wall. NP-hardness completeness rests on the unaudited degree-4 construction; doubly exponential necessity is conjectured. Informal, not independently audited.
<!-- separated-approximate-realisability-at-the-concurrence-wall:end -->


<!-- grassmannian-walls-for-point-flat-incidences:start -->
**GrassmannianWallsForPointFlatIncidences** — Over every infinite field, faithful realisability of schemes of points and k-flats in P^n has its wall at block size max(3, k+1). Blocks with at most k points are always realisable. Lines behave exactly as in the plane (generic projection). For k ≥ 2, blocks of exactly k+1 points are equivalent to the existential theory of the field, with no intermediate layer. The forcing gadget is a pair of declared planes through the same three points, which gives a virtual line that is also faithful. Consequences: points against planes in P³ with every plane containing exactly 3 points is ∃ℝ-complete over ℝ and Σ⁰₁-complete over ℚ. The point-degree wall for hyperplanes is max(3, n). Relies on Theorem A of DesarguesForcingAndTheConcurrenceWallAtThree. Informal, not independently audited.
<!-- grassmannian-walls-for-point-flat-incidences:end -->


<!-- rank-excess-wall-law-for-block-geometries:start -->
**RankExcessWallLawForBlockGeometries** — Where does faithful realisability of incidence schemes become as hard as the existential theory of the field? Let r be the number of points determining a block. We prove a general lower bound: schemes with blocks of at most r−1 points are always realisable. If two blocks never share r points, blocks of size r reduce to a pair test. The resulting law is: the wall is r if two blocks can share r points, and r+1 otherwise. It is verified on lines (3), k-flats (k+1), circles of an inversive plane (4, by the derived affine plane) and smooth conics (6, by the quadratic Cremona map). For smooth cubics the law predicts 9 and the lower bound 9 is proved. So over one field the wall is a property of the geometry, not of the field. Relies on Theorem A of DesarguesForcingAndTheConcurrenceWallAtThree. Informal, not independently audited.
<!-- rank-excess-wall-law-for-block-geometries:end -->


<!-- existential-theories-as-ages-and-the-limits-of-walls:start -->
**ExistentialTheoriesAsAgesAndTheLimitsOfWalls** — Faithful realisability in a geometry is membership in its age. So the right target of "realisability ≡ existential theory" is the conjunctive existential theory: it equals the full one for fields, but not for pure sets or (ℤ,+). Universal facts: degree-one ages are always decidable (Dickson), and a copy gadget always gives a wall ≤ 3. Limits: a trivial strongly minimal union of cycles has a Σ⁰₁-complete age at degree 2 and interprets no group, so the converse fails. Locally modular structures (ℤ,+) have polynomial conjunctive theories, so there is no wall. Finite structures with at least 3 elements are NP-complete through colouring, with wall 4 for the pure 3-set. At full first-order level, Σ_n incidence sentences of P²(K) are equivalent to Σ_n sentences of K, and are Σ⁰_n-complete over ℚ. Zilber's trichotomy predicts the mechanism of hardness, not the value of the wall. Informal, not independently audited.
<!-- existential-theories-as-ages-and-the-limits-of-walls:end -->


<!-- desargues-forcing-kernel-checked:start -->
**DesarguesForcingKernelChecked**: a Lean 4 and Mathlib formalisation of Desargues forcing (DesarguesForcingAndTheConcurrenceWallAtThree). It kernel-checks the following, with no sorry and no new axioms:
- the gadget soundness (nine declared lines force X, Y, Z collinear) over every field;
- the generic completion over every infinite field, in every characteristic, simultaneously for any number of gadgets;
- the chaining into virtual lines;
- the soundness and completeness of the passage from the degree-four scheme S_F to the rank-3 scheme T_F.

The degree-four construction is not formalised. It enters as an explicit hypothesis Prop (completeness, and weak soundness).
<!-- desargues-forcing-kernel-checked:end -->


<!-- no-four-collinear-universality-audit:start -->
**NoFourCollinearUniversalityAudit** — An audit of the claim that three-point-line universality "breaks dozens of open problems" assuming no four collinear points. The claim is false as stated. The hard faithful instances have no realisation without four collinear points, and the true statement is an open exact (matroid) realisability problem. Over ℝ the rank-3 and degree-3 line results were already proved by Dobler–Kobourov–Mondal–Nöllenburg (2024). Uniform order types have been ∃ℝ-complete since Mnëv/Shor, and no extremal problem can move. What does change: collinearity logic with collinear groups of size 3 is ∃ℝ-complete, and equivalent to Th_∃⁰(K) over every infinite field, which answers a compendium question. Includes a 19-row catalogue and corrections to two earlier packages. Informal, not independently audited.
<!-- no-four-collinear-universality-audit:end -->


<!-- rank-three-segment-representations-at-degree-eight:start -->
**RankThreeSegmentRepresentationsAtDegreeEight** — Segment representability of linear 3-uniform hypergraphs of maximum degree 8 (each hyperedge a straight segment through exactly its vertices, crossings allowed) is ∃ℝ-complete, and Σ⁰₁-complete over ℚ; for linear hypergraphs strict and non-strict versions coincide. Betweenness lemmas show that Desargues and Pappus forcing survive in the segment model, so the concurrence-wall instances behave the same for segments and full lines. Improves the strict degree bound 16 of Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985), who answered the rank-3 question first. Informal, not independently audited.
<!-- rank-three-segment-representations-at-degree-eight:end -->


<!-- division-ring-concurrence-wall-at-three:start -->
**DivisionRingConcurrenceWallAtThree.** The concurrence wall at three holds for every infinite division ring D, commutative or not, in every characteristic. Faithful realisability in P²(D) of point–line schemes with every point on exactly 3 lines is polynomial-time equivalent, uniformly in D, to Th_∃⁰(D), the solvability of non-commutative polynomial systems. Degree ≤ 2 is linear in every infinite projective plane. Commutativity entered the field proof only through the cross-ratio. Here it is replaced by an affine ratio (s_B − s_A)⁻¹(s_C − s_A) relative to a virtual line at infinity, which Desargues forcing creates. Corollaries: realisability over the quaternions is ∃ℝ-complete; over the rational quaternions it is Σ⁰₁-complete; one explicit degree-3 scheme detects non-commutativity. Informal, not independently audited.
<!-- division-ring-concurrence-wall-at-three:end -->


<!-- free-planes-have-no-concurrence-wall:start -->
**FreePlanesHaveNoConcurrenceWall.** In a free projective plane, faithful realisability of point–line schemes has no wall. A finite scheme is realisable iff it is a partial plane with no confined subconfiguration, a linear-time test at every degree, and no configuration forces an undeclared collinearity; Desargues forcing fails. The plane's existential theory is NP-complete, so "realisability ≡ existential theory" fails there unless P = NP. In Desarguesian planes, by contrast, degree-3 realisability already captures the whole existential theory. Also: Th_∃⁰ of the octonions is ∃ℝ-complete and the Desargues gadget is unsound in the Cayley plane, and for finite planes and rings realisability is trivial while Th_∃⁰ is NP-complete. Uses Hall's theorems as recalled in Hyttinen–Paolini. Informal, not independently audited.
<!-- free-planes-have-no-concurrence-wall:end -->


<!-- oriented-concurrence-walls-at-zero-and-three:start -->
**OrientedConcurrenceWallsAtZeroAndThree** — Ordered-field analogue of the Desargues concurrence wall. For oriented point–line schemes (incidences plus orientation signs of point triples), point-degree ≤ 2 gives the same set of realisable schemes over every ordered field: an open-sentence transfer reduces it to ℝ. That set is ∃ℝ-complete already with no lines (simple order types). Point-degree 3 is uniformly equivalent to Th_∃⁰(K,<), using Desargues forcing plus a one-point orientation pin for positivity. So the wall splits: open fragment at 0 (at 2 for betweenness data), equational fragment at 3. Over ℚ: decidable at Δ ≤ 2, Σ⁰₁-complete at Δ = 3. Informal, not independently audited.
<!-- oriented-concurrence-walls-at-zero-and-three:end -->


<!-- valued-concurrence-wall-and-neighbour-forcing:start -->
**ValuedConcurrenceWallAndNeighbourForcing** — Valued-field analogue of the Desargues concurrence wall. Decorate point–line schemes with the Hjelmslev–Klingenberg neighbour relation (same reduction mod the maximal ideal). For every nontrivially valued field, point-degree-3 realisability is uniformly equivalent to Th_∃⁰(K,O). The pin: frame values lie in O exactly when one neighbour relation fails, given three non-neighbour frame points. Point-degree ≤ 2 sees only the completion. So over (ℚ,v_p) it is decidable (equal to ℚ_p) while point-degree 3 is Σ⁰₁-complete; over F_q((t)) every degree is decidable (Anscombe–Fehm). Informal, not independently audited.
<!-- valued-concurrence-wall-and-neighbour-forcing:end -->


<!-- tangency-schemes-and-the-derivation-up-to-scale:start -->
**TangencySchemesAndTheDerivationUpToScale** — Differential-field analogue of the Desargues concurrence wall, and where the analogy breaks. Decorate point–line schemes with tangency (ŷ·∂x̂ = 0), a self-dual, projectively natural incidence. Point-degree-3 tangency realisability is uniformly equivalent to the existential theory of (K, Rat), Rat(s,z,σ) ⟺ ∂s = σ∂z, i.e. of the derivation up to a multiplier. It is not equivalent to that of (K,∂): (ℂ(t), d/dt) and (ℂ(t), t·d/dt) have identical tangency realisability but differ on ∃u ∂u = 1. So no K-uniform reduction exists. A frame-dependent derivative relay repairs this. Also: with exponential relays, point-degree 3 captures Th_∃⁰(ℂ,exp), which is Σ⁰₁-hard. Informal, not independently audited.
<!-- tangency-schemes-and-the-derivation-up-to-scale:end -->


<!-- four-rich-lines-over-finite-fields:start -->
**FourRichLinesOverFiniteFields** (informal, not independently audited). Erdős Problem #101 asks whether n real points with no five collinear span o(n²) four-point lines. Over finite fields the answer is no in every characteristic. The quartic graph {(x, x⁴)} over F_q, q odd, has no five collinear points and exactly (q²−1)/24, (q−1)(q−11)/24 or (q−1)(q−3)/24 four-point lines, depending on whether −2 is a square and whether p = 3. In characteristics 2 and 3, embedded AG(m, 4) and PG(m−1, 3) attain the trivial maximum n(n−1)/12, with every pair on a 4-point line. The cubic graph over F_q, p ≥ 5, has exactly ⌊n(n−3)/6⌋+1 three-point lines, the Green–Tao real orchard value. So any proof of #101 must use characteristic 0.
<!-- four-rich-lines-over-finite-fields:end -->


<!-- erdos-hundred-one-curves-and-euler:start -->
**ErdosHundredOneCurvesAndEuler** (informal, not independently audited). Erdős Problem #101 asks whether n real points with no five collinear span o(n²) four-point lines. It is still open. Near-extremal orchard sets lie on cubics (Green–Tao). In contrast, a set with no five collinear lying on any curve of degree ≤ D spans only O_D(n^{11/6}) four-point lines, by the Elekes–Szabó theory in the form of Raz–Sharir–de Zeeuw. So a counterexample with cn² four-point lines has at least 3cn − o(n) points off every bounded-degree curve. Melchior's equation gives t₄ ≤ (C(n,2) − 3)/7 over ℝ, and Hirzebruch's inequality gives t₄ ≤ n(n−3)/12 over ℂ. All three statements fail over finite fields.
<!-- erdos-hundred-one-curves-and-euler:end -->


<!-- bidegree-three-configurations-have-one-closing-equation:start -->
**BidegreeThreeConfigurationsHaveOneClosingEquation** — Point–line configurations with every point on ≤ 3 lines and every line with ≤ 3 points have Levi graphs of maximum degree 3. Every non-3-regular component is therefore a free ruler construction, and every (n₃) component is a free construction plus one closing equation. Consequences, for faithful and exact realisations alike: without (n₃) components realisability is a polynomial identity test (coRP, depending only on the characteristic); the realisation space of a connected (n₃) configuration is an open part of one Cartier divisor in a smooth rational variety, of dimension exactly n − 8 (or n − 7 for theorem configurations) modulo PGL₃; and Murphy's law fails at bidegree (3,3), although it holds at (3, ≤ 7). Pisanski's question (∃ℝ compendium CG-Open15) is reduced to universality of closing polynomials and stays open. Informal, not independently audited.
<!-- bidegree-three-configurations-have-one-closing-equation:end -->


<!-- empty-hexagons-with-collinear-triples:start -->
**EmptyHexagonsWithCollinearTriples** (informal, not independently audited). Whether every large point set with no 4 collinear points contains an empty hexagon (Abel et al. 2009, open problem; still open per Barát et al. 2015) is not settled here, but any counterexample is confined to a narrow regime. (1) If all but s points lie on an irreducible conic or cubic, then P has a k-hole of size linear in n/(s+1), with no collinearity hypothesis. This adapts Sarkar's cubic-container chord argument from visible cliques to holes. (2) With Green–Tao, sets with no ℓ collinear and at most Kn ordinary lines have holes of linear size, and at most n(log log n)^c ordinary lines already forces holes of every fixed size. So a counterexample has more than n(log log n)^c ordinary lines. (3) Fewer than n/30 collinear triples forces a 6-hole (via h(6) = 30). (4) Replacing points by arbitrary tiny clusters never destroys a hole, so a counterexample cannot have all its collinear triples at small scale. (5) The question is semi-decidable. Horton sets show that k = 6 is the only open case at ℓ = 4.
<!-- empty-hexagons-with-collinear-triples:end -->


<!-- empty-polygons-as-bands-under-duality:start -->
**EmptyPolygonsAsBandsUnderDuality** (informal, not independently audited). Under the standard polarity, a point lies in conv(X) exactly when its dual line stays in the band between the lower and upper envelopes of the dual lines of X. Hence a k-hole of P is exactly k dual lines, each carrying an envelope edge, with every other dual line leaving their band, and "no 4 collinear" becomes "no 4 concurrent". Faces of the dual arrangement encode line separations, not holes (a convex n-gon has C(n,k) k-holes but only O(n²) dual faces), so the proposed "dual face statement" is a different problem. A distinguished point (the dual of the line at infinity) is necessary.
<!-- empty-polygons-as-bands-under-duality:end -->


<!-- big-line-big-clique-status-and-field-free-analogues:start -->
**BigLineBigCliqueStatusAndFieldFreeAnalogues** (informal, not independently audited). Updated status of the Kára–Pór–Wood big-line-big-clique conjecture: (5, ℓ) has been known for every ℓ since Abel et al. (2009), (6, 4) was settled by Bonnet (2026), and the first open cases are (7, 4) and (6, 5). New elementary results show that order is essential. "k points in general position" holds over every field (at least √(2n/(ℓ−1)) points). "k points pairwise on ordinary lines" fails already for k = 3, ℓ = 4 over ℝ, ℂ and finite fields: the ordinary-pair graph of a cubic-curve subgroup of order prime to 3 is triangle-free, while over ℝ the same sets have linear visible cliques (Sarkar). Also: Tarski transfer (the same threshold over every real closed field, a threshold at most as large over every ordered field), an exactly equivalent dual statement for line arrangements with a viewpoint, and triviality of the projective version at ℓ = 4.
<!-- big-line-big-clique-status-and-field-free-analogues:end -->


<!-- no-four-collinear-visibility-structure:start -->
**NoFourCollinearVisibilityStructure** (informal, not independently audited). Structure of visibility graphs of planar point sets with no 4 collinear points, and an analysis of their recognition. The results are elementary but sharp. Every point sees at least half of the others, by a blocker injection. Non-edges are in bijection with 3-rich lines. With the Green–Tao orchard theorem, the least possible number of visibility edges is exactly ex(n, K₄) when 3 ∤ n and one less when 3 | n, so edge counting proves K₃ and is exactly blind at K₄. Independent sets are in general position, so α ≤ (n + 3)/3, and α ≤ (8/33 + o(1))n via Dumitrescu–Pach–Tóth. On recognition: the problem is in ∃ℝ and equivalent to exact realisability of betweenness triple systems. A line-rigidity observation forces any hardness proof into pencils, which dualise to the open exact form of the Δ = 3 theorem. The faithful Δ = 3 theorem gives no hardness here, because its realisations always contain 4-point virtual lines.
<!-- no-four-collinear-visibility-structure:end -->


<!-- erdos-gyarfas-barrier-for-four-point-distance-patterns:start -->
**ErdosGyarfasBarrierForFourPointDistancePatterns**: lower bounds for Erdős #135 (every 4 points span ≥ 5 distances), whose upper side Tao settled. Every such n-point set spans ≥ 5(n−1)/6 distances. This follows from Erdős–Gyárfás for #136 and improves the (n−1)/2 quoted in the literature. It is also the limit of every argument that uses only the colouring axioms, by Bennett–Cushman–Dudek–Prałat. The natural geometric axioms (weak Sidon, injective bisectors, one point per bisector) hold over F_q, q ≡ 3 mod 4, and there random deletion gives (4,5)-sets of size ≥ 0.15·q^{2/3} with ≤ q−1 ≤ 18·n^{3/2} distances. So an argument valid over finite fields cannot prove more than n^{3/2}, and superlinear bounds (Dumitrescu's Problem 3) need order or topology. Informal, not independently audited.
<!-- erdos-gyarfas-barrier-for-four-point-distance-patterns:end -->


<!-- projective-invariance-and-the-duality-table:start -->
**ProjectiveInvarianceAndTheDualityTable**: what projective duality and the Δ = 3 realisability theorem can and cannot say about extremal discrete geometry. The projectively invariant 4-point conditions are exactly the Boolean combinations of collinearity and cross-ratio data, so duality cannot transport distance patterns (Erdős #135), parallelograms, trapezoids, convex position or betweenness. Affine patterns do dualise relative to the pole of the line at infinity: parallelogram and trapezoid become complete quadrilaterals with two diagonals, or one, through the pole. Unary extremal questions are in PSPACE, and they cannot be ∃ℝ-hard unless P = NP (Berman). A table covers big-line-big-clique, k-holes, Erdős #101, orchard and Sylvester–Gallai, #135 and parallelogram-free sets, giving for each what duality, completeness and incidence bounds give, and the status. Informal, not independently audited.
<!-- projective-invariance-and-the-duality-table:end -->


<!-- duality-and-extremal-plane-geometry-index:start -->
**DualityAndExtremalPlaneGeometryIndex** — Index of eight informal packages testing whether projective duality and the Δ = 3 concurrence theorem bear on big-line-big-clique, empty holes, Erdős #101, orchard problems and Erdős #135. Verdict: completeness gives no extremal bounds (tally barrier), and duality carries only collinearity and cross-ratio. Results include the failure of the finite-field analogue of #101, #135 sets spanning ≥ 5(n−1)/6 distances, conditions a no-6-hole set must satisfy, and a corrected status table for big-line-big-clique. Informal, not independently audited.
<!-- duality-and-extremal-plane-geometry-index:end -->


<!-- exact-universality-of-triple-point-arrangements:start -->
**ExactUniversalityOfTriplePointArrangements**: for every infinite field K, exact realisability of partial Steiner triple systems is polynomial-time equivalent to Th_∃⁰(K). Equivalently: point sets with no four collinear points and prescribed collinear triples, or (dually) line arrangements with only double and triple points and a prescribed intersection lattice. Over ℚ it is Σ⁰₁-complete. Over ℝ it is ∃ℝ-complete, which answers the strong reading of the ∃ℝ-compendium question L9 and sharpens rank-3 matroid realisability to lines of size ≤ 3. The construction uses three direction points and homothety centres; fan-out comes from paired homotheties. Murphy's law holds for the exact realisation spaces. The dual of the faithful Δ = 3 theorem does not give this, and Desargues-minus-a-line separates faithful from exact. Informal, not independently audited.
<!-- exact-universality-of-triple-point-arrangements:end -->


<!-- frame-schemes-and-the-existential-theory-of-agroup:start -->
**FrameSchemesAndTheExistentialTheoryOfAGroup** (informal, unaudited). Group analogue of the Desargues concurrence wall: in the Dowling geometry of a group G, with points on prescribed sides and declared transversal lines, faithful realisability with every point in at most 3 declared lines is polynomial-time equivalent to the conjunctive existential theory of G, for every group G. Degree 1 is trivial over infinite G, and degree 2 is the surface-group fragment. Finite groups: NP-complete iff |G| >= 3. Torsion-free abelian: P.
<!-- frame-schemes-and-the-existential-theory-of-agroup:end -->


<!-- heisenberg-frames-and-the-wall-at-three:start -->
**HeisenbergFramesAndTheWallAtThree** (informal, unaudited). Exact group analogue of the Desargues theorem: for frame schemes over the Heisenberg group H3(K), K infinite with char != 2, dart degree <= 2 is polynomial-time, and degree 3 is equivalent to the parameter-free existential theory of K itself. Same field, same wall at 3. Over Q: Sigma^0_1-complete; over R: ER-complete.
<!-- heisenberg-frames-and-the-wall-at-three:end -->


<!-- menelaus-frames-and-the-abelian-row:start -->
**MenelausFramesAndTheAbelianRow** (informal, unaudited). Planar schemes on the sides of a declared triangle (Menelaus) are frame schemes over K^*, and schemes on three concurrent lines are linear over K^+. Both are in P over Q and R (K^* frames: P iff |mu(K)| <= 2, otherwise NP-hard), although unrestricted point degree 3 is Th_E(K). Gluing them, the affine group K^+ x| K^* carries the full field again at degree 3.
<!-- menelaus-frames-and-the-abelian-row:end -->


<!-- exact-realisability-of-three-point-line-configurations:start -->
**ExactRealisabilityOfThreePointLineConfigurations** — Prescribe exactly which triples of points are collinear, with any two triples sharing at most one point, so that no four points can be collinear. Deciding whether such a configuration exists over an infinite field K is equivalent to the existential theory of K, uniformly in K: Σ⁰₁-complete over ℚ, ∃ℝ-complete over ℝ. Dually, line arrangements with only double and triple points and prescribed triple points are universal. Every number lives on a *virtual* point: the meet of lines spanned by configuration points, which exactness does not police. A dual Desargues gadget (seven 3-point lines) forces each concurrence. Generic private points then make every undeclared triple non-collinear. On these instances faithful and exact realisability coincide, so the long "virtual lines" of the Δ = 3 wall theorem are not needed. Point degree is unbounded; bidegree (3,3) stays open. Informal, not independently audited.
<!-- exact-realisability-of-three-point-line-configurations:end -->


<!-- diamond-criterion-witness-complexity-and-decidability:start -->
- [DiamondCriterionWitnessComplexityAndDecidability](DiamondCriterionWitnessComplexityAndDecidability/) — For the hodge.computer even-sextic GHC problem (Diamond's certificate criterion): GHC ⟺ one denominator-degree bound for the single target X0X1X2Y0Y1Y2 on any Zariski-dense set ⟺ a universal polynomial witness; zero–one law; the statement is Σ⁰₁; proved families (dim ≤ 127) can never give density; single-point deformation test; complexity upper bounds. Informal, not independently audited; general case open.
<!-- diamond-criterion-witness-complexity-and-decidability:end -->


<!-- general-even-sextic-support-reductions:start -->
- [GeneralEvenSexticSupportReductions](GeneralEvenSexticSupportReductions/) — Divisor support for the general even sextic fourfold (hodge.computer problem): support everywhere ⟺ a certificate-degree bound on any Zariski-dense set; unions of proved families and uniform quadric-net/4+2/3+3 mechanisms KILLED; obstruction formula N_φ ≅ K_Ẽ for immersed threefold supports (invariant classes never obstruct at first order); new bound Σh^{1,1} ≥ 867; single-point semiregular reduction (conditional). Informal, not independently audited; general case open.
<!-- general-even-sextic-support-reductions:end -->


<!-- hodge-computer-programme-audit-and-map:start -->
- [HodgeComputerProgrammeAuditAndMap](HodgeComputerProgrammeAuditAndMap/) — Audit and map of the hodge.computer even-sextic GHC programme and its Lean GHC statement: Diamond's equivalence, strictification, the generic criterion and specialization checked correct; proved locus at most 127 of 235 dimensions; Diamond's Waring-rank-3 case lies inside their order-three family; new: all-or-nothing support at a very general sextic, and rational singularities can never support (singularities must contribute ≥ 208 two-forms); the Lean statements have the right truth values, with three minor repairable gaps in the equivalence write-up. Informal, not independently audited.
<!-- hodge-computer-programme-audit-and-map:end -->


<!-- sextic-coniveau-versus-weil-frontier:start -->
- [SexticConiveauVersusWeilFrontier](SexticConiveauVersusWeilFrontier/) — The general even sextic fourfold (hodge.computer GHC problem) is not of abelian type: monodromy on H⁴(X)^τ_prim (rank 1282) is Zariski-dense in the orthogonal group, so the very general Mumford–Tate group is SO and no Weil-type, Kuga–Satake or Markman input can reach the frontier; abelian-type confinement of companion-based mechanisms; a single support component needs h^{2,0} ≥ 208, h^{1,1} ≥ 866; polarized family fully supported for ρ ≥ 19 (modulo cited Kuga–Satake algebraicity); ranked surviving routes. Informal, not independently audited; general case open.
<!-- sextic-coniveau-versus-weil-frontier:end -->


<!-- equivariant-stability-of-immersed-supports:start -->
- [EquivariantStabilityOfImmersedSupports](EquivariantStabilityOfImmersedSupports/) — On even sextic fourfolds (hodge.computer GHC problem): an immersed smooth threefold whose Gysin image lies in the involution-invariant cohomology deforms unobstructed over all even sextics (T¹-lifting; normal bundle = canonical bundle; the obstruction pairs anti-invariant with invariant), and conversely; hence ONE such threefold with Gysin rank ≥ 2 on ONE sextic proves the conjecture for all. General Calabi–Yau-with-group version. Informal, not independently audited; existence of such a threefold open.
<!-- equivariant-stability-of-immersed-supports:end -->


<!-- dynamical-mordell-lang-arithmetical-position-and-effectivity:start -->
**[DynamicalMordellLangArithmeticalPositionAndEffectivity](DynamicalMordellLangArithmeticalPositionAndEffectivity/)**: Dynamical Mordell-Lang is arithmetical (Sigma^0_2 per instance, Pi^0_3 uniformly; the apparent Pi^1_1 over complex points collapses). Progression containment is decidable by Noetherian stabilisation; on any DML class closed under powers and shifts, point-hitting is decidable iff DML is effective. Linear maps with arbitrary targets are equivalent to the Skolem problem; Bell's subvariety undecidability does not transfer to points. Informal, not independently audited.
<!-- dynamical-mordell-lang-arithmetical-position-and-effectivity:end -->


<!-- andrews-curtis-conjecture-logical-form-and-status-of-ak-three:start -->
**AndrewsCurtisConjectureLogicalFormAndStatusOfAkThree** - The Andrews-Curtis conjecture is a Pi^0_2 sentence (not Sigma^1_1); a computable bound on AC moves exists iff ACC holds and triviality of balanced presentations is decidable, and any such bound beats every fixed-height tower (Bridson); no simple-homotopy invariant can certify a counterexample; ACC iff every balanced trivial presentation is AC-equivalent to a thickenable one (from Lackenby 2026). Correction: AK(3) is not known AC-trivial, and its announced stable AC-triviality was withdrawn (misprint in the 2002 source). Informal, not independently audited.
<!-- andrews-curtis-conjecture-logical-form-and-status-of-ak-three:end -->


<!-- strong-shift-equivalence-arithmetical-position:start -->
**[StrongShiftEquivalenceArithmeticalPosition](StrongShiftEquivalenceArithmeticalPosition/)**: Williams' problem located exactly. Strong shift equivalence over Z_+ is Sigma^0_1, not Sigma^1_1. Elementary SSE between essential matrices and size-bounded SSE between irreducible matrices are decidable (Perron entry bound lambda^m). SSE is decidable iff there is a computable size bound on intermediate matrices. For Z^d SFTs with d >= 2, conjugacy (even to the full 2-shift) is Sigma^0_1-complete. Conjugacy of arbitrary subshifts is F_sigma; the analytic level appears only for measure conjugacy. Informal, not independently audited.
<!-- strong-shift-equivalence-arithmetical-position:end -->


<!-- hyperfiniteness-problems-in-the-projective-hierarchy:start -->
**HyperfinitenessProblemsInTheProjectiveHierarchy** - Exact projective positions of the hyperfiniteness problems: hyperfinite CBERs form a Sigma^1_2, Pi^1_1-hard (so non-Sigma^1_1) set; a uniform "hyperfinite iff compiled analytic system unsolvable" certificate exists iff hyperfinite CBERs are Pi^1_1 (Frisch-Shinko-Vidnyanszky Q0.1), which would solve the union problem; Weiss's question for one group is Sigma^1_2 (forcing-immune), Pi^1_3 overall; "all CBERs Borel bounded" is the single Pi^1_3 sentence "E_inf Borel bounded" and implies the union problem; "every Polish group graphic" is the Arant-Kechris-Lutz question, Pi^1_4, at a level where graphability can be ZFC-independent. All problems open. Informal, not independently audited.
<!-- hyperfiniteness-problems-in-the-projective-hierarchy:end -->


<!-- invariant-subspace-problem-logical-form-and-arithmetical-core:start -->
**[InvariantSubspaceProblemLogicalFormAndArithmeticalCore](InvariantSubspaceProblemLogicalFormAndArithmeticalCore/)**: The invariant subspace problem is a Pi^1_2 sentence over l^2 (Sigma^1_1 non-transitivity witnessed by a pair of vectors; Shoenfield-absolute). Its finite-dimensional or finite-codimensional core, point spectrum of T or T*, is F_sigma in SOT* and Sigma^0_2 in codes, and this is sharp: it is Sigma^0_2-complete on computable bilateral weighted shifts. A compactness barrier shows that weak compactness reaches the full witness only for power-compact operators, where ISP is classical. ISP treated as open; the announced l^2 counterexample is noted but not relied on. Informal, not independently audited.
<!-- invariant-subspace-problem-logical-form-and-arithmetical-core:end -->


<!-- independence-for-ring-solvability-done-correctly:start -->
IndependenceForRingSolvabilityDoneCorrectly: tests the claim that conjectures at Pi^1_1 or Sigma^1_2 may be ZFC-independent and that reductions to Sigma^1_1-complete rings would prove unprovability. Refuted as stated: solvability over every Sigma^1_2-presented ring is forcing-absolute, Goedel independence already occurs over Z, and Sierpinski's ring is forcing-independent with trivial H10. Corrected: over the Witt ring with F_2, V_2 true existence statements can be unprovable (impossible over Z), unsolvability carries the Pi^1_1 ordinal scale, compilation transports but never creates unprovability, and genuine forcing independence first appears at Sigma^1_3 for two-sorted flag rings. Informal, not independently audited.
<!-- independence-for-ring-solvability-done-correctly:end -->


<!-- ordinal-calibration-of-unsolvable-witt-systems:start -->
OrdinalCalibrationOfUnsolvableWittSystems: the Sigma^1_1-completeness reduction for big Witt vectors with F_2, V_2 is provable in RCA_0, so Kruskal's theorem, Friedman's extended Kruskal theorem and the well-ordering of epsilon_0, Gamma_0, psi_0(Omega_omega) become unsolvability statements of single explicit Witt systems, unprovable in ACA_0, ATR_0, Pi^1_1-CA_0 respectively; the Pi^1_1 ordinal of a theory equals the supremum of solution-tree ranks of the Witt systems it proves unsolvable; on the existence side a solvable system needs ACA_0^+, which cannot happen over Z. Informal, not independently audited.
<!-- ordinal-calibration-of-unsolvable-witt-systems:end -->


<!-- projective-flag-rings-of-witt-vectors:start -->
ProjectiveFlagRingsOfWittVectors: Hilbert's tenth problem over the big Witt vectors of the ring of integer-valued functions on Baire space, with F_2, V_2 and one tautological element, is Pi^1_2-complete and still Shoenfield-absolute; adding the constant Witt vectors as a second sort makes it Sigma^1_3-complete, and flags of such subrings realize Pi^1_{2m} and Sigma^1_{2m+1}; one fixed system is solvable iff a non-constructible real exists (forcing-independent), another iff omega_1 is inaccessible to reals (strength of an inaccessible); no ring with projective solvability can carry CH or the Suslin hypothesis. Informal, not independently audited.
<!-- projective-flag-rings-of-witt-vectors:end -->


<!-- schanuel-conjecture-inside-the-analytic-compiler-ring:start -->
**SchanuelConjectureInsideTheAnalyticCompilerRing**: informal, not independently audited; Schanuel's Conjecture remains open. Over holomorphic tuples the Ax-provable and Schanuel-hard regions are separated exactly by whether the rational span contains a nonzero constant (splitting theorem), so Schanuel over function rings is Schanuel. Exponentiation as an operation on entire functions gives only the existential theory of the complex exponential field (in Sigma^0_2); the Sigma^1_1 jump of the compiler ring comes from named coordinates. Explicit linear-size existential sentences over O(C^2) with z, e^{2 pi i z} are true exactly when Schanuel fails on a given variety, invariantly under twisting; the growth of their witnesses only measures Diophantine approximation of a hypothetical counterexample (barrier). Uniform Ax is a true Pi^0_2 statement with computable bounds.
<!-- schanuel-conjecture-inside-the-analytic-compiler-ring:end -->


<!-- normal-moore-space-conjecture-is-not-aprojective-statement:start -->
**NormalMooreSpaceConjectureIsNotAProjectiveStatement** - CH-sensitivity barrier: if ZFC+CH proves phi and phi is ZFC-equivalent to a statement about L(R) (any projective or second-order-arithmetic sentence), then ZFC proves phi (sigma-closed collapse adds no reals). Hence the separable Normal Moore Space Conjecture (equivalently: no uncountable Q-set) is equivalent to no projective statement, assuming only Con(ZFC), and the full conjecture is equivalent to none unless ZFC refutes it. No Sigma^1_1-compiled system can encode either; compiled statements are Mostowski-absolute. Placement of projective Ramsey properties. Informal, not independently audited.
<!-- normal-moore-space-conjecture-is-not-aprojective-statement:end -->


<!-- algebraic-criteria-cannot-see-analytic-completeness:start -->
**AlgebraicCriteriaCannotSeeAnalyticCompleteness** — Barrier theorems for the Σ¹₁-complete Diophantine problems (integer sequences with shift, Witt vectors with Frobenius or Verschiebung, entire functions with exponentials). From an index of any sound Σ¹₁ unsolvability test, or any Π¹₁ solvability test, one computes a system the test misses. This includes proofs in any Π¹₁-sound c.e. theory. A Σ¹₁-complete family passes every local test (ℝ, ℤ_ℓ, ℤ/m, finite windows). Tame invariants (dimension, genus, Newton polygon, any first-order property over ℝ or ℂ) are eventually constant on the universal family. A Σ¹₁-complete family has no solution of hyperarithmetically bounded height, and for entire functions no solution of finite order. The "meagre / measure-zero" form of the barrier is false: by the Baire property and a 0–1 law, the generic answer is a single bit, and that bit is Σ¹₁-hard. Corrects claim 1 of the Σ¹₁-compiler thesis. Informal, not independently audited.
<!-- algebraic-criteria-cannot-see-analytic-completeness:end -->


<!-- window-properness-dichotomy-for-shift-diophantine-problems:start -->
**WindowPropernessDichotomyForShiftDiophantineProblems** — Classifies shift-coupled Diophantine systems (integer sequences with shift; Witt vectors with Frobenius in ghost coordinates) by the real geometry of their window correspondence. Bounded windows are decidable. Graphs of polynomial maps are exactly H10(ℤ) (Noetherian stabilisation). Proper windows, a property decidable by Tarski, are Σ⁰₂-complete via a self-stabilising counter machine. Finite integer fibres lie between Σ⁰₂ and Σ⁰₃ (Σ⁰₃-complete if finite-fold representations exist). A window that is proper off a single bit is already Σ¹₁-complete. Choice-recurrence theorem: solutions meeting the non-proper locus finitely often always form a Σ⁰₂ problem, so analytic completeness lives only in infinitely recurring unbounded choices. Algebra fixes the level of a class, not the answer. Informal, not independently audited.
<!-- window-properness-dichotomy-for-shift-diophantine-problems:end -->


<!-- tate-shafarevich-finiteness-is-sigma-two:start -->
**[TateShafarevichFinitenessIsSigmaTwo](TateShafarevichFinitenessIsSigmaTwo/)**: hierarchy position of finiteness of Tate–Shafarevich groups (informal, not independently audited; no new finiteness claimed). Finiteness of Ш[p^∞] is Σ⁰₁ and infiniteness is Π⁰₁: the "infinite p-divisible branch" is a computably bounded Π⁰₁ tree, so König's lemma removes the Σ¹₁ form, by the same compactness that caps Witt-vector problems over ℤ_p at Π⁰₁. Selmer corank ≥ k is Π⁰₁. Finiteness of all of Ш is Σ⁰₂, uniformly, via Selmer dimensions at large primes, so "Ш always finite" is a Π⁰₃ sentence. Over global function fields it is Σ⁰₁ given the Kato–Trihan one-prime theorem. No hardness theorem is possible without refuting the conjecture.
<!-- tate-shafarevich-finiteness-is-sigma-two:end -->


<!-- pcurvature-conjecture-reduces-to-the-three-punctured-line-over-q:start -->
**[PCurvatureConjectureReducesToTheThreePuncturedLineOverQ](PCurvatureConjectureReducesToTheThreePuncturedLineOverQ/)**: the Grothendieck–Katz p-curvature conjecture through the hierarchy (informal, not independently audited; GK not claimed). GK is a Π⁰₂ sentence: the hypothesis is Σ⁰₂ and the conclusion is Σ⁰₁, decidable on curves. Using Lefschetz, Belyi twice, and the compatibility of p-curvature with finite étale pushforward, GK over number fields is equivalent to GK for connections on ℙ¹∖{0,1,∞} over ℚ, i.e. for operators in ℚ(x)[d/dx]. "Almost all primes" cannot be weakened to density one over K ≠ ℚ (rank-one counterexample), while density one suffices over ℚ in rank one and genus zero. Witt-vector test: the Legendre solution lies in W(ℤ) = 1 + xℤ[[x]] at every prime but has nonzero p-curvature at every odd p, so Frobenius/Witt data detect nilpotence, not vanishing.
<!-- pcurvature-conjecture-reduces-to-the-three-punctured-line-over-q:end -->


<!-- abelian-galois-towers-and-the-hierarchy-of-inverse-galois-problems:start -->
**[AbelianGaloisTowersAndTheHierarchyOfInverseGaloisProblems](AbelianGaloisTowersAndTheHierarchyOfInverseGaloisProblems/)**: places the inverse Galois problem and its profinite forms in the hierarchy (informal, not independently audited). Results: IGP is Π⁰₂; Shafarevich's freeness conjecture for G_{ℚ^ab} is Π⁰₂ via Iwasawa's criterion, not Σ¹₁; freeness of computably presented profinite groups is Π⁰₂-complete; towers with bounded ramification are Π⁰₁ (König). New: a countably based abelian profinite group A is a Galois group over ℚ iff A_ℓ/cl(tors A_ℓ) is procyclic for every ℓ, and realisability of computably presented abelian profinite groups over ℚ is Π⁰₃-complete, so the general tower problem is Π⁰₃-hard (exact position open).
<!-- abelian-galois-towers-and-the-hierarchy-of-inverse-galois-problems:end -->


<!-- jacobian-and-dixmier-conjectures-are-pi-zero-one:start -->
**JacobianAndDixmierConjecturesArePiZeroOne**: informal, not independently audited; both conjectures remain open. JC for fixed dimension and degree is a sentence of ACF_0 (decidable), so JC is Pi^0_1 and absolute; Dixmier for fixed n and degree is Sigma^0_1 unconditionally (constructible exhaustion gives a uniform inverse-degree bound) and decidable with Bavula's bound, so DC is Pi^0_1. Finite-field permutation form via Lefschetz; characteristic-p counterexamples have degree p; the formal-inverse witness is unique and computable, so the Sigma^1_1 compiler has nothing to compile. New kernel equation: x + (Ax)^3 is non-injective iff s + A((3 gamma^2 + s^2) s) = 0 has a solution with gamma in Im A, s nonzero; square-cone criterion proves JC when {v^2 : v in Im A} is additively closed.
<!-- jacobian-and-dixmier-conjectures-are-pi-zero-one:end -->


<!-- arithmetical-census-of-famous-open-problems:start -->
**ArithmeticalCensusOfFamousOpenProblems** — 40 named open problems placed in the arithmetical and analytical hierarchies, each with a proved upper bound and its face-value cell. 29/40 are arithmetical, all at Π⁰₄ or below; 16 of these are projective at face value and collapse through compactness, Tarski, gluing or quantitative PDE theory. 2 plausibly collapse (Borel, Hodge). 9 stay projective at face value with no known collapse: NS on R³, Euler, Kakeya-Hausdorff, square peg, Furstenberg, Whitehead, Hilbert–Smith at Σ¹₁/Π¹₁; invariant subspace at Π¹₂; Banach–Mazur rotation at Π¹₃, above Shoenfield. No sentence can get a projective lower bound without an independence proof. Verdict on the "hidden Σ¹₁ structure" thesis: mostly false, with a precise seven-problem kernel. Informal, not independently audited.
<!-- arithmetical-census-of-famous-open-problems:end -->


<!-- collapse-dichotomy-for-analytic-conjectures:start -->
**CollapseDichotomyForAnalyticConjectures** — When does a face-value Σ¹₁/Π¹₁ open problem really live above arithmetic? A cell theorem answers this exactly for one quantifier block. Existential-open, universal-closed, compact, σ-compact-F_σ (∃) and σ-compact-G_δ (∀) cells collapse to Σ⁰₁–Π⁰₂. Every other cell is Σ¹₁/Π¹₁-complete for suitable families. Also proved: lower bounds for a single sentence are independence proofs, and lower bounds for a conjecture's own family are disproofs, so the "hidden Σ¹₁ structure" audit can only give upper bounds. Hausdorff-dimension minimisation over compact families is Σ¹₁-complete, with a dimension gap; the box-dimension version is Σ⁰₂. Upper-Minkowski Kakeya is Π⁰₂, while Hausdorff Kakeya stays face-value Π¹₁. Informal, not independently audited.
<!-- collapse-dichotomy-for-analytic-conjectures:end -->


<!-- arithmetical-forms-of-six-analytic-conjectures:start -->
**ArithmeticalFormsOfSixAnalyticConjectures** — Six open problems that quantify over infinite objects collapse provably to arithmetic. Erdős's progression conjecture for k ⇔ Σ_j r_k(2^j)/2^j < ∞ (Σ⁰₂, by gluing short lacunary blocks). Littlewood ⇔ a uniform finite-range statement (Π⁰₂, compactness). Kaplansky's zero-divisor/unit/idempotent conjectures are Π⁰₂ (compactness of marked groups). Hilbert 16: "H(n) ≥ m" is Σ⁰₂, finiteness Π⁰₄ (σ-compactness plus analytic return maps). Periodic Navier–Stokes is Π⁰₃ (via Tao's quantitative equivalence). MLC is Π⁰₃ and density of hyperbolicity Π⁰₂. Informal, not independently audited.
<!-- arithmetical-forms-of-six-analytic-conjectures:end -->


<!-- universal-sigma-one-one-diophantine-equations:start -->
**UniversalSigmaOneOneDiophantineEquations** — A universal Σ¹₁ Diophantine equation. One fixed equation over the big Witt vectors W(Z) with F₂,V₂, and one fixed system over O(C²) with z_j, e^{2πiz_j}, each with two integer parameters, have every Σ¹₁ set of naturals as a section. Sizes: 4ν_U+10 unknowns and degree ≤ 8δ_U over W(Z) (242 unknowns, degree ≤ 32 with Jones's reported (58,4)); 1730 unknowns, 742 equations, degree 18 over O(C²). Solution spaces are computably equivalent to chain spaces of a c.e. relation, so the compilation adds no information. Informal, not independently audited.
<!-- universal-sigma-one-one-diophantine-equations:end -->


<!-- compiling-infinitary-witness-problems-into-ring-equations:start -->
**CompilingInfinitaryWitnessProblemsIntoRingEquations** — An explicit compiler from Σ¹₁ problems to ring equations. Every problem with a local-rule presentation compiles into one fixed equation over W(Z) with F₂,V₂ and one fixed system over O(C²) with exponentials; the instance enters only through integer coefficients. Four Σ¹₁-complete families are compiled with explicit rules: ill-founded computable orders, infinite cliques, isomorphism of computable graphs, and infinite orbits of real algebraic correspondences (Π⁰₁ with compact phase space). Boundary: exactly the Σ¹₁ families compile into solvability; Π¹₁ families compile only into unsolvability; arithmetical sentences compile with computable witnesses. Every compiled equation is a fixed gadget applied to an integer Diophantine core. Informal, not independently audited.
<!-- compiling-infinitary-witness-problems-into-ring-equations:end -->


<!-- invariants-of-compiled-systems-see-only-arithmetical-shadows:start -->
**InvariantsOfCompiledSystemsSeeOnlyArithmeticalShadows** — The transfer test for Σ¹₁ problems compiled into ring equations, as a dictionary. Local data say nothing: a robust core makes every compiled Witt system solvable over W(Z[1/6]), all Z_(p), Z_p, Q_p, R, C, and every analytic one solvable in all germ rings, while staying Σ¹₁-complete over W(Z) and O(C²). Witt truncation solvability is exactly the existence of long finite witness chains (König shadow; vacuous for ill-founded orders). Growth and Nevanlinna characteristic of analytic solutions equal the growth of the source witnesses, two-sidedly with explicit distortion, with instances beyond every hyperarithmetical growth bound. Value distribution of individual solutions can be prescribed freely. Growth decides exactly on families with computably bounded witnesses, which are Π⁰₁. Informal, not independently audited.
<!-- invariants-of-compiled-systems-see-only-arithmetical-shadows:end -->


<!-- corona-problem-in-the-ball-and-polydisc-logical-form:start -->
**CoronaProblemInTheBallAndPolydiscLogicalForm**: informal, not independently audited; the corona problem for the ball and polydisc (n >= 2) remains open. Qualitative corona is a Pi^1_1 sentence (emptiness of an effective G_delta set of bad data) and absolute; corona with bounds is Pi^0_3. New product amplification theorem: qualitative corona on Omega x D implies corona with uniform bounds on Omega (interpolating Blaschke product plus Beurling functions), so the polydisc corona problem over all dimensions is equivalent to a single Pi^0_3 sentence. Solutions range over Montel-compact balls, so the Sigma^1_1 compiler has nothing to encode (compactness cap). Elementary solvable classes: data through a disc map, data continuous to the boundary.
<!-- corona-problem-in-the-ball-and-polydisc-logical-form:end -->


<!-- sigma11-compiler-twelve-problems-index:start -->
**Sigma11CompilerTwelveProblemsIndex** - Index of 12 packages testing a proposed Sigma^1_1-compiler method (witness extraction, compilation to Sigma^1_1-complete function rings, geometry) on twelve open problems: inverse Galois, Sha, Grothendieck-Katz, Schanuel, Jacobian/Dixmier, Corona, dynamical Mordell-Lang, Williams, invariant subspace, Andrews-Curtis, hyperfiniteness, Normal Moore Space. Table of true hierarchy positions (most arithmetical; several pasted Sigma^1_1 labels corrected with proof), compiler verdicts (genuine Sigma^1_1 content only for infinite Galois towers, Schanuel and hyperfiniteness), best new results and commit shas. No problem solved. Informal, not independently audited.
<!-- sigma11-compiler-twelve-problems-index:end -->


<!-- size-bounds-for-strong-shift-equivalence-are-component-stability:start -->
**[SizeBoundsForStrongShiftEquivalenceAreComponentStability](SizeBoundsForStrongShiftEquivalenceAreComponentStability/)**: Williams' problem in the fidelity hierarchy (informal, not independently audited). Decidability of strong shift equivalence over ℤ₊ is equivalent to a computable stabilisation modulus for π₀ of the size filtration of Wagoner's complex. This is a tier-0 effectivity condition, not a finiteness property of the fundamental groupoid. The tier-1 analogue (every automorphism realised by paths through bounded-size matrices) is false for the {0,1} complex, because Aut(σ_A) is not finitely generated. For ℤ₊ it is equivalent to finite generation of Aut(σ_A)/Simp(A), which is open. Decidability of components is not a homotopy invariant. Williams' problem stays OPEN.
<!-- size-bounds-for-strong-shift-equivalence-are-component-stability:end -->


<!-- measure-hyperfiniteness-is-pi-one-one-complete-and-the-missing-certificate:start -->
**[MeasureHyperfinitenessIsPiOneOneCompleteAndTheMissingCertificate](MeasureHyperfinitenessIsPiOneOneCompleteAndTheMissingCertificate/)**: measure-hyperfinite CBERs form a Π¹₁-complete set, via a countable criterion for μ-hyperfiniteness. Faithfulness of the measure bridge (HYP = MHYP) implies FSV Question 0.1, the union problem and Weiss; conditionally on FSV Problem 5.1(1), HYP is Π¹₁ iff HYP = MHYP. Forgetful, measured and category invariants are shown blind by tier; cost and ℓ²-Betti numbers are structured tier-0. Informal, not independently audited.
<!-- measure-hyperfiniteness-is-pi-one-one-complete-and-the-missing-certificate:end -->


<!-- andrews-curtis-moves-in-the-fidelity-hierarchy:start -->
- [AndrewsCurtisMovesInTheFidelityHierarchy](AndrewsCurtisMovesInTheFidelityHierarchy/) — The Andrews–Curtis problem placed in the fidelity hierarchy of reductions (informal, not independently audited; ACC remains open). AC classes live at tier 0 of the AC move groupoid, below every geometric enrichment. The homotopy bridge has fidelity exactly −1, even if ACC holds. Aut(F_n) normalises the AC group, which gives Lackenby's Nielsen-elimination theorem in two lines and an Out(F_n)-action on AC classes whose orbits are Q-classes. The 4-dimensional handlebody bridge transfers nothing: Mazur's manifold and B⁴ lie over the same presentation, so a 4-manifold invariant gives an AC invariant only if it is constant on fibres. The Lackenby–Guo 3-manifold bridge is one-sided: it can confirm AC-triviality but never obstruct it. Metric no-go: no computable push into thickenable presentations has fixed-height-tower bounds on both moves and output length. Correction: the Lackenby bridge is 3-dimensional, not 4-dimensional.
<!-- andrews-curtis-moves-in-the-fidelity-hierarchy:end -->


<!-- realization-rank-of-polynomial-frames:start -->
**RealizationRankOfPolynomialFrames** — computes the realization rank r of the ghost hierarchy in Lasserre-type polynomial frames. A duality lemma shows r is the least level at which the dual calculus derives every valid base inequality (so r is a proof-complexity rank, equal to ρ when there are no witnesses); Richter–Tchakaloff shows measure realization equals finite-mixture realization, so the real choice is conv versus closed conv. Results: on R^n, r ∈ {0, ∞} with Hilbert's list as the zero set; the measure-hull rank is 1 where the closed-hull rank is 0 (n = 1, d ≥ 2); for every compact set with interior in dimension ≥ 3 and base degree ≥ 6, r = ∞ for every presentation, while on a linear base r = 0 for the ball and r ≤ (facet levels − 1) for finite sets; on [−1,1] the presentation alone changes r from 0 to 1. Informal, not independently audited.
<!-- realization-rank-of-polynomial-frames:end -->


<!-- realization-rank-of-nonlocal-games:start -->
**RealizationRankOfNonlocalGames** — makes precise the ghost-hierarchy reading of MIP* = RE. In the NPA frame, the game of Ji–Natarajan–Vidick–Wright–Yuen with entangled value at most 1/2 and commuting-operator value 1 has realization rank ∞ even on the two-dimensional base spanned by 1 and the value, and its perfect-play instance has no witnesses but a phantom at every level (obstruction rank ∞), obtained by compactness. A realization-necessity theorem (the existence-side analogue of T2) shows that no effective sound calculus can have computably bounded realization rank for the value on the halting family of games. Within the NPA frame the realization rank is the finite-convergence question of the hierarchy onto the closed quantum set, a renaming. Informal, not independently audited.
<!-- realization-rank-of-nonlocal-games:end -->


<!-- fidelity-of-the-bridges-for-williams-problem:start -->
**[FidelityOfTheBridgesForWilliamsProblem](FidelityOfTheBridgesForWilliamsProblem/)**: the bridges for Williams' problem, ranked by the homotopy truncation level of solution spaces they preserve (informal, not independently audited). *Pointwise*, fidelity collapses: the path spaces in Wagoner's {0,1} and ℤ complexes are empty or countably infinite discrete, so every tier reduces to inhabitedness. *Induced* fidelity is Wagoner connectivity shifted by one. Conjugacy ↔ SSE({0,1}) has fidelity ∞. SSE({0,1}) → SSE(ℤ₊) has fidelity exactly −1 (kernel Simp). SSE(ℤ₊) → SSE(ℤ) is below −1 (Kim–Roush). SSE(ℤ) → SE(ℤ) has fidelity ∞. SSE(R) → SE(R) has fidelity −1 iff NK₁(R) = 0. The complete obstruction is abelian, at tier 1 of the pair: H₁(SSE(ℤ), SSE(ℤ₊)) modulo absolute cycles. The Kim–Roush invariant is the integral of an exact relative cocycle. Finite-coefficient cocycles detect only finite refinements. Decidability amounts to a computable separating cocycle. Williams' problem stays OPEN.
<!-- fidelity-of-the-bridges-for-williams-problem:end -->


<!-- skolem-problem-tier-collapse-and-profinite-blindness:start -->
**[SkolemProblemTierCollapseAndProfiniteBlindness](SkolemProblemTierCollapseAndProfiniteBlindness/)**: the Skolem problem in the fidelity hierarchy. Zero sets are discrete, so deciding, counting and locating zeros are Turing-equivalent (tier collapse). The Skolem–Mahler–Lech p-adic bridge is a lax tier-0 map whose count is an upper bound. Order-2 families converging in every odd ℚ_p, with identical structured zero schemes, show that no algorithm reading p-adic zero data at finitely many primes decides Skolem; the torus geometry is translation-blind too. The missing datum is a height/archimedean localisation. Informal, not independently audited.
<!-- skolem-problem-tier-collapse-and-profinite-blindness:end -->


<!-- hurwitz-spaces-and-the-fidelity-of-the-inverse-galois-bridge:start -->
- [HurwitzSpacesAndTheFidelityOfTheInverseGaloisBridge](HurwitzSpacesAndTheFidelityOfTheInverseGaloisBridge/) — The regular inverse Galois problem in the fidelity hierarchy (informal, not independently audited; no new realisations). The stacky Hurwitz bridge is an equivalence of solution groupoids; for trivial centre the coarse bridge is parsimonious. For ℤ/2 with two branch points the coarse bridge is fidelity −1 but not 0, a natural strictness example. Twist test: Hurwitz spaces over P¹ and over the conic x²+y²+z²=0 have the same Galois-module cohomology, Galois set of components and Frobenius traces. Yet S₃ with 3 branch points and ℤ/2 with 2 branch points are realised over P¹ and not over the conic. So no criterion built from geometric Hurwitz data, including any consequence of homological stability, decides fixed-(G, n) realisability over ℚ. Stability transfers point counts over finite fields (Lefschetz), never rational points.
<!-- hurwitz-spaces-and-the-fidelity-of-the-inverse-galois-bridge:end -->


<!-- ghost-frames-foundations:start -->
**GhostFramesFoundations** — The citable, corrected definition of the ghost hierarchy, where ghosts are normalised positive functionals on an observer's filtered observables with a sound cone. Duality: with an order unit there is no ghost iff −1 lies in the cone itself, and in general iff −1 lies in its closure in the finest locally convex topology. Under the order unit hypothesis the ghost sets are weak-* compact and "ghosts at every level" gives a phantom. Counterexamples show both fail without it, and show the draft's T2 is false without an order unit. Realization rank uses the weak-* closed hull, which equals the barycentres of Radon measures on the compactification of the witnesses; an example shows the measure version on the witnesses themselves differs. Ghost morphisms are exactly the positive unital maps of Kadison duality. Universality: every decreasing chain of sound over-approximations is a frame, and the omniscient frame gives rank 0 to everything. So ranks mean something only relative to a calculus, and then the obstruction rank is the rank of that proof system. Informal, not independently audited.
<!-- ghost-frames-foundations:end -->


<!-- realization-rank-is-obstruction-rank-of-cuts:start -->
**RealizationRankIsObstructionRankOfCuts** — In the ghost hierarchy the realization rank r, claimed as the new half with no proof-complexity counterpart, reduces to the obstruction rank. r is the supremum of the obstruction ranks of the half-space cuts of an instance, and r = ρ when there are no witnesses. Under an order unit, r ≤ α iff every valid base inequality, weakened by any ε, is derivable at level α. The ε cannot be dropped (Gouveia–Parrilo–Thomas Example 1.6). On cut-closed classes, exactness is the same as a uniform bound on r. Choquet form: r ≤ α iff every extreme projected ghost is a limit of witness states. A c.e. barrier for realization is also given. In the polynomial case r is the theta-rank (for real radical ideals) and in the cutting-plane case the Chvátal rank. Informal, not independently audited.
<!-- realization-rank-is-obstruction-rank-of-cuts:end -->


<!-- novelty-audit-of-the-ghost-hierarchy:start -->
**NoveltyAuditOfTheGhostHierarchy** — An adversarial novelty audit of the ghost hierarchy (ranking problems by ghosts: positive normalised functionals on an observer's filtered observables). It gives an exact dictionary to fifteen neighbours, among them SoS and pseudo-distributions, Sherali–Adams, Lovász–Schrijver and Chvátal, extension complexity, Abramsky–Brandenburger contextuality, game comonads and cohomological k-consistency, minions, descent obstructions, types and Keisler measures, complexity barriers, flag algebras, structure versus randomness, the h-principle and Young measures, operator systems and noncommutative Choquet theory, and de Finetti–Walley coherence. Verdict: the obstruction rank, the realization rank and ghost morphisms are renamings, and the cross-field definition is a unification that already exists in several general forms. Nothing new has been found yet. The only route to genuine novelty is a cross-field ghost transfer with bounded level shift. Also proved: the contextuality frame recovers no-signalling versus non-contextual models; in the logical frame the closed-hull realization rank is always 0 and cannot see omitting types; and a cousin-class lemma explains every genuine barrier in the draft. The draft's calibration table is audited row by row and its metaphor rows are flagged. Informal, not independently audited.
<!-- novelty-audit-of-the-ghost-hierarchy:end -->


<!-- fidelity-hierarchy-of-reductions-foundations:start -->
**FidelityHierarchyOfReductionsFoundations** — Rigorous foundations for ranking reductions by how much of the solution space they preserve (fidelity n = equivalence of n-truncations, pointwise/effective/natural, with a structure axis for group and Galois actions). Proves one-way transfer and its correct converse (recoded fidelity), a conservation theorem (universal targets satisfy no tier-n constraint), and natural strict separations at every level (SAT→3COL is fidelity −1 and no fidelity-0 reduction exists; colourings up to renaming; real quadrics; Joyal species; genuine vs Borel structure). Definitions are honestly a renaming of fibrewise HoTT truncation; the theorems are elementary. Informal, not independently audited.
<!-- fidelity-hierarchy-of-reductions-foundations:end -->


<!-- fidelity-reducibility-arithmetical-complexity-and-blindness:start -->
**FidelityReducibilityArithmeticalComplexityAndBlindness** — Computability of reductions that preserve n-truncated solution spaces: n-equivalence of finite simplicial sets is Σ⁰₁ (undecidable for n ≥ 1); for finite-type problems fidelity-n reducibility is exactly inclusion of n-spectra, pointwise = effective, Π⁰₂-complete, with degree lattice L(E_n) (level 0 ≅ c.e. sets, level 1 not); for c.e. presentations pointwise fidelity ∞ does not give effective fidelity 0; MRDP is fidelity −1 and the single-fold conjecture is exactly the fidelity-0 upgrade; a general certification–discrimination blindness theorem containing the Andrews–Curtis tier-blindness. Informal, not independently audited.
<!-- fidelity-reducibility-arithmetical-complexity-and-blindness:end -->


<!-- fidelity-hierarchy-of-reductions-index:start -->
**FidelityHierarchyOfReductionsIndex** — Index of a study ranking reductions by how much of the solution space they preserve (fidelity n = n-truncation, with a structure axis). Foundations (definitions are a renaming of fibrewise truncation; finite-type collapse to spectrum inclusion; conservation, blindness, natural separations) plus four test cases: Williams' problem, Andrews–Curtis, inverse Galois via Hurwitz spaces, Skolem and hyperfiniteness. Verdict: a useful classifier and no-go generator, not a solver; no open problem solved. Informal, not independently audited.
<!-- fidelity-hierarchy-of-reductions-index:end -->


<!-- ghost-transport-equals-provable-soundness:start -->
**GhostTransportEqualsProvableSoundness** — Which maps carry ghosts (normalised functionals non-negative on a sound cone) from one problem to another? Exactly those whose pullback sends every target cone element into the Archimedean closure of the source cone (Theorem A, proved by order-unit separation, no topology). So a reduction is a ghost morphism with level shift h iff its correctness on target axioms is provable at level h in the source calculus; the witness clause of the morphism definition is idle on unsolvable instances. Negative side: the shift is bounded below by the degree of the candidate map (every output bit a junta on at most h(1)2^{h(1)-1} inputs), the identity between a 3-XOR system and its Gauss–Jordan form needs shift Ω(n), computability of a reduction constrains nothing, and truth-table reductions transport rank by min (conjunctive) or max (disjunctive). Corrects T4 and D5 of the ghost hierarchy. Informal, not independently audited.
<!-- ghost-transport-equals-provable-soundness:end -->


<!-- local-reductions-are-ghost-morphisms:start -->
**LocalReductionsAreGhostMorphisms** — A transport theorem for the ghost hierarchy: every (k, m)-local map between finite-domain constraint systems (each output depends on at most k inputs, each target constraint follows from source constraints on at most m variables) is a ghost morphism Sherali–Adams→Sherali–Adams with level shift kd + m and sum-of-squares→sum-of-squares with shift ke + ⌈m/2⌉. Conversely, in the Boolean case a shift t at level 1 forces every output to be a junta on at most t2^{t−1} inputs. Gadget reductions, pp-interpretations, homomorphic equivalence, abelianization (commutative to operator frames) and morphisms of varieties (descent frames, shift id at the adelic, algebraic Brauer, Brauer and étale-Brauer levels) all qualify. Honest verdict: for CSPs this is Tulsiani and Atserias–Ochremiak in new language, and for descent it is functoriality of obstruction sets. The one new consequence, an Ω(n) non-commutative sum-of-squares rank for the operator version of random 3-XOR, is elementary. Informal, not independently audited.
<!-- local-reductions-are-ghost-morphisms:end -->


<!-- realization-rank-is-not-functorial:start -->
**RealizationRankIsNotFunctorial** — In the ghost hierarchy the obstruction rank moves along ghost morphisms, but the realization rank r (the "new half") does not. It moves along retractions: r(I′) ≤ max(h_g(r(I)), γ) when f: I → I′ and g: I′ → I compose to a provable identity on base observables. Along a single morphism it can jump: the sum map from the cube {0,1}^n to {0,…,n} is a ghost morphism with level shift id, yet r(cube) = 1 and r({0,…,n}) = ⌊n/2⌋ + 1 exactly, both in the truncated polynomial frame and in the theta-body frame. The exact value rests on a lemma that the interpolant of 1/t on {1,…,N}, N odd, is positive on all of ℝ. It refines the earlier bound r ≤ n. Consequence: a reformulation of an existence problem says nothing about realization unless it comes with a way back. Informal, not independently audited.
<!-- realization-rank-is-not-functorial:end -->


<!-- euler-truncated-davenport-heilbronn-phantoms:start -->
**EulerTruncatedDavenportHeilbronnPhantoms** — For every y there is a prime conductor q and an entire Dirichlet series with the functional equation of an even primitive Dirichlet L-function of conductor q, exact degree-one Euler factors at every prime up to y, and infinitely many zeros with real part greater than 1 (a quartic Davenport–Heilbronn combination, possible because every prime up to y is a quadratic residue mod q). Conversely, any combination of at least two Dirichlet L-functions to a prime modulus that has exact Euler factors up to y needs y below the least prime where two of its characters differ, hence y ≪ q^{1/(4√e)+ε} by Burgess. In ghost-hierarchy terms, degree-one RH is phantom-locked along the Euler-level filtration exactly in the window of the least non-residue problem. Informal, not independently audited.
<!-- euler-truncated-davenport-heilbronn-phantoms:end -->


<!-- no-frame-independent-ghost-rank:start -->
**NoFrameIndependentGhostRank** — Tests the three proposed ways to make ghost ranks frame-independent. Effectivity excludes nothing on finite instances (the trivial frame is computable); polynomial certification of the cone turns the least rank into Cook–Reckhow proof complexity, realised by a frame that observes nothing; and closure under polynomial-time ghost morphisms collapses every polynomial-time problem to one constant rank, so 3-XOR and 2-SAT become indistinguishable. Only closure under degree-c maps keeps a frame-independent number. For it, pseudo-expectations push forward from degree cd+k to d, so rank ≥ (SoS rank − k)/c. Random 3-XOR then needs reductions of degree Ω(n), and Gaussian elimination is exactly a degree-n pullback refuting at level 4. Open question 4 is answered negatively for the proposed restrictions. Informal, not independently audited.
<!-- no-frame-independent-ghost-rank:end -->


<!-- phantom-catalogue-for-deadlocked-problems:start -->
**PhantomCatalogueForDeadlockedProblems** — Tests the claim that deadlocked problems are "phantom-locked" on the seven face-value Σ¹₁ survivors of the census and on RH, twin primes, Collatz and the invariant subspace problem. Soundness is repaired to range over a cousin class fixed in advance. Three lemmas follow: a cousin satisfying the constraints is a phantom; in the strongest frame of a method every phantom is an averaged cousin counterexample (bipolar duality); and finite-resolution frames always have degeneration phantoms. Rows proved here: rational Collatz cycles c_v/(2^k−3^m) as phantoms for every 2-adic-archimedean method; thin stadium curves whose ultralimit, a doubly traced segment, is a square-peg phantom; Selberg's parity weights as a sieve cousin. Tao's averaged Navier–Stokes and Elgindi's C^{1,α} Euler blow-up are cited from opened theorems. The new RH row is in a companion package. Kakeya (n ≥ 4) and Furstenberg remain open-rank. Informal, not independently audited.
<!-- phantom-catalogue-for-deadlocked-problems:end -->


<!-- subrings-of-qand-the-enumeration-degrees:start -->
**SubringsOfQAndTheEnumerationDegrees** — Ordered by existential definability, the subrings ℤ[S⁻¹] of ℚ form an exact copy of all the enumeration degrees: R_V is existentially definable over R_W iff the inverted primes satisfy V ≤_e W. Three notions are intrinsic to a single ring. Totality: the ring defines its complementary ring. Cototality: the inverted primes can be listed from the unsolvable equations. Relative decidability of Hilbert's tenth problem: this holds exactly when the set of primes is Turing-maximal in its enumeration degree, which answers an open question of the earlier package, and every class contains such rings. Compositum and intersection do not respect definability, so the dictionary carries information in one direction only. Em's 2026 theorems on skips become statements about H10 over subrings. The Eisenträger–Miller–Park–Shlapentokh questions (a computable coinfinite S with HTP(R_S) ≡_T HTP(ℚ), and low S in their Theorem 4.1) both have positive answers once ℤ is Diophantine in ℚ. Verdict: the fit is real, but it is a dictionary. Informal, not independently audited.
<!-- subrings-of-qand-the-enumeration-degrees:end -->


<!-- unit-equations-and-the-skolem-problem:start -->
**UnitEquationsAndTheSkolemProblem** — Is the barrier for rank-two matrix completion over S-integers "the same as Skolem at order 5"? No. Over ℤ[1/p] and real quadratic rings the unit-equation fragment is decidable, so the barrier there is something else: order constraints of Artin type together with product gates. At unit rank ≥ 2 the fragment contains three-unknown S-unit equations. A structure theorem, proved from Evertse–Schlickewei–Schmidt, says that every set definable by exponential unit equations is a finite union of cosets of column-uniform subgroups. So the common-exponent graph {(λ^n, μ^n)} of two independent units is never definable, and Skolem instances cannot be encoded in the natural way. In fields with a real place, every recurrence built from units has a dominant root. So over ℤ[1/6], for example, Skolem restricted to unit roots is decidable while three-unknown unit equations remain open. Inside the unit fragment the effective threshold is exactly four terms at rank ≥ 2; for Skolem it is five roots at rank one. These are different corners of the effective Laurent problem, joined only by the common hypothesis of an effective subspace theorem. Verdict: the fit fails, and the exact boundary is recorded. Informal, not independently audited.
<!-- unit-equations-and-the-skolem-problem:end -->


<!-- smooth-rational-curve-configurations-on-k3-surfaces:start -->
**SmoothRationalCurveConfigurationsOnK3Surfaces**: does a K3 surface with Néron–Severi lattice L contain smooth rational curves with a prescribed partial intersection table? This tests whether the rank law (arbitrary NS classes universal at Picard number ≥ 3) survives the restriction to curves, alongside Sterk's finite fundamental domain. It does not survive at Picard number 3. The problem is c.e. uniformly in L. Aut(X) has finitely many orbits on pairs of curves with any given intersection number. Forest patterns are decidable for every L. At ρ = 3 every pattern is decidable, because the automorphism group is virtually free and the constraints are double cosets of wall stabilisers (Diekert–Elder). For ρ ≥ 4 the problem reduces to equations with double-coset constraints in a discrete subgroup of O(1, ρ − 1); this is open and conjectured decidable. Informal, not independently audited.
<!-- smooth-rational-curve-configurations-on-k3-surfaces:end -->


<!-- mean-payoff-games-and-the-operation-laws:start -->
**MeanPayoffGamesAndTheOperationLaws**: mean-payoff games (in NP ∩ coNP, not known to be in P) used as a falsifier for three operation laws. No law is falsified, and each one excludes MPG through a precise hypothesis. Clifford law: with arbitrary automorphism operators, linear systems over a finitely generated commutative Clifford monoid stay in P, because the semilattice of idempotents is finite. The first infinite shadow, (ℤ ∪ {−∞}, max) with translations, is exactly two-sided max-plus systems and is MPG-complete (Akian–Gaubert–Guterman). Interface degree law: its P clause is polynomial-only. (ℤ; +, max) is NP-complete and (ℤ; max, +c) is MPG-complete. Consequences: no finitely generated commutative monoid that is Clifford or has a weight-one element has LIN(M) ≡ MPG unless MPG ∈ P or NP = coNP. Max-atom boxes stay in NP ∩ coNP, so unbounded hidden rank does not force box hardness. Informal, not independently audited.
<!-- mean-payoff-games-and-the-operation-laws:end -->


<!-- steinitz-closing-equation-and-grunbaums-conjecture:start -->
**SteinitzClosingEquationAndGrunbaumsConjecture**: Can the point-degree-3 universality (DesarguesForcingAndTheConcurrenceWallAtThree) be balanced to (n₃) configurations? No. At bidegree (3, 3) there is one equation per (n₃) component, Steinitz' last incidence, and it is a quadratic in the last free choice. So the realisation space is a double cover of a rational variety. Dichotomy: universality of (n₃) realisability over ℚ would refute Grünbaum's rationality conjecture, and Grünbaum's conjecture would make the problem decidable over ℚ. Rationality holds for every bidegree-(≤ 3, ≤ 3) structure without (n₃) components and fails at (4, 3) (Elkies). The open case is exactly (n₃). Informal, not independently audited.
<!-- steinitz-closing-equation-and-grunbaums-conjecture:end -->


<!-- partial-planes-in-finite-desarguesian-planes:start -->
**PartialPlanesInFiniteDesarguesianPlanes**: Erdős' question asks whether every finite partial plane embeds in a finite projective plane. Here it is restated as Sat_∃(finite planes) = Sat_∃(all planes). The free-plane version "Th_∃(finite) = Th_∃(free)" is false: it covers only open partial planes. A partial plane embeds in some finite Desarguesian plane iff it embeds over some field iff 1 is not in its incidence ideal over ℤ. This settles the question for the Pappian class and makes it decidable, and the problem is equivalent to the ℤ-Nullstellensatz problem (one direction modulo an unaudited input). Every configuration realisable over a skew field of degree m embeds in a finite translation net of dimension m, so the question for that class reduces to partial-spread completion. Moorhouse's André no-go extends to generalized André planes of bounded dimension. Informal, not independently audited.
<!-- partial-planes-in-finite-desarguesian-planes:end -->


<!-- subgroup-membership-in-sl3-zand-the-zariski-dense-core:start -->
**SubgroupMembershipInSL3ZAndTheZariskiDenseCore**: Does the fixed universal system of equations over SL₃(ℤ) say anything about the open membership problem in SL₃(ℤ)? No. All its unknowns live in U₃(ℤ) ≅ H₃(ℤ), where equations are universal but subgroup, submonoid and rational-subset membership are all decidable. More generally, every finitely generated subgroup of SL₃(ℤ) that is virtually solvable, reducible over ℚ, or preserves a ternary quadratic form has decidable membership, and the case is recognised by linear algebra. So membership in SL₃(ℤ) is decidable iff it is decidable on Zariski-dense subgroups, and the open core is the thin subgroups. Also proved: the centraliser of any non-virtually-solvable subgroup of SL₃(ℤ) has exponent 2, so SL₃(ℤ) contains no F₂ × ℤ. Informal; partly modulo cited algorithms (Kopytov; Delgado; Fuchsian fundamental domains).
<!-- subgroup-membership-in-sl3-zand-the-zariski-dense-core:end -->


<!-- bounded-lag-strong-shift-equivalence:start -->
**BoundedLagStrongShiftEquivalence**: Strong shift equivalence over ℤ₊ with lag at most ℓ is decidable for every ℓ, with no irreducibility assumption. Two facts give this. Essential cores commute with elementary steps, so chains can be taken through essential matrices with the same lag. And an elementary step C = RS, D = SR between essential matrices has size(D) ≤ σ(C) and σ(D) ≤ σ(C)², where σ is the entry sum. So Williams' problem is exactly the question whether the minimal lag is computably bounded on shift-equivalence classes. Over ℤ, for nonsingular matrices, an elementary step is a choice among the finitely many lattices between Aℤⁿ and ℤⁿ followed by an integral conjugacy test, and every chain descends to nonsingular quotients of the same lag. So every fixed-lag problem is decidable there, and the rank-law universality does not appear. Informal; elementary.
<!-- bounded-lag-strong-shift-equivalence:end -->


<!-- free-state-ranks-of-the-boson-sampling-input:start -->
**FreeStateRanksOfTheBosonSamplingInput**: Four ranks of the boson sampling input |1,…,1⟩, each counting how many free states are needed to write it.
- Product states of distinguishable particles: border rank b_n of the row-permanent tensor, equal to the size of row-set-multilinear depth-three formulas for per_n.
- States with all photons in one mode: 2^{n−1}, even approximately (Han).
- Coherent states: 2^n (Reardon-Smith; independent Hankel proof given).
- Gaussian states: at most 2^{⌈n/2⌉} (new, via two-mode squeezing), at least about 1.1^n (Wei et al.).

Because passive optics conserves photon number, simulations only need the n-photon sector, so the coherent cost 2^n halves to 2^{n−1}, and Glynn's formula is optimal there. b₆ = 32 makes Glynn border-optimal at n = 6 even in the product model. In general, b_n = 2^{n−1} is exactly a border Comon question for this one symmetric tensor. Verdict: the dictionary is precise, but the coherent and one-mode ranks were settled in 2026 by others, and the product-model value for n ≥ 7 stays open. Informal.
<!-- free-state-ranks-of-the-boson-sampling-input:end -->


<!-- hidden-fits-index:start -->
**HiddenFitsIndex**: index of a run testing ten hidden fits between recent results of this repository and stuck classical problems (Steinitz/Grünbaum, Erdős' partial planes, enumeration degrees, Skolem, boson sampling, SL₃(ℤ) membership, Williams' problem, the K3 cone conjecture, tameness, mean-payoff games). Verdicts: one real dictionary (F3), five partial (F1, F2, F5, F7, F10), four failures with informative boundaries (F4, F6, F8, F9). The positive output is decidability and reduction theorems: the Pappian class of partial planes, the Zariski-dense core of SL₃(ℤ) membership, bounded-lag SSE over ℤ₊, and K3 curve configurations at Picard number 3. Informal, not independently audited.
<!-- hidden-fits-index:end -->


<!-- rational-extension-complexity-is-undecidable:start -->
- [RationalExtensionComplexityIsUndecidable](RationalExtensionComplexityIsUndecidable/) — deciding xc_Q(P) ≤ r for rational polytopes is Σ⁰₁-complete while xc_R is computable, so the Oelze–Vandaele–Weltge gap is not computable; rational nonnegative rank ≤ k is decidable for k ≤ 3 and undecidable for a fixed k₀ on matrices of fixed size
<!-- rational-extension-complexity-is-undecidable:end -->


<!-- rational-psd-rank-is-undecidable:start -->
- [RationalPsdRankIsUndecidable](RationalPsdRankIsUndecidable/) — deciding psd rank ≤ r with rational positive semidefinite factors is Σ⁰₁-complete, while real psd rank is computable; Shitov's ∃R reduction is shown to be defined over Q
<!-- rational-psd-rank-is-undecidable:end -->


<!-- faithful-graph-to-group-reductions-are-exponential:start -->
- [FaithfulGraphToGroupReductionsAreExponential](FaithfulGraphToGroupReductionsAreExponential/) — Unconditional barrier for GI ≤ GpI-Table: if A_n acts faithfully on a group G then |G| ≥ 2^{(1−o(1))√(n log n)}, and |G| ≥ 2^{⌊n/4⌋} using the classification. Hence every automorphism-faithful (e.g. faithful functorial, Baer–Lovász–Tutte-shaped) reduction from GI to Cayley-table group isomorphism is exponential, while under the claimed Qiao–Zhang poly(N) GpI algorithm any polynomial reduction would already give GI ∈ P. Informal, not independently audited.
<!-- faithful-graph-to-group-reductions-are-exponential:end -->


<!-- qiao-zhang-transporter-consequences:start -->
- [QiaoZhangTransporterConsequences](QiaoZhangTransporterConsequences/) — What the claimed Qiao–Zhang theorems (manuscript Nov 2026: Cayley-table group isomorphism in poly(N); 3-tensor transporter within any generator-given subgroup in q^{O(n)}) imply for graph, group and tensor isomorphism: GI ≤_p GpI-Table ⟺ GI ∈ P; |Aut T|, orbit sizes and transporter counts in deterministic q^{O(n)} (Schreier–Sims on q^{O(n)} points); TI_SL, TI_O, TI_Sp and monomial TI in q^{O(n)}; inherited algorithms for bilinear-system instance equivalence; a list of earlier results that are untouched. Conditional on the unrefereed manuscript. Informal, not independently audited.
<!-- qiao-zhang-transporter-consequences:end -->


<!-- pinned-system-equivalence-is-tensor-isomorphism:start -->
- **[Pinned system equivalence is tensor isomorphism](PinnedSystemEquivalenceIsTensorIsomorphism/README.md)** — Informal proofs that linear equivalence of bilinear systems with right-hand sides is 3-TI-complete over every field with the number of right-hand-side columns in the input, closing the open case of BilinearSystemInstanceEquivalence with a polynomial rank-window gadget. The same holds for quadratic systems with constants, using odd block sizes to absorb the scalar. For alternating systems (class-2 groups with marked commutator elements) it holds up to a common scalar; the exact alternating version is left open.
<!-- pinned-system-equivalence-is-tensor-isomorphism:end -->


<!-- tensor-restriction-decidability-ladder:start -->
[TensorRestrictionDecidabilityLadder](TensorRestrictionDecidabilityLadder/README.md): where decidability is lost between tensor isomorphism and tensor restriction over Q and Z. Requiring all three basis changes to be invertible gives tensor isomorphism. That is decidable over Q (Sarkisyan) and over Z (Grunewald–Segal), which is prior art. Freeing one mode already gives a Σ⁰₁-complete problem over Z unconditionally, and over Q via Bhargava–Burungale. The problem is matrix-space containment up to two-sided equivalence, undecidable even for a single-slice source diag(I_ρ,0) in a fixed format. The same step is NP-complete over every F_q, where isomorphism is not NP-hard unless PH collapses. Freeing all three modes is Shitov's rank theorem. The pattern with one invertible mode reduces from "is a matrix space spanned by its rank-one members", which is left open. Zariski closures are decidable. Informal, not independently audited; the matrix-rank core is close to Buss–Frandsen–Shallit.
<!-- tensor-restriction-decidability-ladder:end -->


<!-- rational-nilpotent-epimorphism-undecidable:start -->
[RationalNilpotentEpimorphismUndecidable](RationalNilpotentEpimorphismUndecidable/README.md): the rational counterpart of Remeslennikov's theorem. Deciding whether one finite-dimensional class-two nilpotent Lie algebra over Q maps onto another is Σ⁰₁-complete, even onto one fixed target Heisenberg ⊕ abelian. The same holds for Malcev Q-groups. For f.g. torsion-free class-two nilpotent groups, "a finite-index subgroup maps onto a finite-index subgroup" is undecidable. Isomorphism and commensurability are decidable (Sarkisyan, Malcev). The proof is an epimorphism criterion: pulling back the target's alternating form space into the source's. Rank doubling then reduces from matrix-space rank problems, and Bhargava–Burungale supplies the undecidability. Over F_q the same reduction gives NP-completeness of class-two epimorphism from structure constants. The embedding problem is reduced to an open restriction pattern. Informal, not independently audited.
<!-- rational-nilpotent-epimorphism-undecidable:end -->


<!-- mazur-finiteness-is-sigma-three-complete:start -->
- [MazurFinitenessIsSigmaThreeComplete](MazurFinitenessIsSigmaThreeComplete/) — Whether the closure of X(Q) in X(R) has finitely many components (Mazur's Conjecture 3) is a Σ⁰₃-complete property of projective varieties over Q; "at most 2j components" is Π⁰₂-complete.
<!-- mazur-finiteness-is-sigma-three-complete:end -->


<!-- free-generation-of-braids-and-the-four-strand-wall:start -->
**FreeGenerationOfBraidsAndTheFourStrandWall**: Neumann's free generation question (Kourovka 19.60) for braids, by crossing Yang–Zhang (arXiv:2612.10525) with Kazachkov's pentagon membership theorem (arXiv:2611.37215). Deciding whether finitely many braids freely generate a free group is decidable in B_n for n ≤ 3 and co-c.e.-complete for n ≥ 4. Already for two braids it is co-c.e.-complete in B_N for large N. Subgroup membership in B_4 is undecidable, a case Gray–Nyberg-Brodda list as open. The same holds for Mod(S) with 3g−3+p ≥ 2, for Aut(F_n), and for tuples in SL_10(ℤ). Informal, not independently audited.
<!-- free-generation-of-braids-and-the-four-strand-wall:end -->


<!-- fixed-degree-dimension-free-inequalities:start -->
**[FixedDegreeDimensionFreeInequalities](FixedDegreeDimensionFreeInequalities/)** — Debus–Schabert (arXiv:2611.16690) proved that nonnegativity of symmetric functions in all dimensions is undecidable, with degree growing along the instances. Freezing the degree in their encoding and feeding it Sun's universal pair (4,47) (arXiv:2609.01594) shows that one fixed cone is already Π⁰₁-complete: dimension-free inequalities of degree 1576 on Hermitian matrices, and degree 788 on psd matrices and on separable states (moments of the partial transpose). The dimension in which a violation first appears is not computably bounded. Degrees ≤ 3 are decidable, and degree D reduces to lattice points of open semialgebraic sets in ℝ^{⌊D/2⌋}. Informal, not independently audited.
<!-- fixed-degree-dimension-free-inequalities:end -->


<!-- vector-field-problem-undecidable:start -->
**[VectorFieldProblemUndecidable](VectorFieldProblemUndecidable/)** — For closed simply connected smooth manifolds of even dimension m ≥ 6, the question "does M admit k linearly independent vector fields?" is computably enumerable complete for every even k with m/2 < k ≤ m−2, already among manifolds homotopy equivalent to one fixed manifold. It is decidable for even k ≤ m/2, for odd k, and for k ≥ m−1. Smallest hard case: four fields on a 6-manifold. The proof combines the even-dimensional criterion span ≥ k ⟺ χ = 0 and stable geometric dimension ≤ m−k with the project's sharp immersion cutoff, applied to the tangent rather than the normal bundle. Prompted by the new vector-field papers arXiv:2611.35285 and arXiv:2611.36682. Informal, not independently audited.
<!-- vector-field-problem-undecidable:end -->


<!-- diagonal-padding-dichotomy-for-hilberts-tenth-problem:start -->
- [DiagonalPaddingDichotomyForHilbertsTenthProblem](DiagonalPaddingDichotomyForHilbertsTenthProblem/) — Adding a diagonal block D = Σ a_i x_i^k in s ≥ 2k+1 fresh variables to an arbitrary Diophantine equation gives a decidable class iff D is universal over every completion of ℚ, and a Σ⁰₁-complete class otherwise (decidable side via Hypothesis K*, Hexagon 2612.01182; unconditional for k = 2 and s ≥ min(2^k, k(k+1))+1).
<!-- diagonal-padding-dichotomy-for-hilberts-tenth-problem:end -->


<!-- diagonal-systems-in-general-position-are-decidable:start -->
- [DiagonalSystemsInGeneralPositionAreDecidable](DiagonalSystemsInGeneralPositionAreDecidable/) — A system of R diagonal degree-k equations whose columns contain 2k+1 disjoint nonsingular R-blocks satisfies a strict Hasse principle with an explicit finite prime set, so strict integral solvability is decidable (via Hypothesis K*, Hexagon 2612.01182; unconditional for k = 2).
<!-- diagonal-systems-in-general-position-are-decidable:end -->


<!-- hilbert-tenth-over-perfect-closures-and-genus-zero-towers:start -->
- [Hilbert's tenth problem over perfect closures and genus-zero towers](HilbertTenthOverPerfectClosuresAndGenusZeroTowers/README.md). From Fehm's uniform existential definition of 𝔽_q[u] in 𝔽_q(t) (arXiv 2612.11560, Theorem 1.1): in every field of characteristic p all of whose finitely generated subfields have genus 0 (perfect closures, radical and Artin–Schreier towers, maximal genus-zero extensions), L[u] is defined by the same formula, so the existential theory with a parameter is undecidable. This settles H10 over 𝔽_q(t)^perf in every characteristic, with and without the parameter t, and over 𝔽̄_p(t)^perf with t; the algebraic closure stays decidable. Informal, modulo Fehm's Theorem 1.1.
<!-- hilbert-tenth-over-perfect-closures-and-genus-zero-towers:end -->


<!-- word-equations-with-length-constraints-realize-every-enumerable-set:start -->
- [Word equations with length constraints realise every enumerable set](WordEquationsWithLengthConstraintsRealizeEveryEnumerableSet/README.md). Reading Gambhir's undecidability proof (arXiv 2612.13897) as a definability theorem: a set of tuples of naturals is c.e. iff it is the length projection of the solutions of one binary word equation with length equalities, and one fixed equation with a single varying length constant is Σ⁰₁-complete. Transfers: free groups with positivity constraints and one exponent-sum read-out, and every non-commutative trace monoid with one letter-count read-out, are undecidable; a criterion reduces the open rank-one group cell to existentially defining a free submonoid. Informal, modulo 2612.13897.
<!-- word-equations-with-length-constraints-realize-every-enumerable-set:end -->


<!-- isomorphism-reflecting-maps-to-cayley-groups:start -->
- [Isomorphism-reflecting maps from graphs to Cayley-table groups](IsomorphismReflectingMapsToCayleyGroups/README.md) - Counting barrier for graph isomorphism versus group isomorphism. Any map sending graphs to groups that reflects isomorphism, computable or not, must output groups of order 2^{Ω((log t)^{1/3})}, where t is the number of isomorphism types, and this is sharp. So no polynomial-time kernel reduction to Cayley-table group isomorphism exists from graph isomorphism, from tournaments, or even from disjoint unions of cycles. Unconditional for solvable targets, and for all groups modulo Pyber's enumeration theorem. Also: kernel routes through 3-tensors cost 2^{Ω(n^{2/3})}. Informal proofs.
<!-- isomorphism-reflecting-maps-to-cayley-groups:end -->


<!-- relabelling-isomorphism-of-diophantine-instances:start -->
- [Isomorphism of Diophantine and bilinear instances under relabelling](RelabellingIsomorphismOfDiophantineInstances/README.md) - Classifies when two Diophantine systems, bilinear (Manin 7.2) systems or point–line schemes are the same up to renaming. Relabelling of variables and equations, with signed or monomial changes over ℤ and F_q, is GI-complete. Linear changes of unknowns with equations only reordered or rescaled sit between code equivalence and tensor isomorphism, and their lexicographic canonical forms are NP-complete. Isomorphism of schemes at the degree-3 concurrence wall is in polynomial time, although their realisability is universal. Informal proofs.
<!-- relabelling-isomorphism-of-diophantine-instances:end -->


<!-- graph-and-tensor-isomorphism-bridges-index:start -->
- [GraphAndTensorIsomorphismBridgesIndex](GraphAndTensorIsomorphismBridgesIndex/) — Index of seven packages bridging the bilinear Diophantine programme to graph and tensor isomorphism: two unconditional barriers against GI ≤ Cayley-table group isomorphism (kernel maps need order 2^{Ω(n^{2/3})}, automorphism-faithful maps 2^{Ω(n)}), the one-mode decidability line for tensor restriction and class-2 epimorphism over Q and Z, pinned bilinear-system equivalence ≡ 3-TI, relabelling isomorphism of Diophantine instances, and the consequences of the claimed Qiao–Zhang polynomial-time group isomorphism algorithm. Includes a prior-art audit and an audit of Hexagon 2612.00981. Informal, not independently audited.
<!-- graph-and-tensor-isomorphism-bridges-index:end -->


<!-- hasse-failures-of-fixed-shape-forms:start -->
**HasseFailuresOfFixedShapeForms** (informal, not independently audited). Crosses Browning–Zanoli (arXiv:2611.33932, completing the Poonen–Voloch conjecture in the Fano range) with the fixed quartic of Bhargava–Burungale (arXiv:2612.08971, Corollary cor:main(2)). For every even degree d ≥ 14 and every number of variables N ≥ 4n+1 (n the witness count of that quartic), Hasse principle failures among integral forms of shape (d, N) are Π⁰₁-hard, hence not recursively enumerable and not decidable among everywhere locally soluble forms, while in the Fano range they have density zero; solvability is Σ⁰₁-complete and no computable least-height bound holds. The ELS forms are produced by a 2-adic gadget x²+y²+z²−7w²−2z₀² and a Selmer-cubic factor.
<!-- hasse-failures-of-fixed-shape-forms:end -->


<!-- arxiv-crossover-index:start -->
**ArxivCrossoverIndex** — index of six theorems from crossing a month of new arXiv papers (Nov–Dec 2026) with the Manin/Ganz decidability results: the vector field problem is undecidable above half the dimension, H10 over perfect closures of 𝔽_q(t), braid free generation decidable on three strands and undecidable on four, DPRM for word equations with length constraints, dimension-free symmetric inequalities undecidable at one fixed degree, and Hasse failures of fixed shape. Informal, not independently audited.
<!-- arxiv-crossover-index:end -->


<!-- integers-with-addition-and-finitely-many-power-sets-are-decidable:start -->
- [IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable](IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable/) — Th(Z, +, 2^N, 3^N, 5^N, ...) is decidable for any computable set of independent bases, and Th(Q_p, α^Z, β^Z) is decidable iff p does not divide both bases (via the announced effective Subspace Theorem).
<!-- integers-with-addition-and-finitely-many-power-sets-are-decidable:end -->


<!-- single-occurrence-existential-presburger-with-powers-is-decidable:start -->
- [SingleOccurrenceExistentialPresburgerWithPowersIsDecidable](SingleOccurrenceExistentialPresburgerWithPowersIsDecidable/) — Existential (Z, +, <) with any number of power sets, each used once, is decidable when the 1/log γ are Q-independent (unconditional for rank ≤ 2, via the announced effective Subspace Theorem); for {2,3,5} the box sentences encode an open four-exponentials case.
<!-- single-occurrence-existential-presburger-with-powers-is-decidable:end -->


<!-- new-hexagon-works-decidability-crossover-index:start -->
- [NewHexagonWorksDecidabilityCrossoverIndex](NewHexagonWorksDecidabilityCrossoverIndex/) — ranked index of 7 packages crossing Hexagon 2612.01079–01192 with the Manin decidability programme: Mazur Conjecture 3 is Σ⁰₃-complete, (Z,+,2^N,3^N,5^N) decidable, diagonal padding dichotomy for H10, rational extension complexity undecidable
<!-- new-hexagon-works-decidability-crossover-index:end -->


<!-- tensor-isomorphism-catalogue-in-singly-exponential-time:start -->
- [TensorIsomorphismCatalogueInSinglyExponentialTime](TensorIsomorphismCatalogueInSinglyExponentialTime/README.md): modulo the unrefereed Qiao–Zhang transporter theorems, every TI-type problem in our catalogue that lives on at most three tensor factors is decidable in q^{O(n)}. This covers pinned bilinear systems (independent of the number of right-hand-side columns), quadratic systems with constants, exactly marked alternating systems, cubic forms and quadratic maps in characteristics 2 and 3, and Patarin's isomorphism of polynomials with affine secrets. Four-tensors and quartic forms do not inherit the bound through any linear-size kernel reduction or direct linear encoding. Informal, not independently audited.
<!-- tensor-isomorphism-catalogue-in-singly-exponential-time:end -->


<!-- tensor-canonical-forms-after-qiao-zhang:start -->
- [TensorCanonicalFormsAfterQiaoZhang](TensorCanonicalFormsAfterQiaoZhang/README.md): does the claimed q^{O(n)} tensor isomorphism test give q^{O(n)} canonical forms, as Babai's GI test was followed by canonical forms? Not from its statements. Proved here: lex-leaders under lower-triangular groups in q^{O(n)}, which puts all lex-leader hardness in the choice of flags. Also canonical forms for n × n × k tensors in q^{k²} poly via Qiao–Sun, and a Baer transfer to canonical Cayley tables of class-2 exponent-p groups. The cube case stays open between q^{O(n)} and q^{n²}. Informal, not independently audited.
<!-- tensor-canonical-forms-after-qiao-zhang:end -->


<!-- quadratic-map-equivalence-in-characteristic-two:start -->
- [Quadratic map equivalence in characteristic two](QuadraticMapEquivalenceInCharacteristicTwo/README.md). Over every field, the trace pairing between symmetric matrices and quadratic forms is perfect and GL-equivariant. So isometry of quadratic form spaces (Patarin's isomorphism of quadratic polynomials with two secrets) is equivalent to symmetric matrix space isometry, and it is tensor-isomorphism complete in characteristic 2 as well. The reduction squares the dimension. Quadratic systems with constants are TI-complete in every characteristic. Isomorphism of 2-groups of Frattini class 2 given by presentations is TI-complete over F_2; it was previously known to be TI-hard. Modulo the claimed Qiao–Zhang polynomial-time group isomorphism theorem, the coset of equivalences over F_{2^f} is computed in time q^{O(n+m)}, via a semidirect product with the Frobenius-scaling automorphism and marked isomorphisms. Informal written proofs, not independently audited.
<!-- quadratic-map-equivalence-in-characteristic-two:end -->


<!-- exact-marked-commutator-isomorphism:start -->
- [Exactly marked commutator isomorphism is tensor isomorphism](ExactMarkedCommutatorIsomorphism/README.md). Equivalence of alternating bilinear systems whose marks must match exactly, not just up to a common scalar, is many-one equivalent to 3-tensor isomorphism over every field. This closes the open cell of PinnedSystemEquivalenceIsTensorIsomorphism, Theorem 3. The proof appends a rigid three-dimensional gadget whose three marked forms e_i∧e_j force any projective equivalence to have a square multiplier, because det(D)·D^{-T} = νI forces D = cI. For odd p, isomorphism of class-2 exponent-p groups with exactly marked elements of the derived subgroup is therefore TI-complete. Informal written proofs, not independently audited; unconditional.
<!-- exact-marked-commutator-isomorphism:end -->


<!-- graph-isomorphism-with-linear-dimension-tensors:start -->
- [GraphIsomorphismWithLinearDimensionTensors](GraphIsomorphismWithLinearDimensionTensors/README.md): graph isomorphism reduces, functorially and in polynomial time, to equivalence of the matrix space D + F·A_X (3-tensors of format n × n × (n+1), any field) and to isomorphism of class-2 exponent-p groups of order p^{3n+1}; earlier reductions were quadratic in n. So the least order of an isomorphism-reflecting map from graphs to groups lies between 2^{Ω(n^{2/3})} and 2^{O(n)}, and is 2^{Θ(n)} for automorphism-faithful maps; the faithful barrier survives any kernel not containing A_m. Informal, not independently audited.
<!-- graph-isomorphism-with-linear-dimension-tensors:end -->


<!-- cayley-table-algebra-isomorphism-landscape:start -->
- [CayleyTableAlgebraIsomorphismLandscape](CayleyTableAlgebraIsomorphismLandscape/README.md): which structures given by operation tables become polynomial after the claimed polynomial-time group isomorphism of Qiao and Zhang. Nonassociative rings (any biadditive product: Lie, Jordan, alternative rings) and algebras over finite commutative rings get the full isomorphism coset in polynomial time, via a square-zero unitalisation and the bilinear-map isotopism algorithm of Zhang, Wang and Zhuang. Semigroups, monoids, semilattices, lattices and magmas stay GI-complete, so in P iff GI is. Quasigroups and loops have 2^{Ω(n²)} isomorphism types (explicit intercalate construction), so no polynomial-size kernel reduction to Cayley-table group isomorphism exists. Counting threshold 2^{O(log³ N)} types. Informal, modulo the unrefereed group isomorphism theorem where stated.
<!-- cayley-table-algebra-isomorphism-landscape:end -->


<!-- general-linear-string-isomorphism-by-degree:start -->
- [GeneralLinearStringIsomorphismByDegree](GeneralLinearStringIsomorphismByDegree/README.md): Babai named two obstacles to graph isomorphism in P: Cayley-table group isomorphism and string isomorphism under GL(k,p) on p^k points. The claimed polynomial-time group isomorphism of Qiao and Zhang removes the first; the second is exactly colour-preserving group isomorphism. Graded by polynomial degree: strings of degree at most 3 (every p, including cubic Boolean functions and RM(3,k)/RM(1,k) cosets under the affine group) are solved in time poly(p^k) by the degree-3 tensor-module transporter of Qiao and Zhang, while degree-4 and general strings have too many orbits for any polynomial-size kernel reduction to Cayley-table groups (few marks) or to 3-tensor isomorphism. Informal; the algorithmic part is modulo the unrefereed manuscript.
<!-- general-linear-string-isomorphism-by-degree:end -->


<!-- matrix-group-conjugacy-and-normalisers:start -->
- **[Conjugacy and normalisers of finite matrix groups](MatrixGroupConjugacyAndNormalisers/README.md)** — Reading the module-action-compatibility theorem of the Qiao–Zhang group isomorphism manuscript (unrefereed) as a conjugacy algorithm: GL_a(q)-conjugacy of finite matrix groups, their normalisers, and conjugacy inside any given subgroup (symplectic, orthogonal, monomial) in time q^{O(a)} poly(|G|); monomial and semilinear code equivalence in q^{O(n)}. Unconditionally, conjugacy of elementary abelian p-subgroups is 3-TI-hard (the group form of Grochow–Qiao's matrix algebra conjugacy). Informal, not independently audited.
<!-- matrix-group-conjugacy-and-normalisers:end -->


<!-- bilinear-form-symmetry-groups-as-adjoint-units:start -->
- **[Symmetry groups of bilinear forms are adjoint unit groups](BilinearFormSymmetryGroupsAsAdjointUnits/README.md)** — The symmetry group G_B of a fixed bilinear map (the group governing parsimony of B-system counting) is the unit group of the adjoint algebra. Hence G_B(F_q) = 1 iff q = 2 and the adjoint algebra is Boolean, i.e. B is an orthogonal sum of adjoint-rigid pieces with no adjoint maps between them. The parsimony criterion of BilinearSystemsWithoutUniqueSolutions becomes decidable by linear algebra in polynomial time; one degenerate edge case of that package is corrected. Informal, not independently audited.
<!-- bilinear-form-symmetry-groups-as-adjoint-units:end -->


<!-- almost-all-four-tensor-isomorphism-gap:start -->
- **[Almost-all 4-tensor isomorphism: a quantified gap at order four](AlmostAllFourTensorIsomorphismGap/README.md)** — Audit of the even-order almost-all tensor isomorphism theorem of Hexagon 2612.00981 (D. Ganz, Thm II.4). At order four the written singular branch needs invertible kernel reshapings, which fail with constant probability; the uncovered density is at least about 0.53 over F_2 and about 2/q^2 in general, so density 1 - o(1) is not established. A partial repair lemma proves the sketch's Fourier mechanism (with bound q^{-Omega(n^3)}) in the corank-one sub-branch, and the Qiao–Zhang degree bounds are shown not to reach order four. Informal, not independently audited.
<!-- almost-all-four-tensor-isomorphism-gap:end -->


<!-- qiao-zhang-crossover-index:start -->
- **[Index: crossing the Qiao–Zhang group isomorphism machinery with the Manin–bilinear stock](QiaoZhangCrossoverIndex/README.md)** — Ten packages built on (or auditing) the unrefereed Qiao–Zhang manuscript claiming group isomorphism by Cayley table in polynomial time and 3-tensor isomorphism in q^{O(n)}: GI to 3-TI with linear dimensions, characteristic-2 TI-completeness, exact marked commutators, the q^{O(n)} catalogue including cubic forms in characteristic 2 and 3, canonical forms, nonassociative rings by table, GL-string isomorphism by degree, matrix group conjugacy and normalisers, adjoint symmetry groups of bilinear forms, and a quantified gap in an almost-all 4-tensor isomorphism claim. Includes a table of the manuscript's fragile steps and which results depend on them. Informal, not independently audited.
<!-- qiao-zhang-crossover-index:end -->


<!-- containment-constrained-tensor-isomorphism:start -->
[ContainmentConstrainedTensorIsomorphism](ContainmentConstrainedTensorIsomorphism/): tensor isomorphism with a containment constraint ("some isomorphism maps U into W") is NP-complete over every F_q, already for the unit tensor and a line U. So it is not reducible to TI unless PH = Σ2, unlike exact marks, which are free. On strongly rigid tensors it is equivalent to TI search: hyperplane descent recovers the transporter with O(n²q) containment queries, and Ω(q) are needed. Structure queries need q^{n−1}/(9(q+1)·gcd(n,q−1)) queries to express one hyperplane containment. Polynomial search-to-decision and OQ 1.9 remain open. Informal, not independently audited.
<!-- containment-constrained-tensor-isomorphism:end -->


<!-- covariant-mark-queries-for-tensor-search:start -->
[CovariantMarkQueriesForTensorSearch](CovariantMarkQueriesForTensorSearch/): what coordinate-derived marks add to a TI oracle for tensor search on strongly rigid tensors over F_q. In a model allowing any covariant construction of T′ at explicit marks, every query is a membership question in a covariant fibre of a pointed invariant. Every dense bit that needs the oracle is a matching bit between polynomial-size covariant lists, and those lists are computable without the oracle. Hyperplane descent is all-or-nothing: one exact step yields the matched point. In a generic pointed-invariant model, search needs MK ≥ Ω(q^{n−1}) label evaluations or q^{n−1}/(8·gcd(n,q−1)) structure queries, which is tight with birthday collision. Polynomial search-to-decision and OQ 1.9 remain open. Informal, not independently audited.
<!-- covariant-mark-queries-for-tensor-search:end -->


<!-- coprime-invariant-degrees-of-cube-tensors:start -->
- [Invariants of n×n×n tensors exist in coprime degrees](CoprimeInvariantDegreesOfCubeTensors/README.md). For every n ≥ 3 the degrees dn of SL_n³-invariants of n×n×n tensors have gcd(d) = 1, over ℂ and over every finite field; for n = 2 the gcd is 2. The proof identifies the gcd with the determinant-product image of the stabiliser of a closed-orbit tensor. Witnesses are the determinant tensor (n = 3), semisimple matrix algebras, and a dimension count showing that generic tensors have only scalar symmetries for n ≥ 6. Consequences for special-linear tensor isomorphism: for every q there are invariants reading the geometric charge d₁d₂d₃ exactly, and when gcd(n, q−1) = 1, generic TI_SL is TI plus one invariant-equality test. Open Question 1.9 itself stays open; the remaining obstacle is purely computational. Informal written proofs, not independently audited; uses classical GIT (Kempf–Ness, Rosenlicht).
<!-- coprime-invariant-degrees-of-cube-tensors:end -->


<!-- slice-determinant-value-sets-of-three-tensors:start -->
[SliceDeterminantValueSetsOfThreeTensors](SliceDeterminantValueSetsOfThreeTensors/): the set of determinants of invertible slices is a non-algebraic coordinate covariant of a three-tensor that reads the SL charge modulo n-th powers. Its three readings determine the transporter's determinant triple exactly modulo an explicit group D(T) containing det Aut T. TI_SL reduces to TI plus a value-set comparison exactly on tensors with det Aut T = D(T); this recovers the known calibration of associative algebra isotopes. For a uniform tensor all value sets are the whole of F_q^* except with probability at most 10.4 gcd(n,q-1)^2 q^(1-n), so on almost every orbit the reading carries no information. OQ 1.9 remains open. Informal, not independently audited.
<!-- slice-determinant-value-sets-of-three-tensors:end -->


<!-- special-linear-tensor-isomorphism-over-infinite-fields:start -->
- **[Special-linear tensor isomorphism over infinite fields](SpecialLinearTensorIsomorphismOverInfiniteFields/README.md)** — Where Open Question 1.9 (TI_SL versus TI) stands over infinite fields. Zero padding gives TI ≤ TI_SL over every field, so "equal" means "TI_SL ≤ TI". Over algebraically closed fields the Kummer part of the charge vanishes and the obstruction is one character value in a finite group on semistable tensors. Over ℝ, ℂ and every ℚ_p the modulus of the geometric charge is a coordinate covariant (Kempf–Ness capacity), outside every query barrier; relative to exact minimal vectors, OQ 1.9 on polystable tensors becomes SU-versus-U over ℂ and an order-≤8 orientation question SO-versus-O over ℝ. Over ℚ both problems are decidable (Sarkisyan), so the reduction holds trivially at the level of computability; the polynomial question stays open. Informal, not independently audited.
<!-- special-linear-tensor-isomorphism-over-infinite-fields:end -->


<!-- special-linear-tensor-isomorphism-after-qiao-zhang-index:start -->
- **[Index: special-linear versus ordinary tensor isomorphism after Qiao–Zhang](SpecialLinearTensorIsomorphismAfterQiaoZhangIndex/README.md)** — Five packages on Open Question 1.9 (TI_SL versus TI), which remains open. TI ≤ TI_SL by padding, so equality means TI_SL ≤ TI. Invariants of n×n×n tensors exist in coprime degrees for every n ≥ 3, so on generic tensors with gcd(n, q−1) = 1 the question is one invariant equality under an orbit promise. Containment-constrained TI is NP-complete and on rigid tensors equals search. Covariant-mark and slice-determinant readings are mapped and bounded. Over infinite fields Kempf–Ness capacities read the modulus of the charge, and over ℚ the decidability version is trivial. Includes tables of classes where the reduction holds, where it is reduced to one named step, and the barriers in force. Informal, not independently audited.
<!-- special-linear-tensor-isomorphism-after-qiao-zhang-index:end -->


<!-- special-linear-tensor-isomorphism-reduction-tree:start -->
- [The reduction tree of special-linear tensor isomorphism](SpecialLinearTensorIsomorphismReductionTree/README.md). An explicit decomposition of Open Question 1.9 of Chen-Grochow-Qiao-Tang-Zhang (does TI_SL reduce to TI?) with a theorem on every edge. Closed leaves: q = 2, a mode of dimension 1, concise cubes of minimal rank (Jennrich plus Kruskal, no oracle), partial special-linear groups with dimensions prime to q-1, and classes with algebraic stabilisers. Non-concise modes are free. Splitting theorem, every format: OQ 1.9 holds iff a TI oracle decides GEO (is there a transporter with d1 d2 d3 = 1?) and KUM (special-linear isomorphism under that promise), and KUM is vacuous in Kummer-free formats. On almost every orbit (n >= 8) the speck is: decide d1 d2 d3 = 1 (over large fields, one invariant-equality test f(T') = f(T)) and, only when gcd(n,q-1) > 1, whether d1 is an n-th power. The worst case does not shrink to the generic core. OQ 1.9 remains open. Informal written proofs, not independently audited.
<!-- special-linear-tensor-isomorphism-reduction-tree:end -->


<!-- scalar-absorption-law-for-special-linear-orbit-problems:start -->
- [The scalar-absorption law for special-linear orbit problems](ScalarAbsorptionLawForSpecialLinearOrbitProblems/README.md). For any product of general linear groups acting linearly with a multigrading, the difference between the special-linear and the general-linear orbit problem is a charge in a group that is a quotient of a format charge group, computed by Smith normal form. For 3-tensors this gives F* x (Z/gcd(n,q-1))^2 in cube format, no Kummer part at all for pairwise coprime formats, pure Kummer for partial special-linear groups (so those collapse to TI when the dimensions are prime to q-1), freeness of non-concise modes, and the ladder TI <= TI^1 <= TI^12 <= TI_SL. When stabilisers are unit groups of algebras the special-linear problem is easy: SL-isomorphism of quiver representations (SL-conjugacy and SL-equivalence of matrix tuples) is in randomised polynomial time modulo module isomorphism. Three-tensor stabilisers are not of this kind, which is where Open Question 1.9 of Chen-Grochow-Qiao-Tang-Zhang lives; it remains open. Informal written proofs, not independently audited.
<!-- scalar-absorption-law-for-special-linear-orbit-problems:end -->


<!-- confinement-and-the-concurrence-wall:start -->
**ConfinementAndTheConcurrenceWall** — Why the concurrence wall sits at point-degree 3: it is Hall's confinement threshold. Schemes with every point on at most 2 lines are realisable in every infinite projective plane iff they are partial linear spaces. In every open projective plane (Hall's free planes included) a scheme is realisable iff it is a partial linear space with empty 3-core, so realisability is linear-time at every degree and no (n_3) configuration is realisable, while in P²(K) exact degree 3 carries all of Th_∃⁰(K). A Pappus scheme with a short axis is open yet unrealisable in every Pappian plane. Informal, not independently audited; one input is the completeness of the theory of open projective planes (Hyttinen–Paolini).
<!-- confinement-and-the-concurrence-wall:end -->


<!-- existential-trichotomy-for-threshold-problems:start -->
**ExistentialTrichotomyForThresholdProblems** — One structural reason for the rank-3, point-degree-3 and fixed-object thresholds, measured by primitive positive interpretability: every settled cell is affine (pp-interpretable in a module: answer sets are cosets, never a fixed universal object), free (decidable, not affine, no interpreted ring: virtually free groups, rank ≤ 2 one-term systems, free projective planes) or coordinatised (interprets the ring: Heisenberg subgroups, rank ≥ 3, Desarguesian planes). A section test proves that no one-term bilinear structure of any rank is affine, so the decidable sides are not the "linear" level of a Zilber-type trichotomy but the free level, where free groups (stable, ample, no interpretable field) live. A Diophantine unary algebra shows that the trichotomy fails without an algebraic restriction; the conjectured trichotomy for bilinear interfaces is open exactly at SL_2 over rings with infinitely many units. Informal, not independently audited.
<!-- existential-trichotomy-for-threshold-problems:end -->


<!-- normal-subgroup-orbit-law:start -->
**NormalSubgroupOrbitLaw** — When does an orbit problem for N ⊴ G (G/N abelian) reduce to the one for G? A structure-query algorithm can learn the charge π(g₀) mod π(Stab x) through only two channels. Controllers are gadgets with N ⊆ Stab ≠ G, and one query each suffices. Marks are gadgets with Stab ⊉ N; each leaks at most |Stab x|/[N : Stab ∩ N] (general barrier theorem). Controllers live in the top exterior power: orientations for S_n, volume forms for GL_n. So the mark index decides. It is n for S_n, giving even-GI ≤ GI, even and special (det-1) code equivalence ≤ code equivalence, and diagonal code automorphisms as matroid-component scalars. For GL_n(q) it is [n]_q: on rigid tensors TI_SL has structure-query complexity q^{Θ(n)}, so TI_SL vs TI is the q-analogue of even-GI vs GI. A coordinate-reading channel exists too: special-linear matrix-tuple equivalence is in randomised polynomial time, and norm chains reduce with no search. Hence "reducible iff search-to-decision plus stabiliser generators" is sufficient, not necessary. OQ 1.9 stays open. Informal, not independently audited.
<!-- normal-subgroup-orbit-law:end -->


<!-- charge-transport-into-afixed-orbit:start -->
**ChargeTransportIntoAFixedOrbit** — Can fixed-object universality (Murphy's law for decision problems) concentrate special-linear tensor isomorphism (OQ 1.9) into one fixed tensor or orbit? No. The difficulty can only be relocated. Fixed-orbit transport theorem: for a connected group on affine space, every algebraic equivariant map into a single orbit transports the charge only through algebraic characters, and is itself a ratio of semi-invariant polynomials. Component-group (Kummer) parts are never transported. Consequences: (1) for gcd(n, q−1) > 1 no algebraic fixed orbit decides TI_SL on rigid tensors; (2) for gcd(n, q−1) = 1, fixed-orbit universality is exactly semi-invariant evaluation, which breaks pseudorandom-action assumptions if done oracle-free; (3) the same holds for alternating forms and class-2 groups; (4) det for GL_n on matrices is the only shape of cheap universality. Fixed objects with marks reduce to Aut(T*) ⊵ Aut(T*) ∩ SL³. The slices run from trivial (rigid T*), through reducible (unit tensor, whose symmetry group is proved elementarily), to the full question (T* = 0). The special-linear condition is an affine interface, which explains why the Manin method does not transfer. OQ 1.9 stays open. Informal, not independently audited.
<!-- charge-transport-into-afixed-orbit:end -->


<!-- concurrence-wall-for-matroids-and-arrangements:start -->
**ConcurrenceWallForMatroidsAndArrangements** — The concurrence wall at 3 holds for honest matroids, not only for faithful line-schemes. Dualising the Desargues-forcing construction turns its virtual lines into concurrence points that are not elements, which a matroid cannot see. The Desargues gadget creates no stray triple point, because its non-meeting graph is triangle-free. Consequences, over every infinite field K: realisability of simple rank-3 matroids in which every element lies on exactly 3 lines (of ≤ 7 points), equivalently of line-arrangement lattices in which every line passes through exactly 3 multiple points, is polynomial-time equivalent to Th_∃⁰(K). It is Σ⁰₁-complete over ℚ and ∃ℝ-complete over ℝ. Murphy's law holds for these realisation spaces, the corresponding thin Schubert cells of Gr(3, n) and the arrangement moduli. Arrangement moduli with exactly φ(m) Galois-conjugate components exist at this degree. Informal, not independently audited.
<!-- concurrence-wall-for-matroids-and-arrangements:end -->


<!-- fixed-configurations-are-universal-only-arithmetically:start -->
**FixedConfigurationsAreUniversalOnlyArithmetically** — Arithmetically, one fixed configuration at the concurrence wall suffices: a single simple rank-3 matroid, with every element on exactly 3 lines of ≤ 7 points and two marked pencils, has a rational realisation with pencil cross-ratios (e + 2, −(n + 2)) iff n ∈ W_e. So Rice's theorem holds for one fixed degree-3 matroid, and over every infinite field the marked cross-ratio spectra at degree 3 are exactly the Diophantine sets. The masked value program's offsets act as the salts that FixedMatroidUniversality had to engineer. Geometrically, no fixed object suffices: every fibre of a fixed marked configuration has embedding codimension bounded by its ambient dimension, so Murphy's law fails for it, and its real and complex fibres have finitely many topological types (Hardt, Thom–Mather). Fixed-object universality is a purely arithmetic phenomenon. Informal, not independently audited.
<!-- fixed-configurations-are-universal-only-arithmetically:end -->


<!-- realisation-spaces-below-the-concurrence-wall:start -->
**RealisationSpacesBelowTheConcurrenceWall** — What fails below point-degree 3, and what does not. Faithful line-schemes of point-degree ≤ 2 and matroids with every element on ≤ 2 lines have realisation schemes that are open subschemes of products of P², P²* and P¹-bundles. They are therefore smooth over ℤ, irreducible and rational, with no singularities at all, and such matroids are realisable over every infinite field. Consequently arrangements in which every line meets ≤ 2 multiple points have connected complex moduli, and complements determined by the lattice (via Randell). Real topology, by contrast, ignores the wall: by Mnëv's theorem for order types, already the space of n points with no three collinear (degree 0), dually the simple arrangements of n lines (faithful degree 2), contains unions of components with the homotopy type of any primary semialgebraic set. The concurrence wall is a wall for unoriented incidence algebra, not for orientation. Informal, not independently audited.
<!-- realisation-spaces-below-the-concurrence-wall:end -->


<!-- generic-action-worlds-for-special-linear-tensor-isomorphism:start -->
[GenericActionWorldsForSpecialLinearTensorIsomorphism](GenericActionWorldsForSpecialLinearTensorIsomorphism/): relativised worlds for OQ 1.9 (TI_SL vs TI). With the two languages fixed, relativising the reduction is degenerate: a failing oracle world exists iff OQ 1.9 is false, which would prove P != NP. Relativising the action instead, the following hold. With random labels on the GL^3-orbit, action and encoding oracles, and a TI oracle on structures of size <= 2^{n/2}/q, deciding TI_SL needs q^{n-1}/(12 gcd(n,q-1)) - 1 calls even with unbounded computation. With size 3*2^n + 1, one call suffices, via an exterior-algebra controller. Every GL_n(q)^3-set of size < (q^n-1)/(q-1) factors through the determinant, and one permutation gadget of size (q-1)^3 decides TI_SL. Consequence: no action-generic positive proof and no orbit-abstract negative proof of OQ 1.9 exists. Informal, not independently audited.
<!-- generic-action-worlds-for-special-linear-tensor-isomorphism:end -->


<!-- provability-of-tensor-isomorphism-reductions:start -->
[ProvabilityOfTensorIsomorphismReductions](ProvabilityOfTensorIsomorphismReductions/): the logical form of OQ 1.9 (TI_SL vs TI) and of reductions between NP problems in weak arithmetic. The correctness of a fixed reduction is Pi^0_1, and OQ 1.9 is Sigma^0_2 in every version, so it is absolute. Any theory containing PV that refutes it proves P != NP. A refutation in S^1_2 or S^2_2 yields an FP^NP refuter that finds a counterexample of length poly(|M|) for every candidate M (Parikh + Buss). A PV-provable Turing reduction between NP problems is witness-producing (KPT): from certificates of its YES queries it computes a certificate for the input. So a PV-provable positive answer turns TI transporters into an SL^3 transporter. Zero padding TI <= TI_SL is PV-provable. Transporter-converting reductions need PV + det multiplicativity. Informal, not independently audited.
<!-- provability-of-tensor-isomorphism-reductions:end -->


<!-- method-elimination-ladder-for-special-linear-ti:start -->
[MethodEliminationLadderForSpecialLinearTI](MethodEliminationLadderForSpecialLinearTI/): every known partial reduction and barrier for OQ 1.9 (TI_SL vs TI), placed on the fidelity hierarchy and the object/method/representation/grammar elimination ladder. New: (T1) a tower theorem. Field-uniform procedures are built from prime-field constructions, linear algebra and TI queries on structures with connected automorphism group schemes. By Lang's theorem they are base-change stable, so none decides TI_SL over all finite fields; explicit Kummer instances answer NO over F_q and YES over F_{q^k}. (T2) Hence reading the Kummer part requires disconnected-stabiliser queries (pins) or q-specific arithmetic. (T3) Natural fidelity-0 realisations of TI_SL in TI need SL-controller size: they are impossible below the Corollary G2 threshold and attained at 3*2^n + 1, and every known polynomial route is fidelity -1. It ends with a one-sentence statement of the surviving method class. Informal, not independently audited.
<!-- method-elimination-ladder-for-special-linear-ti:end -->


<!-- locality-and-the-fixed-object-hierarchy:start -->
**LocalityAndTheFixedObjectHierarchy** — When is one fixed object universal? The package defines four levels for a computable structure: L0 (undecidable), L1 (Σ⁰₁-complete), L2 (one fixed formula along a port is Σ⁰₁-complete) and L3 (one fixed formula with two ports has exactly the c.e. sets as sections). Positive-existential interpretation of arithmetic forces L3, so "undecidable ⇔ fixed object universal" holds in every class where undecidability is created: nilpotent groups, SL_n(ℤ), integral bilinear forms, matrix completion, rings finite over ℤ, matroids over ℚ. In general it fails. A locally finite Gaifman graph rules out L3 even for first-order formulas, and highly computable structures rule out L2. Computable words and unary algebras separate every level. Once a group operation is present, a decidable sparse predicate on (ℤ, +) is already programmable. Informal, not independently audited.
<!-- locality-and-the-fixed-object-hierarchy:end -->


<!-- fixed-families-of-varieties-and-moving-invariants:start -->
**FixedFamiliesOfVarietiesAndMovingInvariants** — Which fixed objects of arithmetic geometry are universal? One regular projective variety Y → ℙ¹ × ℙ¹ over ℚ has a fibre with a rational point over (e, n) iff n ∈ W_e (Poonen's Theorem 1.3 with Bhargava–Burungale). Likewise, one affine variety with an involution has a rational point on its quadratic twist by c(e, n) iff n ∈ W_e. Moving invariants behave differently. Ranks of any computable family of abelian varieties are computable unless infinitely many members have Sha[p^∞] infinite for every p. Picard numbers are computable whenever Néron–Severi groups are. Families of curves (under the curve-layer hypothesis), conics, quadrics and Châtelet surfaces are decidable. So universality in arithmetic geometry lives in rational points on varieties of dimension ≥ 2, never in moving invariants. Informal, not independently audited.
<!-- fixed-families-of-varieties-and-moving-invariants:end -->


<!-- special-linear-charge-under-change-of-scalars:start -->
- **[The special-linear charge under change of scalars](SpecialLinearChargeUnderChangeOfScalars/README.md)** — Can Open Question 1.9 (TI_SL versus TI) over F_q be moved to another field or ring where it is easier? Exact transfers: TI and TI_SL descend along every regular extension (F_q(t), function fields), so OQ 1.9 over F_q is a slice of OQ 1.9 over F_q(t); every element of F_q^* is an n-th power in F_{q^n}, so the geometric part of the charge over F_q is TI_SL over F_{q^{mn}} on rational pairs; TI over F_{q^k} reduces to TI over F_q (trace form, module gadgets, random projective marks); hence OQ 1.9 over large fields F_{q^{mn}} implies the geometric part over F_q, and all of OQ 1.9 on the rigid core when gcd(n,q-1)=1. Lifts to F_q[eps] and Z/p^2 add an additive charge orthogonal to the F_q-charge. Conservation law: every coefficient homomorphism maps Kummer charge to Kummer charge, so no change of field, ring or valuation converts the Kummer residual into geometric data, and absolute values are trivial on every image of the F_q-charge. Informal, not independently audited.
<!-- special-linear-charge-under-change-of-scalars:end -->


<!-- global-special-linear-tensor-isomorphism-by-reduction-mod-primes:start -->
- **[Special-linear tensor isomorphism over global fields by reduction modulo primes](GlobalSpecialLinearTensorIsomorphismByReductionModPrimes/README.md)** — A transfer for Open Question 1.9 (TI_SL versus TI) from finite fields to global fields on the rigid core. Outside the Grunwald-Wang special case a nontrivial special-linear charge is detected by reduction at a set of places of density at least 1/(n phi(n)) (Chebotarev). Hence if TI_SL reduces to TI uniformly over all finite fields, it reduces to TI over F_q(t) on uniformly rigid tensors, with every oracle call a TI query over F_q(t) (unconditional number theory via Weil), and over number fields under GRH with prime-field oracles. Explicit 8x8x8 pairs show the exclusion is needed: over Q the charge (16, 1/16, 1) is invisible modulo every odd prime and at infinity, seen only at 2; over Q(sqrt 7) TI_SL holds at every completion and fails globally. OQ 1.9 itself stays open. Informal, not independently audited.
<!-- global-special-linear-tensor-isomorphism-by-reduction-mod-primes:end -->


<!-- shrinking-the-special-linear-tensor-isomorphism-question:start -->
- **[Index: shrinking the special-linear tensor isomorphism question](ShrinkingTheSpecialLinearTensorIsomorphismQuestion/README.md)** — Nine packages aimed at Open Question 1.9 of Chen-Grochow-Qiao-Tang-Zhang (does TI_SL reduce to TI?), which remains open. Proved decomposition: in every format OQ 1.9 holds iff a TI oracle decides GEO (a transporter with d1 d2 d3 = 1) and KUM (special-linear isomorphism under that promise). On almost every orbit the residual speck is: compute d1 d2 d3 (over large fields one invariant test f(T') = f(T)) and, only when gcd(n,q-1) > 1, the power-residue symbol of d1. The geometric part over F_q follows from OQ 1.9 over any F_{q^{mn}}. General laws closing method classes: the two-channel orbit law (TI_SL vs TI is the q-analogue of even-GI vs GI, q^{Theta(n)} structure queries), scalar absorption by Smith format groups (SL quiver representations in randomised P), fixed-orbit transport (no Murphy-type universality), action-relativised worlds, Sigma^0_2 form and KPT witnessing, the tower theorem, Kummer conservation under change of coefficients, and finite-to-global transfer with explicit Grunwald-Wang pairs. Informal, not independently audited.
<!-- shrinking-the-special-linear-tensor-isomorphism-question:end -->


<!-- unipotent-multiple-reachability-is-integer-points-on-semialgebraic-sets:start -->
- [UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets](UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets/) — For maps whose eigenvalues are roots of unity, m-fold (ordered) multiple reachability is many-one equivalent to deciding integer points in semialgebraic subsets of R^m, in every dimension d ≥ m; the fixed shear J_2 ⊕ I_7 with a fixed target of nine hyperplanes makes MR_9 undecidable (Σ⁰₁-complete) in dimension 9, down from 10 (Karimov–Kelmendi–Ouaknine–Worrell).
<!-- unipotent-multiple-reachability-is-integer-points-on-semialgebraic-sets:end -->


<!-- infinite-reachability-for-real-spectrum-and-visit-count-tiers:start -->
- [InfiniteReachabilityForRealSpectrumAndVisitCountTiers](InfiniteReachabilityForRealSpectrumAndVisitCountTiers/) — Infinite reachability (some starting point visits a semialgebraic target infinitely often) is decidable for every rational map whose eigenvalue arguments are torsion, diagonalizable or not, extending Goel's real-spectrum case; for unipotent-type maps the unbounded-count question is decidable too, so their undecidability lives only in exact finite counts (Σ⁰₁-complete from 9 on), and the maximal visit count is left-c.e. but not computable.
<!-- infinite-reachability-for-real-spectrum-and-visit-count-tiers:end -->


<!-- complex-multiple-reachability-ignores-modulus-rank:start -->
- [ComplexMultipleReachabilityIgnoresModulusRank](ComplexMultipleReachabilityIgnoresModulusRank/) — Over C with constructible data, multiple reachability for diagonalizable M is decidable at every modulus rank (visit tuples form a computable Presburger set; under the announced effective Subspace, unconditional at multiplicative rank 1), while real algebraic data are as hard as semialgebraic: Goel's rank wall (Hexagon 2612.00955) is real-closed. Also: algebraic targets saturate (MR_m = MR_inf beyond an explicit m_0, unconditionally), undecidability whenever the invertible part is non-diagonalizable, and one fixed matrix and algebraic target whose answer sets run through all c.e. sets.
<!-- complex-multiple-reachability-ignores-modulus-rank:end -->


<!-- padic-multiple-reachability-meets-four-exponentials:start -->
- [PadicMultipleReachabilityMeetsFourExponentials](PadicMultipleReachabilityMeetsFourExponentials/) — Over Q_p the modulus rank of Goel (Hexagon 2612.00955) is always at most 1, yet the problem is harder: for M = diag(u_1, u_2), one rational starting point and one open target, reachability is equivalent to non-vanishing of the 2x2 determinant log_p a log_p u_2 - log_p b log_p u_1 (decidable under the p-adic Four Exponentials Conjecture). Unconditional decidability of OMR_m, MR_m, MR_inf for unit spectrum of p-adic log rank at most 1.
<!-- padic-multiple-reachability-meets-four-exponentials:end -->


<!-- planar-shear-reachability-encodes-roth-and-siegel:start -->
- [PlanarShearReachabilityEncodesRothAndSiegel](PlanarShearReachabilityEncodesRothAndSiegel/) — For the planar shear J = [[1,1],[0,1]] with one fixed source ray, ordered 2-fold reachability is equivalent to integer points in plane semialgebraic sets, MR_2 decides effective Roth at every exponent above 2, and OMR_3 with algebraic targets decides integral points on plane curves: a barrier answer to Goel's Question 8.1(4) (Hexagon 2612.00955) at eigenvalue ±1.
<!-- planar-shear-reachability-encodes-roth-and-siegel:end -->


<!-- box-sentences-are-rank-three-reachability-instances:start -->
- **[BoxSentencesAreRankThreeReachabilityInstances](BoxSentencesAreRankThreeReachabilityInstances/)**: Goel's open case of multiple reachability for diag(2,3,5) (Hexagon 2612.00955, Question 8.1(1)) contains an exact transcendence statement. With source the ray {(t,t,t)} and three thin axis slabs as targets (d = m = 3, polyhedral data), every instance is positive if and only if 1/log 2, 1/log 3, 1/log 5 are Q-linearly independent, an open consequence of Schanuel's conjecture. The same condition is the hypothesis of the monadic decidability of (N,<,2^N,3^N,5^N) (Berthé et al.) and of single-occurrence existential Presburger arithmetic with powers, so one transcendence condition hinges three logics; at rank two it is Goel's Gelfond–Schneider lemma. Informal, not independently audited.
<!-- box-sentences-are-rank-three-reachability-instances:end -->


<!-- multiple-reachability-is-the-existential-theory-of-an-orbit:start -->
- **[MultipleReachabilityIsTheExistentialTheoryOfAnOrbit](MultipleReachabilityIsTheExistentialTheoryOfAnOrbit/)**: ordered and unordered multiple reachability for a rational matrix M are equivalent to the positive existential theory of the real field with the orbit predicate {M^n}, by reductions that preserve diagonalizability and modulus rank and need only linear targets. Under the announced effective Subspace theorem, negated orbit atoms add nothing in Goel's classes (Hexagon 2612.00955): the full existential theory is decidable there. A single Jordan block makes N positive-existentially definable, so the positive existential theory is Σ⁰₁-complete. A tier table places every case of Goel's Figure 1 at the positive existential, existential and full levels. Informal, not independently audited.
<!-- multiple-reachability-is-the-existential-theory-of-an-orbit:end -->


<!-- one-scale-multiple-reachability-is-unconditionally-decidable:start -->
- **[OneScaleMultipleReachabilityIsUnconditionallyDecidable](OneScaleMultipleReachabilityIsUnconditionallyDecidable/)**: every multiple-reachability question about a rational matrix M is a sentence of the real field expanded by the orbit P_M = {M^n}. If some eigenvalue modulus is not 1, this theory is decidable exactly when M is semisimple on its invertible part, its eigenvalue arguments are torsion and its moduli have rank one; otherwise it defines Z (Hieronymi). Consequence, without the announced effective Subspace theorem: OMR_m, MR_m, MR_∞ and every other first-order orbit property are decidable in every dimension for this class (e.g. diag(2,−4,1/2)), OMR in exponential space for fixed dimension; Goel's scaled-rotation and rank-two cases (Hexagon 2612.00955) sit inside structures that define Z. Informal, not independently audited.
<!-- one-scale-multiple-reachability-is-unconditionally-decidable:end -->


<!-- alternating-two-path-interprets-divisibility-arithmetic:start -->
**AlternatingTwoPathInterpretsDivisibilityArithmetic** — The smallest open cell of the product read-out law, separate one-value observations of the Plücker coordinates ω12 and ω23 of x ∧ y in ℤ³ (readable middle coordinate on both sides, vanishing dual pairing), interprets positive existential (ℤ; +, |): a 2×2 block with unimodular right sides adds coprime registers, an isotropic gate with a primitive partner divides, and a Chinese-remainder lemma gives full addition. So the λ* = 0 side is not linear; it sits at least at Lipshitz–Bel'tyukov divisibility arithmetic, which matches the local upper bound of the companion package and motivates a tameness form of the necessity conjecture. Informal, not independently audited.
<!-- alternating-two-path-interprets-divisibility-arithmetic:end -->


<!-- isotropic-blocks-are-locally-tame:start -->
**IsotropicBlocksAreLocallyTame** — The dual pairing λ*(f, g) of the product read-out law is basis-free: it vanishes exactly when the trapped lines ker f, ker g are λ-orthogonal, an invariant of every linear re-presentation. For an isotropic pair, every 2×2 block with any invertible right-side matrix acts on readable values by (σ1, σ2) = (δΛ12)^{−1}(s2, −s1)K with δ from a finite set, and single gates give gcd-divisibilities; all these relations are positive existentially definable in (ℤ; +, |), whereas anisotropic blocks define multiplication. The necessity direction thus reduces to a global tameness statement. Informal, not independently audited.
<!-- isotropic-blocks-are-locally-tame:end -->


<!-- linear-height-unit-equations-and-the-subspace-complexity-map:start -->
**LinearHeightUnitEquationsAndTheSubspaceComplexityMap** - Given the 41 announced statements (Alpöge, Dec 2026; proofs not public), the effective Subspace statement yields a unit theorem whose height bound is linear in the coefficient heights, log|D_K| and the sum of log Nv, with constant 2^{(32m)^{3m+68}(d+1)^7(1+log2(d+1))^7}. Consequences: m-term S-unit equations over Q (primes in the input) are in NP for fixed m, in P for fixed m and s, and in 2-EXPTIME uniformly; all good rational approximations y^{-2-1/(n+1)} to an algebraic number of bounded degree are listable in polynomial time. A complexity map of every Roth/Ridout/Subspace-route problem follows: none was primitive recursive but not elementary; the Subspace-route ones go from "not known computable" to ELEMENTARY (tower height 2 to 8), and the only non-elementary cases left are logical (MSO) or undecided (critical non-simple positivity). Informal, not independently audited.
<!-- linear-height-unit-equations-and-the-subspace-complexity-map:end -->


<!-- skolem-and-simple-positivity-tower-heights-and-hardness:start -->
**SkolemAndSimplePositivityTowerHeightsAndHardness** - Given the 41 announced statements (Alpöge, Dec 2026; proofs not public), the explicit Skolem bound is at most tower_7(n^2+10) in the input length n and the simple-positivity threshold at most tower_8(n^2+2), so Skolem (order in the input, zero set included) is in 7-EXPTIME and positivity of simple integer recurrences in 8-EXPTIME, also at fixed order. Unconditionally, Skolem is NP-hard already for simple recurrences (sums of periodic sequences, characteristic polynomial a product of distinct cyclotomic polynomials), and positivity and ultimate positivity of simple recurrences are coNP-hard. The package corrects two growth statements of SkolemProblemAtEveryFixedOrderInCoRP: the exponent there is triple exponential in N log N (elementary), and its coRP algorithm stays polynomial up to triple-logarithmic orders. Informal, not independently audited.
<!-- skolem-and-simple-positivity-tower-heights-and-hardness:end -->


<!-- orbit-model-checking-data-complexity-elementary-combined-non-elementary:start -->
**OrbitModelCheckingDataComplexityElementaryCombinedNonElementary** - Given the 41 announced statements (Alpöge, Dec 2026; proofs not public), MSO model checking of rational linear orbits against integer-polynomial predicates has elementary data complexity: for every fixed sentence it is in 8-EXPTIME, and in EXPTIME for fixed dimension and degree, because the characteristic word is ultimately periodic with preperiod at most tower_8(2n+2). Unconditionally, the combined problem is not elementary-recursive, already for the 1x1 identity system with no predicates (Meyer's lower bound for weak monadic second-order logic of one successor). So the non-elementary part is purely logical and no arithmetic statement can remove it. This answers the complexity question left open by LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity. Informal, not independently audited.
<!-- orbit-model-checking-data-complexity-elementary-combined-non-elementary:end -->


<!-- infinitely-many-visits-are-decidable-for-argument-rank-one:start -->
**InfinitelyManyVisitsAreDecidableForArgumentRankOne** — Infinite reachability MR_∞ (does some point of a semialgebraic source visit a semialgebraic target infinitely often under x ↦ Mx?) is decidable for every diagonalizable rational M whose eigenvalue arguments λ/|λ| generate a group of rank ≤ 1, with no restriction on the modulus rank. This answers Goel's Question 8.1(3) (2R ⊕ (2), Hexagon 2612.00955) and settles MR_∞ for all diagonalizable maps in dimension ≤ 3. Criterion: yes iff some source point has a fat arc of positive leading coefficients, or the centres of the live exponentially thin horns move; fixed centres are algebraic and Baker–Wüstholz excludes them. Unconditional (Skolem–Mahler–Lech, Baker–Wüstholz, Tarski, Wilkie's o-minimality for one step). Informal, not independently audited.
<!-- infinitely-many-visits-are-decidable-for-argument-rank-one:end -->


<!-- complex-rank-two-box-instances-encode-four-exponentials:start -->
**ComplexRankTwoBoxInstancesEncodeFourExponentials** — For Goel's Question 8.1(2) (Hexagon 2612.00955), M = diag(2) ⊕ 3R with R the (3/5, 4/5) rotation: an explicit family of two-visit instances (MR_2 and OMR_2; sector-cone source, one thin slab and one thin annular sector as targets) whose answers are all positive if and only if θ/π ∉ Q + Q·log 3/log 2, a 2×2 instance of the four exponentials conjecture mixing the angle with log 2 and log 3. The same holds for every diag(λ) ⊕ rR_θ. So the complex modulus-rank-two case meets transcendence already at m = 2, one visit earlier than the real rank-three case. Unconditional. Informal, not independently audited.
<!-- complex-rank-two-box-instances-encode-four-exponentials:end -->


<!-- rank-three-reachability-needs-zero-tests-for-products-of-logarithms:start -->
**RankThreeReachabilityNeedsZeroTestsForProductsOfLogarithms** — What Goel's modulus-rank-three wall (Hexagon 2612.00955, Question 8.1(1)) really needs. The Koszul pencil of (log 2, log 3, log 5) has an irrational annihilator span, unconditionally, so his transcendental-slope Lemma 6.1 has no rank-three analogue under any transcendence hypothesis: near monomials fill non-semialgebraic surfaces z_1^{log 2} z_2^{log 3} z_3^{log 5} = const. The pencil occurs in explicit OMR_5/MR_5 box instances for diag(2,3,5) ⊕ I_15, and a decision procedure for them yields zero recognition for three-term sums log 2·log β_2 + log 3·log β_3 + log 5·log β_5 (β rational). That follows from Schanuel, but only its two-term slice is a four exponentials question. Unconditional. Informal, not independently audited.
<!-- rank-three-reachability-needs-zero-tests-for-products-of-logarithms:end -->


<!-- three-thresholds-index:start -->
**ThreeThresholdsIndex** — Index and synthesis of nine packages that push three thresholds further: the product read-out (rank 2 versus 3), the concurrence wall (point-degree 2 versus 3) and fixed-object universality. Every settled cell is affine (coset answer sets), free (decidable but not affine: virtually free groups, free projective planes, divisibility arithmetic when the dual pairing vanishes) or coordinatised (a ring is interpreted: undecidability, Σ⁰₁-completeness and one programmable fixed object coincide). The concurrence wall is Hall's confinement threshold, it holds for strict matroids and arrangements with Murphy's law, and it disappears in free planes. Fixed objects are universal arithmetically, never geometrically. Open: necessity for the product read-out, rank-two completion over ℤ[1/p], and non-Desarguesian non-open planes. Informal, not independently audited.
<!-- three-thresholds-index:end -->


<!-- shafarevich-sets-of-curves-counts-and-listing-complexity:start -->
**[ShafarevichSetsOfCurvesCountsAndListingComplexity](ShafarevichSetsOfCurvesCountsAndListingComplexity/)**: How many genus-g curves over Q have good reduction outside S? Given the announced effective Shafarevich theorem (Alpöge, Dec 2026; proofs not public), at most N_S^{2M·ack(28,g+6)}, M = (8g−7)(4g−3): polynomial in N_S for fixed g, but not elementary in g. Unconditionally, the twists y² = x^{2g+1} − λ give at least (4g+2)^{|S|}/(42(g−1)). Given the announced field counts, the hyperelliptic part (all of genus 2) is at most C_ε N_S^ε. Listing these sets therefore takes exponential time in the input length, up to a log factor. Informal, not independently audited.
<!-- shafarevich-sets-of-curves-counts-and-listing-complexity:end -->


<!-- tamagawa-products-of-elliptic-curves-under-announced-szpiro:start -->
**[TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro](TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro/)**: Given the announced explicit Szpiro inequality over Q (Alpöge, Dec 2026; proofs not public), the Tamagawa product of an elliptic curve of conductor N satisfies log c(E) ≤ (log 6 + o(1)) log N/log log N. Unconditionally, quadratic twists of y² = x³ − x reach log 2 · log N/log log N, so the order exp(Θ(log N/log log N)) is sharp. The announced Tamagawa clause follows from the discriminant clause by an elementary lemma, c(E) ≤ (2k)^{2^k}|Δ|^{1/k}. Informal, not independently audited.
<!-- tamagawa-products-of-elliptic-curves-under-announced-szpiro:end -->


<!-- uniform-mordell-count-clauses-vacuity-and-hierarchy-placement:start -->
**[UniformMordellCountClausesVacuityAndHierarchyPlacement](UniformMordellCountClausesVacuityAndHierarchyPlacement/)**: In the announced uniform Mordell statements (Alpöge, Dec 2026; proofs not public), the strong Caporaso–Harris–Mazur clause is vacuous over every field of degree d ≤ ack(18, g+4) − g − 5, because the companion count ack(11, g+d+5) never exceeds its threshold ack(18, g+5). This voids an earlier "finitely many exceptional fibres" statement over Q: the set is empty. Over multiquadratic fields of huge degree the clause has content. The non-sharp count's bound is not primitive recursive and is redundant. A Grzegorczyk placement of every curve constant shows that, for fixed genus and degree, all derived curve algorithms are elementary. Informal, not independently audited.
<!-- uniform-mordell-count-clauses-vacuity-and-hierarchy-placement:end -->


<!-- multiple-reachability-manin-crossover-index:start -->
- **[MultipleReachabilityManinCrossoverIndex](MultipleReachabilityManinCrossoverIndex/)**: index of eleven packages crossing Goel's multiple reachability theorems (Hexagon 2612.00955) with our decidability and transcendence results. Highlights: Question 8.1(3) solved (MR_∞ decidable at argument rank ≤ 1, any modulus rank); MR_9 undecidable in dimension 9 with fixed hyperplanes; OMR/MR are the positive existential theory of the real field with an orbit, whose full theory is decidable exactly for one scale with torsion arguments (unconditionally) and otherwise defines Z; the open cells 8.1(1),(2) contain explicit transcendence hinges (1/log 2, 1/log 3, 1/log 5 independence; θ/π ∉ Q + Q·log 3/log 2), vanish over C, and move to dimension 2 over Q_p. Informal, not independently audited.
<!-- multiple-reachability-manin-crossover-index:end -->


<!-- mazur-finiteness-on-varieties-of-general-type:start -->
- [MazurFinitenessOnVarietiesOfGeneralType](MazurFinitenessOnVarietiesOfGeneralType/): Mazur's finiteness property (finitely many components of the real closure of X(Q)) stays Σ⁰₃-complete on varieties of general type, unconditionally, via a double cover of X × (Fermat quartic) branched along its four rational points, which copies rational points and their real closure exactly. Given the announced Bombieri–Lang statement with explicit constants (statement 26, ack(19)), general-type (n+1)-folds are exactly as hard as projective schemes of dimension ≤ n, surfaces of general type are Mazur-finite with c computable from genus-one and Mordell–Weil oracles, and the reduction is in Grzegorczyk class E^19. Informal, not independently audited.
<!-- mazur-finiteness-on-varieties-of-general-type:end -->


<!-- rational-points-concentrate-on-arithmetically-special-varieties:start -->
- [RationalPointsConcentrateOnArithmeticallySpecialVarieties](RationalPointsConcentrateOnArithmeticallySpecialVarieties/): given the announced Vojta conjecture with truncated counting function (statement 24 of the 41 announced statements, Alpöge, Dec 2026), every component of the Zariski closure of the rational (or S-integral) points of a variety is "arithmetically special": no model fibration has an arithmetic orbifold base of general type. This equals Campana-special in dimension ≤ 2, and an explicit local model shows the gap in higher dimension. Consequences: every Diophantine definition of Z over Q carries its integers on a log a-special component of dimension ≥ 2 (the dimension bound is unconditional); Mazur's real-topology conjecture fails for some a-special variety with dense rational points; a statement-by-statement table shows that the 41 statements stop exactly at a-special varieties. Informal, not independently audited.
<!-- rational-points-concentrate-on-arithmetically-special-varieties:end -->


<!-- four-term-diagonal-equations-and-binary-injectivity-in-np:start -->
**[FourTermDiagonalEquationsAndBinaryInjectivityInNP](FourTermDiagonalEquationsAndBinaryInjectivityInNP/)** (informal, not independently audited; given the 41 announced statements of Alpöge, Dec 2026, proofs not public: statements 35 and 36). The announced four-term height bound has a fixed Ackermann row (13) and is linear in the coefficient data. So the variable-exponent equation c₁x₁^N + … + c₄x₄^N = 0 (N ≥ 7, N ≠ 8, coefficients in the input) is in NP over ℚ and over every fixed-degree number field. The three-term generalised Fermat equation with a variable exponent is in NP. Counting solutions is a #P function. With the degree in the input, the problem lies in the Grzegorczyk class E^13. Injectivity of x^n + c y^n on ℚ² is in coNP, for each odd n ≥ 7 and for all of them at once, with the exceptions c ∈ {±2, ±1/2} and c an n-th power. For c = 3, every odd n ≥ 7 is decided by a finite search and n ≥ tower(6, 421) by statement 36, leaving only n = 5. Statement 36 is not a quantitative consequence of 35.
<!-- four-term-diagonal-equations-and-binary-injectivity-in-np:end -->


<!-- announced-erhand-the-randomised-steps-of-recent-packages:start -->
**[AnnouncedERHAndTheRandomisedStepsOfRecentPackages](AnnouncedERHAndTheRandomisedStepsOfRecentPackages/)** (informal, not independently audited; given the 41 announced statements of Alpöge, Dec 2026, proofs not public: statement 1 only). Brings the repository's GRH ledger up to date with the tensor-isomorphism, concurrence-wall and Hexagon-crossover packages. Global special-linear tensor isomorphism over number fields needs Chebotarev in a non-abelian Kummer field, so it needs the announced ERH, not the Lean-verified Dirichlet GRH. Given the announced ERH it holds, and its place selection becomes deterministic, by enumerating all degree-1 primes up to an explicit polynomial bound. Power nonresidues for Kummer representatives become deterministic. The concurrence wall over ℂ is in AM ⊆ Π₂^p. Erdős–Straus inputs and finite-field factoring gain nothing beyond Dirichlet GRH: factoring stays quasi-polynomial. Identity-testing and group-sampling randomness is untouched. A one-line rule says which randomised steps the announced ERH derandomises.
<!-- announced-erhand-the-randomised-steps-of-recent-packages:end -->


<!-- all-announced-statements-assumed-manin-programme-index:start -->
**[AllAnnouncedStatementsAssumedManinProgrammeIndex](AllAnnouncedStatementsAssumedManinProgrammeIndex/)** (informal, not independently audited; given the 41 announced statements of Alpöge, Dec 2026, proofs not public). Index of ten packages that use the explicit constants of the announced statements. It contains a ranking table and two complexity maps: one places every announced constant in the Grzegorczyk hierarchy (towers are elementary; fixed Ackermann rows 6 to 32; the one non-primitive-recursive bound, statement 22, is redundant), and one gives upper and lower bounds for the programme's decision problems. Every derivable procedure lies in E^32, and in ELEMENTARY for fixed genus or dimension. The only natural problem left non-elementary is non-elementary for logical reasons. The frontier: decidable with explicit class on hyperbolic, general-type, S-unit and Frobenius-certified geometry; rational points concentrate on arithmetically special varieties; no arithmetical tier moves, and Mazur finiteness stays Σ⁰₃-complete even on general type. Open: special varieties, ranks, Schanuel, lower bounds.
<!-- all-announced-statements-assumed-manin-programme-index:end -->


<!-- genus-one-torsors-give-square-zero-classes-in-the-grothendieck-ring:start -->
### GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing
Over a field k of characteristic 0, let ξ be an element of order n of the Weil–Châtelet group of an elliptic curve E, and let u be prime to n. Twisting the E²-action by an SL₂(ℤ) matrix gives C_ξ × E ≅ C_{uξ} × E, and x = [C_ξ] − [C_{uξ}] then satisfies x² = 0 and [E]x = 0. Moreover x ∉ (𝕃) exactly when uξ ∉ Aut(E)ξ; for j ≠ 0, 1728 this first happens at n = 5, u = 2. So K₀(Var_k) has nilpotents supported on curves over every finitely generated field of characteristic 0, every p-adic field, and ℂ(t). This answers in dimension 1 the question left open in GrothendieckRingNilradical (nilpotents in dimension ≤ 3), for non-closed fields. Products of torsors are classified in K₀ by GLₙ(End E)-orbits, which extends Kollár's theorem on conics. The local–global kernel Ш_K₀(k) of K₀ over a number field contains Ш(E)/Aut(E) for every E. It has infinite rank over ℚ unconditionally (Selmer's cubic), and contains square-zero, 𝕃-annihilated elements coming from Ш[5] (Lin–Shinder 𝕃-links). Informal, not independently audited. [Package](GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing/)
<!-- genus-one-torsors-give-square-zero-classes-in-the-grothendieck-ring:end -->


<!-- plane-cubics-carry-no-concurrence-wall:start -->
### PlaneCubicsCarryNoConcurrenceWall
Desargues' Δ = 3 theorem makes faithful point–line realisability in P²(K) as hard as the existential theory of K already at point-degree 3, so it is undecidable over ℚ. If every point must lie on a fixed elliptic curve E, the wall disappears at every degree. Three distinct points are collinear iff P + Q + R = 0, so realisability is a 3-term linear system with disequations over E(K) ≅ T ⊕ ℤ^r. It depends only on (T, [r > 0]), is in NP for fixed E, and is in P for T ∈ {0, ℤ/2}. A fixed 18-point scheme (labels ±1..±9, lines the zero-sum triples) is realisable on E(ℚ) iff rank E(ℚ) > 0, by Mazur's bound. So the uniform problem over ℚ is Turing-equivalent to rank positivity, and it is decided by one algorithm on every curve with rank > 0 or L(E, 1) ≠ 0. Nodal, cuspidal and reducible cubics give K^×, K⁺, Menelaus and additive frames, which completes the "abelian row": schemes on any plane cubic are linear algebra over its group. Informal, not independently audited. [Package](PlaneCubicsCarryNoConcurrenceWall/)
<!-- plane-cubics-carry-no-concurrence-wall:end -->


<!-- elliptic-skolem-problem-meets-elliptic-schanuel:start -->
**[EllipticSkolemProblemMeetsEllipticSchanuel](EllipticSkolemProblemMeetsEllipticSchanuel/)** (informal, not independently audited; Theorem 4 conditional). The elliptic Skolem problem asks: given a product A of elliptic curves over a number field, P ∈ A(K) and a subvariety V, is nP ∈ V for some n ≥ 0? Unconditionally: the infinite part of the zero set is {n : nP + B ⊆ V} (B the identity component of the closure of ℤP), which is computable, so infinitude is decidable. The problem is decidable when the orbit dimension is ≤ 1, when V meets the orbit cosets in finitely many points, and in a height-dominance case, the elliptic analogue of a dominant root, with an explicit bound n² ≤ C/2δ. A Strassmann bound on the exceptional set is computable. Conditionally, the two-sided problem is decidable under a cyclic adelic Mordell–Lang principle (the elliptic Skolem conjecture). The one-sided problem and the full zero set are decidable under that principle plus homogeneous independence of p-adic elliptic logarithms. This is the elliptic analogue of "Skolem meets Schanuel"; certificates verify unconditionally. The announced effective Faltings-cosets statement (Alpöge 2026) gives decidability by a different route (EffectiveMordellLangForFinitelyGeneratedGroups). Open: orbit dimension 2 (genus ≥ 2 curves in abelian surfaces meeting a dense cyclic group).
<!-- elliptic-skolem-problem-meets-elliptic-schanuel:end -->


<!-- reachability-for-translations-on-products-of-elliptic-curves:start -->
**[ReachabilityForTranslationsOnProductsOfEllipticCurves](ReachabilityForTranslationsOnProductsOfEllipticCurves/)** (informal, not independently audited). This package transfers multiple reachability (Goel, Hexagon 2612.00955) from linear maps to translations x ↦ x + R on products of real elliptic curves, with semialgebraic targets. Results:
- **Real relations.** Inside one real isogeny class, every real relation among normalised elliptic logarithms u_i/ω_i is algebraic, so orbit closures are computable unconditionally. The same holds for one CM class over ℂ, by Masser and Wüstholz.
- **Infinitely many visits.** MR_∞ is then decidable.
- **Finite visits.** MR_1, MR_m and OMR_m are Turing-equivalent to locating zeros in the elliptic Skolem problem. There is no Jordan-block universality, because Faltings' theorem forces visit sets to be progressions plus a finite set.
- **Two classes.** Across two non-isogenous classes, the problem hinges on an elliptic four-exponentials statement, a·u_1ω_2 + b·u_2ω_1 ≠ c·ω_1ω_2 (the cyclic case of Waldschmidt's density question). This statement is equivalent to all open-target MR_∞ instances being positive, and it follows from the Grothendieck–André period conjecture.
- **Multiplication by 2.** On E(ℝ)°, [2] is the binary shift on u/ω. Reachability to arcs between 2^k-torsion points is exactly the occurrence of digit blocks in an elliptic-logarithm ratio.
<!-- reachability-for-translations-on-products-of-elliptic-curves:end -->


<!-- the-birch-swinnerton-dyer-conjecture-is-pi-one:start -->
**[TheBirchSwinnertonDyerConjectureIsPiOne](TheBirchSwinnertonDyerConjectureIsPiOne/)**: the full Birch–Swinnerton-Dyer conjecture over Q (rank = analytic rank, Sha finite, leading-coefficient formula) is equivalent to a Π⁰₁ sentence, like the Riemann hypothesis. The set of curves failing BSD is computably enumerable, so a counterexample has a finite certificate. By Bhargava–Burungale, BSD is equivalent to the nonexistence of rational zeros of one explicit polynomial. The mechanism is self-bounding: with #Sha ≥ 1, the formula gives a computable regulator upper bound (a bounded search for generators) and, with an effective height gap, a computable lower bound for the first non-vanishing L-derivative (a decision procedure for the analytic rank). Weak BSD alone stays Π⁰₂ (its half rank ≤ ord is Π⁰₁), and Sha-finiteness alone stays Π⁰₃. Over global function fields, BSD for a given curve is decidable. Informal, not independently audited; uses cited effectivity facts (modularity and L-derivatives, Silverman's height-difference bound, n-descent, Kato–Trihan).
<!-- the-birch-swinnerton-dyer-conjecture-is-pi-one:end -->


<!-- ranks-over-infinite-algebraic-extensions-and-elliptic-tiers:start -->
**[RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers](RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers/)**: for every elliptic curve E/Q and computable algebraic extensions K of Q, "rank E(K) finite", "E(K)_tors finite" and "E(K) finitely generated" are Σ⁰₂-complete, and Diophantine stability E(K) = E(Q) is Π⁰₁-complete. Completeness holds already on explicit multiquadratic towers, built from the twists d = squarefree part of f(t), each carrying the non-torsion point with x = t, and on ℓ-power division towers. Over Q itself the package gives a ledger of tiers for the standard predicates (rank, generators, analytic rank, Sha, integral points, isogeny), with the barrier that under finiteness of Sha every rank predicate over every number field is decidable. Hardness for elliptic curves lives in the field, never in the curve. Informal, not independently audited.
<!-- ranks-over-infinite-algebraic-extensions-and-elliptic-tiers:end -->


<!-- hilbert-tenth-problem-for-addition-and-an-elliptic-curve:start -->
**[HilbertTenthProblemForAdditionAndAnEllipticCurve](HilbertTenthProblemForAdditionAndAnEllipticCurve/)**: Hilbert's tenth problem for (K; +, 0, 1, Γ), with Γ the K-points of one affine plane curve, follows a genus law. For a parabola or a split hyperbola, multiplication is positive-existentially definable, so the problem is H10(K) and undecidable over Q and totally real fields (Bhargava–Burungale). For an elliptic curve E, every Diophantine set is a linear image of a finite union of cosets in E(K)^n (Faltings). The problem is decidable for rank 0, and relative to Mordell–Weil generators given the announced effective Faltings statement with cosets. For genus at least 2 the curve contributes finitely many points. Multiplication does survive on curve-like sets, e.g. x(P)x(P+T) is linear in x(P), x(P+T) for a 2-torsion point T. Whether Z is Diophantine in (Q; +, Γ_E) is open and reduces to a gcd/Vojta-type integrality question. Informal, not independently audited.
<!-- hilbert-tenth-problem-for-addition-and-an-elliptic-curve:end -->


<!-- tamagawa-quality-of-elliptic-curves-and-the-five-torsion-family:start -->
**[TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily](TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily/)**: The curves y² + (B−A)xy − AB²y = x³ − ABx² (coprime squarefree A, B, A ≢ 3B mod 5) are semistable with conductor rad(AB(A²−11AB−B²)), a rational 5-torsion point and split I₅ at every prime of AB. Splitting the primes up to y between A and B gives limsup log τ·log log N/log N ≥ (log 5)/2 ≈ 0.805 unconditionally. This improves the earlier log 2 and answers de Weger's request (arXiv 2301.03050) for a positive lower bound on the limsup of the Tamagawa quality. Given the announced Szpiro inequality the limsup lies in [(log 5)/2, log 6], so Pasten's conjectured bound (7/3)·log 3 holds. Euler numbers and Shioda–Tate show that no one-parameter family specialised along two smooth axes can exceed log 56/5 ≈ 0.8051, and none of integral weight can exceed (log 5)/2. Informal, not independently audited.
<!-- tamagawa-quality-of-elliptic-curves-and-the-five-torsion-family:end -->


<!-- lang-height-lower-bound-for-elliptic-curves-under-the-announced-statements:start -->
**[LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements](LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements/)**: Lang's lower bound for canonical heights on elliptic curves, through both announced routes (Alpöge, Dec 2026; proofs not public).

- The announced Lang–Silverman statement at genus 1 gives ĥ(P) ≥ max{1, log rad N(f), h_F}/(3(2d)^{ack(32,1)}) over every field of degree d. The constant is independent of the field discriminant and polynomial in d.
- Over Q, the announced Szpiro inequality with Petsche's polynomial bounds gives σ_E ≤ 11·2^{2^150} for every E/Q and an absolute constant: ĥ(P) ≥ 2^{-2^153}·log|Δ_E|.
- Over K, it gives Lang with c(K)^{-1} polynomial in log|D_K|.
- Consequences: a uniform count #{ĥ ≤ T} ≤ 16(1 + 2^{2^152+1}√(T/log N))^r for every E/Q, so the announced lattice-count clause holds over Q in all ranks.
- Correction: that clause is not a packing consequence of the height gap when the rank exceeds log₂ B. In that range the implication would force lattice packing densities below B·2^{-r}, which is an open problem.

Informal, not independently audited.
<!-- lang-height-lower-bound-for-elliptic-curves-under-the-announced-statements:end -->


<!-- elliptic-curves-across-the-manin-programme-index:start -->
### EllipticCurvesAcrossTheManinProgrammeIndex
Index of a systematic transfer of the Manin programme's result families to elliptic curves: decidability tiers and H10, Manin counting and the announced statements, transcendence and reachability, function fields, Hodge, K₀ and local–global. It has nine packages and a transfer table with a row per family, each marked new, known, fails or open. Top results: genus-one torsors give square-zero classes in K₀(Var_k) in dimension 1 over every finitely generated field of characteristic 0, and Ш(E) embeds in the local–global kernel of K₀ (6.5); full BSD over ℚ is a Π⁰₁ statement (5.5); point–line configurations on a cubic carry no Desargues wall, and the uniform problem is equivalent to rank positivity (5); limsup Tamagawa quality ≥ (log 5)/2 unconditionally (5); and elliptic Skolem (5). Unified statement: an elliptic curve contributes one moving invariant, its Mordell–Weil group (over ℂ(t), the Picard number). Undecidability enters only through the field or by leaving the curve. The curve carries more only through its Weil–Châtelet group (K₀ nilpotents) and its period lattice (reachability ⟺ elliptic four exponentials). Informal, not independently audited. [Package](EllipticCurvesAcrossTheManinProgrammeIndex/)
<!-- elliptic-curves-across-the-manin-programme-index:end -->


<!-- literal-ring-coefficients-parameter-free:start -->
**[LiteralRingCoefficientsParameterFree](LiteralRingCoefficientsParameterFree/)**: Manin's Remark 7.10(1) read literally (unknowns in a ring R, integer coefficients and constants) is parameter-free Hilbert's tenth problem over R. For p = 1 over any domain it is equivalent to it; in characteristic p it depends only on the perfect closure. For F_p[x,1/(x^p-x)] the endomorphisms are PGL_2(F_p) times Frobenius, so the open subcase is exactly H10 over the perfect closure with the constant x (still open). Over the same ring the F_{p^2} multiplication map is decidable although its image is infinite. Rigid rings such as Z[x,1/(x^2-x)] (endomorphisms = S_3, no Z-point) are undecidable via Koymans-Pagano. Informal, not independently audited.
<!-- literal-ring-coefficients-parameter-free:end -->


<!-- manin-bilinear-base-ring-table:start -->
**[ManinBilinearBaseRingTable](ManinBilinearBaseRingTable/)**: Manin's Conjecture 7.2 base ring by base ring. Undecidable for every nonzero B over Z, Z[1/N], O_{K,S}, and with integer unknowns but real or complex data. Decidable for every B over Z_p, Q_p, R, C, Q-bar, all algebraic integers and finite rings, and over F_p[t] with constants in F_p. Over F_p[t] with polynomial constants it is undecidable iff B mod p is nonzero. Over Q it is undecidable for p = 1 and rank-one slices (Bhargava-Burungale). For number-ring multiplication laws it is exactly H10(K), so the conjecture over Q for all B is equivalent (one direction a sketch) to H10 being undecidable over every number field. Informal, not independently audited.
<!-- manin-bilinear-base-ring-table:end -->


<!-- bilinear-corners-and-centroid-obstruction:start -->
**[BilinearCornersAndCentroidObstruction](BilinearCornersAndCentroidObstruction/)**: intrinsic form of Manin's two explicit cases of Conjecture 7.2. Proposition 7.7 holds iff B ⊗ Q has a rank-one slice in the output slot; then Q-DIFF embeds with the same number of unknown pairs and rows, so at most rho_1 (cited <= 2002) pairs suffice uniformly in m, n, p. Remark 7.10(2) holds iff there is a rank-one pair of input slices. Remark 7.11 made precise: if B is K-bilinear for a number field K of degree d >= 2 (all number-ring multiplication laws, including CP^2#CP^2), every slice rank is divisible by d, so neither explicit embedding exists. Informal, not independently audited.
<!-- bilinear-corners-and-centroid-obstruction:end -->


<!-- manin-theorem-aeffective-bounds:start -->
- [Explicit multipliers for Manin's Theorem A algorithm, and two corrections to its §6](ManinTheoremAEffectiveBounds/README.md). Addresses Manin's §1.3 remark that the searches of his §6.2 have no a priori bound. A convolution-power argument makes Lemmas 3.3, 3.5 and 3.6 effective for pairs (H,o) × (U,V): (χ_s × id)* kills a class of order N in degree k for s = σ(N,k−1)σ(τ(A),k) ≤ N^{O(log k)}. Lemma 3.6(iii) holds with s = r^{⌊k/2⌋} times torsion killers, without the false Lemma 3.4. BU shows the logarithmic factor is needed. Each searched integer q₀,…,q₄ gets an explicit value, given by exponents of named finite groups, with r_d ≤ E². Two corrections: the coset set of §6.3 (arXiv v3) lies in a single orbit, so the printed algorithm can miss orbits, already for [S², S² ∪_{3η} e⁴]; and the homotopies in (4.2) and (4.3) must be relative to o × Y_d. Informal, not independently audited.
<!-- manin-theorem-aeffective-bounds:end -->


<!-- manin-theorem-acomplexity:start -->
- [The complexity of Manin's Theorem A: NP for fixed dimension, and no polynomial-time computation of [X,Y]^f](ManinTheoremAComplexity/README.md). Answers Manin's §1.3 question on the run time of Theorem A. Deciding extension for cd ≤ d+1 is in P for d = 2 and NP-complete for every fixed d ≥ 3. Membership holds uniformly with Y as input: the certificate is a coset representative below r_d together with a lift through the finite-fibre Moore–Postnikov tower of v_d. This is modulo a stated polynomial-time hypothesis on the effective-homology constructions of Čadek et al. For the 3-cell rationally contractible target M(Z/3,2), extension from 4-dimensional pairs is exactly 3-colourability, with realized classes in H²(X;F₃) in bijection with colourings. So computing [X,Y]^f for cd ≤ d, fixed Y and fixed d ≥ 4, is not polynomial in any format that reveals emptiness unless P = NP, and counting the realized classes is #P-hard. The stable-range polynomiality of Čadek et al. therefore fails in Manin's range, even in Brown's rationally trivial case. Manin's algorithm with explicit multipliers runs in time 2^{O(|X|)} for fixed Y, matching the known 2^{Ω(|X|)} output size. Informal, not independently audited.
<!-- manin-theorem-acomplexity:end -->


<!-- whitehead-pairing-realisation:start -->
- [WhiteheadPairingRealisation](WhiteheadPairingRealisation/README.md): every nonzero integral bilinear map B is exactly the first Whitehead pairing of an explicit 8-dimensional finite complex (cells in degrees 3, 5, 6, 7, 8) and of a closed smooth simply connected manifold in every dimension at least 16, with extension problems preserved. For every order O of every number field this gives explicit targets whose extension problem is Hilbert's tenth problem over O (Manin, arXiv:2007.10632, end of Section 8 and Remark 7.11). Also: once Conjecture 7.2 is known, extension into any non-H target is many-one equivalent to every Q-BLIN(B), so the degree is no invariant of B; a frame argument shows coefficient-preserving equivalence recovers B up to rational equivalence. Informal, not independently audited.
<!-- whitehead-pairing-realisation:end -->


<!-- homogeneous-space-whitehead-pairings:start -->
- [HomogeneousSpaceWhiteheadPairings](HomogeneousSpaceWhiteheadPairings/README.md): which bilinear maps are first Whitehead pairings of compact homogeneous spaces (Manin, arXiv:2007.10632, Section 8). Pairings of G/H are always even-degree and symmetric. In bidegree (2,2), torus quotients G/T realise exactly the spans of positive semidefinite forms containing a positive definite one, and quotients by T x SU(2)^p realise every symmetric span. Consequence: the multiplication of an order in a number field K is the first pairing of a torus quotient if and only if K is totally real (explicit 28-manifold (SU(4) x SU(4))/T^2 for Z[sqrt 2]), and of some G/(T x SU(2)^d) for every K (explicit 72-manifold for Z[i]). Informal, not independently audited.
<!-- homogeneous-space-whitehead-pairings:end -->


<!-- four-manifold-whitehead-rings:start -->
- [FourManifoldWhiteheadRings](FourManifoldWhiteheadRings/README.md): Poincare duality constraints on first Whitehead pairings (Manin, arXiv:2007.10632, Section 8 and Remark 7.11). If the first rational relation of a closed manifold lies in the top degree, its pairing is the graded-symmetric quotient modulo at most one further tensor; a number-ring multiplication can then occur only in degree at most 2. For highly connected 2a-manifolds the pairing is a ring multiplication exactly when b_a = 2: Z[i] for definite forms (CP2#CP2, HP2#HP2, OP2#OP2 only, by Hopf invariant one), Z x Z for S^a x S^a, Z[C_2] for CP2#-CP2; the pairing is a complete invariant of the form up to sign. So Manin's CP2#CP2 example has no generalisation of this natural kind to other number rings. Informal, not independently audited.
<!-- four-manifold-whitehead-rings:end -->


<!-- lie-group-bundle-classification-computable:start -->
- [LieGroupBundleClassificationComputable](LieGroupBundleClassificationComputable/README.md): Manin's Corollary 1.1 (arXiv:2007.10632, §1.1(e),(f)) without the hypothesis "BG has a computable representation". For every compact group K given as a tensor stabiliser in O(m), the orbit O(N)·(P₀, v) ≅ V_m(ℝ^N)/K is a computable semialgebraic finite model of BK, (N−m)-connected, simply connected for connected K. Hence principal G-bundles (G connected Lie) over a finite complex are classified in Theorem A format, extension from A to X and isomorphism are decidable, and the same holds for spin and metaplectic structures (Postnikov-fibre models) and oriented spherical fibrations (Manin–Weinberger models). For non-connected G (e.g. O(n)) extension is decidable by the virtually nilpotent theorem. Informal, not independently audited.
<!-- lie-group-bundle-classification-computable:end -->


<!-- complex-structure-existence-undecidable:start -->
- [ComplexStructureExistenceUndecidable](ComplexStructureExistenceUndecidable/README.md): classification of bundles with G-structure is computable (Manin §1.1(e)), but existence of a G-structure on a given bundle is not. Deciding whether an oriented real rank-4 vector bundle over a finite complex admits a complex structure is decidable in dimension ≤ 3 and c.e.-complete in dimension 4 (already for spin bundles ℝ ⊕ E₃ with e = 0 over wedges of 2-spheres with Whitehead-product 4-cells), and on closed simply connected q-manifolds for q ≥ 9; mechanism p₁ + 2e = c₁², reducing Q-SYM. In rank 2n the first non-affine relative-model degree is 4⌈n/2⌉ − 1; for n even the problem is c.e.-complete at dimension 2n (modulo the repository's Theorem F′); n odd open. Informal, not independently audited.
<!-- complex-structure-existence-undecidable:end -->


<!-- fibrewise-cross-effect-and-principal-base-change:start -->
- [FibrewiseCrossEffectAndPrincipalBaseChange](FibrewiseCrossEffectAndPrincipalBaseChange/README.md): Manin's guess (arXiv:2007.10632, §1.4) that fibrewise lifting becomes undecidable at d_f + 1 is false: the map E²³ → S⁴ (quaternionic Hopf bundle composed with an S¹¹-bundle over S⁷ × S⁵), with d_f = 11, is decidable in every dimension, and so is an infinite family over ℍP^k. Two general tools: a cross-effect test (if the second cross effect of the first nonlinear k-invariant under the fibrewise action vanishes rationally, lifting is decidable at cd ≤ d_f + 1) and a principal base-change theorem (lifting through ν∘p₂ with ν a principal SU(n)/Sp(n)-bundle and p₂ decidable is decidable under a rational vanishing condition). Conjecture: the threshold is governed by the first nonzero cross effect. Informal, not independently audited.
<!-- fibrewise-cross-effect-and-principal-base-change:end -->


<!-- manin-rational-homotopy-open-problems-index:start -->
**[ManinRationalHomotopyOpenProblemsIndex](ManinRationalHomotopyOpenProblemsIndex/)**: index of every open problem, question and hedged claim in F. Manin, "Rational homotopy type and computability" (arXiv:2007.10632), with section numbers and current status. Settled: the converse of Theorem A, nilpotent targets, the critical-dimension description, Conjecture 7.2, Denef-Lipshitz (Koymans-Pagano), the number-ring targets of §8, and errata to Lemma 3.4 and §6.3. Also: unconditional Corollary 1.1 for connected G, Theorem A complexity (NP-complete for fixed d ≥ 3), undecidable existence of complex structures. Still open: the twisted fibrewise hard side, the literal Remark 7.10(1) in characteristic p (H10 over a perfect closure), H10(K) for K not totally real (the same as Conjecture 7.2 over Q for B_{O_K}), and exact unknown counts. Includes a ranking of this series' packages.
<!-- manin-rational-homotopy-open-problems-index:end -->


<!-- rank-bounds-transfer-to-colouring-and-pure-pairs:start -->
- [RankBoundsTransferToColouringAndPurePairs](RankBoundsTransferToColouringAndPurePairs/) — any rank-to-protocol bound transfers losslessly to colouring, pure pairs and Fourier sparsity; with Hexagon 2612.01226, log χ(G) = O(r^{1/3} log⁷ r) for adjacency rank r
<!-- rank-bounds-transfer-to-colouring-and-pure-pairs:end -->


<!-- twist-universality-and-the-local-global-gap:start -->
**TwistUniversalityAndTheLocalGlobalGap** — For every c.e. set W there is one smooth projective variety X over ℚ with an involution whose quadratic twists X^(d) have a rational point exactly for d = p_n, n ∈ W (modulo Poonen's Theorem 1.3 and functorial resolution; affine version from Bhargava–Burungale alone). All twists are isomorphic over ℚ̄, so universality is invisible to every geometric invariant (Hodge numbers, motive, Néron–Severi, K₀(Var_ℚ̄)). Everywhere-local solubility of the twists is decidable, so the universal content sits in a Tate–Shafarevich set of twists that is Π⁰₁, infinite and not c.e. For abelian varieties and linear-group torsors the twist problem is rigid (decidable modulo finiteness of Ш, resp. classically). Informal, not independently audited.
<!-- twist-universality-and-the-local-global-gap:end -->


<!-- diophantine-exponent-questions-hierarchy-law:start -->
- [DiophantineExponentQuestionsHierarchyLaw](DiophantineExponentQuestionsHierarchyLaw/) — On computable reals irrationality is Pi02-complete, bad approximability Sigma02-complete, irrationality exponent two Pi03-complete; no Sigma02 certificate captures exponent two
<!-- diophantine-exponent-questions-hierarchy-law:end -->


<!-- no-loops-only-in-galois-twisted-components:start -->
- [NoLoopsOnlyInGaloisTwistedComponents](NoLoopsOnlyInGaloisTwistedComponents/) — Finite projective dimension kills the untwisted part of every simple self-extension over any field with separable endomorphism centre; strong no loop counterexamples (Hexagon 2612.01270) are exactly Galois-twisted and become oriented cycles over the algebraic closure.
<!-- no-loops-only-in-galois-twisted-components:end -->


<!-- linear-shadow-law-for-geometric-decision-problems:start -->
**LinearShadowLawForGeometricDecisionProblems** — One law for what reductions between geometry, arithmetic and logic preserve. An existence problem whose witnesses have a linear shadow (NS, Mordell–Weil/Selmer, Hodge/Tate classes, H¹ of linear groups) is rigid: decidable modulo the finiteness hypothesis of its upper certificates, with mind changes bounded by the rank. Non-linearisable witnesses over a field with Diophantine ℤ are universal, and the universality can be packed into one ℚ̄-isomorphism class (quadratic twists), so no reduction that factors through geometric or ℓ-adic data transports it. Base change to ℚ̄ is not the dividing line (Kim–Roush; twists of elliptic curves). New: under Tate, Noether–Lefschetz jump sets of a fixed family are decidable on algebraic points; [P] = [A] in K₀(Var_k) iff the torsor P has a point, so K₀ equality over ℚ decides genus-one points; KZ alone does not give Hodge dimensions (negative). Recovery table over 14 earlier local laws. Informal, not independently audited.
<!-- linear-shadow-law-for-geometric-decision-problems:end -->


<!-- qlegendre-formula-for-cyclotomic-content:start -->
- [QLegendreFormulaForCyclotomicContent](QLegendreFormulaForCyclotomicContent/) — Cyclotomic content along orders divisible by m saves M^2/(2 psi(m)); for prime powers it is a q-deformation of Legendre's formula, and the even content is a product of (-q;q) symbols
<!-- qlegendre-formula-for-cyclotomic-content:end -->


<!-- universality-ladder-and-the-independence-property:start -->
**UniversalityLadderAndTheIndependenceProperty** — Separates three meanings of "universal" used across the Manin / Hexagon laws: (U1) Σ⁰₁-complete existential diagram, (U2) one fixed existential gadget realising every c.e. set, (U3) Mnëv–Vakil geometric universality. (U2) forces the independence property, so no NIP structure (stable, o-minimal, Presburger, ordered abelian groups, p-adic and NIP henselian fields, free groups, open planes, bounded-degree structures) ever creates universality; with a definable pairing (U2) is exactly existential interpretation of arithmetic. (U1) is not structural: the rank-one group ℤ[1/p : p ∈ S] with constant 1 has existential theory ≡_T S (every Turing degree, Σ⁰₁-complete for a computable one-based example), and a NIP henselian field with one constant computes any given S. Murphy universality is field-relative: degree-3 realisability is (U2) iff the field is. Corrects the reading of the affine level in the existential trichotomy. Informal, not independently audited.
<!-- universality-ladder-and-the-independence-property:end -->


<!-- full-gate-law-for-existential-universality:start -->
### FullGateLawForExistentialUniversality
One law behind the product read-out, interface-degree, trap, two-key, ignition, unit and concurrence-wall laws: an existential problem is universal when its structure pp-interprets a full gate, i.e. a biadditive map of finitely generated groups with a value of infinite order together with the addition on all three sorts. Proved: gate implies Sigma_1-hardness and a fixed universal formula for every structure (via Manin 7.2); fixed universal formulas force the independence property, so no stable or o-minimal structure has one; full interfaces obey an exact dichotomy (gate versus semilinear, decidable). Recovers GMO Thm 1.1, class-two nilpotent universality, the trap law (now in every ring, any characteristic) and ignition depth 2 of (N,+,|). Necessity for partial (one-term) interfaces stays a conjecture. Informal, not independently audited.
<!-- full-gate-law-for-existential-universality:end -->


<!-- cancellation-absorption-order-ladder-for-feasible-problems:start -->
**CancellationAbsorptionOrderLadderForFeasibleProblems** — One ladder for the feasible side of the Manin programme, read off four ingredients of a format: cancellation (Mal'tsev, cosets), absorption (semilattice), order (box, weight-one element, definite real place) and interaction (a biadditive gate on an infinite read-out). Counting is in FP only with cancellation, and one non-rectangular two-port gate makes it #P-complete; boxed decision is in P iff the template is Taylor, and order makes it NP-complete; unboxed, interaction gives Σ⁰₁-completeness, which boxes cannot see. New: counting Clifford law (a finite commutative monoid has FP counting iff it is a group, so Clifford non-groups have P decision and #P-complete counting); in every finite ring, one-product systems are counting-hard while decision-easy over fields, and two-product systems are NP-complete over F₂; a box alone moves linear systems from P to NP-complete, refuting "decidability threshold boxed = NP threshold" over ℤ while "counting is one port lower" holds in Boolean and ring shadows. Corollary: point counts of binomial schemes over F_q are #P-complete although existence and torus counts are polynomial. Average-case rung stated as a conjecture (hardness only at cancellation plus order). Informal, not independently audited.
<!-- cancellation-absorption-order-ladder-for-feasible-problems:end -->


<!-- uniformization-flips-decidability-of-special-points:start -->
- [UniformizationFlipsDecidabilityOfSpecialPoints](UniformizationFlipsDecidabilityOfSpecialPoints/) — Upstairs CM sets (imaginary quadratic numbers, Siegel and K3 CM periods) have Sigma^0_1-complete existential theory; downstairs special sets are decidable exactly when Andre-Oort is effective.
<!-- uniformization-flips-decidability-of-special-points:end -->


<!-- effective-andre-oort-is-existential-decidability:start -->
- [EffectiveAndreOortIsExistentialDecidability](EffectiveAndreOortIsExistentialDecidability/) — For every Andre-Oort setting, deciding equations in special points is equivalent to computing special closures (and to a computable complexity bound); instances for A_g, K3 moduli, Hecke orbits and Picard-jump loci.
<!-- effective-andre-oort-is-existential-decidability:end -->


<!-- uniform-cyclic-isogeny-degrees-over-fields-of-bounded-degree:start -->
- [UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree](UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree/): given the announced Serre uniformity (statement 33) and the announced uniform Mordell count (statement 23) jointly, there is an explicit N_0(d), in Grzegorczyk class E^11, such that no non-CM elliptic curve over any number field of degree ≤ d has a rational cyclic N-isogeny unless N divides N_0(d). Serre uniformity bounds the prime support; a chain of ℓ-isogenies gives many distinct points on one fixed X_0(ℓ^j) and the uniform count bounds the exponents. Consequences: non-cuspidal points of degree ≤ d on X_0(N) are CM for N ∤ N_0(d); height-free isogeny estimate and uniformly bounded K-isogeny classes. Closes the prime-power question left by UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity. Informal, not independently audited.
<!-- uniform-cyclic-isogeny-degrees-over-fields-of-bounded-degree:end -->


<!-- rectangularity-obstruction-across-decidability-counting-and-geometry:start -->
**RectangularityObstructionAcrossDecidabilityCountingAndGeometry** — One property under three laws of the Manin / Hexagon programme: rectangularity of pp-definable relations (a Mal'tsev polymorphism; witness sets are heaps, i.e. torsors). Rectangular structures are never programmable — any two sections of a pp-formula are equal or disjoint — whatever the degree of their pp-theory (ℤ[1/p : p ∈ S] is rectangular with Σ⁰₁-complete pp-theory). Any nonzero product (ring multiplication, a non-abelian commutator, even a torsion-valued gate) breaks rectangularity. Programmable ⇒ non-rectangular and IP, two independent necessary conditions, neither sufficient ((ℤ, +, |) is IP, non-rectangular, decidable). For finite templates the same property is the counting line (Bulatov–Dalmau, Bulatov, Dyer–Richerby). Places the linear-shadow law's rigid side and Clifford/stabiliser simulability on the rectangular rung. Informal, not independently audited.
<!-- rectangularity-obstruction-across-decidability-counting-and-geometry:end -->


<!-- two-unknown-equations-along-the-subring-axis:start -->
**TwoUnknownEquationsAlongTheSubringAxis**: places two-unknown Hilbert's tenth problem on the axis of subrings Z[1/S] of Q. Given the announced effective Mordell/Siegel statement (Alpöge, Dec 2026; proofs not public), D_2(Z[1/S]) is decidable for every finite S, while over every semilocal ring Z_(T) it is Turing-equivalent to computing Mordell-Weil ranks, exactly as over Q. The lower bound RANK <=_T D_2(Z_(T)) is unconditional (2-descent plus 2^|T| SL_2(Z) charts making every rational point T-integral), and a p-adic closure lemma decides open conditions on finitely generated subgroups of E(Q). The two-unknown boundary sits between finite and cofinite S, like the unit scale set of the flip laws. Informal, not independently audited.
<!-- two-unknown-equations-along-the-subring-axis:end -->


<!-- cup-product-gates-on-three-manifolds:start -->
### CupProductGatesOnThreeManifolds
A topological test of the full-gate law. For a closed oriented 3-manifold M, prescribing triple cup products of unknown degree-1 classes is universal (one fixed table realises every c.e. set) iff the triple-product form is nonzero; on the 3-torus one fixed table of 3x3 determinants of unknown integer vectors is universal, while prescribed cross products (cup products into H^2, i.e. commutator values in free class-two nilpotent groups) are decidable on every torus. Tools: every integer vector is a cross product, and a nondecomposable 3-form has a contraction of rank at least 4. Also: the Diophantine problem of the reduced integral cohomology ring of a finite complex is decidable iff rational cup products vanish, so a closed orientable manifold has it decidable iff it is a rational homology sphere (special case of Garreta-Miasnikov-Ovchinnikov). Informal, not independently audited.
<!-- cup-product-gates-on-three-manifolds:end -->


<!-- one-term-bilinear-systems-separate-counting-from-decision:start -->
**OneTermBilinearSystemsSeparateCountingFromDecision** — The one-term column of Manin's bilinear systems on the feasible side. For every nonzero integral bilinear map B and every constant box, counting solutions of homogeneous one-term systems B(u_i, v_j) = 0 is #P-complete although they are always solvable (Bulatov–Dalmau criterion: the zero relation of B is not rectangular); for rank-one B one-term systems are decided in polynomial time in a value box, while for d·uv two terms per row already give NP-completeness on [0, 1] (parsimonious, via Schaefer). So the counting threshold is exactly one port below the decision threshold, and the unboxed rank law runs the other way. Modular counts are governed by symmetries: any finite group of isometries of B preserving the box and fixing no nonzero vector forces every box count to be ≡ [right side 0] modulo its order (mod 2 for symmetric boxes, recovering the parity obstruction; mod 4 over ℤ[i]; mod 6 over ℤ[ω]; mod 120 for E₈ with ball regions via unit icosians), giving congruences for realisations of intersection tables on 4-manifolds; without symmetry ([0, 1], d·uv) counts are parsimonious and Mod_p-hard for every p. Informal, not independently audited.
<!-- one-term-bilinear-systems-separate-counting-from-decision:end -->


<!-- new-hexagon-works-general-laws-index:start -->
- [NewHexagonWorksGeneralLawsIndex](NewHexagonWorksGeneralLawsIndex/) — ranked index of six general laws from Hexagon 2612.01193–01270: uniformization flips decidability of special points (6.5), effective André–Oort = existential decidability (5.5), rank bounds transfer to colouring and pure pairs (5.5)
<!-- new-hexagon-works-general-laws-index:end -->


<!-- bounded-degree-hecke-orbits-and-special-closures-in-modular-products:start -->
- [BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts](BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts/): given the announced Serre uniformity (33) and uniform Mordell count (23) jointly, through UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree: the points of degree ≤ d in the Hecke orbit of any non-CM j_0 number at most I(d), uniformly in j_0; every point of Y(1)^n of degree ≤ d has its special closure in an explicit finite list S(n, d), computable given ERH; a Hodge-generic curve in Y(1)^n has at most (n−1)(Σδ_i)I(d) + (Σδ_i)#CM(d) points of degree ≤ d on special subvarieties. These are typical intersections, which Zilber–Pink never makes finite (an explicit infinite example is given). Together with the announced Zilber–Pink counts for atypical points, this gives the complete bounded-degree picture on curves in Y(1)^n. Informal, not independently audited.
<!-- bounded-degree-hecke-orbits-and-special-closures-in-modular-products:end -->


<!-- fundamental-laws-of-the-manin-programme-index:start -->
**FundamentalLawsOfTheManinProgrammeIndex** — Index and synthesis of eight packages that replace the local laws of the Manin / Hexagon programme by four laws. (I) Full-gate law (FullGateLawForExistentialUniversality `c6bfacb`, CupProductGatesOnThreeManifolds `14f0658`): pp-interpreting a biadditive map of infinite order on finitely generated groups makes any structure programmable; exact dichotomy for full interfaces; triple cup products on 3-manifolds universal iff nonzero. (II) Feasible ladder (CancellationAbsorptionOrderLadderForFeasibleProblems `b067a0c`, OneTermBilinearSystemsSeparateCountingFromDecision `4439f18`): cancellation / absorption / order / interaction decide FP / P / NP-c / Σ⁰₁; boxes create order. (III) Linear-shadow law (LinearShadowLawForGeometricDecisionProblems `b488373`, TwistUniversalityAndTheLocalGlobalGap `1191b8a`): linearisable witnesses rigid modulo Tate/Ш; quadratic twists of one variety over ℚ realise every c.e. set. (IV) Rectangularity and independence (RectangularityObstructionAcrossDecidabilityCountingAndGeometry `df30ecf`, UniversalityLadderAndTheIndependenceProperty `a1d0688`): programmable ⇒ non-rectangular and IP; Σ⁰₁-completeness is not structural. Recovery table of about 30 local laws, 9 refuted or restricted candidates, consequences in topology, arithmetic geometry, valuation theory and group theory. Verdict: Laws I–III pass the not-a-renaming test in their proved parts; Law IV is a correct common frame with short theorems; no single law above all three was proved. Informal, not independently audited.
<!-- fundamental-laws-of-the-manin-programme-index:end -->


<!-- low-degree-points-counted-by-field-discriminant:start -->
**LowDegreePointsCountedByFieldDiscriminant**: given two announced Alpöge statements used jointly (Dec 2026; proofs not public), the uniform Mordell count (#C(K) <= ack(11, g+[K:Q]+5)) and the Linnik-Malle-type field counts with exponent 1+epsilon, the number of degree-d points on any genus g >= 2 curve over Q with field discriminant <= X is at most G(g,d)C(d,eps)X^{1+eps}, uniformly in the curve; neither statement alone gives a uniform exponent. Variants: Malle index, exact discriminant, unramified outside S. Pointed Shafarevich sets (curve with good reduction outside S plus point unramified outside S) are polynomial in N_S, and N_S^eps on the hyperelliptic locus. For y^2 = F(x): x-quadratic points between X^{1/(g+1)} (unconditional) and X^{1/(g-1)+eps} (given abc). Informal, not independently audited.
<!-- low-degree-points-counted-by-field-discriminant:end -->


<!-- fixed-order-skolem-is-in-polynomial-time-under-announced-subspace:start -->
- [FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace](FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace/) — Given the announced effective Subspace theorem (statement 13), integer recurrences obey a linear zero law: outside vanishing residue classes and at most N−1 polynomial zeros, every zero is O_N(log M). Hence the Skolem problem at every fixed order is in deterministic polynomial time (was coRP), Skolem with the order in the input is in EXPSPACE (was 7-EXPTIME), and statement 13 implies both Skolem clauses of statement 40. Sharp-shape examples unconditional. Informal, not independently audited.
<!-- fixed-order-skolem-is-in-polynomial-time-under-announced-subspace:end -->


<!-- prime-power-level-galois-images-and-atkin-lehner-quotients-uniformly:start -->
- [PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly](PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly/): given the announced Serre uniformity (33) and uniform Mordell count (23) jointly: for non-CM elliptic curves over fields of degree ≤ d, Borel, split Cartan and normaliser-of-split-Cartan levels ℓ^k are bounded via N_0(d) and N_0(2d). A split Cartan structure is turned into an explicit cyclic ℓ^{2k}-isogeny. Consequences: X_split(ℓ^k), X_split^+(ℓ^k) and X_0^+(N) have no non-CM non-cuspidal points of degree ≤ d outside explicit levels, and over Q the set of exceptional levels of X_0^+(N), composite N included, is finite. An unconditional proposition shows why the joint method stops at non-split and ramified Cartan levels for small ℓ. Informal, not independently audited.
<!-- prime-power-level-galois-images-and-atkin-lehner-quotients-uniformly:end -->


<!-- exponential-unit-systems-are-npcomplete-over-every-ring-of-sintegers:start -->
- [ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers](ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers/) — Given the announced effective Subspace theorem (statement 13), systems of linear and multiplicative equations in S-units (the ELE fragment of rank-two completion) are in NP over every ring of S-integers at bounded equation length, and decidable in doubly exponential time in general; unconditionally they are NP-hard already at four terms. So ELE is NP-complete over every ring of S-integers, the rank-two obstruction of the earlier completion map disappears, and rank-two completion is NP-hard over all of them. Informal, not independently audited.
<!-- exponential-unit-systems-are-npcomplete-over-every-ring-of-sintegers:end -->


<!-- restricted-multiplication-ladder-over-sintegers:start -->
**RestrictedMultiplicationLadderOverSIntegers**: cuts the ring of S-integers O_{K,S} into addition, multiplication among units, unit-times-element multiplication, full multiplication and curve gates, and decides the positive existential theory of each combination up to one rung. Given the announced effective Subspace theorem (Alpöge, Dec 2026; proofs not public), (O; +, units, multiplication on units) is decidable uniformly in (K,S), unconditionally when the unit rank is <= 1. Adding hyperbolic curve gates keeps it decidable given Subspace and effective Siegel jointly, a combination-table cell neither statement reaches alone. Unit-times-element multiplication already contains the open Diophantine problem of BS(1,p), and full multiplication is undecidable. Informal, not independently audited.
<!-- restricted-multiplication-ladder-over-sintegers:end -->


<!-- sparse-exponential-identities-are-deterministic-under-announced-subspace:start -->
- [SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace](SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace/) — Given the announced effective Subspace theorem (statement 13), deciding whether a sum of m power products with binary exponents vanishes (a sparse multivariate polynomial at an integer point) is in deterministic polynomial time for every fixed m — a multivariate, multi-base gap principle; exponential equations with exponents affine in shared parameters are in NP for fixed m (NP-hard already at m = 2). Ledger: statement 13 and the announced ERH remove disjoint kinds of randomness. Informal, not independently audited.
<!-- sparse-exponential-identities-are-deterministic-under-announced-subspace:end -->


<!-- point-counting-measures-on-the-hyperbolic-part-of-the-grothendieck-ring:start -->
- [PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing](PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing/): on the subring of K₀(Var_F) spanned by Brody-hyperbolic × hereditarily-general-type varieties (and torsors under abelian varieties), classes of connected members form a free basis (Larsen–Lunts, unconditional). Given the announced Bombieri–Lang statement 25 (Brody and general-type clauses), counting F-points is a ring homomorphism N_F to ℤ, and Mordell–Weil groups give a ring homomorphism μ_F into the monoid ring of finitely generated abelian groups. μ_F kills the abelian-variety nilpotents of K₀ but not the local–global kernel Ш_K₀ (genus-one torsors). Jointly with 28 and 32, its torsion–rank shadow has explicit Ackermann-level coefficients, while ranks stay uncontrolled. Informal, not independently audited.
<!-- point-counting-measures-on-the-hyperbolic-part-of-the-grothendieck-ring:end -->


<!-- local-global-kernel-of-the-grothendieck-ring-from-hyperbolic-twists:start -->
- [LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists](LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists/): over K = ℚ(√7) the genus-3 curves y² = x⁸ + 1 and y² = 16x⁸ + 1 are isomorphic over every completion but not over K (Grunwald–Wang). Their difference is a nonzero, non-nilpotent element of the local–global kernel Ш_K₀(K) of the Grothendieck ring, and it lies outside the ideal generated by genus-one torsor differences and zero-dimensional differences. This answers negatively the open question of GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing; unconditional. Given the announced effective Shafarevich (18), such classes of fixed genus with good reduction outside S are finite and listable with an Ackermann search bound; given 25 the point-count measure is defined on them. Informal, not independently audited.
<!-- local-global-kernel-of-the-grothendieck-ring-from-hyperbolic-twists:end -->


<!-- universal-theory-of-free-nilpotent-groups-is-undecidable:start -->
- [UniversalTheoryOfFreeNilpotentGroupsIsUndecidable](UniversalTheoryOfFreeNilpotentGroupsIsUndecidable/) — Kourovka 1.28: the constant-free existential theory of every free nilpotent group N(c,q), c,q ≥ 2, is many-one equivalent to H10(Q) (one inequation suffices), so with Bhargava–Burungale its universal theory is Π⁰₁-complete; EIPnc in H(Z) undecidable.
<!-- universal-theory-of-free-nilpotent-groups-is-undecidable:end -->


<!-- logical-complexity-of-the-announced-diophantine-statements:start -->
- [LogicalComplexityOfTheAnnouncedDiophantineStatements](LogicalComplexityOfTheAnnouncedDiophantineStatements/): upper bounds, at face value, on the arithmetical and projective complexity of the announced statements 1–4, 11, 23, 25, 28, 32–34, 36–38. ERH, Dedekind, Artin, abc over ℚ, effective Roth, the uniform Mordell count, uniform torsion, Serre large image, the field counts and the 421-tower injectivity form a Π⁰₁ core (true if consistent with PA). Qualitative Bombieri–Lang, uniform Bombieri–Lang (hypothesis "hereditarily of general type" is Π⁰₂), Fueter–Pólya and polynomial values are Π⁰₃. Only the Brody clause (Σ¹₁) and sector packing (Π¹₁) leave arithmetic, so the conjunction is absolute between V, L and forcing extensions. Open: decidability of hereditary general type and of Brody hyperbolicity. Informal, not independently audited.
<!-- logical-complexity-of-the-announced-diophantine-statements:end -->


<!-- rational-product-vector-trichotomy:start -->
- [RationalProductVectorTrichotomy](RationalProductVectorTrichotomy/) — Rational product vectors in rational subspaces of Q^a⊗Q^b: decidable for min(a,b) ≤ 2, equivalent to rational points on plane curves at 3, Σ⁰₁-complete at one fixed format
<!-- rational-product-vector-trichotomy:end -->


<!-- announced-statements-jointly-assumed-manin-programme-index:start -->
**AnnouncedStatementsJointlyAssumedManinProgrammeIndex**: index of 12 packages that assume the announced Alpöge statements (Dec 2026; proofs not public) simultaneously and cross them with the Manin programme and its extensions. Main mechanism: Serre uniformity (33) bounds the primes and uniform Mordell (23) bounds the exponents, so given both, cyclic isogeny degrees over fields of degree ≤ d divide an explicit N₀(d) ∈ E^11, the exceptional levels of X₀⁺(N)(ℚ) are finite, and bounded-degree special closures in Y(1)ⁿ come from a finite list. Linear Subspace (13) puts fixed-order Skolem in deterministic P and S-unit systems in NP-complete. Also: low-degree points counted by discriminant (23 + 34), the S-integer restricted-multiplication ladder (13 + 16), point-counting measures and an unconditional non-nilpotent local–global class in K₀(Var), and the logical complexity of the conjunction. Ranks, special varieties, Schanuel and non-split Cartan stay out of reach. Informal, not independently audited.
<!-- announced-statements-jointly-assumed-manin-programme-index:end -->


<!-- crossing-free-line-representation-is-exists-rcomplete:start -->
- [CrossingFreeLineRepresentationIsExistsRComplete](CrossingFreeLineRepresentationIsExistsRComplete/) — Crossing-free line representability of hypergraphs (open problem of Dobler–Kobourov–Mondal–Nöllenburg) is ∃ℝ-complete, via the dual of a rank-3 matroid; the rational version is undecidable.
<!-- crossing-free-line-representation-is-exists-rcomplete:end -->


<!-- one-certificate-for-all-relations-gives-unconditional-unknown-count-over-q:start -->
- [OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ](OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ/) — One Bhargava–Burungale certificate checks every index relation at once; HTP_14521(Q) undecidable from BB plus Sun 2021 only (not a record: Sun has 27 conditionally).
<!-- one-certificate-for-all-relations-gives-unconditional-unknown-count-over-q:end -->


<!-- audit-of-the-concurrence-wall-and-its-prior-art:start -->
- [AuditOfTheConcurrenceWallAndItsPriorArt](AuditOfTheConcurrenceWallAndItsPriorArt/) — The degree-four input of the point-degree-3 wall is correct (genericity gaps filled, polynomial-size repair), but the wall is prior art: Dobler–Kobourov–Mondal–Nöllenburg 2024 over ℝ, and Roy 2026 (dual, line size 5) over every infinite field.
<!-- audit-of-the-concurrence-wall-and-its-prior-art:end -->


<!-- bhargava-burungale-predicate-removes-the-two-converse-from-the-twenty-six-unknown-definition:start -->
- [BhargavaBurungalePredicateRemovesTheTwoConverseFromTheTwentySixUnknownDefinition](BhargavaBurungalePredicateRemovesTheTwoConverseFromTheTwentySixUnknownDefinition/) — BB square-denominator test with an 8-element multiplier list replaces the 2-converse predicate in Sun's 26-unknown definition of Z in Q at no cost; HTP_297(Q) conditional on Sun/Conant et al. preprints.
<!-- bhargava-burungale-predicate-removes-the-two-converse-from-the-twenty-six-unknown-definition:end -->


<!-- out-of-the-box-top-twenty-index:start -->
- [OutOfTheBoxTopTwentyIndex](OutOfTheBoxTopTwentyIndex/) — Index of six packages: Kourovka 1.28 for free nilpotent groups (equivalent to H10(Q)), explicit unknown counts for H10(Q), rank-one trichotomy, line representations; concurrence wall at three is prior art
<!-- out-of-the-box-top-twenty-index:end -->


<!-- corrections-to-linear-shadow-law-for-geometric-decision-problems:start -->
**CorrectionsToLinearShadowLawForGeometricDecisionProblems** — audit of the three weakest claims of the 2026-12-11 synthesis. (1) The rigid side of the linear-shadow law: the mind-change clause is false for criteria that read the index of the witness lattice (counterexample). It is corrected to three cases: at most one change for monotone criteria, rank M for NS (saturated by Lefschetz (1,1)), rank M + log₂(index) in general. Uniformity of the Noether–Lefschetz jump-set clause is restricted to fixed ρ_gen. The rigidity conjecture L5 is retired as a restatement of Tate / Ш-finiteness. (2) The resolution step of twist universality passes, with Kollár math/0508332 Thm 36 and Poonen 0712.1782 Thm 1.3 opened. (3) The mod-120 congruence for E₈ box counts via unit icosians passes. Informal, not independently audited.
<!-- corrections-to-linear-shadow-law-for-geometric-decision-problems:end -->


<!-- sharp-constant-tiers-algebraic-net-computable-one-sided:start -->
- [SharpConstantTiersAlgebraicNetComputableOneSided](SharpConstantTiersAlgebraicNetComputableOneSided/) — Sharp constants are algebraic (fixed semialgebraic problems: Thomson E(N), Tammes, log energy), computable with two-sided finite certificates under a merging modulus ((1-2eps)K_G(d) <= K_G(d,N_eps); Werner threshold computable), or only one-sided.
<!-- sharp-constant-tiers-algebraic-net-computable-one-sided:end -->


<!-- fppf-obstructions-live-off-the-curvilinear-locus:start -->
- [FppfObstructionsLiveOffTheCurvilinearLocus](FppfObstructionsLiveOffTheCurvilinearLocus/) — Over absolutely integrally closed local rings a finite free cover lacks a section only if every fibre factor has embedding dimension >= 2: syntomic covers of rank <= 3 always split, and binary n-ic rings obstruct in every rank n >= 3.
<!-- fppf-obstructions-live-off-the-curvilinear-locus:end -->


<!-- riemann-criteria-window-at-ramanujan-constant:start -->
- [RiemannCriteriaWindowAtRamanujanConstant](RiemannCriteriaWindowAtRamanujanConstant/) — Robin, Lagarias, Ramanujan and the colossally abundant criteria of 2612.01228 are points of one window: g(n)+E(n)>0 eventually is RH-equivalent iff E=O((log n)^{-1/2}) stays above -c_R/sqrt(log n), c_R=1.3932; sharp at both edges.
<!-- riemann-criteria-window-at-ramanujan-constant:end -->


<!-- torsion-over-fields-of-bounded-local-degree-and-isotropic-reduction:start -->
- [TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction](TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction/): over any Galois extension L of a number field K whose completion at one prime above p has degree <= D (totally p-adic fields, K·Q^(m), ...), the torsion of an abelian variety splits as roots of unity of L_p times a K-rational isotropic subgroup (index <= w^{2g}, w = 2D(p^D - 1)); unconditional. For elliptic curves isotropic means cyclic, so given announced Serre uniformity (33) and uniform Mordell (23) jointly, #E(L)_tors <= max(w^2 N_0(d), c(1,p,D)) uniformly in E over all K of degree <= d (unconditional over Q, bound 163 w^2). Uniform and unconditional for potentially good reduction in every dimension; converse: the conclusion implies a uniform prime-isogeny theorem; curve points over such fields stay infinite. The p-adic counterpart of the CM clause of the announced torsion statement, for g = 1. Informal, not independently audited.
<!-- torsion-over-fields-of-bounded-local-degree-and-isotropic-reduction:end -->


<!-- division-hull-points-over-the-cmcompositum-uniformly:start -->
- [DivisionHullPointsOverTheCMCompositumUniformly](DivisionHullPointsOverTheCMCompositumUniformly/): given the announced torsion statement (32, its clause over K·Q^CM, which contains Q^ab and Q^tr) jointly with the announced uniform Mordell count (23), a pointed genus-g curve over a field K of degree <= d has at most ack(11, g+d+5) + 2M^{2g} points over the infinite field K·Q^CM lying in the division hull of J(K), uniformly in the rank and the height (M = lcm up to the torsion bound). With uniform Bombieri-Lang (28) instead of 23, the same holds for every subvariety of an abelian variety containing no abelian translate, with a bound in (g, d, n, degree). Given 32, the curve statement is equivalent to uniform Mordell for pointed curves. Mechanism: Galois conjugates of a division point differ by torsion of bounded exponent. Informal, not independently audited.
<!-- division-hull-points-over-the-cmcompositum-uniformly:end -->


<!-- pure-pairs-are-equivalent-to-log-rank:start -->
- [PurePairsAreEquivalentToLogRank](PurePairsAreEquivalentToLogRank/) — pure pairs of size n·2^{−polylog r} in rank-r graphs are equivalent to the log-rank conjecture, via a splitting law (rank additive over anticomplete pairs, clique number over complete pairs); every spectral colouring bound is capped at the rank
<!-- pure-pairs-are-equivalent-to-log-rank:end -->


<!-- galois-small-points-of-bounded-degree-on-hyperbolic-subvarieties:start -->
- [GaloisSmallPointsOfBoundedDegreeOnHyperbolicSubvarieties](GaloisSmallPointsOfBoundedDegreeOnHyperbolicSubvarieties/): given the announced Lang-Silverman height gap (31, which also bounds torsion) jointly with the announced uniform Mordell count (23), the points of degree <= m on a pointed genus-g curve that lie within canonical-height distance 1/(4B_m) of the division hull of J(K) number at most ack(11, g+d+5) + 2M_m^{2g}, independent of the Mordell-Weil rank and of all heights (B_m = (2d m!)^{ack(32,g)}, M_m = lcm up to B_m). With uniform Bombieri-Lang (28) instead of 23 the same holds on every subvariety of an abelian variety containing no abelian translate. A rank-free, bounded-degree form of Poonen's Mordell-Lang plus Bogomolov; the Bogomolov part alone is weaker than the known unconditional uniform results. Informal, not independently audited.
<!-- galois-small-points-of-bounded-degree-on-hyperbolic-subvarieties:end -->


<!-- uniform-adelic-galois-index-over-fields-of-bounded-degree:start -->
- [UniformAdelicGaloisIndexOverFieldsOfBoundedDegree](UniformAdelicGaloisIndexOverFieldsOfBoundedDegree/): given the announced Serre uniformity (33), the adelic Galois index of every non-CM elliptic curve over a field of degree <= d is bounded by a uniform I(d) (ineffective); given 33 and effective Faltings (20) jointly, I(d) is computable (33 + effective Mordell 14 over Q). Small primes are handled by gonality of modular curves plus finiteness of bounded-degree points across all fields at once, not by isogeny chains, so non-split and ramified Cartan levels at small primes are bounded too, closing the cell left open by PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly. Unconditional lemmas: level from index, commutator subgroups of congruence kernels, abelian translates in W_e force gonality <= 2e. Informal, not independently audited.
<!-- uniform-adelic-galois-index-over-fields-of-bounded-degree:end -->


<!-- top-degree-products-of-degree-one-classes-on-closed-manifolds:start -->
### TopDegreeProductsOfDegreeOneClassesOnClosedManifolds
Prescribing products of unknown cohomology classes on closed oriented manifolds, in every dimension. For n at least 3, the problem of prescribing values of n-fold products of unknown degree-one classes on a closed oriented n-manifold is universal (one fixed table realises every c.e. set) iff some such product is nonzero, and needs no constants when the form is decomposable: on the n-torus one fixed table of n x n integer determinants is universal for every n at least 3 (generalised cross products are onto). For compact Kahler manifolds the criterion is maximal Albanese dimension. Mixed-degree Poincare pairings ignite exactly at b_p = 3; on 6-manifolds, triple products of degree-two classes are decidable on CP^3 and universal on (CP^1)^3. Answers the 4-form question left open by CupProductGatesOnThreeManifolds. Informal, not independently audited.
<!-- top-degree-products-of-degree-one-classes-on-closed-manifolds:end -->


<!-- gate-conjecture-for-single-bilinear-forms:start -->
### GateConjectureForSingleBilinearForms
Proves the gate conjecture (necessity of a full integral gate) for every interface built from one integral bilinear form B, with one-term relations B(x,y)=c, constants, and any choice of input additions: the interface is universal iff it pp-interprets the ring Z iff it pp-interprets a full gate iff rank(B) + a >= 3, where a = 1 if some input sort carries its addition. Each addition is worth exactly one unit of rank. Rank >= 3 pp-interprets (Z;+,x) directly through a Smith frame (no Manin 7.2 needed); rank 2 with an addition gives multiplication by parallelism; rank 1 is decidable by finite factorisation. Corollaries: intersection tables with linear relations on closed 4-manifolds are universal iff b2 >= 2 (without relations b2 >= 3); torus cup-product tables become universal once linear relations are allowed; H3 equations recovered. Remaining cell: rank 2 without additions with constant vectors; vector-valued maps partly classified. Informal, not independently audited.
<!-- gate-conjecture-for-single-bilinear-forms:end -->


<!-- uniform-torsion-over-abelian-closures-of-bounded-degree-fields:start -->
- [UniformTorsionOverAbelianClosuresOfBoundedDegreeFields](UniformTorsionOverAbelianClosuresOfBoundedDegreeFields/): given the announced Serre uniformity (33), and effective Faltings (20) for computable constants, jointly: for non-CM elliptic curves over fields K of degree <= d, the torsion of E over the maximal abelian extension K^ab is bounded by a constant depending only on d, and every point of order N has degree >= c(d)N^2 over K (sharp exponent). The tail of the commutator subgroup comes from 33 via Goursat, the small primes from the uniform adelic index package. Unconditional: CM curves violate both statements, and a degree-uniform torsion bound such as 32 cannot reach K^ab. Informal, not independently audited.
<!-- uniform-torsion-over-abelian-closures-of-bounded-degree-fields:end -->


<!-- torsor-law-for-orbit-and-isomorphism-problems:start -->
**TorsorLawForOrbitAndIsomorphismProblems** — A fifth law for the Manin / Hexagon programme, covering orbit and isomorphism problems (GI, TI, TI_SL, code equivalence, tensor restriction), which the four round-1 laws did not place. Transporter sets are torsors: along a cyclic coding they cut out only arithmetic progressions; counting equals decision times a stabiliser order (Mathon's method for any pinning-closed action); refinement by any normal subgroup N costs one membership test, y ∈ N·x ⟺ π(g₀) ∈ π(Stab x) (this is the GEO/KUM split of OQ 1.9). Universality enters only by freeing a mode: on matrices every pattern of free and invertible modes over a PID is decided by invariant-factor divisibility (freeing one mode loses the orbit, never decidability; freeing the second adds nothing), while on three modes over ℤ, ℚ the orbit cell is decidable and the settled freed cells are Σ⁰₁-complete. Conjecture V: the last open cell (one invertible mode; SPAN-R1) is undecidable. A frame law like Law IV, not a deep law. Informal, not independently audited.
<!-- torsor-law-for-orbit-and-isomorphism-problems:end -->


<!-- partial-plucker-coordinates-of-integral-grassmannian-cones:start -->
### PartialPluckerCoordinatesOfIntegralGrassmannianCones
Hilbert's tenth problem for coordinate projections of the integral Plucker cone. Realising a partial table of integer brackets (k x k minors) of N unknown integer vectors in Z^k is decidable when min(k, N-k) is at most 2 and universal (one fixed table realises every c.e. set) when min(k, N-k) is at least 3 and N is large; the threshold is symmetric by an integral Hodge-star duality, and integral points of the cone are exactly bracket vectors. So one fixed coordinate projection of the integral points of the Grassmannian cone has undecidable image although the cone itself is decidable. Contrast: oriented-matroid realisability is existential-real complete (Mnev), matroid realisability over Q is H10(Q) (Sturmfels). Also: definite partial Gram tables (rank at least 3) are universal with no norms prescribed and decidable with all norms prescribed. Open: fixed small N (Gr(3,6)), lattice-triangle area tables, unimodular tables. Informal, not independently audited.
<!-- partial-plucker-coordinates-of-integral-grassmannian-cones:end -->


<!-- effective-program-bfor-galois-images-under-announced-statements:start -->
- [EffectiveProgramBForGaloisImagesUnderAnnouncedStatements](EffectiveProgramBForGaloisImagesUnderAnnouncedStatements/): given the announced Serre uniformity (33) jointly with effective Mordell (14) over Q, effective Faltings (20) over fields of degree <= d, and uniform Mordell count (23): Mazur's Program B for S-adic Galois images of non-CM elliptic curves becomes effective. Over Q all sporadic images (genus >= 2 modular curves, every non-split Cartan level included) form an explicit finite computable set; genus-0 cells are decidable; what remains is a Mordell-Weil computation on finitely many explicit genus-one modular curves. Over degree d the same holds off modular curves of index <= (1600/7)d, and every field of degree <= d carries at most M(d) sporadic j-invariants. Informal, not independently audited.
<!-- effective-program-bfor-galois-images-under-announced-statements:end -->


<!-- interaction-and-cube-master-law-for-full-interfaces:start -->
### InteractionAndCubeMasterLawForFullInterfaces
A master law above the full-gate, feasible-ladder and linear-shadow laws, proved for full interfaces (finitely generated abelian sorts with additions, homomorphisms, constants and multi-additive maps). One invariant, the rational interaction (are all multi-additive values torsion?), decides at once: decidability of the pp-theory, programmability, stability, NIP, whether every pp-definable set is a finite union of cosets, and the complexity of almost all residue shadows (P and FP if zero; NP-complete and #P-complete otherwise, via additive cyclic polymorphisms). A second invariant, the cube, is the true order rung: a cube problem in a finite abelian group is F2-affine when all differences are 2-torsion and NP-complete when differences of order >= 3 are allowed; integer boxes and Galois cubes are its two sources. Pell: x^2 - b y^2 = a is a signed cube sum of split-prime classes in the narrow class group, so the known NP-hardness is a Galois cube, and narrow class groups of exponent dividing 4 give no order rung. Informal, not independently audited.
<!-- interaction-and-cube-master-law-for-full-interfaces:end -->


<!-- fidelity-is-orthogonal-to-programmability:start -->
**FidelityIsOrthogonalToProgrammability** — Retires the fidelity and ghost hierarchies of the Manin / Hexagon programme with a theorem. For every programmable pp-formula φ of any structure (one fixed formula realising every c.e. set) there is a structure with a Mal'tsev polymorphism, hence never programmable, whose problem is equivalent to φ's at fidelity ∞ (identity on witness sets, naturally and effectively): no truncation level detects fixed-instance universality, which is a property of the definable presentation. What the levels do transport: −1 decision and Σ⁰₁-hardness, 0 counting (the Law II rungs), 1 torsor structure (orbit problems are propositions as groupoids; the set count is the stabiliser order, Law V's counting collapse); only the structure (Galois) axis is ever necessary, on the twist-universal family. Ghost ranks placed as frame-relative refutation degree of the order rung and retired. Informal, not independently audited.
<!-- fidelity-is-orthogonal-to-programmability:end -->


<!-- upstairs-special-sets-are-h10-of-the-trap-field:start -->
- [UpstairsSpecialSetsAreH10OfTheTrapField](UpstairsSpecialSetsAreH10OfTheTrapField/) — General uniformization flip: upstairs special sets of all classical Shimura data (compact Shimura curves included, via a descent trap) and of all semiabelian exponentials encode H10 of an explicit trap field; downstairs decidable iff Andre-Oort/Manin-Mumford is effective.
<!-- upstairs-special-sets-are-h10-of-the-trap-field:end -->


<!-- unit-equations-over-number-fields-in-the-input-are-in-npand-co-np:start -->
**UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP** — Given the announced ERH (1) and effective Subspace theorem (13) jointly: S-unit equations with a fixed number of terms over number fields of fixed degree given in the input (fixed number of primes) are in NP ∩ coNP; so are exceptional units and Thue–Mahler equations with the form in the input, and Thue equations with boundedly many prime factors on the right (answering the coNP question of IntegralPointsThueMahlerAndTwoUnknownComplexity there). Statement 13 bounds the search range linearly; statement 1 certifies the whole S-unit group through Buchmann's hR test (Grenié–Molteni and Belabas–Friedman bounds). Informal, not independently audited.
<!-- unit-equations-over-number-fields-in-the-input-are-in-npand-co-np:end -->


<!-- qcoordinates-already-flip-and-the-graph-of-jdefines-z:start -->
- [QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ](QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ/) — Z = {x : j(i+x)=1728, j(rho+x)=0}, so the graph of j is existentially undecidable; CM points in q-coordinates are decidable under Schanuel, so the decidability flip already happens at the unipotent quotient.
<!-- qcoordinates-already-flip-and-the-graph-of-jdefines-z:end -->


<!-- remaining-manin-areas-under-the-fundamental-laws:start -->
**RemainingManinAreasUnderTheFundamentalLaws** — Places the areas the first synthesis of the Manin / Hexagon programme left out (VP vs VNP, TI/GI, uniformity, abc/Vojta, K₀(Var)/F₁, Schanuel, Hexagon papers) under the fundamental laws, row by row as corollary, placement or outside. New: (A) a uniformity trap — by Kleene's recursion theorem and the Dimitrov–Gao–Habegger bound #C(F) ≤ c(g,d)^{1+rank}, along any computable family of genus-g curves whose rational-point counts realise every finite c.e. set, Jacobian ranks are not bounded by any computable function, so uniform bounds push universality into the linear shadow rather than forming a separate law; (B) ℂ with exp, sin or cos is programmable by the trap move on the kernel, while no o-minimal expansion of ℝ is, so Schanuel's conjecture can only matter through zero recognition; (C) toric (binomial) existential problems over any field are never fixed-instance universal. 𝔹[ℤ] left as an open test of gate necessity. Informal, not independently audited.
<!-- remaining-manin-areas-under-the-fundamental-laws:end -->


<!-- new-hexagon-works-general-laws-round-two-index:start -->
- [NewHexagonWorksGeneralLawsRoundTwoIndex](NewHexagonWorksGeneralLawsRoundTwoIndex/) — round 2 of laws from Hexagon 2612.01193–01270: general uniformization flip law via trap fields (7), pure pairs ⇔ log-rank (6), graph of j defines Z (6)
<!-- new-hexagon-works-general-laws-round-two-index:end -->


<!-- fixed-field-sunit-and-thue-mahler-equations-with-primes-in-the-input-are-deterministic:start -->
**FixedFieldSUnitAndThueMahlerEquationsWithPrimesInTheInputAreDeterministic** — Over a fixed number field with the primes in the input, S-unit equations (fixed numbers of terms and primes) and Thue–Mahler equations for a fixed form are in ZPP given the announced effective Subspace theorem (13), and in deterministic polynomial time given 13 together with the announced ERH (1). Statement 13 makes the exponent range polynomial in log P; statement 1 makes the splitting of input primes deterministic. Computing the S-unit group is equivalent to splitting primes; listing Thue–Mahler solutions for xy(x+y) in polynomial time would give a polynomial-log abc bound, while Thue equations with known exponents need statement 1 alone. Informal, not independently audited.
<!-- fixed-field-sunit-and-thue-mahler-equations-with-primes-in-the-input-are-deterministic:end -->


<!-- locally-trivial-twist-of-agenus-seventeen-curve-over-the-rationals:start -->
- [LocallyTrivialTwistOfAGenusSeventeenCurveOverTheRationals](LocallyTrivialTwistOfAGenusSeventeenCurveOverTheRationals/): an explicit genus-17 curve C over ℚ (the generalized Fermat curve of type (2,5) branched at ±√13, ±√17, ±√221, written as four quadrics over ℚ) with a twist C′ that is isomorphic to C over every ℚ_v but not over ℚ. Ш¹(ℚ, H) ≅ ℤ/2 for its Fermat group, coming from the biquadratic field ℚ(√13, √17) where every decomposition group is cyclic. Non-isomorphism uses the uniqueness of the generalized Fermat group (arXiv 1409.3063, Thm 3). Consequence: [C] − [C′] is a non-nilpotent class of Ш_K₀(ℚ) outside the ideal of torsor and zero-dimensional differences, answering the question over ℚ itself. Infinitely many such pairs. Open: least genus; whether C′ fails the Hasse principle. Unconditional. Informal, not independently audited.
<!-- locally-trivial-twist-of-agenus-seventeen-curve-over-the-rationals:end -->


<!-- fundamental-laws-of-the-manin-programme-index-ii:start -->
**FundamentalLawsOfTheManinProgrammeIndexII** — index of the second round on fundamental laws (extends FundamentalLawsOfTheManinProgrammeIndex). The law hierarchy is now: a master law on full interfaces (the rational interaction μ_ℚ decides decidability, stability, NIP, coset geometry and residue P/NP and FP/#P; order = a cube with differences of order ≥ 3; Pell = a Galois cube in the narrow class group); Law I with Conjecture G proved for single integral forms (universal ⇔ ring ℤ ⇔ rank + one input addition ≥ 3); Law II with order renamed cube; Law III with its rigid side corrected and L5 retired; frame laws IV (rectangularity + IP) and V (torsor law for orbit problems); fidelity and ghost hierarchies retired by theorem. Consequences in manifold topology (top-degree products, Kähler ⇔ maximal Albanese dimension), integral Grassmannians (Plücker threshold min(k, N−k) = 3) and analytic model theory. It also has a clone-blindness proposition, (ℤ; +, ×) and (ℝ; +, ×) having the same polymorphism clone, adversarial re-derivations, refuted candidates, open problems and an honest verdict: no law above I–III outside full interfaces. Informal, not independently audited.
<!-- fundamental-laws-of-the-manin-programme-index-ii:end -->


<!-- three-term-exponential-unit-systems-are-npcomplete-when-six-is-aunit:start -->
**ThreeTermExponentialUnitSystemsAreNPCompleteWhenSixIsAUnit** — Exponential unit systems with linear equations of at most three terms (ELE_{≤3}) are NP-hard unconditionally over every ring in which 6 is a unit (the exceptional units 2, 3, 4 form a triangle; Hell–Nešetřil) and over every ring containing a primitive cube root of unity (3-colouring), hence NP-complete given the announced effective Subspace theorem; they are in P when the unit group is {±1} (all three-term relations are affine over F_2), and two-term systems are in P over every ring of S-integers. This answers the length-3 question of ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers ring by ring; Z[1/2] and Z[(1+√5)/2] remain open. Informal, not independently audited.
<!-- three-term-exponential-unit-systems-are-npcomplete-when-six-is-aunit:end -->


<!-- brody-hyperbolicity-is-sigma-two-and-the-remaining-announced-clauses:start -->
- [BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses](BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses/): Brody hyperbolicity of projective varieties over ℚ̄ is Σ⁰₂ (non-hyperbolicity = approximate polynomial Brody discs at every scale, via Brody's lemma and Arzelà–Ascoli), so the Brody clause of the announced Bombieri–Lang statement drops from Σ¹₁ to Π⁰₃ and statement 25 is arithmetical. Sector bijections onto ℕ force rational coefficients and degree ≥ 2, and degree ≥ 3 needs a degenerate top form; SectorPacking is Π⁰₄. Full logical-complexity table for the 27 previously unclassified announced statements (range Π⁰₁ to Σ⁰₅), internal redundancies (Skolem decision clauses implied by explicit ones, a verbatim duplicate between 40 and 41, statement 20's ∃-computable clause collapses to Π⁰₂), and absoluteness of the conjunction except Zilber–Pink. Unconditional. Informal, not independently audited.
<!-- brody-hyperbolicity-is-sigma-two-and-the-remaining-announced-clauses:end -->


<!-- non-implication-barriers-for-the-announced-conjunction:start -->
- [NonImplicationBarriersForTheAnnouncedConjunction](NonImplicationBarriersForTheAnnouncedConjunction/): what "the announced conjunction does not imply X" can mean. No such non-implication is a ZFC theorem, for any X (Gödel). Rank computability (Σ⁰₃), Manin asymptotics for explicit families (Π⁰₃) and Schanuel instances at computable points (Π⁰₂) are arithmetical, and the conjunction minus Zilber–Pink is absolute, so forcing and inner models cannot separate them: any countermodel has non-standard integers. The Π⁰₁ core of the conjunction cannot raise provably recursive growth above ε₀ (no Paris–Harrington, no Goodstein; ε₀-recursive bounds for any Π⁰₂ certificate form of rank computability). In the algebraic exponential reduct every Schanuel instance at algebraic points fails in some model; holomorphic reducts break only one-variable instances. Unconditional. Informal, not independently audited.
<!-- non-implication-barriers-for-the-announced-conjunction:end -->


<!-- pure-pairs-track-colouring-for-field-ranks-not-sign-rank-or-minrank:start -->
- [PurePairsTrackColouringForFieldRanksNotSignRankOrMinrank](PurePairsTrackColouringForFieldRanksNotSignRankOrMinrank/) — Pure pairs and colourings have the same rate for rank over every field (Nisan-Wigderson sum form, no log loss at polynomial rates, cleanup at density 1/4r); the shift graph separates sign-rank (<=10) and minrank (<=4).
<!-- pure-pairs-track-colouring-for-field-ranks-not-sign-rank-or-minrank:end -->


<!-- announced-statements-jointly-assumed-round-two-index:start -->
**AnnouncedStatementsJointlyAssumedRoundTwoIndex**: second round of 12 packages that assume the announced Alpöge statements (Dec 2026; proofs not public) jointly and cross them with the Manin programme. Given Serre uniformity (33), the adelic Galois index of non-CM elliptic curves over fields of degree ≤ d is uniformly bounded, and computable with effective Faltings (20). This closes the non-split Cartan cell and gives uniform torsion over K^ab plus an effective Program B over ℚ. ERH (1) and Subspace (13) used together put S-unit equations over fields given in the input in NP ∩ coNP. Also: uniform torsion over infinite fields of bounded local degree, rank-free counts over K·ℚ^CM, an explicit genus-17 locally trivial twist over ℚ (unconditional), Brody hyperbolicity is Σ⁰₂, and non-implication barriers for the conjunction. Informal, not independently audited.
<!-- announced-statements-jointly-assumed-round-two-index:end -->


<!-- periodic-dual-number-objects-are-galois-twisted:start -->
- [PeriodicDualNumberObjectsAreGaloisTwisted](PeriodicDualNumberObjectsAreGaloisTwisted/) — A periodic dual-number object in a finite algebra's stable category forces a nontrivial Galois twist; Tang's strong no loop counterexample (Hexagon 2612.01270) is a deformed Frobenius-twisted cusp, plain truncations of twisted cusps always fail, and the cusp singularity category has no finite self-injective model.
<!-- periodic-dual-number-objects-are-galois-twisted:end -->


<!-- quaternionic-subdata-exist-outside-unitary-division-type:start -->
- [QuaternionicSubdataExistOutsideUnitaryDivisionType](QuaternionicSubdataExistOutsideUnitaryDivisionType/) — Every Shimura datum (all E6 and E7 included) contains a quaternionic Shimura curve unless it is a unitary group of a non-split division algebra; prime-degree ones have no proper sub-datum at all; so upstairs special sets are Sigma^0_1-complete everywhere outside that class.
<!-- quaternionic-subdata-exist-outside-unitary-division-type:end -->


<!-- the-trap-field-law-final-dichotomy:start -->
- [TheTrapFieldLawFinalDichotomy](TheTrapFieldLawFinalDichotomy/) — Special points under every classical uniformization: H10 of a trap field upstairs, decidable after the full unipotent quotient (Siegel q-chart included), decidable downstairs iff effective Andre-Oort; the graph of j is Sigma^0_1-hard and in Sigma^0_2, and CM powers trap Q iff Q is Diophantine over K.
<!-- the-trap-field-law-final-dichotomy:end -->


<!-- new-hexagon-works-general-laws-round-three-index:start -->
- [NewHexagonWorksGeneralLawsRoundThreeIndex](NewHexagonWorksGeneralLawsRoundThreeIndex/) — round 3 of laws from Hexagon 2612.01193–01270: quaternionic sub-data in every Shimura datum outside unitary-division type (7), final trap-field dichotomy (6), pure pairs track colouring for field ranks only (6)
<!-- new-hexagon-works-general-laws-round-three-index:end -->


<!-- real-scaling-decidable-iff-circle-rotation-self-induced:start -->
- [RealScalingDecidableIffCircleRotationSelfInduced](RealScalingDecidableIffCircleRotationSelfInduced/) — Th(R,<,+,Z,x↦αx) is decidable iff the circle rotation by α is renormalization-periodic (both iff α quadratic); the analogue fails for toral rotations (Tribonacci).
<!-- real-scaling-decidable-iff-circle-rotation-self-induced:end -->


<!-- commutator-systems-decidable-iff-dehn-function-cubic:start -->
- [CommutatorSystemsDecidableIffDehnFunctionCubic](CommutatorSystemsDecidableIffDehnFunctionCubic/) — In class-2 nilpotent groups with h(γ₂)=1, prescribed-commutator systems are decidable iff the Dehn function is cubic and universal iff it is quadratic; torsion case of the universality theorem proved as the predicted payoff.
<!-- commutator-systems-decidable-iff-dehn-function-cubic:end -->


<!-- clifford-decomposition-is-exactly-the-blp-aip-split:start -->
- [CliffordDecompositionIsExactlyTheBlpAipSplit](CliffordDecompositionIsExactlyTheBlpAipSplit/) — For monoid equations, semilattice = BLP = bounded width, abelian group = AIP = few subpowers, Clifford = BLP+AIP with a level-2 collapse; symmetric arity spectrum gcd(n,|G|)=1; (Z/15,·) solved by BLP+AIP but neither BLP nor AIP
<!-- clifford-decomposition-is-exactly-the-blp-aip-split:end -->


<!-- manin-decidability-is-stability-of-the-bilinear-structure:start -->
- [ManinDecidabilityIsStabilityOfTheBilinearStructure](ManinDecidabilityIsStabilityOfTheBilinearStructure/) — For bilinear maps of f.g. modules over f.g. commutative rings, the Manin 7.2 problem is decidable iff the structure (U,V,W;+,B) is stable iff NIP; otherwise it interprets arithmetic via the ring of scalars; corollary for class-2 nilpotent groups.
<!-- manin-decidability-is-stability-of-the-bilinear-structure:end -->


<!-- countdown-hardness-is-vanishing-of-the-real-holomorphy-radical:start -->
- [CountdownHardnessIsVanishingOfTheRealHolomorphyRadical](CountdownHardnessIsVanishingOfTheRealHolomorphyRadical/) — The sum-of-squares countdown reduces IF to shift systems over a char-0 field K iff K is formally real with no element infinitesimal in all orderings (Jac of the real holomorphy ring is 0); new Sigma11-complete case R(t).
<!-- countdown-hardness-is-vanishing-of-the-real-holomorphy-radical:end -->


<!-- shift-compactness-is-not-aclassification-dividing-line:start -->
- [ShiftCompactnessIsNotAClassificationDividingLine](ShiftCompactnessIsNotAClassificationDividingLine/) — The decidable/Pi01/Sigma11 shift trichotomy is no stable/NIP/IP dividing line (R vs saturated R; F2^N is IP yet decidable); every real closed field with finite-rank value group, e.g. rcl(Q(t)), fails the Pi01 cap, while a countable one satisfies it.
<!-- shift-compactness-is-not-aclassification-dividing-line:end -->


<!-- smooth-poincare-in-s4-forces-exotic-tori:start -->
- [SmoothPoincareInS4ForcesExoticTori](SmoothPoincareInS4ForcesExoticTori/) — Kronheimer's tori F_n in homotopy 4-spheres X_n are all topologically one pair (S⁴, Σ) but pairwise smoothly distinct, so either infinitely many X_n are exotic S⁴ or S⁴ contains exotically knotted tori.
<!-- smooth-poincare-in-s4-forces-exotic-tori:end -->


<!-- manin-programme-cross-field-equivalences-index:start -->
- [ManinProgrammeCrossFieldEquivalencesIndex](ManinProgrammeCrossFieldEquivalencesIndex/) — ranked index of six cross-field equivalences: commutator decidability = cubic Dehn function, Manin 7.2 decidability = stability = NIP, countdown hardness = real holomorphy radical zero
<!-- manin-programme-cross-field-equivalences-index:end -->


<!-- perfect-generation-undecidable-on-afixed-global-dimension-two-algebra:start -->
- [PerfectGenerationUndecidableOnAFixedGlobalDimensionTwoAlgebra](PerfectGenerationUndecidableOnAFixedGlobalDimensionTwoAlgebra/) — On one fixed three-vertex algebra of global dimension two, whether a two-term perfect complex classically generates per (equivalently, whether a universal localization is zero) is undecidable, Σ⁰₁-complete for suitable G.
<!-- perfect-generation-undecidable-on-afixed-global-dimension-two-algebra:end -->


<!-- no-loop-fails-over-every-char-two-field-not-containing-f8:start -->
- [NoLoopFailsOverEveryCharTwoFieldNotContainingF8](NoLoopFailsOverEveryCharTwoFieldNotContainingF8/) — By base change of the counterexample in Hexagon 2612.01270, strong no loop fails over every characteristic-2 field not containing F_8 (all F_{2^m} with 3 ∤ m, F_2(t), ...); fields containing F_8 stay open.
<!-- no-loop-fails-over-every-char-two-field-not-containing-f8:end -->


<!-- one-positive-transitive-operator-for-all-rearrangement-invariant-spaces:start -->
- [OnePositiveTransitiveOperatorForAllRearrangementInvariantSpaces](OnePositiveTransitiveOperatorForAllRearrangementInvariantSpaces/) — One positive quasinilpotent operator on [0,1] has every nonzero vector cyclic on every separable rearrangement-invariant space at once (all Lp, Lorentz, Delta2-Orlicz); same on the half-line.
<!-- one-positive-transitive-operator-for-all-rearrangement-invariant-spaces:end -->


<!-- genus-four-twist-power-quotients-virtually-surject-onto-z:start -->
- [GenusFourTwistPowerQuotientsVirtuallySurjectOntoZ](GenusFourTwistPowerQuotientsVirtuallySurjectOntoZ/) — From Yang's genus-four Ivanov counterexample: Mod(Σ₄)/⟨⟨T^k⟩⟩ virtually surjects onto ℤ^162 for every k divisible by 3 (new: Γ₄(12) infinite), plus a non-locally-rigid finite-image representation.
<!-- genus-four-twist-power-quotients-virtually-surject-onto-z:end -->


<!-- many-one-hilbert-tenth-over-q-with-eighty-three-unknowns:start -->
- [ManyOneHilbertTenthOverQWithEightyThreeUnknowns](ManyOneHilbertTenthOverQWithEightyThreeUnknowns/) — HTP_n(ℚ) is Σ⁰₁-complete (many-one) for n ≥ 83, from Sun–Xie four unknowns plus Sun–Li; also 111 without the 2-converse, primes from ℤ⁶, BLIN_r(ℚ) undecidable for r ≥ 28
<!-- many-one-hilbert-tenth-over-q-with-eighty-three-unknowns:end -->


<!-- hexagon-weekly-top-twenty-crossover-index:start -->
- [HexagonWeeklyTopTwentyCrossoverIndex](HexagonWeeklyTopTwentyCrossoverIndex/) — index: the 20 strongest Hexagon works of 2026-12-04..11 crossed with our results; six packages, best an exotic-S⁴-or-exotic-tori dichotomy from Kronheimer's tori
<!-- hexagon-weekly-top-twenty-crossover-index:end -->


<!-- diophantine-integers-in-number-fields-lattice-and-mazur-incompatibility:start -->
- [DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility](DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility/) — For every number field K, Z Diophantine in K is equivalent to Q, O_K, some totally real subfield, or Z in an extension being Diophantine; this class is closed under subfields and is incompatible with Mazur's conjecture at every archimedean place.
<!-- diophantine-integers-in-number-fields-lattice-and-mazur-incompatibility:end -->


<!-- very-general-stable-rationality-and-kimura-are-sigma-one:start -->
- [VeryGeneralStableRationalityAndKimuraAreSigmaOne](VeryGeneralStableRationalityAndKimuraAreSigmaOne/) — stable rationality of every smooth cubic fourfold, Kimura finiteness and Bloch's conjecture for very general members are single Σ⁰₁ sentences; independence of the stable irrationality conjecture would make it true.
<!-- very-general-stable-rationality-and-kimura-are-sigma-one:end -->


<!-- kronheimer-exterior-has-exotic-boundary-action:start -->
- [KronheimerExteriorHasExoticBoundaryAction](KronheimerExteriorHasExoticBoundaryAction/) — Homeomorphisms of Kronheimer's torus exterior act transitively on its homotopy-sphere slopes, but no diffeomorphism moves one filling slope to another; plus a one-vector unknotting test for Z-tori and no orientable branching involution on any CP²#−CP².
<!-- kronheimer-exterior-has-exotic-boundary-action:end -->


<!-- under-bombieri-lang-integers-are-diophantine-only-through-intermediate-type-varieties:start -->
- [UnderBombieriLangIntegersAreDiophantineOnlyThroughIntermediateTypeVarieties](UnderBombieriLangIntegersAreDiophantineOnlyThroughIntermediateTypeVarieties/) — Under Bombieri-Lang and the rationally connected case of Mazur, every Diophantine definition of Z in Q runs through a variety with dense points that is neither of general type nor rationally connected, with a positive-dimensional non-uniruled MRC base not of general type; plus a period-conjecture and Schanuel world ledger.
<!-- under-bombieri-lang-integers-are-diophantine-only-through-intermediate-type-varieties:end -->


<!-- no-dichotomy-repaired-with-polynomial-time-relations:start -->
- [NoDichotomyRepairedWithPolynomialTimeRelations](NoDichotomyRepairedWithPolynomialTimeRelations/) — the no-dichotomy proof of 4bd2f9a used a non-polynomial predicate; one polynomial-time binary relation repairs it, so BEX dichotomy ⇔ P = NP stands, relativizes, and is twinned with canonical forms in every oracle world
<!-- no-dichotomy-repaired-with-polynomial-time-relations:end -->


<!-- hilbert-tenth-over-qis-many-one-complete-with-twenty-seven-unknowns:start -->
- [HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns](HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns/) — HTP_n(ℚ) is Σ⁰₁-complete for every n ≥ 27: the soundness bound in Sun's 27-unknown theorem (arXiv:2610.20691v5) is an unknown constant times an explicit function of the input, which upgrades his Turing reduction to a many-one reduction; checked against v5
<!-- hilbert-tenth-over-qis-many-one-complete-with-twenty-seven-unknowns:end -->


<!-- three-four-five-products-compute-mordell-weil-groups:start -->
- [ThreeFourFiveProductsComputeMordellWeilGroups](ThreeFourFiveProductsComputeMordellWeilGroups/) — Deciding three-product systems computes Mordell–Weil groups of all full-2-torsion curves over Q (five products: all curves); so non-computable ranks force the product threshold m* = 3
<!-- three-four-five-products-compute-mordell-weil-groups:end -->


<!-- grothendieck-ring-localisation-question-is-sigma-one:start -->
- [GrothendieckRingLocalisationQuestionIsSigmaOne](GrothendieckRingLocalisationQuestionIsSigmaOne/) — whether a square-zero class x=[A_I]−[A] is killed by a power of L is one Σ⁰₁ sentence, equal over Q-bar and C; its independence would make K₀(Var)[L⁻¹] non-reduced.
<!-- grothendieck-ring-localisation-question-is-sigma-one:end -->


<!-- box-manin-systems-are-pisomorphic-to-sat:start -->
- [BoxManinSystemsArePIsomorphicToSat](BoxManinSystemsArePIsomorphicToSat/) — every box Manin problem BOX_N(B), for every nonzero B, is paddable and hence p-isomorphic to SAT whether or not Berman–Hartmanis holds; unbounded ones are computably isomorphic to K; with ETH false, box counting runs in 2^{O(s log log s/√log s)}
<!-- box-manin-systems-are-pisomorphic-to-sat:end -->


<!-- kernel-pieces-act-like-atoms-for-positive-transitive-operators:start -->
- [KernelPiecesActLikeAtomsForPositiveTransitiveOperators](KernelPiecesActLikeAtomsForPositiveTransitiveOperators/) — a kernel piece in some power of a positive ideal-irreducible operator acts like an atom (uniform local spectral radius bound, r_ess = r > 0), so no quasinilpotent construction gives a transitive kernel operator
<!-- kernel-pieces-act-like-atoms-for-positive-transitive-operators:end -->


<!-- decidability-frontier-hypothesis-worlds-atlas:start -->
- [DecidabilityFrontierHypothesisWorldsAtlas](DecidabilityFrontierHypothesisWorldsAtlas/) — Hypothesis worlds for the open decidability questions: H10 over C(t) with t would compute Picard numbers, four open problems over imaginary quadratic fields are one class, Th(R,exp) is never m-complete
<!-- decidability-frontier-hypothesis-worlds-atlas:end -->


<!-- complexity-hypothesis-worlds-for-box-manin-problems:start -->
- [ComplexityHypothesisWorldsForBoxManinProblems](ComplexityHypothesisWorldsForBoxManinProblems/) — ten complexity hypotheses pushed through the feasible Manin results: ∃ℝ = NP iff real rank-2 completion is in NP, the SDP threshold of two-term box systems in both UGC worlds, box counts above PH, and the classical pair contradictions killed with citations
<!-- complexity-hypothesis-worlds-for-box-manin-problems:end -->


<!-- integer-consensus-is-mortality-one-dimension-down:start -->
- [IntegerConsensusIsMortalityOneDimensionDown](IntegerConsensusIsMortalityOneDimensionDown/) — Exact consensus for d×d integer stochastic matrices is mortality in dimension d−1: cubic witnesses for DFAs (Shitov, Palomar 000042), open 2×2 mortality at d=3, undecidable with no computable Černý function at d≥4.
<!-- integer-consensus-is-mortality-one-dimension-down:end -->


<!-- manin-programme-hypothesis-worlds-index:start -->
- [ManinProgrammeHypothesisWorldsIndex](ManinProgrammeHypothesisWorldsIndex/) — ranked hypothesis-world fallout for the Manin programme: repaired BEX dichotomy ⇔ P = NP, one Diophantine class for six number-field questions vs Mazur, H₃ computes ranks with full 2-torsion
<!-- manin-programme-hypothesis-worlds-index:end -->


<!-- frustration-free-chain-gap-is-computable:start -->
- [FrustrationFreeChainGapIsComputable](FrustrationFreeChainGapIsComputable/) — the open-chain spectral gap of any frustration-free translation-invariant spin chain is a computable real (modulus ‖h‖/(n−2)), so every gap promise problem is decidable, in contrast with Bausch–Cubitt–Lucia–Pérez-García; plus a sharp open-chain version of the Palomar four-site threshold 1 − 1/√2
<!-- frustration-free-chain-gap-is-computable:end -->


<!-- no-loop-fails-over-every-finite-field-of-characteristic-two:start -->
- [NoLoopFailsOverEveryFiniteFieldOfCharacteristicTwo](NoLoopFailsOverEveryFiniteFieldOfCharacteristicTwo/) — Tang's counterexample generalizes to every char-2 field whose Galois group has order divisible by 3: no loop fails over all finite fields of char 2 (F_64 included), F̄_2(t), F_2((t)).
<!-- no-loop-fails-over-every-finite-field-of-characteristic-two:end -->


<!-- perfect-generation-on-kronecker-algebras-has-only-leavitt-witnesses-from-three-arrows:start -->
- [PerfectGenerationOnKroneckerAlgebrasHasOnlyLeavittWitnessesFromThreeArrows](PerfectGenerationOnKroneckerAlgebrasHasOnlyLeavittWitnessesFromThreeArrows/) — Perfect generation on the Kronecker algebras K_1, K_2 is decidable (finite witnesses); from three arrows non-generation can be witnessed only by Leavitt-type rings (K_3 localizes to M_2(L(1,2))).
<!-- perfect-generation-on-kronecker-algebras-has-only-leavitt-witnesses-from-three-arrows:end -->


<!-- polynomial-pell-solvability-co-rpand-every-ce-degree:start -->
- [PolynomialPellSolvabilityCoRPAndEveryCeDegree](PolynomialPellSolvabilityCoRPAndEveryCeDegree/) — Polynomial Pell solvability is in coRP over Q uniformly in the genus (P for fixed genus), decidable over finitely generated fields, and realises every c.e. degree over computable fields with one quartic family; crossover with the Lean-verified Abel theorem (Palomar 000020).
<!-- polynomial-pell-solvability-co-rpand-every-ce-degree:end -->


<!-- real-parameter-in-hilbert-tenth-costs-exactly-one-jump:start -->
- [RealParameterInHilbertTenthCostsExactlyOneJump](RealParameterInHilbertTenthCostsExactlyOneJump/) — Hilbert 10 over R or Q_p with a named parameter alpha is exactly alpha-jump (one field unknown suffices), over C the parameter is invisible: the two Martin branches, placed against the Kjos-Hanssen countable-to-one Part I (Palomar 000059).
<!-- real-parameter-in-hilbert-tenth-costs-exactly-one-jump:end -->


<!-- hexagon-weekly-top-twenty-crossover-round-two-index:start -->
- [HexagonWeeklyTopTwentyCrossoverRoundTwoIndex](HexagonWeeklyTopTwentyCrossoverRoundTwoIndex/) — index, round two: five packages on the open questions; HTP_n(Q) Sigma01-complete for n >= 27, no loop fails over every finite field of characteristic 2
<!-- hexagon-weekly-top-twenty-crossover-round-two-index:end -->


<!-- palomar-registry-crossover-index:start -->
- [PalomarRegistryCrossoverIndex](PalomarRegistryCrossoverIndex/) — index of four crossovers between Lean-verified Palomar registry entries and the Manin decidability programme: polynomial Pell in coRP, computable frustration-free gaps, consensus = mortality one dimension down, real parameters cost one jump
<!-- palomar-registry-crossover-index:end -->


<!-- shifted-lonely-runner-minimum-is-attained-rational-and-computable:start -->
- [ShiftedLonelyRunnerMinimumIsAttainedRationalAndComputable](ShiftedLonelyRunnerMinimumIsAttainedRationalAndComputable/) — Zhang's shifted lonely-runner minimum Γ(n) is attained and rational, and ε-approximate finite checking holds unconditionally, so Γ(n) is a computable real.
<!-- shifted-lonely-runner-minimum-is-attained-rational-and-computable:end -->


<!-- lower-oriented-general-position-every-value-npcomplete-counting-sharp-p:start -->
- [LowerOrientedGeneralPositionEveryValueNPCompleteCountingSharpP](LowerOrientedGeneralPositionEveryValueNPCompleteCountingSharpP/) — Deciding whether a connected graph has an orientation of general position number k is NP-complete for every fixed k, counting such orientations is #P-complete, and gp→ has a 3/2 approximation barrier.
<!-- lower-oriented-general-position-every-value-npcomplete-counting-sharp-p:end -->


<!-- perturbed-quadratic-value-sets-are-multiplicatively-primitive:start -->
- [PerturbedQuadraticValueSetsAreMultiplicativelyPrimitive](PerturbedQuadraticValueSetsAreMultiplicativelyPrimitive/) — Every o(√X)-perturbation of a quadratic value set with nonzero discriminant (incl. all triangular D(n)-shift sets) is totally multiplicatively primitive; exact dichotomy
<!-- perturbed-quadratic-value-sets-are-multiplicatively-primitive:end -->


<!-- lusternik-schnirelmann-category-decidable-cases:start -->
- [LusternikSchnirelmannCategoryDecidableCases](LusternikSchnirelmannCategoryDecidableCases/) — Is cat X <= n decidable for simply connected finite complexes? Decidable on every family tested (co-H recognition on two-cones, the unique-lift range with top cells of any dimension, the metastable range, cells linear over a wedge-type base); the bilinear encoding does not transfer because the unknown is a crossed homomorphism. General case open; conjecture: computable.
<!-- lusternik-schnirelmann-category-decidable-cases:end -->


<!-- pjordan-exponents-fill-one-to-two-with-exotic-values-above-two:start -->
- [PJordanExponentsFillOneToTwoWithExoticValuesAboveTwo](PJordanExponentsFillOneToTwoWithExoticValuesAboveTwo/) — Every real in [1,2] is a p-Jordan exponent (Kourovka 21.121), attained or not at will; for p = 2 the SL_2(2^f) and Suzuki families give infinitely many irrational exponents in (2,3); admissibility is undecidable for finitely presented groups.
<!-- pjordan-exponents-fill-one-to-two-with-exotic-values-above-two:end -->


<!-- explicit-four-unknown-equations-independent-of-pazfand-nf:start -->
- [ExplicitFourUnknownEquationsIndependentOfPAZFAndNF](ExplicitFourUnknownEquationsIndependentOfPAZFAndNF/) — For every consistent c.e. T (PA, ZF, NF) an explicit 4-unknown equation over ℕ (5 over ℤ) whose solvability is independent of T and equivalent to ¬Con(T), beating Carl–Moroz 4,384,552; 87 explicit and eventually-explicit 27 over ℚ.
<!-- explicit-four-unknown-equations-independent-of-pazfand-nf:end -->


<!-- solved-conjectures-crossover-index:start -->
- [SolvedConjecturesCrossoverIndex](SolvedConjecturesCrossoverIndex/) — Four crossovers of the solved-conjectures collection with Manin 7.2: lonely-runner minimum computable, p-Jordan exponent spectrum, gp-orientation NP/#P-completeness, perturbed quadratic sets m-primitive
<!-- solved-conjectures-crossover-index:end -->


<!-- busy-beaver-rows-for-weak-arithmetics-drop-to141-assuming-only-con-pa:start -->
- [BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA](BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA/) — The EFA, SEFA, PRA and Q rows of the BB independence table get 141 assuming only Con(PA) and Z gets 159 assuming Con(ZF); an equiconsistency barrier shows no unconditional row can be lowered by machine transfer.
<!-- busy-beaver-rows-for-weak-arithmetics-drop-to141-assuming-only-con-pa:end -->


<!-- hilbert-tenth-over-qunder-abc-with-twenty-two-unknowns:start -->
- [HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns](HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns/) — Under ordinary abc, H10 over Q is Sigma1-complete with 22 rational unknowns (recorded row 36), via the Sun-Xie four-unknown source and a three-square slot gadget; 22 also for the real cyclic cubics of conductor 7 and 9.
<!-- hilbert-tenth-over-qunder-abc-with-twenty-two-unknowns:end -->


<!-- conic-fibrations-cannot-define-the-integers-over-q:start -->
- [ConicFibrationsCannotDefineTheIntegersOverQ](ConicFibrationsCannotDefineTheIntegersOverQ/) — ℤ is not a thin set plus finitely many conic-bundle solvability sets, so a two-unknown Diophantine definition of ℤ over ℚ needs a genus ≥ 1 fibration and degree ≥ 3 in the unknowns; no record row changes.
<!-- conic-fibrations-cannot-define-the-integers-over-q:end -->


<!-- uniform-degree-rational-undecidability-with-twenty-seven-unknowns:start -->
- [UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns](UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns/) — The ZQ project uniform-degree undecidability rows 47/48/49/50 drop to 27/28/29/30 with the Sun-Xie five-integer source; explicit family at 29; Sun 27 has instance-dependent degree.
<!-- uniform-degree-rational-undecidability-with-twenty-seven-unknowns:end -->


<!-- alpoge-inputs-imply-the-odd-mass-hypotheses:start -->
- [AlpogeInputsImplyTheOddMassHypotheses](AlpogeInputsImplyTheOddMassHypotheses/) — Abc over Q(sqrt2) implies SD, OM and WM, and ordinary abc implies LT6, so every auxiliary-hypothesis row of the ZQ records holds under Alpöge's inputs and is dominated by 11/43/33; no count moves.
<!-- alpoge-inputs-imply-the-odd-mass-hypotheses:end -->


<!-- diophantine-and-busy-beaver-record-counts-index:start -->
- [DiophantineAndBusyBeaverRecordCountsIndex](DiophantineAndBusyBeaverRecordCountsIndex/) — index: our counts against the ℤℚ Diophantine Project and bbchallenge tables; H10(ℚ) under abc 36 → 22, uniform-degree transfers 47 → 27, explicit independent equations with 5 unknowns over ℤ
<!-- diophantine-and-busy-beaver-record-counts-index:end -->


<!-- superpermutation-sub-egan-exact-length:start -->
- [SuperpermutationSubEganExactLength](SuperpermutationSubEganExactLength/) — The Lean sub-Egan superpermutation (Left to Solve PR #252005) has exact length n!+(n−1)!+(n−2)!+(4/5)(n−3)!+(2n−7)(n−4)!/40, margin (6n−17)(n−4)!/40+n−3, coefficient 17/20 (weaker than Pantone's 43/80); statement faithful; base-to-all-n transfer principle.
<!-- superpermutation-sub-egan-exact-length:end -->


<!-- rosenfeld-vizing-fails-by-factor-near-d:start -->
- [RosenfeldVizingFailsByFactorNearD](RosenfeldVizingFailsByFactorNearD/) — Rosenfeld's generalization of Vizing's theorem fails for every d ≥ 10^8, by a factor d/(54000 ln²d), against the greedy bound d(r−1)+1; Lean refutation reconstructed and its statement checked faithful.
<!-- rosenfeld-vizing-fails-by-factor-near-d:end -->


<!-- erdos501-countable-case-is-not-chand-fails-whenever-non-nis-continuum:start -->
- [Erdos501CountableCaseIsNotCHAndFailsWheneverNonNIsContinuum](Erdos501CountableCaseIsNotCHAndFailsWheneverNonNIsContinuum/) — Erdős 501 for countable sets is equivalent to not-CH, and the full problem fails whenever the reals are an increasing chain of null sets (e.g. non(N) = c or add(N) = cov(N)), so it is independent of ZFC + c = aleph_2 and has no arithmetical or projective equivalent.
<!-- erdos501-countable-case-is-not-chand-fails-whenever-non-nis-continuum:end -->


<!-- bondy-conjecture-all-orders:start -->
- [BondyConjectureAllOrders](BondyConjectureAllOrders/) — Bondy's longest-cycle conjecture (min-degree form) for all orders: statement audit, proof reconstruction, exact integer sharpness for n >= k(k+2), and NP-completeness on the class.
<!-- bondy-conjecture-all-orders:end -->


<!-- large-cardinal-busy-beaver-rows-drop-to276-and181-under-stronger-consistency:start -->
- [LargeCardinalBusyBeaverRowsDropTo276And181UnderStrongerConsistency](LargeCardinalBusyBeaverRowsDropTo276And181UnderStrongerConsistency/) — ZFC + I3 proves huge, Woodin, 0#, subtle, weakly compact and Mahlo cardinals exist, so those Busy Beaver rows get 276 assuming Con(ZFC + I3), and the Mahlo row gets 181 assuming Con(ZFC + n-Mahlo); a barrier shows none can be made unconditional with these machines.
<!-- large-cardinal-busy-beaver-rows-drop-to276-and181-under-stronger-consistency:end -->


<!-- three-left-to-solve-lean-statements-are-faithful:start -->
- [ThreeLeftToSolveLeanStatementsAreFaithful](ThreeLeftToSolveLeanStatementsAreFaithful/) — Independent audit: the Lean statements of the Rosenfeld refutation, the sub-Egan superpermutations and Bondy's conjecture are faithful to their sources; the Rosenfeld numbers live only in a proof term.
<!-- three-left-to-solve-lean-statements-are-faithful:end -->


<!-- hadwiger-nelson-residual-question-is-pi01-and-tree3-extraction-needs-only-aca:start -->
- [HadwigerNelsonResidualQuestionIsPi01AndTree3ExtractionNeedsOnlyACA](HadwigerNelsonResidualQuestionIsPi01AndTree3ExtractionNeedsOnlyACA/) — Given non-5-colourability, Hadwiger–Nelson is one Π⁰₁ question; the TREE(3) bound on a 6-chromatic unit-distance graph comes from a subsystem of ACA, and field degree is at most exponential in the vertex count.
<!-- hadwiger-nelson-residual-question-is-pi01-and-tree3-extraction-needs-only-aca:end -->


<!-- rosenfeld-superperm-bondy-pi-one-classification:start -->
- [RosenfeldSuperpermBondyPiOneClassification](RosenfeldSuperpermBondyPiOneClassification/) — The three 12-11 Left to Solve results are Π⁰₁ sentences; Rosenfeld fails for every d in [2^128, (7/76)·2^192], needs d, r ≥ 3, and has a computable smallest counterexample (≤ 2^320 vertices); complexity placements for all three.
<!-- rosenfeld-superperm-bondy-pi-one-classification:end -->


<!-- left-to-solve-december-eleven-fallout:start -->
- [LeftToSolveDecemberElevenFallout](LeftToSolveDecemberElevenFallout/) — Index: five packages on the 12-11 Left to Solve results (Rosenfeld fails by a factor near d; Bondy all-orders reconstruction and sharpness; statement audit; exact sub-Egan length; Π⁰₁ classification).
<!-- left-to-solve-december-eleven-fallout:end -->


<!-- twenty-seven-unknown-rational-reduction-is-explicit-under-announced-effective-faltings-and-mordell:start -->
- [TwentySevenUnknownRationalReductionIsExplicitUnderAnnouncedEffectiveFaltingsAndMordell](TwentySevenUnknownRationalReductionIsExplicitUnderAnnouncedEffectiveFaltingsAndMordell/) — Using the announced effective Faltings and Mordell theorems, Sun's 27-unknown reduction becomes explicit, giving an explicit 27-unknown equation over Q equivalent to not-Con(T); explicit ternary Goldbach or GRH has no such effect.
<!-- twenty-seven-unknown-rational-reduction-is-explicit-under-announced-effective-faltings-and-mordell:end -->


<!-- glazer-programme-crossovers-index:start -->
- [GlazerProgrammeCrossoversIndex](GlazerProgrammeCrossoversIndex/) — Index of 11 crossover packages with E. Glazer's programme: H10(ℚ) unknowns 47→27 (abc 36→22), explicit Con(T) equations, Busy Beaver rows, Hadwiger–Nelson, Erdős #501.
<!-- glazer-programme-crossovers-index:end -->


<!-- manin-lean-disproof-is-dimension-zero:start -->
- [ManinLeanDisproofIsDimensionZero](ManinLeanDisproofIsDimensionZero/) — The Lean-accepted refutation of Manin's conjecture on Left to Solve uses a single point of P^1; with dimension >= 1 the same encoding holds for the Fermat cubic surface by deleting points one at a time.
<!-- manin-lean-disproof-is-dimension-zero:end -->


<!-- bivariate-mason-stothers-equality-is-one-variable:start -->
- [BivariateMasonStothersEqualityIsOneVariable](BivariateMasonStothersEqualityIsOneVariable/) — Equality deg rad(abc) = deg + 1 for coprime a + b = c in K[x,y] forces a, b, c to be polynomials in one linear form, answering two of the forbidden identities of MathOverflow 112662 unconditionally.
<!-- bivariate-mason-stothers-equality-is-one-variable:end -->


<!-- hilbert-system-decidability-is-sigma3-complete:start -->
- [HilbertSystemDecidabilityIsSigma3Complete](HilbertSystemDecidabilityIsSigma3Complete/) — Deciding whether a finite Hilbert system has a decidable derivability problem is Σ⁰₃-complete, sharpening a Lean-accepted disproof for MathOverflow 225204.
<!-- hilbert-system-decidability-is-sigma3-complete:end -->


<!-- abc-mordell-left-to-solve-fidelity-audit:start -->
- [AbcMordellLeftToSolveFidelityAudit](AbcMordellLeftToSolveFidelityAudit/) — Of ten Left to Solve abc/Mordell/Manin items marked solved, three are mistranslated or trivialised, one is vacuous, five are known and one is faithful; none settles an open problem.
<!-- abc-mordell-left-to-solve-fidelity-audit:end -->


<!-- decidable-plus-expansion-not-finitely-axiomatizable-over-induction:start -->
- [DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction](DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction/) — (ℕ; +, {2^{k!}}) is decidable but not finitely axiomatizable over induction, a short proof of the Lean-accepted negative answer to MathOverflow 452326 Q1, plus why Q2 needs nonstandard models.
<!-- decidable-plus-expansion-not-finitely-axiomatizable-over-induction:end -->


<!-- logic-audit-countable-provability-systems-are-finite:start -->
- [LogicAuditCountableProvabilitySystemsAreFinite](LogicAuditCountableProvabilitySystemsAreFinite/) — Fidelity audit of eight Left to Solve logic and Busy Beaver results: one vacuous, one vacuous for intended instances (its omega-rule makes countable provability systems finite), three weakened, three faithful.
<!-- logic-audit-countable-provability-systems-are-finite:end -->


<!-- waring-rank-of-the-three-by-three-determinant-is-eighteen:start -->
- [WaringRankOfTheThreeByThreeDeterminantIsEighteen](WaringRankOfTheThreeByThreeDeterminantIsEighteen/) — The 3×3 determinant is a sum of 18 cubes and no fewer: a human proof of the Lean-checked Left to Solve result, so det₃ has rank above border rank (18 > 17) and is harder than perm₃ (≤ 16).
<!-- waring-rank-of-the-three-by-three-determinant-is-eighteen:end -->


<!-- permanent-of-the-inverse-congruences-mod-twenty-four:start -->
- [PermanentOfTheInverseCongruencesModTwentyFour](PermanentOfTheInverseCongruencesModTwentyFour/) — Audit and proofs for the Lean-settled MathOverflow 513259 congruences: per(B) ≡ 1 mod 4 for every even-diagonal symmetric B of odd determinant, the reduction of the mod-24 law, and a conjectured mod-8 generalization (diagonal ≡ 0 mod 4).
<!-- permanent-of-the-inverse-congruences-mod-twenty-four:end -->


<!-- videla-char-two-lemma-fails-but-undecidability-stands:start -->
- [VidelaCharTwoLemmaFailsButUndecidabilityStands](VidelaCharTwoLemmaFailsButUndecidabilityStands/) — The Lean-accepted counterexample to Videla's Lemma 2.1 (MathOverflow 303716, PR #215855) is faithful but already in the question; we describe what the four equations actually define and why H10 for F(t) in characteristic 2 is unaffected.
<!-- videla-char-two-lemma-fails-but-undecidability-stands:end -->


<!-- algebraic-complexity-left-to-solve-fidelity-audit:start -->
- [AlgebraicComplexityLeftToSolveFidelityAudit](AlgebraicComplexityLeftToSolveFidelityAudit/) — Audit of eight Left to Solve algebraic-complexity items: the 3x3 matrix-multiplication border-rank entry only formalizes the known 17 to 20 bounds (value still open), several items are weakened or vacuous, and two are faithful real results.
<!-- algebraic-complexity-left-to-solve-fidelity-audit:end -->


<!-- left-to-solve-solved-items-crossed-with-our-work:start -->
- [LeftToSolveSolvedItemsCrossedWithOurWork](LeftToSolveSolvedItemsCrossedWithOurWork/) — Index of ten packages auditing 34 Left to Solve solved items against our work: Manin disproof mistranslated, Waring rank of det3 = 18 confirmed, several logic and abc items vacuous or weakened.
<!-- left-to-solve-solved-items-crossed-with-our-work:end -->


<!-- repaired-manin-holds-in-circle-method-range:start -->
- [RepairedManinHoldsInCircleMethodRange](RepairedManinHoldsInCircleMethodRange/) — The repaired Lean Manin statement (n ≥ 2, finite Gs, ρ = rank Pic) holds for every smooth Fano hypersurface with n ≥ (d−1)2^d, with c = 𝔖J/(2ζ(n+1−d)), and down to n ≥ 9 (cubics) / 29 (quartics) via a weighted-to-box transfer lemma; explicit open-region table.
<!-- repaired-manin-holds-in-circle-method-range:end -->


<!-- abc-implies-goormaghtigh-finiteness:start -->
- [AbcImpliesGoormaghtighFiniteness](AbcImpliesGoormaghtighFiniteness/) — Conditional on abc (any exponent below 19/18): Goormaghtigh's equation has finitely many solutions, including the length-three and length-four cases left open by the published abc argument; explicit box under the announced abc inequality.
<!-- abc-implies-goormaghtigh-finiteness:end -->


<!-- repaired-manin-cubic-gap-diagonal-only:start -->
- [RepairedManinCubicGapDiagonalOnly](RepairedManinCubicGapDiagonalOnly/) — Repaired Manin statement for cubics below nine variables: proved for diagonal cubics with n >= 7, reduced to a Hessian-layer bound for general nonary cubics, and no conditional case is discharged by known L-function inputs.
<!-- repaired-manin-cubic-gap-diagonal-only:end -->


<!-- partition-principle-fails-in-permutation-models-with-free-swaps:start -->
- [PartitionPrincipleFailsInPermutationModelsWithFreeSwaps](PartitionPrincipleFailsInPermutationModelsWithFreeSwaps/) — No-go (partial): a free-swap symmetry argument refutes the partition principle in every permutation model with full symmetric group and ideal or partition supports, including the countable-support Fraenkel and countable partition models where DC and AC_WO hold; PP => AC itself stays open.
<!-- partition-principle-fails-in-permutation-models-with-free-swaps:end -->


<!-- repaired-manin-holds-for-linear-and-quadric-hypersurfaces:start -->
- [RepairedManinHoldsForLinearAndQuadricHypersurfaces](RepairedManinHoldsForLinearAndQuadricHypersurfaces/) — The repaired Lean Manin statement (n ≥ 2, finite Gs, ρ = rank Pic) holds for every smooth hypersurface of degree ≤ 2 (B, B log B for split quadric surfaces), robustly in Gs, with a fidelity audit and a draft Lean statement with computable ρ.
<!-- repaired-manin-holds-for-linear-and-quadric-hypersurfaces:end -->


<!-- theory-of-ct-is-acomputable-field-theory-and-computes-picard-numbers:start -->
- [TheoryOfCtIsAComputableFieldTheoryAndComputesPicardNumbers](TheoryOfCtIsAComputableFieldTheoryAndComputesPicardNumbers/) — PARTIAL on the decidability of C(t): the theory equals that of the computable field K_omega(t) (so it is below 0^(omega)), the parameter-free theory is decidable at level one and absorbs H10(C(t)) at level two, and decidability would compute Picard numbers of all elliptic surfaces over Qbar.
<!-- theory-of-ct-is-acomputable-field-theory-and-computes-picard-numbers:end -->


<!-- laurent-series-decidability-entry-under-each-reading:start -->
- [LaurentSeriesDecidabilityEntryUnderEachReading](LaurentSeriesDecidabilityEntryUnderEachReading/) — Typecheck and reductions for "Laurent series over Z_p": Z_p((t)) is not a field, the ring Z_p((t)) and the Cohen field of F_p((t)) are at least as hard as F_p((t)) (the Cohen field exactly as hard), Q_p((t)) is decidable with and without t; F_p((t)) itself stays open.
<!-- laurent-series-decidability-entry-under-each-reading:end -->


<!-- repaired-manin-index-one-has-no-known-case:start -->
- [RepairedManinIndexOneHasNoKnownCase](RepairedManinIndexOneHasNoKnownCase/) — Repaired Manin statement in index one: lines are removable, the cubic-surface exponent is independent of the open set, ρ-free is no easier, and no smooth index-one case is known.
<!-- repaired-manin-index-one-has-no-known-case:end -->


<!-- repaired-manin-statement-known-and-open-regions:start -->
- [RepairedManinStatementKnownAndOpenRegions](RepairedManinStatementKnownAndOpenRegions/) — Map of the repaired Left to Solve Manin statement: proved for d ≤ 2, the Birch range and diagonal cubics with n ≥ 7; open for cubics with 3 ≤ n ≤ 8 and for every index-one case, including all smooth cubic surfaces.
<!-- repaired-manin-statement-known-and-open-regions:end -->


<!-- unit-rank-barrier-for-polynomial-time-explicit-class-field-theory:start -->
- [UnitRankBarrierForPolynomialTimeExplicitClassFieldTheory](UnitRankBarrierForPolynomialTimeExplicitClassFieldTheory/) — Polynomial-time explicit class field theory with reciprocity exists for Q and imaginary quadratic fields, and for any other field would put unit-subgroup membership mod m in P; computability alone trivialises Hilbert 12.
<!-- unit-rank-barrier-for-polynomial-time-explicit-class-field-theory:end -->


<!-- elliptic-modular-values-hilbert-twelve-no-go:start -->
- [EllipticModularValuesHilbertTwelveNoGo](EllipticModularValuesHilbertTwelveNoGo/) — Exponential and elliptic modular values generate K^ab exactly for K = ℚ and imaginary quadratic K; for every other K they add only a pro-2 extension over the cyclotomic-CM part and miss an ℓ-part for every odd ℓ.
<!-- elliptic-modular-values-hilbert-twelve-no-go:end -->


<!-- cmfield-abelian-residue-is-local-signs:start -->
- [CMFieldAbelianResidueIsLocalSigns](CMFieldAbelianResidueIsLocalSigns/) — For a CM field K, CM values plus F^ab reach K^ab up to an explicit elementary abelian 2-group of finite-place signs of F, infinite iff [F:Q] >= 2.
<!-- cmfield-abelian-residue-is-local-signs:end -->


<!-- two-primes-suffice-for-brumer-stark-class-field-theory:start -->
- [TwoPrimesSufficeForBrumerStarkClassFieldTheory](TwoPrimesSufficeForBrumerStarkClassFieldTheory/) — For totally real F, Brumer–Stark units at just two primes (one rational prime if F ≠ ℚ) plus n square roots generate F^ab; one prime never suffices.
<!-- two-primes-suffice-for-brumer-stark-class-field-theory:end -->


<!-- subfield-and-cmreduction-dichotomy-for-hilbert-twelve:start -->
- [SubfieldAndCMReductionDichotomyForHilbertTwelve](SubfieldAndCMReductionDichotomyForHilbertTwelve/) — CM theory plus all proper subfields give K^ab up to finite exponent iff a permutation-module deficiency d(K) vanishes; otherwise the residue has infinite l-rank for every l (complex cubics: d = 2).
<!-- subfield-and-cmreduction-dichotomy-for-hilbert-twelve:end -->


<!-- archimedean-rank-one-stark-is-pi-zero-one:start -->
- [ArchimedeanRankOneStarkIsPiZeroOne](ArchimedeanRankOneStarkIsPiZeroOne/) — The open archimedean rank-one Stark conjecture over totally real fields reduces to ray class instances and is a single Π⁰₁ sentence, with an explicit finite candidate list per instance.
<!-- archimedean-rank-one-stark-is-pi-zero-one:end -->


<!-- hilbert-twelfth-problem-december-eleven-index:start -->
- [HilbertTwelfthProblemDecemberElevenIndex](HilbertTwelfthProblemDecemberElevenIndex/) — Index of six Hilbert-12 packages: two-prime Brumer–Stark generation, Stark as Π⁰₁, CM 2-gap, subfield dichotomy, elliptic-modular no-go, unit-rank complexity barrier
<!-- hilbert-twelfth-problem-december-eleven-index:end -->


<!-- number-field-hilbert-tenth-reduces-to-polynomial-mordell-for-humbert-twists:start -->
- [NumberFieldHilbertTenthReducesToPolynomialMordellForHumbertTwists](NumberFieldHilbertTenthReducesToPolynomialMordellForHumbertTwists/) — REDUCTION, all number fields: the height hypothesis behind arXiv 2612.08971 is exactly a polynomial Mordell bound for quadratic twists of one genus-5 Humbert curve, implied by abc and by a polynomial effective Shafarevich bound for fake elliptic curves; total reality is used in exactly five steps, all in the height bound; no new field is settled.
<!-- number-field-hilbert-tenth-reduces-to-polynomial-mordell-for-humbert-twists:end -->


<!-- no-uniform-diophantine-definition-of-integers-across-cmor-totally-real-fields:start -->
- [NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields](NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields/) — NO-GO, proved: for every existential formula (and every many-one reduction from H10 over the integers) there is a CM, respectively totally real, field beyond which it fails in every larger such field, via the PAC field ℚ^tr(i) = ℚ^cm and FHV; so definitions of ℤ in totally real fields have sizes tending to infinity along every exhausting tower.
<!-- no-uniform-diophantine-definition-of-integers-across-cmor-totally-real-fields:end -->


<!-- wikipedia-unsolved-list-four-entries-index:start -->
- [WikipediaUnsolvedListFourEntriesIndex](WikipediaUnsolvedListFourEntriesIndex/) — Index: partial, conditional and no-go results on four Wikipedia-listed open problems (Goormaghtigh, PP vs AC, decidability of ℂ(t) and Laurent series, H10 over number fields); none solved
<!-- wikipedia-unsolved-list-four-entries-index:end -->


<!-- trap-field-law-is-unconditional-for-every-uniformization:start -->
- [TrapFieldLawIsUnconditionalForEveryUniformization](TrapFieldLawIsUnconditionalForEveryUniformization/) — With Z Diophantine in every number field and the Alpöge et al. Zilber-Pink statements, special points of every classical uniformization are 1-complete upstairs and decidable downstairs; CM-power exponentials close, and only second-type unitary division data stay open upstairs.
<!-- trap-field-law-is-unconditional-for-every-uniformization:end -->


<!-- hilbert-tenth-is-undecidable-over-every-subring-of-every-number-field:start -->
- [HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField](HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField/) — For every number field K one integer polynomial defines Z inside every subring of K (totally imaginary K included, via a denominator polynomial with no root in K and a root mod every n), so one reduction makes H10 undecidable over all subrings of K; 102/115 unknowns for every subring of a real/imaginary quadratic field.
<!-- hilbert-tenth-is-undecidable-over-every-subring-of-every-number-field:end -->


<!-- unit-dilation-law-over-every-number-field:start -->
- [UnitDilationLawOverEveryNumberField](UnitDilationLawOverEveryNumberField/) — Every group with a scalar dilation has Sigma^0_1-complete equations over every number field (SL_2(K), Aff(K) included); scales on O_{K,S}-points are S-units, and an O_K/K flip can occur only over imaginary quadratic fields, where Aff and B_2 flip.
<!-- unit-dilation-law-over-every-number-field:end -->


<!-- two-left-unknown-bilinear-systems-are-npcomplete-and-the-curve-layer-is-decidable-over-every-number-field:start -->
- [TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField](TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField/) — PolyThue now holds, so BLIN_2 is NP-complete and THUE is in NP; the curve layer is decidable uniformly over every number field, and the dimension of undecidability satisfies 2 <= d(O_{K,S}) < infinity for every K (d(Q) <= 21, quadratic K <= 100/113).
<!-- two-left-unknown-bilinear-systems-are-npcomplete-and-the-curve-layer-is-decidable-over-every-number-field:end -->


<!-- prenex-fragments-of-every-number-field-realise-the-arithmetical-hierarchy:start -->
- [PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy](PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy/) — For every number field K and every n, the true prenex sentences of K with n quantifier blocks are exactly Sigma^0_n-complete, parameter-free too; H10(K) is 1-complete, natural Diophantine questions over K sit at exact levels, and frontier-table rows over K become 1-complete.
<!-- prenex-fragments-of-every-number-field-realise-the-arithmetical-hierarchy:end -->


<!-- manin-conjecture-holds-over-every-number-field:start -->
- [ManinConjectureHoldsOverEveryNumberField](ManinConjectureHoldsOverEveryNumberField/) — Manin's fixed-bilinear problem is Σ⁰₁-complete over every number field for every nonzero B, already with integer data; the rational-target extension dichotomy, homogeneous bilinear systems and rational lines follow over every number field.
<!-- manin-conjecture-holds-over-every-number-field:end -->


<!-- mazur-topology-conjecture-fails-at-every-place-of-every-number-field:start -->
- [MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField](MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField/) — Over every number field, smooth projective varieties with dense K-points violate Mazur's topology conjecture at every real and complex place (continuum many components) and the Cornelissen-Zahidi analogue at every finite place, simultaneously in adelic form.
<!-- mazur-topology-conjecture-fails-at-every-place-of-every-number-field:end -->


<!-- confirmed-alpoge-theorems-promotion-ledger-and-the-hypotheses-that-remain:start -->
- [ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain](ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain/) — Ledger of about sixty packages formerly conditional on Alpöge's statements or abc, with the hypotheses that stay open (Baker's explicit abc, Sha/BSD, coregularity, rank stability); HTP_22(Q) Sigma01-complete, and the O_{K,S} multiplication ladder proved at both ends for every K.
<!-- confirmed-alpoge-theorems-promotion-ledger-and-the-hypotheses-that-remain:end -->


<!-- number-field-residue-fields-force-undecidable-hilbert-tenth:start -->
- [NumberFieldResidueFieldsForceUndecidableHilbertTenth](NumberFieldResidueFieldsForceUndecidableHilbertTenth/) — Every field of characteristic 0 with a number-field residue place has Sigma^0_1-hard H10 by a many-one reduction (Poonen projective models plus the valuative criterion, no embedded-residue hypothesis); every finitely generated field of characteristic 0 has Sigma^0_1-complete H10.
<!-- number-field-residue-fields-force-undecidable-hilbert-tenth:end -->


<!-- manin-conjecture-holds-over-every-ring-of-sintegers:start -->
- [ManinConjectureHoldsOverEveryRingOfSIntegers](ManinConjectureHoldsOverEveryRingOfSIntegers/) — Manin's fixed-bilinear problem is Σ⁰₁-hard over every O_{K,S}, any set S, by one reduction; over each subring of ℚ it has exactly the degree of Hilbert's tenth problem.
<!-- manin-conjecture-holds-over-every-ring-of-sintegers:end -->


<!-- uniform-diophantine-integers-across-number-fields:start -->
- [UniformDiophantineIntegersAcrossNumberFields](UniformDiophantineIntegersAcrossNumberFields/) — Definitions of Z in number fields can be parameter-free but never uniform along a family cofinal in a large algebraic field (all number fields, all totally real, all totally p-adic); recognising a definition is Pi^0_2-complete; Z is Diophantine in an infinite algebraic field iff one formula is sound along its number subfields.
<!-- uniform-diophantine-integers-across-number-fields:end -->


<!-- few-left-unknowns-over-every-number-field:start -->
- [FewLeftUnknownsOverEveryNumberField](FewLeftUnknownsOverEveryNumberField/) — Over every number field K the left-unknown threshold of bilinear systems is finite and pinned to {n*(K), n*(K)+1} by the unknown threshold of Hilbert's tenth problem; three left unknowns reduce to genus-one curves.
<!-- few-left-unknowns-over-every-number-field:end -->


<!-- abelian-images-and-diophantine-integers-over-every-number-field:start -->
- [AbelianImagesAndDiophantineIntegersOverEveryNumberField](AbelianImagesAndDiophantineIntegersOverEveryNumberField/) — Abelian-variety images of K-points in an integer-valued variety lie in finitely many fibres, so one- and finitely-many-map arithmetic Bombieri-Lang forms fail over every number field; the Hindry-Silverman union form stays open because the deduction that refuted it has a gap.
<!-- abelian-images-and-diophantine-integers-over-every-number-field:end -->


<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-with-five-gaps:start -->
- [HilbertTenthOverNumberFieldsLeanFromAlpogeAbcWithFiveGaps](HilbertTenthOverNumberFieldsLeanFromAlpogeAbcWithFiveGaps/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus five named gaps in Theorem B of arXiv 2612.08971 (partial formalization; Lemma 5.1 and the DPRM transfer fully proved)
<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-with-five-gaps:end -->


<!-- h10-every-number-field-consequences-index:start -->
- [H10EveryNumberFieldConsequencesIndex](H10EveryNumberFieldConsequencesIndex/) — Index of thirteen packages propagating "ℤ Diophantine in every number field" (Alpöge et al. confirmed + Bhargava–Burungale) through field laws, Manin 7.2, the Hexagon frontiers and unknown counts.
<!-- h10-every-number-field-consequences-index:end -->


<!-- diophantine-sets-over-subrings-of-number-fields-are-enumerable-from-the-ring:start -->
- [DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing](DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing/) — Matiyasevich theorem for every subring R of every number field: Diophantine over R = enumeration reducible to R; HTP(O_{F,S}) is the enumeration jump of S, invariant under base change, with Turing spectrum exactly the cone above 0′.
<!-- diophantine-sets-over-subrings-of-number-fields-are-enumerable-from-the-ring:end -->


<!-- one-equation-independent-over-every-subring-of-anumber-field:start -->
- [OneEquationIndependentOverEverySubringOfANumberField](OneEquationIndependentOverEverySubringOfANumberField/) — For every number field F and consistent c.e. T, one zero-free integer polynomial whose unsolvability T proves over no c.e. subring of F; independence counts 22 for Q, 101/114 for quadratic fields.
<!-- one-equation-independent-over-every-subring-of-anumber-field:end -->


<!-- npequals-dover-number-fields-is-one-question-about-short-definitions-of-the-integers:start -->
- [NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers](NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers/) — NP = D over a number field F or O_{F,S} (S finite) iff Z has a short-witness Diophantine definition there; such definitions pass to subfields and to O_{F,S}, so NP = D over any number field implies it over Q.
<!-- npequals-dover-number-fields-is-one-question-about-short-definitions-of-the-integers:end -->


<!-- number-field-cores-characterise-diophantine-integers-in-characteristic-zero-fields:start -->
- [NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields](NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields/) — In any field of characteristic 0, Z is Diophantine iff some Diophantine set inside a number field meets N in positive density; Diophantine Z goes down finite extensions, Q(t) is the hardest rational function field, and large (incl. PAC Northcott) fields have no core.
<!-- number-field-cores-characterise-diophantine-integers-in-characteristic-zero-fields:end -->


<!-- two-elliptic-surface-conjectures-make-integers-diophantine-in-every-unirational-function-field-over-anumber-field:start -->
- [TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField](TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField/) — Under the two Garcia-Fritz–Pasten elliptic-surface conjectures (over Q and C only), one parameter-free formula defines Z in every field between F and F(z_1,...,z_n), for every number field F; unconditionally given the rational-curve finiteness, the positive-rank fibre set over F is Diophantine in all of them.
<!-- two-elliptic-surface-conjectures-make-integers-diophantine-in-every-unirational-function-field-over-anumber-field:end -->


<!-- non-big-galois-algebraic-fields-realise-the-first-order-top-in-every-turing-degree:start -->
- [NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree](NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree/) — Th(L) <=_T Root(L)^(omega) for every algebraic field, and multiquadratic K_S attain it: Th(K_S) =_m Th(N,+,*,S), so every Turing degree d is deg Root of an algebraic field whose theory has degree d^(omega); Z is parameter-free definable in every non-big Galois algebraic field.
<!-- non-big-galois-algebraic-fields-realise-the-first-order-top-in-every-turing-degree:end -->


<!-- hasse-principle-and-brauer-manin-sufficiency-are-undecidable-over-every-number-field:start -->
- [HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField](HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField/) — Over every number field, deciding whether a projective geometrically integral variety satisfies the Hasse principle is Sigma^0_1-complete, and deciding whether the Brauer-Manin obstruction is the only one is Sigma^0_1-hard; curves obey Mazur at every place, so a Mazur counterexample has dimension between 2 and n_Z(K)+1.
<!-- hasse-principle-and-brauer-manin-sufficiency-are-undecidable-over-every-number-field:end -->


<!-- triangular-groups-over-every-subring-of-anumber-field-have-undecidable-equations-and-congruence-bianchi-groups-do-not:start -->
- [TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot](TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot/) — Explicit commutator equations interpret R in B_3(R) and U_3(R), so their Diophantine problem is Sigma^0_1-hard over every subring of every number field (B_3 never flips), while torsion-free congruence Bianchi groups Gamma(m), m >= 5, have decidable existential theory against Sigma^0_1-complete SL_2(K).
<!-- triangular-groups-over-every-subring-of-anumber-field-have-undecidable-equations-and-congruence-bianchi-groups-do-not:end -->


<!-- anisotropic-rotation-groups-have-undecidable-existential-theory-over-every-number-field:start -->
- [AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) — Anticommutation of pure quaternions encodes the projective plane with its polarity inside D^x, so the existential theory with constants of D^x and of every anisotropic SO(q)(K), q ternary (e.g. the rational rotation group SO(3)(Q)), is Sigma^0_1-complete over every number field; the Diophantine problem reduces to one affine-point predicate.
<!-- anisotropic-rotation-groups-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- the-bhargava-burungale-construction-is-uniformly-computable-in-the-number-field:start -->
- [TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField](TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField/) — Every step of the number-field Diophantine definition of Z is computable from K except one Pheidas predicate; computable definitions of Z across number fields exist iff computable Pheidas predicates do.
<!-- the-bhargava-burungale-construction-is-uniformly-computable-in-the-number-field:end -->


<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-principal-ring-of-sintegers:start -->
- [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers](TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers/) — BLIN_2 is decidable over every principal ring of S-integers of a number field (so over O_K for class number one, and over O_{K,S} for all large S); for general O_{K,S} one class-twisted branch remains.
<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-principal-ring-of-sintegers:end -->


<!-- unknown-counts-for-the-integers-across-number-fields-reduce-to-one-integrality-predicate:start -->
- [UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate](UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate/) — The number-field definition of Z has boundedly many unknowns except for one norm-polynomial integrality predicate and per-place conditions; an absolute N for all K reduces to a bounded-size superset of O_F without negative odd valuations (partial).
<!-- unknown-counts-for-the-integers-across-number-fields-reduce-to-one-integrality-predicate:end -->


<!-- h10-every-number-field-consequences-round-two-index:start -->
- [H10EveryNumberFieldConsequencesRoundTwoIndex](H10EveryNumberFieldConsequencesRoundTwoIndex/) — Round two: twelve more packages from ℤ Diophantine in every number field (Matiyasevich over every subring, Hasse principle undecidable over every K, first-order top in every degree, group equations, uniformity).
<!-- h10-every-number-field-consequences-round-two-index:end -->


<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-nine-classical-gaps:start -->
- [HilbertTenthOverNumberFieldsLeanFromAlpogeAbcNineClassicalGaps](HilbertTenthOverNumberFieldsLeanFromAlpogeAbcNineClassicalGaps/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus nine named inputs (published classical theorems and steps of arXiv 2612.08971 / 2611.16130 v1); the Néron–Tate, height-basis and coordinate gaps are now proved (partial formalization, supersedes the five-gap version)
<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-nine-classical-gaps:end -->


<!-- diophantine-sets-over-rings-of-integers-of-totally-real-algebraic-fields-are-enumerable-from-the-root-set:start -->
- [DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet](DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet/) — MRDP over rings of integers of infinite totally real fields with Diophantine Z: Diophantine subsets of N are exactly the sets enumeration reducible to the root set; HTP is the enumeration jump and the prenex shift is 0.
<!-- diophantine-sets-over-rings-of-integers-of-totally-real-algebraic-fields-are-enumerable-from-the-root-set:end -->


<!-- rings-of-integers-of-totally-real-algebraic-fields-attain-the-existential-top-in-every-degree-above-zero-jump:start -->
- [RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump](RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump/) — For every D above the halting set, a diophantine-stable totally real tower L_D with Root(L_D) of degree D and HTP(O_{L_D}) of degree D' (prenex shift 0, Manin bilinear problem at D'); also degree 0 via Q(zeta_{p^inf})^+.
<!-- rings-of-integers-of-totally-real-algebraic-fields-attain-the-existential-top-in-every-degree-above-zero-jump:end -->


<!-- one-equation-independent-over-every-rank-stable-totally-real-ring-of-integers:start -->
- [OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers](OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers/) — One reduction and one independent zero-free equation valid simultaneously over the rings of integers of all totally real algebraic fields over which a fixed rank-positive elliptic curve gains no rank, finite and infinite degree.
<!-- one-equation-independent-over-every-rank-stable-totally-real-ring-of-integers:end -->


<!-- finite-dimensional-algebras-over-every-number-field-have-undecidable-equations-exactly-when-the-product-is-nonzero:start -->
- [FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero](FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero/) — Every finite-dimensional algebra over a number field (associative, Lie, Jordan, octonion, nilpotent) has Sigma^0_1-complete equations with constants iff its product is nonzero (Garreta-Miasnikov-Ovchinnikov ring of scalars plus Z Diophantine in every number field); constant-free equations in central simple algebras and Manin bilinear problems for multiplication are Sigma^0_1-complete too.
<!-- finite-dimensional-algebras-over-every-number-field-have-undecidable-equations-exactly-when-the-product-is-nonzero:end -->


<!-- quadratically-many-predicate-tests-suffice-for-integrality-in-every-number-field:start -->
- [QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField](QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField/) — A Diophantine O_F-superset without negative odd valuations needs only n^2 Pheidas-predicate tests (not binom(2n,n)), so the unknown count of the Bhargava-Burungale definition of Z drops from exponential to quadratic in the degree.
<!-- quadratically-many-predicate-tests-suffice-for-integrality-in-every-number-field:end -->


<!-- rotation-groups-of-every-quadratic-form-of-dimension-three-or-at-least-five-have-undecidable-existential-theory-over-every-number-field:start -->
- [RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField](RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField/) — For every number field K, the existential theory of SO(q)(K) is Sigma^0_1-complete for every quadratic form of dimension 3 or at least 5 (anisotropic higher-rank forms via centralisers reducing to SO(3) times a finite 2-group), O(q)(K) likewise for anisotropic q; DP of B_n(R), n >= 3, and of rank >= 2 Chevalley groups is Sigma^0_1-hard over every subring of every number field.
<!-- rotation-groups-of-every-quadratic-form-of-dimension-three-or-at-least-five-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- two-left-unknown-bilinear-systems-over-every-ring-of-sintegers-are-decidable-off-the-unit-orbit-branch:start -->
- [TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch](TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch/) — BLIN_2 over every O_{K,S}: the class-twisted branch with one boundary point is decided by a Chebotarev norm-class criterion, and only an infinite-unit-orbit sub-branch remains, stated exactly.
<!-- two-left-unknown-bilinear-systems-over-every-ring-of-sintegers-are-decidable-off-the-unit-orbit-branch:end -->


<!-- smooth-projective-rational-points-and-the-hasse-principle-are-many-one-complete-in-bounded-dimension-over-every-number-field:start -->
- [SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField](SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField/) — Over every number field K, one computable everywhere locally soluble smooth projective geometrically integral variety of dimension n+3 per instance: K-points, the Hasse principle and K-rational curves on such varieties are many-one Sigma01-complete in every dimension d >= n_K+3.
<!-- smooth-projective-rational-points-and-the-hasse-principle-are-many-one-complete-in-bounded-dimension-over-every-number-field:end -->


<!-- computable-definitions-of-the-integers-across-number-fields-are-equivalent-to-computable-pheidas-predicates-along-one-tower:start -->
- [ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower](ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower/) — Computable choice of Diophantine definitions of Z across number fields is equivalent to computable Pheidas predicates along one cofinal chain (descent by Weil restriction); witness bounds give a 0-prime choice; unconditional computability stays open.
<!-- computable-definitions-of-the-integers-across-number-fields-are-equivalent-to-computable-pheidas-predicates-along-one-tower:end -->


<!-- group-algebras-enveloping-algebras-and-weyl-algebras-over-every-number-field-have-undecidable-equations:start -->
- [GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations](GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations/) — Over every number field K, D(A) is Sigma^0_1-hard for every augmented K-algebra (K[G] for every group G, every enveloping algebra U(g), Hopf algebras), every finitely generated algebra with a finite-dimensional representation, and every finitely generated algebra whose centre maps to a number field (Weyl algebras, quantum tori; A_1(K) even constant-free); Witt rings with a real place are Sigma^0_1-complete and Br(K) has decidable existential theory.
<!-- group-algebras-enveloping-algebras-and-weyl-algebras-over-every-number-field-have-undecidable-equations:end -->


<!-- diophantine-witness-varieties-for-the-integers-are-not-unirational-and-surface-counterexamples-to-mazur-are-confined:start -->
- [DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined](DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined/) — Witness components of any Diophantine definition of an infinite set of integers over any number field are never dominated by P^m x A (so never unirational or rational); surface counterexamples to Mazur and to the Bombieri-Lang union form are confined to four classes.
<!-- diophantine-witness-varieties-for-the-integers-are-not-unirational-and-surface-counterexamples-to-mazur-are-confined:end -->


<!-- rational-curves-hasse-failures-and-other-decision-problems-on-varieties-over-every-number-field:start -->
- [RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField](RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField/) — Over every number field: rational curves through a given point are Sigma01-complete (cones), every c.e. obstruction misses infinitely many smooth projective Hasse failures in each dimension >= n_K+3, and a decidable/undecidable/open table for index, zero-cycles, periods, weak approximation and unirationality.
<!-- rational-curves-hasse-failures-and-other-decision-problems-on-varieties-over-every-number-field:end -->


<!-- h10-every-number-field-consequences-round-three-index:start -->
- [H10EveryNumberFieldConsequencesRoundThreeIndex](H10EveryNumberFieldConsequencesRoundThreeIndex/) — Round three: twelve more packages (smooth projective Hasse principle many-one complete in bounded dimension, finite-dimensional algebras dichotomy, group algebras, rotation groups, totally real towers); corrects the ℚ unknown count to 27.
<!-- h10-every-number-field-consequences-round-three-index:end -->


<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-ten-narrow-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanFromAlpogeAbcTenNarrowInputs](HilbertTenthOverNumberFieldsLeanFromAlpogeAbcTenNarrowInputs/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus ten narrow named inputs; Rumely, Siegel, Denef, formal groups proved; unpublished dependency removed (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-from-alpoge-abc-ten-narrow-inputs:end -->


<!-- rings-of-integers-of-totally-real-algebraic-fields-realise-every-hilbert-tenth-degree-above-zero-jump:start -->
- [RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump](RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump/) — A decidable Mazur-Rubin Selmer certificate makes diophantine-stable totally real towers computable from any D: Root(L_D) of degree D, HTP(O_{L_D}) of degree D', so the HTP degrees of these rings are exactly the cone above 0'.
<!-- rings-of-integers-of-totally-real-algebraic-fields-realise-every-hilbert-tenth-degree-above-zero-jump:end -->


<!-- norm-one-quaternion-groups-and-four-dimensional-rotation-groups-have-undecidable-existential-theory-over-every-number-field:start -->
- [NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) — A trace-detected conjugacy test, made norm-one by points on a Chatelet surface, interprets the anisotropic plane in SL_1(D): the existential theory of SL_1(D)(K), PSL_1(D)(K), SO(q)(K) for dim 4 with square discriminant, and O(q)(K) for every anisotropic q of dim >= 3 is Sigma^0_1-complete over every number field.
<!-- norm-one-quaternion-groups-and-four-dimensional-rotation-groups-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- unitriangular-groups-over-every-subring-of-anumber-field-have-diophantine-problem-equivalent-to-the-ring:start -->
- [UnitriangularGroupsOverEverySubringOfANumberFieldHaveDiophantineProblemEquivalentToTheRing](UnitriangularGroupsOverEverySubringOfANumberFieldHaveDiophantineProblemEquivalentToTheRing/) — A double centraliser of elementary unipotents is a Heisenberg group, so DP(U_n(R)), DP(B_n(R)) (n >= 3) and DP(H_{2m+1}(R)) are many-one equivalent to D(R) for every commutative ring R; over every subring of every number field they are Sigma^0_1-hard, and over subrings of Q they realise exactly the degrees of HTP(Z[1/S]).
<!-- unitriangular-groups-over-every-subring-of-anumber-field-have-diophantine-problem-equivalent-to-the-ring:end -->


<!-- two-left-unknown-bilinear-systems-over-afixed-ring-of-sintegers-have-polynomial-witnesses-off-the-unit-orbit-branch:start -->
- [TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch](TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch/) — For fixed K and S, every solvable two-left-unknown bilinear system over O_{K,S} outside the unit-orbit branch has a polynomial-size solution (ERH via Bach's bound for the class-twisted branch, uniform abc for three-zero points), so that part is in NP and NP membership reduces to the unit-orbit branch.
<!-- two-left-unknown-bilinear-systems-over-afixed-ring-of-sintegers-have-polynomial-witnesses-off-the-unit-orbit-branch:end -->


<!-- sol-lattices-and-full-bianchi-groups-reduce-to-exponential-module-and-twisted-hyperbolic-equations:start -->
- [SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations](SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations/) — Partial: DP of O ⋊ U (Sol lattices, Aff and Borel subgroups over every O_{F,S}) is many-one equivalent to an exponential-module problem on which Z-Diophantine gives no lower bound and whose pure-unit fragment is decidable by the confirmed effective subspace theorem; full Bianchi groups reduce to twisted equations in a torsion-free relatively hyperbolic group; both remain open.
<!-- sol-lattices-and-full-bianchi-groups-reduce-to-exponential-module-and-twisted-hyperbolic-equations:end -->


<!-- brauer-manin-sufficiency-for-the-hasse-principle-is-many-one-complete-over-every-number-field:start -->
- [BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField](BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField/) — Over every number field K, whether the Brauer-Manin obstruction explains the absence of rational points on smooth projective varieties is many-one Sigma01-complete in every dimension >= n_K+3; descent-insufficient Hasse failures form a Pi01-complete set.
<!-- brauer-manin-sufficiency-for-the-hasse-principle-is-many-one-complete-over-every-number-field:end -->


<!-- cmrings-over-stable-totally-real-towers-have-diophantine-integers-and-root-sets-of-every-degree:start -->
- [CMRingsOverStableTotallyRealTowersHaveDiophantineIntegersAndRootSetsOfEveryDegree](CMRingsOverStableTotallyRealTowersHaveDiophantineIntegersAndRootSetsOfEveryDegree/) — For the CM fields F = L_D(sqrt(-m)) over computable stable totally real towers: Z is Diophantine over O_F, Root(F) has degree D, and D + 0' <= HTP(O_F) <= D' (so HTP = 0' for low D); the top D' follows from O_{L_D} being Diophantine over O_F (partial).
<!-- cmrings-over-stable-totally-real-towers-have-diophantine-integers-and-root-sets-of-every-degree:end -->


<!-- hilbert-tenth-over-families-of-number-fields-has-the-enumeration-degree-of-the-subfield-closure:start -->
- [HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure](HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure/) — "A zero in some member of a class of number fields" is enumeration-equivalent to the class's subfield closure (every e-degree occurs for quadratic classes), Sigma01-hard whenever the class has a maximal member, and decidable for extension-closed, real, p-adic and totally real classes.
<!-- hilbert-tenth-over-families-of-number-fields-has-the-enumeration-degree-of-the-subfield-closure:end -->


<!-- algebraic-points-of-bounded-degree-are-undecidable-for-every-degree-bound:start -->
- [AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound](AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound/) — For every d, deciding whether an integer polynomial has an algebraic zero of degree at most d (or exactly d, or in a totally real field of degree at most d) is Sigma01-complete, by forcing the field with a fixed primitive element; with no degree bound the problem is trivial or decidable.
<!-- algebraic-points-of-bounded-degree-are-undecidable-for-every-degree-bound:end -->


<!-- integrality-tests-are-sound-exactly-when-locally-sound-and-quadratic-fields-need-exactly-two:start -->
- [IntegralityTestsAreSoundExactlyWhenLocallySoundAndQuadraticFieldsNeedExactlyTwo](IntegralityTestsAreSoundExactlyWhenLocallySoundAndQuadraticFieldsNeedExactlyTwo/) — The largest Pheidas predicate (no negative odd valuations) is Diophantine in every number field, integrality tests are sound iff locally sound at almost all places, one test never suffices, and quadratic fields need exactly two (was three).
<!-- integrality-tests-are-sound-exactly-when-locally-sound-and-quadratic-fields-need-exactly-two:end -->


<!-- smooth-projective-hasse-principle-is-many-one-complete-in-dimension-two-above-the-unknown-count:start -->
- [SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount](SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount/) — Over every number field K, one computable everywhere locally soluble smooth projective variety of dimension n+2 per instance: K-points, the Hasse principle and K-rational curves are many-one Sigma01-complete in every dimension d >= n_K+2 (Q: 29; 24 under the 3k+8 selector premises).
<!-- smooth-projective-hasse-principle-is-many-one-complete-in-dimension-two-above-the-unknown-count:end -->


<!-- rational-points-on-geometrically-integral-projective-hypersurfaces-are-many-one-complete-over-every-number-field:start -->
- [RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField](RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField/) — Over every number field K, K-points and the Hasse principle on geometrically integral projective hypersurfaces in P^(2n_K+5) are many-one Sigma01-complete (p-adic confinement plus Bertini); local confinement can never give smooth hypersurfaces, so Poonen's question (iii) stays open.
<!-- rational-points-on-geometrically-integral-projective-hypersurfaces-are-many-one-complete-over-every-number-field:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-four-finer-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanRoundFourFinerInputs](HilbertTenthOverNumberFieldsLeanRoundFourFinerInputs/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus ten finer named inputs; Dedekind–Kummer, Lemma 3.10 CRT, Lemma 3.6(1), analytic Chebotarev now proved (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-four-finer-inputs:end -->


<!-- bombieri-lang-union-form-holds-for-every-surface-except-k3-and-enriques-surfaces-without-genus-one-pencils:start -->
- [BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils](BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils/) — Over every number field, the Hindry-Silverman union form of Bombieri-Lang holds for every surface with dense rational points except K3/Enriques surfaces without a genus-one pencil over K; Mazur's conjecture holds for bielliptic surfaces and smooth conic bundles over elliptic curves.
<!-- bombieri-lang-union-form-holds-for-every-surface-except-k3-and-enriques-surfaces-without-genus-one-pencils:end -->


<!-- h10-every-number-field-consequences-round-four-index:start -->
- [H10EveryNumberFieldConsequencesRoundFourIndex](H10EveryNumberFieldConsequencesRoundFourIndex/) — Round four: thirteen more packages (Brauer–Manin sufficiency many-one complete, smooth Hasse principle in dimension n_K+2, SL_1(D), bounded-degree algebraic points undecidable, every HTP degree above 0′ via totally real towers).
<!-- h10-every-number-field-consequences-round-four-index:end -->


<!-- linearly-many-integrality-tests-suffice-in-every-number-field-so-unknown-counts-are-linear-in-the-degree:start -->
- [LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree](LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree/) — 2n − 1 integrality tests (elementary symmetric functions of the conjugate coordinates and of their twist by one prime-power generator) are sound in every number field of degree n, so τ = O(n) and the unknown count for ℤ in K is linear in the degree.
<!-- linearly-many-integrality-tests-suffice-in-every-number-field-so-unknown-counts-are-linear-in-the-degree:end -->


<!-- consistency-audit-of-the-number-field-hilbert-tenth-packages-and-the-unconditional-rational-counts:start -->
- [ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts](ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts/) — Audit of fifty packages: nothing labelled both decidable and hard; four count tables corrected to the unconditional values over ℚ (ν ≤ 27, BLIN_r complete for r ≥ 28, d(ℚ) ≤ 26), one computability claim and one citation repaired, five apparent conflicts resolved as scope differences.
<!-- consistency-audit-of-the-number-field-hilbert-tenth-packages-and-the-unconditional-rational-counts:end -->


<!-- h10-every-number-field-decidability-atlas:start -->
- [H10EveryNumberFieldDecidabilityAtlas](H10EveryNumberFieldDecidabilityAtlas/) — One table placing 69 decision problems (fields, rings, logic, counts, varieties, groups, algebras, Manin/BLIN) by status over every number field, with the settling package and what is left; consistency-checked.
<!-- h10-every-number-field-decidability-atlas:end -->


<!-- points-of-prime-degree-are-undecidable-and-divisibility-cofinal-degree-sets-are-decidable:start -->
- [PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable](PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable/) — Over every number field, closed points with degree in S are Sigma01-hard when S has a divisibility-maximal element (prime degree, odd prime degree) and decidable when every integer has infinitely many multiples in S; odd degree is the open middle case.
<!-- points-of-prime-degree-are-undecidable-and-divisibility-cofinal-degree-sets-are-decidable:end -->


<!-- points-of-degree-prime-to-pare-hilbert-tenth-over-alarge-sylow-field-and-determine-the-index:start -->
- [PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex](PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex/) — Closed points of degree prime to p (odd degree for p = 2) are H10 over the Sylow p-field of K, the index of a variety is Turing-equivalent to these H10 problems, and the Sylow fields are large and fail the local-global principle, so Z is not Diophantine in them.
<!-- points-of-degree-prime-to-pare-hilbert-tenth-over-alarge-sylow-field-and-determine-the-index:end -->


<!-- brauer-manin-sufficiency-is-many-one-complete-in-dimension-two-above-the-unknown-count:start -->
- [BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount](BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount/) — Over every number field K, whether the Brauer-Manin obstruction explains the absence of rational points on smooth projective varieties is many-one Sigma01-complete in every dimension >= n_K+2 (29 for Q), using a line section of the encoding as a built-in Poonen curve.
<!-- brauer-manin-sufficiency-is-many-one-complete-in-dimension-two-above-the-unknown-count:end -->


<!-- the-unit-orbit-branch-of-two-left-unknown-bilinear-systems-has-akummer-obstruction-beyond-the-norm-class-test:start -->
- [TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest](TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest/) — Partial: a full-part class test, an exact reduction of the BLIN_2 unit-orbit branch to a Frobenius-conditioned two-variable Artin question for class number two, a quadratic Kummer obstruction over Q(sqrt-5) showing the norm-class test is incomplete, and a decision procedure conditional on a Frobenius two-variable Artin principle.
<!-- the-unit-orbit-branch-of-two-left-unknown-bilinear-systems-has-akummer-obstruction-beyond-the-norm-class-test:end -->


<!-- genus-zero-fibrations-cannot-replace-poonens-chatelet-bundle-over-any-number-field:start -->
- [GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField](GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField/) — No-go: a genus-zero fibration over P^1 with K-points over all S-integers, or over a value set accumulating at infinity, has a K-point at infinity, so dimension n_K+1 needs genus-one Poonen fibres.
<!-- genus-zero-fibrations-cannot-replace-poonens-chatelet-bundle-over-any-number-field:end -->


<!-- containing-aunirational-surface-and-having-infinitely-many-rational-points-are-undecidable-for-smooth-projective-varieties-over-every-number-field:start -->
- [ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField](ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField/) — Over every number field K, on smooth projective d-folds with d >= n_K+2, containing a K-unirational k-fold (k <= d-n_K) is many-one Sigma01-complete, and infinitely many points or polynomial point growth is Sigma01-hard; Zariski density is not reached.
<!-- containing-aunirational-surface-and-having-infinitely-many-rational-points-are-undecidable-for-smooth-projective-varieties-over-every-number-field:end -->


<!-- rotation-groups-of-every-quadratic-form-of-dimension-at-least-three-have-undecidable-existential-theory-over-every-number-field:start -->
- [RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField](RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField/) — SO(q)(K) has Sigma^0_1-complete existential theory for every nondegenerate q of dimension >= 3 over every number field K; the last case, dimension 4 with non-square discriminant, interprets the quadratic field K(sqrt disc q) through the Clifford group.
<!-- rotation-groups-of-every-quadratic-form-of-dimension-at-least-three-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-five-seven-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanRoundFiveSevenInputs](HilbertTenthOverNumberFieldsLeanRoundFiveSevenInputs/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus seven named inputs (three textbook, four deep external); Definition 3.11 coding, unit adjustment, Lemma A.3 set-up, ℤ[ζ₃] rank one now proved (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-five-seven-inputs:end -->


<!-- anisotropic-unitary-groups-and-norm-one-groups-of-even-degree-division-algebras-have-undecidable-existential-theory-over-every-number-field:start -->
- [AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField](AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField/) — A quaternion sandwich lemma makes the existential theory Sigma^0_1-complete for SL_1(D) and D^x with D of even degree, for U(h) and SU(h) of every anisotropic hermitian form over a quadratic extension, and for quaternionic unitary groups, over every number field; odd degree stays open.
<!-- anisotropic-unitary-groups-and-norm-one-groups-of-even-degree-division-algebras-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- witt-rings-of-totally-imaginary-number-fields-have-decidable-diophantine-problem:start -->
- [WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem](WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem/) — For every totally imaginary number field K the Diophantine problem of the Witt ring W(K) is decidable (finite configurations of auxiliary primes, reciprocity bits, pumping lemma), so D(W(K)) is undecidable exactly when K has a real place.
<!-- witt-rings-of-totally-imaginary-number-fields-have-decidable-diophantine-problem:end -->


<!-- h10-every-number-field-consequences-round-five-index:start -->
- [H10EveryNumberFieldConsequencesRoundFiveIndex](H10EveryNumberFieldConsequencesRoundFiveIndex/) — Round five: twelve packages incl. a 69-row decidability atlas and consistency audit; Brauer–Manin sufficiency from dimension n_K+2, SO(q) for every q of dim ≥ 3, Witt rings of totally imaginary fields decidable, prime-degree points undecidable.
<!-- h10-every-number-field-consequences-round-five-index:end -->


<!-- sylow-fields-are-computable-with-decidable-root-sets-and-their-hilbert-tenth-is-abirational-problem-that-descends-to-the-rationals:start -->
- [SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals](SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals/) — The Sylow p-field of a number field K is a computable field with a splitting algorithm and decidable root set; its Hilbert tenth problem does not depend on parameters, reduces many-one to that of the Sylow p-field of the rationals, and is a birational problem on smooth projective geometrically integral varieties.
<!-- sylow-fields-are-computable-with-decidable-root-sets-and-their-hilbert-tenth-is-abirational-problem-that-descends-to-the-rationals:end -->


<!-- torsors-severi-brauer-varieties-and-pairs-of-quadrics-satisfy-aspringer-principle-over-sylow-fields-but-intersections-of-five-quadrics-do-not:start -->
- [TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot](TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot/) — Over the Sylow p-field of a number field, points on p-primary torsors under semiabelian varieties, on Severi-Brauer varieties of p-power index and (for p = 2) on quadrics and intersections of two quadrics are already rational points, while intersections of five quadrics fail this; any hard class with this Springer property would make odd-degree points undecidable.
<!-- torsors-severi-brauer-varieties-and-pairs-of-quadrics-satisfy-aspringer-principle-over-sylow-fields-but-intersections-of-five-quadrics-do-not:end -->


<!-- zero-cycles-of-degree-one-lie-above-every-sylow-field-problem-and-chern-numbers-prime-to-pforce-points:start -->
- [ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints](ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints/) — Over every number field, the zero-cycle-of-degree-one problem lies many-one above Hilbert's tenth problem over each Sylow p-field and Turing below their join (and below the join over the rationals), the index divides every Chern number and every projective degree, and on torsors, Severi-Brauer varieties, quadrics and pairs of quadrics a zero-cycle of degree one is a rational point.
<!-- zero-cycles-of-degree-one-lie-above-every-sylow-field-problem-and-chern-numbers-prime-to-pforce-points:end -->


<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-of-class-number-at-most-two:start -->
- [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo](TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo/) — The unit-orbit branch is a Frobenius-conditioned Artin question decided by Lenstra's criterion under the confirmed Riemann hypothesis, so BLIN_2 is decidable over every ring of S-integers with class number at most two.
<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-of-class-number-at-most-two:end -->


<!-- rational-points-on-varieties-of-general-type-reduce-to-lower-dimension-over-every-number-field:start -->
- [RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField](RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField/) — Effective Bombieri-Lang makes K-points on general-type varieties Turing reducible to lower dimension, so undecidable general-type families sit strictly above the least undecidable dimension, and hereditarily general-type varieties have computable points.
<!-- rational-points-on-varieties-of-general-type-reduce-to-lower-dimension-over-every-number-field:end -->


<!-- torus-groups-and-their-inversion-extensions-have-decidable-existential-theory-over-every-number-field:start -->
- [TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField](TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField/) — For every K-torus T, the existential theory with constants of T(K) (and of index-2 inversion extensions such as O(2)) is decidable, so over every number field rotation groups are decidable exactly in dimension <= 2.
<!-- torus-groups-and-their-inversion-extensions-have-decidable-existential-theory-over-every-number-field:end -->


<!-- rational-points-on-surfaces-of-general-type-are-turing-equivalent-to-the-genus-one-layer-over-every-number-field:start -->
- [RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField](RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField/) — Genus-one curves many-one reduce to smooth surfaces with ample canonical class (double covers of C x P1 with a section), and effective Bombieri-Lang reduces all general-type surfaces back to the genus-one layer.
<!-- rational-points-on-surfaces-of-general-type-are-turing-equivalent-to-the-genus-one-layer-over-every-number-field:end -->


<!-- every-enumerable-set-is-the-set-of-soluble-fibres-of-an-everywhere-locally-soluble-fibration-over-every-number-field:start -->
- [EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField](EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField/) — Over every number field, any c.e. set is exactly the set of soluble fibres of a nice fibration all of whose fibres are everywhere locally soluble; 'every fibre satisfies the Hasse principle' is Π⁰₂-complete and 'finitely many Hasse failures' is Σ⁰₃-complete.
<!-- every-enumerable-set-is-the-set-of-soluble-fibres-of-an-everywhere-locally-soluble-fibration-over-every-number-field:end -->


<!-- skew-hermitian-quaternionic-unitary-groups-have-undecidable-existential-theory-over-every-number-field:start -->
- [SkewHermitianQuaternionicUnitaryGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](SkewHermitianQuaternionicUnitaryGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) — For every skew-hermitian form of rank >= 2 over a quaternion algebra over every number field K, SU(h)(K) has Sigma^0_1-complete existential theory (rank 1 is decidable), closing the type-D classical row; also every degree-4 orthogonal involution.
<!-- skew-hermitian-quaternionic-unitary-groups-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- witt-rings-of-totally-imaginary-number-fields-have-decidable-existential-theory-with-inequations:start -->
- [WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableExistentialTheoryWithInequations](WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableExistentialTheoryWithInequations/) — The full existential theory (equations and inequations) of W(K) is decidable for every totally imaginary number field K: free Clifford parts are handled by Neumann covering, and the remaining inequations are local witnesses in finite configurations.
<!-- witt-rings-of-totally-imaginary-number-fields-have-decidable-existential-theory-with-inequations:end -->


<!-- weak-approximation-and-density-of-soluble-fibres-are-complete-at-levels-two-and-three-over-every-number-field:start -->
- [WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField](WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField/) — For the soluble (Hasse-principle) fibres of a nice fibration over any number field: Zariski density, Hilbert property and weak approximation are Π⁰₂-complete, weak weak approximation and positive density Σ⁰₃-complete, prescribed densities and Loughran–Smeets-type asymptotics Π⁰₃-complete.
<!-- weak-approximation-and-density-of-soluble-fibres-are-complete-at-levels-two-and-three-over-every-number-field:end -->


<!-- weak-approximation-is-decidable-on-curves-and-density-hardness-needs-fibrewise-dense-witnesses:start -->
- [WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses](WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses/) — Weak approximation holds on a nice curve iff genus 0 or not everywhere locally soluble (decidable), fails on every abelian variety and on varieties dominating general type; density, WA, Hilbert property, WWA and Manin asymptotics are placed at Π⁰₂/Σ⁰₃/Π⁰₃/Σ⁰₄, and Zariski density is Π⁰₂-complete under a fibrewise-dense witness hypothesis.
<!-- weak-approximation-is-decidable-on-curves-and-density-hardness-needs-fibrewise-dense-witnesses:end -->


<!-- h10-every-number-field-consequences-round-six-index:start -->
- [H10EveryNumberFieldConsequencesRoundSixIndex](H10EveryNumberFieldConsequencesRoundSixIndex/) — Round six: twelve packages (every c.e. set is a soluble-fibre set, Π⁰₂/Σ⁰₃-complete density and weak approximation of soluble fibres, odd-degree points reduce to ℚ_(2), general type reduces in dimension, BLIN_2 for class number ≤ 2, skew-hermitian groups, Witt rings).
<!-- h10-every-number-field-consequences-round-six-index:end -->


<!-- a-one-locality-of-dualizables-reduces-to-the-sphere:start -->
- [AOneLocalityOfDualizablesReducesToTheSphere](AOneLocalityOfDualizablesReducesToTheSphere/) — Over any base, every dualizable motivic spectrum is A¹-local iff the sphere is; hence (with Burghardt) smooth projective X₊[1/p] is A¹-local over every field of characteristic p with no resolution of singularities, and all dualizables are A¹-local over regular ℚ-schemes.
<!-- a-one-locality-of-dualizables-reduces-to-the-sphere:end -->


<!-- residue-sequences-and-atiyah-duality-across-mslog-sh:start -->
- [ResidueSequencesAndAtiyahDualityAcrossMSLogSH](ResidueSequencesAndAtiyahDualityAcrossMSLogSH/) — Through Park's MS = logSH: log residue sequences for every motivic spectrum, Atiyah duality and ambidexterity in logSH, and Conner–Floyd and Landweber exactness for logMGL.
<!-- residue-sequences-and-atiyah-duality-across-mslog-sh:end -->


<!-- ktheory-of-motivic-spectra-splits-off-sh:start -->
- [KTheoryOfMotivicSpectraSplitsOffSH](KTheoryOfMotivicSpectraSplitsOffSH/) — Compact motivic spectra split as SH ⊕ an A¹-null ideal for every additive invariant; motivic measures through MS or logSH factor through SH, so the K₀(Var) nilpotent is detected non-A¹-invariantly iff in SH.
<!-- ktheory-of-motivic-spectra-splits-off-sh:end -->


<!-- log-cohomology-is-a1-colocalization:start -->
- [LogCohomologyIsA1Colocalization](LogCohomologyIsA1Colocalization/) — Via Park's MS = logSH: log motives of proper SNC pairs are A¹-local in MS(k), and log E-cohomology equals the A¹-colocalization E^♭ of the interior for every motivic spectrum E.
<!-- log-cohomology-is-a1-colocalization:end -->


<!-- toric-motivic-spectra-class-is-hpolynomial:start -->
- [ToricMotivicSpectraClassIsHPolynomial](ToricMotivicSpectraClassIsHPolynomial/) — Over any qcqs base, the class of a smooth complete toric variety in K0 of compact non-A¹-invariant (equivalently log) motivic spectra is its h-polynomial evaluated at the Lefschetz class, and over characteristic 0 this class determines the h-vector.
<!-- toric-motivic-spectra-class-is-hpolynomial:end -->


<!-- springer-principle-fails-for-smooth-complete-intersections-of-three-or-more-quadrics-over-every-number-field:start -->
- [SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField](SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField/) — Over every number field, smooth complete intersections of r >= 3 quadrics can have a cubic point and no rational point (even locally), so the Springer boundary for quadrics is exactly two.
<!-- springer-principle-fails-for-smooth-complete-intersections-of-three-or-more-quadrics-over-every-number-field:end -->


<!-- skolem-problem-is-decidable-for-algebraic-recurrences-of-every-order:start -->
- [SkolemProblemIsDecidableForAlgebraicRecurrencesOfEveryOrder](SkolemProblemIsDecidableForAlgebraicRecurrencesOfEveryOrder/) — Skolem decidable for rational and algebraic (number-field, Qbar) recurrences of every order with explicit first-zero bound, plus target/simultaneous-zero variants; positivity decided for simple rational/real-algebraic and tame classes, open exactly on non-tame non-simple classes.
<!-- skolem-problem-is-decidable-for-algebraic-recurrences-of-every-order:end -->


<!-- non-a1-motivic-sections-detect-exactly-the-index:start -->
- [NonA1MotivicSectionsDetectExactlyTheIndex](NonA1MotivicSectionsDetectExactlyTheIndex/) — Over a field of characteristic 0, a smooth variety's stable structure map splits in MS (equivalently logSH, SH, DM) if and only if its index is 1, so the non-A¹ motivic categories carry no rational-point obstruction beyond the index.
<!-- non-a1-motivic-sections-detect-exactly-the-index:end -->


<!-- class-group-torsion-bounds-make-elliptic-ranks-little-oof-the-log-discriminant-over-every-number-field-but-no-confirmed-statement-bounds-sha:start -->
- [ClassGroupTorsionBoundsMakeEllipticRanksLittleOOfTheLogDiscriminantOverEveryNumberFieldButNoConfirmedStatementBoundsSha](ClassGroupTorsionBoundsMakeEllipticRanksLittleOOfTheLogDiscriminantOverEveryNumberFieldButNoConfirmedStatementBoundsSha/) — Confirmed class-group 2-torsion bounds give dim Sel^2 and rank E(K) <= eta log N(Delta) + O(log|D_K|) over every number field, and with HeightGap N(Delta)^{o(1)} points of bounded height; an audit of all 41 statements finds nothing on Sha, so the genus-one degree is unchanged.
<!-- class-group-torsion-bounds-make-elliptic-ranks-little-oof-the-log-discriminant-over-every-number-field-but-no-confirmed-statement-bounds-sha:end -->


<!-- the-genus-one-layer-is-one-turing-degree-per-number-field-and-grows-with-the-field:start -->
- [TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField](TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField/) — Over every number field, ranks, genus-one points, curves, two-unknown equations, three-left-unknown bilinear systems and general-type surfaces share one c.e. Turing degree, which is monotone under field inclusion (trace argument) and bounded by abelian-variety ranks over Q.
<!-- the-genus-one-layer-is-one-turing-degree-per-number-field-and-grows-with-the-field:end -->


<!-- the-genus-one-layer-is-decidable-over-anumber-field-unless-infinitely-many-curves-have-infinite-sha-at-every-prime:start -->
- [TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime](TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime/) — Over every number field one algorithm computes elliptic ranks except on curves with infinite Sha at every prime, so undecidability of the genus-one layer (BLIN_3, curves, general-type surfaces) forces infinitely many such isogeny classes over every larger field.
<!-- the-genus-one-layer-is-decidable-over-anumber-field-unless-infinitely-many-curves-have-infinite-sha-at-every-prime:end -->


<!-- dualizable-motivic-spectra-are-compact-aone-local:start -->
- [DualizableMotivicSpectraAreCompactAOneLocal](DualizableMotivicSpectraAreCompactAOneLocal/) — Over a field (with resolution, or in characteristic p after inverting p), the dualizable motivic spectra of MS(k) are exactly the compact A¹-local ones, a copy of SH(k)^ω; affine varieties are compact but never dualizable.
<!-- dualizable-motivic-spectra-are-compact-aone-local:end -->


<!-- legendre-brocard-oppermann-andrica-fail-at-most-log-cubed-often:start -->
- [LegendreBrocardOppermannAndricaFailAtMostLogCubedOften](LegendreBrocardOppermannAndricaFailAtMostLogCubedOften/) — With RH a theorem, Legendre, Brocard, Oppermann and Andrica each fail for at most O(log³ N) indices up to N, and Brocard holds at every gap above 0.2123 log² p + 1.75.
<!-- legendre-brocard-oppermann-andrica-fail-at-most-log-cubed-often:end -->


<!-- odd-degree-points-over-the-rationals-compute-mordell-weil-ranks-of-abelian-varieties-over-every-number-field:start -->
- [OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField](OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField/) — Over every number field K and every prime p, ranks of abelian varieties over K are tt-reducible to points of degree prime to p over Q, so the genus-one hub lies below odd-degree points over Q.
<!-- odd-degree-points-over-the-rationals-compute-mordell-weil-ranks-of-abelian-varieties-over-every-number-field:end -->


<!-- pillai-hall-and-fermat-catalan-hold-and-beal-brocard-goormaghtigh-are-explicit-finite-checks:start -->
- [PillaiHallAndFermatCatalanHoldAndBealBrocardGoormaghtighAreExplicitFiniteChecks](PillaiHallAndFermatCatalanHoldAndBealBrocardGoormaghtighAreExplicitFiniteChecks/) — With the abc inequality of Alpöge et al. (Dec 2026) as a theorem: Pillai (all A, B, C, explicit), Hall (explicit c(ε)) and Fermat–Catalan hold; Beal, Brocard, Goormaghtigh, Erdős–Mollin–Walsh and four-term Lander–Parkin–Selfridge (k ≥ 7, k ≠ 8) become explicit finite checks.
<!-- pillai-hall-and-fermat-catalan-hold-and-beal-brocard-goormaghtigh-are-explicit-finite-checks:end -->


<!-- euler-has-exactly-sixty-five-idoneal-numbers:start -->
- [EulerHasExactlySixtyFiveIdonealNumbers](EulerHasExactlySixtyFiveIdonealNumbers/) — With ERH a theorem, Weinberger's GRH argument closes the list: there are exactly 65 idoneal numbers; also a ledger of Artin, Siegel zeros, Lindelöf and the analytic entries still out of reach.
<!-- euler-has-exactly-sixty-five-idoneal-numbers:end -->


<!-- odd-degree-points-on-curves-of-odd-genus-are-the-period-of-the-picard-torsor-and-bounded-degree-points-are-computable-below-half-the-gonality:start -->
- [OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality](OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality/) — For curves of odd genus (or p odd) points of degree prime to p exist iff p does not divide the period of Pic^1; points of degree <= d are computable when gonality > 2d; odd-degree points on curves of genus >= 5 are at least as hard as elliptic ranks.
<!-- odd-degree-points-on-curves-of-odd-genus-are-the-period-of-the-picard-torsor-and-bounded-degree-points-are-computable-below-half-the-gonality:end -->


<!-- motivic-spectra-are-logarithmic-consequences-index:start -->
- [MotivicSpectraAreLogarithmicConsequencesIndex](MotivicSpectraAreLogarithmicConsequencesIndex/) — Index of seven packages deriving consequences of Park's equivalence MS = logSH: A¹-locality of dualizables, splitting off SH, log cohomology as A¹-colocalization, index detection, toric classes.
<!-- motivic-spectra-are-logarithmic-consequences-index:end -->


<!-- infinitely-many-non-wieferich-primes-in-every-base-with-explicit-threshold:start -->
- [InfinitelyManyNonWieferichPrimesInEveryBaseWithExplicitThreshold](InfinitelyManyNonWieferichPrimesInEveryBaseWithExplicitThreshold/) — With the abc inequality of Alpöge et al. (Dec 2026) as a theorem: for every base a ≥ 2 at least ⌊log_a x⌋/4 non-Wieferich primes up to x once x ≥ a^(4N(a)), each with prescribed order; Mersenne and Fermat numbers are squarefree up to a factor N^o(1); Euclid numbers are out of reach of the method.
<!-- infinitely-many-non-wieferich-primes-in-every-base-with-explicit-threshold:end -->


<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-when-the-unit-orbit-targets-are-torsion-free:start -->
- [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree](TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree/) — Under ERH (confirmed), BLIN_2 is decidable over every ring of S-integers of every number field, for every class group, on torsion-free unit-orbit targets; only a torsion-entangled multi-prime sub-branch remains open (partial).
<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-when-the-unit-orbit-targets-are-torsion-free:end -->


<!-- effective-mahler-and-schmidt-bounds-for-algebraic-numbers-leave-three-halves-and-littlewood-open:start -->
- [EffectiveMahlerAndSchmidtBoundsForAlgebraicNumbersLeaveThreeHalvesAndLittlewoodOpen](EffectiveMahlerAndSchmidtBoundsForAlgebraicNumbersLeaveThreeHalvesAndLittlewoodOpen/) — From effective Ridout/Subspace/Roth: explicit n1 with ||xi (p/q)^n|| > p^(-eps n) for algebraic xi, and explicit n0 with n||n alpha|| ||n beta|| > (cn)^(-eps) for algebraic pairs; Mahler 3/2, Littlewood, Lehmer and the Schanuel-type entries do not move, with reasons.
<!-- effective-mahler-and-schmidt-bounds-for-algebraic-numbers-leave-three-halves-and-littlewood-open:end -->


<!-- rational-distance-points-from-four-centres-are-uniformly-few-or-fill-acurve-family:start -->
- [RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily](RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily/) — From uniform Bombieri–Lang: for every four centres the points at rational distance from all four are at most ack(23,7)(16+ack(23,7)^12) or contain a rational or positive-rank elliptic family; unit-square problem reduced to this dichotomy, still open.
<!-- rational-distance-points-from-four-centres-are-uniformly-few-or-fill-acurve-family:end -->


<!-- unitary-groups-of-even-degree-division-algebras-with-astable-galois-maximal-subfield-have-undecidable-existential-theory-over-every-number-field:start -->
- [UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField](UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField/) — SU(D,τ), U(D,τ) and every group between are Σ⁰₁-complete over every number field for every even-degree division algebra with a τ-stable maximal subfield with Galois fixed field, including all cyclic unitary algebras (partial for the SU(D,τ) row).
<!-- unitary-groups-of-even-degree-division-algebras-with-astable-galois-maximal-subfield-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- rational-point-counts-on-smooth-projective-rational-varieties-have-undecidable-growth-exponents-over-every-number-field:start -->
- [RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField](RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField/) — Blow-ups of projective space along Hilbert-tenth encodings are smooth projective rational varieties whose point counts grow like B^c or at most B^{2c/3} according as the encoding has a K-point, so growth exponents, leading-constant positivity and whether the geometric exceptional set carries points are Σ⁰₁/Π⁰₁-hard over every number field.
<!-- rational-point-counts-on-smooth-projective-rational-varieties-have-undecidable-growth-exponents-over-every-number-field:end -->


<!-- h10-every-number-field-open-problems-after-seven-rounds:start -->
- [H10EveryNumberFieldOpenProblemsAfterSevenRounds](H10EveryNumberFieldOpenProblemsAfterSevenRounds/) — State of the programme after seven rounds: fifteen open items ranked by importance and tractability, each with its precise barrier and the input that would remove it; ℤ Diophantine in an infinite algebraic field reduced to a tower-uniform definition of rings of integers.
<!-- h10-every-number-field-open-problems-after-seven-rounds:end -->


<!-- perfect-cuboids-number-at-most-xto-the-one-third-and-uniformly-few-if-finite:start -->
- [PerfectCuboidsNumberAtMostXToTheOneThirdAndUniformlyFewIfFinite](PerfectCuboidsNumberAtMostXToTheOneThirdAndUniformlyFewIfFinite/) — From uniform Bombieri–Lang and uniform Mordell: perfect cuboids are at most ack(23,7)(16+ack(23,7)^12) or form a rational or positive-rank elliptic family of degree at least 6; O(X^{1/3}) with body diagonal at most X; bounded per face; existence still open.
<!-- perfect-cuboids-number-at-most-xto-the-one-third-and-uniformly-few-if-finite:end -->


<!-- infinitely-many-rational-points-on-projective-hypersurfaces-is-equivalent-to-the-affine-problem-over-every-number-field:start -->
- [InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField](InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField/) — Graph closure with an anisotropic norm form plus local confinement makes INF, FIN and exact point counts on geometrically integral projective hypersurfaces many-one equivalent to the affine problems over every number field; Π⁰₂-completeness for hypersurfaces is equivalent to that of Inf_K.
<!-- infinitely-many-rational-points-on-projective-hypersurfaces-is-equivalent-to-the-affine-problem-over-every-number-field:end -->


<!-- wikipedia-unsolved-list-under-alpoge-index:start -->
- [WikipediaUnsolvedListUnderAlpogeIndex](WikipediaUnsolvedListUnderAlpogeIndex/) — index of eight packages on Wikipedia's unsolved-problems list with the 41 statements of Alpöge et al. as theorems: idoneal numbers (65), Pillai, Hall, Fermat–Catalan and Skolem settled; cuboid, unit square, Legendre, Brocard partial
<!-- wikipedia-unsolved-list-under-alpoge-index:end -->


<!-- density-hardness-via-fibrations-reduces-to-soluble-fibre-sets-and-is-blocked-over-rational-bases-with-rationally-connected-fibres:start -->
- [DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres](DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres/) — Density, WA, WWA and the Hilbert property are birational invariants; for point-dense fibrations density of X(K) equals density of the soluble-fibre set, which is decidable for quadric, Severi–Brauer, Châtelet and torus-torsor fibres; conditionally, rationally connected fibrations over rational or elliptic bases are density-decidable (partial, negative).
<!-- density-hardness-via-fibrations-reduces-to-soluble-fibre-sets-and-is-blocked-over-rational-bases-with-rationally-connected-fibres:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-six-four-deep-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanRoundSixFourDeepInputs](HilbertTenthOverNumberFieldsLeanRoundSixFourDeepInputs/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus four deep external inputs (Gross–Zagier/TYZ, two Kai–Matsuda–Matsumoto results, a Selmer count); all textbook inputs now proved incl. point reduction, Deuring, the Kummer step (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-six-four-deep-inputs:end -->


<!-- h10-every-number-field-consequences-round-seven-index:start -->
- [H10EveryNumberFieldConsequencesRoundSevenIndex](H10EveryNumberFieldConsequencesRoundSevenIndex/) — Round seven: twelve packages (genus-one layer is one degree per field, decidable unless Ш is infinite at every prime; odd-degree points over ℚ compute Mordell–Weil ranks; undecidable point-count growth on smooth rational varieties; Springer iff ≤ 2 quadrics; ranked open problems).
<!-- h10-every-number-field-consequences-round-seven-index:end -->


<!-- browkin-brzezinski-nconjecture-holds-for-four-integers:start -->
- [BrowkinBrzezinskiNConjectureHoldsForFourIntegers](BrowkinBrzezinskiNConjectureHoldsForFourIntegers/) — With Vojta's conjecture a theorem, the n-conjecture holds for n = 4 with the sharp exponent 3: Vojta on the plane gives 1+ε off finitely many curves, and a Wronskian bound e ≤ 3(2g−2+s) caps every exceptional curve.
<!-- browkin-brzezinski-nconjecture-holds-for-four-integers:end -->


<!-- buchi-problem-is-solved-and-addition-with-squares-is-undecidable-over-every-subring-of-every-number-field:start -->
- [BuchiProblemIsSolvedAndAdditionWithSquaresIsUndecidableOverEverySubringOfEveryNumberField](BuchiProblemIsSolvedAndAdditionWithSquaresIsUndecidableOverEverySubringOfEveryNumberField/) — Büchi's problem has a yes answer with an explicit length, uniformly over number fields of bounded degree; addition with squares is positive-existentially undecidable over every subring of every number field.
<!-- buchi-problem-is-solved-and-addition-with-squares-is-undecidable-over-every-subring-of-every-number-field:end -->


<!-- buchi-problem-holds-and-diagonal-quadratic-systems-are-undecidable-over-every-number-field:start -->
- [BuchiProblemHoldsAndDiagonalQuadraticSystemsAreUndecidableOverEveryNumberField](BuchiProblemHoldsAndDiagonalQuadraticSystemsAreUndecidableOverEveryNumberField/) — Büchi's problem holds with M = ack(23,9)+8, and diagonal quadratic systems are undecidable over every number field.
<!-- buchi-problem-holds-and-diagonal-quadratic-systems-are-undecidable-over-every-number-field:end -->


<!-- unit-square-rational-distance-points-avoid-its-side-lines-and-symmetry-axes-and-are-few-on-every-line:start -->
- [UnitSquareRationalDistancePointsAvoidItsSideLinesAndSymmetryAxesAndAreFewOnEveryLine](UnitSquareRationalDistancePointsAvoidItsSideLinesAndSymmetryAxesAndAreFewOnEveryLine/) — No point of a side line, mid-line or diagonal of the unit square is at rational distance from all four corners (the genus-one curves have rank 0); every other line has at most 8·ack(11,23) such points.
<!-- unit-square-rational-distance-points-avoid-its-side-lines-and-symmetry-axes-and-are-few-on-every-line:end -->


<!-- magic-squares-of-squares-are-uniformly-few-or-lie-on-acurve-over-aplane-curve-of-degree-two:start -->
- [MagicSquaresOfSquaresAreUniformlyFewOrLieOnACurveOverAPlaneCurveOfDegreeTwo](MagicSquaresOfSquaresAreUniformlyFewOrLieOnACurveOverAPlaneCurveOfDegreeTwo/) — 3x3 magic squares of distinct squares are uniformly few or lie on a rational or positive-rank elliptic family over a plane curve of degree at least two.
<!-- magic-squares-of-squares-are-uniformly-few-or-lie-on-acurve-over-aplane-curve-of-degree-two:end -->


<!-- wikipedia-unsolved-list-under-alpoge-round-three-index:start -->
- [WikipediaUnsolvedListUnderAlpogeRoundThreeIndex](WikipediaUnsolvedListUnderAlpogeRoundThreeIndex/) — Round-three index: Büchi, Hilbert's tenth over number fields, Manin (as worded) and Mazur settled; 13 list entries settled as worded across rounds two and three.
<!-- wikipedia-unsolved-list-under-alpoge-round-three-index:end -->


<!-- simultaneous-discrete-logarithms-modulo-varying-primes-are-decidable-over-every-number-field:start -->
- [SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField](SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField/) — Under ERH (confirmed), deciding whether one element of a finitely generated group is congruent to given targets modulo several unknown primes with prescribed Frobenius classes is decidable over every number field, torsion targets included (Ax-Kochen-Ershov on the l-adic Kummer coordinates).
<!-- simultaneous-discrete-logarithms-modulo-varying-primes-are-decidable-over-every-number-field:end -->


<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-of-every-number-field:start -->
- [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfEveryNumberField](TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfEveryNumberField/) — Under ERH (confirmed), BLIN_2(O_{K,S}) is decidable for every number field K and every S, closing the torsion-entangled multi-prime sub-branch; r*(O_{K,S}) >= 3 for every ring.
<!-- two-left-unknown-bilinear-systems-are-decidable-over-every-ring-of-sintegers-of-every-number-field:end -->


<!-- semilocal-rings-at-odd-type-primes-are-diophantine-by-one-formula-in-every-algebraic-field:start -->
- [SemilocalRingsAtOddTypePrimesAreDiophantineByOneFormulaInEveryAlgebraicField](SemilocalRingsAtOddTypePrimesAreDiophantineByOneFormulaInEveryAlgebraicField/) — One parameter-free 8-unknown formula defines, in every algebraic extension of Q, the ring of elements integral at the odd-type primes above two fixed primes p, q >= 23; partial step toward Z Diophantine in an infinite algebraic field.
<!-- semilocal-rings-at-odd-type-primes-are-diophantine-by-one-formula-in-every-algebraic-field:end -->


<!-- finite-fold-definitions-of-the-integers-in-every-number-field-avoid-log-general-type-and-are-bounded-fold-on-surface-witnesses:start -->
- [FiniteFoldDefinitionsOfTheIntegersInEveryNumberFieldAvoidLogGeneralTypeAndAreBoundedFoldOnSurfaceWitnesses](FiniteFoldDefinitionsOfTheIntegersInEveryNumberFieldAvoidLogGeneralTypeAndAreBoundedFoldOnSurfaceWitnesses/) — Every existential definition of ℤ in a number field has a non-thin witness component of dimension ≥ 2 that is not of log general type relative to the polar divisor of the integer coordinate (confirmed Lang–Vojta) and not abelian; a finite-fold definition is bounded-fold on surface witnesses, which are genus ≥ 1 fibrations.
<!-- finite-fold-definitions-of-the-integers-in-every-number-field-avoid-log-general-type-and-are-bounded-fold-on-surface-witnesses:end -->


<!-- zariski-density-and-the-hilbert-property-on-surfaces-over-every-number-field-reduce-to-five-residual-classes:start -->
- [ZariskiDensityAndTheHilbertPropertyOnSurfacesOverEveryNumberFieldReduceToFiveResidualClasses](ZariskiDensityAndTheHilbertPropertyOnSurfacesOverEveryNumberFieldReduceToFiveResidualClasses/) — Over every number field, density of rational points on surfaces is Turing-reducible to point existence on del Pezzo surfaces of degree 2–4 and small conic bundles, Mordell–Weil/torsor data, and five residual classes (degree-1 del Pezzo, conic bundles with ≥ 8 degenerate fibres, degenerate conic bundles over genus one, K3, properly elliptic over genus ≤ 1); the Hilbert property reduces likewise.
<!-- zariski-density-and-the-hilbert-property-on-surfaces-over-every-number-field-reduce-to-five-residual-classes:end -->


<!-- genus-one-poonen-fibrations-need-mordell-weil-jumps-on-anon-thin-set-and-anonzero-sha-fibre-at-infinity-but-not-infinite-sha:start -->
- [GenusOnePoonenFibrationsNeedMordellWeilJumpsOnANonThinSetAndANonzeroShaFibreAtInfinityButNotInfiniteSha](GenusOnePoonenFibrationsNeedMordellWeilJumpsOnANonThinSetAndANonzeroShaFibreAtInfinityButNotInfiniteSha/) — Over every number field a Poonen fibration with genus-one fibres (the route to dimension n_K+1) needs an everywhere locally soluble fibre at infinity, no algebraic multisection of degree prime to its index, and Mordell-Weil jumps on a non-thin set of the pencil base; constant Jacobians never work, and infinite Sha is not required.
<!-- genus-one-poonen-fibrations-need-mordell-weil-jumps-on-anon-thin-set-and-anonzero-sha-fibre-at-infinity-but-not-infinite-sha:end -->


<!-- points-of-bounded-degree-on-curves-are-decidable-relative-to-mordell-weil-groups-over-every-number-field:start -->
- [PointsOfBoundedDegreeOnCurvesAreDecidableRelativeToMordellWeilGroupsOverEveryNumberField](PointsOfBoundedDegreeOnCurvesAreDecidableRelativeToMordellWeilGroupsOverEveryNumberField/) — Over every number field, existence and infinitude of points of degree e and of degree ≤ d on a curve are computable from generators of the Jacobian Mordell–Weil group (plus effective divisors when the curve has no point), via confirmed effective Faltings with cosets, the Brauer obstruction, Hilbert irreducibility and Presburger arithmetic; positive rank reduces to it.
<!-- points-of-bounded-degree-on-curves-are-decidable-relative-to-mordell-weil-groups-over-every-number-field:end -->


<!-- unitary-groups-of-every-even-degree-division-algebra-with-involution-of-the-second-kind-have-undecidable-existential-theory-over-every-number-field:start -->
- [UnitaryGroupsOfEveryEvenDegreeDivisionAlgebraWithInvolutionOfTheSecondKindHaveUndecidableExistentialTheoryOverEveryNumberField](UnitaryGroupsOfEveryEvenDegreeDivisionAlgebraWithInvolutionOfTheSecondKindHaveUndecidableExistentialTheoryOverEveryNumberField/) — For every number field K, every even-degree division algebra with involution of the second kind (and odd-rank hermitian forms over it) has unitary groups with Sigma01-complete existential theory, via a Prasad–Rapinchuk embedding of a stable maximal subfield with an index-2 subfield.
<!-- unitary-groups-of-every-even-degree-division-algebra-with-involution-of-the-second-kind-have-undecidable-existential-theory-over-every-number-field:end -->


<!-- genus-one-point-problems-of-period-prime-to-the-degree-are-many-one-invariant-under-finite-extensions-of-number-fields:start -->
- [GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields](GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields/) — For number fields K in L, genus-one curves of period prime to [L:K] have a K-point iff they have an L-point, so these point problems transfer many-one by base change, ranks over K are truth-table reducible to period-q points over L for every prime q not dividing [L:K], and the only obstruction to a general many-one transfer is the kernel of H^1(K,J) -> H^1(L,J).
<!-- genus-one-point-problems-of-period-prime-to-the-degree-are-many-one-invariant-under-finite-extensions-of-number-fields:end -->


<!-- sol-lattice-equations-with-one-variable-outside-the-fibre-are-decidable-over-every-number-field:start -->
- [SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField](SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField/) — Systems of equations over O ⋊ U (U of rank ≤ 1, every number field), hence over Sol lattices, with at most one variable outside the fibre are decidable: one-unit-unknown exponential-module problems via Smith form, Baker/Yu bounds and p-adic logarithms.
<!-- sol-lattice-equations-with-one-variable-outside-the-fibre-are-decidable-over-every-number-field:end -->


<!-- two-unknown-equations-are-the-disjunctive-closure-of-genus-one-point-problems-under-many-one-reduction-over-every-number-field:start -->
- [TwoUnknownEquationsAreTheDisjunctiveClosureOfGenusOnePointProblemsUnderManyOneReductionOverEveryNumberField](TwoUnknownEquationsAreTheDisjunctiveClosureOfGenusOnePointProblemsUnderManyOneReductionOverEveryNumberField/) — Over every number field a genus-one curve with a finite exclusion set reduces many-one to a single two-unknown equation (blow-up charts remove singular points with only non-rational preimages), so two-unknown equations, two-unknown systems and points on curves are many-one equivalent and form the disjunctive closure of the genus-one point problem.
<!-- two-unknown-equations-are-the-disjunctive-closure-of-genus-one-point-problems-under-many-one-reduction-over-every-number-field:end -->


<!-- groups-with-anon-virtually-abelian-nilpotent-subgroup-have-undecidable-equations-and-sol-lattices-and-bianchi-groups-are-the-residual-case:start -->
- [GroupsWithANonVirtuallyAbelianNilpotentSubgroupHaveUndecidableEquationsAndSolLatticesAndBianchiGroupsAreTheResidualCase](GroupsWithANonVirtuallyAbelianNilpotentSubgroupHaveUndecidableEquationsAndSolLatticesAndBianchiGroupsAreTheResidualCase/) — Every finitely generated N_max group with solvable word problem and a non-virtually-abelian nilpotent subgroup (polycyclic non-metabelian, Heisenberg-containing subgroups of GL_n(O_{K,S}), ...) has Sigma01-complete equations; Sol lattices, Bianchi groups and division-algebra unit groups are exactly the residual case.
<!-- groups-with-anon-virtually-abelian-nilpotent-subgroup-have-undecidable-equations-and-sol-lattices-and-bianchi-groups-are-the-residual-case:end -->


<!-- h10-every-number-field-consequences-round-eight-index:start -->
- [H10EveryNumberFieldConsequencesRoundEightIndex](H10EveryNumberFieldConsequencesRoundEightIndex/) — Round eight: twelve packages (BLIN_2 decidable over every ring of S-integers, so ≥ 3 left unknowns are needed; even-degree unitary groups undecidable; the n_K+1 route needs Mordell–Weil jumps, not infinite Ш; density on surfaces reduces to five classes).
<!-- h10-every-number-field-consequences-round-eight-index:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-seven-deep-inputs-split:start -->
- [HilbertTenthOverNumberFieldsLeanRoundSevenDeepInputsSplit](HilbertTenthOverNumberFieldsLeanRoundSevenDeepInputsSplit/) — Lean: H10 undecidable over every number field from Alpöge's announced abc; deep inputs split into literature sources (Gross–Zagier, TYZ, Birch–Stephens, KMM relative Szemerédi/GY/majorant, five preprint lemmas); prime triples, KMM Prop 8.17/Thm 2.11/Prop 7.8, Mordell–Weil now proved (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-seven-deep-inputs-split:end -->


<!-- rational-lines-on-smooth-hypersurfaces-are-many-one-complete-over-every-number-field-in-afixed-projective-space:start -->
RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace: K-lines on smooth hypersurfaces and complete intersections are many-one Sigma01-complete over every number field in P^{2n_K+7}, with smooth everywhere locally soluble Fano schemes
<!-- rational-lines-on-smooth-hypersurfaces-are-many-one-complete-over-every-number-field-in-afixed-projective-space:end -->


<!-- the-rational-line-problem-on-any-geometric-class-of-fano-schemes-is-the-point-problem-on-that-class:start -->
TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass: deciding K-lines on smooth hypersurfaces with Fano scheme in a class C is many-one equivalent to K-points on C; table: curves and general-type surfaces = genus-one layer, hereditarily general type decidable, RC open
<!-- the-rational-line-problem-on-any-geometric-class-of-fano-schemes-is-the-point-problem-on-that-class:end -->


<!-- rational-lines-on-hypersurfaces-in-four-space-reduce-to-the-genus-one-layer-which-reduces-to-five-space:start -->
RationalLinesOnHypersurfacesInFourSpaceReduceToTheGenusOneLayerWhichReducesToFiveSpace: K-lines on smooth hypersurfaces in P^4 are Turing reducible to the genus-one layer; the genus-one layer many-one reduces to K-lines in P^5; if the layer is undecidable the first undecidable ambient dimension is 4 or 5
<!-- rational-lines-on-hypersurfaces-in-four-space-reduce-to-the-genus-one-layer-which-reduces-to-five-space:end -->


<!-- hilbert-schemes-of-curves-on-smooth-hypersurfaces-are-universal:start -->
HilbertSchemesOfCurvesOnSmoothHypersurfacesAreUniversal: every projective scheme is the full Hilbert scheme of curves of a fixed Hilbert polynomial on a smooth hypersurface; rational curves of degrees 1..D prescribed independently on one hypersurface; comparison with stable-map stacks
<!-- hilbert-schemes-of-curves-on-smooth-hypersurfaces-are-universal:end -->


<!-- counts-of-rational-lines-by-plucker-height-are-exactly-point-counts-on-the-fano-scheme:start -->
CountsOfRationalLinesByPluckerHeightAreExactlyPointCountsOnTheFanoScheme: exact identity H_Pl(line_w)=H(w)^{2a} makes K-line counts on smooth hypersurfaces equal to point counts on W; every rational exponent, rank-driven log growth, undecidable growth, uniform bounds from Alpoge statements 22 and 28
<!-- counts-of-rational-lines-by-plucker-height-are-exactly-point-counts-on-the-fano-scheme:end -->


<!-- every-projective-family-is-lines-through-amoving-point-but-relative-fano-schemes-are-isotrivial:start -->
EveryProjectiveFamilyIsLinesThroughAMovingPointButRelativeFanoSchemesAreIsotrivial: smooth hypersurface families over proper bases have isotrivial Fano schemes; every projective family over a projective base is the scheme of lines through a moving point on one smooth hypersurface
<!-- every-projective-family-is-lines-through-amoving-point-but-relative-fano-schemes-are-isotrivial:end -->


<!-- line-closed-schemes-are-the-fano-schemes-of-smooth-divisors:start -->
LineClosedSchemesAreTheFanoSchemesOfSmoothDivisors: in any smooth ambient A the Fano schemes of smooth divisors of large degree are exactly the line-closed subschemes of F(A); Grassmannians, quadrics, products; every chain W_1 in ... in W_k as Fano schemes of a flag of smooth complete intersections; maximal k-planes prescribed independently
<!-- line-closed-schemes-are-the-fano-schemes-of-smooth-divisors:end -->


<!-- lines-on-one-fixed-hypersurface-over-avarying-number-field-are-the-fixed-variety-point-problem:start -->
LinesOnOneFixedHypersurfaceOverAVaryingNumberFieldAreTheFixedVarietyPointProblem: line spectra of fixed hypersurfaces over varying number fields are exactly point spectra of fixed projective schemes; decidable for curve and hereditarily general-type Fano schemes; c.e.-complete along real quadratic fields under a uniform definability hypothesis; unconditional case open
<!-- lines-on-one-fixed-hypersurface-over-avarying-number-field-are-the-fixed-variety-point-problem:end -->


<!-- complexity-of-detecting-lines-on-smooth-hypersurfaces-over-the-complex-numbers:start -->
ComplexityOfDetectingLinesOnSmoothHypersurfacesOverTheComplexNumbers: deciding complex lines on hypersurfaces; always yes for d<=2N-3, P for fixed N, quasi-polynomial dense, NP-hard (randomised) sparse smooth via a sparse universality construction, in AM under ERH
<!-- complexity-of-detecting-lines-on-smooth-hypersurfaces-over-the-complex-numbers:end -->


<!-- extremal-genus-hilbert-schemes-of-curves-on-smooth-hypersurfaces-are-independent:start -->
ExtremalGenusHilbertSchemesOfCurvesOnSmoothHypersurfacesAreIndependent: only the minimal-chi level of each Hilbert scheme of curves on a smooth hypersurface can be prescribed; at that level strictly superadditive genus profiles (e.g. plane curves of every degree) are realised independently
<!-- extremal-genus-hilbert-schemes-of-curves-on-smooth-hypersurfaces-are-independent:end -->


<!-- line-scheme-universality-over-finite-fields:start -->
LineSchemeUniversalityOverFiniteFields: Every projective scheme over F_q is the scheme of lines of a smooth hypersurface (and smooth complete intersections) over F_q, via a coefficient-window sieve plus Wutz-Bertini; prescribed good reduction over Dedekind bases; no smooth models over Spec Z in dimension <= 3.
<!-- line-scheme-universality-over-finite-fields:end -->


<!-- real-lines-on-real-hypersurfaces-universality-and-existential-reals-completeness:start -->
RealLinesOnRealHypersurfacesUniversalityAndExistentialRealsCompleteness: real lines on real hypersurfaces; every compact manifold is a space of real lines of a smooth hypersurface, odd degree <= 2N-3 forces a real line, and deciding a real line is in P for d=2 and odd d but existential-reals complete for every even d >= 4
<!-- real-lines-on-real-hypersurfaces-universality-and-existential-reals-completeness:end -->


<!-- thresholds-for-schemes-of-lines-on-complete-intersections:start -->
ThresholdsForSchemesOfLinesOnCompleteIntersections: Pointed cones give non-reduced schemes of lines on smooth complete intersections of codimension c at index <= 3-2c (index -1 for c=2); pencil-type lines in every codimension; exact degree 2N-2 for a single reduced line.
<!-- thresholds-for-schemes-of-lines-on-complete-intersections:end -->


<!-- schemes-of-lines-universality-generalisations-index:start -->
SchemesOfLinesUniversalityGeneralisationsIndex: index of 13 packages generalising scheme-of-lines universality
<!-- schemes-of-lines-universality-generalisations-index:end -->


<!-- subgroup-membership-is-undecidable-in-aut-f2-and-out-f3:start -->
SubgroupMembershipIsUndecidableInAutF2AndOutF3: a copy of the pentagon group A(C_5) * Z^2 in Aut(F_2) (via B_4/Z(B_4) = Aut+(F_2)) gives a fixed free subgroup with Sigma01-complete membership; thresholds: membership and free generation of tuples are undecidable in Aut(F_n) iff n >= 2 and in Out(F_n) iff n >= 3; equations stay decidable in RAAGs and hyperbolic groups while a fixed subgroup is universal. Informal, not independently audited.
<!-- subgroup-membership-is-undecidable-in-aut-f2-and-out-f3:end -->


<!-- fixed-target-degree-sets-are-closed-under-self-degrees-and-are-subgroups-for-tori:start -->
FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori: degree sets D(M,N) are closed under D(N,N) and D(M,M) and finite when ||N|| > 0, so a fixed-target Murphy law needs an inflexible target of zero simplicial volume; into the n-torus every degree set is a subgroup cZ (value sets of integral multilinear forms are content times Z), into CP^2 it is a quadratic-form value set (decidable, Siegel), and into CP^3 the problem is equivalent to representing integers by integral cubic forms. Informal, not independently audited.
<!-- fixed-target-degree-sets-are-closed-under-self-degrees-and-are-subgroups-for-tori:end -->


<!-- integer-entry-completion-collapses-along-retractions:start -->
IntegerEntryCompletionCollapsesAlongRetractions: integer-entry completion over F_q[t], F_q[t,1/t], Z[t] equals completion over the retract; refutes the rank-two unit law for global fields and corrects three earlier table cells
<!-- integer-entry-completion-collapses-along-retractions:end -->


<!-- symmetric-skew-and-semidefinite-completion-share-the-rectangular-thresholds:start -->
SymmetricSkewAndSemidefiniteCompletionShareTheRectangularThresholds: bipartite symmetrisation transfers rank thresholds and fixed universal patterns to symmetric, PSD, Gram and skew completion over Z, Q, R
<!-- symmetric-skew-and-semidefinite-completion-share-the-rectangular-thresholds:end -->


<!-- linear-systems-and-curve-classes-on-afixed-complex-projective-variety-are-decidable:start -->
LinearSystemsAndCurveClassesOnAFixedComplexProjectiveVarietyAreDecidable: on one fixed smooth projective variety over a finitely generated field of characteristic 0, cohomology dimensions, effectivity, integral members of |L| and rational or integral curves of prescribed degrees are decidable along every linear line-bundle port, so no such problem is fixed-object universal; nefness on surfaces is decidable for L^2 != 0, nef/big/movable in general are Sigma01 and open; Dehn-filling slope sets of a fixed 3-manifold are decidable for decidable properties. Informal, not independently audited.
<!-- linear-systems-and-curve-classes-on-afixed-complex-projective-variety-are-decidable:end -->


<!-- fixed-object-universality-through-one-definable-port-interprets-arithmetic:start -->
FixedObjectUniversalityThroughOneDefinablePortInterpretsArithmetic: if one positive-primitive formula realises every c.e. set through a pp-definable port, the structure pp-defines every c.e. relation on that port, hence (N;+,x), a full integral gate and a pinned bilinear interface (answers the converse question Q4 for pp-closed problems); through a non-definable port universality can coexist with a semilattice polymorphism and no gate (computable and two-sorted examples). Refutes the conjecture that (N;S,U) is gate-free and shows the sparse programmable (Z,+,P) defines multiplication. Informal, not independently audited.
<!-- fixed-object-universality-through-one-definable-port-interprets-arithmetic:end -->


<!-- addition-and-squares-form-afixed-universal-constraint-template:start -->
AdditionAndSquaresFormAFixedUniversalConstraintTemplate: under Büchi's problem (Vojta from Bombieri-Lang) one fixed CSP instance over (Z; +, squares) with two marked constants realises every c.e. set; also over Q; divisibility and powers of 2 stay decidable
<!-- addition-and-squares-form-afixed-universal-constraint-template:end -->


<!-- field-spectra-of-fixed-varieties-reduce-to-fixed-special-subvarieties-and-mordell-weil-ranks:start -->
FieldSpectraOfFixedVarietiesReduceToFixedSpecialSubvarietiesAndMordellWeilRanks: for fixed X over a number field, X(F) is finite and computable off a fixed set of non-general-type subvarieties, uniformly in F; genus-one and abelian field spectra reduce to Mordell-Weil ranks; integral points on fixed affine curves are decidable over every O_{F,S}; dichotomy table of fixed arithmetic objects after the confirmed statements
<!-- field-spectra-of-fixed-varieties-reduce-to-fixed-special-subvarieties-and-mordell-weil-ranks:end -->


<!-- cancellation-forces-coset-answer-sets-in-fixed-subgroup-membership:start -->
CancellationForcesCosetAnswerSetsInFixedSubgroupMembership: power-marked membership in a fixed subgroup has coset answer sets, so is never strongly universal; nontriviality criteria N1-N4 and a classification of classical fixed-object results
<!-- cancellation-forces-coset-answer-sets-in-fixed-subgroup-membership:end -->


<!-- one-fixed-bilinear-object-realises-exactly-npwhile-fixed-affine-objects-are-automatic:start -->
OneFixedBilinearObjectRealisesExactlyNPWhileFixedAffineObjectsAreAutomatic: one fixed object with a pinned bilinear interface has exactly the NP languages as answer sets (any uniformly c.e. class, via clocks); under NP = D the witnesses are polynomially short, also for one fixed partial integer matrix with rank-3 completion, and NP = D is equivalent to such an honest universal object; fixed affine objects have answer sets recognised by finite automata, with ultimately periodic sections. Informal, not independently audited.
<!-- one-fixed-bilinear-object-realises-exactly-npwhile-fixed-affine-objects-are-automatic:end -->


<!-- twist-spectra-are-universal-over-every-number-field-for-every-kummer-exponent:start -->
TwistSpectraAreUniversalOverEveryNumberFieldForEveryKummerExponent: one fixed smooth projective variety over any number field whose mu_l-twists with points realise any c.e. set; local set decidable, gap not c.e.; twists of genus>=2 curves and hereditarily general type varieties decidable; surfaces of general type reduce to ranks of twists of finitely many elliptic curves
<!-- twist-spectra-are-universal-over-every-number-field-for-every-kummer-exponent:end -->


<!-- one-fixed-partial-matrix-and-tensor-are-universal-over-number-rings:start -->
OneFixedPartialMatrixAndTensorAreUniversalOverNumberRings: one fixed partial matrix (rank 3) and one fixed partial 3-tensor (rank 2), two marked entries, realise every c.e. set over Z, Z[t], O_K, Q, Z[1/m], and O_{K,S} under abc; per-ring threshold table
<!-- one-fixed-partial-matrix-and-tensor-are-universal-over-number-rings:end -->


<!-- one-fixed-pattern-is-universal-over-every-subring-of-anumber-field-at-once-but-not-along-towers-to-the-algebraic-numbers:start -->
OneFixedPatternIsUniversalOverEverySubringOfANumberFieldAtOnceButNotAlongTowersToTheAlgebraicNumbers: for each number field K one bilinear pattern and one rank-3 partial matrix realise every c.e. set over every subring of K simultaneously; along any tower to the algebraic or real algebraic numbers exact universality of a fixed pattern holds on a finite interval only
<!-- one-fixed-pattern-is-universal-over-every-subring-of-anumber-field-at-once-but-not-along-towers-to-the-algebraic-numbers:end -->


<!-- one-fixed-object-realises-every-sigma-three-and-sigma-one-one-set-with-exact-index-sets:start -->
OneFixedObjectRealisesEverySigmaThreeAndSigmaOneOneSetWithExactIndexSets: one fixed object with a pinned bilinear interface and three linear markings has 'infinitely / finitely / cofinitely many solutions' answer sets running through all Pi02, Sigma02, Sigma03 sets, with the index-set table shifted up (relativised Soare); for the fixed universal Sigma11 Witt equation, emptiness and finiteness are Pi11-complete, nonemptiness, infiniteness, cofiniteness Sigma11-complete, inclusion and equality complete for forall(Sigma11 or Pi11) strictly inside Delta12, hyperarithmeticity and completeness bounded with two-sided hardness. Informal, not independently audited.
<!-- one-fixed-object-realises-every-sigma-three-and-sigma-one-one-set-with-exact-index-sets:end -->


<!-- iterated-counting-questions-on-one-fixed-object-realise-every-arithmetical-set:start -->
IteratedCountingQuestionsOnOneFixedObjectRealiseEveryArithmeticalSet: normal form Sigma0_{2j+1} = (for all but finitely many)^j over a c.e. matrix and Pi0_{2j+2} = (infinitely many)(for all but finitely many)^j, from relativised Inf/Cof completeness; hence one fixed object with a pinned bilinear interface carries every arithmetical set of each level as the answer set of a counting question in extra markings, with the exact index-set table shifted to every level; and chains of markings on the same object give every Sigma11 set (no Witt vectors or entire functions needed). Informal, not independently audited.
<!-- iterated-counting-questions-on-one-fixed-object-realise-every-arithmetical-set:end -->


<!-- fixed-object-universality-extensions-index:start -->
FixedObjectUniversalityExtensionsIndex: index of 15 packages extending fixed-object universality
<!-- fixed-object-universality-extensions-index:end -->


<!-- artin-groups-containing-an-a3-or-b3-parabolic-have-undecidable-subgroup-membership:start -->
ArtinGroupsContainingAnA3OrB3ParabolicHaveUndecidableSubgroupMembership: induced A3/B3 => undecidable subgroup membership and co-c.e. free generation; spherical Artin classification with only A(H3) x Z^k open; sphere braid groups iff n<=4; Burau(B4) faithful => GL3(Z[t,1/t]) undecidable
<!-- artin-groups-containing-an-a3-or-b3-parabolic-have-undecidable-subgroup-membership:end -->


<!-- one-fixed-diophantine-equation-has-polynomial-time-canonical-solutions-iff-pequals-np:start -->
OneFixedDiophantineEquationHasPolynomialTimeCanonicalSolutionsIffPEqualsNP: one explicit integer equation whose canonical solutions are in FP iff P=NP, NPSV iff NP=coNP, Las Vegas iff NP=ZPP; index sets on the fixed NP object decide P vs NP by arithmetical level
<!-- one-fixed-diophantine-equation-has-polynomial-time-canonical-solutions-iff-pequals-np:end -->


<!-- every-affine-scheme-is-the-scheme-of-affine-lines-on-asmooth-affine-hypersurface:start -->
EveryAffineSchemeIsTheSchemeOfAffineLinesOnASmoothAffineHypersurface: every affine scheme (and every W minus V(g1,g2)) is the scheme of affine lines of a smooth affine hypersurface; transfers affine isomorphism undecidability, the sandwich theorem and fixed-object universality to lines
<!-- every-affine-scheme-is-the-scheme-of-affine-lines-on-asmooth-affine-hypersurface:end -->


<!-- extension-into-aspherical-targets-is-not-determined-by-homology-cobordism-type:start -->
ExtensionIntoAsphericalTargetsIsNotDeterminedByHomologyCobordismType: EXT(K(G,1)) = DP(G); every non-toral nilmanifold strongly universal on one fixed 2-dim pair; hyperbolic/RAAG targets decidable; Heisenberg vs homology-cobordant hyperbolic 3-manifold opposite; Conf_4 lifting undecidable, no central commutators in B_4
<!-- extension-into-aspherical-targets-is-not-determined-by-homology-cobordism-type:end -->


<!-- fixed-objects-over-local-fields-have-polynomial-time-sections-so-universality-is-global:start -->
FixedObjectsOverLocalFieldsHavePolynomialTimeSectionsSoUniversalityIsGlobal: sections of a fixed object are finite/cofinite over C and R, in P but possibly non-automatic over Q_p; universality lives only over Z and Q
<!-- fixed-objects-over-local-fields-have-polynomial-time-sections-so-universality-is-global:end -->


<!-- ct-lines-on-hypersurfaces-meet-picard-numbers-of-elliptic-surfaces:start -->
CtLinesOnHypersurfacesMeetPicardNumbersOfEllipticSurfaces: C(t)-lines on smooth hypersurfaces = projective H10 over C(t); Fano-curve layer =_tt Picard numbers of elliptic surfaces; dimension ladder (P^3 decidable, P^4 cubic open, P^5 Picard-hard conditional); smooth cubics in P^N, N>=6, always have C(t)-lines
<!-- ct-lines-on-hypersurfaces-meet-picard-numbers-of-elliptic-surfaces:end -->


<!-- one-smooth-hypersurface-where-rational-lines-through-amoving-rational-point-are-universal:start -->
OneSmoothHypersurfaceWhereRationalLinesThroughAMovingRationalPointAreUniversal: one smooth hypersurface over every number field K with a rational curve of marks p(n) such that 'a K-line passes through p(n)' realises every c.e. set (Poonen bundle compactification + moving-point lines); scroll equivalence of lines on one smooth hypersurface realises every ceer and interprets arithmetic over every K containing Q
<!-- one-smooth-hypersurface-where-rational-lines-through-amoving-rational-point-are-universal:end -->


<!-- out-f3-ia3-and-genus-three-torelli-contain-ftwo-times-ftwo:start -->
OutF3IA3AndGenusThreeTorelliContainFTwoTimesFTwo: explicit F2xF2 (c -> ucv) in Out(F3), IA3, IO3 and separating-twist F2xF2 in Johnson kernel for g>=3; membership thresholds IA_n/IO_n n>=3, Torelli g>=3; corrects Out(F3) novelty claim of 9a88048
<!-- out-f3-ia3-and-genus-three-torelli-contain-ftwo-times-ftwo:end -->


<!-- transversal-lines-are-decidable-in-three-space-and-universal-in-higher-dimension:start -->
TransversalLinesAreDecidableInThreeSpaceAndUniversalInHigherDimension: rank-2 completion is the rational transversal-line (Schubert) problem; decidable in P^3, reduces to genus one in P^4 via effective Mordell, Sigma01-complete in a fixed P^N over every number field
<!-- transversal-lines-are-decidable-in-three-space-and-universal-in-higher-dimension:end -->


<!-- top-twenty-combinations-index:start -->
TopTwentyCombinationsIndex: index of 9 packages combining leading results
<!-- top-twenty-combinations-index:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-eight-three-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanRoundEightThreeInputs](HilbertTenthOverNumberFieldsLeanRoundEightThreeInputs/) — Lean: H10 undecidable over every number field from Alpöge's announced abc plus three named inputs (a §A.1 Selmer upper bound, the KMM majorant's linear forms condition, a Tian–Yuan–Zhang point statement); Gross–Zagier, root numbers, Smith's identity and relative multidimensional Szemerédi no longer assumed (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-eight-three-inputs:end -->


<!-- general-five-row-rank-two-completion-reduces-to-elliptic-rank-not-to-genus-one-points:start -->
GeneralFiveRowRankTwoCompletionReducesToEllipticRankNotToGenusOnePoints: lines meeting five general rational planes in P^4 form an elliptic quintic that always has a rational point (projection from a plane gives degree prime to 5); general five-row rank-2 completion <=_T elliptic rank positivity, not genus-one points
<!-- general-five-row-rank-two-completion-reduces-to-elliptic-rank-not-to-genus-one-points:end -->


<!-- hilbert-tenth-over-number-fields-lean-round-nine-six-narrow-inputs:start -->
- [HilbertTenthOverNumberFieldsLeanRoundNineSixNarrowInputs](HilbertTenthOverNumberFieldsLeanRoundNineSixNarrowInputs/) — Lean (round stopped early): H10 undecidable over every number field from Alpöge's announced abc; the §A.1 Selmer bound now split into four narrow statements and wired in after an import fix; remaining: those four, the KMM majorant condition, a Tian–Yuan–Zhang point statement; uncompiled GY draft included separately (partial formalization, supersedes earlier versions)
<!-- hilbert-tenth-over-number-fields-lean-round-nine-six-narrow-inputs:end -->


<!-- canonical-binary-quadratic-representations-are-lattice-hard:start -->
CanonicalBinaryQuadraticRepresentationsAreLatticeHard: every canonical form for representations by x^2 + f^2 y^2 (factorisation given) solves SIS, hence SIVP within O~(m); unconditional subset-sum version for f = 3^k; easy for small f
<!-- canonical-binary-quadratic-representations-are-lattice-hard:end -->


<!-- all-degrees-rational-curves:start -->
- [Rational curves of every degree on a single smooth hypersurface](AllDegreesRationalCurves/Proof.md) — A uniform genus bound confines rational and elliptic curves to any prescribed projective locus after linear enlargement. On one smooth hypersurface over the rationals every geometric rational curve has a line as its image, yet unrestricted rational-chain connectivity on marked points is computably enumerable complete over every extension field. Written proof with a Lean-checked numerical estimate.
<!-- all-degrees-rational-curves:end -->


<!-- projective-operator-tensor-determinants:start -->
- [Special-linear tensor isomorphism from projective endomorphisms](ProjectiveOperatorTensorDeterminants/Proof.md) — Informal proofs over fixed finite fields. Constructive determinant recovery on a class containing strongly rigid cubes with high rational slice ranks, and polynomial-time decision for matched projective matrix bases and a class of block triangular tensors. The unrestricted reduction remains open.
<!-- projective-operator-tensor-determinants:end -->


<!-- tensor-determinants-with-restricted-labels:start -->
- [Simultaneous determinants in tensor isomorphism](TensorDeterminantsWithRestrictedLabels/README.md) — Informal polynomial-time algorithms over fixed finite fields for commutative and triangular label actions, constructions of rigid trace tensors with high geometric slice rank, and a one-query reduction for movable blocks. The unrestricted special-linear reduction remains open.
<!-- tensor-determinants-with-restricted-labels:end -->


<!-- tensor-determinants-beyond-triangular-labels:start -->
- [Simultaneous tensor determinants beyond triangular labels](TensorDeterminantsBeyondTriangularLabels/README.md) — Informal proofs for mixed label algebras, block and permutation groups, unordered subspaces and high-rank rigid cubes. Uniform decision on the rigid class is unconditional. A varying-field witness result assumes ERH. The unrestricted TI versus special-linear TI question remains open.
<!-- tensor-determinants-beyond-triangular-labels:end -->


<!-- manin-ganz-decidability-complexity:start -->
- [Decidability and complexity in the Manin–Ganz programme](ManinGanzDecidabilityAndComplexity/README.md). Written proofs give uniform extension and orbit bounds, a lifting classification problem on fixed spaces, elimination for integral determinants and an exact oracle-query separation for number rings. The general number-field criteria specify their conditional abc inputs.
<!-- manin-ganz-decidability-complexity:end -->


<!-- one-determinant-tensor-transport:start -->
- [One determinant and the residual special-linear tensor problem](OneDeterminantTensorTransport/README.md) — Informal fixed-field Turing equivalence on a restricted family, a sufficient inverse-equation rank bound, realization of every determinant coset, and exact query counts in a character-only model. The unrestricted reduction remains open.
<!-- one-determinant-tensor-transport:end -->


<!-- manin-ganz-determinant-lifting:start -->
- [Simultaneous lifting of integral determinant congruences](ManinGanzDecidabilityAndComplexity/ManinRegisterLifting20261212.lean). Lean proves that one modulus depending on the number of vertices and the label bound suffices for positive second coordinates.
<!-- manin-ganz-determinant-lifting:end -->


<!-- finite-symmetry-tensor-transport:start -->
- [Special-linear tensor isomorphism on cubes with finite symmetry modulo scalars](FiniteSymmetryTensorTransport/README.md) — Informal fixed-field reduction preserving all three determinants in one concise balanced cube pair, plus sufficient results from small representations, permutation groups, pairings and Pauli frames. The unrestricted reduction remains open.
<!-- finite-symmetry-tensor-transport:end -->


<!-- manin-ganz-hexagon-paths:start -->
- [Manin–Ganz · Extension, arithmetic and infinite witnesses](ManinGanzHexagonPaths/README.md). Written proofs give a dimension and parity dichotomy for marked sphere degrees on fixed pairs, exact relative classes on one universal cover, affine scheme universality for core equations on SL3, and decision results for automata, quandle orbits and unit-distance graphs. The general CM-field algorithm assumes the announced effective Subspace Theorem.
<!-- manin-ganz-hexagon-paths:end -->


<!-- manin-ganz-restriction-arithmetic:start -->
- [Manin–Ganz · Restriction and arithmetic](ManinGanzRestrictionAndArithmetic/README.md). Five written proofs on the cyclic-cover cutoff, seeded tilings for Moore targets, section problems, a root-system dichotomy for core equations and arithmetic in matrix orbits. A smooth family has prescribed integral image and affine-space counts over all finite rings. The general semisimple decision algorithm assumes the announced effective Subspace Theorem.
<!-- manin-ganz-restriction-arithmetic:end -->


<!-- manin-ganz-clock-recurrence:start -->
- [Signed countdown recurrence](ManinGanzHexagonPaths/ManinClockRecurrence20261212.lean). Lean verifies the bound on return times and the exact base-four countdown identity used in the infinite path construction.
<!-- manin-ganz-clock-recurrence:end -->


<!-- manin-ganz-consecutive-product:start -->
- [Consecutive products in a smooth integral model](ManinGanzRestrictionAndArithmetic/ManinSmoothIntegral20261212.lean). For nonnegative integer q and H = q(q+1), Lean verifies that H²v + H = w² has integer solutions exactly when q = 0.
<!-- manin-ganz-consecutive-product:end -->


<!-- manin-ganz-arithmetic-extension:start -->
- [Manin–Ganz · Arithmetic and extension](ManinGanzArithmeticAndExtension/README.md). Four research drafts and a synthesis on extension over covers, integral descent, representation schemes and linear orbits. The higher-rank decision result in the orbit paper is conditional.
<!-- manin-ganz-arithmetic-extension:end -->


<!-- tensor-degeneration-distance-and-isomorphism:start -->
- [Tensor degeneration, rank distance and isomorphism](TensorDegenerationDistanceAndIsomorphism/README.md). Six proof drafts cover rational degeneration with a fixed target, rank-one bases, integral pencil certificates, rational witness heights, finite-field isometries and short Heisenberg isomorphisms.
<!-- tensor-degeneration-distance-and-isomorphism:end -->


<!-- manin-ganz-extension-energy-spectrum:start -->
- [Manin–Ganz · Extension, energy and spectrum](ManinGanzExtensionEnergyAndSpectrum/README.md). Five research drafts and a synthesis on Sobolev traces, projective embeddings, ordered K-theory, existential questions in function algebras and bosonic spectra.
<!-- manin-ganz-extension-energy-spectrum:end -->


<!-- reserve-sparse-state:start -->
- [Directed sparse state lemma](ReserveLemma/Sparse.lean) — Lean proof that some state supports only moves on coordinates whose directed girths multiply to at most the number of states.
<!-- reserve-sparse-state:end -->


<!-- finite-reserves:start -->
- [Finite reserves for repeated choices](FiniteReserves/README.md) — A characterization of all finite minimum-size profiles, NEXP-completeness for two costs, and optimal shapes from directed cycles, with applications to monomial ideals, unbiased bases, decoding, rank-one constraints, rational chains and tensor determinants. Informal proofs with a separate Lean counting lemma.
<!-- finite-reserves:end -->


<!-- manin-ganz-projective-containment:start -->
- [Manin–Ganz · Undecidable containment of a fixed smooth projective variety](ManinGanzProjectiveContainment/README.md). A research draft on abstract embeddings, the dimension of morphism images, and finite reductions.
<!-- manin-ganz-projective-containment:end -->


<!-- tensor-proof-complexity-restriction-and-isomorphism:start -->
- [Tensor proof complexity, restriction and isomorphism](TensorProofComplexityRestrictionAndIsomorphism/README.md). Five research drafts on Polynomial Calculus degree, integral subrank, rational degeneration, integral cubes and finite-field tensor transport.
<!-- tensor-proof-complexity-restriction-and-isomorphism:end -->


<!-- manin-ganz-projective-morphisms:start -->
- [Manin–Ganz · Projective morphisms, iteration and isomorphism](ManinGanzProjectiveMorphisms/README.md). Research drafts on nonconstant maps, iterated endomorphisms, retractions, graph avoidance and isomorphism of split projective bundles.
<!-- manin-ganz-projective-morphisms:end -->


<!-- matrix-multiplication-unit-targets-and-tensor-isomorphism:start -->
- [Matrix multiplication, unit targets and tensor isomorphism](MatrixMultiplicationUnitTargetsAndTensorIsomorphism/README.md). Six research drafts cover fixed-target restriction, rational curve subrank, integral tensors with two binary sides, linear proof degree, finite-field transport and integral cubes.
<!-- matrix-multiplication-unit-targets-and-tensor-isomorphism:end -->


<!-- manin-ganz-morphism-diagrams:start -->
- [Manin–Ganz · Which patterns of morphisms can occur?](ManinGanzMorphismDiagrams/README.md). Five research drafts on universal projective families, quasi-projective dominance, diagram complexity, surface retractions and infinite towers.
<!-- manin-ganz-morphism-diagrams:end -->


<!-- integral-subrank-and-tensor-isomorphism:start -->
- [Integral subrank, local approximation and tensor isomorphism](IntegralSubrankAndTensorIsomorphism/README.md). Five research drafts on the residue-field criterion for integral subrank two, approximation at high geometric rank, binary multiplicities over finite fields, proof degree and integral pencils.
<!-- integral-subrank-and-tensor-isomorphism:end -->


<!-- integral-w-and-tensor-isomorphism:start -->
- [Integral binary restriction and tensor isomorphism](IntegralWAndTensorIsomorphism/README.md). Four research drafts on integral restriction to W and other binary tensors, fixed-order transport over finite fields, proof degree for algebra tensors and integral pencil equivalences.
<!-- integral-w-and-tensor-isomorphism:end -->


<!-- manin-ganz-fixed-geometry:start -->
- [Manin–Ganz · Fixed surfaces, automorphisms and projective dominance](ManinGanzFixedGeometry/README.md). Five research drafts on nonconstant maps, dimensions of components, retract surfaces, fixed loci and dominance for nonnormal projective varieties.
<!-- manin-ganz-fixed-geometry:end -->


<!-- tensor-search-and-determinants:start -->
- [Tensor search and simultaneous determinants](TensorSearchAndDeterminants/README.md). Four research drafts on deterministic square-root search for random cubes, recovery from invertible slices, arbitrary supplied permutation covers and lower bounds for restricted comparison queries.
<!-- tensor-search-and-determinants:end -->


<!-- manin-ganz-universal-isomorphism:start -->
- [Manin–Ganz · Universal equivalence relations in affine isomorphism](ManinGanzUniversalIsomorphism/README.md). A proposed answer to the final part of Ganz’s Question 9.15 on pairwise classification in fixed dimension.
<!-- manin-ganz-universal-isomorphism:end -->


<!-- manin-ganz-arithmetic-loci:start -->
- [Manin–Ganz · Arithmetic loci in geometry and topology](ManinGanzArithmeticLoci/README.md). Rank-two automorphisms, elliptic curves with trivial normal bundle, torus retracts of nilmanifolds and chains of polarized isomorphisms.
<!-- manin-ganz-arithmetic-loci:end -->


<!-- exact-average-tensor-search:start -->
- [Exact average-time tensor search](ExactAverageTensorSearch/README.md). Deterministic listing with a uniform source and arbitrary presentation and target, a proof audit, rectangular extensions, and quantum search with coherent table access.
<!-- exact-average-tensor-search:end -->


<!-- manin-ganz-projective-orbits:start -->
- [Manin–Ganz · Projective isomorphism, contractions and rational approximation](ManinGanzProjectiveOrbits/README.md). K3 restriction groups and fourfolds, universal contraction chains, rational accumulation at smooth fibres and towers of ramified covers.
<!-- manin-ganz-projective-orbits:end -->


<!-- tensor-cycles-and-search:start -->
- [Cycles and tensor search](TensorCyclesAndSearch/README.md). Research drafts on subexponential canonization over growing fields, uniform and rectangular mean-time bounds, and quantum search without coherent table access.
<!-- tensor-cycles-and-search:end -->


<!-- manin-ganz-ordinary-isomorphism:start -->
- [Manin–Ganz · Ordinary isomorphism of smooth projective varieties](ManinGanzOrdinaryIsomorphism/README.md). Research drafts proposing a universal isomorphism relation on a smooth projective family of simply connected varieties of Kodaira dimension zero.
<!-- manin-ganz-ordinary-isomorphism:end -->


<!-- manin-ganz-point-orbits:start -->
- [Manin–Ganz · Point orbits, conjugacy and dominant morphisms](ManinGanzPointOrbits/README.md). Six research drafts on point blowups, automorphism groups, dominant morphisms, finite étale covers and K3 specialization.
<!-- manin-ganz-point-orbits:end -->


<!-- tensor-orbits-and-minrank:start -->
- [Tensor orbits, rectangular search and MinRank](TensorOrbitsAndMinRank/README.md). Field-uniform canonization on typical cubes, rectangular isomorphism via incidence graphs, and a conditional reduction to planted MinRank.
<!-- tensor-orbits-and-minrank:end -->


<!-- manin-ganz-finite-precision:start -->
- [Manin–Ganz · Finite precision and projective automorphisms](ManinGanzFinitePrecision/README.md). Six drafts on reductions of projective varieties, real forms, degree spectra, conjugacy and point orbits.
<!-- manin-ganz-finite-precision:end -->


<!-- cubic-alternating-rectangular:start -->
- [Cubic and alternating forms, rectangular tensors and MinRank](CubicAlternatingAndRectangular/README.md). Research drafts on canonization by marked cycles, wide matrix spaces and linear sketch bounds.
<!-- cubic-alternating-rectangular:end -->


<!-- manin-ganz-companions:start -->
- [Manin–Ganz · Companions, finite generation and universal comparison](ManinGanzCompanions/README.md). Six drafts on everywhere locally isomorphic varieties, automorphism groups, quadratic twists, profinite conjugacy and degrees.
<!-- manin-ganz-companions:end -->


<!-- fixed-forms-widths-measurements:start -->
- [Fixed-field forms, arbitrary tensor widths and quantum measurements](FixedFormsWidthsAndMeasurements/README.md). Research drafts on deterministic square-root exponents, wide matrix spaces, joint measurements and adaptive linear queries.
<!-- fixed-forms-widths-measurements:end -->


<!-- tensor-thresholds-and-search:start -->
- [Exact tensor and form search and two measurement thresholds](TensorThresholdsAndSearch/README.md). Research drafts on deterministic mean-time comparison, hidden shift success probabilities and adaptive low-rank queries.
<!-- tensor-thresholds-and-search:end -->


<!-- manin-ganz-sixfold:start -->
- [Manin–Ganz · A six-dimensional companion family](ManinGanzSixfold/README.md). Five drafts on a proposed counterexample to Mazur’s finiteness conjecture for companions, explicit geometry and descent.
<!-- manin-ganz-sixfold:end -->


<!-- tensor-space-and-width:start -->
- [Polynomial-space tensor search and middle dimensions](TensorSpaceAndWidth/README.md). Research drafts on low-space listing, deterministic matrix-space and form comparison, and communication for hidden low-rank directions.
<!-- tensor-space-and-width:end -->


<!-- powers-radicals-distances-20261212:start -->
- [Powers, radicals and rational distances](PowersRadicalsAndRationalDistances/) — Written proofs of eventual exact progression maxima, weighted radical bounds, effective equal-power enumeration and simple Lucas divisors under specified Alpöge hypotheses. Includes classical conic finiteness and conditional surface bounds. No formal verification.
<!-- powers-radicals-distances-20261212:end -->


<!-- portfolio-top-fifty-december-2026:start -->
- [Top 50 proofs and research results](PortfolioTop50December/README.md). December 12, 2026 assessment with links to proof sources and verification limits.
<!-- portfolio-top-fifty-december-2026:end -->


<!-- tensor-intrinsic-subspaces:start -->
- [Input-dependent subspaces for tensor search](TensorIntrinsicSubspaces/README.md). Research drafts on faster search for recognized sources over extension fields, deterministic symmetric and cubic comparison, and time-space bounds.
<!-- tensor-intrinsic-subspaces:end -->


<!-- stability-extension-universality-20261212:start -->
- [Stability, extension and universality](StabilityExtensionAndUniversality/README.md) — Five written arguments on Σ⁰₂-complete Lyapunov stability, Hilbert-to-ℓ₁ extension with loss below 1.795, Busy Beaver growth in rank-three completion, real line rulings and conditional bounded counting.
<!-- stability-extension-universality-20261212:end -->


<!-- special-linear-tensor-transport-geometry:start -->
- [Projective correspondences for tensor determinants](SpecialLinearTensorTransport/Geometry.md) — Combining several Frobenius shifts reduces simultaneous determinant recovery to ordinary TI on a class with two-dimensional label factors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-geometry:end -->


<!-- special-linear-tensor-transport-solvable:start -->
- [Tensor determinants under solvable matrix group covers](SpecialLinearTensorTransport/Solvable.md) — A deterministic TI oracle algorithm handles given solvable matrix covers without a bound on their prime divisors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-solvable:end -->


<!-- special-linear-tensor-transport-operators:start -->
- [Three adjoint algebras and simultaneous tensor determinants](SpecialLinearTensorTransport/Operators.md) — Tests on the input tensors use genuine pair automorphisms to remove inner changes of basis and reduce the remaining small multiplicities to TI. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-operators:end -->


<!-- special-linear-tensor-transport-single:start -->
- [One tensor comparison for solvable matrix covers](SpecialLinearTensorTransport/Single.md) — A determinant line construction gives a many-one reduction for a polynomial list of joint covering translates. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-single:end -->


<!-- special-linear-tensor-transport-relaxedimage:start -->
- [Reconstructing determinant images from relaxed fibres](SpecialLinearTensorTransport/RelaxedImage.lean) — Lean verifies that sound outputs containing the kernel image and lifts of quotient generators generate the entire image. Only this group lemma is formally verified. The unrestricted tensor reduction remains open.
<!-- special-linear-tensor-transport-relaxedimage:end -->


<!-- special-linear-tensor-transport-graph:start -->
- [Joint descent for two dimensional tensor label factors](SpecialLinearTensorTransport/Graph.md) — Cross-factor correspondences over different extensions allow local field descent and simultaneous rank tests. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-graph:end -->


<!-- proof-jointprimedensities:start -->
- [Joint prime densities from a quadratic cutoff](JointPrimeDensities/README.md) — Under Dedekind ERH, prime-field answers up to a quadratic bit-length bound recover exact joint densities for fixed polynomial families, even with a small fraction of errors. Written proof.
<!-- proof-jointprimedensities:end -->


<!-- proof-abelianlogarithmsandrealorbitclosures:start -->
- [Abelian logarithms and real orbit closures](AbelianLogarithmsAndRealOrbitClosures/README.md) — Conditional on the period orbit and 1-motive comparisons, compute closures and decide infinite semialgebraic visits for translations on real abelian varieties. Written proof.
<!-- proof-abelianlogarithmsandrealorbitclosures:end -->


<!-- special-linear-tensor-transport-quotient:start -->
- [Tensor determinants with one covered mode](SpecialLinearTensorTransport/Quotient.md) — A permutation quotient with solvable kernel suffices on one mode. There is also a randomized version for specified simple factors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-quotient:end -->


<!-- proof-isogenycoincidencesonmovingplanecurves:start -->
- [Listing isogeny coincidences on moving plane curves](IsogenyCoincidencesOnMovingPlaneCurves/README.md) — Conditional on the stated family 383 results, list rational isogeny pairs in polynomial time at fixed degree and obtain a uniform finite set for algebraic triples under the stated projection hypotheses. Written proof.
<!-- proof-isogenycoincidencesonmovingplanecurves:end -->


<!-- special-linear-tensor-transport-projective:start -->
- [Simultaneous tensor determinants from projective operators](SpecialLinearTensorTransport/Projective.md) — Operator lines over unrelated extensions can generate a proper algebra with radical. The tests use its simple sizes and multiplicities. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-projective:end -->


<!-- proof-nineunknownsimaginaryquadraticorders:start -->
- [Four extra unknowns over all imaginary quadratic orders](NineUnknownsImaginaryQuadraticOrders/README.md) — One polynomial preserves the integer solutions over every order. The five-variable theorem of Sun and Xie gives nine unknowns. Written proof with a Lean-checked Pell congruence.
<!-- proof-nineunknownsimaginaryquadraticorders:end -->


<!-- proof-certifiedexponentialsolutionsets:start -->
- [Computable witnesses for exponential systems](CertifiedExponentialSolutionSets/README.md) — Conditional on the family 382 differential rank assertions, enumerate dense witnesses and approximate compact solution sets at real and finite places. Written proof.
<!-- proof-certifiedexponentialsolutionsets:end -->


<!-- proof-padicmultiplereachabilityatarbitrarylogrank:start -->
- [Multiple p-adic reachability at arbitrary logarithmic rank](PadicMultipleReachabilityAtArbitraryLogRank/README.md) — Conditional on p-adic Schanuel and effective truncated Vojta, decide simultaneous visits with Presburger constraints for split semisimple unit spectra at finitely many odd primes. Written proof.
<!-- proof-padicmultiplereachabilityatarbitrarylogrank:end -->


<!-- tensorgroupcounts-results:start -->
- [Group orders and prime-power search](TensorGroupCounts/README.md). Research proofs on weighted counting tests for implicit finite groups.
<!-- tensorgroupcounts-results:end -->


<!-- proof-fivetermradicalexponent:start -->
- [The five-term radical exponent reduces to finitely many curves](FiveTermRadicalExponent/README.md) — Under effective truncated Vojta, the exponent is rational between five and six, with a finite formula using genus-zero and genus-one curves. Written reduction.
<!-- proof-fivetermradicalexponent:end -->


<!-- special-linear-tensor-transport-classical:start -->
- [Normalizing a tensor mode by lifting classical transformations](SpecialLinearTensorTransport/Classical.md) — The reduction tests which classical transformations lift and uses them to match flags without changing determinants. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-classical:end -->


<!-- special-linear-tensor-transport-lie:start -->
- [Removing inner actions on split Lie algebras in tensor isomorphism](SpecialLinearTensorTransport/Lie.md) — For suitable split Lie algebras and tested lifts the remaining commutants suffice. Basis recovery on the split class uses a Las Vegas algorithm. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-lie:end -->


<!-- special-linear-tensor-transport-intrinsic:start -->
- [Recovering rigid tensors through three large subspaces](SpecialLinearTensorTransport/Intrinsic.md) — Rank gaps expose a diagram with six spaces. A direct algorithm with witnesses covers a rigid family in every characteristic. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-intrinsic:end -->


<!-- proof-mixedplaceschedulegrowth:start -->
- [Growth of simultaneous real and p-adic visit schedules](MixedPlaceScheduleGrowth/README.md) — Conditional on the stated family 382 and 383 inputs, decide finite visits, compute the counting exponent and exhibit a grid with bounded gaps for infinite schedules. Written proof.
<!-- proof-mixedplaceschedulegrowth:end -->


<!-- proof-paritywirecostwithfalsepositives:start -->
- [Parity tensor networks with false positives](ParityWireCostWithFalsePositives/README.md) — A conditional support inequality from arithmetic tensor geometry gives exact weighted cost under local error budgets for pair labels. Written proof.
<!-- proof-paritywirecostwithfalsepositives:end -->


<!-- proof-sharprankofrationalpointsinsimultaneouspadicclosures:start -->
- [Sharp rank of rational points in simultaneous p-adic closures](SharpRankOfRationalPointsInSimultaneousPadicClosures/README.md) — Under independence of prime logarithms, the finite rank case has sharp upper bound r(r+1)/2 for local dimension r. Written proof.
<!-- proof-sharprankofrationalpointsinsimultaneouspadicclosures:end -->


<!-- proof-radicalexponentdimensionbound:start -->
- [Dimension bounds for radical exponents](RadicalExponentDimensionBound/README.md) — Under effective truncated Vojta, the n-term exponent is at most (n−1)(n−2)/2, with a stronger bound outside lower-dimensional sets and a finite curve formula for six terms. Written proof.
<!-- proof-radicalexponentdimensionbound:end -->


<!-- special-linear-tensor-transport-uniform:start -->
- [Uniform comparison through bounded quotient coordinates](SpecialLinearTensorTransport/Uniform.md) — Deterministic decision for a class with finite symmetry modulo scalars. Explicit witnesses on the rigid subclass use the December 12 Dedekind zeta claim under the stated order bound. Informal proof over varying finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-uniform:end -->


<!-- proof-mixedplacescheduleasymptotics:start -->
- [A computable leading constant for mixed-place visit schedules](MixedPlaceScheduleAsymptotics/README.md) — Conditional on the period, p-adic Schanuel and effective Vojta inputs, compute the leading constant and a modulus of convergence for counting simultaneous hits. Written proof.
<!-- proof-mixedplacescheduleasymptotics:end -->


<!-- exacttensorsearchspace-results:start -->
- [Exact square-root search and polynomial workspace](ExactTensorSearchSpace/README.md). Proof drafts for zero-error quantum search, classical advice and uniform parity tests.
<!-- exacttensorsearchspace-results:end -->


<!-- special-linear-tensor-transport-jets:start -->
- [Higher derivatives of tensor automorphisms](SpecialLinearTensorTransport/Jets.md) — Truncated automorphism equations reveal label decompositions that first derivatives can miss even at constant contraction rank. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-jets:end -->


<!-- special-linear-tensor-transport-cyclic:start -->
- [Norms in towers and cyclic permutation lifts for tensor determinants](SpecialLinearTensorTransport/Cyclic.md) — Matched semilinear blocks admit a TI reduction with no common splitting field under the stated tower conditions. Informal proof over number fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-cyclic:end -->


<!-- proof-exteriorpowersrefutepoonenquestionthreethree:start -->
- [Exterior powers and the dimension of p-adic closures](ExteriorPowersRefutePoonenQuestionThreeThree/README.md) — Explicit split tori give an unconditional gap in Question 3.3 of Poonen with ratios tending to two. The general symbolic calculation assumes weak p-adic Schanuel. Written proof.
<!-- proof-exteriorpowersrefutepoonenquestionthreethree:end -->


<!-- proof-radicalexponentfieldspectrum:start -->
- [Minimal exceptions and radical exponents over number fields](RadicalExponentFieldSpectrum/README.md) — Assuming the relative truncated height inequality, the five- and six-term exponents take finitely many rational values over all number fields. Written proof.
<!-- proof-radicalexponentfieldspectrum:end -->


<!-- proof-logarithmiccompletionsandgrothendiecknilpotents:start -->
- [Genus-one nilpotents invisible at logarithmic completions](LogarithmicCompletionsAndGrothendieckNilpotents/README.md) — Independent square-zero classes yield nilpotents of every order in the common kernel for a selected family of completions, conditionally on logarithm independence. Written proof.
<!-- proof-logarithmiccompletionsandgrothendiecknilpotents:end -->


<!-- proof-effectiveallpowershodgetest:start -->
- [One computable Hodge test for all powers of an abelian variety](EffectiveAllPowersHodgeTest/README.md) — Assuming Mumford–Tate at 3, compute rational Hodge generators and reduce algebraicity on every power to one explicit power. Written proof.
<!-- proof-effectiveallpowershodgetest:end -->


<!-- special-linear-tensor-transport-arithmeticgeometry:start -->
- [Rational tensor comparisons from local weights and a common list of primes](SpecialLinearTensorTransport/ArithmeticGeometry.md) — Local lattice bounds give a same-field TI reduction. Assuming Dedekind ERH a separate comparison tests rigid rational inputs over varying prime fields with a specified dyadic exception. Informal proof over the rationals. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-arithmeticgeometry:end -->


<!-- proof-padicclosureequalityissymbolicdeterminanttesting:start -->
- [Testing equality of p-adic closure dimensions](PadicClosureEqualityIsSymbolicDeterminantTesting/README.md) — Under homogeneous logarithm independence, equality with the algebraic bound is polynomial-time equivalent to symbolic determinant nonvanishing, even for sparse inputs. Written proof.
<!-- proof-padicclosureequalityissymbolicdeterminanttesting:end -->


<!-- proof-computingabelianperiodideals:start -->
- [Computing algebraic relations between abelian periods](ComputingAbelianPeriodIdeals/README.md) — Under the period orbit and Mumford–Tate inputs, construct defining ideals for arbitrary finite lists of abelian period matrices. Written proof.
<!-- proof-computingabelianperiodideals:end -->


<!-- proof-polynomialclocksandundecidablehitting:start -->
- [Polynomial clocks and undecidable hitting](PolynomialClocksAndUndecidableHitting/README.md) — Conditional computable uniform densities and a decidable positivity test coexist with unconditional undecidability of a single hit, even at degree two. Written proof.
<!-- proof-polynomialclocksandundecidablehitting:end -->


<!-- proof-mixedperioddisjointness:start -->
- [Multiple zeta values, logarithms and abelian periods](MixedPeriodDisjointness/README.md) — Conditional on the period orbit and mixed Tate inputs, multiple zeta and abelian period fields are linearly disjoint over the Tate parameter, with independent logarithms. Written proof.
<!-- proof-mixedperioddisjointness:end -->


<!-- proof-poonendimensionboundiscomputableforcommutativealgebraicgroups:start -->
- [Computing the algebraic dimension bound for commutative groups](PoonenDimensionBoundIsComputableForCommutativeAlgebraicGroups/README.md) — Compute the bound of Poonen over the rationals and semidecide equality with the p-adic closure dimension for compact inputs. Written proof.
<!-- proof-poonendimensionboundiscomputableforcommutativealgebraicgroups:end -->


<!-- proof-gapranktwocompletionwithdensehighdegree:start -->
- [A constant gap for rank-two completion](GapRankTwoCompletionWithDenseHighDegree/README.md) — A loss-preserving reduction gives existential real hardness and forces high algebraic degree at a positive fraction of all matrix entries even with errors. Written proof.
<!-- proof-gapranktwocompletionwithdensehighdegree:end -->


<!-- special-linear-tensor-transport-finiteprimes:start -->
- [A common prime list for finite tensor stabilizers](SpecialLinearTensorTransport/FinitePrimes.md) — Assuming Dedekind ERH one random list handles rational special-linear inputs with the stated Galois actions. Finite-field tests still require special-linear comparison. Informal proof over the rationals. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-finiteprimes:end -->


<!-- special-linear-tensor-transport-subsystem:start -->
- [Recovering a tensor subsystem when all automorphism derivatives are scalar](SpecialLinearTensorTransport/Subsystem.md) — Relations among products reveal a smaller system on which a higher derivative identifies the label blocks. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-subsystem:end -->


<!-- special-linear-tensor-transport-subsystemwitnesses:start -->
- [Deterministic witnesses on rigid constant-rank tensors](SpecialLinearTensorTransport/SubsystemWitnesses.md) — An oracle-free algorithm recovers a comparison for each attainable determinant triple in the stated families. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-subsystemwitnesses:end -->


<!-- tensorallpoints-results:start -->
- [Simultaneous tensor recovery at every point](TensorAllPoints/README.md). Research drafts on complete pointed records, polynomial-space comparison, finite-field descent and two irreducible operators.
<!-- tensorallpoints-results:end -->


<!-- special-linear-tensor-transport-uniformcovers:start -->
- [Finite permutation images with determinant values over growing fields](SpecialLinearTensorTransport/UniformCovers.md) — A bounded number of determinant coordinates suffices to combine fixed matching tests by TI queries without factoring the field group order. Informal proof over varying finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-uniformcovers:end -->


<!-- proof-allresiduedegreesandramification:start -->
- [One quadratic prime cutoff for all residue degrees and ramification indices](AllResidueDegreesAndRamification/README.md) — Smooth strata synchronize local fields, valuation rings and all truncations away from controlled primes. Dedekind ERH gives a robust polynomial-time density calculation. Written proof.
<!-- proof-allresiduedegreesandramification:end -->


<!-- proof-localclosuredimensionsandtheirfrobeniusdistribution:start -->
- [Local closure dimensions and their Frobenius distribution](LocalClosureDimensionsAndTheirFrobeniusDistribution/README.md) — Compute a single-place bound over number fields. Weak p-adic Schanuel gives equality for affine groups and Dedekind ERH provides small representatives. Written proof.
<!-- proof-localclosuredimensionsandtheirfrobeniusdistribution:end -->


<!-- proof-primepowersavingsfortensornetworks:start -->
- [Prime powers admitting short tensor networks](PrimePowerSavingsForTensorNetworks/README.md) — Conditional on adelic tensor comparison, a weighted product of all prime powers permitting a cost saving is bounded by the Frobenius norm, sharply even at full flattening rank. Written proof.
<!-- proof-primepowersavingsfortensornetworks:end -->


<!-- special-linear-tensor-transport-boxes:start -->
- [Computing field norms by descending products on partial assignments](SpecialLinearTensorTransport/Boxes.md) — A single ordinary tensor comparison handles multiplication isotopes for a family of primitive extensions with factorial normal closure. Informal proof over number fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-boxes:end -->


<!-- lens-zeta-series:start -->
[Lens series from multiple zeta values](LensZetaSeries/README.md) gives a single fixed-weight simplex integral that distinguishes reachable, observable framed tensors over the algebraic numbers, conditional on OpenAI’s Hoffman independence theorem. The written proof gives a sharp word cutoff of $2n-1$, polynomial-time comparison from rational presentations, and a binary variant equivalent to mixed-weight independence.
<!-- lens-zeta-series:end -->


<!-- proof-powerful:start -->
- [Effective finiteness for powerful zero sums with overlapping prime factors](Powerful/README.md) — Assuming effective Vojta, list powerful primitive zero sums under a weighted valuation condition and compute optimal multipliers for a family of radical bounds. Written proof.
<!-- proof-powerful:end -->


<!-- proof-twocoordinatetorusgeneratorshavesharpfourthirdsgap:start -->
- [A sharp four-thirds gap for two-coordinate prime generators](TwoCoordinateTorusGeneratorsHaveSharpFourThirdsGap/README.md) — Graph tests compute the algebraic bound unconditionally and the analytic dimension under weak p-adic Schanuel. A four-cycle gives equality without hypotheses. Written proof.
<!-- proof-twocoordinatetorusgeneratorshavesharpfourthirdsgap:end -->


<!-- binary-form-lines:start -->
[Binary forms and lines on surfaces](BinaryFormLines/README.md) gives smooth surfaces in projective three-space where any rational line yields one through a specified point. Under Dedekind ERH, relative irreducibility gives a polynomial bound for a prime where one surface has a line and the other has none. At a supplied prime, line extraction in this family is equivalent to dense polynomial factoring by unconditional deterministic polynomial-time reductions. Informal proofs.
<!-- binary-form-lines:end -->


<!-- manin-extension-fibres:start -->
- [Retractions onto an even sphere with finite fibres](ManinExtensionFibres/README.md) — Conditional on two OpenAI preprints, sphere retraction is halting-complete with finite relative homotopy counts admitting no computable upper bound. All finite-order tests pass and odd zeta measurements of cup squares are jointly equidistributed in every residue class. Informal proof.
<!-- manin-extension-fibres:end -->


<!-- proof-ramifiedtensornetworksavings:start -->
- [Tensor savings over algebraic residue fields and ramified extensions](RamifiedTensorNetworkSavings/README.md) — Adelic tensor comparison bounds the product of primes allowing cheaper networks over algebraic closures, with fractional precision for degenerations. Conditional written proof.
<!-- proof-ramifiedtensornetworksavings:end -->


<!-- proof-projectivepathperiodideals:start -->
- [Computing all polynomial relations among projective path periods in degree one](ProjectivePathPeriodIdeals/README.md) — Conditional on period orbit, Mumford–Tate and mixed Tate inputs, compute the ideal for relative periods together with logarithms and odd zeta values. Written proof.
<!-- proof-projectivepathperiodideals:end -->


<!-- proof-bordertensornetworksinvaryingcharacteristic:start -->
- [A degree penalty for border tensor networks in varying characteristic](BorderTensorNetworksInVaryingCharacteristic/README.md) — A lifting lemma for polynomial images gives precision inverse to image degree. Under adelic comparison this bounds the product of primes allowing cheaper border networks. Written proof.
<!-- proof-bordertensornetworksinvaryingcharacteristic:end -->


<!-- lens-gluing-zeros:start -->
[When gluing counts coincide](LensGluingZeros/README.md) computes all rule multiplicities giving equal homotopy-class counts into finite-group classifying spaces, conditional on OpenAI’s effective truncated Vojta inequality. The written proof treats cancellations through unit equations and gives a separate unconditional undecidability result for commuting unipotent matrix weights.
<!-- lens-gluing-zeros:end -->


<!-- proof-uniquecertificatesformovingunitequations:start -->
- [Unique certificates for moving unit equations](UniqueCertificatesForMovingUnitEquations/README.md) — Under effective Vojta and the indicated binary form input, unambiguous polynomial-time verification recovers the full lists for bounded parameters. Written proof.
<!-- proof-uniquecertificatesformovingunitequations:end -->


<!-- proof-nonuniteigenvaluesinpadicsemialgebraicorbitproblem:start -->
- [Nonunit eigenvalues in the p-adic semialgebraic orbit problem](NonunitEigenvaluesInPadicSemialgebraicOrbitProblem/README.md) — Decide single-time reachability for diagonalizable matrices at unit rank at most one, with a conditional arbitrary-rank extension for odd primes. Written proof.
<!-- proof-nonuniteigenvaluesinpadicsemialgebraicorbitproblem:end -->


<!-- proof-multiplepadicvisitswithnonuniteigenvaluesandoneindependentunit:start -->
- [Multiple p-adic visits with nonunit eigenvalues and one independent unit](MultiplePadicVisitsWithNonunitEigenvaluesAndOneIndependentUnit/README.md) — Under effective truncated Vojta, decide simultaneous visits at local unit rank at most one, including common unknown starting points and the prime two. Written proof.
<!-- proof-multiplepadicvisitswithnonuniteigenvaluesandoneindependentunit:end -->


<!-- one-square-branch-spaces:start -->
- [One square test for every effectively closed path space](OneSquareBranchSpaces/README.md) realizes every effectively closed Baire space subset by a fixed scalar recurrence on one finitely generated additive subgroup. Every finite prefix length is feasible. The written proof works unconditionally with powers of π and conditionally with real logarithms, p-adic logarithms or odd zeta values.
<!-- one-square-branch-spaces:end -->


<!-- tensorsingersearch-results:start -->
- [Diagonal actions and tensor comparison](TensorSingerSearch/README.md). Research drafts on prescribed one-mode actions, low-degree determinant coefficients and a polynomial-space source index.
<!-- tensorsingersearch-results:end -->


<!-- special-linear-tensor-transport-pinned:start -->
- [Determinants after fixing quotient maps](SpecialLinearTensorTransport/Pinned.md) — One feasibility query suffices for all joint determinants once the quotient maps of a vanishing triple are fixed, including in characteristic two. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-pinned:end -->


<!-- manin-powerful-degrees:start -->
- [One or two marked degrees in sphere retraction](ManinPowerfulDegrees/README.md) — One 3-full degree per unknown permits halting-complete extension. Adding a shifted 3-full degree gives NP-completeness and #P-complete degree counting even for a single linear attachment, conditional on the December OpenAI abc bound. Informal proof.
<!-- manin-powerful-degrees:end -->


<!-- proof-dividedpowersofmultiplezetavalues:start -->
- [The divided power algebra of multiple zeta values at two](DividedPowersOfMultipleZetaValues/README.md) — Under the numerical Hoffman basis and confluence inputs, determine the exact powers of two dividing ordinary zeta monomials in the full multiple zeta lattice. Written proof.
<!-- proof-dividedpowersofmultiplezetavalues:end -->


<!-- one-incidence-on-universal-lines:start -->
[One incidence condition on a universal family of lines](OneIncidenceOnUniversalLines/README.md) realizes binary-form evaluations by one codimension-two linear space on a smooth hypersurface. Assuming the effective truncated Vojta inequality on the projective line, more than $2n$ distinct marks control the Plücker height of every disjoint line of bounded degree by its field discriminant and primes of contact. Explicit pencils show the threshold is sharp and attain the limiting coefficient when $n$ divides the number of distinct marks and all marks are simple. Informal proof.
<!-- one-incidence-on-universal-lines:end -->


<!-- special-linear-tensor-transport-singlerelation:start -->
- [A single relation for special linear tensor comparison](SpecialLinearTensorTransport/SingleRelation.md) — A constant number of special linear comparisons of multiplication modulo one homogeneous relation suffices for the full special linear problem. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-singlerelation:end -->


<!-- lens-prime-gram:start -->
[Prime fields and universal count identities](LensPrimeGram/README.md) recovers every rational polynomial identity of a fixed degree among marked line and Manin extension counts over all good finite fields. Conditional on Dedekind ERH, the written proof gives a polynomial prime cutoff, a tolerance for corrupted counts, and a pair of pencils whose finite-field counts agree despite different rational counts.
<!-- lens-prime-gram:end -->


<!-- isogeny-ranks-on-lines:start -->
[Isogeny ranks on lines](IsogenyRanksOnLines/README.md) computes the exact closure of algebraic line configurations whose associated elliptic curves occupy at most a specified number of non-CM isogeny classes. The proof specializes independent coordinates to CM values and descends through exceptional fibers. It gives minimum ranks and witnesses, conditional on effective modular Zilber–Pink. Informal proof.
<!-- isogeny-ranks-on-lines:end -->


<!-- proof-simultaneouszerosofsparseexponentialsums:start -->
- [Simultaneous zeros of sparse exponential sums](SimultaneousZerosOfSparseExponentialSums/README.md) — Under bounded-degree truncated Vojta, compute the entire common zero set in deterministic polynomial time for fixed dimension and sparsity. Variable dimension gives NP-completeness even at bounded rank per equation. Written proof.
<!-- proof-simultaneouszerosofsparseexponentialsums:end -->


<!-- manin-logarithmic-rank-two:start -->
- [A rank threshold for one bilinear equation in prime logarithms](ManinLogarithmicRankTwo/README.md) — Conditional on the December OpenAI theorem on p-adic logarithms, rank one is decidable and a fixed rank-two matrix encodes halting at every prime with identical local counts for all inputs. Variables range over ordinary integers. Informal proof.
<!-- manin-logarithmic-rank-two:end -->


<!-- lens-log-places:start -->
[How many primes can hide different framed tensor observations?](LensLogPlaces/README.md) gives the sharp bound $(2n-1)d$ for $n$-state word series with transition degree $d$ in logarithms of primes, conditional on OpenAI’s logarithmic independence theorem. The written proof treats corrupted reports and gives separate local isomorphism bounds when reachability or observability fails.
<!-- lens-log-places:end -->


<!-- proof-infinitepadicvisitsfromonefixedstartingpoint:start -->
- [Infinite p-adic visits from one fixed starting point](InfinitePadicVisitsFromOneFixedStartingPoint/README.md) — At normalized unit rank at most one, decide infinite visits to each target from the same point even for nonunit eigenvalues. A computable witness can be necessarily transcendental. Written proof.
<!-- proof-infinitepadicvisitsfromonefixedstartingpoint:end -->


<!-- special-linear-tensor-transport-heavy:start -->
- [Finding vanishing restrictions from frequent tensor contractions](SpecialLinearTensorTransport/Heavy.md) — Deterministic ordinary TI queries recover all joint determinant triples in polynomial time at logarithmic analytic or slice rank without a supplied decomposition. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-heavy:end -->


<!-- proof-commutingsemisimplehyperplanereachability:start -->
- [Sharp word length for commuting semisimple hyperplane reachability](CommutingSemisimpleHyperplaneReachability/README.md) — In fixed matrix dimension, truncated Vojta gives sharp shortest-word bounds and a polynomial-time search at bounded projective rank. The lower constructions are unconditional. Written proof.
<!-- proof-commutingsemisimplehyperplanereachability:end -->


<!-- proof-logarithmicweightzetacircuitidentity:start -->
- [Polynomial identity testing with logarithmic-weight zeta values](LogarithmicWeightZetaCircuitIdentity/README.md) — Assuming the Hoffman basis and confluence results, equality of monotone circuits with multiple zeta constants of logarithmic weight is equivalent to polynomial identity testing. Written proof.
<!-- proof-logarithmicweightzetacircuitidentity:end -->


<!-- period-fields-on-lines:start -->
[Full elliptic period fields on lines](PeriodFieldsOnLines/README.md) computes the exact complex closure of algebraic line configurations with bounded transcendence degree of the joint full elliptic period matrices. The proof uses rational Möbius transformations to impose simultaneous isogenies. Conditional on the period and effective modular Zilber–Pink assertions, with an example requiring only the former. Informal proof.
<!-- period-fields-on-lines:end -->


<!-- proof-exactvisitfrequenciesforpadiclineardynamics:start -->
- [Exact visit frequencies for p-adic linear dynamics](ExactVisitFrequenciesForPadicLinearDynamics/README.md) — At unit rank at most one, compute all simultaneous frequency vectors and optimize polynomial objectives. Every starting point has logarithmic discrepancy. Written proof.
<!-- proof-exactvisitfrequenciesforpadiclineardynamics:end -->


<!-- special-linear-tensor-transport-localranks:start -->
- [Unbounded slice rank from locally bounded matrix ranks](SpecialLinearTensorTransport/LocalRanks.md) — Intrinsic families of low rank label subspaces give a reduction even at linear analytic rank. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-localranks:end -->


<!-- special-linear-tensor-transport-general:start -->
- [Tensor determinants near the space of alternating matrices](SpecialLinearTensorTransport/General.md) — Recover the identification of two modes and compute joint determinant sets for logarithmic distance to alternating matrices. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-general:end -->


<!-- proof-padicfrequencieswithjordanblocks:start -->
- [Exact p-adic visit frequencies with Jordan blocks and arbitrary unit rank](PadicFrequenciesWithJordanBlocks/README.md) — Logarithmic discrepancy and rational frequencies hold unconditionally for split matrices at odd primes. Under p-adic Schanuel the full frequency set is computable and an optimum may require a transcendental witness. Written proof.
<!-- proof-padicfrequencieswithjordanblocks:end -->


<!-- proof-commutingthreebythreehyperplanereachability:start -->
- [Commuting three by three hyperplane reachability](CommutingThreeByThreeHyperplaneReachability/README.md) — Under a binary form height inequality, the problem is NP-complete with doubly exponential shortest words. Two fixed matrices already force this length unconditionally. Written proof.
<!-- proof-commutingthreebythreehyperplanereachability:end -->


<!-- proof-optimalassociatordenominators:start -->
- [Optimal denominators of rational associators](OptimalAssociatorDenominators/README.md) — An even associator attains the compulsory denominators simultaneously. Numerical Hoffman and confluence inputs give a conditional integral retraction for multiple zeta values. Written proof.
<!-- proof-optimalassociatordenominators:end -->


<!-- proof-monadictheoryofpadiclinearorbitwords:start -->
- [Monadic theory of p-adic linear orbit words](MonadicTheoryOfPadicLinearOrbitWords/README.md) — Assuming effective Vojta and p-adic Schanuel, decide monadic second-order properties of simultaneous recurrence observations including finite prefixes and test ultimate periodicity. Written proof.
<!-- proof-monadictheoryofpadiclinearorbitwords:end -->


<!-- special-linear-tensor-transport-smallslice:start -->
- [Tensor comparisons from overlapping restrictions of small slice rank](SpecialLinearTensorTransport/SmallSlice.md) — Spanning families with overlaps and arbitrary index permutations suffice under a local logarithmic slice bound. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-smallslice:end -->


<!-- proof-liftingboundedassociatortruncations:start -->
- [Lifting bounded rational associator truncations](LiftingBoundedAssociatorTruncations/README.md) — Homogeneous corrections preserve the sharper factorial denominator bound, giving rational and local extensions with weak approximation. Written proof.
<!-- proof-liftingboundedassociatortruncations:end -->


<!-- tensorfieldactions-results:start -->
- [Polynomial mean tensor search with a supplied field action](TensorFieldActions/README.md). Research drafts on simultaneous Frobenius constraints and exact polynomial-space listing.
<!-- tensorfieldactions-results:end -->


<!-- special-linear-tensor-transport-oneround:start -->
- [One round sees every minimal slice decomposition](SpecialLinearTensorTransport/OneRound.md) — One list per mode suffices for determinants at logarithmic slice rank. A separate algorithm enumerates minimum tuples in every fixed order. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-oneround:end -->


<!-- proof-commonalgebraicsourcesatseveralprimes:start -->
- [One algebraic starting point for simultaneous recurrence at several primes](CommonAlgebraicSourcesAtSeveralPrimes/README.md) — Under p-adic Schanuel, decide simultaneous infinite visits with a common algebraic source of unspecified degree and construct arithmetic progressions of hits. Written proof.
<!-- proof-commonalgebraicsourcesatseveralprimes:end -->


<!-- proof-automaticityofpadiclinearorbitwords:start -->
- [Automaticity of p-adic orbit words](AutomaticityOfPadicLinearOrbitWords/README.md) — Classify admissible integer bases by essential boundary points, with unconditional algorithms in the one-unit diagonalizable case and conditional algorithms for general recurrences at odd primes. Written proof.
<!-- proof-automaticityofpadiclinearorbitwords:end -->


<!-- proof-integralmultiplezetaalgebra:start -->
- [An integral basis for all multiple zeta values](IntegralMultipleZetaAlgebra/README.md) — Assuming numerical Hoffman independence and confluence reduction, construct a simultaneous integral basis, separate the Tate factor and present the reduction at every prime. Written proof.
<!-- proof-integralmultiplezetaalgebra:end -->


<!-- proof-sparselaurentequationsinmovingunitgroups:start -->
- [Boolean systems of sparse Laurent equations in moving unit groups](SparseLaurentEquationsInMovingUnitGroups/README.md) — Under truncated Vojta, bounded degree and sparsity give NP membership with compressed exponents. Bounded variables and primes give unambiguous verification of a full solution description. Written proof.
<!-- proof-sparselaurentequationsinmovingunitgroups:end -->


<!-- lens-joint-primes:start -->
[Joint prime observations](LensJointPrimes/README.md) shows that two inequivalent multiquadratic root sets first become indistinguishable by all joint tests at up to $k$ primes at degree $\prod_{i=0}^k(1+2^i)$ when the field rank exceeds $k$. The written proof realizes the threshold by marked line pencils and Manin extension classes for $k\ge1$, reduces triple-test selection to binary Sidon sets, and gives an explicit prime cutoff conditional on Dedekind ERH.
<!-- lens-joint-primes:end -->


<!-- special-linear-tensor-transport-singleinstance:start -->
- [One ordinary TI instance at small slice rank](SpecialLinearTensorTransport/SingleInstance.md) — A deterministic many-one reduction for square root logarithmic slice or analytic rank and a sufficient test at larger ranks. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-singleinstance:end -->


<!-- manin-logarithmic-quadratic-rank:start -->
- [The rank threshold for one quadratic equation in prime logarithms](ManinLogarithmicQuadraticRank/README.md) — Over ordinary integer vectors rank at most two is decidable, including nonsplit forms. One fixed rank-three form realizes halting at every prime with smooth local solutions of constant counts. Informal proof conditional on the December OpenAI theorem on p-adic logarithms.
<!-- manin-logarithmic-quadratic-rank:end -->


<!-- proof-monadicdecisionforpolynomiallysampledmixedsignals:start -->
- [Monadic decision for polynomially sampled real and p-adic signals](MonadicDecisionForPolynomiallySampledMixedSignals/README.md) — Conditional on the stated height, period and exponential inputs, decide automaton acceptance with independent polynomial clocks for real recurrences, abelian translations and local recurrences. Written proof.
<!-- proof-monadicdecisionforpolynomiallysampledmixedsignals:end -->


<!-- proof-polynomialhierarchyforunitsentences:start -->
- [The polynomial hierarchy in bounded-variable sentences about units](PolynomialHierarchyForUnitSentences/README.md) — With bounded degree, sparsity, variables and primes, conditional upper bounds match unconditional hardness one level below the number of alternating quantifier blocks. Written proof.
<!-- proof-polynomialhierarchyforunitsentences:end -->


<!-- tensorgradientranks-results:start -->
- [Random tensor gradients and mixed discriminant evaluation](TensorGradientRanks/README.md). Research drafts on full gradient ranks, determinant probes and memory lower bounds for slice streams.
<!-- tensorgradientranks-results:end -->


<!-- prescribed-isogenies-on-lines:start -->
[Prescribing isogenies on families of lines](PrescribedIsogeniesOnLines/README.md) gives an independent-coordinate matching test. Passing it yields solutions in every analytic open for every sufficiently large tuple of cyclic degrees on a representative forest. Effective modular Zilber–Pink supplies the converse and exact closure for unrestricted degrees. The local matrix count and the lower bound for pairs $(t,t+1/2)$ are unconditional. Informal proofs.
<!-- prescribed-isogenies-on-lines:end -->


<!-- rank-two-integer-paths:start -->
- [Rank two and infinite paths](RankTwoIntegerPaths/README.md) gives a sharp rank threshold for one affine bilinear edge equation. Rank two realizes every effectively closed Baire space subset, while all finite local path counts have the same explicit form. Written proof conditional on real and p-adic logarithmic independence, with unconditional formal-variable results.
<!-- rank-two-integer-paths:end -->


<!-- special-linear-tensor-transport-threeslots:start -->
- [A single relation of degree q plus two at high analytic rank](SpecialLinearTensorTransport/ThreeSlots.md) — The unrestricted special linear problem reduces to multiplication modulo a restricted high rank relation via character tests. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-threeslots:end -->


<!-- proof-mixedorbitfactorcomplexity:start -->
- [Factor complexity of polynomially sampled real and p-adic signals](MixedOrbitFactorComplexity/README.md) — An unconditional polynomial bound charges one linear factor per prime and is sharp with linear clocks. Additional height, period and exponential hypotheses yield computable uniform factor frequencies. Written proof.
<!-- proof-mixedorbitfactorcomplexity:end -->


<!-- proof-multiplezetapicardgroup:start -->
- [The Picard group of the integral multiple zeta algebra](MultipleZetaPicardGroup/README.md) — Assuming the Hoffman and confluence inputs, each finite cyclic prime-power group occurs countably often in the Picard group and the reduced projective K-theory ideal has square zero. Written proof.
<!-- proof-multiplezetapicardgroup:end -->


<!-- proof-quadraticthresholdforpowerfulzerosums:start -->
- [A quadratic threshold for powerful zero sums](QuadraticThresholdForPowerfulZeroSums/README.md) — An orbifold cotangent calculation gives an unconditional geometric bound. Effective Vojta then lists powerful primitive zero sums under a reciprocal exponent threshold of one over n minus two. Written proof.
<!-- proof-quadraticthresholdforpowerfulzerosums:end -->


<!-- proof-simpleprimedivisorsandeffectivehadamardquotients:start -->
- [Simple prime divisors and effective Hadamard quotients](SimplePrimeDivisorsAndEffectiveHadamardQuotients/README.md) — Under effective truncated Vojta, compute an ultimately periodic integrality set for a recurrence quotient with simple denominator, including ties among dominant roots. Written proof.
<!-- proof-simpleprimedivisorsandeffectivehadamardquotients:end -->


<!-- special-linear-tensor-transport-algebra:start -->
- [One extra matrix next to a split simple algebra](SpecialLinearTensorTransport/Algebra.md) — One square-zero addition retains the full special linear problem by character tests even at maximal slice rank. Small deletions admit a reduction to ordinary TI. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-algebra:end -->


<!-- proof-stableprojectivesoverintegralmultiplezetavalues:start -->
- [Stable projectives over the integral multiple zeta algebra](StableProjectivesOverIntegralMultipleZetaValues/README.md) — Under the numerical Hoffman and confluence assumptions, rank and determinant classify stable projectives, giving the entire K-zero ring through its square-zero Picard ideal. Written proof.
<!-- proof-stableprojectivesoverintegralmultiplezetavalues:end -->


<!-- proof-simultaneousperfectpowersinrecurrenceswithcompetingroots:start -->
- [Simultaneous perfect powers in integer recurrences](SimultaneousPerfectPowersInRecurrencesWithCompetingRoots/README.md) — Under effective Vojta, classify all simultaneous powers for prescribed exponents, with effective variable-exponent results when several exponential terms persist. Written proof.
<!-- proof-simultaneousperfectpowersinrecurrenceswithcompetingroots:end -->


<!-- proof-definingthetateparameter:start -->
- [Recovering the Tate parameter in the integral multiple zeta algebra](DefiningTheTateParameter/README.md) — Under the numerical Hoffman and confluence inputs, define the pair of signs of zeta at two without parameters and determine the algebraic and definable closures of the empty set. Written proof.
<!-- proof-definingthetateparameter:end -->


<!-- special-linear-tensor-transport-residue:start -->
- [Residual isometries for the pinned comparison](SpecialLinearTensorTransport/Residue.md) — Constructing isometries, counting and controlling all additive and norm determinant images on the semisimple quotient. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-residue:end -->


<!-- special-linear-tensor-transport-constructive:start -->
- [Constructive comparison on a vanishing triple in odd characteristic](SpecialLinearTensorTransport/Constructive.md) — Deterministic oracle-free search and exact counts for prescribed quotient maps and for small slice rank in odd characteristic. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-constructive:end -->


<!-- proof-algebraicdegreesondiagonalhypersurfaces:start -->
- [Degrees of algebraic points on diagonal hypersurfaces](AlgebraicDegreesOnDiagonalHypersurfaces/README.md) — Conditional height inequalities bound admissible exponents at fixed degree and give asymptotically linear minimum degree on a diagonal family up to subpower factors. Written proof.
<!-- proof-algebraicdegreesondiagonalhypersurfaces:end -->


<!-- proof-successiveclosuresofintegralzetaalgebra:start -->
- [Successive complete integral closures of the integral multiple zeta algebra](SuccessiveClosuresOfIntegralZetaAlgebra/README.md) — Under the Hoffman and confluence assumptions, compute both complete integral closure steps, their conductors and the second quotient ring. Written proof.
<!-- proof-successiveclosuresofintegralzetaalgebra:end -->


<!-- proof-iteratedbassnilgroupsofintegralmultiplezetavalues:start -->
- [Iterated degree-zero Bass Nil groups of the integral multiple zeta algebra](IteratedBassNilGroupsOfIntegralMultipleZetaValues/README.md) — Under the Hoffman and confluence assumptions, compute each iterated kernel and classify stable projectives over finite polynomial extensions by rank and determinant. Written proof.
<!-- proof-iteratedbassnilgroupsofintegralmultiplezetavalues:end -->


<!-- proof-commonpowerexponentswithpresburgerandpadicobservations:start -->
- [Common power exponents for exponential sums](CommonPowerExponentsWithPresburgerAndPadicObservations/README.md) — Under effective Vojta, the possible common exponents form an effectively ultimately periodic set. Optional p-adic observations use full p-adic Schanuel. Written proof.
<!-- proof-commonpowerexponentswithpresburgerandpadicobservations:end -->


<!-- special-linear-tensor-transport-next:start -->
- [Quadratic factors of slice determinants and simultaneous tensor determinants](SpecialLinearTensorTransport/Next.md) — A deterministic reduction for division tensors in odd characteristic with an absolute linear or quadratic factor in a mode determinant. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-next:end -->


<!-- proof-truearithmeticinzetareductions:start -->
- [True arithmetic in every finite-characteristic reduction of the multiple zeta algebra](TrueArithmeticInZetaReductions/README.md) — Assuming the integral basis inputs, each nontrivial reduction interprets arithmetic without parameters, while its fixed-modulus positive existential theory is NP-complete. Written proof.
<!-- proof-truearithmeticinzetareductions:end -->


<!-- tripod-prime-line-tensor-reconstruction:start -->
[Tripod Prime Line Tensor Reconstruction](TripodPrimeLineTensorReconstruction/README.md) gives an informal written proof of the sharp synchronized-prime threshold for marked line families, conditional on Dedekind ERH for the explicit prime supply and on compatible period presentations for the period leg; it is not Lean-verified.
<!-- tripod-prime-line-tensor-reconstruction:end -->


<!-- manin-linear-mark-pencils:start -->
- [Effective classification of full rank marked sphere retractions](ManinLinearMarkPencils/README.md) — Conditional only on OpenAI's December 12 effective abc Theorem A; an informal proof gives an explicit finite integral classification and exact relative retraction count for full rank affine marking pencils, with a sharp rank deficient obstruction.
<!-- manin-linear-mark-pencils:end -->


<!-- proof-zariskiclosurewithmovingisogenypredicates:start -->
- [Polynomial-time Zariski closure with moving isogeny predicates](ZariskiClosureWithMovingIsogenyPredicates/README.md) — Assuming effective Zilber–Pink, compute the closure for arbitrary Boolean tests under fixed variable, degree and anchor degree bounds. Written proof.
<!-- proof-zariskiclosurewithmovingisogenypredicates:end -->


<!-- effective-requivalence-marked-line-schemes:start -->
[Effective R Equivalence on Marked Universal Line Schemes](EffectiveREquivalenceMarkedLineSchemes/README.md) proves that removing a positive degree marked divisor from a projective line parameter space makes every R equivalence class a singleton; conditional on OpenAI's Vojta Theorem A from the December release, its S integral K rational marked lines are finite and effectively listable, with the stated abc Theorem B sharpening the height bound. Informal proof with the conditional inputs explicit.
<!-- effective-requivalence-marked-line-schemes:end -->


<!-- solvable-joint-frobenius-marks:start -->
[Solvable Joint Frobenius Marks](SolvableJointFrobeniusMarks/README.md) gives an informal written proof that labelled nonabelian joint Frobenius tests reconstruct finite G-sets at the subgroup-generator threshold, and that the sharp worst-case common degree over finite solvable groups is the binary product \(\prod_{i=0}^{k}(1+2^i)\); effective prime availability is conditional on the cited Dedekind ERH and its Chebotarev corollary.
<!-- solvable-joint-frobenius-marks:end -->


<!-- special-linear-tensor-transport-orthogonal:start -->
- [Quadratic factors and a second additive test in characteristic two](SpecialLinearTensorTransport/Orthogonal.md) — A short list controls additive images and base determinant norms even after imposing coupled additive conditions on a product of classical groups. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-orthogonal:end -->


<!-- proof-negativektheoryofintegralmultiplezetavalues:start -->
- [Negative K-theory of the integral multiple zeta algebra](NegativeKTheoryOfIntegralMultipleZetaValues/README.md) — Under the Hoffman and confluence inputs, negative K-groups vanish for all finite polynomial and Laurent polynomial extensions. Written proof.
<!-- proof-negativektheoryofintegralmultiplezetavalues:end -->


<!-- proof-secondorderarithmeticinhurwitzseries:start -->
- [Second-order arithmetic in Hurwitz series and completed zeta algebras](SecondOrderArithmeticInHurwitzSeries/README.md) — Integral Hurwitz series and their analytic germs interpret full second-order arithmetic without parameters. The same holds conditionally for the completed multiple zeta algebra. Written proof.
<!-- proof-secondorderarithmeticinhurwitzseries:end -->


<!-- proof-effectivemordelllangforrationalliftsthroughfinitemaps:start -->
- [Effective Mordell–Lang for rational lifts through finite maps](EffectiveMordellLangForRationalLiftsThroughFiniteMaps/README.md) — Under effective truncated Vojta, compute the lattice cosets where a specified semiabelian orbit admits a rational lift through a finite map. Written proof.
<!-- proof-effectivemordelllangforrationalliftsthroughfinitemaps:end -->


<!-- special-linear-tensor-transport-even:start -->
- [Constructive comparison on a vanishing triple in characteristic two](SpecialLinearTensorTransport/Even.md) — Deterministic oracle-free search and counting with fixed quotient maps using symmetrizations of radical powers, quadratic refinements and two additive tests. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-even:end -->


<!-- proof-firstordertestswithmovingisogenyorbits:start -->
- [First-order tests with moving isogeny orbits and CM](FirstOrderTestsWithMovingIsogenyOrbits/README.md) — Effective Zilber–Pink gives a polynomial-time decision procedure at bounded quantifier rank and degree for complex-field sentences with isogeny predicates and singular moduli. Written proof.
<!-- proof-firstordertestswithmovingisogenyorbits:end -->


<!-- tensortracehulls-results:start -->
- [Trace radicals and exact search on marked tensors](TensorTraceHulls/README.md). Research drafts on square-root search for selected marks, joint trace tails and inverse contractions.
<!-- tensortracehulls-results:end -->


<!-- special-linear-tensor-transport-evenresidue:start -->
- [Lifting pinned comparisons by successive defect maps](SpecialLinearTensorTransport/EvenResidue.md) — An independent characteristic two argument identifies the exact residual group at each radical layer and removes a possible extra restriction. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-evenresidue:end -->


<!-- proof-elevenunknownsoverlocalizedmultiplezetaalgebras:start -->
- [Eleven unknowns over finite localizations of the integral multiple zeta algebra](ElevenUnknownsOverLocalizedMultipleZetaAlgebras/README.md) — Under the Hoffman, confluence and five-integer inputs, one named odd zeta value gives uniform Diophantine representations even after arbitrary finite localization. Written proof.
<!-- proof-elevenunknownsoverlocalizedmultiplezetaalgebras:end -->


<!-- tensortraceextensions-results:start -->
- [Tensor search, Fourier estimates and partial contractions](TensorTraceExtensions/README.md). Research drafts on trace separation, growing field multiplicities and the determinant gradient.
<!-- tensortraceextensions-results:end -->


<!-- special-linear-tensor-transport-quadratic:start -->
- [Quadratic form tuple isometry in characteristic two](SpecialLinearTensorTransport/Quadratic.md) — A deterministic polynomial-time algorithm for ordered tuples with witnesses and exact counts, including over varying binary extensions. Informal proof over finite fields of characteristic two. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-quadratic:end -->


<!-- proof-computinggaloisgroupsalongarbitraryrecurrencesequences:start -->
- [Computing Galois groups along arbitrary recurrence sequences](ComputingGaloisGroupsAlongArbitraryRecurrenceSequences/README.md) — Conditional on effective truncated Vojta, decide occurrence and infinitude and compute exact densities for simultaneous permutation group tests, including repeated roots. Written proof.
<!-- proof-computinggaloisgroupsalongarbitraryrecurrencesequences:end -->


<!-- adelic-period-budget-certificate:start -->
[Adelic Period Budget for Marked Line Retractions](AdelicPeriodBudgetCertificate/README.md) gives an informal written certificate theorem combining full-rank Manin marked retractions, Ganz universal line parameters, and Lens labelled joint Frobenius marks; effective enumeration is conditional on the stated effective abc and truncated Vojta inputs, effective prime supply on Dedekind ERH, and compatible period presentations, while the period-orbit, adelic comparison, and three-leg tensor bounds use the cited December 12 theorem inputs, with no formal verification claimed.
<!-- adelic-period-budget-certificate:end -->


<!-- special-linear-tensor-transport-hiddensupport:start -->
- [Detecting hidden matrix supports inside larger tensor slices](SpecialLinearTensorTransport/HiddenSupport.md) — Formal minors and idealizers expose coordinate subspaces even with some dense perturbations of quadratic dimension. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-hiddensupport:end -->


<!-- special-linear-tensor-transport-liftquadratic:start -->
- [Lifting a quadratic refinement in characteristic two](SpecialLinearTensorTransport/LiftQuadratic.lean) — An isometry preserving the refinement modulo the first ideal lifts through a nilpotent filtration with unchanged residue. Lean verification covers the lifting lemma. The unrestricted tensor reduction remains open.
<!-- special-linear-tensor-transport-liftquadratic:end -->


<!-- proof-orthogonalityofisogenyclassesandboundeddegreepredicates:start -->
- [Isogeny classes and arbitrary bounded-degree predicates](OrthogonalityOfIsogenyClassesAndBoundedDegreePredicates/README.md) — Effective mixed Zilber–Pink gives rectangle decompositions and a truth-table reduction to the separate theories. Conditional written proof.
<!-- proof-orthogonalityofisogenyclassesandboundeddegreepredicates:end -->


<!-- proof-entirehurwitzevaluationideal:start -->
- [The Diophantine evaluation ideal of entire Hurwitz functions](EntireHurwitzEvaluationIdeal/README.md) — A parameter-free existential definition at zero and a fixed three-block formula complete for the analytic hierarchy at its first existential level. Unconditional written proof.
<!-- proof-entirehurwitzevaluationideal:end -->


<!-- special-linear-tensor-transport-readme:start -->
- [Guide to tensor isomorphism with prescribed determinants](SpecialLinearTensorTransport/README.md) — A guide to the proofs, their hypotheses and the remaining unrestricted question. Includes verification scope and dependencies. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-readme:end -->


<!-- special-linear-tensor-transport-norms:start -->
- [Prescribed determinants over varying finite fields](SpecialLinearTensorTransport/Norms.md) — The constructive algorithms for pinned quotients and ordered quadratic forms handle determinant constraints in time polynomial in input length and characteristic. Informal proof over varying finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-norms:end -->


<!-- proof-oneoperatoronentirehurwitzfunctions:start -->
- [One operator on entire Hurwitz functions](OneOperatorOnEntireHurwitzFunctions/README.md) — Adding differentiation followed by dilation by three makes solvability of a fixed equation with an integer input complete for the first existential level of the analytic hierarchy. Unconditional written proof.
<!-- proof-oneoperatoronentirehurwitzfunctions:end -->


<!-- proof-totallyrealnumbersandalgebraicisogenyorbits:start -->
- [Totally real numbers and algebraic isogeny orbits](TotallyRealNumbersAndAlgebraicIsogenyOrbits/README.md) — An unconditional degree bound over the totally real field gives decidability for the joint theory under effective mixed Zilber–Pink. Written proof.
<!-- proof-totallyrealnumbersandalgebraicisogenyorbits:end -->


<!-- proof-fixedbaseexponentialsystemswithonecoefficientvariable:start -->
- [Fixed-base exponential systems with one coefficient variable](FixedBaseExponentialSystemsWithOneCoefficientVariable/README.md) — Conditional on effective truncated Vojta, parametrize all solutions in the monic algebraic-unit case and reduce general existence to integrality of exponential quotients. Written proof.
<!-- proof-fixedbaseexponentialsystemswithonecoefficientvariable:end -->


<!-- exact-isogeny-patterns-on-lines:start -->
Exact isogeny patterns on families of lines are computed by a labelled forest matching condition: after compressing the smallest special closure, every edge set must project to dimension at least its cardinality. Passing patterns are dense in every analytic open with independently prescribed sufficiently large cyclic degrees, and fresh non-CM anchors plus the December 12 effective Zilber–Pink listing remove accidental CM drops and mergers; the theorem is unconditional up to the explicitly stated informal proof, while exact closure and decision are conditional on OpenAI Theorems 1.1 and 1.2, with unspecified CM fields treated as a countable union unless finitely many fields are supplied. [Exact Isogeny Patterns on Families of Lines](ExactIsogenyPatternsOnLines/README.md)
<!-- exact-isogeny-patterns-on-lines:end -->


<!-- fixed-group-mark-kernels-and-manin-extensions:start -->
[Fixed Group Mark Kernels and Manin Extensions](FixedGroupMarkKernelsAndManinExtensions/README.md) gives an informal, unconditional fixed finite group theorem: the exact least equal degree is an integral mark-kernel minimum, with a Möbius and maximal-normal-quotient lower bound and an explicit Whitehead-product extension realization; effective labelled-prime supply is conditional on the cited Dedekind ERH input, and no Lean verification is claimed.
<!-- fixed-group-mark-kernels-and-manin-extensions:end -->


<!-- higher-power-marked-sphere-extensions:start -->
[Higher Power Marks for Sphere Extensions](HigherPowerMarkedSphereExtensions/README.md) gives an informal, \(abc\)-conditional effective classification for full-rank affine sphere-extension markings by \(q\)-full integers for every fixed \(q\ge3\), with exact relative homotopy multiplicity \(L^r\); under the same conditional input, decision is NP-complete and degree-vector counting is #P-complete, already for one linear top-cell equation and the fixed shift \(2^q-1\), while the topological reduction and hardness are unconditional.
<!-- higher-power-marked-sphere-extensions:end -->


<!-- proof-simultaneousradicaldegreesovermaximalabelianextensions:start -->
- [Simultaneous radical degrees over maximal abelian extensions](SimultaneousRadicalDegreesOverMaximalAbelianExtensions/README.md) — A single effective threshold and an affine integer matrix determine power relations and Kummer degrees at all exponents for rational functions on a torus orbit. Written proof conditional on effective truncated Vojta.
<!-- proof-simultaneousradicaldegreesovermaximalabelianextensions:end -->


<!-- proof-twointegerindiceswithchangingcoefficientforms:start -->
- [Two integer indices with changing coefficient forms](TwoIntegerIndicesWithChangingCoefficientForms/README.md) — Decide Boolean combinations of Presburger conditions, polynomial equations and exponential equalities with one affine coefficient variable per equality. Written proof conditional on effective truncated Vojta.
<!-- proof-twointegerindiceswithchangingcoefficientforms:end -->


<!-- proof-totallypadicfieldsandalgebraicisogenyorbits:start -->
- [Totally p-adic fields and algebraic isogeny orbits](TotallyPadicFieldsAndAlgebraicIsogenyOrbits/README.md) — Effective relative degree cutoffs for CM and locally embeddable anchors, with joint decidability under effective mixed Zilber–Pink. Written proof.
<!-- proof-totallypadicfieldsandalgebraicisogenyorbits:end -->


<!-- special-linear-tensor-transport-diagrams:start -->
- [Search and exact counts with overlapping restrictions](SpecialLinearTensorTransport/Diagrams.md) — A joint calculation retains linear arrows and all auxiliary subspace matches, giving exact witness and counting reductions at small local slice rank. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-diagrams:end -->


<!-- proof-weightedcodesforcyclotomicradicaldegreeloss:start -->
- [Weighted codes for cyclotomic radical degree loss](WeightedCodesForCyclotomicRadicalDegreeLoss/README.md) — Generalized Hamming weights give every exponential threshold for a drop in simultaneous radical degree as the exponent varies. Written proof conditional on effective truncated Vojta.
<!-- proof-weightedcodesforcyclotomicradicaldegreeloss:end -->


<!-- proof-differentialequationsonentirehurwitzfunctions:start -->
- [Differential equations on entire Hurwitz functions](DifferentialEquationsOnEntireHurwitzFunctions/README.md) — Ordinary differentiation alone gives a fixed equation with analytically complete solvability, using integral interpolation and exact comparison of consecutive samples. Unconditional written proof.
<!-- proof-differentialequationsonentirehurwitzfunctions:end -->


<!-- special-linear-tensor-transport-frattini:start -->
- [Counting comparisons of quadratic spaces and three tensors](SpecialLinearTensorTransport/Frattini.md) — Polar vanishing triples and disjoint probe arrays give exact counts and witnesses for quadratic spaces, Frattini groups and three tensors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-frattini:end -->


<!-- proof-twovariableexponentialequationswithbivariatecoefficients:start -->
- [Two-variable exponential equations with bivariate coefficients](TwoVariableExponentialEquationsWithBivariateCoefficients/README.md) — A computable condition on leading forms gives existence and infinitude tests, with Presburger cuts for totally real bases. Conditional written proof using effective truncated Vojta.
<!-- proof-twovariableexponentialequationswithbivariatecoefficients:end -->


<!-- proof-complexityofcyclotomicdegreeloss:start -->
- [Complexity of cyclotomic degree loss](ComplexityOfCyclotomicDegreeLoss/README.md) — Under rational abc, deciding whether a prescribed drop occurs below a moving exponent bound is NP-complete even for products of odd translates of powers of two. Written proof.
<!-- proof-complexityofcyclotomicdegreeloss:end -->


<!-- special-linear-tensor-transport-positions:start -->
- [Separate rank bounds for every three argument positions](SpecialLinearTensorTransport/Positions.md) — Separate local bounds per form and triple give counts and determinant witnesses for named systems, with arbitrary linear arrows. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-positions:end -->


<!-- proof-galoiscriterionforellipticisogenyclasses:start -->
- [A Galois criterion for elliptic isogeny classes](GaloisCriterionForEllipticIsogenyClasses/README.md) — An unconditional torsion field dichotomy characterizes finite intersection, and under effective mixed Zilber–Pink also characterizes definable rectangle decompositions. Written proof.
<!-- proof-galoiscriterionforellipticisogenyclasses:end -->


<!-- proof-sineequationsfromentiretocontinuous:start -->
- [Sine equations from entire to continuous functions](SineEquationsFromEntireToContinuous/README.md) — One fixed equation with the coordinate and sine encodes infinite branches simultaneously across four familiar rings of functions of one real variable. Unconditional written proof.
<!-- proof-sineequationsfromentiretocontinuous:end -->


<!-- special-linear-tensor-transport-evendivision:start -->
- [Quadratic slice determinants of division tensors in characteristic two](SpecialLinearTensorTransport/EvenDivision.md) — Pfaffian squarefreeness and transported lines handle the exceptional size-two adjoint factors for a quadratic absolute determinant factor. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-evendivision:end -->


<!-- fiber-amplified-tripod-certificate:start -->
[Fiber Amplified Tripod Certificate for Marked Lines](FiberAmplifiedTripodCertificate/README.md) gives an informal written proof that a class-faithful certificate combining finite Manin sphere-extension fibres, Ganz line parameters, and synchronized Lens labels has tripod cost at least \(\frac32\log_2(L^r|\mathcal M||R|)-o(1)\) per copy, with the adelic local-slack budget stated explicitly; the fibre count is unconditional for the displayed even-sphere construction, while effective enumeration, Frobenius supply, period noncollapse, tensor geometry, and adelic comparison use the cited conditional December inputs.
<!-- fiber-amplified-tripod-certificate:end -->


<!-- proof-primelawsateveryunramifieddegreeandprecision:start -->
- [Prime densities along recurrences at every unramified degree and precision](PrimeLawsAtEveryUnramifiedDegreeAndPrecision/README.md) — Joint laws for infinite tables of ring tests, with time decisions under effective Vojta and reconstruction from small primes under Dedekind ERH. Written proof.
<!-- proof-primelawsateveryunramifieddegreeandprecision:end -->


<!-- polynomial-sphere-extension-families:start -->
[Effective Polynomial Sphere Extension Families](PolynomialSphereExtensionFamilies/README.md) gives an informal effective classification for polynomial one-parameter families of marked sphere extensions: under the December 12 effective abc input, all marked degree vectors lie in one parameter-independent finite box, only a computable finite set of parameters is exceptional, and the exact relative retraction-count generating series is rational with fibre multiplicity \(L^r\).
<!-- polynomial-sphere-extension-families:end -->


<!-- synchronized-fixed-pattern-tensors:start -->
[Synchronized Fixed Pattern Tensors for Nonabelian Lens Data](SynchronizedFixedPatternTensors/README.md) gives an informal written proof of the exact diagonal matrix coefficient tensor for synchronized nonabelian joint marks and the necessary-and-sufficient label-subset criterion for universal finite G-set reconstruction; the algebraic statement is unconditional for supplied labels, effective labelled-prime realization is conditional on Dedekind ERH, Manin finiteness retains the stated effective abc condition, and period and adelic assertions use the cited December 12 inputs.
<!-- synchronized-fixed-pattern-tensors:end -->


<!-- special-linear-tensor-transport-freelabels:start -->
- [Free label maps across hidden alternating blocks](SpecialLinearTensorTransport/FreeLabels.md) — Simultaneous projections of hidden alternating blocks constrain unknown labels in matrix and quadratic form spaces in characteristic two. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-freelabels:end -->


<!-- proof-oraclejumpsinthemultiplezetafield:start -->
- [Oracle jumps in the multiple zeta field](OracleJumpsInTheMultipleZetaField/README.md) — A single parameter-free quartic defines the integers in every unital subring, and a fixed quartic realizes arbitrary oracle jumps across prime localizations. Conditional written proof.
<!-- proof-oraclejumpsinthemultiplezetafield:end -->


<!-- proof-totallypadicisogenydegreesforeveryalgebraicanchor:start -->
- [Totally p-adic isogeny degrees for every algebraic anchor](TotallyPadicIsogenyDegreesForEveryAlgebraicAnchor/README.md) — Removes the local embedding condition in the relative degree bound and gives joint decidability for all algebraic anchors under effective mixed Zilber–Pink. Written proof.
<!-- proof-totallypadicisogenydegreesforeveryalgebraicanchor:end -->


<!-- bounded-discriminant-decorated-line-schemes:start -->
[Bounded Discriminant Decorations on Log General Type Line Schemes](BoundedDiscriminantDecoratedLineSchemes/README.md) proves, informally and conditionally on OpenAI's effective truncated Vojta inequality, effective finiteness for bounded-degree, bounded-discriminant integral points on arbitrary log-general-type curve parameters and transfers them to Ganz line schemes; exact parameter-space (R)-equivalence is unconditional, while Manin decorations additionally use effective (abc) and synchronized Galois decorations additionally use the stated Dedekind-ERH prime-supply theorem.
<!-- bounded-discriminant-decorated-line-schemes:end -->


<!-- tensorgeometriccomparison-results:start -->
- [Geometric tensor comparison and short invariant flags](TensorGeometricComparison/README.md). Research drafts on comparison over arbitrary extensions, moving matrices and rank-sensitive Fourier estimates.
<!-- tensorgeometriccomparison-results:end -->


<!-- proof-additionwithallsimplerecurrencemaps:start -->
- [Addition with all simple recurrence maps](AdditionWithAllSimpleRecurrenceMaps/README.md) — Conditional on effective truncated Vojta, reduce the two-sorted theory to its index theory. A repeated root suffices for an unconditional undecidability example. Written proof.
<!-- proof-additionwithallsimplerecurrencemaps:end -->


<!-- proof-posslpwithcurveperiods:start -->
- [PosSLP with logarithms and elliptic periods](PosSLPWithCurvePeriods/README.md) — For fixed constants and bounded output degree, reduce positivity to integer PosSLP under the curve-period subspace hypothesis. Conditional written proof with ineffective constants.
<!-- proof-posslpwithcurveperiods:end -->


<!-- proof-oraclejumpswithoutnewunitsinzetaalgebras:start -->
- [Oracle jumps without new units in zeta algebras](OracleJumpsWithoutNewUnitsInZetaAlgebras/README.md) — One fixed integer quartic represents arbitrary oracle jumps in rings with the same rationalization and fraction field, and with only the two trivial units. Conditional written proof.
<!-- proof-oraclejumpswithoutnewunitsinzetaalgebras:end -->


<!-- special-linear-tensor-transport-grouproute:start -->
- [Quotient tensor transport controlled by the largest composition factor](SpecialLinearTensorTransport/GroupRoute.md) — A reduction to the Qiao and Zhang quotient tensor theorem gives deterministic comparison at logarithmic flag width, with independent enumeration at smaller widths. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-grouproute:end -->


<!-- proof-oneunaryorbitpredicatewithjordanblocksofsizetwo:start -->
- [A single unary orbit predicate with Jordan blocks of size two](OneUnaryOrbitPredicateWithJordanBlocksOfSizeTwo/README.md) — Two commuting matrices give an unconditional undecidability example, opposite the conditional decision theorem for diagonalizable generators. Written proof.
<!-- proof-oneunaryorbitpredicatewithjordanblocksofsizetwo:end -->


<!-- proof-congruenceequivalentperiodringswithdifferentdiophantinedegrees:start -->
- [Identical congruence quotients and different Diophantine degrees](CongruenceEquivalentPeriodRingsWithDifferentDiophantineDegrees/README.md) — Rings in one period field share all congruence quotients compatibly, all finite quotients and the same units, while one quartic realizes arbitrary oracle jumps. Conditional written proof.
<!-- proof-congruenceequivalentperiodringswithdifferentdiophantinedegrees:end -->


<!-- rank-three-prime-bank-reconstruction:start -->
[Rank Three Prime Bank Reconstruction](RankThreePrimeBankReconstruction/README.md) gives an unconditional informal proof of the exact rank-three synchronized-measurement thresholds for finite V = F_2^r sets, including the binary affine-plane complement formula and the Gaussian triple-measurement count; its Lens prime realization is conditional on effective Chebotarev under Dedekind ERH, its line realization uses Ganz's full-line-scheme theorem, and its period/tensor compatibility statements use the cited December inputs.
<!-- rank-three-prime-bank-reconstruction:end -->


<!-- proof-diophantineweightdilationofzetaseries:start -->
- [Diophantine completeness for weight dilation of multiple zeta series](DiophantineWeightDilationOfZetaSeries/README.md) — One dilation and one named series suffice for analytic completeness on the entire part of the weight completion. Written proof conditional on the basis and reduction theorems.
<!-- proof-diophantineweightdilationofzetaseries:end -->


<!-- proof-locallyisomorphicringswitharbitrarydiophantinejumps:start -->
- [Locally isomorphic rings with arbitrary Diophantine jumps](LocallyIsomorphicRingsWithArbitraryDiophantineJumps/README.md) — All prime localizations match and only the two trivial units remain, yet one quartic realizes arbitrary oracle jumps. Conditional written proof including a rational function field version.
<!-- proof-locallyisomorphicringswitharbitrarydiophantinejumps:end -->


<!-- proof-oneorderfourrecurrencemakesadditionundecidable:start -->
- [The range of n + 2ⁿ + 3ⁿ makes addition undecidable](OneOrderFourRecurrenceMakesAdditionUndecidable/README.md) — One unary predicate existentially recovers both power graphs and the nonnegative integers. Unconditional written proof with a finite verification.
<!-- proof-oneorderfourrecurrencemakesadditionundecidable:end -->


<!-- proof-weightedgoormaghtighequationswithvariablelengths:start -->
- [Weighted Goormaghtigh equations with variable lengths](WeightedGoormaghtighEquationsWithVariableLengths/README.md) — An effective linear bound in the bit size of the weights outside common-power and quadratic families, conditional on effective truncated Vojta. Written proof.
<!-- proof-weightedgoormaghtighequationswithvariablelengths:end -->


<!-- special-linear-tensor-transport-probes:start -->
- [Short lists of slices from the ranks of individual arguments](SpecialLinearTensorTransport/Probes.md) — Explicit enumeration of every comparison via a commutant bound using the rank distribution and a block normalization. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-probes:end -->


<!-- special-linear-tensor-transport-sparse:start -->
- [Tensor comparison from sparse support in unknown bases](SpecialLinearTensorTransport/Sparse.md) — Bounded hidden degree reduces to graph isomorphism. With a witness entry at each nonisolated index, search and counting are polynomial without an oracle. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-sparse:end -->


<!-- separating-decorations-for-lens-reconstruction:start -->
[Separating Decorations for Nonabelian Lens Reconstruction](SeparatingDecorationsForLensReconstruction/README.md) gives an informal written proof that subset-sum-separating representation-valued decorations recover every synchronized fixed-point observation from single-label data, with an exact matrix-coefficient extension, a finite Manin--Ganz application, and conditional tensor, adelic, period, and effective Frobenius interfaces; no Lean verification is claimed.
<!-- separating-decorations-for-lens-reconstruction:end -->


<!-- proof-asparseorderfourrecurrencedefinesmultiplication:start -->
- [A sparse order-four recurrence defines multiplication](ASparseOrderFourRecurrenceDefinesMultiplication/README.md) — For each integer q at least five, the range of n² + qⁿ gives a fixed positive existentially complete problem over additive integers. Unconditional written proof with finite verification.
<!-- proof-asparseorderfourrecurrencedefinesmultiplication:end -->


<!-- proof-nestedexponentialcircuittesting:start -->
- [One-sided identity testing for nested exponential constants](NestedExponentialCircuitTesting/README.md) — Under Schanuel, a lattice procedure gives coRP testing with formula exponents. Dedekind ERH additionally gives an AM bound for complex polynomial systems. Conditional written proof.
<!-- proof-nestedexponentialcircuittesting:end -->


<!-- proof-computableconstantsformovingmarkedcurves:start -->
- [Computable constants for moving marked curves](ComputableConstantsForMovingMarkedCurves/README.md) — Under effective truncated Vojta, moving binary forms and marked curves admit computable error constants with coefficient one on the logarithmic root discriminant. Conditional written proof.
<!-- proof-computableconstantsformovingmarkedcurves:end -->


<!-- proof-recoveringconsecutivetermsfromanunorderedrecurrencerange:start -->
- [Recovering consecutive blocks from an unordered recurrence range](RecoveringConsecutiveTermsFromAnUnorderedRecurrenceRange/README.md) — An unconditional effective existential reconstruction by additive equations and disequalities, with a conditional comparison for simple ranges. Written proof.
<!-- proof-recoveringconsecutivetermsfromanunorderedrecurrencerange:end -->


<!-- special-linear-tensor-transport-equivariants:start -->
- [Recovering hidden labels in rigid cubes by cubic minors](SpecialLinearTensorTransport/Equivariants.md) — A structured random family of high-rank cubes admits nonadaptive joint determinant and witness recovery with high probability. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-equivariants:end -->


<!-- special-linear-tensor-transport-degreethree:start -->
- [Degree three already contains graph isomorphism](SpecialLinearTensorTransport/DegreeThree.md) — On concise tensors of bounded hidden degree at least three, ordinary and special linear TI are each Turing equivalent to graph isomorphism. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-degreethree:end -->


<!-- proof-primechainsforexponentialcircuits:start -->
- [Prime chains for shared exponential circuits](PrimeChainsForExponentialCircuits/README.md) — Under Schanuel and Dedekind ERH, logarithmic exponential depth allows coRP identity testing even with shared circuits inside exponents. Conditional written proof with a local variant.
<!-- proof-primechainsforexponentialcircuits:end -->


<!-- proof-positiveexistentialrecoverywithoscillatingroots:start -->
- [Positive existential recovery with oscillating roots](PositiveExistentialRecoveryWithOscillatingRoots/README.md) — A polynomial term and a dominant positive base allow additive block recovery under spectral conditions. A quadratic term gives conjunctive undecidability even for the range of n² + 2ⁿ. Unconditional written proof.
<!-- proof-positiveexistentialrecoverywithoscillatingroots:end -->


<!-- special-linear-tensor-transport-balanced:start -->
- [Balanced cubes of hidden degree three](SpecialLinearTensorTransport/Balanced.md) — Graph isomorphism reduces to special linear comparison of concise cubes with three entries per index at most, with independent sign corrections. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-balanced:end -->


<!-- multivariate-marked-sphere-strata:start -->
[Multivariate Marked Sphere Strata](MultivariateMarkedSphereStrata/README.md) gives an effective multivariate algebraic-stratum classification of full-rank 3-full marked sphere-extension families, with an exact relative-homotopy fibre factor; it is conditional on OpenAI's effective abc theorem, and its integral-parameter-curve and labelled Frobenius refinements are conditional on the explicitly stated effective Vojta and Dedekind-ERH inputs.
<!-- multivariate-marked-sphere-strata:end -->


<!-- proof-computableuniformmordellboundatboundedfielddegree:start -->
- [A computable uniform Mordell bound at bounded field degree](ComputableUniformMordellBoundAtBoundedFieldDegree/README.md) — Under effective truncated Vojta, a terminating algorithm bounds the number of rational points given only genus and a field degree bound. Conditional written proof using the fibered power theorem.
<!-- proof-computableuniformmordellboundatboundedfielddegree:end -->


<!-- proof-unrestrictedexponentialcircuitidentity:start -->
- [Identity testing for unrestricted exponential circuits](UnrestrictedExponentialCircuitIdentity/README.md) — Under Schanuel, bounded-degree substitution gives coRP even with unrestricted nesting and sharing. Adding Dedekind ERH yields an AM bound for systems with these constants. Conditional written proof.
<!-- proof-unrestrictedexponentialcircuitidentity:end -->


<!-- proof-padicfieldwitharbitrarilymanyindependentpowerpredicates:start -->
- [The p-adic field with independent power predicates](PadicFieldWithArbitrarilyManyIndependentPowerPredicates/README.md) — At odd primes, effective truncated Vojta gives decidability with independent algebraic unit powers and one discrete base, including any single finitely generated algebraic subgroup. Conditional written proof.
<!-- proof-padicfieldwitharbitrarilymanyindependentpowerpredicates:end -->


<!-- special-linear-tensor-transport-largemodules:start -->
- [Two unrestricted modules and small quotient actions](SpecialLinearTensorTransport/LargeModules.md) — Small corners control the label action even with other large summands. A second result treats affine constraints on quotient maps. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-largemodules:end -->


<!-- proof-finiteprogressionsrecovermaximalabeliantranslates:start -->
- [Finite progressions recover maximal abelian translates](FiniteProgressionsRecoverMaximalAbelianTranslates/README.md) — A uniform geometric test recovers all maximal directions through a point. Under effective truncated Vojta the numbers of rational points failing the test have computable uniform bounds. Written proof.
<!-- proof-finiteprogressionsrecovermaximalabeliantranslates:end -->


<!-- period-filtered-marked-line-sieve:start -->
[Period Filtered Marked Line Sieve](PeriodFilteredMarkedLineSieve/README.md) gives an informal effective finiteness theorem for Ganz line families carrying Manin--Lens synchronized Frobenius markings and elliptic period observations, under the explicit Mumford--Tate, period-orbit, effective Zilber--Pink, and truncated Vojta inputs; it requires bounded degree, normalized discriminant, and three-mark contact, and the prime-label realization additionally uses Dedekind ERH.
<!-- period-filtered-marked-line-sieve:end -->


<!-- proof-exponentialgermswithoutnumericalschanuel:start -->
- [Identity testing for nested exponential germs](ExponentialGermsWithoutNumericalSchanuel/README.md) — An unconditional coRP test under the algebraic constant-relation promise, removable under Schanuel. A conditional AM consequence covers generic feasibility and completion. Written proof.
<!-- proof-exponentialgermswithoutnumericalschanuel:end -->


<!-- proof-firstordertheoryofsynchronizedellipticmultiples:start -->
- [First-order theory of synchronized elliptic multiples](FirstOrderTheoryOfSynchronizedEllipticMultiples/README.md) — Effective truncated Vojta implies a decision procedure for one shared additive index and one elliptic direction in each of finitely many distinct real and p-adic fields. Conditional written proof.
<!-- proof-firstordertheoryofsynchronizedellipticmultiples:end -->


<!-- proof-boundedequationsforgeneraltypefamilies:start -->
- [Computing bounded equations for general type families](BoundedEquationsForGeneralTypeFamilies/README.md) — Effective truncated Vojta gives an algorithm constructing a proper hypersurface through all rational points, with uniform degree and linear height bounds. Conditional written proof.
<!-- proof-boundedequationsforgeneraltypefamilies:end -->


<!-- proof-localfieldsnamingglobalellipticpointshavethedegreeofrank:start -->
- [Local fields naming global elliptic points and the degree of rank](LocalFieldsNamingGlobalEllipticPointsHaveTheDegreeOfRank/README.md) — Computing Mordell–Weil ranks reduces to the uniform theory, with the converse under effective truncated Vojta for distinct degree-one local fields. Written proof.
<!-- proof-localfieldsnamingglobalellipticpointshavethedegreeofrank:end -->


<!-- proof-cosetcoversonabeliantorsors:start -->
- [Computing bounded coset covers on abelian torsors](CosetCoversOnAbelianTorsors/README.md) — Under effective truncated Vojta, construct covers with bounded degrees and linear height estimates without choosing a rational origin or computing ranks. Conditional written proof.
<!-- proof-cosetcoversonabeliantorsors:end -->


<!-- proof-interleavedexponentialsandoddroots:start -->
- [Identity testing with interleaved exponentials and odd roots](InterleavedExponentialsAndOddRoots/README.md) — Under Schanuel, zero testing with arbitrary sharing and nesting is in coRP. The algebraic constant-relation case is unconditional. Written proof.
<!-- proof-interleavedexponentialsandoddroots:end -->


<!-- special-linear-tensor-transport-degreetwo:start -->
- [Hidden supports of degree two](SpecialLinearTensorTransport/DegreeTwo.md) — Polynomial search and exact counts for hidden supports of degree at most two via compression of chains of repeated pairs. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-degreetwo:end -->


<!-- special-linear-tensor-transport-planes:start -->
- [Dense cubes with a hidden orbit of planes](SpecialLinearTensorTransport/Planes.md) — An oracle-free polynomial algorithm with high probability for a correlated model with uniform individual slices. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-planes:end -->


<!-- special-linear-tensor-transport-rankonebasis:start -->
- [A supplied basis of rank-one slices](SpecialLinearTensorTransport/RankOneBasis.md) — A many-one transformation preserving the full set of attainable determinant triples even with full contraction rank on the other two modes. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-rankonebasis:end -->


<!-- tensorpointedrecovery-results:start -->
- [Polynomial pointed recovery and exact marked tensor comparison](TensorPointedRecovery/README.md). Research drafts on quartic traces and deterministic polynomial-space listing with a supplied mark.
<!-- tensorpointedrecovery-results:end -->


<!-- special-linear-tensor-transport-homological:start -->
- [Linear syzygies of a single indecomposable tensor](SpecialLinearTensorTransport/Homological.md) — A polynomial test on structured random projections with nine planted syzygies, with high probability. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-homological:end -->


<!-- tensoroperatorconstraints-results:start -->
- [Tensor comparison with operator constraints and intrinsic symmetries](TensorOperatorConstraints/README.md). Research drafts on common centralizers, rank estimates and a binary covector.
<!-- tensoroperatorconstraints-results:end -->


<!-- december-theorems-and-applications:start -->
**[December 12 theorems and applications](DecemberTheoremsAndApplications/README.md)** · [Source index](DecemberTheoremsAndApplications/Bibliography.md). The original catalogue spans 238 numbered entries. These informal deductions depend on the cited inputs. Additional hypotheses are indicated separately.

**Further applications** · [Guide to local tests group products and effective dynamics](DecemberTheoremsAndApplications/GroupGuide.md) · [Guide to further applications and the Manin results](DecemberTheoremsAndApplications/Crossovers.md) · [Exact tests for weighted automata](DecemberTheoremsAndApplications/WordTests.md) · [A single-prime test for coupled bilinear equations](DecemberTheoremsAndApplications/SinglePrime.md) · [Computing a uniform bound for rational points in a family](DecemberTheoremsAndApplications/UniformBounds.md) · [Corrected scope of the common local zero theorem](DecemberTheoremsAndApplications/LocalZeros.md) · [Exact model checking with variable switching times](DecemberTheoremsAndApplications/Schedules.md) · [Smooth diagonal intersections with local sections](DecemberTheoremsAndApplications/SmoothDiagonal.md) · [One prime for coupled Pell recurrences](DecemberTheoremsAndApplications/Pell.md) · [Exact quantum thresholds and attainable optima](DecemberTheoremsAndApplications/Quantum.md) · [Mobius transforms of rational images and a decidable theory](DecemberTheoremsAndApplications/Mobius.md) · [Integral orbit intersections invisible to finite quotients](DecemberTheoremsAndApplications/Orbit.md) · [Two-prime certificates for coupled exponential equations](DecemberTheoremsAndApplications/TwoPrimes.md) · [Which finite tests can see an obstruction](DecemberTheoremsAndApplications/Moduli.md) · [Manin and the Pell multiplicity threshold](DecemberTheoremsAndApplications/PellJets.md) · [One fixed integral modulus for the Manin reduction](DecemberTheoremsAndApplications/OneModulus.md) · [Mixed powers and local tests for polynomial images](DecemberTheoremsAndApplications/MixedPowers.md) · [Smooth rational fibers with two local sections](DecemberTheoremsAndApplications/RationalFibers.md) · [Tensor transporters and refutations across an infinite family](DecemberTheoremsAndApplications/TensorLists.md) · [Counting integral orbits of skew bilinear systems](DecemberTheoremsAndApplications/SkewCount.md) · [Commutator length and all finite quotients](DecemberTheoremsAndApplications/Length.md) · [Sparse power equations and uniform higher moments](DecemberTheoremsAndApplications/SparsePowers.md) · [When an integral bilinear factorization needs an extra summand](DecemberTheoremsAndApplications/InnerRank.md) · [Cellular automata with no proper block quotient](DecemberTheoremsAndApplications/BlockQuotients.md) · [Three abelian retracts of a Heisenberg power](DecemberTheoremsAndApplications/Triple.md) · [Integral curves as variable domains](DecemberTheoremsAndApplications/CurveDomains.md) · [Universal membership on primitive central directions](DecemberTheoremsAndApplications/Directions.md) · [Exponential zero tests without a dimension bound](DecemberTheoremsAndApplications/AllExponents.md) · [Recovering integral skew orbits from two moments of local counts](DecemberTheoremsAndApplications/SkewMoments.md) · [Rigidity and universal iteration on a product of Pell curves](DecemberTheoremsAndApplications/PellRigidity.md) · [Matrix products along paths with different groups of loops](DecemberTheoremsAndApplications/MatrixPaths.md) · [Perfect cuboids and effective exceptional sets](DecemberTheoremsAndApplications/Cuboids.md) · [One Pell curve with smooth and universal updates](DecemberTheoremsAndApplications/OnePell.md) · [Extension degrees for integral matrix factorizations](DecemberTheoremsAndApplications/FactorDegrees.md) · [Elliptic periods over the multiple zeta field](DecemberTheoremsAndApplications/JointPeriods.md) · [Sphere extension on a fixed spin six-manifold](DecemberTheoremsAndApplications/SpinSix.md) · [Nearly minimal lists of small primes covering all ideal classes](DecemberTheoremsAndApplications/ClassSubsets.md) · [An effective many-term abc inequality and a two-point bound for diagonal curves](DecemberTheoremsAndApplications/ManyTermABC.md) · [A conditional fixed-parameter algorithm for the full Skolem zero set](DecemberTheoremsAndApplications/FullSkolem.md) · [Subspaces and minimal circuit degrees in a single graph ideal](DecemberTheoremsAndApplications/IdealIncidence.md) · [Retraction onto one sphere in a fixed six-manifold](DecemberTheoremsAndApplications/SphereRetractions.md) · [The sharp dimension for extending maps to the two-sphere](DecemberTheoremsAndApplications/SphereCutoff.md) · [The sharp count of rational determinant-one pencil orbits in one local class](DecemberTheoremsAndApplications/PencilClasses.md) · [Uniform bounds for preperiodic points of rational maps factoring through a large power](DecemberTheoremsAndApplications/PowerMaps.md) · [Closed forms and algebraic independence across Lambert W branches](DecemberTheoremsAndApplications/Lambert.md) · [A sharp joint bound for norm obstructions in prime-power degree](DecemberTheoremsAndApplications/NormDefects.md) · [Products of matrix powers at different polynomial times](DecemberTheoremsAndApplications/PolynomialTimes.md)

**Original notes** · [Schanuel and integer feasibility](DecemberTheoremsAndApplications/Algorithms.md) · [Local lifting, corrected](DecemberTheoremsAndApplications/LocalZeros.md) ([superseded item 4](DecemberTheoremsAndApplications/LocalLifting.md)) · [ABC and squarefree values](DecemberTheoremsAndApplications/Squarefree.md) · [Leopoldt and regulators](DecemberTheoremsAndApplications/Regulators.md) · [Exponential algebra and bilinear compression](DecemberTheoremsAndApplications/ExponentialAlgebra.md) · [Primes and zeta functions](DecemberTheoremsAndApplications/Primes.md) · [Vojta and computable square tests](DecemberTheoremsAndApplications/SquareTests.md) · [Periods and torsion fields](DecemberTheoremsAndApplications/Torsion.md) · [Conditional extension to level four periods](DecemberTheoremsAndApplications/Cyclotomic.md) · [Fixed diagonal equations with local sections](DecemberTheoremsAndApplications/Sections.md) · [Zilber Pink and integer exponents](DecemberTheoremsAndApplications/Exponents.md) · [Logarithmic classes and capitulation](DecemberTheoremsAndApplications/Capitulation.md) · [Power gaps and elliptic denominators](DecemberTheoremsAndApplications/PowerGaps.md) · [Primitive roots and algebraic algorithms](DecemberTheoremsAndApplications/Additional.md) · [Computing Mumford Tate groups](DecemberTheoremsAndApplications/ComputingGroups.md) · [Four exponentials and bilinear maps](DecemberTheoremsAndApplications/FourExponentials.md) · [Conditional parity and alternating sums](DecemberTheoremsAndApplications/Parity.md) · [Rational pairing maps and orbit heights](DecemberTheoremsAndApplications/Pairing.md) · [Multiple zeta values and optimal linear encoding](DecemberTheoremsAndApplications/Zeta.md) · [Approximation to pi and integral witnesses](DecemberTheoremsAndApplications/Approximation.md) · [Class groups and Euclidean algorithms](DecemberTheoremsAndApplications/ClassGroups.md) · [Serre uniformity and Lucas products](DecemberTheoremsAndApplications/Uniformity.md) · [Effective exceptions for uniform Schanuel](DecemberTheoremsAndApplications/Exceptions.md)
<!-- december-theorems-and-applications:end -->


<!-- special-linear-tensor-transport-marginals:start -->
- [A local word obstruction to orientation gadgets](SpecialLinearTensorTransport/Marginals.md) — Even coordinate flips and alternating permutations force individual flips in bounded-order systems below a superpolynomial size, even with arbitrary auxiliary kernels. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-marginals:end -->


<!-- special-linear-tensor-transport-orientation:start -->
- [Determinant constraints from a square Koszul map](SpecialLinearTensorTransport/Orientation.md) — One ordinary TI query with polynomial expected construction cost on uniform rectangular formats under an explicit arithmetic condition. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-orientation:end -->


<!-- special-linear-tensor-transport-transfer:start -->
- [Rational determinant signs and magnitudes](SpecialLinearTensorTransport/Transfer.md) — One ordinary rational TI decision for balanced inputs under spectral and trace conditions, with a separate test for real signs. Informal proof over the rationals. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-transfer:end -->


<!-- special-linear-tensor-transport-extraction:start -->
- [Recovering a mode from an inverse exterior flattening](SpecialLinearTensorTransport/Extraction.md) — An oracle-free algorithm on an explicit open family, including examples where the determinant of the flattening carries no information. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-extraction:end -->


<!-- special-linear-tensor-transport-twobases:start -->
- [Two bases of low-rank contractions suffice](SpecialLinearTensorTransport/TwoBases.md) — Ordinary TI decisions recover determinant witnesses and counts with two bounded ranks in unknown bases. With three such bases, graph isomorphism suffices. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-twobases:end -->


<!-- special-linear-tensor-transport-charts:start -->
- [Listing images of contractions with a logarithmic bound](SpecialLinearTensorTransport/Charts.md) — A filtered module and affine charts recover determinant constraints with bounds constant in one mode and logarithmic in another. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-charts:end -->


<!-- special-linear-tensor-transport-hullgraph:start -->
- [One graph for a nontrivial code hull and two rank-one tensor bases](SpecialLinearTensorTransport/HullGraph.md) — A single graph construction with cost exponential in hull dimension and polynomial in length, with determinant witnesses for the associated tensors over fields of size two, three and four. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-hullgraph:end -->


<!-- special-linear-tensor-transport-crossing:start -->
- [A sharp defect threshold for equivariant matrices on cubes](SpecialLinearTensorTransport/Crossing.md) — Below a quadratic defect threshold, low-degree equivariant matrices on short exterior words have constant rank even on finite field points. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-crossing:end -->


<!-- special-linear-tensor-transport-uncover:start -->
- [Extracting low-rank interactions inside an arbitrary tensor](SpecialLinearTensorTransport/Uncover.md) — Intrinsic lists from two individually low ranks, a test for one rank-one basis, and a rank-two encoding of the general question. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-uncover:end -->


<!-- special-linear-tensor-transport-cubeescape:start -->
- [Rank bounds for equivariant cube flattenings](SpecialLinearTensorTransport/CubeEscape.md) — A uniform inverse-linear rank fraction bound for the variable part of low-degree equivariant matrices between arbitrary polynomial-size representations. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-cubeescape:end -->


<!-- special-linear-tensor-transport-formalcost:start -->
- [Formal circuit cost of a determinant character](SpecialLinearTensorTransport/FormalCost.md) — Hamiltonian cycle and permanent substitutions transfer an external arithmetic circuit lower bound to a tensor relative invariant. Informal proof in fixed positive characteristic. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-formalcost:end -->


<!-- sharp-deadlines-for-signed-manin-clocks:start -->
- [Sharp deadlines for signed Manin clocks](ManinClockDeadlines/ManinClockDeadlines.lean). Starting at any integer $x$, the rule $c_i = 4c_{i+1}+1$ between consecutive unmarked states forces a mark by step $n$ exactly when $4^n$ does not divide $3x+1$. A legal block ends at an even counter for some length exactly when $|3x+1|$ has even 2-adic valuation. The second criterion uses the set A003159 from the [Open Math proof of Yanev’s A286044 identity](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/oeis-A286044). Both criteria are proved independently in Lean.
<!-- sharp-deadlines-for-signed-manin-clocks:end -->


<!-- tensor-geometry-extremalwords:start -->
- [A sharp bound for private two-symbol boxes](Mathproof/TensorGeometry/ExtremalWords.lean). For words of length $n$ over $q$ symbols, suppose each word lies in a product of two-element lists containing no other family member. Signed tensor factors give the exact maximum $(q-1)^n$. Lean checks the bound and construction.
<!-- tensor-geometry-extremalwords:end -->


<!-- tensor-geometry-networkrectangle:start -->
- [The minimum wire price for a rectangular copy tree](Mathproof/TensorGeometry/NetworkRectangle.lean). For side lengths $W \ge H > 0$, Lean checks the four-bit equality constraint and minimizes the total wire length over all three pairings and both free hubs. The optimum $W+\sqrt{3}H$ exceeds the shared-bit half-perimeter $W+H$.
<!-- tensor-geometry-networkrectangle:end -->


<!-- single-bit-reachability-results-for-manin-systems:start -->
- [Single-bit edits in Manin systems](ManinMaskEdits/ManinMaskEdits.lean). Any two solvable equation masks admit a solvable walk of Hamming length. The same holds for unsolvable masks. Deciding whether every equation can be cleared through solvable masks is undecidable when the reduced adjoint center maps unitally to $\mathbb Z$. In the integer polynomial gate model, switching between two individually feasible output pins while keeping at least one active is recursively enumerable complete. Inspired by the [Myrisiotis edit-graph target](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/myrisiotis-2611.09020-edit-graph). Lean 4.33 with `Mathproof.ManinKPFinal` and the Hilbert10 development.
<!-- single-bit-reachability-results-for-manin-systems:end -->


<!-- tensor-geometry-extremalexclusion:start -->
- [Sharp ordered separation with coordinate exclusions](Mathproof/TensorGeometry/ExtremalExclusion.lean). Each word passes its own coordinate tests, which reject every earlier word. With at most $d_i$ forbidden symbols at position $i$, Lean proves the sharp bound $\prod_i(d_i+1)$ by polynomial filters and exhibits a rational grid attaining it. This is a case of the multipartite two-families theorem.
<!-- tensor-geometry-extremalexclusion:end -->


<!-- tensor-geometry-arithmeticwire:start -->
- [The exact integral wire approximation error](Mathproof/TensorGeometry/ArithmeticWire.lean). For every integer modulus $q>1$, Lean proves that the minimum squared Frobenius norm of $I_n-A-qG$ over integer matrices with $\operatorname{rank}(A)\le r$ and unrestricted $G$ is $\max(n-r,0)$.
<!-- tensor-geometry-arithmeticwire:end -->


<!-- undecidability-of-integral-inversion-with-square-dilations:start -->
- [Exact integral inversion with square dilations](ManinQuadraticFibers/ManinQuadraticFibers.lean). Every integer target of the constructed symmetric quadratic map has a nonzero square multiple in the image. Membership of a designated target is equivalent to the original Manin system. On this system presentation, exact inversion is undecidable whenever the reduced adjoint center has an integer character, including every nonzero pairing with one left coordinate. This integral version of the [Bullo, Cortés, Lewis and Martínez inversion question](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/bullo-math0204068-quadratic-surjectivity) is proved in Lean 4.33 with `Mathproof.ManinKPFinal`.
<!-- undecidability-of-integral-inversion-with-square-dilations:end -->


<!-- tensor-geometry-networktriples:start -->
- [The optimal price for two shared triples on a rectangle](Mathproof/TensorGeometry/NetworkTriples.lean). For sides $W\ge H>0$, two corner pairs each share a bit with a relay, and a wire joins the relays. Lean proves the exact minimum $H+\sqrt{W^2+H^2}$ over all pairings and relay locations, with a positive cost penalty for separating the relays.
<!-- tensor-geometry-networktriples:end -->


<!-- tensor-geometry-pathpricing:start -->
- [Exact capacities on a three-site tensor path](Mathproof/TensorGeometry/PathPricing.lean). Over any field, the two endpoint flattening ranks give simultaneously minimal wire dimensions. Lean proves necessity and sufficiency and constructs a core by sampling the same rectangle in every slice.
<!-- tensor-geometry-pathpricing:end -->


<!-- special-linear-tensor-transport-pointcost:start -->
- [Finite-point character tests near the minimum degree](SpecialLinearTensorTransport/PointCost.md) — A finite-field degree obstruction in odd characteristic and a circuit transfer in characteristic two under a bound on repeated variables. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-pointcost:end -->


<!-- exact-recovery-from-weighted-projectors:start -->
- [Recovery from a weighted sum of projectors](MUBProjectorRecovery/MUBProjectorRecovery.lean). For mutually unbiased bases, the matrix and a set of known coefficients determine every coefficient exactly when the known positions meet all but at most one basis. The kernel consists of arrays constant on each basis whose basis constants sum to zero. Lean proves both statements over nontrivial commutative rings under the stated resolution and trace identities. The construction draws on the [Blasiak, Kleinberg and Lubetzky index coding target](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/blasiak-1004.1379-projective-hadamard-scalar).
<!-- exact-recovery-from-weighted-projectors:end -->


<!-- tensor-geometry-extremallowerset:start -->
- [Sharp ordered separation for coupled exclusion budgets](Mathproof/TensorGeometry/ExtremalLowerSet.lean). For every finite downward-closed set $D$ of allowed exclusion-count vectors, the exact maximum number of words is $|D|$ when each word passes its own tests and rejects all earlier words. Lean checks the upper bound over any field and attainment over the rationals.
<!-- tensor-geometry-extremallowerset:end -->


<!-- special-linear-tensor-transport-loophole:start -->
- [Recovering random decompositions up to nearly twice the side](SpecialLinearTensorTransport/Loophole.md) — Randomized recovery and determinant comparison for cubes with independent uniform summands over fixed finite fields. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-loophole:end -->


<!-- tensor-geometry-arithmeticrigidity:start -->
- [Rigidity of optimal integral wire residuals](Mathproof/TensorGeometry/ArithmeticRigidity.lean). Let $q>2$ and $r\le n$. For integer matrices with $A+E\equiv I_n\pmod q$ and $\operatorname{rank}(A)\le r$, Lean proves that squared Frobenius error at most $n-r$ holds exactly when $E$ is diagonal with $n-r$ ones and all other entries zero.
<!-- tensor-geometry-arithmeticrigidity:end -->


<!-- tensor-geometry-blockpath:start -->
- [Exact shared-label extraction from sums of tensor paths](Mathproof/TensorGeometry/BlockPath.lean). In a direct sum of three-site paths with wire dimensions $a_i,b_i$, the largest common label obtainable by local linear maps has size $\sum_i \min(a_i,b_i)$. Lean checks both arbitrary mixing of the blocks and the matching construction over every field.
<!-- tensor-geometry-blockpath:end -->


<!-- special-linear-tensor-transport-anchors:start -->
- [Matching random code coordinates and removing the tensor oracle](SpecialLinearTensorTransport/Anchors.md) — A deterministic test for random codes and oracle-free comparison for random overcomplete decompositions over fields with two, three or four elements. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-anchors:end -->


<!-- exact-settling-times-for-manin-gate-search:start -->
- [Settling times for Manin integer gates](ManinBatchClock/ManinBatchClock.lean). For any finite list of polynomial inputs, witness search has a unique first stage by which it finds every solvable input. Deciding whether a given stage suffices is co-RE-complete. Every computable deadline, even one depending on the entire polynomial, misses solvable inputs of arbitrarily large code. Stages count witness codes in Freer’s difference substitution. This Lean 4.33 proof uses `Mathproof.ManinKPFreerGateAdapter` and draws on the [clocked Busy Beaver construction](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/allender-tr04-044-dtt-rc-decidable).
<!-- exact-settling-times-for-manin-gate-search:end -->


<!-- tensor-geometry-midpointrate:start -->
- [The midpoint rate for a direct sum of two wires](Mathproof/TensorGeometry/MidpointRate.lean). For the expanded $2m$-copy block tensor of a $d$-dimensional wire on AB summed with one on BC, Lean bounds the optimal shared-label size between $(4d)^m/(2m+1)$ and $(4d)^m$. Taking roots gives $2\sqrt d$, strictly below all three cut ranks when $d>1$.
<!-- tensor-geometry-midpointrate:end -->


<!-- undecidability-of-integral-inversion-with-solutions-at-every-modulus:start -->
- [Quadratic inversion with solutions at every modulus](ManinLocalFibers/ManinLocalFibers.lean). Every constructed target has a preimage modulo every positive integer. Its multiples by 4 and 9 always have explicit integral preimages. Deciding exact integral membership on these Manin system codes remains undecidable for a pairing whose reduced adjoint center has an integer character, in particular for every nonzero pairing with one left coordinate. This strengthens the [square dilation construction](ManinQuadraticFibers/ManinQuadraticFibers.lean) motivated by the [Bullo inversion target](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/bullo-math0204068-quadratic-surjectivity). Lean 4.33 with `Mathproof.ManinKPFinal`.
<!-- undecidability-of-integral-inversion-with-solutions-at-every-modulus:end -->


<!-- special-linear-tensor-transport-bypass:start -->
- [Frequent image membership for compressed direct sums](SpecialLinearTensorTransport/Bypass.md) — A deterministic reduction for all concise cubes within logarithmic rank excess, without a supplied decomposition. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-bypass:end -->


<!-- tensor-geometry-extremalalphabet:start -->
- [Optimal ordered separation with prescribed alphabets](Mathproof/TensorGeometry/ExtremalAlphabet.lean). For arbitrary finite alphabets and any set of exact exclusion profiles, discard profiles that exhaust an alphabet. Lean proves the longest self-surviving sequence rejecting all earlier words has length equal to the size of the downward closure of the remaining profiles.
<!-- tensor-geometry-extremalalphabet:end -->


<!-- tensor-geometry-networkphase:start -->
- [The relay separation threshold with a variable wire price](Mathproof/TensorGeometry/NetworkPhase.lean). For rectangle sides $W\ge H>0$ and diagonal $D$, charge $t\ge 0$ per unit relay wire. Lean proves the two-triple optimum is $H+D$ for $t\ge W/D$ and $H+tW+H\sqrt{1-t^2}$ below the threshold. The Euclidean tariff is $t=1$.
<!-- tensor-geometry-networkphase:end -->


<!-- tensor-geometry-arithmeticmodifiedwire:start -->
- [Exact error for modified integral wires](Mathproof/TensorGeometry/ArithmeticModifiedWire.lean). Suppose $M$ differs from $I_n$ in at most $r$ rows or at most $r$ columns, and $q>1$ does not divide its determinant. Lean proves the minimum squared Frobenius norm of $M-A-qG$ for integral matrices with $\operatorname{rank}(A)\le r$ is $\max(n-r,0)$.
<!-- tensor-geometry-arithmeticmodifiedwire:end -->


<!-- tensor-geometry-mirroredpaths:start -->
- [A matching midpoint rate for mirrored sums of paths](Mathproof/TensorGeometry/MirroredPaths.lean). For wire dimensions $(a_i,b_i)$ indexed by $I$, set $P=\sum_i\sqrt{a_i b_i}$. In the expansion of $n$ copies paired with $n$ reflected copies, Lean proves the optimal shared-label size lies between $P^{2n}/(n+1)^{|I|}$ and $P^{2n}$. Equal letter counts give the lower estimate.
<!-- tensor-geometry-mirroredpaths:end -->


<!-- special-linear-tensor-transport-expand:start -->
- [Logarithmic contraction ranks and extraction by projections](SpecialLinearTensorTransport/Expand.md) — Sampling low-rank interactions and recovering hidden random cubes by three simultaneous probes. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-expand:end -->


<!-- the-exact-multiple-spectrum-of-a-primitive-quadratic-target:start -->
- [A primitive quadratic target with at most one missing multiple](ManinQuadraticRay/ManinQuadraticRay.lean). For every Manin system the construction gives an integral quadratic map $Q$ and a primitive vector $v$. The attainable multiples $kv$ have indices exactly $\mathbb N$ or $\mathbb N\setminus\{1\}$, according as the system is solvable or unsolvable. In fact every output with first coordinate at least 2 is attained. Thus the possible degrees in $Q(x)=d^2v$ are all integers or all except $\pm1$. Distinguishing the two cases is undecidable on system codes when the reduced adjoint center has an integer character. This arithmetic analogue of the [marked sphere degree spectrum](ManinExtensionProgram/SharpSixRetractions.md) connects to the [Bullo quadratic inversion target](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/bullo-math0204068-quadratic-surjectivity). Lean 4.33 with `Mathproof.ManinKPFinal`.
<!-- the-exact-multiple-spectrum-of-a-primitive-quadratic-target:end -->


<!-- special-linear-tensor-transport-higher:start -->
- [Recovering comparisons of hidden triangular cubes of quadratic tensor rank](SpecialLinearTensorTransport/Higher.md) — Deterministic recovery without an oracle for two random families, one with nearly full entropy and another with linear minimum ranks. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-higher:end -->


<!-- special-linear-tensor-transport-invertible:start -->
- [Full special-linear difficulty with an invertible Koszul map](SpecialLinearTensorTransport/Invertible.md) — Restricted equivalence with matching nonzero Koszul determinants over fixed finite fields of odd characteristic. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-invertible:end -->


<!-- special-linear-tensor-transport-completion:start -->
- [From a hidden spanning union of orbits to the full group](SpecialLinearTensorTransport/Completion.md) — Deterministic recovery of generators, witnesses and counts with ordinary TI decisions even with arbitrary extra vectors on the lists. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-completion:end -->


<!-- special-linear-tensor-transport-modular:start -->
- [A modular obstruction to invertible exterior and symmetric flattenings](SpecialLinearTensorTransport/Modular.md) — Exponentially large output forced by independently lifting alternating groups, even for nonunique lifts. Applies to both first multiplication tests in characteristic two. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-modular:end -->


<!-- special-linear-tensor-transport-membership:start -->
- [Fourier tests for hidden subspaces at high contraction rank](SpecialLinearTensorTransport/Membership.md) — Randomized comparison without an oracle for hidden alternating slices with logarithmically many general slices, and image tests for arbitrary tensors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-membership:end -->


<!-- special-linear-tensor-transport-stable:start -->
- [Recovering a hidden flag when no proper nonzero tight subspace survives](SpecialLinearTensorTransport/Stable.md) — One ordinary TI decision suffices for two high-rank random models with unrestricted extra matrices and strict geometric expansion. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-stable:end -->


<!-- prime-logarithms-arithmetic:start -->
- [Arithmetic on all prime logarithms](PrimeLogarithmsAndArithmetic/AllPrimes.md) — For ordered real addition with the prime logarithms, existential truth is NP-complete and full first-order truth is many-one equivalent to true second-order arithmetic. [Selected sequences](PrimeLogarithmsAndArithmetic/PrimeWindows.md) separate existential questions from the next quantifier level. [Local tests](PrimeLogarithmsAndArithmetic/LocalTests.md) treat bounded intervals, noisy successor and prime orders. Written proofs with a Lean check of the scaled addition identity.
<!-- prime-logarithms-arithmetic:end -->


<!-- special-linear-tensor-transport-words:start -->
- [Constant blocks, independent substitutions and rank gain on cubes](SpecialLinearTensorTransport/Words.md) — A bounded obstruction for arbitrary finite-group modules including the binary case, with determinant control from the second Wong sequence. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-words:end -->


<!-- special-linear-tensor-transport-hiddenspan:start -->
- [A hidden proper span and an obstruction at codimension one](SpecialLinearTensorTransport/HiddenSpan.md) — Recovering large constituents with ordinary TI, and a lower bound in the ordered model with hidden entries. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-hiddenspan:end -->


<!-- tensor-geometry-networkmatching:start -->
- [A matching and median formula for pair relays](Mathproof/TensorGeometry/NetworkMatching.lean). For any even number of terminals with one relay per pair and a common center, Lean reduces the exact budget test to a minimum perfect matching and a geometric median. A second matching gives a tight lower bound precisely when its metric intervals share a point.
<!-- tensor-geometry-networkmatching:end -->


<!-- fixed-quadratic-images-for-recursively-enumerable-sets:start -->
- [One fixed quadratic map for each recursively enumerable set](ManinFixedImage/ManinFixedImage.lean). Given any recursively enumerable set $R$ of natural numbers, a single integral quadratic map has $(1,1,n,0)$ in its image exactly for $n\in R$. Its coefficients and dimensions are independent of $n$. Every output with first coordinate at least 2 is attained. The degree set for $Q(x)=d^2(1,1,n,0)$ is all integers for members and all except $\pm1$ otherwise. This strengthens the [varying-map construction](ManinQuadraticRay/ManinQuadraticRay.lean) using Freer’s Hilbert10 and the Manin gate compiler. Lean 4.33 with `Mathproof.ManinKPFreerGateAdapter`.
<!-- fixed-quadratic-images-for-recursively-enumerable-sets:end -->


<!-- undecidable-unit-moves-between-feasible-manin-assignments:start -->
- [Unit moves between feasible Manin assignments](ManinUnitEdits/ManinUnitEdits.lean). A move adds or subtracts one in a single integer coordinate. Two prescribed endpoints always satisfy the constraints. The graph is connected if the original Manin system has a solution and otherwise has exactly two components distinguished by one control coordinate. Both endpoint reachability and connectivity are undecidable on system codes when the reduced adjoint center has an integer character. Inspired by the [Myrisiotis edit graph problem](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/myrisiotis-2611.09020-edit-graph). Lean 4.33 with `Mathproof.ManinKPFinal`.
<!-- undecidable-unit-moves-between-feasible-manin-assignments:end -->


<!-- tensor-geometry-extremaltripartite:start -->
- [The tripartite diagonal slice bound](Mathproof/TensorGeometry/ExtremalTripartite.lean). Lean formalizes Tao’s diagonal slice rank argument over any field. If three local linear maps extract equality on $N$ labels from a list of triples, every vertex cover of the tripartite support has size at least $N$.
<!-- tensor-geometry-extremaltripartite:end -->


<!-- tensor-geometry-arithmetictriangle:start -->
- [The exact modular cost of copying on a nearly saturated triangle](Mathproof/TensorGeometry/ArithmeticTriangle.lean). For wire dimensions $a,b,c$ with $ab\le c+1$ and any integer modulus above 1, Lean proves the minimum squared integral residual for copying $n$ labels is $\max(n-\min(ab,c),0)$. At $(2,2,3)$ the capacity is 3 even though each cut allows 4.
<!-- tensor-geometry-arithmetictriangle:end -->


<!-- tensor-geometry-pathtilt:start -->
- [Optimal placement bounds for arbitrary positive sums of paths](Mathproof/TensorGeometry/PathTilt.lean). Let $P(t)=\sum_i a_i^t b_i^{1-t}$ for positive wire dimensions. Lean proves the optimal label count $Q_n$ of the expanded powers satisfies $Q_n\le P(s)^n$ for every $s\in[0,1]$, and a single placement $t$ and constant $V\ge0$ satisfy $P(t)^n\le 2\exp(\sqrt{2nV+1}) Q_n$ for every $n$. No reflection symmetry is required.
<!-- tensor-geometry-pathtilt:end -->


<!-- tensor-geometry-extremalthreetests:start -->
- [A shifted slice bound for three-party additive tests](Mathproof/TensorGeometry/ExtremalThreeTests.lean). Suppose $n$ additive tests over a field all give nonzero scores exactly on triples of equal labels. Lean bounds their label count by the sum, over $s=0,1,2$, of the numbers of subsets $S$ of tests satisfying $3|S|+s\le n$.
<!-- tensor-geometry-extremalthreetests:end -->


<!-- special-linear-tensor-transport-aligned:start -->
- [When polynomial preprocessing cannot expose the determinant](SpecialLinearTensorTransport/Aligned.md) — Near-full row support with aligned residues is necessary for orbit tests with simultaneous special-linear lifts, even for adaptive queries. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-aligned:end -->


<!-- special-linear-tensor-transport-orbitseed:start -->
- [A mixed exterior flattening and a finite-field corank law](SpecialLinearTensorTransport/OrbitSeed.md) — One-query reduction for new rectangular formats with independent uniform entries, and total variation estimates for random blow-ups. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-orbitseed:end -->


<!-- uniform-decompositions-of-even-order-group-tensors:start -->
- [Simultaneous decomposition of group tensors](GroupPairTensor/GroupPairTensor.lean). For every finite group of even order $n$ and every commutative coefficient ring, a fixed family of $3n^2/4$ products $A_i(x)B_i(y)$ spans all functions $f(xy)$. For $d$ ordered pairs, the same construction uses $(3n^2/4)^d$ products even when the output depends jointly on all pair products. This Lean proof uses an involution and works in characteristic two. Inspired by the [Alexeev, Forbes and Tsimerman group tensor question](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/alexeev-1102.0072-nonabelian-grouptensor).
<!-- uniform-decompositions-of-even-order-group-tensors:end -->


<!-- tensor-geometry-extremalamplification:start -->
- [An exponential bound for three-party additive equality tests](Mathproof/TensorGeometry/ExtremalAmplification.lean). If $n$ additive tests over a field identify equality of $N$ labels at three sites, Lean proves $4^n N^3\le 27^n$. Tensor powers remove the constant factor, and the result applies to binary tricolored sum-free sets.
<!-- tensor-geometry-extremalamplification:end -->


<!-- tensor-geometry-pathcapacity:start -->
- [The exact asymptotic capacity of a finite sum of paths](Mathproof/TensorGeometry/PathCapacity.lean). For positive dimensions $a_i,b_i$, Lean proves the optimal shared-label counts in expanded powers satisfy $\lim_{n\to\infty} Q_n^{1/n}=\min_{0\le t\le1}\sum_i a_i^t b_i^{1-t}$. The proof covers endpoint minimizers.
<!-- tensor-geometry-pathcapacity:end -->


<!-- tensor-geometry-networkcuts:start -->
- [An exact cut test for line placements of shared labels](Mathproof/TensorGeometry/NetworkCuts.lean). For finitely many nonempty finite hyperedges with real signed weights, the weighted sum of spans is nonnegative for every line placement exactly when all binary cuts have nonnegative crossing weight. Lean proves the integral identity and extracts a violating threshold from any negative placement.
<!-- tensor-geometry-networkcuts:end -->


<!-- a-single-universal-quadratic-map-on-arithmetic-progressions:start -->
- [A single universal integral quadratic map](ManinUniversalLine/ManinUniversalLine.lean). Fix the map and the target line once. Every recursively enumerable set of natural numbers occurs along an arithmetic progression $2^e(2n+1)$ of that line. Membership is complete under injective computable reductions. For every input, all multiples of its target from 2 onward are attainable. The proof combines the [fixed map construction](ManinFixedImage/ManinFixedImage.lean) with the power-of-two coding in the [Allender, Buhrman and Koucký target](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/allender-tr04-044-dtt-rc-decidable). Lean 4.33 with `Mathproof.ManinFixedImage`.
<!-- a-single-universal-quadratic-map-on-arithmetic-progressions:end -->


<!-- tensor-geometry-arithmeticbinarytriangle:start -->
- [Exact modular copying capacity of three binary wires](Mathproof/TensorGeometry/ArithmeticBinaryTriangle.lean). For three binary edges of a triangle, integral local maps and arbitrary corrections by multiples of any modulus $q>1$, Lean proves the least squared residual for copying $n$ labels is $\max(n-2,0)$. The exact capacity is 2, while every one-site cut permits 4.
<!-- tensor-geometry-arithmeticbinarytriangle:end -->


<!-- undecidable-connectivity-of-integer-zeros-of-degree-at-most-five:start -->
- [Unit connectivity of integer zeros in degree at most five](ManinQuintic/ManinQuintic.lean). A single polynomial encodes the connectivity of a Manin system under unit moves. Its integer zero set is connected for solvable inputs and has infinitely many components otherwise. The two cases are undecidable on the system presentation when the reduced adjoint center has an integer character. This extends [unit moves between feasible assignments](ManinUnitEdits/ManinUnitEdits.lean) to a zero set without inequalities. Lean 4.33 with `Mathproof.ManinUnitEdits`.
<!-- undecidable-connectivity-of-integer-zeros-of-degree-at-most-five:end -->


<!-- tensor-geometry-extremalprices:start -->
- [A weighted bound on three-site label extraction](Mathproof/TensorGeometry/ExtremalPrices.lean). Give each site nonnegative integer weights summing to at most $W$. If every supported triple has product of weights at least $d$, then $dN^3\le W^3$ for any extraction of equality on $N$ labels by local linear maps. Lean verifies the argument over arbitrary fields.
<!-- tensor-geometry-extremalprices:end -->


<!-- tensor-geometry-jointcapacity:start -->
- [A criterion for strict amplification in joint label extraction](Mathproof/TensorGeometry/JointCapacity.lean). For two finite nonempty sums of paths with positive dimensions, Lean proves the joint asymptotic rate strictly exceeds the product of the two individual rates exactly when their sets of optimal line placements are disjoint.
<!-- tensor-geometry-jointcapacity:end -->


<!-- special-linear-tensor-transport-defect:start -->
- [Matching random summands over arbitrary fixed fields](SpecialLinearTensorTransport/Defect.md) — Deterministic oracle-free comparison at logarithmic excess and a reduction to listing low-rank contractions at linear excess. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-defect:end -->


<!-- special-linear-tensor-transport-smooth:start -->
- [Full special-linear difficulty at minimum border rank](SpecialLinearTensorTransport/Smooth.md) — The unrestricted reduction is equivalent to its restriction to smoothable local multiplication tensors with explicit split degenerations and pure-power slice determinants. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-smooth:end -->


<!-- tensor-geometry-networkprojection:start -->
- [Binary cuts characterize Euclidean wire inequalities](Mathproof/TensorGeometry/NetworkProjection.lean). A signed sum of wire lengths is nonnegative at all placements in a fixed nonzero finite-dimensional real inner product space exactly when every binary cut has nonnegative weight. Lean proves a violating placement admits a violating hyperplane cut.
<!-- tensor-geometry-networkprojection:end -->


<!-- tensor-geometry-extremalternary:start -->
- [A weighted bound for ternary sunflower-free words](Mathproof/TensorGeometry/ExtremalTernary.lean). If a family of $N$ ternary words of length $n$ contains no three distinct words whose letters are all equal or all distinct at every coordinate, then $136048896^n N^3\le 1417^{3n}$. Lean also proves the tricolored zero-sum matching version.
<!-- tensor-geometry-extremalternary:end -->


<!-- special-linear-tensor-transport-reflection:start -->
- [Finding hidden reflections by deleting one label direction](SpecialLinearTensorTransport/Reflection.md) — A polynomial adjoint test and deterministic recovery of comparisons for a reflected high-rank cube family over fixed finite fields. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-reflection:end -->


<!-- tensor-geometry-arithmeticmonomial:start -->
- [A precision threshold for monomial copying on a binary triangle](Mathproof/TensorGeometry/ArithmeticMonomial.lean). Suppose each local output row reads one pair of wire bits with an integral weight, and the whole tensor is divided by $D>0$. For copying three labels with corrections by multiples of $q>1$, Lean proves the minimum squared error is zero if $q\mid D^2$ and $1/D^2$ otherwise.
<!-- tensor-geometry-arithmeticmonomial:end -->


<!-- the-exact-size-of-coset-block-decompositions:start -->
- [Optimal decompositions on coset pairs](CosetTensor/CosetTensor.lean). Let $H$ be an abelian subgroup of a finite group $G$ and let the field contain a primitive root of unity of order equal to the exponent of $H$. On each pair of cosets, exactly $|H|$ fixed products of scalar functions are needed to span every output $f(xy)$. Combining the blocks gives $|G|^2/|H|$ products without requiring normality. The lower bound applies to separate blocks. This Lean proof develops the [group tensor construction](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/alexeev-1102.0072-nonabelian-grouptensor).
<!-- the-exact-size-of-coset-block-decompositions:end -->


<!-- rigidity-at-the-dimension-bound-for-group-multiplication:start -->
- [Rigidity at the dimension bound](GroupProductRigidity/GroupProductRigidity.lean). For a finite group $G$, exactly $|G|$ products of two scalar functions can span all functions of $xy$ over a field if and only if the field supports $|G|$ distinct scalar characters. Every term in such a decomposition is a nonzero multiple of a character of $xy$. This forces commutativity and excludes positive characteristics dividing the group order. The Lean argument connects [group tensors](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/alexeev-1102.0072-nonabelian-grouptensor) to the [modular group algebra question](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/pospelov-1003.4679-modular-group-algebra-rank).
<!-- rigidity-at-the-dimension-bound-for-group-multiplication:end -->


<!-- tensor-geometry-networkdirectsum:start -->
- [Strict separation of planar, line and cut prices for a direct sum](Mathproof/TensorGeometry/NetworkDirectSum.lean). Give each edge of a triangle one wire of dimension $q>1$ and take their direct sum, with multiplicity $m$ on the first summand. Lean minimizes the normalized price over triangle shapes. For $1\le m<q$ the planar, line and cut minima satisfy $3(q^2m)^{1/3}<q+2\sqrt{qm}<2q+m$. For $m\ge q$ all three equal $2q+m$.
<!-- tensor-geometry-networkdirectsum:end -->


<!-- fixed-quadratic-cones-with-variable-primitive-markings:start -->
- [A fixed cone with varying primitive markings](ManinFixedMarks/ManinFixedMarks.lean). For every recursively enumerable set $R$ there is one homogeneous integral quadratic system. On its integer solutions the linear functional $(1+n^2)a-2nt+u$ takes every integer value if $n\in R$ and every value except $\pm1$ otherwise. Each functional is surjective on the ambient lattice. This proves the arithmetic realization using the [marked sphere selector](ManinExtensionProgram/SharpSixRetractions.md) and the [fixed quadratic map](ManinFixedImage/ManinFixedImage.lean). Lean 4.33 with `Mathproof.ManinFixedImage`.
<!-- fixed-quadratic-cones-with-variable-primitive-markings:end -->


<!-- simultaneous-residue-classes-for-a-universal-quadratic-image:start -->
- [Simultaneous residue classes in a universal quadratic image](ManinResiduePrograms/ManinResiduePrograms.lean). For each odd modulus, uniformly recursively enumerable predicates can be assigned independently to its residue classes. One common step and a starting point per residue realize all of them along the same fixed line, at arbitrarily high powers of two. The construction uses the recursion theorem to select the predicate by the actual residue. Lean 4.33 with [ManinUniversalLine](ManinUniversalLine/ManinUniversalLine.lean).
<!-- simultaneous-residue-classes-for-a-universal-quadratic-image:end -->


<!-- the-exact-unit-edit-distance-from-minimum-witness-size:start -->
- [Exact distance and witness size](ManinEditDistance/ManinEditDistance.lean). For every solvable Manin system, the shortest path between the two prescribed solutions has length $2+2m$, where $m$ is the minimum sum of absolute values of the witness coordinates. For every move budget the proof gives an equivalent bounded witness test. Lean 4.33 with [ManinUnitEdits](ManinUnitEdits/ManinUnitEdits.lean).
<!-- the-exact-unit-edit-distance-from-minimum-witness-size:end -->


<!-- special-linear-tensor-transport-frobenius:start -->
- [Frobenius multiplication tensors and the diagonal pieces of the radical filtration](SpecialLinearTensorTransport/Frobenius.md) — Polynomial reduction for all commutative Frobenius multiplication tensors in characteristic two and for small diagonal pieces in odd characteristic. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-frobenius:end -->


<!-- tensor-geometry-extremaldescent:start -->
- [A cyclic descent filter for sunflower-free words](Mathproof/TensorGeometry/ExtremalDescent.lean). For $D\ge3$ letters and $N$ length-$n$ words avoiding three-petal sunflowers, Lean verifies $4^n N^3\le (27(D-1)^2)^n$. A directed three-site filter recovers the Naslund–Sawin bound.
<!-- tensor-geometry-extremaldescent:end -->


<!-- tensor-geometry-balancedactivation:start -->
- [Unbounded amplification with equal site dimensions](Mathproof/TensorGeometry/BalancedActivation.lean). For every $M$, Lean constructs a positive sum of paths and its reflection with identical site dimensions and the same standalone rate $r>0$. Their joint shared-label rate exceeds $Mr^2$. The construction uses one balancing block and a placement at $2/5$.
<!-- tensor-geometry-balancedactivation:end -->


<!-- tensor-geometry-arithmeticedgetriangle:start -->
- [The mixed-product divisor for three singular edge matrices](Mathproof/TensorGeometry/ArithmeticEdgeTriangle.lean). For singular integer $3\times3$ matrices $X,Y,Z$, any common divisor of the 24 mixed products $X_{ij}Y_{jk}Z_{ki}$ divides the product of the three diagonal terms. Lean proves the corresponding three-label copying error at denominator $D>0$ is zero exactly when $q\mid D^2$ and is $1/D^2$ otherwise for modulus $q>1$.
<!-- tensor-geometry-arithmeticedgetriangle:end -->


<!-- special-linear-tensor-transport-jointlaw:start -->
- [Recovering comparisons of independent-entry tensors by differentiating a blow-up](SpecialLinearTensorTransport/JointLaw.md) — Deterministic polynomial recovery without an oracle on independent uniform rectangular tensors over the field of four elements in a large-size regime. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-jointlaw:end -->


<!-- re-complete-unit-reachability-on-one-fixed-sextic:start -->
- [Unit reachability on a fixed sextic](ManinFixedEdits/ManinFixedEdits.lean). For each recursively enumerable set, a single nonnegative polynomial of degree at most six encodes membership by paths between two affine families of integer zeros. Each step changes one coordinate by one. One such polynomial has a many-one complete reachability predicate. Lean 4.33 with [ManinUnitEdits](ManinUnitEdits/ManinUnitEdits.lean) and [ManinFixedImage](ManinFixedImage/ManinFixedImage.lean).
<!-- re-complete-unit-reachability-on-one-fixed-sextic:end -->


<!-- tensor-geometry-extremalprimepower:start -->
- [Weighted tricolored sum-free bounds for abelian prime-power groups](Mathproof/TensorGeometry/ExtremalPrimePower.lean). For a product of cyclic groups of orders $p^{k_i}$, Lean proves a tricolored zero-sum matching bound using a separate geometric weight for each coordinate. The proof expands binomial filters in characteristic $p$ and applies the three-site support inequality.
<!-- tensor-geometry-extremalprimepower:end -->


<!-- tensor-geometry-networkprogressions:start -->
- [A progression criterion for triangle label extraction](Mathproof/TensorGeometry/NetworkProgressions.lean). The origin-and-step construction on three wires extracts a diagonal precisely when the step set has no nontrivial three-term arithmetic progression. Lean proves the equivalence for additive cancellative commutative monoids and applies the Behrend bound to cyclic wires of size $2n+1$.
<!-- tensor-geometry-networkprogressions:end -->


<!-- universal-consecutive-blocks-in-one-quadratic-image:start -->
- [Universal consecutive blocks in one quadratic image](ManinSquareBlocks/ManinSquareBlocks.lean). For every positive width $m$ and uniformly enumerable array $R(r,n)$ one can choose a positive multiple $b$ of $m$ so that membership at $(b(2n+1))^2+r$ equals $R(r,n)$ for all $r<m$. The integral quadratic map and affine target line are fixed before the width or array is given. All multiples of each selected target by integers at least two are represented. Lean 4.33 with [ManinUniversalLine](ManinUniversalLine/ManinUniversalLine.lean).
<!-- universal-consecutive-blocks-in-one-quadratic-image:end -->


<!-- manin-arithmetic-readings:start -->
- **Bilinear arithmetic and the Manin programme** — [Rank two, tropical feasibility and sparse recovery](ManinArithmetic/FormsAndValuations.md) · [One exceptional denominator and map extension](ManinArithmetic/OneDenominator.md) · [One congruence on a fixed rational variety](ManinArithmetic/FixedOpen.md) · [Identical local models](ManinArithmetic/IdenticalLocalModels.md). Written proofs.
<!-- manin-arithmetic-readings:end -->


<!-- special-linear-tensor-transport-twosocle:start -->
- [A two-dimensional socle already retains the full determinant problem](SpecialLinearTensorTransport/TwoSocle.md) — Minimum border rank with the third maximum contraction rank within any fixed positive power of full, and a positive characteristic-two endpoint at full contraction ranks. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-twosocle:end -->


<!-- tensor-geometry-extremalboolean:start -->
- [Weighted Boolean diagonal tests at three sites](Mathproof/TensorGeometry/ExtremalBoolean.lean). Suppose three-party Boolean tests identify equality of $N$ labels and their total weighted degree is at most $D=\sum_v d_v$. Lean proves $N^3(ab^2)^D\le (\prod_v (a^{d_v}+b^{d_v}))^3$ for nonnegative integers $a\le b$, allowing variables to recur across tests.
<!-- tensor-geometry-extremalboolean:end -->


<!-- tensor-geometry-networkblocks:start -->
- [Two-sided extraction bounds for sums of triangle tensors](Mathproof/TensorGeometry/NetworkBlocks.lean). For $B$ blocks with common product of edge dimensions $d>0$, Lean bounds every field-linear shared-label extraction by $Bd^{2/3}$. From any $k$ blocks with every edge dimension at least $2n+1$, a progression-free set of size $R(n)$ yields $k(2n+1)R(n)$ labels.
<!-- tensor-geometry-networkblocks:end -->


<!-- manin-undecidability-for-every-nonempty-multiplication-table:start -->
- [An integer character from a rank-one slice](ManinScalarSlice/ManinScalarSlice.lean). If a scalar projection of an integral bilinear map is nonzero and its two-by-two minors vanish, the adjoint ring has an integer character. The same criterion on the reduced map yields undecidability for Manin systems. Applied to total mass, this proves undecidability for the convolution tensor of every nonempty finite multiplication table, including nonassociative tables without an identity. Lean 4.33 with `Mathproof.ManinKPFinal`.
<!-- manin-undecidability-for-every-nonempty-multiplication-table:end -->


<!-- tensor-geometry-arithmeticdoubletriangle:start -->
- [Exact monomial copying capacity of two binary triangles](Mathproof/TensorGeometry/ArithmeticDoubleTriangle.lean). Two copies with joint monomial integral maps share nine labels, compared with four by independent copying. For arbitrary modulus $q>1$, Lean verifies an explicit nine-label code and proves the minimum squared residual for $n$ labels in this model is $\max(n-9,0)$.
<!-- tensor-geometry-arithmeticdoubletriangle:end -->


<!-- tensor-geometry-extremalquadratic:start -->
- [Tricolored matchings for binary laws with bilinear corrections](Mathproof/TensorGeometry/ExtremalQuadratic.lean). Lean proves a weighted bound for filtered binary products. For the $n$-fold product of the binary Heisenberg group, a tricolored matching of size $N$ satisfies $320^{4n}N^3\le 15041^{3n}$.
<!-- tensor-geometry-extremalquadratic:end -->


<!-- special-linear-tensor-transport-lowproduct:start -->
- [Determinants near minimum rank of local multiplication](SpecialLinearTensorTransport/LowProduct.md) — Randomized reduction at logarithmic excess over twice the side minus one, with unrestricted difficulty at arbitrarily small fixed positive power excess. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-lowproduct:end -->


<!-- special-linear-tensor-transport-sign:start -->
- [Orientation from orthogonal marginals and a single quadratic relation](SpecialLinearTensorTransport/Sign.md) — Polynomial expected cost in odd characteristic on uniform symmetric or alternating cubics, symmetric quartics, and a family of raw Gorenstein algebras. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-sign:end -->


<!-- one-homogeneous-quartic-for-all-marked-degree-spectra:start -->
- [One homogeneous quartic for all marked degree spectra](ManinMarkedQuartic/ManinMarkedQuartic.lean). Fix one nonnegative integral quartic form $F$ and a family of primitive linear forms $L_j$. For every recursively enumerable set $R$ there is an exponent $e$ such that on the integer zeros of $F$, the values of $L_{2^e(2n+1)}$ are all integers if $n\in R$ and all except $\pm1$ otherwise. The proof expands the [marked quadratic cone](ManinFixedMarks/ManinFixedMarks.lean) in integral bases and uses the [universal progression](ManinUniversalLine/ManinUniversalLine.lean). Lean 4.33.
<!-- one-homogeneous-quartic-for-all-marked-degree-spectra:end -->


<!-- complete-unit-reachability-on-a-polynomial-graph:start -->
- [Complete unit reachability on a polynomial graph](ManinGraphEdits/ManinGraphEdits.lean). A single polynomial of degree at most five defines the graph of an everywhere-defined integer function. On that graph, deciding whether two specified vertices can be joined by unit steps is many-one complete for recursively enumerable predicates. The proof classifies every pair of marked vertices using two coordinates that are invariant along walks. Lean 4.33 with [ManinFixedEdits](ManinFixedEdits/ManinFixedEdits.lean) and [ManinQuintic](ManinQuintic/ManinQuintic.lean).
<!-- complete-unit-reachability-on-a-polynomial-graph:end -->


<!-- unit-paths-for-independent-quadratic-product-cells:start -->
- [Writing products by unit steps](ManinProductEdit/ManinProductEdit.lean). The equation $xy-z+(z+h)(y+w)=0$ allows a path from zero to $(x,y,xy,-xy,-y)$ for any integers $x,y$. Steps change one coordinate by one. The proof extends to any finite array of independent equations, so all the products in a gate system can be prepared before imposing linear wiring constraints. Lean 4.33.
<!-- unit-paths-for-independent-quadratic-product-cells:end -->


<!-- tensor-geometry-extremalunitriangular:start -->
- [Multiplicative matchings in binary unitriangular groups](Mathproof/TensorGeometry/ExtremalUnitriangular.lean). Lean bounds tricolored multiplicative matchings for every monotone integer placement of the ordered matrix indices. Each strict upper entry contributes according to the distance between its indices.
<!-- tensor-geometry-extremalunitriangular:end -->


<!-- tensor-geometry-networkpowers:start -->
- [Diagonal extraction from powers of a three-wire sum](Mathproof/TensorGeometry/NetworkPowers.lean). For $3k$ copies expanded into triangle blocks, Lean bounds extraction size by $(27q^2)^k$ and constructs extractions of size at least $27^k(2n+1)R(n)/(k+1)^6$ whenever $2n+1\le q^k$, with $R$ the progression-free set maximum.
<!-- tensor-geometry-networkpowers:end -->


<!-- manin-undecidability-for-weighted-rectangular-matrix-products:start -->
- [Weighted rectangular matrix products in Manin systems](ManinCompressedSlice/ManinCompressedSlice.lean). A scalar output may have rank one only after precomposition by one side of an adjoint. This still gives an integer character on the reduced adjoint center. Applied to $C_{ik}=\sum_j w_{ijk} A_{ij}B_{jk}$ it yields undecidability of the integral system problem whenever any integer weight is nonzero. This includes ordinary rectangular multiplication in all positive dimensions. Lean 4.33 with [ManinScalarSlice](ManinScalarSlice/ManinScalarSlice.lean).
<!-- manin-undecidability-for-weighted-rectangular-matrix-products:end -->


<!-- large-agreement-and-disagreement-intervals-for-one-quadratic-image:start -->
- [Local agreement and disagreement with every computable prediction](ManinRobustIntervals/ManinRobustIntervals.lean). One fixed quadratic image agrees with every recursively enumerable predicate on arbitrarily long multiplicative intervals. For every computable predictor and positive integers $c,p$, each sufficiently late $[n,n^{1+1/p}]$ contains an interval $[b,(c+1)b]$ of complete agreement and another of complete disagreement. This adapts the [robust simulation question](https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/fortnow-1012.2034-linear-robust-simulations) to [ManinUniversalLine](ManinUniversalLine/ManinUniversalLine.lean). Lean 4.33.
<!-- large-agreement-and-disagreement-intervals-for-one-quadratic-image:end -->


<!-- special-linear-tensor-transport-derivative:start -->
- [Comparison search over all finite fields by an alternating form on endomorphisms](SpecialLinearTensorTransport/Derivative.md) — Always-correct comparison and counting without an oracle in expected polynomial time for independent-entry rectangular models with specified parity conditions. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-derivative:end -->


<!-- tensor-geometry-pathprobes:start -->
- [Detecting the full order of placement curves with single paths](Mathproof/TensorGeometry/PathProbes.lean). For two finite sums of paths with positive dimensions, Lean proves pointwise comparison of their placement prices is equivalent to comparing their asymptotic extraction rates after adjoining every single path of positive integer dimensions.
<!-- tensor-geometry-pathprobes:end -->


<!-- tensor-geometry-extremalcut:start -->
- [A uniform bound for unitriangular matchings](Mathproof/TensorGeometry/ExtremalCut.lean). For a tricolored multiplicative matching of size $N$ in the binary unitriangular group of degree $n$, Lean proves $N^6\le 54^{\binom n2}$ using a balanced cut of the indices.
<!-- tensor-geometry-extremalcut:end -->


<!-- special-linear-tensor-transport-kernellist:start -->
- [Almost perfect product pairings from a short list of kernels](SpecialLinearTensorTransport/KernelList.md) — Deterministic reduction in characteristic two for minimum border rank with two invertible contractions and logarithmic rational deficit or bounded geometric deficit in the third. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-kernellist:end -->


<!-- the-computability-classification-of-boolean-windows-in-one-quadratic-image:start -->
- [Boolean queries on consecutive targets](ManinBooleanWindows/ManinBooleanWindows.lean). Fix one integral quadratic map and a target line. Apply any Boolean function to membership at a finite window of consecutive positions, starting at multiples of any fixed positive stride. The resulting predicate is recursively enumerable exactly for monotone functions, co-enumerable exactly for antitone functions and computable exactly for constant functions. Every nonconstant monotone case is one-one complete. Lean 4.33 with [ManinSquareBlocks](ManinSquareBlocks/ManinSquareBlocks.lean).
<!-- the-computability-classification-of-boolean-windows-in-one-quadratic-image:end -->


<!-- tensor-geometry-networkcapacity:start -->
- [Exact growth of diagonal extraction for the symmetric three-wire sum](Mathproof/TensorGeometry/NetworkCapacity.lean). Over every field and for $q\ge2$, Lean proves the optimal extraction size from $3k$ factors expanded into triangle blocks has $3k$-th root tending to $3q^{2/3}$. This realizes the equilateral placement value.
<!-- tensor-geometry-networkcapacity:end -->


<!-- marked-degree-spectra-for-symmetric-integral-triple-products:start -->
- [Symmetric triple products for the marked cone](ManinTripleProduct/ManinTripleProduct.lean). A bilinear system on a lattice gives an integral symmetric trilinear form on the lattice plus the dual of its output. All values are divisible by six, and the proof checks both congruences used in the [six-dimensional construction](ManinExtensionProgram/SharpSixRetractions.md). Projection of the square-zero classes gives precisely the solutions of the system. For one fixed form this yields the universal marked degree spectrum. Lean 4.33 with [ManinFixedMarks](ManinFixedMarks/ManinFixedMarks.lean) and [ManinUniversalLine](ManinUniversalLine/ManinUniversalLine.lean).
<!-- marked-degree-spectra-for-symmetric-integral-triple-products:end -->


<!-- manin-undecidability-by-restriction-to-an-output-subgroup:start -->
- [Restricting a tensor by an output subgroup](ManinOutputRestriction/ManinOutputRestriction.lean). Restrict the left input to vectors whose image lies in a chosen subgroup for every right input. A rank-one scalar projection on this restriction gives an integer character and undecidability for the original Manin system problem. The proof covers weighted partial dot products with an extra output detecting the omitted coordinate, including rectangular Kronecker pencils of every positive width. Lean 4.33 with [ManinScalarSlice](ManinScalarSlice/ManinScalarSlice.lean).
<!-- manin-undecidability-by-restriction-to-an-output-subgroup:end -->


<!-- tensor-geometry-arithmeticsquare:start -->
- [Exact modular copying capacity of a square of rank-two edges](Mathproof/TensorGeometry/ArithmeticSquare.lean). For cyclic products of four integral edge matrices of rank at most two, Lean proves that exact modular copying after division by $D$ is possible precisely for at most two labels, for every $D>0$ and modulus $q>1$.
<!-- tensor-geometry-arithmeticsquare:end -->


<!-- tensor-geometry-extremaltags:start -->
- [Binary polynomial tests selected by tags](Mathproof/TensorGeometry/ExtremalTags.lean). For three sites with $r$ tags and $m$ bits each, Lean proves $N^3 4^m\le(r3^m)^3$ when the tag triple selects polynomial tests of total degree at most $m$ that accept precisely equal labels.
<!-- tensor-geometry-extremaltags:end -->


<!-- tensor-geometry-pathrecovery:start -->
- [What path probe rates determine](Mathproof/TensorGeometry/PathRecovery.lean). Lean proves that all single-path probes give identical asymptotic rates for two path sums exactly when, at every left-to-right dimension ratio, the total right dimension agrees.
<!-- tensor-geometry-pathrecovery:end -->


<!-- complete-unit-reachability-on-a-fixed-nonnegative-quartic:start -->
- [Unit reachability on a fixed nonnegative quartic](ManinQuarticEdits/ManinQuarticEdits.lean). Every recursively enumerable set is realized by unit paths between two affine families of zeros of one nonnegative polynomial of degree at most four. In particular, a fixed polynomial suffices for a many-one complete predicate. The construction keeps [product equations](ManinProductEdit/ManinProductEdit.lean) active throughout a walk and tests only linear constraints between the two sheets of [ManinFixedEdits](ManinFixedEdits/ManinFixedEdits.lean). Lean 4.33.
<!-- complete-unit-reachability-on-a-fixed-nonnegative-quartic:end -->


<!-- coherent-degree-one-solutions-at-all-finite-moduli:start -->
- [Compatible degree-one solutions at all finite moduli](ManinCompatibleMarks/ManinCompatibleMarks.lean). Two integral solutions of degrees two and three suffice to construct a compatible family of degree-one solutions modulo every positive integer. Each representative has degree exactly one and a quadratic error divisible by its modulus. This proves the finite congruence assertion for the [marked cone](ManinFixedMarks/ManinFixedMarks.lean), including inputs with no integral degree-one solution. Lean 4.33.
<!-- coherent-degree-one-solutions-at-all-finite-moduli:end -->


<!-- integrality-from-two-pell-equations-and-three-auxiliary-constraints:start -->
- [An integrality test in imaginary quadratic orders](ManinImaginaryPell/ManinImaginaryPell.lean). In $\mathbb Z[\sqrt d]$ for every negative integer $d$, both coordinates of any solution to $X^2-3Y^2=1$ lie in $\mathbb Z$. Two such equations and three auxiliary constraints force a designated element to lie in $\mathbb Z$. This proves the soundness direction of a Diophantine test used in the Manin program. Lean 4.33.
<!-- integrality-from-two-pell-equations-and-three-auxiliary-constraints:end -->


<!-- tensor-geometry-extremalaffine:start -->
- [Tricolored matchings in group extensions with elementary abelian kernel](Mathproof/TensorGeometry/ExtremalAffine.lean). For a group with quotient of order $r$ and kernel isomorphic to the additive group of $\mathbb F_2^m$, Lean proves $4^m N^3\le (r 3^m)^3$ for every tricolored multiplicative matching of size $N$, including nonsplit extensions.
<!-- tensor-geometry-extremalaffine:end -->


<!-- tensor-geometry-pathreversal:start -->
- [Unbounded single-copy reversals of asymptotic probe order](Mathproof/TensorGeometry/PathReversal.lean). Lean constructs two path sums with equal endpoint dimensions and standalone rates. Every single-path probe weakly favors the second asymptotically, while the first beats the second by any prescribed factor on one copy.
<!-- tensor-geometry-pathreversal:end -->


<!-- the-exact-parity-obstruction-for-common-marked-degrees:start -->
- [A parity obstruction for simultaneous markings](ManinMarkParity/ManinMarkParity.lean). For the [marked cone](ManinFixedMarks/ManinFixedMarks.lean) without the extra square, the projection of the integral span of solutions onto $(a,t,u,w)$ is precisely the index-two lattice $u\equiv t\pmod 2$. A common degree for all markings occurs in this span exactly when it is even. Agreement at marks zero, one and two already forces both parity and agreement at every mark. Lean 4.33.
<!-- the-exact-parity-obstruction-for-common-marked-degrees:end -->


<!-- tensor-geometry-arithmeticcycle:start -->
- [Exact modular sharing on long cycles](Mathproof/TensorGeometry/ArithmeticCycle.lean). For cycles of length at least $(r+1)!$ with integral edge matrices of rank at most $r$, Lean proves exact copying in the edge product model after division by $D$ is possible precisely for at most $r$ labels, for all $D>0$ and moduli $q>1$.
<!-- tensor-geometry-arithmeticcycle:end -->


<!-- special-linear-tensor-transport-spin:start -->
- [Orthogonal orientation survives all three invertible contractions](SpecialLinearTensorTransport/Spin.md) — Equivalence over odd fields between orientation of tensor systems and determinant tests on smoothable local Gorenstein multiplication tensors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-spin:end -->


<!-- complete-unit-reachability-on-a-quartic-graph-with-unit-partial-derivative:start -->
- [Complete unit reachability on a quartic graph](ManinQuarticGraph/ManinQuarticGraph.lean). A polynomial of degree at most four defines an everywhere-defined graph with a partial derivative identically one. Its prescribed unit-step reachability predicate is many-one complete for recursively enumerable sets. The transformation preserves paths between all original zeros by locking two coordinates through parity. Lean 4.33 with [ManinQuarticEdits](ManinQuarticEdits/ManinQuarticEdits.lean) and [ManinGraphEdits](ManinGraphEdits/ManinGraphEdits.lean).
<!-- complete-unit-reachability-on-a-quartic-graph-with-unit-partial-derivative:end -->


<!-- tensor-geometry-networkcover:start -->
- [When coordinate packing reaches the triangle block bound](Mathproof/TensorGeometry/NetworkCover.lean). Lean bounds arbitrary linear extraction from triangle blocks by $\sum_i\min(a_i b_i,b_i c_i,c_i a_i)$. Blockwise coordinate packing reaches this bound exactly when each block has a side at least the product of its other sides.
<!-- tensor-geometry-networkcover:end -->


<!-- special-linear-tensor-transport-parity:start -->
- [Removing the parity conditions by a cubic partial trace](SpecialLinearTensorTransport/Parity.md) — All fixed fields and parities in the independent-entry rectangular regimes, via generation of a full matrix algebra from one partial trace. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-parity:end -->


<!-- one-extra-square-removes-the-obstruction-to-a-common-degree-one-combination:start -->
- [An extra square for a common degree-one combination](ManinExtraSquare/ManinExtraSquare.lean). Replacing $au=t^2$ by $au=t^2+s^2$ preserves every individual marked degree spectrum. A signed sum of four solutions now evaluates to one at every mark, overcoming the [parity obstruction](ManinMarkParity/ManinMarkParity.lean) for the smaller system. This is the lattice calculation used in the [suspension argument](ManinExtensionProgram/SharpSixRetractions.md). Lean 4.33 with [ManinTripleProduct](ManinTripleProduct/ManinTripleProduct.lean).
<!-- one-extra-square-removes-the-obstruction-to-a-common-degree-one-combination:end -->


<!-- simultaneous-testing-by-unit-moves-with-boolean-selectors:start -->
- [Checking simultaneous equations by unit moves](ManinSelectorEdit/ManinSelectorEdit.lean). For integer tests whose sum vanishes identically, use one selector per test. If mixed selector states prevent changes to the data, a path between the all-off and all-on endpoints exists precisely when all tests pass at one common assignment. The proof derives Boolean behavior along the path from the integer equation. Lean 4.33 with [ManinProductEdit](ManinProductEdit/ManinProductEdit.lean).
<!-- simultaneous-testing-by-unit-moves-with-boolean-selectors:end -->


<!-- tensor-geometry-extremaldegeneration:start -->
- [A support weight bound for polynomial degenerations](Mathproof/TensorGeometry/ExtremalDegeneration.lean). For polynomial local maps extracting an $N$-label diagonal at leading order over any field, Lean proves $dN^3\le W^3$ if each site has total weight at most $W$ and every support triple has weight product at least $d$.
<!-- tensor-geometry-extremaldegeneration:end -->


<!-- failure-of-compressed-rank-one-tests-on-kronecker-pencils:start -->
- [Separating two Manin criteria on Kronecker pencils](ManinPencilSeparation/ManinPencilSeparation.lean). Every adjoint acts on the right by a scalar. In width at least two no adjoint compression has a rank-one scalar output. These pencils nevertheless have undecidable integral system problems by [restriction to an output subgroup](ManinOutputRestriction/ManinOutputRestriction.lean). Lean 4.33.
<!-- failure-of-compressed-rank-one-tests-on-kronecker-pencils:end -->


<!-- special-linear-tensor-transport-seeds:start -->
- [Small matrix tuples inside large local multiplication tensors](SpecialLinearTensorTransport/Seeds.md) — Deterministic comparison and exact counts using small matrix tuples and a propagation to all higher layers of a local algebra. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-seeds:end -->


<!-- tensor-geometry-networkapproximation:start -->
- [Coordinate extraction for triangle blocks with a bounded short edge](Mathproof/TensorGeometry/NetworkApproximation.lean). If each triangle has some edge of dimension at most $D$, Lean constructs coordinate extractions within a factor $8\exp(4\sqrt{\log D})$ of the sum of the cheapest block cuts over every field.
<!-- tensor-geometry-networkapproximation:end -->


<!-- natural-number-witnesses-for-the-two-pell-test:start -->
- [Positive witnesses for the two-Pell test](ManinImaginaryWitness/ManinImaginaryWitness.lean). For every positive modulus a collision of Pell residues produces a nontrivial solution with real coordinate congruent to one. Taking powers then gives witnesses for every natural number in the [integrality test](ManinImaginaryPell/ManinImaginaryPell.lean) over any commutative ring. Lean 4.33 with the Manin analytic lemmas.
<!-- natural-number-witnesses-for-the-two-pell-test:end -->


<!-- special-linear-tensor-transport-prime:start -->
- [A prime extension gives a single exponential in the geometric deficit](SpecialLinearTensorTransport/Prime.md) — An always-correct expected polynomial reduction at logarithmic geometric third-mode deficit in characteristic two, with two invertible contractions and minimum border rank. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-prime:end -->


<!-- linear-checksum-locking-for-simultaneous-equations:start -->
- [A linear checksum for simultaneous tests](ManinChecksumEdit/ManinChecksumEdit.lean). An adjustable checksum freezes every witness coordinate while only some selectors are active, even when the witnesses are unbounded integers. This turns a finite family of integer-valued equations into a unit-path query equivalent to having a common solution. Lean 4.33 with [ManinSelectorEdit](ManinSelectorEdit/ManinSelectorEdit.lean).
<!-- linear-checksum-locking-for-simultaneous-equations:end -->


<!-- integral-and-compatible-local-degrees-on-one-symmetric-cubic:start -->
- [Integral and compatible local degrees on one symmetric cubic](ManinCubicMarks/ManinCubicMarks.lean). For one fixed symmetric integral trilinear form, deciding whether a square-zero vector has degree one at the given mark is complete under injective computable reductions. Every mark has compatible degree-one solutions at all finite moduli. One signed sum of four square-zero vectors has degree one simultaneously at every mark. A linear automorphism transports any mark to any other, with no claim that it preserves the cubic. This combines the [extra square](ManinExtraSquare/ManinExtraSquare.lean) and [compatible solutions](ManinCompatibleMarks/ManinCompatibleMarks.lean) in the algebraic model of [SharpSixRetractions](ManinExtensionProgram/SharpSixRetractions.md). Lean 4.33.
<!-- integral-and-compatible-local-degrees-on-one-symmetric-cubic:end -->


<!-- the-equal-degree-spectrum-for-two-distinct-markings:start -->
- [Equal degrees at two markings](ManinPairedMarks/ManinPairedMarks.lean). On the [marked cone](ManinFixedMarks/ManinFixedMarks.lean), marks $n+s,n-s$ for natural $n$ and nonzero integral $s$ have exactly the common degrees obtained by multiplying the degree spectrum at $n$ by $1+s^2$. For marks $j,k$ with odd sum, the common degrees are precisely the multiples of $4(4+(j-k)^2)$. Lean 4.33.
<!-- the-equal-degree-spectrum-for-two-distinct-markings:end -->


<!-- tensor-geometry-pathuniform:start -->
- [Uniform asymptotic comparison for arbitrary path probes](Mathproof/TensorGeometry/PathUniform.lean). For finite sums of paths with positive wire dimensions, Lean proves that pointwise placement order is equivalent to eventual comparison of extraction from $n$ copies up to $E^n$ for every $E>1$, with a common cutoff for every extra path, even when its dimensions depend on $n$.
<!-- tensor-geometry-pathuniform:end -->


<!-- integer-definability-in-subrings-of-imaginary-quadratic-orders:start -->
- [Integer definability in subrings of imaginary quadratic orders](ManinImaginarySystem/ManinImaginarySystem.lean). For a ring embedded in $\mathbb Z[\sqrt d]$ with $d<0$, integer elements are definable by a finite system of polynomial equations. Differences of two values passing the [Pell test](ManinImaginaryWitness/ManinImaginaryWitness.lean) give exactly the integers. This yields undecidable gate satisfiability when a finite integral basis is given. Lean 4.33 with the Manin system compiler.
<!-- integer-definability-in-subrings-of-imaginary-quadratic-orders:end -->


<!-- complete-unit-reachability-on-a-fixed-cubic-graph:start -->
- [Complete unit reachability on a fixed cubic graph](ManinCubicEdits/ManinCubicEdits.lean). A single integral polynomial of degree at most three defines a graph with one partial derivative identically one. Unit-step reachability between two affine families of integer zeros is many-one complete for recursively enumerable predicates. The construction uses [checksum constraints](ManinChecksumEdit/ManinChecksumEdit.lean) to verify the quadratic gates of [ManinFixedEdits](ManinFixedEdits/ManinFixedEdits.lean) one at a time. Lean 4.33.
<!-- complete-unit-reachability-on-a-fixed-cubic-graph:end -->


<!-- special-linear-tensor-transport-twolayers:start -->
- [Only the first two layers of the dual need small steps](SpecialLinearTensorTransport/TwoLayers.md) — Determinant recovery in characteristic two controlled by the socle and simple types of one cokernel, allowing even linear total deficit. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-twolayers:end -->


<!-- manin-undecidability-from-an-imaginary-quadratic-character:start -->
- [Manin undecidability from an imaginary quadratic character](ManinImaginaryCharacter/ManinImaginaryCharacter.lean). A unital map from the reduced adjoint center into $\mathbb Z[\sqrt d]$ for any negative integer $d$ suffices for undecidability of integral Manin systems. The map can have a proper image. The proof applies [integer definability](ManinImaginarySystem/ManinImaginarySystem.lean) in that image and pulls the problem back through the quotient and the center compiler. Lean 4.33.
<!-- manin-undecidability-from-an-imaginary-quadratic-character:end -->


<!-- special-linear-tensor-transport-aspect:start -->
- [Uniform descent from a rectangular exterior or symmetric kernel](SpecialLinearTensorTransport/Aspect.md) — Search and exact counts in further independent-entry formats, including an offset of one under a specific dimension relation. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-aspect:end -->


<!-- special-linear-tensor-transport-paritygroup:start -->
- [Hidden orthogonal signs with arbitrarily matched occurrences](SpecialLinearTensorTransport/ParityGroup.md) — An exponential query bound when the defining entries are withheld, allowing permutations of occurrences and bounded-order auxiliary tensors. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-paritygroup:end -->


<!-- special-linear-tensor-transport-generators:start -->
- [Counting exterior syzygies by their generators](SpecialLinearTensorTransport/Generators.md) — Deterministic oracle-free comparison on the independent rectangular models for second dimension at least a sufficiently large constant times the first squared. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-generators:end -->


<!-- special-linear-tensor-transport-together:start -->
- [One unresolved matrix action under simultaneous near-minimum rank constraints](SpecialLinearTensorTransport/Together.md) — Full reduction equivalence with two-dimensional socle, a single generic cokernel type, and simultaneous ordinary and border rank bounds for fixed fields of size at least four. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-together:end -->


<!-- special-linear-tensor-transport-maximalweight:start -->
- [A circuit obstruction for simultaneous lifts](SpecialLinearTensorTransport/MaximalWeight.md) — At near-minimum degree, separating two diagonal outputs forces a large perfect matching polynomial in characteristic two and is impossible in odd characteristic. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-maximalweight:end -->


<!-- special-linear-tensor-transport-cubicpads:start -->
- [Two rank bounds force a reflection over three elements](SpecialLinearTensorTransport/CubicPads.md) — For split local algebras of bounded socle dimension over F3, sublinear third deficit and ordinary rank excess little-o of the square root force both signs after one ordinary TI decision. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-cubicpads:end -->


<!-- special-linear-tensor-transport-halfnorm:start -->
- [Cancellation in even residue degree](SpecialLinearTensorTransport/HalfNorm.md) — Extend Prime and TwoLayers to odd characteristic for even residue degree. For arbitrary degrees isolate the common sign with one auxiliary orthogonal map per completed path. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-halfnorm:end -->


<!-- special-linear-tensor-transport-cubeprobe:start -->
- [Deterministic birthday search on independent cubes](SpecialLinearTensorTransport/CubeProbe.md) — For all but an exponentially small fraction of uniform cubes recover all comparisons in time q to the power n/2 plus O of the square root of n in the exponent, uniformly over both bases. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-cubeprobe:end -->


<!-- special-linear-tensor-transport-sparselaw:start -->
- [Sparse derivative laws at smaller aspect ratios](SpecialLinearTensorTransport/SparseLaw.md) — For uniform rectangular sources obtain expected polynomial time from a constant times n to the power 3/2, and at linear scale conditional on a positive-density singularity event. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-sparselaw:end -->


<!-- matchingsynthesisprime:start -->
### Tricolored matchings over prime fields

[Lean proof](Mathproof/MatchingSynthesisPrime.lean) · For any prime field, three tags may jointly choose a system of polynomial equations. If their total weighted degree is at most the sum of the coordinate weights and their common zeros on three lists occur exactly on the diagonal, the matching size satisfies a product bound with a single factor for the tag alphabet. The theorem allows different weights for each coordinate and different equations for each triple of tags.
<!-- matchingsynthesisprime:end -->


<!-- degreesynthesisspan:start -->
### Compatible degrees on integral spans

[Lean proof](Mathproof/DegreeSynthesisSpan.lean) · For any family of diagonal zeros of an integral bilinear map, the linear degrees attained on its span are exactly those admitting compatible modular zeros with representatives in the span of that exact degree. For example, degrees 6, 10 and 15 suffice for degree 1 even though no two are coprime. The representatives may vary with the modulus.
<!-- degreesynthesisspan:end -->


<!-- probesynthesiscatalyst:start -->
### A finite catalyst for strict path price order

[Lean proof](Mathproof/ProbeSynthesisCatalyst.lean) · For two nonempty finite sums of paths of positive integer dimensions, strict comparison of their placement prices throughout the closed unit interval is equivalent to the existence of a finite auxiliary sum and a positive integer m. After tensoring both sides with that same sum, every positive real path probe gives a one-copy comparison with ratio at most m/(m + 1).
<!-- probesynthesiscatalyst:end -->


<!-- special-linear-tensor-transport-manylines:start -->
- [Logarithmic socle dimension over three elements](SpecialLinearTensorTransport/ManyLines.md) — The full determinant problem survives both small rank deficits over F3 with socle dimension at most log base three of the side plus four. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-manylines:end -->


<!-- manincubichub:start -->
### A single component of a cubic integer graph

[Lean proof](Mathproof/ManinCubicHub.lean) · For every recursively enumerable set of natural numbers, there is an integer polynomial of degree at most three with a unique output for every input. In the unit-step graph of its integer zeros, the component of one fixed vertex meets a marked affine ray exactly at the prescribed indices. The second layer connects all reset states while preserving the original cubic bound. This extends the [two-endpoint construction](ManinCubicEdits/ManinCubicEdits.lean).
<!-- manincubichub:end -->


<!-- matchingsynthesisextension:start -->
### Elementary abelian kernels in every prime characteristic

[Lean proof](Mathproof/MatchingSynthesisExtension.lean) · For any group extension of a finite group A by an n-dimensional vector space over a prime field, the tricolored multiplicative matching bound is the vector space bound times |A|. The kernel may be noncentral and the extension need not split. The proof also covers affine equations selected jointly by three tags.
<!-- matchingsynthesisextension:end -->


<!-- special-linear-tensor-transport-tape:start -->
- [Deterministic birthday time on independent cubes](SpecialLinearTensorTransport/Tape.md) — Eliminate the extra square-root term in the exponent. The exceptional probability is exponentially small in n squared, simultaneously over both bases and all targets. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-tape:end -->


<!-- special-linear-tensor-transport-rankoracle:start -->
- [Deterministic rank spectra for perturbed diagonal pencils](SpecialLinearTensorTransport/RankOracle.md) — Remove the randomness from LowProduct at logarithmic rank excess by sampling the rank correction on affine spaces. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-rankoracle:end -->


<!-- matchingsynthesispattern:start -->
### Multiplicative matchings on transitive matrix patterns

[Lean proof](Mathproof/MatchingSynthesisPattern.lean) · Over any prime field, suppose matrices agree with the identity outside a transitive relation. Every nonnegative integer weighting that is superadditive along two-step paths yields a product bound on tricolored multiplicative matchings. The indices need no prescribed linear order.
<!-- matchingsynthesispattern:end -->


<!-- probesynthesisfinite:start -->
### Integer certificates for the strict order of path prices

[Lean proof](Mathproof/ProbeSynthesisFinite.lean) · For positive integer path dimensions, a finite catalyst and a positive integer margin parameter certify strict price order on the entire closed unit interval. Verification needs just one integer inequality per block of the left system after tensoring. The proof uses the breakpoints of its piecewise linear probe curve.
<!-- probesynthesisfinite:end -->


<!-- degreesynthesisprofiles:start -->
### Simultaneous degree profiles on marked Manin cones

[Lean proof](Mathproof/DegreeSynthesisProfiles.lean) · For these cones, at any three or more distinct marks, solvability at every modulus is equivalent to coherent representatives with exact marked degrees. Two integral moment equations and interpolation characterize both. For the profiles 1 + (r − n)² the modular conditions always hold, while a fixed cone can realize any prescribed recursively enumerable set of indices n by integral solvability.
<!-- degreesynthesisprofiles:end -->


<!-- special-linear-tensor-transport-linearlaw:start -->
- [Expected polynomial time at linear second dimension](SpecialLinearTensorTransport/LinearLaw.md) — For uniform rectangular inputs in both square exterior formats, handle every target with a linear lower bound on the second dimension. The inverse branch uses a fixed-degree bias transfer. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-linearlaw:end -->


<!-- matchingsynthesiscut:start -->
### A cut for every finite strict partial order

[Lean proof](Mathproof/MatchingSynthesisCut.lean) · Take all elements with at least as many successors as predecessors. This set is downward closed, and at least half of all comparable pairs have exactly one endpoint in it.
<!-- matchingsynthesiscut:end -->


<!-- maninsquareagreement:start -->
### Simultaneous agreement on square intervals

[Lean proof](Mathproof/ManinSquareAgreement.lean) · A fixed cubic component and a fixed quadratic image agree on a marked ray. Given any uniformly recursively enumerable sequence of predicates, each predicate agrees with both at the actual indices in its own disjoint set of square intervals. For an assigned power of two D, the set contains exactly D n² + n positions below (D n)² for every n. Squeezing between consecutive cutoffs gives density 1/D.
<!-- maninsquareagreement:end -->


<!-- probesynthesissequence:start -->
### One sequence of catalysts for all path sums

[Lean proof](Mathproof/ProbeSynthesisSequence.lean) · For every pair of nonempty finite sums of positive integer paths, the same sequence of finite integer tests eventually agrees with strict comparison throughout the closed placement interval. A strict pair passes at every sufficiently late stage. A passing certificate implies strict comparison, with no stopping bound asserted for a negative answer.
<!-- probesynthesissequence:end -->


<!-- matchingsynthesisuniform:start -->
### A matching bound independent of the shape of the order

[Lean proof](Mathproof/MatchingSynthesisUniform.lean) · For matrices over a prime field supported off the identity on any finite strict partial order, the bound depends only on the field and the number m of comparable pairs. Over the binary field every tricolored multiplicative matching of size N satisfies N⁶ ≤ 54ᵐ.
<!-- matchingsynthesisuniform:end -->


<!-- degreesynthesistwomarks:start -->
### Two fixed marks and the exact exceptional set

[Lean proof](Mathproof/DegreeSynthesisTwoMarks.lean) · For any recursively enumerable set R, one cone works for every pair of distinct integer markings i and j. The translated profiles have coherent solutions at all moduli. Integral solvability holds precisely on R together with an explicit finite exceptional set. For an extra solution, (2n − i − j)² must divide (4 + (i − j)²)³. The proof gives the remaining arithmetic tests in both directions.
<!-- degreesynthesistwomarks:end -->


<!-- special-linear-tensor-transport-smallexcess:start -->
- [Linear excess and the socle threshold over three elements](SpecialLinearTensorTransport/SmallExcess.md) — The reflection criterion is linear in both deficits. Transfers recover the socle threshold to an additive constant at near-minimum border rank, or to an extra log log term at minimum border rank. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-smallexcess:end -->


<!-- maninmarkedprediction:start -->
### Predicting integral solvability with coherent local witnesses

[Lean proof](Mathproof/ManinMarkedPrediction.lean) · One fixed quadratic cone works for any three or more distinct marks. Every translated parabolic profile has compatible modular solutions with exact marked degrees. For every computable predictor of integral solvability and every N, runs of correct and incorrect predictions each start between N and N + C(⌊√N⌋ + 1) and last at least 2⌊√N⌋ + 1 indices. The constant is independent of N.
<!-- maninmarkedprediction:end -->


<!-- special-linear-tensor-transport-probelimit:start -->
- [Small matrix blocks plus arbitrary small slice rank](SpecialLinearTensorTransport/ProbeLimit.md) — Extrapolating shared probes gives a randomized reduction at logarithmic slice rank distance from bounded matrix blocks. The labels can overlap without restriction. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-probelimit:end -->


<!-- matchingsynthesisgap:start -->
### Uniform savings in every prime characteristic

[Lean proof](Mathproof/MatchingSynthesisGap.lean) · For any prime p and any strict order with m comparable pairs, the size N of a tricolored multiplicative matching in its matrix pattern satisfies (N/pᵐ)⁶ ≤ (27/32)ᵐ. For extensions of a finite group A by an n-dimensional elementary abelian p-group, (N/(|A|pⁿ))³ ≤ (27/32)ⁿ.
<!-- matchingsynthesisgap:end -->


<!-- probesynthesislimit:start -->
### The limiting ratio for universal path catalysts

[Lean proof](Mathproof/ProbeSynthesisLimit.lean) · One sequence of finite catalysts works for every pair of nonempty finite path sums with positive integer dimensions. After tensoring both sides with the same catalyst, the supremum of the one-copy ratio over positive real probes converges to the maximum placement price ratio over the closed unit interval. The theorem gives convergence without a rate.
<!-- probesynthesislimit:end -->


<!-- maninuniversalpairs:start -->
### Universal coding across pairs of fixed marks

[Lean proof](Mathproof/ManinUniversalPairs.lean) · One quadratic cone has coherent solutions to every translated two-mark profile at all finite moduli. For every uniformly enumerable sequence of predicates, its rows can be read by integral solvability on pairwise disjoint arithmetic progressions. For any finite set of marks, all sufficiently late copies of every row work from the first input for every distinct pair in the set. The cutoff is uniform in the row.
<!-- maninuniversalpairs:end -->


<!-- degreesynthesisrays:start -->
### Simultaneous lifting along generating rays

[Lean proof](Mathproof/DegreeSynthesisRays.lean) · If the integral span of a family contains a vector of degree one, there are coherent representatives with exact degree one. For each prime a single generator suffices to describe their reductions up to scaling at every power of that prime. The same representatives solve every congruence-preserving integer test vanishing on the generating rays, simultaneously at every modulus.
<!-- degreesynthesisrays:end -->


<!-- matchingsynthesisborder:start -->
### Weighted bounds for polynomial degenerations

[Lean proof](Mathproof/MatchingSynthesisBorder.lean) · For a tensor given by tag-selected prime-field polynomials of weighted degree at most (p − 1) times the sum of the coordinate weights, the matching bound also controls any diagonal extracted as the leading coefficient by polynomial maps at the three sites. The maps may use any extension field, and the bound is independent of the order of extraction.
<!-- matchingsynthesisborder:end -->


<!-- probesynthesisduality:start -->
### The optimal factor over finite path catalysts

[Lean proof](Mathproof/ProbeSynthesisDuality.lean) · For two nonempty finite path sums with positive integer dimensions, the infimum of the uniform one-copy comparison factor over all finite catalysts equals the maximum placement price ratio on the closed unit interval. The price maximum is attained. The theorem leaves open whether a particular pair has a finite optimizer.
<!-- probesynthesisduality:end -->


<!-- sphere-retraction-applications-1:start -->
- [Zero or one bit of forced entanglement on a fixed six-manifold](SphereRetractionApplications/Bands.md). Every negative instance forces every ground-state completion to realize the entire Bloch ball at a fixed spectral gap.
- [Positive liftings of sphere restrictions and their exact multiplicativity defect](SphereRetractionApplications/Operators.md). The optimal defect is explicit at every matrix size. Two unlabelled points suffice for exact averaging.
- [Undecidable common geometric duals with simply connected exteriors](SphereRetractionApplications/Defects.md). The degree spectrum survives as geometric intersections with framed connected sums of sphere products.
- [A fixed six-manifold with arbitrarily expensive unit charge](SphereRetractionApplications/Energy.md). Smooth maps of unit charge can exceed any prescribed computable energy growth rate at exponent two. Every other absolute charge has a representative independent of the mark.
<!-- sphere-retraction-applications-1:end -->


<!-- matchingsynthesisgroupborder:start -->
### Group multiplication under polynomial degeneration

[Lean proof](Mathproof/MatchingSynthesisGroupBorder.lean) · Let G be any extension of a finite group by an elementary abelian p-group of dimension n. For polynomial local maps over any extension of the prime field of characteristic p, every diagonal of size N obtained as the leading term from the full multiplication tensor satisfies (N/|G|)³ ≤ (27/32)ⁿ. There is no restriction on the order of the leading term.
<!-- matchingsynthesisgroupborder:end -->


<!-- special-linear-tensor-transport-borderlaw:start -->
- [Singular labels of independent cubes](SpecialLinearTensorTransport/BorderLaw.md) — A chain of kernels gives complete frames at a singular label with a bound on every fixed moment of failed search cost. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-borderlaw:end -->


<!-- degreesynthesisbinary:start -->
### Binary relations as projections of quartic zero sets

[Lean proof](Mathproof/DegreeSynthesisBinary.lean) · Every recursively enumerable binary relation on natural numbers is exactly the projection onto two coordinates of the integer zeros of a globally nonnegative polynomial of degree at most four. Neither coordinate can be negative at a zero.
<!-- degreesynthesisbinary:end -->


<!-- probesynthesisattainment:start -->
### When no finite path catalyst attains the optimum

[Lean proof](Mathproof/ProbeSynthesisAttainment.lean) · Compare a unit path with a sum having at least one block larger on the left and one larger on the right. The feasible comparison factors are exactly the real numbers strictly above the reciprocal of the minimum placement price. The infimum is never attained by a finite catalyst in this class.
<!-- probesynthesisattainment:end -->


<!-- special-linear-tensor-transport-certifiedtape:start -->
- [Certifying the stabilizer in expected birthday time](SpecialLinearTensorTransport/CertifiedTape.md) — Always-correct deterministic comparison of independent uniform cubes and arbitrary targets in expected q to the n/2 times polynomial time, with no oracle and all determinant counts. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-certifiedtape:end -->


<!-- matchingsynthesismatrix:start -->
### From group tensors to matrix multiplication

[Lean proof](Mathproof/MatchingSynthesisMatrix.lean) · For an extension of a finite group by an elementary abelian p-group, consider a polynomial degeneration of its multiplication tensor to b copies of square matrix multiplication of side q in characteristic p. At every power k the proof combines the group bound with a diagonal of size bᵏ(2n + 1) times the Roth number of n whenever 2n + 1 ≤ qᵏ.
<!-- matchingsynthesismatrix:end -->


<!-- degreesynthesisapproximation:start -->
### Integral approximation at unbounded scales

[Lean proof](Mathproof/DegreeSynthesisApproximation.lean) · A translated unit profile has coherent representatives with its marked degrees exact. Every resulting residue class contains genuine integral cone points with arbitrarily large positive multiples of that profile. At scale one, integral realization on three distinct marks can still encode any prescribed recursively enumerable set.
<!-- degreesynthesisapproximation:end -->


<!-- maninequivalencegraph:start -->
### Equivalence relations as components of a polynomial graph

[Lean proof](Mathproof/ManinEquivalenceGraph.lean) · Every recursively enumerable equivalence relation on the natural numbers occurs as unit-step connectivity along one marked affine ray of integer zeros of a polynomial of degree at most five. The polynomial has a unique output for every assignment of the other coordinates. Two marked points are connected exactly when their indices are equivalent. The graph may depend on the relation.
<!-- maninequivalencegraph:end -->


<!-- sphere-retraction-applications-2:start -->
- [Every enumerable complex of bounded dimension as simultaneous sphere restrictions](SphereRetractionApplications/Faces.md). An affine line already gives undecidable retraction. Quadratic marks realize arbitrary computably enumerable compatibility graphs of individually retractable spheres.
- [One shared bit and the continuity of Nash equilibria](SphereRetractionApplications/Markets.md). Fixed action counts give an exact regret gap for continuous selections. One shared private bit restores optimality.
- [The exact covering degrees that split a nilmanifold bundle](SphereRetractionApplications/Algebra.md). The least degrees of splitting covers and regular splitting covers can be eight and thirty-two despite profinite splitting.
- [Signed vertex labels, graph multicoloring and noncomputable limiting costs](SphereRetractionApplications/Networks.md). The number of labelings needed for simultaneous signed counts has a sharp factor-two approximation threshold.
<!-- sphere-retraction-applications-2:end -->


<!-- special-linear-tensor-transport-nearcommuting:start -->
- [Commuting slices and nilpotent directions](SpecialLinearTensorTransport/NearCommuting.md) — With a marked invertible slice, logarithmic commutator and nilpotent defects suffice. Unrestricted difficulty survives even pairwise zero products on the nilpotent part, in both marked and unmarked versions. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-nearcommuting:end -->


<!-- probesynthesisrigidity:start -->
### Rigidity at an interior price maximum

[Lean proof](Mathproof/ProbeSynthesisRigidity.lean) · For finite sums of positive integer paths, suppose the placement price ratio attains its global maximum at an interior point and is smaller at some other interior point. A finite catalyst realizes a uniform one-copy comparison factor exactly when that factor is strictly greater than the maximum.
<!-- probesynthesisrigidity:end -->


<!-- maninuniversalcomponents:start -->
### A single graph for every enumerable equivalence relation

[Lean proof](Mathproof/ManinUniversalComponents.lean) · One integer polynomial of degree at most five, with a unique output at each input, works for all recursively enumerable equivalence relations on the natural numbers. For each relation there is an e such that the marked points with indices 2ᵉ(2m + 1) and 2ᵉ(2n + 1) are connected by unit steps exactly when m and n are equivalent. No marked point in this progression connects to another progression of that form.
<!-- maninuniversalcomponents:end -->


<!-- matchingsynthesismatrixgap:start -->
### A uniform gap for simultaneous square matrix products

[Lean proof](Mathproof/MatchingSynthesisMatrixGap.lean) · Suppose G has an elementary abelian normal p-subgroup of rank r. If polynomial local maps in characteristic p degenerate its multiplication tensor to b copies of square matrix multiplication of side q, then (b q²)³ ≤ |G|³ (27/32)ʳ. Applying progression-free extraction to large powers removes the finite-size loss.
<!-- matchingsynthesismatrixgap:end -->


<!-- degreesynthesisquarticwindows:start -->
### Universal windows in a quartic projection

[Lean proof](Mathproof/DegreeSynthesisQuarticWindows.lean) · Given a computable natural bound f and an enumerable relation R, one nonnegative quartic realizes R on natural inputs with b ≤ f(a) and accepts every larger b. At each fixed natural a and integer b there are coherent modular zeros with both inputs exact. Every resulting residue class contains genuine integral zeros with first input a and arbitrarily large second input.
<!-- degreesynthesisquarticwindows:end -->


<!-- special-linear-tensor-transport-adaptive:start -->
- [Simultaneous bounds for singular kernel walks](SpecialLinearTensorTransport/Adaptive.md) — Control singular-label tree sizes on all subspaces of linear dimension, with no corresponding claim for nonsingular labels. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-adaptive:end -->


<!-- special-linear-tensor-transport-pointedloss:start -->
- [Deterministic certification after adversarial rebasing](SpecialLinearTensorTransport/PointedLoss.md) — Allow the source basis and target to be chosen after sampling, with an extra term of order the square root of n in the deterministic expected time exponent. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-pointedloss:end -->


<!-- special-linear-tensor-transport-exactsocle:start -->
- [A geometric obstruction for the repeated socle construction](SpecialLinearTensorTransport/ExactSocle.md) — A simultaneous commutator bound rules out smoothing Version A of SmallExcess, even after joining the hard algebra. Informal proof over fixed finite fields. The unrestricted reduction remains open.
<!-- special-linear-tensor-transport-exactsocle:end -->


<!-- matchingsynthesisrectangle:start -->
### Rectangular products from group multiplication

[Lean proof](Mathproof/MatchingSynthesisRectangle.lean) · For a group G with an elementary abelian normal p-subgroup of rank r, any polynomial degeneration in characteristic p to b copies of the same rectangular matrix multiplication tensor of dimensions e, f and j satisfies b³(efj)² ≤ |G|³ (27/32)ʳ. The proof rotates three copies cyclically and applies the square bound.
<!-- matchingsynthesisrectangle:end -->


<!-- probesynthesiscancellation:start -->
### Cancellation at interior contact

[Lean proof](Mathproof/ProbeSynthesisCancellation.lean) · If the placement prices of two finite positive path sums agree at one interior parameter after scaling by r, a finite catalyst gives one-sided comparison at factor r exactly when all unassisted one-copy probe responses are proportional by that factor.
<!-- probesynthesiscancellation:end -->


<!-- degreesynthesiscubictest:start -->
### Binary predicates as connectivity in cubic fibers

[Lean proof](Mathproof/DegreeSynthesisCubicTest.lean) · For any recursively enumerable relation on two natural inputs, there is a polynomial of total degree at most three with two fixed endpoints in every integer fiber. Unit-step connectivity inside the fiber holds exactly for nonnegative input pairs in the relation. The construction also compiles finite systems of quadratic tests.
<!-- degreesynthesiscubictest:end -->


<!-- matchingsynthesisprofiles:start -->
### Rectangular profiles in tensor powers

[Lean proof](Mathproof/MatchingSynthesisProfiles.lean) · Consider a polynomial degeneration in characteristic p from a group multiplication tensor to a sum of rectangular matrix products of possibly different sizes. If the group has an elementary abelian normal p-subgroup of rank r, then in power m every collection S of block words sharing side products e, f and j satisfies |S|³(efj)² ≤ |G|³ᵐ (27/32)ʳᵐ.
<!-- matchingsynthesisprofiles:end -->


<!-- matchingsynthesisvolume:start -->
### Unequal rectangular blocks from group multiplication

[Lean proof](Mathproof/MatchingSynthesisVolume.lean) · Let G have an elementary abelian normal p-subgroup of rank r. For every polynomial degeneration of its multiplication tensor in characteristic p to a finite direct sum of rectangular matrix products, the dimensions satisfy (∑ᵢ (aᵢ bᵢ cᵢ)^(2/3))³ ≤ |G|³ (27/32)ʳ. All three dimensions may vary independently across blocks.
<!-- matchingsynthesisvolume:end -->


<!-- probesynthesisspread:start -->
### Growth of catalyst price ratios near optimality

[Lean proof](Mathproof/ProbeSynthesisSpread.lean) · Let t and u be interior parameters and m their midpoint. Suppose the placement ratio at m is strictly smaller than at t. For every sequence of finite catalysts giving comparison factors tending to the placement ratio at t, their price curves P satisfy P(t) P(u) / P(m)² → ∞.
<!-- probesynthesisspread:end -->


<!-- maninuniversalcubic:start -->
### One cubic graph for all enumerable equivalence relations

[Lean proof](Mathproof/ManinUniversalCubic.lean) · A single integer polynomial of total degree at most three has a unique output for every input. On one marked affine ray in its integer zero set, every recursively enumerable equivalence relation on the natural numbers is unit-step connectivity on an arithmetic progression of indices 2ᵉ(2n + 1). A marked point on such a progression cannot reach a marked point on any of the other progressions. The polynomial and the ray are independent of the relation.
<!-- maninuniversalcubic:end -->


<!-- matchingsynthesistripleproduct:start -->
### A group bound for simultaneous triple products

[Lean proof](Mathproof/MatchingSynthesisTripleProduct.lean) · For any finite group G with a normal elementary abelian subgroup of order pʳ, every simultaneous triple product family satisfies (∑ᵢ (|Xᵢ||Yᵢ||Zᵢ|)^(2/3))³ · 32ʳ ≤ |G|³ · 27ʳ. The sizes can differ from one triple to the next.
<!-- matchingsynthesistripleproduct:end -->


<!-- probesynthesissize:start -->
### How many catalyst blocks are needed near the optimum?

[Lean proof](Mathproof/ProbeSynthesisSize.lean) · For a unit path compared with the mirror pair (4,1) and (1,4), every finite catalyst with N blocks achieving a uniform comparison factor r satisfies 4r − 1 ≥ 1/(288 N²). This lower bound is independent of the wire dimensions.
<!-- probesynthesissize:end -->


<!-- manincubicclosure:start -->
### Equivalence closures on a single cubic graph

[Lean proof](Mathproof/ManinCubicClosure.lean) · For any uniformly enumerable sequence of directed relations, one fixed cubic integer graph realizes all their equivalence closures by unit steps. A primitive recursive injection selects infinitely many disjoint arithmetic progressions for each relation. No path between marked points can leave a selected progression and end on a different progression.
<!-- manincubicclosure:end -->


<!-- matchingsynthesissolvable:start -->
### An exponential bound for simultaneous triple products in group powers

[Lean proof](Mathproof/MatchingSynthesisSolvable.lean) · Let G be a finite group with a nontrivial solvable normal subgroup. Every simultaneous triple product family in Gᵐ satisfies (∑ᵢ (|Xᵢ||Yᵢ||Zᵢ|)^(2/3))³ ≤ |G|^(3m) (27/32)ᵐ. This includes every nontrivial finite solvable group and allows arbitrary dependence across coordinates.
<!-- matchingsynthesissolvable:end -->


<!-- probesynthesisrate:start -->
### Sharp order of the catalyst error for the mirror pair

[Lean proof](Mathproof/ProbeSynthesisRate.lean) · For every N ≥ 3, the infimum of the relative error 4r − 1 over N-block catalysts comparing a unit path with the pair (4,1) and (1,4) lies between 1/(288 N²) and 18/N². Explicit integer dimensions using weights i²(N+1−i)² give the upper bound.
<!-- probesynthesisrate:end -->


<!-- tensor-methods-1-20261212:start -->
- [Logarithmic branch returns, entropy, modular decoding and graph aggregation](TensorMethodsBranches/README.md). A fixed scalar germ encodes integer bilinear equations in its Taylor coefficients. Three companion results treat entropy, mixed errors and constrained matrix products. Informal proofs with dependencies stated separately.
<!-- tensor-methods-1-20261212:end -->


<!-- tensor-methods-2-20261212:start -->
- [Rational entropy tests, joint decoding distances, support bounds and branch return complexity](TensorMethodsRefinements/README.md). Exact decision criteria and sharp examples extend four applications of tensor and period methods. Informal proofs with dependencies stated separately.
<!-- tensor-methods-2-20261212:end -->


<!-- tensor-methods-3-20261212:start -->
- [Applications of branch geometry and local arithmetic](TensorMethodsApplications/README.md). A fixed logarithmic germ has an undecidable unit-disk test. Companion proofs treat entropy identities, shortest differences and row degrees. Informal proofs with dependencies stated separately.
<!-- tensor-methods-3-20261212:end -->


<!-- tensor-methods-4-20261212:start -->
- [Two finite poles, entropy returns, local lists and weighted diagonal tensors](TensorMethodsExtensions/README.md). A fixed rational Fuchsian system and a fixed entropy source each have an undecidable return test. Further results give an exact list decoder and a multilinear comparison theorem. Informal proofs with dependencies stated separately.
<!-- tensor-methods-4-20261212:end -->


<!-- tensor-methods-5-20261212:start -->
- [Two unipotent generators, entropy lattices, rank-one lists and crossing exponents](TensorMethodsIntegerOrbits/README.md). A two-generator orbit encodes integer bilinear constraints. Companion results classify entropy shifts and rank-one lists, and derive a conditional PP-complete threshold. Informal proofs with dependencies stated separately.
<!-- tensor-methods-5-20261212:end -->


<!-- tensor-methods-6-20261212:start -->
- [Negative corner entries of two zero-one matrices and rank gaps on tensor orbits](TensorMethodsCorner/README.md). For each computably enumerable set of positive integers, a pair of generators realizes exactly its negatives among the negative upper right entries of group elements. Includes a guide to six collections. Informal proofs with dependencies stated separately.
<!-- tensor-methods-6-20261212:end -->


<!-- fourlogarithmrank:start -->
### Algebraic independence in rectangular arrays of exponentials

[Mathematical proof](Informal/ExponentialArrays.md) · Under Schanuel's conjecture, an m by n exponential array from two rationally linearly independent lists, 2 ≤ m ≤ n, contains at least n − ⌊n/m⌋ algebraically independent entries. The bound reaches n − 1 when a ratio in the shorter list is transcendental. Includes sharp examples and the four exponentials implication.
<!-- fourlogarithmrank:end -->


<!-- capacityprobemixed:start -->
### Rational Shannon capacities and a reduction to regular graphs of diameter two

[Mathematical proof](Informal/GraphCapacity.md) · The disjoint union of the Petersen graph and its complement has capacity 13/2. A family from Kneser graphs realizes every denominator. A polynomial construction preserves all finite block code sizes on connected regular graphs of diameter two. Uniform computation remains open.
<!-- capacityprobemixed:end -->


<!-- fewvarquartic:start -->
### How much can one Diophantine witness encode?

[Mathematical proof](Informal/IntegerWitnesses.md) · Two divisibilities with an arbitrary common modulus require two witnesses in the uniform polynomial model. Simultaneous power tests have optimal single-witness degree equal to the product of the exponents. The manuscript includes an explicit quartic and distinguishes the branch separation results of Sun and Xie. The general undecidability threshold remains open.
<!-- fewvarquartic:end -->


<!-- factorialneighbourcutoff:start -->
### Large factorials and their two neighbours

[Mathematical proof](Informal/FactorialNeighbours.md) · Assuming the adjacent-integer abc inequality of exponent 4/3 with cubed constant at most 2^L, each neighbour of n! has a prime divisor occurring exactly once for n > 4608 + L. The finite Brocard–Ramanujan check remains.
<!-- factorialneighbourcutoff:end -->


<!-- tensor-methods-7-20261212:start -->
- [Positive matrix words and full tensor orbit gaps](TensorMethodsR7/README.md). Two fixed zero-one generators encode a computably enumerable set by one difference of entries. Companion proofs give relative tensor rank gaps, entropy increment capacities and a module decoder. Informal proofs with dependencies stated separately.
<!-- tensor-methods-7-20261212:end -->


<!-- tensor-methods-8-20261212:start -->
- [One negative entry and universal matrix products](TensorMethodsR8/README.md). One negative generator entry suffices for positive-word universality. Other results cover sparse tensor actions of orders two and three, near-uniform entropy and binary intertwiner decoding. Informal proofs with dependencies stated separately.
<!-- tensor-methods-8-20261212:end -->


<!-- rankcoversparse:start -->
### Deterministic communication from the number of distinct intersections

[Mathematical proof](Informal/IntersectionPatterns.md) · A protocol recovers an intersection with N possible values using at most half the squared binary logarithm of N plus a logarithmic term. For signed matrix factorizations it gives a quadratic dependence on overlap. The unrestricted log-rank problem remains open.
<!-- rankcoversparse:end -->


<!-- tensor-methods-9-20261212:start -->
- [Sparse matrix universality and binary minimum rank](TensorMethodsR9/README.md). Bounded branching preserves single-corner universality. Other proofs address diagonal completion, entropy slopes and disentanglement for convergent channels. Informal proofs with dependencies stated separately.
<!-- tensor-methods-9-20261212:end -->


<!-- tensor-methods-10-20261212:start -->
- [Graph diagonal universality and tests at equilibrium](TensorMethodsR10/README.md). Integer diagonal rank feasibility for simple graphs is computably enumerable complete. Two embeddable stochastic matrices give a sharp input degree for one-sided tests. Further notes treat full-rank separability and independent entropy functions at tensor rank two. Informal proofs with dependencies stated separately.
<!-- tensor-methods-10-20261212:end -->


<!-- highpowersums:start -->
### High powers determine bounded multisets under Vojta's inequality

[Mathematical proof](Informal/HighPowerSums.md) · Two conditional routes to Erdős problem 324. Non-density on a single quintic surface suffices for a Sidon polynomial. Truncated Vojta gives the stronger conclusion that for each fixed h, all sufficiently high exponents distinguish h-element multisets of positive rationals.
<!-- highpowersums:end -->


<!-- heightsixforcing:start -->
### At most one forced point in a minimal height-six counterexample

[Mathematical proof](Informal/HeightSixForcing.md) · In a ground-minimal counterexample to the strict-majority formulation of the union-closed sets conjecture of height at most six, the forcing graph has at most one arrow. The proof counts lines through leaves and pairs exceptional low members with distinct two-point avoidance maxima. The cases with zero or one arrow remain open.
<!-- heightsixforcing:end -->


<!-- tensor-methods-11-20261212:start -->
- [Integer partial matrix completion at width two is NP-complete](TensorMethodsR11/README.md). An answer to question 9 of The decidability frontier of Diophantine problems, version 1. Compressing slope gaps gives polynomial bit witnesses. Hardness holds even for a perfect matching of ones and paths of zeros on planar subcubic supports of arbitrary fixed girth. Other notes cover diagonal sections over rings, entropy values and reversible Markov chains. Informal proofs with dependencies stated separately.
<!-- tensor-methods-11-20261212:end -->


<!-- cubicfourierbases:start -->
### Four cubic Fourier bases in dimension twelve admit no unbiased vector

[Mathematical proof](Informal/CubicFourierBases.md) · A classification of cube-root twists of order-twelve abelian Fourier matrices gives 864 labeled phase functions and an exact maximum of four bases in this family. Every unit vector misses uniformity by at least 2^(-56) in some outcome. This restriction does not address the general maximum.
<!-- cubicfourierbases:end -->


<!-- longavoidingchains:start -->
### Five nested sets avoid every terminal point in a union-closed counterexample

[Mathematical proof](Informal/LongAvoidingChains.md) · The proof rules out every proper inclusion between occurrence families in a union-closed family of height at most six under the no-majority hypothesis. This removes the remaining one-arrow case and leaves the incomparable case.
<!-- longavoidingchains:end -->


<!-- tensor-methods-12-20261212:start -->
- [A complexity classification for fixed scalar integer bilinear forms](TensorMethodsR12/README.md). For one pairing per edge, rank at most one is in P, rank two is NP-complete and every higher rank is computably enumerable complete, without restrictions on the nonzero Smith factors. Further results concern sparse graphs, reversible chains and integer Rényi orders. Informal proofs with dependencies stated separately.
<!-- tensor-methods-12-20261212:end -->


<!-- tensor-methods-13-20261212:start -->
- [Finite and infinite entry sets in rank-two integer completion](TensorMethodsR13/README.md). An unbounded entry varies along an integral affine line. Infinitude is NP-complete and counting under a finiteness promise is #P-complete. Companion results treat local rank certificates, rational Rényi orders and positive definite reversible chains. Informal proofs with dependencies stated separately.
<!-- tensor-methods-13-20261212:end -->


<!-- mycielskigrowth:start -->
### Strict growth under the Mycielski construction beyond finite attainment

[Mathematical proof](Informal/MycielskiGrowth.md) · A matching argument proves strict growth for polynomial graph families and examples with rational capacities of unbounded denominator.
<!-- mycielskigrowth:end -->


<!-- integralfunctionrings:start -->
### Hilbert's tenth problem over subrings of continuous functions in two complex variables

[Mathematical proof](Informal/IntegralFunctionRings.md) · An integral elliptic-curve construction for finite systems with named coordinates, with a single-equation corollary for entire functions.
<!-- integralfunctionrings:end -->


<!-- tensor-methods-14-20261212:start -->
- [Rank two over imaginary quadratic orders and fields](TensorMethodsR14/README.md). Two rank-two completion problems are NP-complete over every fixed imaginary quadratic order. Binary prescriptions over fields with at least seven elements instead encode polynomial feasibility. Further results concern repeated graph strips, continuously switched Markov chains and all positive real Rényi orders. Informal proofs with dependencies stated separately.
<!-- tensor-methods-14-20261212:end -->


<!-- blockseparation:start -->
### Equal prime supports force separation of two blocks

[Mathematical proof](Informal/BlockSeparation.md) · Unconditional rigidity on fixed curves and conditional power separation for unequal lengths in Erdős problem 931 under the truncated Vojta inequality.
<!-- blockseparation:end -->


<!-- wittandshiftequations:start -->
### Diophantine problems for shifts and for Witt vectors with operators

[Mathematical proof](Informal/WittAndShiftEquations.md) · Completeness theorems over p-adic and saturated real closed sequence fields, with operator classifications for specified Witt rings and integer coefficients.
<!-- wittandshiftequations:end -->


<!-- tensor-methods-15-20261212:start -->
- [Doubly exponential bit length at width two](TensorMethodsR15/README.md). Over the dyadic rationals and the golden-ratio order, binary prescriptions can force doubly exponential expanded bit length via divisibility on unit exponents. Other notes classify strip periodicity, compute entropy derivative dimensions and treat measurable Markov controls. Informal proofs with dependencies stated separately.
<!-- tensor-methods-15-20261212:end -->


<!-- criticalcayleygraphs:start -->
### Hamilton cycles of critical edges in four-chromatic Cayley graphs

[Mathematical proof](Informal/CriticalCayleyGraphs.md) · A classification for conjugation-invariant connection sets in degree at least five excludes all six-regular circulants from the Skottová–Steiner question.
<!-- criticalcayleygraphs:end -->


<!-- tensor-methods-16-20261212:start -->
- [Undecidability at width two over a three-punctured line](TensorMethodsR16/README.md). Binary partial matrices of rank two can encode integer polynomial systems over the integers with a variable and the inverses of that variable and its complement. Every solution gives exactly six completions. Other notes give an ordered-field bijection, graph strip classifications and four reversible rate matrices. Informal proofs with dependencies stated separately.
<!-- tensor-methods-16-20261212:end -->


<!-- heightsix:start -->
### Frankl's conjecture through height six after removal of the empty set

[Mathematical proof](Informal/HeightSix.md) · A strict majority theorem via pair closures and a counting inequality in intersection-closed families of rank at most five.
<!-- heightsix:end -->


<!-- sineequations:start -->
### Encoding arbitrary integer sequences by loops on the real plane

[Mathematical proof](Informal/SineEquations.md) · Completeness for polynomial solvability with the two sines named in the analytic case and with the coordinate difference also named in the continuous case.
<!-- sineequations:end -->


<!-- primorialintervals:start -->
### Where a primorial interval can fail to have an extra distinct prime factor

[Mathematical proof](Informal/PrimorialIntervals.md) · Necessary location and residue conditions on possible exceptions to Erdős problem 891 for large k, with a limitation of finite prime tests.
<!-- primorialintervals:end -->


<!-- conicrings:start -->
### A ring with a coanalytic-complete Diophantine problem

[Mathematical proof](Informal/ConicRings.md) · Two explicit rings with identical Diophantine problems and a single fixed polynomial family encoding well-foundedness of trees.
<!-- conicrings:end -->


<!-- proof-semigroupfreenessisundecidableforpositivepurefourbraids:start -->
- [Semigroup freeness for positive pure four-strand braids](SemigroupFreenessIsUndecidableForPositivePureFourBraids/) — For a fixed number of distinct generators of equal length, freeness is co-c.e.-complete. Written proof, pending independent review.
<!-- proof-semigroupfreenessisundecidableforpositivepurefourbraids:end -->


<!-- proof-everynumberfieldhaslocallyinvisiblemotivicnilpotentsofallorders:start -->
- [Locally isomorphic surfaces give motivic nilpotents of every order](EveryNumberFieldHasLocallyInvisibleMotivicNilpotentsOfAllOrders/) — Over every number field, the kernel of passage to all completions contains nonzero products of arbitrarily many square-zero differences, even modulo the affine line. Written proof, pending independent review.
<!-- proof-everynumberfieldhaslocallyinvisiblemotivicnilpotentsofallorders:end -->


<!-- proof-identityandgroupproblemsareundecidableinfourstrandbraids:start -->
- [Identity and group problems in four-strand braids](IdentityAndGroupProblemsAreUndecidableInFourStrandBraids/) — Both problems are c.e.-complete even for pure braids with only one varying generator. The positive products either form a fixed free group or omit the identity. Written proof, pending independent review.
<!-- proof-identityandgroupproblemsareundecidableinfourstrandbraids:end -->


<!-- proof-diophantineintegersonelliptick3andenriquesfunctionfields:start -->
- [Diophantine integers in elliptic K3 and Enriques function fields](DiophantineIntegersOnEllipticK3AndEnriquesFunctionFields/) — Assuming the number-field input of Jaswal and Ryan, a single polynomial for each such variety defines the integers in every unital subring of its function field. Written proof, pending independent review.
<!-- proof-diophantineintegersonelliptick3andenriquesfunctionfields:end -->


<!-- proof-abeliantorsornilpotenceiscontrolledbysplittingfields:start -->
- [Nilpotent differences of abelian torsors](AbelianTorsorNilpotenceIsControlledBySplittingFields/) — Using the abelian-variety results of Ganz, splitting fields and product isomorphisms classify nilpotent differences in characteristic zero and determine the nilradical of the torsor subring. Written proof, pending independent review.
<!-- proof-abeliantorsornilpotenceiscontrolledbysplittingfields:end -->


<!-- proof-circuitgraphsinthelowbitsofoneparabola:start -->
- [Circuit graphs in the low bits of one parabola](CircuitGraphsInTheLowBitsOfOneParabola/) — Counting points with even first coordinate is #P-complete even with a known total and an exact uniform sampler. One family has VNP-complete digit enumerators over every field. Written proof, pending independent review.
<!-- proof-circuitgraphsinthelowbitsofoneparabola:end -->


<!-- proof-diophantineintegersinallfinitelygeneratedfieldsofcharacteristiczero:start -->
- [Diophantine integers in every finitely generated field of characteristic zero](DiophantineIntegersInAllFinitelyGeneratedFieldsOfCharacteristicZero/) — Using Jaswal–Ryan Lemma 2.10(b) for constants and their Theorem A for integers, one polynomial per field defines the integers in all its unital subrings with integer witnesses. Written proof, pending independent review.
<!-- proof-diophantineintegersinallfinitelygeneratedfieldsofcharacteristiczero:end -->


<!-- proof-artingroupclassificationforidentitygroupandsemigroupfreeness:start -->
- [Semigroup decision problems in Artin groups](ArtinGroupClassificationForIdentityGroupAndSemigroupFreeness/) — For a fixed Artin group on a finite graph, identity, group generation by nonempty products and both versions of semigroup freeness have the same decidability criterion as rational subset membership. Written proof, pending independent review.
<!-- proof-artingroupclassificationforidentitygroupandsemigroupfreeness:end -->


<!-- proof-generaltypenilpotentdifferencesareequivalenttorationalones:start -->
- [Nilpotent differences for general-type and rational varieties](GeneralTypeNilpotentDifferencesAreEquivalentToRationalOnes/) — Over an algebraically closed field of characteristic zero, general-type pairs must be birational, and existence at any given nilpotence index is equivalent to existence for equal-dimensional rational pairs. Written proof, pending independent review.
<!-- proof-generaltypenilpotentdifferencesareequivalenttorationalones:end -->


<!-- proof-whenoneequationdefinestheintegersineverysubring:start -->
- [When one equation defines the integers in every subring](WhenOneEquationDefinesTheIntegersInEverySubring/) — For finite type over the integers in characteristic zero, the criterion is connectedness before and after rationalization and reducedness after rationalization. Sufficiency uses the Jaswal–Ryan inputs. Written proof, pending independent review.
<!-- proof-whenoneequationdefinestheintegersineverysubring:end -->


<!-- proof-artinsubgroupmembershipisdecidableexactlyforcoherentgroups:start -->
- [Subgroup membership and coherence in Artin groups](ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups/) — For Artin groups on finite labelled graphs, decidable subgroup membership is equivalent to coherence. In the remaining cases one fixed subgroup has c.e.-complete membership. Written proof, pending independent review.
<!-- proof-artinsubgroupmembershipisdecidableexactlyforcoherentgroups:end -->


<!-- proof-computablyenumerablesetsareimagesofcanonicallypolarizedvarieties:start -->
- [Computably enumerable sets as images of canonically polarized varieties](ComputablyEnumerableSetsAreImagesOfCanonicallyPolarizedVarieties/) — Using the Jaswal–Ryan arithmetic inputs, every c.e. subset of rational affine space is the exact point image over both the rationals and a prescribed finitely generated extension of characteristic zero. Written proof, pending independent review.
<!-- proof-computablyenumerablesetsareimagesofcanonicallypolarizedvarieties:end -->


<!-- proof-hilberttenthparametersrealizeeverymonotonedegreediagram:start -->
- [Parameter degrees for Diophantine equations](HilbertTenthParametersRealizeEveryMonotoneDegreeDiagram/) — Using the rational case of Jaswal–Ryan, one regular factorial domain realizes any prescribed monotone finite Boolean diagram of enumeration degrees by naming subtuples. Written proof, pending independent review.
<!-- proof-hilberttenthparametersrealizeeverymonotonedegreediagram:end -->


<!-- proof-onepolynomialdefinesintegersoneveryfunctionfieldforcofinitelymanyprimes:start -->
- [One parameter for all function fields over a number field](OnePolynomialDefinesIntegersOnEveryFunctionFieldForCofinitelyManyPrimes/) — Using Jaswal–Ryan, one polynomial per number field defines the integers in every subring of each finitely generated regular extension for every sufficiently large parameter. Degree and width stay fixed. Written proof, pending independent review.
<!-- proof-onepolynomialdefinesintegersoneveryfunctionfieldforcofinitelymanyprimes:end -->


<!-- proof-whichintegersetshaveoneequationineverysubring:start -->
- [Which integer sets have one equation in every subring?](WhichIntegerSetsHaveOneEquationInEverySubring/) — A classification for finite-type rings of characteristic zero by connected factors, congruence, rational reducedness and computable enumerability. Infinite-set sufficiency uses the Jaswal–Ryan inputs. Written proof, pending independent review.
<!-- proof-whichintegersetshaveoneequationineverysubring:end -->


<!-- proof-ambientdiophantineintegerscancrossdisconnectedgenericfibres:start -->
- [Defining the integers across a disconnected generic fibre](AmbientDiophantineIntegersCanCrossDisconnectedGenericFibres/) — For graph gluings of punctured lines, the criterion changes from characteristic-zero edges to infinite quotient edges when witnesses can lie in the ambient ring. Uses Jaswal–Ryan over the rationals. Written proof, pending independent review.
<!-- proof-ambientdiophantineintegerscancrossdisconnectedgenericfibres:end -->


<!-- perfect-cuboid-families:start -->
- **[Perfect cuboid](PerfectCuboid).** Written proofs and reproducible calculations exclude [1,221 of 1,593 reduced faces through hypotenuse 10,000](PerfectCuboid/Scaled.md) and families of [space diagonals](PerfectCuboid/IndexEleven.md) and [edges](PerfectCuboid/ThreePrimeSieve.md). There is also a [finiteness theorem for two variable prime powers](PerfectCuboid/TwoPrimePowers.md). The general problem remains open. These arguments have not been formalized in Lean.
<!-- perfect-cuboid-families:end -->


<!-- congruent-number-descent:start -->
- [Congruent numbers and rational points](Mathproof/NumberTheory/GanzCongruentTriangle.lean). For positive rational n, a rational right triangle of area n exists exactly when y² = x³ − n²x has a rational point with y ≠ 0. A [fourth-power descent](Mathproof/NumberTheory/GanzCongruentDescent.lean) excludes all areas twice a nonzero rational square.
<!-- congruent-number-descent:end -->


<!-- ganz-stable-motives:start -->
- [StableIntegralMotivesOfAbelianVarieties](StableIntegralMotivesOfAbelianVarieties/) — A product isomorphism B × A ≅ A² gives stable integral isomorphisms in Chow motives, noncommutative Chow motives and motivic spectra. Includes the application to Ganz’s Question 12.3.
<!-- ganz-stable-motives:end -->


<!-- ganz-quotients:start -->
- [IntegralMotivesOfHilbertSquaresAndQuotients](IntegralMotivesOfHilbertSquaresAndQuotients/) — For the abelian pair of Ganz the integral Chow measure kills the ideal generated by the difference under all Kapranov operations. The Hilbert squares have stably isomorphic integral Chow motives.
<!-- ganz-quotients:end -->


<!-- proof-realexponentiationwithgammaandzetaconstants:start -->
- [Real exponentiation with Gamma and zeta constants](RealExponentiationWithGammaAndZetaConstants/) — Under the Long–Le Blanc inputs, the full real exponential theory with rational-argument Gamma and odd zeta constants is decidable. For computable real period names in their abelian field the degree equals polynomial zero testing. Written proof pending review.
<!-- proof-realexponentiationwithgammaandzetaconstants:end -->


<!-- proof-allmappingdegreesetsforproductsoftwospheres:start -->
- [All mapping degree sets for products of two-spheres](AllMappingDegreeSetsForProductsOfTwoSpheres/) — For at least three factors, the possible degree sets are precisely the c.e. sets containing zero and closed under integer scaling. Uses Ganz and the recent Diophantine definition in the rationals. Written proof pending review.
<!-- proof-allmappingdegreesetsforproductsoftwospheres:end -->


<!-- ganz-isometry:start -->
- [StablePoincareIsometryOfQuaternionicTwists](StablePoincareIsometryOfQuaternionicTwists/) — The integral Chow motives of the quaternionic pair admit a Poincaré isometry after adding a common hyperbolic pair.
<!-- ganz-isometry:end -->


<!-- proof-smoothhypersurfacespreserveallpointsandhaveundecidablesolubility:start -->
- [Smooth hypersurfaces preserving all points and undecidable solubility](SmoothHypersurfacesPreserveAllPointsAndHaveUndecidableSolubility/) — For fixed finitely generated F of characteristic zero, a smooth hypersurface preserves exactly the points of a prescribed projective scheme over every intermediate field. One fixed degree and dimension suffice for c.e.-complete point existence. Uses the December Vojta preprint and Jaswal–Ryan. Written proof pending review.
<!-- proof-smoothhypersurfacespreserveallpointsandhaveundecidablesolubility:end -->


<!-- proof-smoothhypersurfacesviolatethehasseprinciplewitharbitrarilylargeminimumpointdegree:start -->
- [Smooth hypersurfaces violating the Hasse principle with arbitrarily large minimum point degree](SmoothHypersurfacesViolateTheHassePrincipleWithArbitrarilyLargeMinimumPointDegree/) — Conditional on the cited Vojta result, in every sufficiently high degree and ambient dimension at least four one can prescribe any odd prime as least point degree while retaining index one and local solubility everywhere. Written proof pending review.
<!-- proof-smoothhypersurfacesviolatethehasseprinciplewitharbitrarilylargeminimumpointdegree:end -->


<!-- proof-whenintegersarediophantineinfinitetyperings:start -->
- [When are integers Diophantine in finite type rings?](WhenIntegersAreDiophantineInFiniteTypeRings/) — A criterion with parameters in characteristic zero uses connectivity, generic reducedness and paths of infinite intersections between horizontal components. Also gives a simultaneous subring criterion using Koymans–Pagano. Written proof pending review.
<!-- proof-whenintegersarediophantineinfinitetyperings:end -->


<!-- ganz-relative:start -->
- [RelativeSurvivalOfAbelianDifferences](RelativeSurvivalOfAbelianDifferences/) — Nonisomorphic simple abelian varieties over an abelian base with a nonconstant map remain distinct after relative localization. Two cases of the Cayley construction are excluded.
<!-- ganz-relative:end -->


<!-- proof-everyupperboundedintegerprogressionisamappingdegreeset:start -->
- [Every one-sided integer progression containing zero is a mapping degree set](EveryUpperBoundedIntegerProgressionIsAMappingDegreeSet/) — A single aspherical ten-dimensional target realizes all such progressions by varying the source, including the integers at most one asked about by Ganz. Written proof pending review.
<!-- proof-everyupperboundedintegerprogressionisamappingdegreeset:end -->


<!-- proof-realexponentiationwithabelianlogarithmsandmultiplezetavalues:start -->
- [Real exponentiation with abelian logarithms and multiple zeta values](RealExponentiationWithAbelianLogarithmsAndMultipleZetaValues/) — Conditional uniform decidability with all abelian periods, ordinary abelian logarithms of algebraic points, complex logs of algebraic numbers and convergent multiple zeta values as real and imaginary constants. Uses both Long–Le Blanc ranks and earlier period algorithms. Written proof pending review.
<!-- proof-realexponentiationwithabelianlogarithmsandmultiplezetavalues:end -->


<!-- proof-onelefschetzpencilhasanyprescribedcomputablyenumerablesolubilityset:start -->
- [One Lefschetz pencil with any computably enumerable solubility set](OneLefschetzPencilHasAnyPrescribedComputablyEnumerableSolubilitySet/) — Each rational member is smooth, everywhere locally soluble and of index one. The parameters with a point can form any prescribed c.e. subset of the rationals. Uses the Vojta preprint, Jaswal–Ryan and Poonen. Written proof pending review.
<!-- proof-onelefschetzpencilhasanyprescribedcomputablyenumerablesolubilityset:end -->


<!-- ganz-tori:start -->
- [AbelianClassesKilledByStackLocalization](AbelianClassesKilledByStackLocalization/) — An explicit nonzero square-zero multiple of the Ganz difference dies in stacks and in the dimension completion. Its survival after inverting the affine line is equivalent to nonvanishing of its first affine-line multiple.
<!-- ganz-tori:end -->


<!-- proof-everycomputablyenumerablesetcontainingzeroisamappingdegreeset:start -->
- [Every computably enumerable set containing zero is a mapping degree set](EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet/) — A fixed smooth aspherical ten-manifold realizes the full classification in Ganz Question 10.21 as the source varies. Every degree can be achieved by a map surjective on fundamental groups. Written proof pending review.
<!-- proof-everycomputablyenumerablesetcontainingzeroisamappingdegreeset:end -->


<!-- ganz-equivariant:start -->
- [EquivariantMotivesOfQuaternionicPowers](EquivariantMotivesOfQuaternionicPowers/) — Stable integral equivariant noncommutative motives agree for all finite integral linear actions on powers of the quaternionic pair, including categorical symmetric powers.
<!-- ganz-equivariant:end -->


<!-- proof-positiveexistentialarithmeticonarithmeticcurves:start -->
- [Positive existential arithmetic on arithmetic curves](PositiveExistentialArithmeticOnArithmeticCurves/) — Gives a criterion for all c.e. relations to be positive existential on arithmetic curves, including torsion nilpotents. Reduces the analogous classification for general finite type rings to the domain case. Written proof pending review.
<!-- proof-positiveexistentialarithmeticonarithmeticcurves:end -->


<!-- proof-highpowersareadditivelyrigidandgivediagonalhassefailures:start -->
- [High powers, additive rigidity and explicit diagonal Hasse failures](HighPowersAreAdditivelyRigidAndGiveDiagonalHasseFailures/) — Under the Vojta preprint, sufficiently high powers with fixed term count over fields of bounded degree cancel only in root-of-unity classes. Gives a diagonal threefold family with local points, index one and no rational point. Written proof pending review.
<!-- proof-highpowersareadditivelyrigidandgivediagonalhassefailures:end -->


<!-- ganz-galois:start -->
- [FiniteAbelianGaloisSetsInStackLocalization](FiniteAbelianGaloisSetsInStackLocalization/) — For finite abelian Galois sets the stack and completion kernels agree and are determined by subgroup marks. Any affine-line torsion on these classes is killed by the first power.
<!-- ganz-galois:end -->


<!-- ganz-permutation:start -->
- [PermutationRelationsAndQuaternionicFourfolds](PermutationRelationsAndQuaternionicFourfolds/) — Two separation theorems for the discriminant-eleven fourfold exclude permutation constructions before localization. Relative survival persists under automorphisms of the common isogeny target.
<!-- ganz-permutation:end -->


<!-- proof-universalmappingdegreesinsideoneintegralmatrixgroup:start -->
- [Universal mapping degrees inside a fixed integral matrix group](UniversalMappingDegreesInsideOneIntegralMatrixGroup/) — For one aspherical thirteen-dimensional target, all c.e. degree sets containing zero occur with source groups subdirect products of a bounded number of copies of its group. A single integral matrix size suffices. Written proof pending review.
<!-- proof-universalmappingdegreesinsideoneintegralmatrixgroup:end -->


<!-- proof-uniformeventualperiodicityofmultiplesonsemiabelianvarieties:start -->
- [Uniform eventual periodicity of multiples on semiabelian varieties](UniformEventualPeriodicityOfMultiplesOnSemiabelianVarieties/) — Under the Vojta preprint, one starting time and period describe hits on a closed target for every point of bounded degree over a fixed finitely generated extension. Late hits are governed by finitely many torsion cosets. Written proof pending review.
<!-- proof-uniformeventualperiodicityofmultiplesonsemiabelianvarieties:end -->


<!-- ganz-sharp:start -->
- [ShortAnnihilatorsOfAbelianTorusRelations](ShortAnnihilatorsOfAbelianTorusRelations/) — Projective torus quotients give an integral degree-55 annihilator and a rational cubic annihilator for a nonzero square-zero multiple of the Ganz class. Includes an exact arithmetic certificate.
<!-- ganz-sharp:end -->


<!-- proof-effectivemanytermradicalboundsandunequalexponentequations:start -->
- [Effective many-term radical bounds and unequal exponents](EffectiveManyTermRadicalBoundsAndUnequalExponentEquations/) — Under effective truncated Vojta, a logarithmic derivative argument gives a computable radical bound of arbitrary length with leading coefficient arbitrarily close to binomial(m−1,2). Includes a finite algorithm for unequal exponents with a reciprocal-sum gap. Written proof pending review.
<!-- proof-effectivemanytermradicalboundsandunequalexponentequations:end -->


<!-- proof-diophantineenumerationwithrealboundary:start -->
- [Diophantine enumeration in higher dimensions with real boundary](DiophantineEnumerationWithRealBoundary/) — All c.e. relations admit a single Diophantine equation on characteristic-zero finite type domains whose normalized generic fibers have ample boundary with formally real prime components. Includes high-dimensional affine Fermat hypersurfaces. Written proof pending review.
<!-- proof-diophantineenumerationwithrealboundary:end -->


<!-- proof-whichabelianvarietymapshaveuniformlyperiodicreturnsets:start -->
- [Which abelian variety maps have uniformly periodic return sets?](WhichAbelianVarietyMapsHaveUniformlyPeriodicReturnSets/) — Classifies all self-maps with a common eventual period and starting time over bounded-degree points for each target. Necessity is independent of the Vojta input used for sufficiency. Written proof pending review.
<!-- proof-whichabelianvarietymapshaveuniformlyperiodicreturnsets:end -->


<!-- proof-onepolynomialtransformsprojectivesystemsintosmoothhypersurfaces:start -->
- [One polynomial transforms projective systems into smooth hypersurfaces](OnePolynomialTransformsProjectiveSystemsIntoSmoothHypersurfaces/) — Under effective Vojta, a single polynomial in the input coefficients produces a smooth hypersurface with exactly the original points, simultaneously over every bounded-degree extension of any rational function field over the rationals. Written proof pending review.
<!-- proof-onepolynomialtransformsprojectivesystemsintosmoothhypersurfaces:end -->


<!-- proof-allsymmetricmappingdegreesetsindimensionseven:start -->
- [All symmetric mapping degree sets in dimension seven](AllSymmetricMappingDegreeSetsInDimensionSeven/) — A fixed aspherical seven-manifold realizes exactly the symmetric c.e. subsets of the integers containing zero as the source varies, addressing the lower dimension question in Ganz. Written proof pending review.
<!-- proof-allsymmetricmappingdegreesetsindimensionseven:end -->


<!-- proof-oneasphericalninemanifoldrealizesallmappingdegreesets:start -->
- [One aspherical nine-manifold realizes all mapping degree sets](OneAsphericalNineManifoldRealizesAllMappingDegreeSets/) — Two monodromies exclude sign reversal and yield a fixed nine-dimensional target realizing precisely all c.e. subsets of the integers containing zero as the source varies. Written proof pending review.
<!-- proof-oneasphericalninemanifoldrealizesallmappingdegreesets:end -->


<!-- proof-universaldegreeswithresiduallytorsionfreenilpotentgroups:start -->
- [Universal degrees with residually torsion-free nilpotent groups](UniversalDegreesWithResiduallyTorsionFreeNilpotentGroups/) — In dimension nine all c.e. degree sets containing zero occur into one aspherical target, even with finite classifying spaces for both groups, a fixed integral matrix size and residual torsion-free nilpotence. Written proof pending review.
<!-- proof-universaldegreeswithresiduallytorsionfreenilpotentgroups:end -->


<!-- proof-smoothhypersurfacespreservesectionsofprojectivefamilies:start -->
- [Smooth hypersurfaces preserve sections of projective families](SmoothHypersurfacesPreserveSectionsOfProjectiveFamilies/) — A bihomogeneous transformation preserves all points and rational sections with moving coefficients over fields of bounded degree over pure transcendental extensions of Q. Conditional on OpenAI Theorem A. Written proof pending review.
<!-- proof-smoothhypersurfacespreservesectionsofprojectivefamilies:end -->


<!-- proof-simplyconnectedstronglyinflexiblemanifolds:start -->
- [Simply connected strongly inflexible manifolds](SimplyConnectedStronglyInflexibleManifolds/) — Two differential identities yield finite functorial seminorms nonzero on simply connected manifolds in dimensions 64 and 208. Includes a sign comparison with the conflicting preprint calculation. Written proof pending independent review.
<!-- proof-simplyconnectedstronglyinflexiblemanifolds:end -->


<!-- multiplicative-complexity-of-fingerprint-decoding:start -->
### [Multiplicative complexity of fingerprint decoding](MultiplicativeComplexityOfFingerprintDecoding/)

For truth tables of multilinear polynomials with small arithmetic circuits, eliminating $N-h-1$ AND gates reduces an addressed mismatch test to prediction from an $h$-bit fingerprint. A degree argument gives a lower bound of $N-h+\Omega(h)$ gates for the specified fingerprints. [Written proof](MultiplicativeComplexityOfFingerprintDecoding/Proof.md) and [finite checks](MultiplicativeComplexityOfFingerprintDecoding/Checks.md). The separation criterion remains open.
<!-- multiplicative-complexity-of-fingerprint-decoding:end -->


<!-- manin-ganz-applications-december:start -->
- [Computability, convex geometry, transport and spectral recovery](ManinGanzApplications/README.md). Written proofs propose counterexamples for finite-cost transport and nearest-point strata, and spectral rigidity for cuboids. Includes a cubic construction, partial results on graph capacity and factorial sums, and a catalogue of 1,000 problems. No new Lean verification.
<!-- manin-ganz-applications-december:end -->


<!-- sparse-fingerprint-decoding-and-address-permutations:start -->
### [Sparse fingerprint decoding and address permutations](SparseFingerprintDecodingAndAddressPermutations/)

With one linear dependence, recovering words of weight at most $t$ from an injective fingerprint on that ball costs exactly $2t-\operatorname{popcount}(t)$ AND gates. The [address bounds](SparseFingerprintDecodingAndAddressPermutations/Addresses.md) distinguish the original checker from a fingerprint-dependent address permutation that forces more than $N$ ANDs on $N$ table bits. Written proofs and [finite checks](SparseFingerprintDecodingAndAddressPermutations/Checks.md). P versus NP remains open.
<!-- sparse-fingerprint-decoding-and-address-permutations:end -->


<!-- manin-ganz-applications-round-two:start -->
- [Fractional Laplacians, Brownian signatures and Steiner symmetrization](ManinGanzApplications/Round-2.md). Three proposed proofs awaiting review, with further results on critical graphs, flat tori, symmetric rendezvous and conditional arithmetic bounds. Includes a [rolling catalogue of 1,000 questions](ManinGanzApplications/Current-1000.csv) and a [proof archive](ManinGanzApplications/Archive.csv).
<!-- manin-ganz-applications-round-two:end -->


<!-- manin-ganz-applications-round-three:start -->
- [Boundary limits, shallow ReLU approximation and central torsion](ManinGanzApplications/Round-3.md). Three proposed arguments, including a classical corollary, plus quantitative results on additive bases and planar covers. Independent review is pending.
<!-- manin-ganz-applications-round-three:end -->


<!-- tensormeantime-results:start -->
- [Average time for tensor and algebra isomorphism](TensorMeanTime/README.md). Research drafts on four-tensor comparison, bilinear products, ordinary three-tensors and matrix spaces.
<!-- tensormeantime-results:end -->


<!-- tensorcuberestrictions-results:start -->
- [Ordinary three-tensors over fixed finite fields](TensorCubeRestrictions/README.md). Research drafts on random restrictions, transporter prediction, matching parity and limits of comparison methods.
<!-- tensorcuberestrictions-results:end -->


<!-- tensorrestrictionthresholds-results:start -->
- [Information thresholds and reductions for ordinary three-tensors](TensorRestrictionThresholds/README.md). Research drafts on a critical Poisson law, tests with three extra rows, random extension and noisy parity prediction.
<!-- tensorrestrictionthresholds-results:end -->


<!-- tensorframedecisions-results:start -->
- [Frame decisions and prediction for ordinary three-tensors](TensorFrameDecisions/README.md). Research drafts on exact testing, the three-row Poisson law, deterministic comparison and binary prediction.
<!-- tensorframedecisions-results:end -->


<!-- tensorpredictiongadgets-results:start -->
- [Predictions and rare slices in ordinary tensor comparison](TensorPredictionGadgets/README.md). Research drafts on a missing scalar, conditional comparison from matching parity, rare-slice moments and limits of linear sketches.
<!-- tensorpredictiongadgets-results:end -->


<!-- tensor-determinant-correction:start -->
- [General and special linear tensor isomorphism](TensorDeterminantCorrection/README.md). Determinant correction for the general-to-special reduction, minimum concise correction blocks and divisibility of three-way hyperdeterminant degrees.
<!-- tensor-determinant-correction:end -->


<!-- trilinear-determinant-markers:start -->
- [The exact dimension of a trilinear determinant marker](TrilinearDeterminantMarkers/README.md). Sharp individual dimensions, total dimension asymptotics and an explicit exponential reduction from special linear tensor isomorphism.
<!-- trilinear-determinant-markers:end -->


<!-- RationalLinesOnSmoothFanoQuartics:start -->
### [Rational lines through marked points on smooth Fano quartics](RationalLinesOnSmoothFanoQuartics/README.md)

Every projective family over a formally real field is realised on rational points by lines through marked points of a smooth quartic of arbitrarily large Fano index. A [second construction](RationalLinesOnSmoothFanoQuartics/NumberFields.md) covers all number fields with varying degree. Written proofs. The computability applications state their Diophantine inputs separately.
<!-- RationalLinesOnSmoothFanoQuartics:end -->


<!-- prescribed-tensor-determinants:start -->
- [Prescribed tensor determinants and the cost of enforcing them](PrescribedTensorDeterminants/README.md). Decision reductions from intrinsic algebras, exact dense marker costs and monomial bounds on equivariant encodings.
<!-- prescribed-tensor-determinants:end -->


<!-- RankTwoCompletionOverImaginaryQuadraticOrders:start -->
### [Rank-two completion over every imaginary quadratic order](RankTwoCompletionOverImaginaryQuadraticOrders/README.md)

Determinant constraints, inner-dimension-two factorization and rank-at-most-two completion are NP-complete, with polynomial witness bounds uniform in the order. Written proof using integral shears and lattice reduction.
<!-- RankTwoCompletionOverImaginaryQuadraticOrders:end -->


<!-- QuadraticWitnessesForSubcubicIncidences:start -->
### [Quadratic witnesses for subcubic point-line configurations](QuadraticWitnessesForSubcubicIncidences/README.md)

Geometrically realizable connected configurations of maximum degree three on both sides have witnesses of degree at most two over infinite fields. Geometric feasibility is in BPP. A [companion proof](QuadraticWitnessesForSubcubicIncidences/Approximation.md) gives simultaneous local approximation at smooth points. Written proofs.
<!-- QuadraticWitnessesForSubcubicIncidences:end -->


<!-- SymmetricRankTwoIntegerCompletion:start -->
### [Symmetric rank-two integer completion with free diagonal entries](SymmetricRankTwoIntegerCompletion/README.md)

NP-completeness for positive semidefinite integer completion of rank at most two, including blank diagonals. For unrestricted signature the proof covers connected active graphs. It also treats each fixed nonsingular symmetric integral binary form.
<!-- SymmetricRankTwoIntegerCompletion:end -->


<!-- RationalLinesOnSmoothQuadricCubicIntersections:start -->
### [Rational lines on smooth intersections of a quadric and a cubic](RationalLinesOnSmoothQuadricCubicIntersections/README.md)

Over number fields with a real place, any projective family is realised on rational points by lines through marked points on a smooth Fano complete intersection of type $(2,3)$. Both hypersurfaces can be smooth.
<!-- RationalLinesOnSmoothQuadricCubicIntersections:end -->


<!-- BirationalInvolutionsFromSeparatedCycles:start -->
### [Birational involutions from separated cycles](BirationalInvolutionsFromSeparatedCycles/README.md)

For connected cubic point-line configurations with at least nine points, at most one positive-dimensional geometric component of moduli can fail to be uniruled. If present, it has an elementary abelian group of birational involutions of rank at least of order $n/\log n$.
<!-- BirationalInvolutionsFromSeparatedCycles:end -->


<!-- UniformBinaryGramCertificates:start -->
### [Uniform binary Gram certificates and disconnected symmetric completion](UniformBinaryGramCertificates/README.md)

A supplied nonsingular integral binary form gives an NP-complete Gram problem even in indefinite signature. For unknown forms, symmetric rank-two integer completion is NP-complete with at most two nonbipartite active components or with a prescribed active zero. Written proof.
<!-- UniformBinaryGramCertificates:end -->


<!-- QuadraticCoverForConfigurationZeroCycles:start -->
### [A single quadratic cover controls degree-zero cycles](QuadraticCoverForConfigurationZeroCycles/README.md)

On a positive-dimensional component of connected cubic configuration moduli that is not uniruled, separated cycles yield a multiquadratic cover. A single double cover controls degree-zero Chow groups after inverting two. Written proof conditional on existence of the component.
<!-- QuadraticCoverForConfigurationZeroCycles:end -->


<!-- RationalLinesThroughPointsOnSmoothCubics:start -->
### [Rational lines through points on smooth cubics](RationalLinesThroughPointsOnSmoothCubics/README.md)

Line incidence through a marked point on a smooth cubic in projective dimension at least 41 is computably equivalent to rational solubility of cubics in at most 13 variables. Using recent preprints gives dimension 36 and nine variables. One fixed smooth cubic suffices in sufficiently high dimension.
<!-- RationalLinesThroughPointsOnSmoothCubics:end -->


<!-- EllipticFibrationsFromThreePaths:start -->
### [Elliptic fibrations from three paths](EllipticFibrationsFromThreePaths/README.md)

For every connected cubic point-line configuration with at least nine points, a positive-dimensional moduli component that is not uniruled, if present, is birational to an elliptic fibration over a stably rational base. Written proof via three path constraints.
<!-- EllipticFibrationsFromThreePaths:end -->


<!-- SymmetricRankTwoCompletionOnShortPaths:start -->
### [Symmetric rank-two completion reduces to components on six vertices](SymmetricRankTwoCompletionOnShortPaths/README.md)

Decidability of unrestricted symmetric integer completion at rank at most two is equivalent to decidability on disjoint unions of paths of at most five edges, with at most one loop per path and all labels nonzero. Written proof.
<!-- SymmetricRankTwoCompletionOnShortPaths:end -->


<!-- FixedSmoothCubicForNineVariableForms:start -->
### [One smooth cubic in dimension 490 suffices](FixedSmoothCubicForNineVariableForms/README.md)

Every rational cubic form in at most nine variables has its projective rational zeros realised by lines through a mark on one fixed smooth cubic. The marks lie on a smooth quadric and depend polynomially on the input with degree at most four. Written proof.
<!-- FixedSmoothCubicForNineVariableForms:end -->


<!-- AnalyticDensityOfTheLastTenPointConfiguration:start -->
### [Analytic density of rational realizations of the final ten-point configuration](AnalyticDensityOfTheLastTenPointConfiguration/README.md)

A second elliptic pencil reaches the real oval missed by the first, proving analytic density for the configuration left open in Sink, version 2, Remark 2.8. Combined with the other cases this gives density for every ten-point configuration of type $10_3$. Written proof.
<!-- AnalyticDensityOfTheLastTenPointConfiguration:end -->


<!-- BoundedDegreeCurvesOnSmoothFanoHypersurfaces:start -->
### [Preserving bounded-degree rational curves inside a smooth Fano hypersurface](BoundedDegreeCurvesOnSmoothFanoHypersurfaces/README.md)

Every embedded projective scheme over a number field can be placed inside a smooth Fano hypersurface that preserves rational chains starting on the scheme up to any prescribed step degree. This transfers undecidable connectivity and noncomputable shortest-chain bounds. Written proof.
<!-- BoundedDegreeCurvesOnSmoothFanoHypersurfaces:end -->


<!-- ThreeDiagonalEntriesForceTheBinaryLattice:start -->
### [Three diagonal entries determine a lattice, and a fourth defeats local tests](ThreeDiagonalEntriesForceTheBinaryLattice/README.md)

In symmetric rank-two integer completion, the diagonal entries $1,-1,2$ force the form $x^2-2y^2$. Four diagonal entries suffice for an integral local-to-global failure, and three never do. Written proof.
<!-- ThreeDiagonalEntriesForceTheBinaryLattice:end -->


<!-- tensor-slice-images:start -->
- [Tensor search by contraction images and low-rank slices](TensorSliceImages/README.md). Deterministic ordinary decision reductions for prescribed determinants near minimal tensor rank, and derivations of symmetric powers.
<!-- tensor-slice-images:end -->


<!-- ExactDegreeTransitionForChainsOnFanoHypersurfaces:start -->
### [An exact change in rational chain connectivity at any prescribed degree](ExactDegreeTransitionForChainsOnFanoHypersurfaces/README.md)

One smooth Fano hypersurface satisfying weak approximation realises universal computably enumerable equivalence by chains with step degree at most $D$. Every two distinct marks lie on one rational normal curve of degree $D+1$ and are joined by two lines over each completion. Written proof.
<!-- ExactDegreeTransitionForChainsOnFanoHypersurfaces:end -->


<!-- NoFiniteHellyNumberForIntegralBinaryForms:start -->
### [No finite Helly number for integral binary forms](NoFiniteHellyNumberForIntegralBinaryForms/README.md)

For every size at least four there are distinct signed squarefree integers representable together by one integral binary form locally everywhere, with every proper subset representable globally, but with no global representation of the whole set. Written proof.
<!-- NoFiniteHellyNumberForIntegralBinaryForms:end -->


<!-- OneEntireCoefficientForAnalyticCompleteness:start -->
### [One computable entire coefficient suffices for analytic completeness](OneEntireCoefficientForAnalyticCompleteness/README.md)

The Diophantine problem for entire functions of two or more complex variables can be analytic complete with a single computable function named and no named coordinates. Written proof by exponential independence and interpolation.
<!-- OneEntireCoefficientForAnalyticCompleteness:end -->


<!-- universal-families-hypersurfaces:start -->
- [Universal families on smooth hypersurfaces over any field](UniversalFamiliesOnSmoothHypersurfaces/Proof.md) — Every projective flat family with geometrically integral positive-dimensional fibres and a fixed embedded Hilbert polynomial occurs as the universal family of the full Hilbert scheme for that polynomial. Distinct fibre dimensions can be prescribed together after Veronese embeddings. Written proof pending review.
<!-- universal-families-hypersurfaces:end -->


<!-- QuadraticGeneraAndSymmetricCompletion:start -->
### [The role of quadratic genera in simultaneous symmetric completion](QuadraticGeneraAndSymmetricCompletion/README.md)

Unconditional split cases and a conditional local test in six classes at two. The arithmetic prime-existence hypotheses are explicit and unproved.
<!-- QuadraticGeneraAndSymmetricCompletion:end -->


<!-- PrescribedExtensionDegreesForFanoChains:start -->
### [Prescribing the finite extension degrees that connect a pair of marks](PrescribedExtensionDegreesForFanoChains/README.md)

For bounded steps on smooth Fano hypersurfaces, the degrees admitting connections can realise any prescribed finite union of sets of positive multiples. Written proof.
<!-- PrescribedExtensionDegreesForFanoChains:end -->


<!-- rank-one-support-counterexample:start -->
- [A counterexample to extension for rank-one generated codes](RankOneGeneratedSupportIsometry/Proof.md) — For every prime power q > 2 a linear automorphism of a rank-one generated code preserves the row and column spaces of every word but admits no ambient linear rank isometry. This answers Gorla and Salizzoni’s Question 2.10 negatively. Written proof pending review.
<!-- rank-one-support-counterexample:end -->


<!-- stable-maps-all-covers:start -->
- [Stable maps of arbitrary genus and covering degree](StableMapsOfArbitraryGenusAndCoveringDegree/Proof.md) — Over any field, a smooth hypersurface preserves classical stable maps to a prescribed projective subscheme in a growing range of image degrees. The bound applies to the reduced images of components and allows arbitrary multiple covers. Written proof pending review.
<!-- stable-maps-all-covers:end -->


<!-- distant-frobenius-components:start -->
- [Tensor isomorphism tests using distant Frobenius components](DistantFrobeniusComponents/Proof.md) — A polynomial-time source criterion over fixed finite fields permits counting and constructing transporters with prescribed determinants. Explicit examples have only scalar geometric automorphisms. Written proof pending review.
<!-- distant-frobenius-components:end -->


<!-- indefinite-ternary-quadratic-divisibility:start -->
- [Divisibility by indefinite ternary quadratic forms](IndefiniteTernaryQuadraticDivisibility/Proof.md) — An algorithm for primitive ternary vectors with a nondegenerate indefinite quadratic denominator and additional coprime polynomial gcd data applies to the generic rank locus of a class of integral bilinear systems. Read Section 4 with the [reference point argument](IndefiniteTernaryQuadraticDivisibility/SpinorStep.md). Written proof pending review.
<!-- indefinite-ternary-quadratic-divisibility:end -->


<!-- NonthinRationalRealizationsAndRankJumps:start -->
### [Nonthin rational realizations and rank jumps in every real neighbourhood](NonthinRationalRealizationsAndRankJumps/README.md)

For the last ten-point configuration, rational realizations on fibres of rank at least two form a nonthin set in every nonempty real open. Written proof with [exact algebraic checks](NonthinRationalRealizationsAndRankJumps/Checks.md) for both pencils.
<!-- NonthinRationalRealizationsAndRankJumps:end -->


<!-- UniversalDiagonalPatternsInRankTwoCompletion:start -->
### [Every finite simplicial complex occurs in integral rank-two completion](UniversalDiagonalPatternsInRankTwoCompletion/README.md)

With fixed squarefree background entries and a distinct optional prime per vertex, the feasible subsets of diagonal entries can be any nonempty finite simplicial complex, even when the full list is locally feasible everywhere. Written proof.
<!-- UniversalDiagonalPatternsInRankTwoCompletion:end -->


<!-- IndependentIntegralNormFailures:start -->
### [Independent failures of the integral norm principle in a single progression](IndependentIntegralNormFailures/README.md)

An infinite family of binary norm forms exhibits independent global representation patterns at primes in a common arithmetic progression, with all rational and local tests passing. Written proof.
<!-- IndependentIntegralNormFailures:end -->


<!-- all-degrees-and-entire-curves:start -->
- [Stable maps of all degrees and entire curves](StableMapsAndEntireCurves/Proof.md) — In characteristic zero a single smooth hypersurface preserves all classical positive-degree stable-map stacks in any fixed genus range for an arbitrary projective subscheme. Over the complex numbers every nonconstant entire map also factors through the subscheme. Written proof pending review.
<!-- all-degrees-and-entire-curves:end -->


<!-- odd-boundary-quadric-complements:start -->
- [Strong approximation on enlargements of quadric complements](OddBoundaryQuadricComplements/Proof.md) — An odd-order boundary divisor gives an explicit finite Brauer test for strong approximation off infinity after codimension-two deletions over number fields under archimedean isotropy. This includes conic pencils with four transverse base points. Written proof pending review.
<!-- odd-boundary-quadric-complements:end -->


<!-- sparse-determinant-markers:start -->
- [Sparse trilinear determinant markers](SparseDeterminantMarkers/README.md). Sharp orders of growth for nonzero counts in arbitrary bases over all finite fields of size greater than two.
<!-- sparse-determinant-markers:end -->


<!-- UndecidableLineChainsOnAFanoQuartic:start -->
### [A smooth Fano quartic with undecidable line chains and direct conics](UndecidableLineChainsOnAFanoQuartic/README.md)

On one smooth quartic with weak approximation, rational line connectivity realizes a universal computably enumerable equivalence relation on marked points. Every pair has a rational conic and local chains of at most two lines. Written proof.
<!-- UndecidableLineChainsOnAFanoQuartic:end -->


<!-- SparseUniversalDiagonalObstructions:start -->
### [Universal diagonal obstructions with sparse factorizations](SparseUniversalDiagonalObstructions/README.md)

Arbitrary finite simplicial complexes still occur for diagonal rank-two completion with squarefree entries whose prime incidence graph has maximum degree three and arbitrarily large girth. Written proof.
<!-- SparseUniversalDiagonalObstructions:end -->


<!-- sharp-rank-one-extension:start -->
- [Sharp bounds and uniqueness for the rank-one extension problem](SharpRankOneExtension/SharpDimensions.md) — The smallest counterexamples to Question 2.10 of Gorla and Salizzoni have code dimension 2q+2 and both supports of dimension q+2. See also [uniqueness](SharpRankOneExtension/UniqueMinimum.md) and the [general cycle formula and extension-field thresholds](SharpRankOneExtension/Cycles.md). Written proof pending review.
<!-- sharp-rank-one-extension:end -->


<!-- entire-chain-connectivity:start -->
- [Undecidable chains of entire curves at Kobayashi distance zero](EntireChainConnectivity/Proof.md) — On a fixed smooth hypersurface over the rationals, the Kobayashi pseudodistance vanishes on the locus swept by entire curves, while connectivity by finite chains of such curves is universal for computably enumerable equivalence relations on inputs of degree at most two. Uses the [entire-curve confinement theorem](StableMapsAndEntireCurves/Proof.md). Written proof pending review.
<!-- entire-chain-connectivity:end -->


<!-- rigid-codes-identical-minors:start -->
- [Rigid rank-metric codes with identical ideals of minors](RigidCodesIdenticalMinors/Proof.md) — Geometrically inequivalent codes have identical linear spans of minors in every size, identical column spaces word by word over all extensions, and scalar stabilizers. Uses the [Frobenius component construction](DistantFrobeniusComponents/Proof.md). Written proof pending review.
<!-- rigid-codes-identical-minors:end -->


<!-- strong-approximation-conic-complements:start -->
- [A criterion for strong approximation on conic complements](StrongApproximationConicComplements/Proof.md) — For a smooth plane conic isotropic at an archimedean place, arithmetic purity of strong approximation off infinity with Brauer–Manin obstruction on its complement holds exactly when the conic has no point after adjoining a square root of minus one. Includes a criterion for enlargements with even boundary. Written proof pending review.
<!-- strong-approximation-conic-complements:end -->


<!-- ThreeLinearExponentialsForAnalyticCompleteness:start -->
### [Analytic completeness from a sum of three linear exponentials](ThreeLinearExponentialsForAnalyticCompleteness/README.md)

One explicit coefficient of exponential type gives analytic completeness for polynomial systems over entire functions in at least two variables. Uses a defect argument and a bi-infinite computation. Written proof.
<!-- ThreeLinearExponentialsForAnalyticCompleteness:end -->


<!-- BoundedLineChainsOnOneQuartic:start -->
### [Three complexity classes on one smooth quartic](BoundedLineChainsOnOneQuartic/README.md)

Exact line distances on a marked Veronese give NP-completeness with a unary bound, NEXP-completeness with a binary bound and computably enumerable completeness with no bound. Written proof.
<!-- BoundedLineChainsOnOneQuartic:end -->


<!-- SimultaneousRankJumpsInConfigurationVIII:start -->
### [Simultaneous rank jumps and nonthin approximation for configuration VIII](SimultaneousRankJumpsInConfigurationVIII/README.md)

On a symmetric K3 model every real patch admits a nonthin set of rational points of fibre rank at least two in both projections. Written proof and exact checks of the rational curve and a simultaneous example.
<!-- SimultaneousRankJumpsInConfigurationVIII:end -->


<!-- rank-one-extension-threshold:start -->
- [Sharp extension-field thresholds for rank-one generated matrix codes](RankOneExtensionThreshold/Proof.md) — If fixed support transformations work over the degree h extension of the field of order q > 2, a nonextendable isometry needs at least twice the number of points of projective h-space over the base field. Equality determines the code up to left and right multiplication on its supports. Written proof pending review.
<!-- rank-one-extension-threshold:end -->


<!-- universal-entire-curve-traces:start -->
- [Universal equivalence relations from chains of entire curves](UniversalEntireCurveTraces/Proof.md) — For each fixed parameter dimension, a single smooth hypersurface over the rationals realizes exactly the effectively enumerated unions of closed algebraic sets as traces of one chain class under finite covers. On the swept locus the Kobayashi pseudodistance vanishes and the pushforward of zero-cycles factors through degree over every extension. Written proof pending review.
<!-- universal-entire-curve-traces:end -->


<!-- local-conditions-outside-a-quadric:start -->
- [Deciding infinitely many local conditions outside a quadric](LocalConditionsOutsideAQuadric/Proof.md) — Over input number fields, a decision procedure treats uniform open local conditions containing good reductions off a nonsingular quadric and a codimension-two set, assuming archimedean isotropy and projective dimension at least two. Written proof pending review.
<!-- local-conditions-outside-a-quadric:end -->


<!-- InfiniteGeodesicsOnOneFanoHypersurface:start -->
### [Infinite geodesics of rational lines on one smooth Fano hypersurface](InfiniteGeodesicsOnOneFanoHypersurface/README.md)

Assuming the cited Diophantine definition of the integers in the rationals, existence of a rational geodesic ray from a marked conic is analytically complete even though the distance between marked points is computable. Written proof.
<!-- InfiniteGeodesicsOnOneFanoHypersurface:end -->


<!-- NonthinApproximationForTenPointConfigurations:start -->
### [Simultaneous rank jumps for configurations V and IX](NonthinApproximationForTenPointConfigurations/README.md)

Two symmetric elliptic pencils give simultaneous rank jumps in every real patch. Together with the other cases this gives nonthin rational points in every real open of every realizable normalized ten-point three-line configuration. Written proof with exact checks.
<!-- NonthinApproximationForTenPointConfigurations:end -->


<!-- elliptic-traces-of-r-equivalence:start -->
- [Every computably enumerable equivalence on an elliptic curve as R-equivalence](EllipticTracesOfREquivalence/Proof.md) — On one smooth hypersurface, marked copies of an elliptic curve realize every computably enumerable partition of its rational points with enumerable graph. The answer on rational marks is unchanged by every field extension. The swept locus is a single entire-chain class and has universally trivial degree-zero Chow group. Written proof pending review.
<!-- elliptic-traces-of-r-equivalence:end -->


<!-- ambient-rational-chain-equivalence:start -->
- [Prescribing rational-chain equivalence on an embedded projective scheme](AmbientRationalChainEquivalence/Proof.md) — A relation on the complex points of a projective scheme over the rationals occurs by restriction from a smooth hypersurface precisely when its graph is an effectively enumerated union of closed algebraic sets over the rationals and it contains intrinsic rational-chain equivalence. Includes an application to zero-cycles. Written proof pending review.
<!-- ambient-rational-chain-equivalence:end -->


<!-- degree-filtrations-rational-chains:start -->
- [Arbitrary finite filtrations of rational-chain connectivity](DegreeFiltrationsOfRationalChains/Proof.md) — One smooth hypersurface realizes every finite increasing sequence of effectively enumerated unions of closed algebraic sets giving equivalence relations on projective marks, by successively raising the degree allowed per link. Written proof pending review.
<!-- degree-filtrations-rational-chains:end -->


<!-- content-class-quadratic-decision:start -->
- [Prescribing the ideal class of a projective solution](ContentClassQuadraticDecision/Proof.md) — The quadratic local decision procedure admits a content ideal class constraint. This decides the generic rank locus of a class of bilinear systems over rings of S-integers, including nonprincipal rings. Written proof pending review.
<!-- content-class-quadratic-decision:end -->


<!-- tensor-quotient-search:start -->
- [Tensor isomorphism by quotient searches and large group actions](TensorQuotientSearch/README.md). Prescribed determinant witnesses for structured errors, rectangular tensors and large transvection groups.
<!-- tensor-quotient-search:end -->


<!-- simultaneous-quadratic-local-tests:start -->
- [Simultaneous local tests on products of quadric complements](SimultaneousQuadraticLocalTests/Proof.md) — An alternating form controls the reciprocity constraints between prime generators. This gives a decision procedure for coupled local conditions on products of quadric complements in projective dimensions at least three with a common isotropic place. The ternary extension requires a spanning condition. Written proof pending review.
<!-- simultaneous-quadratic-local-tests:end -->


<!-- AnalyticCompletenessFromOneMarkedGridPoint:start -->
### [Analytic completeness from one marked grid point](AnalyticCompletenessFromOneMarkedGridPoint/README.md)

Two exponential coordinates and any entire function singling out one lattice point suffice for analytic hardness. Doubling avoids choosing a successor. One explicit coefficient has Taylor coefficients in a fixed number field. Written proof.
<!-- AnalyticCompletenessFromOneMarkedGridPoint:end -->


<!-- ComputablyEnumerableGraphsOnSmoothQuartics:start -->
### [Every computably enumerable graph as rational lines on a smooth Fano quartic](ComputablyEnumerableGraphsOnSmoothQuartics/README.md)

An elementary construction realizes affine bilinear incidence by the full set of real lines. With the cited Diophantine input this realizes arbitrary computably enumerable graph distances multiplied by four on a conic. Written proof.
<!-- ComputablyEnumerableGraphsOnSmoothQuartics:end -->


<!-- ThreeLinesOnOneSmoothQuartic:start -->
### [A jump from two lines to three on one smooth quartic](ThreeLinesOnOneSmoothQuartic/README.md)

Assuming the cited Diophantine definition, two-line reachability is decidable on the constructed quartic and three-line reachability is computably enumerable complete from one fixed point. Written proof.
<!-- ThreeLinesOnOneSmoothQuartic:end -->


<!-- BorelIncomparableLineRelationsOnOneQuartic:start -->
### [Incomparable real line equivalences on one rational quartic](BorelIncomparableLineRelationsOnOneQuartic/README.md)

On a fixed smooth Fano quartic a perfect set of marked real three-spheres gives pairwise Borel-incomparable line-chain equivalence relations with countable dense classes. Written proof using spectral gap and translation rigidity.
<!-- BorelIncomparableLineRelationsOnOneQuartic:end -->


<!-- TransverseRankThreeAndSimultaneousJumps:start -->
### [Rank three on the transverse pencil and simultaneous rank jumps](TransverseRankThreeAndSimultaneousJumps/README.md)

For configuration X the transverse pencil has generic rank two. A nonthin set in every real patch attains ranks at least three and two simultaneously. Includes exact checks and an extension to finite families of Jacobians.
<!-- TransverseRankThreeAndSimultaneousJumps:end -->


<!-- UndecidableBorelComparisonOnOneQuartic:start -->
### [Comparing real line equivalence on rationally specified fibres is undecidable](UndecidableBorelComparisonOnOneQuartic/README.md)

Borel reducibility, Borel isomorphism and topological equivalence are computably enumerable complete for marked fibres on one smooth Fano quartic. Uses spectral gap, quaternion arithmetic and group rigidity. Written proof.
<!-- UndecidableBorelComparisonOnOneQuartic:end -->


<!-- TwoEntireUnitsForAnalyticCompleteness:start -->
### [Analytic completeness with a sum of two entire units](TwoEntireUnitsForAnalyticCompleteness/README.md)

One coefficient built from two nowhere-vanishing functions suffices in at least two variables. A nonlinear exponent creates punctured curves whose missing intersections distinguish two columns. Written proof.
<!-- TwoEntireUnitsForAnalyticCompleteness:end -->


<!-- ExplicitSmoothQuarticIncidenceForms:start -->
### [Explicit smooth coefficients for both quartic incidence constructions](ExplicitSmoothQuarticIncidenceForms/README.md)

Uniform rational coefficients and a smoothness certificate in characteristic five remove the generic choices from the two mixed quartic constructions. Includes real bounds for line splitting.
<!-- ExplicitSmoothQuarticIncidenceForms:end -->


<!-- witt-ring-decision:start -->
- [First-order decidability of Witt rings of number fields](WittRingDecision/Proof.md) — The proposed dichotomy gives decidability over totally imaginary fields by reducing squareclass quantifiers to Presburger arithmetic. At a real place the signature retraction yields undecidability already for polynomial equations. Written proof pending review.
<!-- witt-ring-decision:end -->


<!-- simultaneous-power-classes:start -->
- [Bounded prime support for simultaneous power classes](SimultaneousPowerClasses/Proof.md) — For number fields containing the nth roots of unity, coupled first-order local tests on nth power classes with automatic unit acceptance almost everywhere are decidable, including for composite n. An application treats projective matrices. Written proof pending review.
<!-- simultaneous-power-classes:end -->


<!-- milnor-k-ring-decision:start -->
- [First-order theories of Milnor K-rings modulo an integer](MilnorKRingFirstOrderDecision/Proof.md) — For a number field containing a primitive nth root of unity, the proposed criterion for first-order decidability of the whole Milnor K-ring modulo n is absence of real places. It covers composite n and all number fields for n equal to two. Written proof pending review.
<!-- milnor-k-ring-decision:end -->


<!-- TwoOrThreeLinesOnOneSmoothCubic:start -->
### [Two lines or three on one smooth cubic](TwoOrThreeLinesOnOneSmoothCubic/README.md)

Junctions for two lines encode arbitrary projective families over number fields with a real place. With the stated Diophantine input, deciding between distance two and three along one fixed line is computably enumerable complete despite local distance two. Written proof.
<!-- TwoOrThreeLinesOnOneSmoothCubic:end -->


<!-- FrequencyRankAndAnalyticCompleteness:start -->
### [Analytic completeness for finite sums of linear exponentials](FrequencyRankAndAnalyticCompleteness/README.md)

In two variables complex frequency rank two and rational rank at least three suffice for analytic hardness. A bounded nonnegative real trigonometric example has integral derivatives at the origin. Written proof.
<!-- FrequencyRankAndAnalyticCompleteness:end -->


<!-- witt-ring-complexity:start -->
- [Exact complexity of truth in global Witt rings](WittRingComplexity/Proof.md) — For fixed totally imaginary number fields the existential problem is NP-complete and full first-order truth is AEXP(poly)-complete, including binary input forms. Real places give the degree of true arithmetic. Written proof pending review.
<!-- witt-ring-complexity:end -->


<!-- simultaneous-rational-chain-degrees:start -->
- [Which degree restrictions on rational chains can coexist?](SimultaneousRationalChainDegrees/Proof.md) — A single smooth hypersurface realizes the full finite system precisely under monotonicity, effective constructibility and effective closed-union conditions at initial intervals. For one exact map degree the transition occurs at three. Written proof pending review.
<!-- simultaneous-rational-chain-degrees:end -->


<!-- exact-diagonal-rank-threshold:start -->
- [Sharp extension threshold for rank preservation in a rank-one basis](ExactDiagonalRankThreshold/Proof.md) — Over q > 2 the first possible dimension for a nonextendable diagonal map preserving ranks over the extension of degree h is the number of points of projective h-space. Preserving both supports doubles that threshold. Written proof pending review.
<!-- exact-diagonal-rank-threshold:end -->
