# FreeNilpotentSourcesMissEveryInflexibleNilmanifold

**Status: written proof, not independently audited.** The degree set Z_{≤1} remains open; this package kills one route.

The packages [NilmanifoldTargetsAndTheDegreeSetZLeqOne](../NilmanifoldTargetsAndTheDegreeSetZLeqOne/) and
[FreeNilpotentSourcesHaveDegreeZeroIntoFiliformNilmanifolds](../FreeNilpotentSourcesHaveDegreeZeroIntoFiliformNilmanifolds/)
sought to realise Z_{≤1} = {…, −1, 0, 1} as a mapping degree set using an inflexible chiral nilmanifold target and
sources with free nilpotent fundamental group. The filiform package killed this for targets with Carnot algebra L_n and
left the Q_n targets and mixed-weight classes open. Here the route is closed for every target and every class.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | For a central extension E → G of nilpotent Lie algebras by a line lying in [E, E], the volume class of G pulls back to 0 (Lie algebra Gysin argument) | PROVED |
| Thm A | q : h → G surjective, K = ker q, K ∩ [h,h] ⊄ [h,K] ⇒ q^*[ω_G] = 0 | PROVED |
| Cor B | For q : f_{d,s} → G bijective on abelianisations: q^*[ω_G] ≠ 0 iff G is free nilpotent of rank d and class s | PROVED |
| Thm C | A source with π_1 = F_{k,s} has a map of nonzero degree to N only if g ≅ f_{d,s}; any weight, pure or mixed | PROVED |
| Prop D | Nilmanifolds with free nilpotent Malcev algebra have self-degrees t^W for infinitely many t | PROVED (Malcev lattice facts cited) |
| Cor E | Every inflexible nilmanifold receives only degree 0 from free-nilpotent sources; Q_n volume classes die in H^n(f_{2,n−1}); mixed-weight sources into Favre's or Dyer's nilmanifold give 0 | KILLED route |
| §3 | Other nilpotent sources: nonzero degree forces h/[h,K] ≅ g × Q^m | PROVED necessary condition; sufficiency for Z_{≤1} OPEN |

The filiform theorem (L_n, n ≥ 4) is the special case of Cor B where K is separated by a bidegree.

## Open questions

1. Sources with non-free nilpotent fundamental group satisfying the condition of §3 (e.g. π_1 = Γ × Z^m): can they give
   nonpositive unbounded degree sets into an inflexible chiral nilmanifold?
2. Non-nilpotent sources, or non-nilmanifold inflexible chiral targets in dimension ≥ 4.

## Credits

Realisation problem: C. Neofytidis, S. Wang, Z. Wang. Inflexible nilmanifolds: J. L. Dyer; G. Favre's
characteristically nilpotent algebra. Poincaré duality for nilpotent Lie algebras: M. Hazewinkel. Lattices and
cohomology of nilmanifolds: A. I. Malcev, K. Nomizu. The Lemma is the Lie algebra form of the classical Gysin sequence.
No novelty is claimed for Lemma 1 or Theorem A; the ingredients are classical.

Full proofs: [Proof.md](Proof.md).
