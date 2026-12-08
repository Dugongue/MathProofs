# Map degrees to CP² from random definite 4-manifolds

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

For a closed 4-manifold M, the degrees of maps M → CP² are the values of the intersection form. In the worst case, for closed topological definite M, the degree question is in NP and its NP-hardness is open. Here we ask:
- What happens for a *random* definite topological 4-manifold, with its form drawn from the Siegel mass distribution on unimodular lattices of rank m?
- Where does the smooth/topological split go on average?
- How hard is the degree question on average?

## Results

Random model: L is drawn from the genus of odd (or even) positive definite unimodular lattices of rank m with probability ∝ 1/|O(L)|; M = M(L, ks) is Freedman's manifold, with ks uniform for odd L. Let τ_m = m/(2πe).

| # | Statement | Status |
|---|---|---|
| 1 | Even genus: the expected number of homotopy classes of degree-2n maps M → CP² is −(m/B_{m/2}) σ_{m/2−1}(n), e.g. 240σ₃(n) for the E₈ manifold | KNOWN (Siegel–Weil), restated |
| 2a | No positive degree below (1−ε)τ_m occurs, with probability → 1 | KNOWN for the main parity cases (Sardari 2019, with an O(log m) window); proof included for all parities |
| 2b | Every d ≥ (1+ε)τ_m is a degree with probability → 1, uniformly in d; P(d ∉ D) ≤ 2/E r(d) + C(2^{−m/2} + √m/d) | KNOWN for the main parity cases (Sardari 2019); second-moment proof for all parities PROVED (local-density bound sketched) |
| 3 | P(M smoothable) = 1/(2·2^m m!·mass(I_m)) ≤ exp(−(¼ − o(1)) m² log m), and 0 for the even genus. Smooth definite M has every d ≥ 0 as a degree; random topological M has none in [1, (1−ε)τ_m] | PROVED (from Donaldson, Freedman and the mass formula) |
| 4 | For fixed definite simply connected N of rank n, a random M of rank m has no degree-d map onto N with 1 ≤ d ≤ (1−ε)τ_m, with probability → 1 | PROVED (first moment, Siegel) |
| 4′ | The matching upper side for n ≥ 2 | CONJECTURE (overlap terms of the second moment not controlled) |
| 5 | "Yes iff d = 0 or d ≥ τ_m" is a linear-time coarse decision procedure that ignores L. It errs with probability → 0 outside the window \|d − τ_m\| < ετ_m (O(log m) for the parities Sardari covers) | PROVED (from 2) |
| – | Errorless generic decision (exhibiting a vector of norm d, or certifying none); the limiting law inside the window; a polynomial-time sampler for the mass distribution | OPEN |
| – | Indefinite closed forms: the degree set is determined by rank, signature and type, so average case = worst case, in P | KNOWN (Serre's classification) |

**Exact picture.**
- *Smoothable definite manifolds:* an exponentially-in-m² rare event. For them the degree set is everything.
- *Random topological definite manifolds:* the degree set is {0} ∪ (essentially everything above m/(2πe)). Below the threshold it is empty; above, it contains all integers outside an O(log m) window.

So the average-case question is trivial (coarsely) except in a window of width O(log m) around the Minkowski–Hlawka scale. The difficulty of the worst case, if any, lives in that window and in the problem of producing certificates.

## Known versus new

Known: Siegel's mass and representation formulas; Siegel–Weil; the cutoff for random unimodular lattices (N. T. Sardari, *The Siegel variance formula for quadratic forms*, 2019, Thm 1.1, for even lattices representing even numbers, and odd lattices of even rank representing odd numbers); the theorems of Donaldson, Freedman and Serre; the asymptotics of the mass.

Not found in the literature:
- the translation into degrees of maps;
- the elementary second-moment proof for all parities;
- the average smooth/topological comparison (row 3);
- the rank-n target statement (row 4);
- the coarse-decidability statement (row 5).

## Weakest step

The uniform bound α_p(T) = 1 + O(p^{2−m/2}) on local densities of binary forms, used in the second moment (Proof.md, Section 2). It is standard in shape and written as a Gauss-sum sketch. Sardari's theorem covers the main parity cases independently.

## Open questions

1. Conjecture 4′: the upper cutoff for degree sets onto definite targets of rank n ≥ 2.
2. Is there a polynomial-time errorless heuristic for CP²-DEG under the mass distribution, for d ≥ (1+ε)τ_m (finding a vector of norm exactly d)?
3. The law of r_M(d) inside the window: Poisson with mean E r(d)/2, as in Rogers' theorem for random lattices?
4. Under the uniform distribution on isometry classes instead of the mass distribution, do the same cutoffs hold? (Almost all mass sits on lattices with automorphism group ±1, but that alone does not compare the two counts.)

## Credits

C. L. Siegel; A. Weil; N. T. Sardari; S. K. Donaldson; M. H. Freedman; R. Kirby and L. Siebenmann; J.-P. Serre; J. H. Conway and N. J. A. Sloane; H. Minkowski and E. Hlawka; C. A. Rogers; H. Duan and S. Wang; Y. Kitaoka.
