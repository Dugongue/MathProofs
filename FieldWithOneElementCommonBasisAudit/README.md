# Is the field with one element the common basis? An audit of the Alpöge-era and Manin results

**Status:** informal, not independently audited. The propositions in §2 are unconditional: they are proved here or composed from earlier packages, which are cited by commit. Rows marked AS are conditional on a named absolute-shtuka / F₁ hypothesis, listed in §1 with its property list. Announced results (L. Alpöge and coauthor, December 2026: statements released, proofs not public) are labelled ANNOUNCED and are never treated as proved.

## Question

A recent announcement describes a candidate geometry over the field with one element in which Spec Z is a curve whose closed points are the primes ("absolute shtukas"), together with a new proof of the Extended Riemann Hypothesis. A natural working view is that F₁-geometry is the common basis of these results. This package tests that view row by row. For each result it gives the minimal F₁-structure known to imply it, states whether that ingredient is strictly weaker than the conclusion, and shows where a result *cannot* factor through any F₁-structure of a given kind.

## Verdict

F₁ is a genuine common basis for the **feasible side**. Bounded NP-hardness, #P-hard counts and the decidable binomial, tropical and idempotent fragments are all statements about F₁-points or F₁-native objects. In each case the hard core is an F₁-point problem, multiplied by a torus factor or transferred along the inclusion {0,1} ⊂ R.

F₁ is **not** a basis for the undecidability results. Deitmar F₁-schemes have decidable integer points. Blueprints with length-3 relations already contain all rings, so "factoring through a blueprint" there is vacuous. Characteristic one carries undecidability only through a group element of infinite order: 𝔹[Z] = 𝔹[t, t⁻¹], the base change of the F₁-torus to the Boolean semifield, is already Σ⁰₁-complete (BooleanLaurentSemiringIsUndecidable, 7dfcbde), while its selective quotient is in NP.

For the **announced analytic results** (sharp arithmetic Arakelov inequality, abc via Kodaira–Spencer, ERH via Stepanov), every F₁ ingredient identified so far is numerically *equivalent* to the conclusion, not weaker. F₁ supplies a proof strategy there, not a reduction. The single missing piece remains a new archimedean component.

## 1. Hypotheses (named, each with its property list)

- **(AS-KS)** For every number field F and finite set S of places, an absolute logarithmic cotangent line Ω_F(log S) on Spec O_{F,S}, metrised, of Arakelov degree [F:Q]·χ(F,S) with χ(F,S) = (log|d_F| + Σ_{v∈S} log Nv)/[F:Q], together with a Kodaira–Spencer map for families over O_{F,S}. The properties are (K1) local orders at bad places, (K2) an archimedean log-derivative lemma ‖x*η‖_∞ ≤ ε h(x) + C(ε, [F:Q]), and (K3) a degree formula. This is the interface (I1)–(I4) of SharpArakelovDiophantineDAG (99768ed) and ArithmeticKodairaSpencerSzpiroAbc (02300a0). **(AS-KS^eff)** is the same with effective constants.
- **(AS-St)** A self-product "Spec Z ×_{F₁} Spec Z" with a diagonal, Frobenius-type correspondences Γ_x of every degree x whose diagonal fixed points are the primes p ≤ x weighted by log p, a derivation for which Frobenius pull-backs are approximately constants (Cartier-type relation), and Riemann–Roch dimension counts for auxiliary functions. It must also have twisted versions over Galois covers. This is the Stepanov datum (S1*)–(S4*) of ArithmeticStepanovInterfacesQLine (df8e7bb).
- **(AS-Surf)** An arithmetic surface over the F₁-curve Spec Z with Chern numbers and Miyaoka's local term at nodes, needed for the arithmetic Bogomolov–Miyaoka–Yau row.
- **(Λ)** Borger's F₁: a Λ-structure (commuting Frobenius lifts at all primes). This is unconditional on Z and is not a hypothesis there.
- Other named hypotheses used in rows: ERH (announced), abc in the stated form, Bhargava–Burungale (Z Diophantine in Q, arXiv 2611.16130; treated as proved in this repository).

## 2. Unconditional propositions

**P1 (equivalence trap).** In each analytic row, the minimal known F₁ ingredient is numerically equivalent to the conclusion:
- (a) the Kodaira–Spencer axiom KS_K(ε) of (AS-KS) implies abc_K, and abc_K(ε) implies KS_K(3ε) (02300a0);
- (b) one-sided twisted Chebotarev bounds at exponent ½, the output of a Stepanov argument, are equivalent to ERH, with base Q sufficing (TwistedStepanovBoundsEquivalentToERH, 0c3dc0c);
- (c) Szpiro over K is equivalent to a degree bound for P*Ω¹_{X(N)}(log cusps) (02300a0).

