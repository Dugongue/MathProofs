# The trap-field law is unconditional for every uniformization

**Status: written proof, not independently audited.**

## Summary

The trap-field law (packages UpstairsSpecialSetsAreH10OfTheTrapField and TheTrapFieldLawFinalDichotomy) places special points under classical uniformizations in the arithmetical hierarchy. Upstairs, the positive-existential theory of special points is Hilbert's tenth problem over a *trap field* k. Downstairs, it is decidable exactly when André–Oort is effective. Two kinds of gaps remained. Upstairs rows were complete only when the trap field was totally real, so CM-power exponentials (trap field imaginary quadratic) were open. Downstairs rows were conditional on announced effective inputs, and the mixed row (universal abelian scheme) was open.

Both gaps close. For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971). So every number field is a valid trap, and the identity of the trap field no longer affects the degree. The Zilber–Pink statements of Alpöge et al. (pure and mixed Shimura varieties, with explicit bounds) make every downstairs row decidable.

## Main theorems

1. **CM powers (Theorem 2.1).** Let E have CM by an order in an imaginary quadratic field K and G ~ Eⁿ. The upstairs torsion theory ∃⁺Th(ℂ, ℚΛ) is 1-complete (computably isomorphic to the halting set), and ℚ and ℤ are ∃⁺-definable from ℚΛ. Previously its degree was "exactly H10(K)", with completeness open.
2. **Uniform ratio trap (Corollary 2.2).** ℚ is ∃⁺-definable from the upstairs torsion set of *every* semiabelian variety, without exception.
3. **Every number field is a trap (Lemma 1.2, Proposition 3.1).** If any number field (or a cofinite subset of one) is ∃⁺-definable from a special set with a Σ⁰₁ theory, that theory is 1-complete. The descent trap needs one CM field, not the intersection of two.
4. **Downstairs (Theorem 4.1).** The downstairs ∃⁺-theories are decidable for A_g, every pure Shimura variety (E₆, E₇ and second-type unitary division data included), and the universal abelian scheme 𝔄_g.
5. **Unconditional law.** For a torus, a semiabelian variety, 𝔄_g, or any Shimura datum with a quaternionic sub-datum, upstairs is 1-complete and downstairs is decidable. The only open cell left is upstairs for second-type unitary division data, and Proposition 6.1 reduces it to a geometric question.

## Results

| Statement | Status |
|---|---|
| Lemma 1.1: every ∃⁺Th(ℂ, P) is a cylinder (so m-complete ⇒ 1-complete) | PROVED |
| Lemma 1.2: any number-field trap gives 1-completeness | PROVED |
| Thm 2.1: CM powers 1-complete; ℚ, ℤ ∃⁺-definable | PROVED |
| Cor 2.2: ℚ ∃⁺-definable for every semiabelian G | PROVED |
| Prop 3.1: one CM field suffices for the descent trap | PROVED |
| Thm 4.1: downstairs decidable, pure and mixed | PROVED from the Zilber–Pink statements of Alpöge et al. (translation to each chart is the weakest step) |
| Cor 4.2: effective André–Oort corollaries C(c)–(f), D of EffectiveAndreOortIsExistentialDecidability unconditional | PROVED |
| Upstairs for SU(D, τ), D division of odd prime degree | OPEN (Prop. 6.1 reduction) |
| Σ⁰₁ upper bound for non-CM semiabelian exponentials | still needs the period conjecture |

## What changed versus earlier packages

- TheTrapFieldLawFinalDichotomy: row "exp of Eⁿ, E CM by K: exactly H10(K); Σ⁰₁-complete iff ℚ Diophantine in K" becomes 1-complete; open question 2 ("Is ℚ Diophantine over an imaginary quadratic field?") is answered yes; open question 4 (effective mixed André–Oort for 𝔄_g) is answered via the Zilber–Pink statements; downstairs rows lose their "CONDITIONAL".
- UpstairsSpecialSetsAreH10OfTheTrapField: open question 2 (H10(K) for imaginary quadratic K) answered; Theorem 14c unconditional; the descent trap is shortened.
- EffectiveAndreOortIsExistentialDecidability: Corollaries C(c) all ranks, C(d)–(f), D become unconditional.
- The Alpöge-conditional column of the earlier tables is the one promoted here.

## Open questions

1. Is the upstairs special set of a second-type arithmetic ball quotient (no proper sub-datum) 1-complete? By Proposition 6.1 it suffices to ∃⁺-define any number field from it.
2. Can the Σ⁰₁ upper bound for non-CM semiabelian exponentials be proved without the period conjecture?
3. Is ∃⁺Th(ℂ, graph of j) in Σ⁰₁?

## Score

6.5/10. One statement now covers every classical uniformization with exact, unconditional degrees on both sides; the remaining open cell is isolated and reduced. Most of the depth sits in the inputs.

## Credits

L. Alpöge et al. (Dec 2026, confirmed: abc over number fields, Zilber–Pink for pure and mixed Shimura varieties with heights, effective subspace theorem); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; J. Denef; Y. Matiyasevich; J. Myhill; Th. Schneider; J. Pila, A. Shankar, J. Tsimerman; Z. Gao; T. Scanlon (arXiv 2508.17485); E. Hrushovski; G. Rémond; M. Laurent. Hexagon works 2612.01192, 2612.01194, 2612.01220, 2612.01229 (effective André–Oort and unlikely intersections), cited for the downstairs rows they also cover; D. Ganz, Hexagon 2612.00484 (decidability frontier framework).

Related packages: UpstairsSpecialSetsAreH10OfTheTrapField, TheTrapFieldLawFinalDichotomy, QuaternionicSubdataExistOutsideUnitaryDivisionType, EffectiveAndreOortIsExistentialDecidability, DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility.

Proofs: [Proof.md](Proof.md).
