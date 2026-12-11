# An existential trichotomy behind the three thresholds: affine, free, coordinatised

Status: informal, not independently audited. Theorems 1, 2 and 4 and Proposition 3 are proved in `Proof.md` (elementary, plus named inputs). The placement table (§3) assembles results of earlier packages, each with its own status. The trichotomy for algebraic interfaces (Conjecture 5) is a conjecture with evidence.

## Question

Three thresholds recur: rank 2 versus rank 3 for one-term integral bilinear systems (and SL_2(ℤ) versus SL_3(ℤ), H_3 versus H_5); point-degree 2 versus 3 for faithful point–line realisability; affine versus bilinear interfaces for fixed-object universality. Is there one structural reason, in the spirit of Zilber's trichotomy (trivial / locally modular / field), for where they sit?

## Answer

Yes, with one essential change: the middle level is not "locally modular". Measured by primitive positive (pp) interpretability, every settled cell of the three threads falls into one of three levels.

| level | definition | decision problem | answer sets of one fixed formula | paradigm |
|---|---|---|---|---|
| **A. affine** | pp-interpretable in a module | linear algebra | cosets (Theorem 1) | affine interfaces; Presburger equalities |
| **M. free** | not affine, decidable, pp-interprets no infinite finitely generated ring | decidable | never all c.e. sets | SL_2(ℤ) (virtually free), rank ≤ 2 one-term systems, free projective planes, (ℤ, +, \|), (ℤ, +, <) |
| **C. coordinatised** | pp-interprets (ℤ, +, ×), or an infinite f.g. ring, or a field with undecidable existential theory | Σ⁰₁-complete (resp. ≡ Th_∃ of the field) | all c.e. sets, one fixed object | H_3(ℤ) ⊂ SL_3(ℤ), rank ≥ 3, Desarguesian planes P²(ℚ) |

The thresholds are the passages **M → C**. In each, the decidable side is governed by a *free* object (a virtually free group, a free projective plane), and the universal side by a *coordinatised* one (a unipotent group with its Mal'cev ring, a Desarguesian plane with its field). The first-order model theory of the free objects is the classical place where Zilber's trichotomy fails: non-abelian free groups are stable, n-ample for every n (so not one-based), and interpret no infinite field; free projective planes are strictly stable and contain no closed configuration. The level A is reached only when one argument of the pairing is fixed.

| | Statement | Status |
|---|---|---|
| Thm 1 | **Affine ceiling.** If M is pp-interpretable (with parameters) in a module over any ring, every pp-definable relation of M is a coset in a transported group structure; every answer set of a fixed pp-formula under affine integer markings is empty or a coset of a subgroup of ℤ^d; Th_pp(M) reduces to linear systems over the module. | proved |
| Thm 2 | **Section test.** In an affine structure, any two nonempty sections R_a, R_b of a pp-definable binary relation are equal or disjoint. Hence: the one-term pairing structures of every rank r ≥ 1 over every domain, every projective plane (incidence), (ℤ, +, <) and (ℤ, +, \|) are **not** affine. | proved |
| Prop 3 | **The middle level is inhabited by the decidable sides.** The rank-1 and rank-2 one-term structures over ℤ, (ℤ, +, \|) and (ℤ, +, <) are in level M: decidable (cited), not affine (Thm 2), and they pp-interpret no infinite finitely generated ring, even with parameters (transmission + Koymans–Pagano). Open projective planes: the same for interpretations without parameters. | proved modulo the cited decidability theorems |
| Thm 4 | **No trichotomy for arbitrary Diophantine structures.** There is a structure whose basic relations are Diophantine over ℤ, whose pp-theory is Σ⁰₁-complete, and which interprets no (ℤ, +, ×) even with first-order formulas. So the trichotomy must be restricted, as Zilber's is (Hrushovski's counterexample). | proved (from ExistentialTransmissionTheorem Thm 4.2) |
| §3 | **Placement table** of every settled cell of the three threads into A / M / C, with the free / coordinatised object that governs it. | assembly |
| Conj 5 | **Trichotomy for algebraic interfaces.** For structures whose basic relations are fibres of bilinear maps over a ring of integers (plus constants and ≠), exactly one of A, M, C holds; in particular no algebraic interface has an undecidable pp-theory without interpreting a ring. | conjecture with evidence |

## Corollaries and how known results fit

| Known result | Level, and why |
|---|---|
| Affine ceiling for fixed objects (FixedObjectUniversalityForDecisionProblems, Thm C) | Theorem 1: the special case of interfaces with one argument fixed |
| Rank ≤ 2 one-term over ℤ decidable; rank ≥ 3 universal (RankLawForIntegralBilinearForms; Shitov) | M → C; the governing group passes from virtually free SL_2(ℤ) to SL_3(ℤ) ⊃ H_3(ℤ) |
| Rank 2 universal over ℚ, ℤ_(p) (unit mechanism) | C: the Borel subgroup K^× ⋉ K of SL_2(K) is a coordinatised solvable group (the affine group of K interprets K) |
| Point-degree ≤ 2 trivial, = 3 universal over every infinite field (DesarguesForcingAndTheConcurrenceWallAtThree) | M → C inside one plane: degree ≤ 2 schemes are open (ConfinementAndTheConcurrenceWall); confined degree-3 configurations (Desargues 10_3, Pappus 9_3) are Hilbert's coordinatisation axioms |
| Realisability in free planes linear-time at every degree (ConfinementAndTheConcurrenceWall) | M: free plane, no wall |
| Two keys ⇔ pe-interpretation of arithmetic (ExistentialTransmissionTheorem) | the C level, characterised intrinsically |
| Every f.g. non-virtually-abelian nilpotent group: fixed universal system (FixedSystemUniversalityInNilpotentGroups; Garreta–Miasnikov–Ovchinnikov) | C, coordinatised by the Mal'cev ring |
| Equations in hyperbolic and virtually free groups decidable (Rips–Sela, Dahmani–Guirardel, Diekert–Elder) | M |
| First-order: f.g. solvable group decidable iff virtually abelian (Ershov, Romanovskii, Noskov) | the first-order shadow of M → C for solvable groups; at the pp level the middle is much larger |

