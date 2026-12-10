# Box shadows are not invariants of the problem

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

A recurring pattern in this repository: an undecidable Diophantine-type problem, cut down to solutions in a bounded box, becomes NP-complete (feasible Manin, bounded integral tensor isomorphism, bounded nilpotent equations). One would like a law "undecidable ⇒ box NP-complete", or more ambitiously a map from the unbounded problem to its *box shadow*. Is the box shadow determined by the unbounded problem, say by the c.e. set it defines?

## Answer

No. The box shadow depends on the *representation* (the compiler), not on the set represented. One fixed c.e. set, the halting set K, has Diophantine representations whose box shadows realise every NP degree.

## Setting

A *representation* of a set W ⊆ ℕ is a polynomial-time map e ↦ S_e to finite systems over ℤ (polynomial equations; in Theorem B also exponential atoms z = 2^h or z = x^y) with e ∈ W ⟺ S_e has a solution. Its *box shadows*:
- **value-box shadow** VB(S) = {(e, 1^N) : S_e has a solution in [−N, N]^{m(e)}};
- **bit-box shadow** BB(S) = {(e, 1^s) : S_e has a solution with all coordinates of bit length ≤ s}.
Both are in NP.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Every NP degree is a value-box shadow of K.** For every A ∈ NP with ∅ ≠ A ≠ {0,1}* there is a polynomial Diophantine representation S of K with VB(S) ≡^p_m A | PROVED |
| B | **Same for bit boxes with exponential atoms.** For every such A there is an exponential Diophantine representation S of K with BB(S) ≡^p_m A; in particular K has one with BB(S) ∈ P (padding z = 2^h, h the sum of the squares of all unknowns) | PROVED |
| C | **Corollaries.** K has representations whose box shadow is in P, NP-complete, graph-isomorphism-complete, and (if P ≠ NP) NP-intermediate, by Ladner's theorem | PROVED |
| D | **The arity mechanism.** A representation by one fixed polynomial (DPRM) always has a value-box shadow in P; the planted part with a growing number of unknowns carries all the hardness | PROVED |
| E | **Polynomial representations, bit box.** Does K have a polynomial Diophantine representation whose bit-box shadow is not NP-hard (unless P = NP)? Does every universal polynomial have an NP-hard bit-box shadow? | OPEN |

## What this means

"Undecidable ⇒ box NP-complete" is a theorem about compilers, not about problems: it needs the compiler to be witness-honest on Boolean systems, as in FeasibleShadowOfUndecidabilityThresholds, Theorem 1. Without that hypothesis the statement is false in the strongest sense: the same set has shadows of every NP degree. The same applies to decidable sets, so "decidable ⇒ box in P" is not a property of a problem either.

## Corollary table

| Prior result | Relation |
|---|---|
| NoDichotomyForBoundedExistentialProblems (4bd2f9a): every NP degree closed under conjunction is BEX of some structure | Theorem A is the counterpart with the *set fixed*: one c.e. set, every NP degree, through representations |
| FeasibleManinBilinearSystems (0eaa0f3), commit ec53b35: bounded Manin problems p-isomorphic to SAT | these concern one specific honest compiler; Theorem A shows the honesty is what makes them true |
| CompactnessIsCertificateLength (1949efd): devices do not force NP membership by an algebraic law | Theorem A: within NP, the representation decides the degree |
| Bodirsky–Grohe (ICALP 2008): every problem is equivalent to an infinite-template CSP | the analogous universality, for box shadows of one Diophantine set |
| **New** | box shadows of one fixed c.e. set realise every NP degree (A, B); one-polynomial representations have P value-box shadows (D) |

## Open questions

1. Theorem E. A positive answer to the first question would need a polynomial Diophantine relation forcing a coordinate of size ≥ 2^h with minimal witnesses that are predictable in polynomial time; DPRM's definitions of exponentiation are not known to have this property.
2. Restrict to "natural" representations: is there a robust notion (witness-honest in both directions, as in (C2)+(C3) of the companion package) under which the bit-box shadow of a Σ⁰₁-complete set is always NP-complete? With two-sided honesty and the NP = D polynomial composed in, NP-hardness holds; the question is whether two-sided honesty is preserved by the compilers used in practice.

## Credits

M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM and exponential Diophantine representations); R. E. Ladner (intermediate degrees); M. Bodirsky and M. Grohe (infinite-template universality); the prior packages listed above.
