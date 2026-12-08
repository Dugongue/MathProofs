# Rank of Diophantine encodings of threshold circuits

Status: **written proof, not independently audited.**

Question: one proposed route to TC⁰ lower bounds counts accepted inputs as integer points of a parsimonious Diophantine encoding, estimates the count by the circle method, and controls the error by a rank dichotomy. Is the rank of such an encoding a property of the circuit?

Answer: no. For every circuit, of any depth and with any gates, there are polynomial-time parsimonious encodings of minimal rank and of maximal rank. Re-encoding moves the cost from rank into coefficient height. The high-rank branch is therefore #P-complete, and it cannot exploit TC⁰ structure.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Natural gate-by-gate encoding (AND, OR, NOT, MAJ, THR with binary slack): every top form has rank ≤ 2 (strength ≤ 1); h-invariant ≤ 1; Birch singular codimension ≤ 2 (≤ 4 homogenised); independent of depth and size; Birch's condition fails for every number of equations. The generic member of the linear system has rank N. | PROVED |
| 2 | Encoding freedom: every circuit has parsimonious encodings that are (a) linear over [0,B)^N; (b) quadrics of strength 1; (c) a single quadratic equation with nonsingular top form of any signature (strength ⌈N/2⌉, analytic rank N at all but poly-many primes); (d) a single degree-k equation with diagonal nonsingular top form. All are poly-size; (c) and (d) have exponential coefficient height. | PROVED (aggregation step KNOWN) |
| 3 | For fixed box and degree, counting zeros of polynomials with nonsingular top form is #P-complete; ±2^n/10 approximation is CAPP-hard for general circuits; nonemptiness is NP-complete. | PROVED |
| 4 | For encoding (c), the local densities at good primes are 1 + O(p^{1−N/2}) and depend on the circuit only through two numbers. | PROVED (classical F_p count cited) |
| 5 | On the natural encoding, splitting strength-1 forms into their linear factors fixes every input bit (2^n cells): literal low-rank recursion is brute force. | PROVED |
| 6 | The square-sum (Lagrange) comparison gadget is not parsimonious. | PROVED |

## Known versus new

- KNOWN: Birch 1962 and Schmidt 1985 (circle method under rank hypotheses); aggregation of integer equations into one equation (Mathews 1897, Anthonisse, Bradley 1971, Glover 1975); quadratic-form facts; parsimonious Cook–Levin.
- Not found in the literature: the rank analysis of circuit encodings, and the use of aggregation plus diagonal dominance to make the top form nonsingular with prescribed signature, with the resulting #P-completeness of the high-rank branch.

## Weakest step

The O-bound for the contribution of the singular point to the local density in result 4. Everything else is elementary linear algebra and digit uniqueness.

## Open questions

- Is there a height lower bound for every parsimonious high-rank encoding? Fixed linear aggregation needs height about 2^R/R by a subset-sum count; nonlinear compressions are not covered.
- Does a partial-regularity recursion, one that stops before all factors are fixed, save anything on the natural encoding? Over F₂ this is the setting of PRGs for low-degree polynomials.

## Companion

[BooleanSphereCircleMethodOvershoot](../BooleanSphereCircleMethodOvershoot/): at height 1 and maximal rank the main term is still exponentially wrong.

## Credits

B. J. Birch; W. M. Schmidt; T. D. Browning and D. R. Heath-Brown; S. L. Rydin Myerson; T. Ananyan and M. Hochster; G. B. Mathews; G. H. Bradley; F. Glover; R. Lidl and H. Niederreiter; S. A. Cook and L. Levin.