**Refinement from the same release.** AlternatingTwoPathInterpretsDivisibilityArithmetic shows that the alternating two-edge path (dual pairing λ* = 0) pp-interprets positive existential (ℤ; +, |), and IsotropicBlocksAreLocallyTame that isotropic blocks define only such relations locally. So the free level M of the bilinear threshold contains, and conjecturally is locally bounded by, Lipshitz–Bel'tyukov divisibility arithmetic.

**New corollary (Theorem 2).** None of the decidable sides of the thresholds is "linear" in the model-theoretic sense: already the rank-1 relation xy = 0 has sections {0} and ℤ that meet without being equal. So any explanation of the thresholds that identifies the decidable side with one-based or locally modular behaviour is false at the pp level; the decidable side is the free level M. This corrects the naive Zilber-type formulation of the question.

## Prior art

- Zilber's trichotomy conjecture; Hrushovski's counterexample (a new strongly minimal set, 1993); Hrushovski–Zilber Zariski geometries; Peterzil–Starchenko (o-minimal trichotomy); Hrushovski–Pillay (one-based groups: definable sets are Boolean combinations of cosets). Cited by name, not opened.
- Bodirsky–Jonsson–von Oertzen, arXiv 1005.1141 (abstract opened): every first-order expansion of (ℚ; +) is quantifier-free Horn definable, or has a constant tuple in every relation, or pp-defines everything first-order definable. This is a definability trichotomy of the same shape, for expansions of a group, at the complexity level P / NP-hard.
- Sela (stability of free groups), Ould Houcine–Tent (arXiv 1205.0929, cited by name, not opened: torsion-free hyperbolic groups are n-ample for all n), Byron–Sklinos (arXiv 1512.07922, abstract opened) and Sklinos (arXiv 2012.14468, Theorem 1, opened: no infinite field is interpretable in the theory of non-abelian free groups).
- Hyttinen–Paolini (arXiv 1811.03351, opened): open projective planes, complete, strictly stable, decidable.
- Garreta–Miasnikov–Ovchinnikov (rings and algebras, arXiv 1805.02573; solvable groups): dichotomies "e-interprets a ring of integers or tame" in their classes. Ciobanu–Garreta (2204.13946): abelian predicates in RAAGs and hyperbolic groups.
- Lipshitz (∃Th(ℤ, +, |) decidable); Presburger.

What we did not find: a statement that the decidable sides of these thresholds sit in a common pp-level distinct from the affine one, or the free/coordinatised description of the three thresholds. The theorems proved here are short; the content is the classification and the correction of the naive analogy.

## Open questions

1. Conjecture 5, in particular: is rank-two one-term completion over ℤ[1/p] in M or C? It is governed by SL_2(ℤ[1/p]), whose Borel subgroup contains a Baumslag–Solitar group; the Diophantine problem of BS(1, n) is open. This is the cell where a fourth behaviour (undecidable, no interpreted ring) could appear inside algebraic interfaces.
2. Is the rank-2 one-term structure over ℤ pp-interpretable in a virtually free group with rational constraints, and conversely? (It reduces to such equations; an exact bi-interpretation would make "level M = free" a theorem for the rank threshold.)
3. Do free projective planes interpret an infinite field or group (first-order)? A negative answer would make the plane case match the group case (Sklinos) exactly.
4. Is level M closed under finite products and pp-interpretation (no two M-structures combine to C)? False in general: two decidable pieces can combine to a universal one (one-term rank 2 plus a second term), so the right closure class has to be identified.

## Credits

B. Zilber; E. Hrushovski; A. Pillay; Y. Peterzil, S. Starchenko; M. Bodirsky, P. Jonsson, T. von Oertzen; M. Bodirsky, M. Pinsker; Z. Sela; A. Ould Houcine, K. Tent; A. Byron, R. Sklinos; T. Hyttinen, G. Paolini; A. Garreta, A. Miasnikov, D. Ovchinnikov; L. Ciobanu, A. Garreta; Yu. Ershov, N. Romanovskii, G. Noskov; L. Lipshitz; M. Presburger; P. Koymans, C. Pagano; M. Bhargava, A. Burungale; V. Diekert, M. Elder; F. Dahmani, V. Guirardel; Y. Shitov; A. Mal'cev; D. Hilbert. Earlier packages: ExistentialTransmissionTheorem, FixedObjectUniversalityForDecisionProblems, RankLawForIntegralBilinearForms, UnifiedProductReadoutLaw, DesarguesForcingAndTheConcurrenceWallAtThree, ConfinementAndTheConcurrenceWall, FixedSystemUniversalityInNilpotentGroups.