So "follows from an F₁-structure" is, for these rows, a reformulation until an object is exhibited for which (K1)–(K3), or (S1*)–(S4*), are separately theorems.

**P2 (Deitmar no-go for undecidability).** For every finitely presented pointed monoid A, deciding whether Hom(A, (R, ·)) is nonempty is decidable for R = Z (NP-complete) and for R = Q (NP ∩ coNP), uniformly in A (MonoidSchemeShadowOfManinsTheorem, 9038dd0). Hence no Σ⁰₁-complete problem is (uniformly) the integer-point problem of base changes of Deitmar F₁-schemes. This covers H10(Z), H10(Q) via Bhargava–Burungale, Manin 7.2 for every B, and the Σ⁰₁-complete fragments of the tiers and semiring packages. Blueprints with relations of length ≤ 3 already express x + y = z, xy = z and x = c, and therefore every finitely presented ring. So the meaningful invariant is the blueprint relation length, with wall 2 | 3, and not "is it over F₁".

**P3 (characteristic one is not a decidability certificate).** 𝔹[Z²] is an idempotent semiring of characteristic one, hence an F₁-object in the sense of Connes–Consani, and its bilinear systems are Σ⁰₁-complete (BooleanGroupSemiringsAndTheIdempotenceWall, c817a36). The rank-1 case is also undecidable: 𝔹[Z] has a Σ⁰₁-complete positive-existential theory (7dfcbde), which corrects the rank-1 expectation of c817a36 and the claim that idempotent length-3 relations never ignite (true for selective relations only). In the two-key law (LengthThreeClosingRelationLaw 8d55ded, BilinearReadOutIgnitionLaw 2eb5f05), F₁-objects natively carry the rank-2 read-out key (monoids and groups of rank ≥ 2) but not the cancellative length-3 key. That key enters only through an imported cancellative group, as in 𝔹[G], or through ring addition.

**P4 (the feasible side factors through F₁-points).**
- (a) Every bounded NP-hardness of gadget type (G) in BooleanGadgetTransferLaw (5671756) is the NP-hardness of a blueprint F₁-point problem, transferred along {0,1} ⊂ R. The {0,1}-solutions of an integer system written with nonnegative coefficients are exactly the F₁-points of the associated blueprint (CountingManinSystemsAtQEqualsOne, §1).
- (b) For B = uv there are Manin systems V_φ with #V_φ(R) = |R^×|·#V_φ(F₁) = |R^×|·#SAT(φ) for every finite field and for Z. For general B, the solutions form exactly #SAT(φ) Aut(β)-orbits (FeasibleManinBilinearSystems, 0eaa0f3, 3.4). So the counting hardness is an F₁ count times a torus factor.

**P5 (the Tits count does not see the hardness).** The q → 1 count of every Manin system with a nonzero right side is 0, by a free G_m action. Its χ_c vanishes and #V(F_q) ≡ 0 mod q − 1 (CountingManinSystemsAtQEqualsOne, item 5). Hence no #P-hardness result factors through the Tits / Kapranov–Smirnov count at q = 1 itself. It factors through the reduced count instead.

**P6 (Λ-structures cannot carry the field-uniform rows).** Frobenius lifts at all primes on O_F force F = Q (Obstructions, ae37d79, K1). The rows uniform in F carry the term log|d_F|/[F:Q] with coefficient (1 + ε): abc_K, sharp Arakelov, arithmetic BMY over E. So their F₁ ingredient cannot be a Λ-structure on O_F. The discriminant term is exactly the classical Arakelov degree of the relative dualising sheaf ω_{O_F/Z}, which is log|d_F|, the norm of the different. That is the arithmetic Riemann–Hurwitz term for O_F → Z. So the d_F-dependence is accounted for classically and is not evidence for a new F₁-structure. Any new content sits in the KS map over Spec Z.

**P7 (Adams-only structures cannot give Stepanov multiplicity).** In a number field, no ring endomorphism of any subring acts as x ↦ x^m on an element of positive height, and no nonzero additive subgroup obeys an integer pole law at an archimedean place (AdamsFrobeniusDescentAndTheArchimedeanGap, 61f6970). If the only Frobenius-type maps are power maps or Adams operations in characteristic 0, high-order vanishing at fixed points is not cheap. The derivation that kills Frobenius pull-backs does not exist (df8e7bb, Lemma 7). On the Habiro / q-line candidate, Adams-fixed points force legs at q = 1 (AdamsFixedPointsForceLegs, 15f4db4). The naive Cartier product formula is neutral (ae37d79, K3). Stepanov interfaces with x-uniform errors are jointly false by Littlewood (6861254). So (AS-St) must contain an archimedean component not generated by Λ-data, with loss of order (main term)^{1/2}.

