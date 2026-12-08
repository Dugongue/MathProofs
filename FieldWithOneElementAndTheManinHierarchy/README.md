# The field with one element and the Manin hierarchy: index

**Status:** index of twelve packages. All are informal and not independently audited. Unconditional results and results conditional on a named absolute-shtuka / F₁ hypothesis (AS, with an explicit property list) are kept apart throughout. The announced construction of absolute shtukas and the announced ERH proof (L. Alpöge and coauthor, December 2026; statements released, proofs not public) are used only as named hypotheses.

## Question

An announcement describes a candidate geometry over the field with one element in which Spec Z is a curve with the primes as closed points, together with a new proof of the Extended Riemann Hypothesis. If F₁-geometry is real, is it the common basis of those results and of our Manin hierarchy, that is, the decidability, complexity and hierarchy results for Diophantine and bilinear systems? These packages test that view from four sides:
- Diophantine problems over F₁-algebras;
- Spec Z as an F₁-curve and the transport of function-field undecidability;
- Frobenius lifts, Λ-rings and characteristic one;
- counting at q → 1, together with a result-by-result audit.

## Answer in one paragraph

Over F₁ proper, everything is decidable, and at most NP for point problems. This covers Deitmar monoid schemes, sign blueprints, Λ-ring points with relations of length ≤ 2, every finite hyperfield, selective characteristic-one semirings, and Frobenius structures in characteristics p, 1 and 0. Undecidability enters through four channels:
- a cancellative length-3 relation (ring addition);
- a non-selective idempotent semiring containing an element of infinite order: the Boolean Laurent semiring 𝔹[t, t⁻¹], the base change of the F₁-torus to 𝔹, is already Σ⁰₁-complete;
- free λ-generators;
- a variable Frobenius index.

The q → 1 point count is a rank-0 truncation. It is 0 on every Manin system, so it cannot see their #P-hardness, which survives in the reduced count. On Spec Z, Borger's Λ-geometry has no genuine surface (Spec Z ×_{F₁} Spec Z = Spec Z). Adams Frobenius reaches algebraic points only at roots of unity. No additive subgroup of a number field obeys an integer pole law at an archimedean place. Together these locate the missing "new archimedean component" precisely. For the announced analytic results, every F₁ ingredient identified so far is equivalent to its conclusion. So F₁ is a common basis for the feasible side of the hierarchy, a common language for the announced inequalities, and not a basis for undecidability.

## Packages

### Diophantine problems over F₁-algebras

| Package | Commit | Main statement | Status |
|---|---|---|---|
| [BooleanLaurentSemiringIsUndecidable](../BooleanLaurentSemiringIsUndecidable/) | 7dfcbde | 𝔹[Z] = 𝔹[t, t⁻¹] (finite subsets of Z, union, Minkowski sum) has a Σ⁰₁-complete positive-existential theory with constants {0}, {1}. The same holds for 𝔹[G] whenever G has an element of infinite order, and for K[G] for every zero-sum-free entire idempotent K (formal tropical Laurent polynomials). Scalar Manin systems over 𝔹[Z] are Σ⁰₁-complete. The selective quotient is in NP. | proved (from DPRM) |
| [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/) | a09926a | τ(B_3) = 1: one-pairing systems u_i·v_j = c on Z³ are Σ⁰₁-complete (previously n ≥ 5). Equivalently, integer factorization completion with inner dimension 3 is undecidable. Inner dimension 1 is NP; inner dimension 2 is open. τ = 1 for all unimodular forms of rank ≥ 3. | proved; w = 2 open |
| [BlueprintRelationLengthAndTheManinHierarchy](../BlueprintRelationLengthAndTheManinHierarchy/) | b29fdc3 | Blueprint relations of length ≤ 2 form the F₁-defined level. Sign blueprints reduce to binomial systems and are decidable. Id(Z) = (N, gcd, ·) is NP-complete although it shares its monoid with (N, +, ·), so no undecidable level is F₁-defined. Cancellative and free idempotent length-3 relations ignite; selective ones stay NP. No finite-type length-≤ 2 F₁-model carries H10(Z). | proved except (N, max, ·) and 𝔹[N]; one result AS-conditional |

### Spec Z as a curve over F₁

