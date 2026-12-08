# Random bounded-degree systems over finite fields and over F_q[z]

Status: written proof, not independently audited.

Average solution counts and the probability of solvability for random polynomial systems over F_q, and for random instances of degree-bounded Hilbert's tenth problem over F_q[z] (NP-complete in the worst case, with a parsimoniously #P-complete count).

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | Exact mean number of solutions of degree ≤ D over F_q[z]: E N_D = q^{−σ_e}(q^m + (q^m − 1)Σ_{δ=1}^{D} q^{(m−σ_d)δ}) whenever deg_z F_i ≥ D − 1 | PROVED |
| 1.3 | If m < σ_e and m < σ_d, P[solvable at degree ≤ D] ≤ q^{m−σ_e}(1 + 1/(q^{σ_d−m} − 1)) uniformly in such D | PROVED |
| 1.4 | Dense systems over F_q: exact second moment; 1/(1 + q^{s−N} − q^{−N}) ≤ P[solvable] ≤ q^{N−s} | PROVED |
| 2.1 | q → ∞ at fixed degrees (characteristic ≥ 3): s > N → 0; s < N → 1; s = N: the number of F_q-solutions tends in law to the number of fixed points of a random permutation of Π d_i letters (P[solvable] → ≈ 1 − 1/e) | PROVED from KNOWN (Lang–Weil, Chebotarev); N = 1 case KNOWN (Cohen 1970) |
| 3.1 | DegBd-H10(F_q[z]) as q → ∞: → 1 if m > σ_e; the fixed-points law with n = Π d_i^{e_i+1} if m = σ_e < σ_d; → 0 if m < σ_e and m(D+1) < σ_e + σ_dD | PROVED |
| 3.2 | The Tsen–Lang range at fixed q; D → ∞ beyond the coefficient degree | OPEN |

(σ_e = Σ(e_i + 1), σ_d = Σ d_i, with d_i the x-degrees and e_i the z-degrees.)

## Comparison

Over C the density of solvable dense systems is 0 or 1. Over R it lies strictly between 0 and 1 as soon as one degree is even. Over F_q with q → ∞ square systems converge to the derangement law: solvable with probability 1 − Σ_{j ≤ n}(−1)^j/j!. So there is no zero–one law over finite fields, even in the large-q limit. The monodromy of the zeros of a generic square system is the full symmetric group, proved by a 2-transitivity plus transposition argument.

## Known versus new

Known: Lang–Weil; the Chebotarev density theorem over finite fields; Cohen's theorem for one variable; the Poisson(1) law for systems of all functions with degree growing with q (R. Jain, arXiv:2409.06866). Not found in the literature: the fixed-degree multivariate fixed-points law 2.1(c), the exact first moment 1.2 over F_q[z], and the large-q trichotomy 3.1 for degree-bounded instances over F_q[z]. The ingredients are standard.

## Weakest step

The Chebotarev density theorem for the S_n-cover, with constants uniform in the characteristic (quoted), and the claim that a generic point of the discriminant gives a transposition in odd characteristic.

## Open questions

1. A second-moment proof that P[solvable at degree ≤ D] → 1 in the Tsen–Lang range m > σ_d at fixed q.
2. The probability of solvability in F_q[z] without a degree bound, for random fixed-shape systems.
3. Characteristic 2 in Theorem 2.1(c).

## Credits

S. Lang, A. Weil; N. Chebotarev; M. Fried, M. Jarden; J.-P. Serre; S. D. Cohen; R. Jain.
