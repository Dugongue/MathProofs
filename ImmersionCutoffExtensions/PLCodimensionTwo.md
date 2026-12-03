# Locally flat PL immersions in codimension two

**Theorem.** Consider closed, connected, oriented PL m-manifolds, given as triangulations under the promise that the input is a PL manifold. Locally flat PL immersibility in R^{m+2} is:
- decidable for m ≤ 4;
- computably enumerable complete for every m ≥ 5.

Manin–Weinberger, Thm 3.1(iv), proves undecidability for m+2 ≥ 10. For comparison, they show that PL immersibility in codimension at least three is decidable in every dimension, so the smooth and PL problems genuinely differ.

## Proof

1. **Reduction to smoothings.** Manin–Weinberger show, via smoothing theory, that a PL manifold has a locally flat codimension-two PL immersion iff some compatible smoothing immerses smoothly in codimension two.

2. **For m ≤ 7 the smoothing does not matter.**
   - PL/O is 6-connected, so smoothings exist.
   - Two smoothings differ by a map M → PL/O that factors through a wedge of 7-spheres.
   - Its image in [M, BO] lies in π_7 BO = 0.

   So the stable tangent bundle, and with it smooth immersibility, is independent of the smoothing. Therefore:
   - m ≤ 4: the smooth codimension-two problem reduces to at most one integral quadratic equation ([closed 5-manifold note](../LensFourProblems/Immersion.md), §4), so it is decidable.
   - m = 5: the hard family of [AnyFundamentalGroup.md](AnyFundamentalGroup.md) with c = 2 has free π1. Its triangulations are computable.
   - m = 6, 7: use the simply connected codimension-two families of [ConstrainedLifting](../ConstrainedLifting/SmoothImmersion.md).

3. **m ≥ 8.** Use M^5 × S^{m−5}. A different smoothing changes the stable normal bundle by a class δ pulled back from PL/O.
   - On the variable 2-spheres δ is null, since PL/O is 6-connected.
   - On the test classes, ⟨p_1(δ), v⟩ = 0, since p_1(δ) is torsion.
   - H² is unchanged by the product.

   So the equivalence with the quadratic system survives for every smoothing.

4. **Upper bound.** Enumerate smooth structures, PL isomorphisms to the input, and smooth immersion certificates.

**For review.** The equivalence "locally flat PL immersion ⟺ some smoothing immerses" is taken from Manin–Weinberger, not reproved.
