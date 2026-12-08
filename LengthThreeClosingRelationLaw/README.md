# The length-three closing-relation law, and why no single invariant works

**Status:** informal, not independently audited. The decoupling lemma and the independence theorem are proved here. The other statements are proved results of earlier packages, organised. The level-two pattern is stated as a conjecture with its supporting instances and a counterexample class. Nothing here is Lean.

## Summary

The companion package [BilinearReadOutIgnitionLaw](../BilinearReadOutIgnitionLaw/) isolates a **read-out axis**: undecidability is created when a structure interprets (Z², +, C), and rank 1 is a ceiling. This package isolates a second, independent **length axis**.

1. **Length law.** In each family of the programme with a "number of terms" parameter, atoms of length ≤ 2 are expressible in a *single* operation: the multiplicative monoid, one pairing, or one free construction step. Their p.e. theory is the theory of that operation alone. Length 3 is the first length that couples two operations, and it is where undecidability enters, provided the length-3 relation is **cancellative**. Instances: monomials (2 | 3), pairing terms for monomial B (1 | 2), modular-cut generators (2 | 3), point-degree (2 | ≤ 4). Corrections from our own results: idempotent and tropical length-3 relations do not ignite, and with conics the wall moves to 2 because a residual-degree-2 step hides a third term.
2. **Independence theorem (negative).** Neither axis, nor any of the numerical parameters used in the programme (terms per equation, rank, number of unknowns, dimension, number of special points), determines decidability on its own. Each has two stock problems with equal value and opposite status. Ignition needs **both** keys, plus, in the transmitted case, an undecidable base.
3. **Level-two pattern (conjecture, false in general).** In every threshold family over a finitely generated base, the largest proved-decidable level is ≤ 2, and its proof is one-dimensional. Families built over constructed PAC fields violate this (fragment jumps can be put at any level), so the pattern can hold at most for finitely generated data.

---

## 1. The length law

**Definition.** Let a problem family consist of conjunctions of atoms in a fixed signature. The *length* of an atom is the number of its additive terms, counting a nonzero constant as one term. So x + y = z has length 3, xy = z has length 2, a·m₁ = b·m₂ (two monomials) has length 2, and B(u, v) = c with monomial B has length 2 in each coordinate. A length-3 relation is **cancellative** if it is the graph of a cancellative operation, x + y = z in a group or cancellative monoid.

