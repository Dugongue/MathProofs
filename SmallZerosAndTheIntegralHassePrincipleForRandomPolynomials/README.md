# SmallZerosAndTheIntegralHassePrincipleForRandomPolynomials

**Status: written proof, not independently audited.**

This package concerns Hilbert's tenth problem over Z in the standard height-box encoding: polynomials in n unknowns of
degree ≤ d with coefficients in [−H, H], as H → ∞. It extends
[GenericDecidabilityOfStandardEncodings](../GenericDecidabilityOfStandardEncodings/). The open rows of that package
remain open: generic decidability at n = 2, d ≥ 4 and at 3 ≤ n ≤ (d − 1)2^d. What is new is the scale below which
zeros are rare, a positive-proportion failure of the integral Hasse principle at every even degree, the corrected
generic algorithm, and what generic decidability would require when d > n.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | P(f solvable) = E_g\|g(Z^n) ∩ [−H, H]\| / (2H+1), where f = a_0 + g: the solvable density is 0 iff typical g takes o(H) values in [−H, H] | PROVED |
| 2.1 | For x ∈ Z^n with \|x\|_∞ = R: P(f(x) = 0) ≤ (2H+1)^{−1}(1/R + 1/(2H+1))^d | PROVED (elementary) |
| 3.1 | P(zero with \|x\| ≤ Y) ≤ C(1 + Y^n H^{−d})/H for d > n; C(log Y + Y^n H^{−d})/H for d = n; C Y^{n−d}/H for d < n, Y ≤ 2H+1. For plane curves of degree d ≥ 3, zeros of size ≤ H^{(d+1)/2 − ε} have probability O(H^{−2ε}). The earlier bound reached only size o(H^{1/n}) | PROVED |
| 4.1 | For d even, n ≥ 2, (n, d) ≠ (2, 2): a positive proportion of instances are everywhere locally solvable but have no integer zero (definite top form, bounded real zero set) | PROVED (Ekedahl sieve quoted, as in the base package) |
| 4.2 | Hence "search for a zero ∥ search for a local obstruction" is not a generic algorithm at any even-degree shape with positive local density, the circle-method range n > (d−1)2^d included | PROVED |
| 4.3 | Adding a definiteness test with an explicit ball gives an algorithm that never errs. It is generic iff the integral Hasse principle holds for 100% of instances with indefinite top form. It is generic in the circle-method range | PROVED |
| 5.1 | For d > n ≥ 2 (n = 2, d ≥ 3; 3 ≤ n < d): if that algorithm is generic, a positive proportion of instances are solvable with every integer zero of size > H^{(d+1)/n − ε}. Heuristically this does not happen. Generic decidability then needs non-solvability certificates on a positive proportion; for n = 2 that means effective Siegel on a positive-density set of curves | PROVED (implication); heuristic noted |
| — | Runge's method, Bilu's rank criterion and the Galois-covering effective Siegel theorem each fail on a density-one set of plane curves of degree ≥ 4 | as cited |
| — | Generic decidability at (2, d ≥ 4) and 3 ≤ n ≤ (d−1)2^d; solvable density 0 at (2, d ≥ 3) | OPEN |

## Open questions

1. Uniform control of large approximations: show that E_g #{values in [−H, H] taken by g at points with |x| > H^{(d+1)/2 − ε}} = o(H) for plane polynomials of degree d ≥ 3. This would give solvable density 0. The quantitative subspace theorem bounds the number of subspaces but not the number of points per line uniformly.
2. A non-solvability certificate that works on a positive proportion of locally solvable plane curves of degree ≥ 4 with real points at infinity.
3. For d < n ≤ (d − 1)2^d: an affine-integral analogue of the random Fano Hasse principle, restricted to indefinite top forms.

## Credits

C. L. Siegel; C. Runge; Yu. Bilu; R. Dvornicich and U. Zannier; A. Baker and J. Coates; D. Poulakis; T. Ekedahl;
B. Poonen; B. J. Birch; J.-W. M. van Ittersum; T. Browning, P. Le Boudec and W. Sawin; J.-H. Evertse and
H. P. Schlickewei (quantitative subspace theorem); A. Tarski.

Full proofs: [Proof.md](Proof.md).
