# Locality and the fixed-object hierarchy

Status: informal, not independently audited. All theorems are proved in full in `Proof.md`. External inputs: DPRM, Gaifman's locality theorem, the Friedberg–Muchnik theorem, and earlier packages of this repository, each named where used.

## The question

Earlier packages proved *fixed-object universality* in many settings: one fixed CW pair, lattice, matroid, plane configuration, nilpotent group or system over SL₃(ℤ) whose answer sets, as two integer parameters vary, are exactly the computably enumerable sets (FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality, FixedSystemUniversalityInNilpotentGroups, FixedSystemsInArithmeticGroupsAndMinimality). In each case the uniform decision problem was undecidable and a single fixed object turned out to be universal. Is that a law, "undecidable ⇔ some fixed object is universal", and if not, what separates the two?

## The hierarchy

Let M be a computable structure in a finite language. A *port* is an injective computable map ν : ℕ → M^k (numerals). Positive-existential (pe) formulas may use parameters.

| Level | Definition |
|---|---|
| L0 | the pe-diagram of M (pe sentences with parameters) is undecidable |
| L1 | the pe-diagram is Σ⁰₁-complete |
| L2 | some fixed pe formula φ(z̄) and port ν have a Σ⁰₁-complete answer set {n : M ⊨ φ(ν(n))} |
| L3 (*programmable*) | some fixed pe formula φ(ȳ, z̄) and port ν satisfy M ⊨ φ(ν(e), ν(n)) ⟺ n ∈ W_e, for all e, n |

L3 ⇒ L2 ⇒ L1 ⇒ L0. L3 is the fixed-object universality of the earlier packages, and at L3 the full index-set table of FixedObjectUniversalityForDecisionProblems (Cor. 2.2) holds for the one fixed formula.

## Main theorems

**Theorem A (creation collapses the hierarchy).** If M positive-existentially interprets (ℤ, +, ×) or (ℕ, +, ×), with parameters, then M is programmable, with the port given by computable representatives of the interpreted numerals. In particular every structure with the two keys of ExistentialTransmissionTheorem is programmable.

**Theorem B (locality obstruction).** Suppose every ball of the Gaifman graph of M contains only finitely many numerals of the port. This holds for every port if the Gaifman graph is locally finite. Then for every pe formula φ(ȳ, z̄) with parameters, the sections {n : M ⊨ φ(ν(e), ν(n))}, e ∈ ℕ, fall into at most 2^J classes modulo finite sets, where J is the number of disjuncts of φ. The same holds for first-order formulas, with a bound depending on φ. Hence **a structure with a locally finite Gaifman graph is never programmable**, for any port, even with first-order formulas.

**Theorem C (highly computable structures have no universal fixed formula).** If M is computable, has a locally finite Gaifman graph, and its neighbourhood function is computable, then every fixed pe (or first-order) formula has a *decidable* answer set along every computable port. So L2 fails, although L1 may hold.

**Theorem D (sharp separations).** Each implication of the hierarchy is strict, already for computable structures with a locally finite Gaifman graph:
- L0 without L1: a computable binary word (ℕ, 0, S, P₀, P₁) whose pe-diagram has the degree of a given incomplete noncomputable c.e. set (Friedberg–Muchnik);
- L1 without L2: a computable binary word whose maximal 0-runs have lengths {e + 1 : e ∈ K}. Its pattern problem is Σ⁰₁-complete, and every fixed formula is decidable along every port (Theorem C);
- L2 without L3: the computable one-generated unary algebra A_H of ExistentialTransmissionTheorem (Thm 4.2). The formula ∃x f(x) = z has a Σ⁰₁-complete answer set, and no formula is programmable (Theorem B).

**Theorem E (addition links imported data).** There is a decidable sparse set P ⊆ ℕ, with at most ten elements in each interval [N, 2N], such that (ℤ, +, P) is programmable through the port ν(n) = n by the single formula

  ∃p [P(5p+1) ∧ P(5(p+y)+2) ∧ P(5(p−y)+3) ∧ P(5(p+z)+4) ∧ P(5(p−z)+5)].