## 3. The table

Status key: PROVED = unconditional, in this repository or in the literature; ANNOUNCED = statement released, proof not public; AS = conditional on the named hypothesis; OPEN; NO-GO = shown not to factor through the named F₁-kind.

| # | Result | Minimal F₁ ingredient | Hypothesis | Status | Ingredient weaker than result? |
|---|---|---|---|---|---|
| 1 | Sharp arithmetic Arakelov inequality h ≤ (a_L + ε)χ(F,S) + C (master shape, 99768ed) | absolute log cotangent line + KS map + archimedean lemma | AS-KS | ANNOUNCED instances; reconstruction | no (P1a) |
| 2 | abc_K with discriminant term | KS_K(ε) | AS-KS | ANNOUNCED; via F₁ OPEN | no, equivalent (P1a) |
| 3 | Szpiro, Frey height bound | same, via the Legendre cover X(2) → X(1) | AS-KS | ANNOUNCED; OPEN via F₁ | no (P1c) |
| 4 | Effective Mordell / Siegel, Vojta for curves | master inequality at (γ, n+1) | AS-KS | ANNOUNCED | no |
| 5 | Arithmetic BMY, Parshin-type bounds | F₁-surface with Miyaoka local term | AS-Surf + AS-KS | ANNOUNCED | no; AS-Surf has no candidate |
| 6 | Uniform-in-F forms (log\|d_F\| term) | KS over Spec Z + classical Riemann–Hurwitz | AS-KS over Q + transport | ANNOUNCED | Λ on O_F NO-GO (P6) |
| 7 | ERH (Dedekind zeta, all number fields) | Stepanov datum on Spec Z ×_{F₁} Spec Z | AS-St | ANNOUNCED | no, equivalent (P1b); Λ-only NO-GO (P7) |
| 8 | Dirichlet GRH, RH | none needed | — | Lean-verified (Nov 2026), not human-checked | — |
| 9 | abc via Buium δ_p glued | δ_p gives K1 at unramified primes exactly | Λ-type, unconditional | K3 fails at Wieferich zeros (e930d69) | NO-GO as stated |
| 10 | H10(Z) undecidable (MRDP) | — | — | PROVED | NO-GO for Deitmar F₁ (P2) |
| 11 | H10(Q) undecidable | — | Bhargava–Burungale | PROVED (as treated here) | NO-GO for Deitmar F₁ (P2) |
| 12 | Manin 7.2: every nonzero B Σ⁰₁-complete | — | — | PROVED (6ef5a65) | NO-GO for Deitmar F₁; F₁-shadows are finite CSPs with a B-dependent P/NP-c dichotomy (CountingManinSystemsAtQEqualsOne) |
| 13 | Binomial H10: NP-c over Z, NP∩coNP over Q (9038dd0) | Deitmar monoid scheme | — | PROVED | F₁-native |
| 14 | Pairing threshold τ(monomial B) = 2, τ(B_n) = 1 for n ≥ 3 (9038dd0; RankThreeIntegerFactorizationCompletion, a09926a) | F₁-type of B: width w (w = 1 ⇒ τ = 2, w ≥ 3 ⇒ τ = 1, w = 2 open) | — | PROVED | F₁-shadow NP-hardness at k = 1 tracks τ = 1; it predicted τ(B_3) = τ(B_4) = 1, since confirmed (a09926a); the B_2 vector shadow is in P |
| 15 | Tropical incidence: no concurrence wall, NP (85a7245) | tropical semifield (characteristic one) | — | PROVED | F₁-native |
| 16 | Idempotent semirings: B ≠ 0 NP-c (ff2d8ac); 𝔹[G] Σ⁰₁-c for every G with an element of infinite order (c817a36, 7dfcbde) | characteristic one | — | PROVED | F₁-native, yet undecidable already for 𝔹[Z] (P3) |
| 17 | Two-keys law (8d55ded, 2eb5f05) | F₁ carries the read-out key only | — | PROVED | P3 |
| 18 | Box NP-completeness for every B (0eaa0f3) | blueprint F₁-points {0,1} plus Boolean gadget transfer | — | PROVED | F₁-native (P4a) |
| 19 | Box counts κ·#SAT; integer counts \|Aut\|·#SAT (0eaa0f3) | F₁ count times torus factor | — | PROVED | F₁-native (P4b) |
| 20 | Tits count at q = 1 of Manin systems | — | — | PROVED ≡ 0 | the q → 1 count loses the hardness (P5) |
| 21 | Two-unknown quadratic counts #P-complete; permanent as a parabola count (0b3763c, a6fa1e6) | none: x² + βz = ν is a length-3 relation | — | PROVED | not F₁-native |
| 22 | First digit beyond Ax–Katz ⊕P-complete (af92247) | q-adic digits of F_q-counts | — | PROVED | no F₁ meaning known (open) |
| 23 | Effective abc ⇒ hyperbolic three-term families in NP (ec1326f); Manin decidability map (7c6bb1b) | KS with effective constants | AS-KS^eff | AS (composed) | no |
| 24 | ERH ⇒ HN ∈ AM; x² − by² = a NP-hard (Las Vegas) (79fc30c) | Stepanov datum | AS-St | AS (composed) | no |
| 25 | H10 over F_q(t) undecidable (Pheidas, Videla, Shlapentokh) | Frobenius, p-th powers, derivations of the function field | — | PROVED | transport over Spec Z blocked: no ring endomorphism of a number-field subring is an m-th power at a point of positive height, and no additive subgroup obeys an integer pole law at an archimedean place (AdamsFrobeniusDescentAndTheArchimedeanGap, 61f6970); one-relation reduction H10(K) undecidable once D_m is existential (FunctionFieldUndecidabilityTransportDictionary, 1c0d155) |
| 26 | Frobenius / Λ / δ-structures in characteristics p, 1, 0 | Λ-ring points, Buium δ_p | Λ, unconditional | PROVED | logically inert: definable, add no Diophantine content (FrobeniusStructuresAreLogicallyInert, 9fb8c6e); ψ-points P / NP-c / Σ⁰₁-c by relation type (LambdaRingPointsComplexityLadder, f76f336) |
| 27 | Hyperfields (Krasner, sign, tropical, Q/Q^{×2}) | hyperfield quotients | — | PROVED | every hyperfield NP-hard, finite ones NP-complete; Manin bilinear undecidability dies under every quotient tested (HyperfieldDiophantineProblems, f1b4024) |

