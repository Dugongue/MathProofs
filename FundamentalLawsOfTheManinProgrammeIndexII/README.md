# Fundamental laws of the Manin / Hexagon programme — index II

**Status:** informal, not independently audited. This index and synthesis covers the second round on fundamental laws. It extends FundamentalLawsOfTheManinProgrammeIndex (b91824b, round one). Every statement keeps the status given in its own package, and nothing is upgraded here. Where an adversarial check made in writing this index lowers a status, the lowered status is used and marked **(checked)** or **(qualified)**. The few proofs that belong to the index itself are in `Proof.md`: clone blindness, and independent re-derivations of the key steps.

## 0. What round two set out to do and what it achieved

Round one left four laws:
- I, the full gate;
- II, the feasible ladder;
- III, the linear shadow;
- IV, rectangularity + IP, a frame.

It proved no law above them. Round two was asked for four things: such a law; the areas round one had left out; concrete theorems in fields outside the programme; and an audit of round one's weakest points.

**Achieved.**
- A *master law on full interfaces*: one invariant (μ_ℚ) plus one ingredient (the cube).
- Conjecture G proved for every *single integral bilinear form*, with an exact threshold.
- A fifth law for orbit and isomorphism problems. It is a frame.
- A theorem that retires the fidelity and ghost hierarchies.
- New theorems in manifold topology, Kähler geometry, integral Grassmannians, integral quadratic forms and the model theory of analytic functions.
- One substantive correction to Law III. Two audited round-one claims pass.

**Not achieved.**
- A law above I–III *in general*. The master law lives on full interfaces, where round one already had an exact dichotomy, and it does not reach the varieties of Law III.
- Conjecture G beyond scalar-valued forms.

## 1. The law hierarchy after round two

### M — Interaction-and-cube master law (full interfaces). InteractionAndCubeMasterLawForFullInterfaces e980c7f

*For a full interface (finitely generated abelian sorts with additions, homomorphisms, constants and multi-additive maps), the rational interaction μ_ℚ (are all multi-additive values torsion?) decides at once: decidability, programmability, stability, NIP, "every pp-set is a finite union of cosets", and, for almost all primes q, P vs NP-complete for the residue shadow and FP vs #P-complete for its counts. Independently of μ_ℚ, order is a cube with differences of order ≥ 3: it adds NP-hardness and nothing else.*

| part | status |
|---|---|
| items 1–6 equivalent (μ_ℚ = 0 ⇔ decidable ⇔ not programmable ⇔ stable ⇔ NIP ⇔ cosets) | proved. Stability and coset form are Baur–Monk. The new direction is "μ_ℚ ≠ 0 ⇒ IP", which is Law I + Theorem T |
| μ_ℚ ≠ 0 ⇒ almost all residue shadows NP-c and #P-c; μ_ℚ = 0 ⇒ almost all P/FP | proved, modulo Bulatov–Jeavons–Krokhin, Barto–Kozik and Bulatov–Dalmau. The residue argument was **(checked)**: additive polymorphisms, cyclic arity p > |domain| ≠ q, and the Mal'tsev term forced to x − y + z |
| converse residue readings (7, 8 ⇒ 1) | modulo P ≠ NP |
| cube criterion: 2-torsion differences give F₂-affine (P); differences of order ≥ 3 give NP-c / #P-c | proved |
| Pell x² − by² = a ⇔ signed Galois cube vanishes in Cl⁺(ℤ[√b]); exponent \| 4 gives F₂-linear | proved, classical in substance (Gauss, Dirichlet; re-derived here **(checked)**) |
| Pell NP-hard (moving field) | **(qualified)** only modulo the *announced* ERH, which is not among the inputs treated as proved, and only under Las Vegas reductions (source 79fc30c) |
| scope | full interfaces only. Not a law above III: twist universality and Murphy-type statements lie outside |

### I — Full-gate law, now with single forms. FullGateLawForExistentialUniversality c6bfacb + GateConjectureForSingleBilinearForms a1ab2e6

Round one: a full gate gives Σ⁰₁-hardness and a fixed universal formula in every structure; programmable ⇒ IP; exact dichotomy for full interfaces. **New in round two:**

