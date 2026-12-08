# IntegerZerosOfRandomPlaneCurvesAUniquenessWindow

**Status: written proof, not independently audited.** The main question, whether a random plane curve of degree
d ≥ 3 (coefficients uniform in [−H, H]) has an integer point with probability tending to 0, remains OPEN.

Earlier repository packages showed that integer zeros of size ≤ H^{(d+1)/2 − ε} are rare
([SmallZerosAndTheIntegralHassePrincipleForRandomPolynomials](../SmallZerosAndTheIntegralHassePrincipleForRandomPolynomials/),
[IntegralPointsOnRandomPlaneCurvesByGenus](../IntegralPointsOnRandomPlaneCurvesByGenus/)). This package adds a
second excluded range, far out, using the fact that a large integer point determines the curve through it.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | Curves with singular projective closure (all curves with infinitely many integer points among them) number O(H^{N−1}), N = (d+1)(d+2)/2 | PROVED |
| Lemma 1.2 | It suffices to treat primitive polynomials | PROVED |
| Lemma 2.1 | Two coprime curves of degree ≤ d and height ≤ H share no integer point with \|P\| > 1 + (2d)!(d+1)^{2d} H^{2d} | PROVED |
| **Thm 2.3** | Almost all curves have no integer zero with C_d H^{2d} < \|P\| ≤ H^{(d+1)(d+2)/4 − ε}; the window is nonempty for d ≥ 5 | PROVED |
| Cor 2.4 | For d ≥ 5 the solvable density is 0 iff o(H^N) smooth curves have a zero in [H^{(d+1)/2 − ε}, C_d H^{2d}] or beyond H^{(d+1)(d+2)/4 − ε} | PROVED (reduction) |
| §3 | Why the methods stop: first moment caps at H^{(d+1)/2}; Minkowski puts every point of size ≤ H^{(d+3)/2} on some height-H curve; the expected number of zeros is infinite unless exceptional curves are removed | PROVED (route analysis) |

## Open questions

1. The middle range [H^{(d+1)/2}, H^{2d}] and the far range beyond H^{(d+1)(d+2)/4}.
2. With an effective polynomial size bound for integer points on smooth plane curves, only finitely many dyadic ranges
   remain; the counting tools here reach H^{(d+1)(d+2)/4} only.
3. A non-solvability certificate on a positive proportion of indefinite locally solvable curves.

## Credits

C. L. Siegel (finiteness of integral points); H. Minkowski (successive minima); the Schwartz–Zippel bound; A.-L. Cauchy
(root bound). The small-zero bounds are from the repository packages cited above.

Full proofs: [Proof.md](Proof.md).