So once the port carries a definable group operation, a sparse computable predicate is enough. Locality, not the absence of arithmetic, is what blocks programmability in Theorems B–D.

## What follows

| Known result or earlier package | How it appears |
|---|---|
| Universal Diophantine equation (Matiyasevich; Jones, J. Symbolic Logic 47 (1982)) | Theorem A for (ℤ, +, ×) |
| FixedObjectUniversalityForDecisionProblems (pinned bilinear interfaces), FixedMatroidUniversality, FixedSystemUniversalityInNilpotentGroups, FixedSystemsInArithmeticGroupsAndMinimality, RankLawForIntegralBilinearForms | instances of Theorem A. In each of these classes **L0 ⇔ L3**: the decidable side has no undecidable fixed object, and the undecidable side has a programmable one (table in `Proof.md` §5) |
| ExistentialTransmissionTheorem, Thm 4.2 (Σ⁰₁-complete unary algebra with no arithmetic, via Gaifman and 0″) | a shorter reason why it is not programmable: Theorem B, with no degree computation |
| ExistentialTransmissionTheorem, Thm 4.1 (undecidable without Σ⁰₁-hardness) | now realised by a *computable* structure (Theorem D, first item) |
| Domino problem (Berger) versus fixed configurations | a fixed ℤ²-configuration with colours is locally finite, so it is never programmable by first-order formulas. Universality of tilings comes from quantifying over configurations, not over elements |
| Rice's theorem for a fixed object (index sets Σ⁰₂, Σ⁰₃, Σ⁰₄) | holds exactly at L3, and fails for all locally finite structures |

**New corollaries.** (i) Every computable structure whose relations and functions are finite-to-one, such as unary algebras with injective operations, words, finite-degree graphs, Cayley graphs as edge structures and symbolic configurations, is never programmable, whatever the degree of its theory. (ii) "Undecidable ⇔ fixed object universal" is false in general and true in every class where undecidability is created (Theorem A). The invariant that separates the two is local finiteness of the Gaifman graph along the port. (iii) In infinite groups, rings and modules the Gaifman graph is never locally finite, because one element meets every other in a product. So for algebraic structures the obstruction of Theorem B never applies.

## Prior art

Gaifman's theorem (Proc. Herbrand Symposium 1982) and locality-based inexpressibility are standard in finite model theory (Hanf, Gaifman; see Libkin, *Elements of Finite Model Theory*, ch. 4, cited by name). The universal Diophantine equation and the index-set table are classical (Matiyasevich, Jones, Rogers, Soare). We did not find the hierarchy L0–L3 or the locality obstruction for fixed formulas along ports stated in the literature. The separation examples are simple, and the novelty is in the framing and in Theorem E.

## Open questions

1. **L1 ⇒ L3 for finitely generated groups?** Every known finitely generated group with Σ⁰₁-complete Diophantine problem is programmable, including those whose undecidability comes from the word problem through Boone's construction. Is there a counterexample?
2. **Is (ℤ, +, P) of Theorem E free of arithmetic?** If its theory is superstable or NIP, as is known for many sparse expansions of (ℤ, +) (Palacín–Sklinos; Lambotte–Point; cited by name, not opened, hypotheses not checked for this P), then by ExistentialTransmissionTheorem Thm 5.4 it interprets no arithmetic. It would then be programmable *without creation*.
3. **One-dimensional imports.** If P only encodes K (one bit per number), with blocks {A_k, A_k ± e}, is (ℤ, +, P) still programmable? We expect not: the sections are unions of affine preimages of one fixed set, and such sections are related by shifts.

## Credits

M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM); J. P. Jones (universal equations); H. Gaifman (locality); R. Friedberg, A. Muchnik (incomplete c.e. degrees); R. Berger (domino problem); W. Boone (word problem); H. Rogers, R. Soare (index sets); D. Palacín, R. Sklinos, Q. Lambotte, F. Point (sparse expansions of ℤ).