*For the interface of one integral bilinear form (one-term values, constants, additions on a set α of input sorts): universal ⇔ pp-interprets the ring ℤ ⇔ pp-interprets a full gate ⇔ rank + [α ≠ ∅] ≥ 3. Each input addition is worth exactly one unit of rank, and a second one adds nothing.*

| cell | status |
|---|---|
| rank ≥ 3, no addition: pp-interprets (ℤ; +, ×) | proved (Smith frame, self-contained). Recovers Shitov arXiv 1611.01559 and RankLaw Thm 2.1 |
| rank 2 with one input addition: pp-interprets (ℤ; +, ×) | proved; re-derived here for det **(checked)**: c = ab ⇔ det((1, a), (b, c)) = 0. This is Mal'cev's interpretation of ℤ in the Heisenberg group, which the package should credit |
| rank 1, any additions: decidable, existential Presburger | proved |
| rank 2, no addition, *without* constant vectors | decidable modulo Diekert–Elder (RankLaw Thm 1.1) |
| rank 2, no addition, *with* constant vectors | **open**. Corollary 6 ("only two degrees occur") is **(qualified)** to hold outside this cell |
| vector-valued maps ℤ^m × ℤ^n → ℤ^p, p ≥ 2 | line-slice criterion only; this is now the real content of Conjecture G |

### II — Feasible ladder, with "order" renamed "cube". CancellationAbsorptionOrderLadder b067a0c, OneTermBilinearSystems 4439f18, + Theorem C of e980c7f

The rungs are unchanged: cancellation, absorption, order, interaction. The order rung is now the cube criterion. A box is a cube with difference 1 in ℤ. A Galois cube in a class group is a second source, and it explains Pell, modulo the announced ERH. In a fixed real quadratic field every cube problem is in P by dynamic programming, given the factorisation of a and class-group logarithms. That is why fixed fields never showed hardness.

### III — Linear-shadow law, corrected. LinearShadowLaw b488373, TwistUniversality 1191b8a, CorrectionsToLinearShadowLaw 20a2074

| part | status after round two |
|---|---|
| twist universality (one ℚ̄-isomorphism class of smooth projective varieties over ℚ whose quadratic twists realise every c.e. set) | proved modulo Poonen 0712.1782 Thm 1.3 and Kollár math/0508332 Thm 36, **both opened in the audit**. The resolution step passes |
| localisation (Loc decidable, twist-Ш Π⁰₁, not c.e.) | proved. The audit adds that the component field is unramified outside M |
| L1, mind-change clause | **corrected**. It is false for criteria that read the index of the witness lattice. Monotone criteria change at most once; NS-type (saturated) criteria at most rank M; in general rank M + log₂(index) |
| Theorem B(1), uniformity | **restricted**: uniform in t for a fixed family; needs ρ_gen |
| L5 rigidity conjecture | **retired**: a restatement of Tate + finiteness of Ш + hom = num + HC |
| uniformity (new, from RemainingManinAreas a291363) | a constraint inside III, not a law. If a family's point counts realised every finite c.e. set, a computable F(σ) bound would make σ computably unbounded along the programming (recursion theorem; for curves via Dimitrov–Gao–Habegger Thm 1.1). **(qualified)** No such fixed-genus family is known, and under effective Mordell none exists. So for curves the theorem is a constraint on a hypothetical object |

### IV — Rectangularity + IP (frame). Rectangularity… df30ecf, UniversalityLadder… a1d0688

Unchanged. Round two adds:
- On full interfaces, IP ⇔ μ_ℚ ≠ 0, but rectangularity is *not* equivalent: torsion products break it with μ_ℚ = 0 (e980c7f §2.5).
- The polymorphism clone cannot carry any master law (Proof §1).

### V — Torsor law for orbit and isomorphism problems (frame). TorsorLawForOrbitAndIsomorphismProblems 798ae4f

*Orbit problems are the group-action case of the rectangular rung.*
- Transporters are torsors. Counting = decision × |stabiliser|.
- For a normal refinement N: y ∈ N·x ⇔ π(g₀) ∈ π(Stab x).
- On matrices over a PID every GL/Mat pattern is decided by invariant-factor divisibility (classical in substance: Smith).
- On 3-tensors over ℤ/ℚ: GGG is decidable (Grunewald–Segal, Sarkisyan); GGM and MMM are Σ⁰₁-complete. Conjecture V: GMM (SPAN-R1) is undecidable.

