# Abelian images and Diophantine integers over every number field

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field K. This follows from abc over every number field (Alpöge et al., Dec 2026, confirmed) and Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4. So over every K there is a geometrically integral variety V with Zariski-dense K-points whose first coordinate takes only integer values on V(K).

We show that every rational map from an abelian variety into such a V sends its K-points into finitely many fibres of that coordinate. Hence the strong arithmetic Bombieri–Lang forms fail over every number field: one abelian variety, or finitely many, with dense image of K-points.

The union form taken from Hindry–Silverman §F.5.2 is **not** refuted. Koenigsmann's deduction (arXiv 1011.3424, §4) that this form forbids an infinite Diophantine subset of ℤ breaks at the step "we may assume the projection of the abelian image is infinite". Our Theorem 1.2 shows that this projection is always finite. Earlier rows of ours that mark the union form "false" are corrected to "open".

## Main theorems

1. **(Lemma 1.1, Theorem 1.2)** Let A be an abelian variety over K, h ∈ K(A) nonconstant with polar divisor D. Then h takes only finitely many values in O_K on A(K) ∖ D. The proof passes to the quotient by the stabiliser of D, whose image divisor is ample, and applies Faltings. Consequently, if π(V(K)) ⊆ O_K, every abelian φ: A ⇢ V has φ(A(K)) inside finitely many fibres of π.
2. **(Proposition 2.1)** Over every number field K there is a geometrically integral V with V(K) dense, π(V(K)) ⊆ ℤ infinite, and dim V ≥ 2. Curves are excluded by Siegel's theorem and a Chebotarev argument.
3. **(Theorem 3.1)** Over every number field, the following arithmetic Bombieri–Lang forms are false: "dense points ⇒ one abelian variety with dense image of K-points", and its finite-union version.
4. **(Theorem 3.2, Remark 3.3)** The union form ("the union of all abelian images of K-points is dense") is consistent with (★) as far as we can show. On V it requires abelian images spread over infinitely many fibres. Koenigsmann's Corollary has a gap at the step identified above, so it does not refute the union form.

## What changed versus earlier packages

- **WhereMazurConjectureSurvives** §4.4 and **PriorArtAndSynthesisMazurTopologyOfRationalPoints** row 23 marked the Hindry–Silverman F.5.2 form, as used by Koenigsmann, FALSE via Koenigsmann's Corollary. Correction: the union form is **OPEN**. Its single-map and finite-union strengthenings are **FALSE**, now over every number field. The "abelian morphisms go into finitely many fibres" clause of WhereMazurConjectureSurvives Theorem 3.2 extends from ℚ to every number field, with a proof that handles non-ample polar divisors.
- Mazur's topological conjectures over every number field are treated in a separate package of this series and are not repeated here.

## Open questions

1. The union form (BL-union) over any number field, ℚ included.
2. The Kodaira dimension of a variety with dense integer-valued points, as in Proposition 2.1. Geometric Bombieri–Lang (among the statements of Alpöge et al.) forbids general type, but nothing more is known.
3. Does Lemma 1.1 hold with O_K replaced by the S-integers of K for infinite S? It fails for S = all primes, because then the condition is no restriction.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); G. Faltings (integral points on abelian varieties); J. Silverman; J. Koenigsmann (arXiv 1011.3424); M. Hindry and J. Silverman (Diophantine Geometry §F.5.2); D. Mumford (ample divisors on abelian varieties); C. L. Siegel; N. Chebotarev.

Full statements and proofs: [Proof.md](Proof.md).