| Package | Commit | Main statement | Status |
|---|---|---|---|
| [AdamsFrobeniusDescentAndTheArchimedeanGap](../AdamsFrobeniusDescentAndTheArchimedeanGap/) | 61f6970 | No ring endomorphism of a subring of a number field acts as x ↦ x^m on an element of positive height. The Adams Frobenius of Z[q^{±1}] descends along q ↦ a, with a algebraic, iff a is a root of unity of order prime to m, where it is the Artin symbol. In characteristic 0, no nonzero additive subgroup obeys an integer pole law at an archimedean place. In characteristic one there is no Artin–Schreier, and the Viro tropical hyperfield escapes both obstructions. The archimedean gap is stated as G1–G5. | proved |
| [FunctionFieldUndecidabilityTransportDictionary](../FunctionFieldUndecidabilityTransportDictionary/) | 1c0d155 | A tool-by-tool dictionary from F_q(t) to Spec Z covering the undecidability proofs of Pheidas, Videla, Shlapentokh, Eisenträger and Denef, with AS properties AS-F, AS-P, AS-∞, AS-D, AS-W, AS-KS, AS-Def. One-relation reduction: H10(K) is undecidable once D_m(𝔭) = {v(y) = m^s v(x)} is existentially definable. H10(Q) is a theorem, not AS-conditional. Q^ab sits in the F̄_q(t) column. | reductions proved; AS rows conditional |
| [ArithmeticSurfaceOverF1AndManinSections](../ArithmeticSurfaceOverF1AndManinSections/) | 41a5721 | The candidate surface models collapse (Borger, Durov); the q-line is the only genuine surface. F₁-defined sections are binomial and NP-complete over Z, while length 3 gives full H10. The two-keys law is a non-F₁ cancellative relation on an F₁-torus of rank ≥ 2. AS-conditional chains: AS-KS ⇒ abc_K ⇒ Z Diophantine in every multiquadratic field; AS-W + AS-D ⇒ ERH ⇒ HN ∈ AM. Σ⁰₁-complete rows are AS-invariant. | §§1–3 unconditional; §4 conditional |

### Frobenius lifts, Λ-rings and characteristic one

| Package | Commit | Main statement | Status |
|---|---|---|---|
| [LambdaRingPointsComplexityLadder](../LambdaRingPointsComplexityLadder/) | f76f336 (+ce53446) | The Frobenius-fixed elements of a toric Λ-ring are ±M ∪ 0, quantifier-free definable from ψ_2, ψ_3. Borger F₁-points: P with ≤ 2-term relations, NP-complete with 3-term relations, Σ⁰₁-complete with free λ-generators. Witt retract: H10_Z(W(A)) = H10_Z(A). Buium δ_p on Z is the Fermat quotient and adds no definability. | proved |
| [HyperfieldDiophantineProblems](../HyperfieldDiophantineProblems/) | f1b4024 | Every hyperfield has NP-hard H10, and every finite hyperfield (Krasner, sign, Q_p/Q_p^{×2}, F_q/G) is NP-complete. Quotient lemma. Tropical is NP-complete; phase and triangle are decidable. Bilinear undecidability dies under every quotient tested. | proved; partly cited |
| [FrobeniusStructuresAreLogicallyInert](../FrobeniusStructuresAreLogicallyInert/) | 9fb8c6e | Frobenius in characteristic p, in characteristic one (the arithmetic site is decidable) and in global characteristic 0 is definable and adds no Diophantine content, and local (W(F̄_p), δ) is decidable. A variable Frobenius index gives H10 of the index ring. Conditional on definability, an absolute-shtuka Frobenius adds nothing. | proved; one proposition conditional |

### Counting at q → 1, and the audit

| Package | Commit | Main statement | Status |
|---|---|---|---|
| [CountingManinSystemsAtQEqualsOne](../CountingManinSystemsAtQEqualsOne/) | 43aba43 (+c79d252) | The Tits count P(1) is a rank-0 truncation; Deitmar's F₁ count is the q = 2 count. For Stanley–Reisner monoid schemes P(1) = 1, while every fixed-q, Deitmar and integer box count is #P-complete. Idempotent length-2 relations make P(1) #P-complete. Every Manin system with a nonzero right side has P(1) = 0 (free G_m), but for B = uv the reduced count is #SAT, parsimoniously, at every q. F₁-shadows of Manin systems obey the CSP dichotomies, unlike the B-uniform integer theorem. The k = 1 shadow tracks τ(B) = 1; it predicted τ(B_3) = τ(B_4) = 1, since confirmed. | proved |
| [FieldWithOneElementCommonBasisAudit](../FieldWithOneElementCommonBasisAudit/) | 5efa0ce (+bb71665) | 27-row table: result → minimal F₁ ingredient → named hypothesis → status. Equivalence trap: Kodaira–Spencer axiom ⇔ abc, twisted Stepanov ⇔ ERH. Deitmar no-go for undecidability. Characteristic one is not a decidability certificate. The feasible side factors through F₁-points. Λ on O_F cannot carry the field-uniform rows. Adams-only structures cannot give Stepanov multiplicity. | propositions proved or composed; AS rows conditional |