Status: Theorems 1–4 are proved; Theorem 1 was weakened to fixed x and cyclic codings during writing. Theorem 5 is assembled from cited results. Law V is a frame law, like IV. Its falsifiable content is Conjecture V.

### Retired: fidelity and ghost hierarchies. FidelityIsOrthogonalToProgrammability 64e0702

*Every programmable pp-formula is fidelity-∞ equivalent (identity on witnesses) to a problem posed in a Mal'tsev structure, and Mal'tsev structures are never programmable.* So no fidelity level sees fixed-instance universality. The levels are re-read as what they transport: −1 decision, 0 counts (II), 1 torsor structure (V), and the structure axis carries Galois data (III). Ghost ranks are retired as a frame-relative refutation degree. Status: proved. The Mal'tsev operation on (I ⊔ W; graph f) was re-checked **(checked)**.

## 2. Recovery table, round two (earlier local law → law)

| earlier statement (package, sha) | recovered by | how |
|---|---|---|
| Rank law: one-term tables universal iff rank ≥ 3 (RankLawForIntegralBilinearForms 3c0fe10) | I, single forms | rank ≥ 3 interprets the ring ℤ; rank ≤ 2 without additions decidable |
| One-commutator systems: H₃ decidable, H₅ universal (OneCommutatorSystemsInClassTwoGroups 70b9cd3) | I, single forms | alternating forms have even rank, so r ≥ 3 reads r ≥ 4 |
| Equations in H₃ undecidable (Duchin–Liang–Shapiro; GMO) | I, single forms | the group law supplies an input addition: rank 2 + α |
| Product read-out moves 1 (second term) and 2 (third coordinate) (UnifiedProductReadoutLaw 396b718) | I, single forms | the two moves are interchangeable, and one suffices |
| Round-one exact dichotomy for full interfaces (FullGateLaw Thm F) | M | adds stable, NIP, cosets and residue readings |
| Box creates order (CancellationAbsorptionOrderLadder b067a0c) | M, Thm C | box = cube with difference 1 |
| Pell-type conic families NP-hard (PellTypeConicFamiliesAreNPHard 79fc30c) | M, Thm P | Galois cube with cyclic 3-power differences, modulo the announced ERH |
| Normal-subgroup orbit law; scalar absorption (gi-ti packages; ScalarAbsorptionLaw b0fc248) | V | normal refinement formula; charge group |
| Tensor restriction ladder (784a9ce) | V | GGG / GGM / MMM cells |
| Fidelity hierarchy (FidelityHierarchyOfReductionsIndex e4d5356), ghost frames | retired | orthogonality theorem |
| Uniform Mordell count clauses (alpoge-41 index) | III, uniformity constraint | F of Theorem A₀ |
| Existential theories of ℂ_exp (b9bedd9) | I (trap on the kernel 2πiℤ) | Σ⁰₁-hardness is prior art (Laczkovich; Kirby arXiv 1407.1068); the fixed-instance form follows from Law I |
| Real exponential = zero recognition (RealExponentialDecidabilityIsZeroRecognition e09a24c) | IV (o-minimal ⇒ NIP ⇒ never programmable) | Schanuel can matter only at the (U1) level |
| Binomial/toric problems (MonoidSchemeShadowOfManinsTheorem 9038dd0) | IV | tori are rectangular, so never programmable |
| VP ≠ VNP (Hexagon 2611.00954) | II (counting rung), placed | the laws do not prove it |
| abc / Vojta (manin-abc packages) | III, placed | second rigid mechanism: hyperbolic finiteness with height bounds |
| Round-one local laws (about 30) | I–IV | see FundamentalLawsOfTheManinProgrammeIndex §2 |

## 3. Consequences by field (round two)