## 4. Composed AS-conditional results

- **(AS-KS^eff) ⇒ effective abc_K for every K** (02300a0). Then, by EffectiveABCPutsHyperbolicThreeTermFamiliesInNP (ec1326f) and UniformABCCurvesNumberFieldsAndTowers (c7e14e1):
  - Mordell curves y² = x³ + k drop from NEXP to NP;
  - n! + A = y^m is in P;
  - the whole one-dimensional layer of H10 over every number field is decidable except genus one;
  - the open part of the Manin decidability map is genus one plus the abc-inert cores (7c6bb1b).

  This is the strongest AS-conditional statement in this audit. Each arrow is a proved implication from an earlier package, and only the first arrow uses the F₁ hypothesis.
- **(AS-St) ⇒ ERH** (0c3dc0c, with the twisted form). Then Koiran's HN ∈ AM, and Las Vegas NP-hardness of x² − by² = a (79fc30c).

## Open questions

1. Is there any row in which an F₁ ingredient is known that is strictly weaker than the conclusion? None is known (P1).
2. Does (AS-KS) over Q alone, with classical Riemann–Hurwitz, give the uniform-in-F inequality, or does uniformity need the hypothesis over every O_F?
3. 𝔹[Z] is settled (Σ⁰₁-complete, 7dfcbde). Open: (N, max, ·), rank-one Clifford gluing, and 𝔹[N], to which the Boolean shadow of the naive F₁-model of Spec Z retracts.
4. Does the reduced q → 1 count of Spec Z-type objects (Connes–Consani counting distributions) carry any decision-theoretic content?

## Credits

L. Alpöge and coauthor (announcement and statements, December 2026, proofs not public); A. Deitmar; O. Lorscheid; J. Borger; A. Connes and C. Consani; C. Soulé; J. Tits; M. Kapranov and A. Smirnov; A. Buium; L. Szpiro; A. N. Parshin; P. Vojta; S. A. Stepanov; E. Bombieri; J. Lagarias and A. Odlyzko; P. Koiran; T. Pheidas; C. Videla; A. Shlapentokh; M. Bhargava and A. Burungale (arXiv 2611.16130); F. Manin. Earlier packages in this repository are cited by commit in the text.
