# Rational point counts on smooth projective rational varieties have undecidable growth exponents over every number field

Status: written proof, not independently audited. Unconditional, given that ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).

## Summary

Blow up projective space ℙ^M along a smooth projective variety Y whose K-points encode a Hilbert's-tenth instance. The result X is a smooth projective **rational** variety, so X(K) is Zariski dense, X has the Hilbert property and X satisfies weak approximation. Yet the counting function of K-points of bounded height on X, for an explicit very ample height, has two possible growth regimes: if Y(K) = ∅ it grows at most like B^{2c/3}; if Y(K) ≠ ∅ every K-point of Y contributes a whole exceptional fibre ℙ^{c−1}, and the count grows like B^c. Deciding which regime holds is the K-point problem for Y, hence Σ⁰₁-complete.

## Main theorems

- **Theorem 2.1 (dichotomy).** For X = Bl_Y ℙ^M, c = codim Y ≥ 2, and the height H(π x)^a · H(φ x) of the embedding X ⊂ ℙ^M × ℙ^{s−1} with a c > M + 1: if Y(K) = ∅ then N_X(B) ≪ B^{(M+1)/a} < B^c; if Y(K) ≠ ∅ then N_X(B) ≫ B^c. Always lim N_X(B)/B^c exists and equals Σ_{y ∈ Y(K)} κ(Λ_y) H(y)^{−ac}, positive iff Y(K) ≠ ∅.
- **Theorem 3.1.** Over every number field K, on smooth projective rational varieties with a very ample height:
  - "N_X(B) = O(B^γ)" is Π⁰₁-hard;
  - "the growth exponent limsup log N_X(B)/log B is ≥ γ" is Σ⁰₁-hard (and Π⁰₂ in general);
  - "lim N_X(B)/B^γ exists and is positive" is Σ⁰₁-hard;
  - on blow-ups of ℙ^M: "N_X ~ N_{X∖E}" is Π⁰₁-complete, and "the geometric exceptional divisor E (fibres of a-invariant c > a(X, L)) carries a K-point" is Σ⁰₁-complete.
  The varieties have dimension 2n_K + 5: 59 over ℚ unconditionally (49 under the 3k+8 selector premises).
- **Remark 2.2.** The Batyrev–Manin invariant is a(X, L) = (M+1)/(a+d); the exceptional fibres have a-invariant c > a(X, L), so they are exactly the subvarieties that Manin's conjecture removes on geometric grounds. What is undecidable is whether this geometric exceptional set carries K-points: the arithmetic exceptional set is not computable.

## What changed

- Atlas row "Manin asymptotic" (Π⁰₃ / Σ⁰₄; decidable on Birch–Skinner hypersurfaces; hardness OPEN): now has unconditional Σ⁰₁/Π⁰₁-hardness for growth exponent, leading-constant positivity and full-count-versus-open-part questions, on smooth projective rational varieties with ample (non-anticanonical) heights. Hardness of "Manin's asymptotic holds on X minus the geometric exceptional set", and anything on Fano varieties with the anticanonical height, remains open.
- Complements WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses: on the class used here density, weak approximation and the Hilbert property are all true, while the counting is undecidable.

## Open questions

1. A smooth Fano class, with the anticanonical height, on which the existence of K-rational accumulating subvarieties is undecidable.
2. Π⁰₂-hardness of a growth-exponent question.
3. Undecidability of Manin's asymptotic after removing the geometric exceptional set.

## Credits

Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); B. Poonen (Châtelet-bundle encodings); S. Schanuel, W. M. Schmidt, J. Thunder (counting points of bounded height); V. Batyrev, Yu. Manin, Y. Tschinkel, B. Lehmann, A. K. Sengupta, S. Tanimoto, E. Peyre (Manin's conjecture and exceptional sets).