| statement | field | status | package |
|---|---|---|---|
| Closed oriented n-manifold, n ≥ 3: prescribing n-fold products of unknown degree-one classes is universal iff some such product is nonzero (otherwise trivial). For T^n, one fixed table of n × n integer determinants is universal, with no constants | manifold topology | proved modulo the rank law (decidable side via Diekert–Elder) and CupProductGates Thm A | ce29c97 |
| Compact Kähler: the degree-one top-product problem is universal iff X has maximal Albanese dimension | complex geometry | proved; the criterion for nonvanishing is the classical wedge-of-1-forms characterisation of Albanese dimension (Catanese), which the package should credit | ce29c97 |
| (2,2,2)-products on 6-manifolds: ℂP³ decidable, (ℂP¹)³ universal | 6-manifolds | proved | ce29c97 |
| Closed 4-manifold intersection tables with linear relations among the unknown classes are universal iff b₂ ≥ 2 (S² × S² universal, ℂP² decidable); surfaces with relations universal iff g ≥ 1 | 4-manifolds, surfaces | proved | a1ab2e6 |
| Partial integer bracket (Plücker) tables of N vectors in ℤ^k: decidable iff min(k, N − k) ≤ 2, universal for min ≥ 3 and N large. One fixed coordinate projection of the integral Grassmannian cone is undecidable, while membership in the cone is decided by the Plücker relations | combinatorics, arithmetic geometry | proved modulo the rank law and Shitov; "integral cone points are bracket vectors" re-derived **(checked)** | 03c2f04 |
| Definite partial Gram tables of rank ≥ 3: universal with no norms prescribed, decidable with all norms prescribed | integral quadratic forms | proved modulo cited classical representation theory | 03c2f04 |
| Pell x² − by² = a: a signed Galois cube in Cl⁺. Exponent \| 4 gives F₂-linear (no order rung); a moving field gives NP-hard | number theory, complexity | equivalence classical; hardness modulo the announced ERH and Las Vegas reductions | e980c7f |
| ℂ with exp, sin or cos carries one fixed existential formula realising every c.e. set; no o-minimal expansion of an ordered field does | model theory of analytic functions | proved modulo Law I and Wilkie / Pillay–Steinhorn–Knight. Σ⁰₁-hardness for ℂ_exp is prior art | a291363 |
| Twist universality stands with every external input opened | arithmetic geometry | proved modulo Poonen Thm 1.3, Kollár Thm 36 | 20a2074 |
| Box counts of E₈ intersection-form realisations ≡ [c = 0] mod 120 | lattices, 4-manifolds | proved modulo the icosian model (audit passes) | 20a2074 |
| Uniformity trap for count-universal curve families | Diophantine geometry | proved; hypothetical object (see III) | a291363 |

## 4. Refuted, restricted or retired candidates (round two)

| candidate | verdict | where |
|---|---|---|
| "master invariant = polymorphism clone (with or without height-1 / minion data)" | **false**: (ℤ; +, ×) and (ℝ; +, ×) have the same clone, {projections, constant 0}, but undecidable vs decidable pp-theories | Proof §1 |
| "Mal'tsev + IP suffices for universality" | **false**: (ℤ, +, \|) (round one); pseudofinite fields of characteristic 0 (pp-definable x − y + z, IP, decidable) | Proof §1 |
| "order = archimedean box" | **replaced** by the cube criterion; Pell is a Galois cube | e980c7f |
| "rectangularity ⇔ interaction on full interfaces" | **false**: torsion products are non-rectangular with μ_ℚ = 0 | e980c7f |
| L5 (all linear-shadow problems rigid) | **retired**: a restatement of the standard finiteness conjectures | 20a2074 |
| L1 mind-change bound by rank alone | **false** for index-reading criteria; corrected | 20a2074 |
| fidelity / ghost hierarchies as laws | **retired by theorem** | 64e0702 |
| uniformity as a fifth law | **not separate**: a constraint inside III | a291363 |
| Torsor law Thm 1 with x varying | **weakened**: not rectangular | 798ae4f |
| "no intermediate degree for single forms" (Cor 6) | **qualified**: open in the rank-2 / no-addition / constant-vector cell | a1ab2e6 |

## 5. Corrections issued

- CorrectionsToLinearShadowLawForGeometricDecisionProblems (20a2074). It contains three corrections and two passes, listed in §1 under III.
- Credit gaps found by this index:
  - a1ab2e6 should credit Mal'cev for the rank-2 + addition multiplication trick;
  - ce29c97 should credit the classical characterisation of maximal Albanese dimension by wedges of holomorphic 1-forms (Catanese);
  - a291363 Thm B(i) is new only in its fixed-instance form;
  - the Smith-form criterion in 798ae4f Thm 4 is classical in substance.

  None of these changes a theorem.

