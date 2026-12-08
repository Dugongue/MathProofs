# NilmanifoldTargetsAndTheDegreeSetZLeqOne

**Status: written proof, not independently audited.** The set Z_{≤1} remains open as a mapping degree set.

D(M, N) is the set of degrees of maps M → N between closed oriented n-manifolds.
[DegreeSetUnionsOverAsphericalTargets](../DegreeSetUnionsOverAsphericalTargets/) reduced the realisation of
Z_{≤1} = {…, −2, −1, 0, 1} to the following. Find an inflexible chiral aspherical target N (D(N, N) = {0, 1}), and
sources whose degrees into N cover the negative integers and never reach 2. This package does this for nilmanifold
targets, down to one sign condition that depends only on the associated graded (Carnot) Lie algebra of the target.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | For a source with free nilpotent fundamental group and a homology class c of the target's total weight W, the degree of the map given by a tuple x ∈ Γ^k depends only on x modulo the commutator subgroup. It is Π_c(A), a homogeneous polynomial of degree W in the k×k integer matrix A, determined by the Carnot algebra gr g. Classes of weight > W give degree 0 | PROVED (Malcev–Nomizu quoted) |
| Thm 1.2 | Such sources exist (Thom realisation + surgery, n ≥ 4), and their degree sets are exactly m·Π_c(M_k(Z)). They are the same for N and for its Carnot model | PROVED |
| **Thm 2.1** | If N is a nilmanifold of dimension ≥ 4 with D(N, N) = {0, 1}, and some weight-W class c has Π_c ≤ 0 and Π_c ≢ 0 on integer matrices (this forces W even), then **Z_{≤1} is a mapping degree set**. Construction: Waring's theorem with Π_c(tA) = t^W Π_c(A), copies of −N for the small residues, and the union lemma | PROVED |
| Prop 3.1 | Determinant route: an SL_k-invariant c gives Π_c = Π_c(I)·det(A)^{W/k}, which works iff Π_c(I) ≠ 0 and W/k is even | PROVED |
| Prop 3.2 | Necessary condition for that route: det(α) = det(α\|_V)^{W/k} for every graded automorphism α of gr g | PROVED |
| Example | Heisenberg algebra: Π = det(A)², recovering the self-degrees {d²} of the Heisenberg 3-manifold. Nonpositive unbounded degree sets into nilmanifolds do arise this way | PROVED |
| — | The sign condition for an inflexible chiral nilmanifold, e.g. Dyer's | OPEN |

Inflexible chiral nilmanifolds exist (Dyer's Lie algebra with unipotent automorphism group). So Z_{≤1} now hinges
on a finite-dimensional question about the Carnot algebra of such a target. The question is whether a weight-W class of
a free nilpotent Lie algebra has a nonpositive, nonzero degree polynomial.

## Open questions

1. Verify or refute the sign condition for Dyer's algebra. First tests: the determinant identity of Prop 3.2 on its
   Carnot algebra, and whether the top homology map from a free nilpotent algebra onto the Carnot algebra is nonzero
   in weight W.
2. Mixed-weight sources, whose degrees depend on more than the abelianisation.
3. Non-nilpotent inflexible chiral targets in dimension ≥ 4.

## Credits

The realisation problem is due to C. Neofytidis, S. Wang and Z. Wang. The union lemma and the reduction are from the
repository package cited above. Sums of degree sets are due to C. Costoya, V. Muñoz and A. Viruel. Also used:
A. I. Malcev and K. Nomizu (nilmanifolds), R. Thom (realisation of homology classes), D. Hilbert (Waring's problem),
J. L. Dyer (nilpotent automorphism group).

Full proofs: [Proof.md](Proof.md).
