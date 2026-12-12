# Hilbert's tenth problem over families of number fields has the enumeration degree of the subfield closure

**Status: written proof, not independently audited.** Theorem 3(4) cites Fried–Haran–Völklein without reproving it.

## Summary

For a class 𝒞 of number fields, H10(𝒞) asks whether an integer polynomial has a zero in some member of 𝒞. Number fields are now individually undecidable (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971). This package determines what happens over classes.

**Theorem 1.** For every class 𝒞, H10(𝒞) ≡_e 𝒞↓, the set of number fields that embed into a member of 𝒞. The reduction 𝒞↓ ≤_m H10(𝒞) is f ↦ f, a field code read as a one-variable instance.

**Corollary 1.1.** Every enumeration degree is the degree of H10 over a class of fields of degree ≤ 2: take ℚ together with ℚ(√q_m) for m ∈ S. For S the complement of the halting set, this gives a Σ⁰₂ problem that is not c.e.

**Theorem 2 (maximal members).** If L is maximal in 𝒞 (every member containing a copy of L is isomorphic to L), and some number field of degree ≥ 2 embeds into no member, then H10(L) ≤_m H10(𝒞) with one extra unknown. So H10(𝒞) is Σ⁰₁-hard. Every bounded class qualifies, and so do some unbounded ones: ℚ(√2) together with all odd-degree fields.

**Corollary 2.1.** For bounded 𝒞, H10(𝒞) is never decidable. It is Σ⁰₁-complete iff 𝒞↓ is c.e.

**Theorem 3 (decidable classes).** H10(𝒞) is decidable when 𝒞 is closed under finite extensions, and when 𝒞 is the class of fields with a real place (Tarski), of fields embedding into ℚ_p (Macintyre, Ax–Kochen–Ershov), or of totally real fields (Fried–Haran–Völklein). None of these classes has a maximal member. Each of their bounded-degree restrictions is Σ⁰₁-complete.

**Proposition 4.** For a directed class, H10(𝒞) is H10 of the union field. So the open infinite-algebraic cases (ℚ^ab, ℚ^{(d)}, multiquadratic fields, totally real towers) are exactly the open directed classes.

## What changed versus earlier packages

- DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing and RootAndHilbertTenthDegreePairsOfFields compute enumeration degrees for a single ring or field. Here the object is a union over a class of fields, and its degree is that of the class's subfield closure.
- The companion package AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound gives the natural bounded instances (points of degree ≤ d or exactly d). This package explains where the boundary lies: a maximal member forces hardness, and closure under the relevant extensions gives decidability.

## Open questions

1. A class with no maximal member and undecidable H10, unconditionally. Any directed class whose union field has undecidable H10 would do, and none is known (see the totally real towers packages for rings).
2. Points of odd degree, and points of prime degree: decidable or not?
3. Is H10(𝒞) ≡_m the enumeration jump of 𝒞↓ for bounded 𝒞? The upper bound holds. The lower bound needs integer arithmetic uniform over the members, which is the bounded-shape uniformity question.

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) for (★). A. Tarski; A. Macintyre; J. Ax, S. Kochen, Yu. Ershov; M. Fried, D. Haran, H. Völklein; H. Rogers (enumeration reducibility).