## 6. Open problems

1. **Conjecture G for vector-valued maps.** The first test is (x₁y₁, x₂y₂, x₁y₂) with both additions.
2. **The rank-2, no-addition cell with constant vectors.** These are rational constraints in SL₂(ℤ) via Diekert–Elder. It is the only place where G can still fail for single forms.
3. **Residual trilinear cells**, e.g. the cubic form of ℂP² × ℂP¹ on H². The constant classes read off every coordinate of the unknowns, but the products seen so far only give shapes x(y + a) = const. Conjecture G predicts decidable.
4. **Conjecture V** (GMM / SPAN-R1 over ℚ and F_q).
5. **Master conjecture, second half.** Is every NP-hard bounded shadow of an integral polynomial structure explained by a definable cube with non-2-torsion differences? Norm-form tori of degree ≥ 3 are the test.
6. **Pell hardness without ERH**, and with deterministic reductions.
7. **Law III's rigid side where no finiteness conjecture applies** (effective Mordell–Lang criteria). That would be the only way to give L5 content.
8. A geometrically integral twist family. An unconditional upper bound for ρ_gen.
9. PP(3, N) for small N (is Gr(3, 6) decidable?). Lattice-triangle area tables.
10. Does 𝔹[ℤ] pp-interpret a full gate? A negative answer would refute gate necessity beyond bilinear interfaces.

## 7. Honest verdict

- **Is there a law above I–III?** Only on full interfaces. There μ_ℚ plus the cube decide decidability, stability/NIP, the linear-shadow (coset) geometry and residue complexity at once. Round one had already proved the decidability dichotomy on that class. So the gain is the stability, coset and residue readings and the cube, not a new dividing line. Outside full interfaces, and in particular for varieties (twist universality, Murphy), no single law was proved. Laws IV and V remain frames. The fair summary is that round two turned two of round one's open fronts into theorems: single-form Conjecture G, and order = cube. It did not produce one law above everything.
- **Genuinely new (informal status):**
  - the threshold "rank + one input addition ≥ 3" for single forms, with the ring ℤ, not merely a gate, on the universal side;
  - the cube criterion and the reading of Pell through it;
  - top-degree product universality in all dimensions, with the Kähler/Albanese and ℂP³/(ℂP¹)³ contrasts;
  - the duality-symmetric Plücker threshold;
  - the fidelity retirement theorem;
  - the corrected rigid side of III.