## Named hypotheses

- **AS-KS:** an absolute log cotangent line on Spec O_{F,S} of degree [F:Q]χ(F,S), with a Kodaira–Spencer map: local orders, an archimedean log-derivative lemma, and a degree formula. **AS-KS^eff** has effective constants.
- **AS-St / AS-W + AS-D:** a Frobenius correspondence of every degree on a self-product of Spec Z with a diagonal, a derivation killing Frobenius pull-backs, Riemann–Roch counts, and Weil-type positivity.
- **AS-Surf:** an arithmetic surface over the F₁-curve with Chern numbers and Miyaoka's local term.
- **AS-def:** the AS Frobenius and derivation act with existentially definable graphs.
- **AS-a, AS-b:** an F₁-model of Spec Z whose coordinate monoids contain a unit of infinite order with a retraction.
- Other hypotheses are named where used: ERH (announced), abc in the stated form, and Bhargava–Burungale (arXiv 2611.16130), which is treated as proved in this repository.

## Strongest results

- **Unconditional.**
  - The Boolean Laurent semiring 𝔹[t, t⁻¹] has a Σ⁰₁-complete Diophantine problem, while the F₁-torus itself and its selective quotient are decidable.
  - τ(B_3) = 1: integer factorization completion with inner dimension 3 is undecidable.
  - Adams Frobenius descent and the archimedean pole-law theorem, which locate the missing archimedean component.
  - Every hyperfield has NP-hard H10.
  - The Tits count of every Manin system is 0, while the reduced count stays parsimoniously #P-complete.
- **AS-conditional.**
  - AS-KS with effective constants ⇒ effective abc over every number field ⇒ Z existentially definable in every multiquadratic field, Mordell curves in NP, and the one-dimensional H10 layer over every number field decidable away from genus one.
  - AS-W + AS-D ⇒ ERH ⇒ Hilbert's Nullstellensatz in AM.
  - Σ⁰₁-complete rows are invariant under every listed AS property. H10(Q) needs no AS, and H10(Q^ab) is reached by none.

## Corrections to earlier packages

- BooleanGroupSemiringsAndTheIdempotenceWall (c817a36), §6: the rank-1 case 𝔹[Z] is not blocked by the bound M > xy. A digit window enforces the needed bound, and 𝔹[Z] is Σ⁰₁-complete (7dfcbde).
- SemilatticeMethodsForManinIndex (35f36b7) and LengthThreeClosingRelationLaw (8d55ded): "idempotent length-3 relations do not ignite" holds for *selective* relations only.
- MonoidSchemeShadowOfManinsTheorem (9038dd0), open question 1: τ(B_3) = 1 (a09926a), and τ(B_4) = 1 as a unimodular form of rank 4. The dot product on Z² remains open.

## Open questions

1. (N, max, ·), rank-one Clifford gluing, and 𝔹[N], to which the Boolean shadow of the naive F₁-model of Spec Z retracts.
2. τ(B_2): its F₁ vector shadow is in P, which suggests τ = 2.
3. Lengths 3 and 4 over Q/Q^{×2} (Hilbert symbols); NP-hardness of Manin systems for every nonzero B over finite hyperfields.
4. Is any F₁ ingredient known that is strictly weaker than an announced conclusion? None is known.
5. An object satisfying the archimedean gap conditions G1–G5: infinity must become ultrametric without becoming idempotent, and the link to the field must be a definable relation, not a map.

## Credits

L. Alpöge and coauthor (announcement, December 2026); A. Deitmar; O. Lorscheid; J. Borger; N. Durov; A. Connes and C. Consani; C. Soulé; B. Toën and M. Vaquié; J. Tits; M. Kapranov and A. Smirnov; A. Buium; M. Krasner; O. Viro; M. Baker and N. Bowler; J. Jun; T. Pheidas; C. Videla; A. Shlapentokh; K. Eisenträger; J. Denef; L. Lipshitz; M. Bhargava and A. Burungale; F. Manin; Y. Matiyasevich, J. Robinson, M. Davis and H. Putnam. Each package lists its own sources.