**Lemma 1 (length-two decoupling).**
- (a) Over a commutative ring R, a conjunction of atoms a·m₁ = b·m₂ (m_i monomials, a, b constants) is a p.e. formula in the multiplicative reduct (R, ·, constants). Hence two-monomial solvability over R is the p.e. theory of (R, ·) with constants. Over Z it is decidable, since the full theory of (Z, ·) is (Skolem arithmetic, Mostowski 1952, with signs handled separately). MonoidSchemeShadowOfManinsTheorem (9038dd0) gives the exact complexity: NP-complete over Z, NP ∩ coNP over Q.
- (b) For a monomial integral bilinear B, a one-term equation a·B(u, v) = c is, coordinatewise, a conjunction of two-monomial atoms in the coordinates of u and v. So one-term systems for monomial B are an instance of (a) over Z.
- (c) In incidence geometry, a construction step whose new flat is determined by ≤ 2 generators of a modular cut is a free extension. Its realisation space is an open subset of a vector-bundle tower over the previous one (Grassmann's dimension formula). No closing equation is added.

*Proof.* (a) and (b) are syntactic: each atom involves only products of unknowns and constants, so it is an atom of the multiplicative reduct. (c) is Theorem 1 of ModularCutConcurrenceWallInEveryRank (5e724bc). □

So length ≤ 2 never couples two operations: the multiplicative monoid alone, or the free extension alone, decides it.

**Theorem 2 (length 3 is sufficient where cancellative; prior results organised).**

| family (package, commit) | length ≤ 2 side | length 3 side |
|---|---|---|
| monomials per equation over Z, Q (MonoidSchemeShadowOfManinsTheorem, 9038dd0) | binomial: NP-complete over Z, NP ∩ coNP over Q (Lemma 1(a)) | ≤ 3 monomials (x + y = z, xy = z, x = c) carry full H10, undecidable over Z, and over Q granting Bhargava–Burungale (arXiv 2611.16130) |
| pairing terms per equation, fixed nonzero integral B (PortfolioTop30/ManinExtensions §3, 2c33be3; 9038dd0 Thm 7) | one term, B scalar, right sides 0, 1: linear time; one term, monomial B: Lemma 1(b) | two terms with ±1 coefficients plus a constant: Σ⁰₁-complete for every fixed nonzero B. The addition gate (zx+1)(zy+1) = z²(xy+1)+1 is exactly a length-3 relation simulated by two pairings |
| internal width of B: dot product B_n on Z^n (9038dd0) | — | one pairing suffices for n ≥ 5, because one output coordinate u·v = Σ u_i v_i already contains a length-3 relation xy + q·1 = 0 |
| modular-cut generators per construction step, every rank (ModularCutConcurrenceWallInEveryRank, 5e724bc) | ≤ 2 generators: smooth rational realisation spaces, decidable over every field (Lemma 1(c)) | a 3rd generator is the first closing condition (Dedekind: the free modular lattice on 3 generators is not distributive). One assertion of an explicit von Staudt program realises PGL₃(k) × {f = 0}, so it carries Th_∃⁰(k) |
| point-degree of incidence configurations (ConcurrenceTwoStratumFieldFreeAndFeasible, db9d776; BoundedDegreeConcurrenceUniversality, 60aced4) | point-degree ≤ 2 (τ = 0): realisable over every infinite field iff a partial linear space; explicit witness; AC⁰ | point-degree ≤ 4: ≡ Th_∃⁰(K) for every infinite K. Degree 3 OPEN |

**Corrections from our own results (where the naive law fails).**
- *Cancellation is necessary.* Tropical incidence realisability has length-3 relations (the maximum attained twice) at every size. It is still Γ-independent, in NP and polyhedral, with no wall (TropicalConcurrenceWall, 85a7245). Over finite and tropical idempotent semirings every fixed nonzero B is NP-complete, not undecidable (IdempotentSemiringBilinearSystems, ff2d8ac). No normal band carries even a one-term row gadget (SemilatticeRowGadgetNoGo, ca29aa3). In 𝔹[G] the length-3 relation that ignites is the *group* operation inside Minkowski sums (cancellative), not union (BooleanGroupSemiringsAndTheIdempotenceWall, c817a36).
- *Hidden terms in nonlinear steps.* With conics the wall is at 2 objects: one residual-degree-2 line–conic step through y = b f(t)² with b a prime-field non-square already gives PGL₃(k) × {f = 0} with no assertion (CurvedIncidenceWallAtTwo, 893b336). Bézout's residual degree d counts as d − 1 hidden terms, and the square-class condition decides whether the hidden term is free. Over quadratically closed k it is free, and the wall returns to 3, as the length law predicts.

**Prediction A (dot products).** The internal-width row predicts τ(B) = 1 exactly when some output coordinate of B contains a cancellative length-3 relation after the frame is pinned. For B₂ = u₁v₁ + u₂v₂ that coordinate has length 3, so the law predicts τ(B₂) = 1. This agrees with the conjecture "τ(B) = 2 iff B monomial" of 9038dd0, which we do not prove. The obstacle is a value-transfer gadget between unknowns using only one-term atoms. The n ≥ 5 proof uses the spare coordinates for that.

**Prediction B (point-degree 3).** In every family where the closing relation has been isolated (monomials, modular cuts, pairings), the first cancellative length-3 level is already universal. The law therefore predicts that point-degree-3 configurations are universal: Real_{≤3}(K) ≡_m Th_∃⁰(K) for every infinite field K. Status: conjecture. 60aced4 proves that the cross-ratio method cannot reach degree 3, so a proof needs a different gadget. Murphy's-law counts (MurphysLawAtTheConcurrenceWall, d896afd) show one assertion per equation suffices, which is consistent with the prediction.

## 2. Two keys, and why no single invariant works

**Theorem 3 (independence).** None of the following parameters determines decidability on the programme's stock: number of terms per atom, rank of the read-out group, number of unknowns, dimension of the base, number of special points. For each there are two problems with the same value and opposite status. Moreover the length key and the read-out key are independent: each can be present at full strength with the other absent and the problem decidable.

*Proof by table.* Every entry is a proved result, cited.

| parameter | value | decidable instance | undecidable instance |
|---|---|---|---|
| length 3, cancellative | present | Presburger (Z^ρ, +), any ρ; (Z, +, \|) (Lipshitz 1978) | (Z², +, C) (BilinearReadOutIgnitionLaw Thm 1(d)) |
| length 3, cancellative, plus unbounded special points | present | concurrence over C, R, Q_p, Q^tr: no wall at any degree (RelativeConcurrenceWallEveryField, 133cec5) | concurrence over Q: ≡ H10(Q) (Sturmfels 1987 reduction; undecidable granting Bhargava–Burungale) |
| read-out rank | ≥ 2 | (Z^ρ, C) (BilinearReadOutIgnitionLaw Thm 1(b)); binomial systems, rank unbounded (9038dd0) | 𝔹[Z²] (c817a36); F₂ ⊔ Z² (5840f41) |
| number of unknowns | unbounded | tropical incidence (85a7245); idempotent semirings (ff2d8ac) | H10(Z) |
| real dimension of the base | 2 | continuous complex functions of one variable, C(C, C) (ContinuousComplexFunctionsOneVariable, 7baa59b); C⁰ germs at 0 ∈ R² (ContinuousGermProblemsInThePlane, 191908c) | real continuous functions on R², and every ring between Nash and C⁰ (RealFunctionRingsDimensionDichotomy, 733a8cc) |
| complex dimension | 1 vs 2 | C^ω(C), C^∞(C) with constant z (fa2f6f0, 84bc62c) | O(C²) (HilbertTenthEntireTwoVariables, 52eb7e9) |
| left unknowns over Z | r = 2 | BLIN_2 (FewLeftUnknowns, 62bb01f) | — (r ≥ 12) |

The real-dimension row shows that topological dimension is not the invariant: C(C, C) and C(R², R) have bases of the same real dimension and opposite status. What differs is the value field. Real-valued functions on R² can use sign conditions (an open semialgebraic target g > 0 in 22299be), and complex-valued functions on C cannot. We offer this as a reading, not a theorem. Complex-valued functions become undecidable only at complex dimension 2 (HilbertTenthSandwichFunctionRings, 8ea4eab). □

**Corollary (two-key ignition).** On the stock, undecidability by creation occurs exactly where both keys are present: a cancellative length-3 relation and a read-out of rank ≥ 2 with a variable generator, or a bilinear read-out. Undecidability by transmission occurs where the length key is present and the base already carries arithmetic (Th_∃⁰(K) undecidable). We know no stock problem that is undecidable with either key absent, other than problems whose undecidability is imported from the presentation (Pierce stalks, pseudo-finite F_X, computable locally finite semilattices). See CreateTransmitImportChannelsOfUndecidability.

**Verdict on a single invariant.** A single totally ordered invariant can always be manufactured: set it to 0 on decidable problems and 1 otherwise, which is monotone under interpretation. A *structural* single invariant would have to be the meet of two independent ones, by Theorem 3. The honest answer is two axes, length and read-out rank, with the base arithmetic as a third coordinate in the transmitted case.

## 3. The level-two pattern (conjecture)

**Observation.** In every threshold family over a finitely generated base, the largest proved-decidable level is ≤ 2, and each decidability proof at that level is one-dimensional.

| family | decidable up to | one-dimensional reason | first proved undecidable | gap |
|---|---|---|---|---|
| left unknowns r, BLIN_r (62bb01f, cc5ba3f) | 2 | multipliers on P¹: binary forms, Thue, Pell orbits | 12 | 3..11; r = 3 contains integral points on plane curves |
| products H_n (2cb24ec, 8282c17, dee84cd) | 2 | one quadratic (shift-and-bound, Grunewald–Segal) | 99 (conditional on a preprint) | 3..98; H_3 open |
| unknowns in H10(Z) | 2 under effective Siegel; degree ≤ 3 unconditionally (d65d761) | curves | 9–11 (literature) | 3.. |
| monomials (9038dd0) | 2 | multiplicative monoid | 3 | none |
| modular-cut generators (5e724bc) | 2 | Grassmann; free extensions | 3 | none |
| point-degree (db9d776, 60aced4) | 2 | partial linear spaces, explicit curve witness | 4 | 3 |
| real dimension of base (a16c5ec, 733a8cc) | 1 | curves (chain criteria) | 2 | none |
| local dimension, C⁰ germs (4c0fc43, 3491b9e) | 2 | link is a curve | 3 | none |
| curve families over P¹, number of degenerate fibres (535392b) | 2 | isotrivial over C*, quasiconvexity | — | — |

**Conjecture 4 (level two).** For every threshold family whose instances have finitely generated data, no level ≥ 3 is fully decidable unless the whole family is (as in the tropical and idempotent families).

**Counterexample class (so the conjecture needs "finitely generated").** Over computable PAC fields, fragment degrees can jump at any prescribed level in (unknowns, degree), including composite levels and levels off the one-unknown axis (FragmentJumpPositionsOverPACFields, 96aad9b; FragmentDegreeSequencesOfComputablePACFields, c121a09). These families are decidable at level 3 and beyond and undecidable later. All their undecidability is imported from a c.e. set coded into the algebraic part.

**Gap observation.** Gaps appear in families over Z or Q (r, H_n, unknowns, and point-degree over Q). They do not appear in families where each level adds a key (monomials, generators) or adds a topological dimension (real and germ dimension). Inside every gap sits a problem on integral points of curves or surfaces: plane curves at r = 3, product × Pell at H_3, cubic surfaces and three cubes in H_4. Effective control of such points (effective Siegel and beyond) is exactly what is missing. Point-degree 3 is the exception: there the gap is a gap of method (Prediction B).

## Open questions

1. τ(B₂) = 1 (Prediction A), and the full dot-product range Z²–Z⁴.
2. Point-degree-3 universality (Prediction B).
3. Is there a finitely generated family with a fully decidable level 3 and an undecidable level beyond it? This would refute Conjecture 4.
4. Make "hidden terms" precise for general Bézout steps (quadrics in P^N, cubics).

## Credits

Skolem (1930) and Mostowski (1952) for multiplicative arithmetic; Grassmann and Dedekind for the modular-cut picture; von Staudt; Sturmfels (1987) for realisation over Q; Lipshitz (1978); Bhargava–Burungale (arXiv 2611.16130); Davis–Putnam–Robinson–Matiyasevich. Programme packages cited by name and commit.