- **Known in other language:**
  - stability and coset geometry (Baur–Monk);
  - residue dichotomies (Bulatov–Jeavons–Krokhin, Barto–Kozik, Bulatov–Dalmau, Bulatov–Zhuk);
  - rank-3 completion (Shitov);
  - Heisenberg multiplication (Mal'cev);
  - Pell ↔ class groups (Gauss, Dirichlet);
  - Albanese dimension (Catanese);
  - orbit decidability (Grunewald–Segal, Sarkisyan);
  - Smith form;
  - ℂ_exp Σ⁰₁-hardness (Laczkovich, Kirby);
  - o-minimal ⇒ NIP (Pillay–Steinhorn–Knight);
  - the uniformity trap is a recursion-theorem exercise once DGH is available.
- **Most likely wrong:** the hand-checked linking graph of the rank ≥ 3 Smith frame (a1ab2e6 Thm 1); the unchecked constant N_k in the Plücker theorem; Theorem 5 of the torsor law (inputs quoted, not reopened); anything resting on the announced ERH.

## 8. Packages

### Round one (index b91824b)

| package | sha | one line |
|---|---|---|
| FullGateLawForExistentialUniversality | c6bfacb | full gate ⇒ Σ⁰₁-hard and programmable in every structure; programmable ⇒ IP; exact dichotomy for full interfaces |
| CupProductGatesOnThreeManifolds | 14f0658 | triple cup products universal iff μ_M ≠ 0; cohomology-ring problem decidable iff ℚHS |
| CancellationAbsorptionOrderLadderForFeasibleProblems | b067a0c | four-rung feasible ladder; counting Clifford law |
| OneTermBilinearSystemsSeparateCountingFromDecision | 4439f18 | one-term counting #P-c, rank-1 decision P; isometry congruences mod 2, 4, 6, 120 |
| TwistUniversalityAndTheLocalGlobalGap | 1191b8a | quadratic twists of one smooth projective X/ℚ realise every c.e. set |
| LinearShadowLawForGeometricDecisionProblems | b488373 | linear-shadow law (rigid side corrected in 20a2074) |
| UniversalityLadderAndTheIndependenceProperty | a1d0688 | three universalities; fixed-instance ⇒ IP |
| RectangularityObstructionAcrossDecidabilityCountingAndGeometry | df30ecf | Mal'tsev structures never programmable |
| FundamentalLawsOfTheManinProgrammeIndex | b91824b | round-one index |

### Round two

| package | sha | one line | status |
|---|---|---|---|
| GateConjectureForSingleBilinearForms | a1ab2e6 | single form: universal ⇔ ring ℤ ⇔ gate ⇔ rank + α ≥ 3 | proved except one cell |
| InteractionAndCubeMasterLawForFullInterfaces | e980c7f | μ_ℚ decides seven readings on full interfaces; order = cube; Pell = Galois cube | proved; Pell hardness modulo announced ERH |
| TorsorLawForOrbitAndIsomorphismProblems | 798ae4f | Law V: orbit problems on the rectangular rung; invariant factors; tensor cells; Conjecture V | proved / cited / conjecture |
| FidelityIsOrthogonalToProgrammability | 64e0702 | fidelity and ghost hierarchies retired by theorem | proved |
| RemainingManinAreasUnderTheFundamentalLaws | a291363 | placements; uniformity trap; ℂ_exp programmable, o-minimal never; toric never | proved / placed |
| TopDegreeProductsOfDegreeOneClassesOnClosedManifolds | ce29c97 | top products of degree-one classes universal iff nonzero; Kähler ⇔ maximal Albanese dimension | proved modulo the rank law |
| PartialPluckerCoordinatesOfIntegralGrassmannianCones | 03c2f04 | bracket tables: decidable iff min(k, N − k) ≤ 2 | proved modulo the rank law and Shitov |
| CorrectionsToLinearShadowLawForGeometricDecisionProblems | 20a2074 | audit: L1 corrected, L5 retired; twist resolution and E₈ mod 120 pass | proved |
| FundamentalLawsOfTheManinProgrammeIndexII | (this package) | index II | — |

## Prior art

W. Baur, A. Monk, M. Ziegler (modules); A. Bulatov, P. Jeavons, A. Krokhin; L. Barto, M. Kozik; A. Bulatov, V. Dalmau; A. Bulatov; D. Zhuk; M. Dyer, D. Richerby; L. Barto, J. Opršal, M. Pinsker (minions); M. Bodirsky, J. Nešetřil (infinite-domain Galois connection); A. Garreta, A. Miasnikov, D. Ovchinnikov (arXiv 1805.02573); A. Mal'cev; Y. Shitov (arXiv 1611.01559); V. Diekert, M. Elder (arXiv 1701.03297); M. Duchin, H. Liang, M. Shapiro; F. Grunewald, D. Segal; Sarkisyan; H. J. S. Smith; R. Mathon; C. F. Gauss, P. G. L. Dirichlet, D. Cox; F. Catanese; J. Kollár (arXiv math/0508332); B. Poonen (arXiv 0712.1782); B. Poonen, D. Testa, R. van Luijk (arXiv 1210.3720); V. Dimitrov, Z. Gao, P. Habegger (arXiv 2001.10276); M. Laczkovich; J. Kirby (arXiv 1407.1068); A. Wilkie; A. Pillay, C. Steinhorn, J. Knight; J. Ax; F. Delon; M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans, C. Pagano (arXiv 2412.01768); J. H. Conway, N. J. A. Sloane; B. Sturmfels (matroid representability over ℚ ⇔ H10(ℚ), not used by the packages but a neighbour of 03c2f04); N. Mnëv.

## Credits

All packages listed in §8 and the earlier packages named in §2. The Hexagon papers of D. Ganz, for the bilinear master theorem behind Law I.
