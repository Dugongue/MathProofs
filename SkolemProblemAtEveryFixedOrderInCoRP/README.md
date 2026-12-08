# The Skolem problem at every fixed order is in coRP

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

In December 2026 L. Alpöge and a coauthor announced (Lean statements only, full proofs not yet public; alpo.ge/statements_only.tar.gz) that the Skolem problem is decidable, with an explicit bound `skolemExplicit N M` on the first zero of every integer linear recurrence of order N whose coefficients and initial values have absolute value at most M (file `SkolemProblem.lean`, clause `skolemBound_explicit`). The bound is astronomically large in N. **For fixed N it is a polynomial in M**, so its binary length is linear in the input length. Bacik, Ouaknine and Worrell (arXiv 2507.11234, Theorem 3.1) showed that the *bounded* Skolem problem at every fixed order is in coRP, with the bound written in binary. Together these place the unrestricted Skolem problem of every fixed order in coRP. This package proves that, together with its consequences for NP = D (Yu, hexagon 2612.00279; second proof with Lean verification in [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) and for NP-hardness.

SKOLEM_N is the problem: given integers c_0, …, c_{N−1}, u_0, …, u_{N−1} in binary, decide whether the recurrence u_{k+N} = Σ_i c_i u_{k+N−1−i} has a zero u_k = 0 for some k ≥ 0. This is the sequence `recSeq N c u0` of the Lean file.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For fixed N, skolemExplicit(N, M) ≤ C_N (M+1)^{e_N} with e_N = P + N², P = ((2·N!)^{N!+1})!, C_N a constant. So the first zero has at most e_N·ℓ(M) + c_N bits | PROVED (reading of the Lean definition) |
| 2 | **SKOLEM_N ∈ coRP for every fixed N.** One-sided error: a recurrence with a zero is always accepted | PROVED using announced `skolemBound_explicit` (SkolemProblem.lean) + Bacik–Ouaknine–Worrell Thm 3.1. The reduction is anticipated in their paper, conditional on an exponential zero bound |
| 3 | For fixed N the full zero set, in the Lean format of `SkolemZeroSet` (finite list plus arithmetic progressions), is computable in FP^RP (one call to the function version on [0, B + P(N)]) | PROVED using announced `skolemBound_explicit` + `skolemZerosPeriodic_explicit` + Bacik–Ouaknine–Worrell Thm 3.6 |
| 4 | **Zero-freeness is Diophantine with short witnesses.** For each N there is one integer polynomial G_N(x, w) such that the order-N recurrence encoded by x has no zero iff G_N(x, w) = 0 has a solution w ∈ ℕ^k with every w_i < 2^{q_N(ℓ(x))}. So the *insolubility* of the exponential-polynomial equation u_k = 0 has short polynomial certificates | PROVED from 2 + NP = D |
| 5 | **No NP-hardness at fixed order.** If SKOLEM_N is NP-hard under polynomial-time many-one reductions for some fixed N, then NP = coNP. If it is NP-hard under polynomial-time Turing reductions, then NP ⊆ BPP and PH ⊆ BPP. The NP-hardness of Skolem (Blondel–Portier) therefore needs unbounded order, unless NP ⊆ BPP | PROVED from 2 (complexity theory: coRP ⊆ coNP; Zachos) |
| 6 | If polynomial identity testing for arithmetic circuits is in P (equivalently EqSLP ∈ P), then SKOLEM_N ∈ P for every fixed N | PROVED from 2 (Allender–Bürgisser–Kjeldgaard-Pedersen–Miltersen) |
| 7 | **Shape of the bound is optimal up to the exponent.** Every valid first-zero bound satisfies B(N, M) ≥ M for N ≥ 2 and M ≥ max(2, N). So the witness length ℓ(k) must be at least ℓ(M), and "polynomial in M for fixed N" cannot be improved to polylogarithmic | PROVED, unconditional |
| 8 | The explicit positivity threshold `signsExplicit` (7-fold exponential in H) gives no polynomial-type bound; fixed-order positivity gets only a non-elementary-in-length brute-force bound from it | PROVED (reading), no complexity gain |

## Known versus new

KNOWN: bounded Skolem at fixed order in coRP and Skolem at order ≤ 4 in coRP (Bacik–Ouaknine–Worrell 2025); Skolem at order ≤ 4 in NP^RP earlier (Chonev–Ouaknine–Worrell exponential bound; Akshay–Balaji–Murhekar–Varma–Vyas); NP-hardness of Skolem with the order in the input (Blondel–Portier 2002); EqSLP ≡ ACIT (Allender et al.). Bacik–Ouaknine–Worrell state that an effective exponential bound on the largest zero would reduce Skolem to bounded Skolem; Result 2 is that reduction carried out with the announced bound, after checking (Result 1) that the bound is of the needed shape.

New here: the shape check (Result 1), the zero-set version (Result 3), the Diophantine certificates of zero-freeness (Result 4), the NP = coNP barrier for fixed-order hardness (Result 5), and the lower bound (Result 7). A search found no earlier statement of Results 4, 5 or 7.

## Weakest step

Result 2 rests on Bacik–Ouaknine–Worrell Theorem 3.1, which we use as stated (version 3 of arXiv 2507.11234 corrects a lemma). We checked from the paper that it covers all integer recurrences of order at most d, degenerate ones included, with the bound N in binary. The constant c_N in Result 1 is finite but not physically writable; the polynomial-time claims are for fixed N only, as is standard.

## Open questions

1. Is SKOLEM_N in NP? It is in NP iff the zero test u_k = 0 (k in binary) has short certificates on the candidate set; EqSLP ∈ NP is open.
2. The true exponent of M in the first-zero bound: 1 from below (Result 7), e_N from above.
3. Growing order: the announced bound has length P(N)·ℓ(M), and P(N) grows faster than a tower of factorials, so the coRP algorithm stays polynomial only for orders of iterated-logarithmic size.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (SkolemProblem.lean: `skolemBound_explicit`, `skolemZerosPeriodic_explicit`, `positivity_explicit`). P. Bacik, J. Ouaknine, J. Worrell, *On the complexity of the Skolem problem at low orders*, arXiv 2507.11234. V. Chonev, J. Ouaknine, J. Worrell. S. Akshay, N. Balaji, A. Murhekar, R. Varma, N. Vyas (STACS 2020). V. Blondel and N. Portier. E. Allender, P. Bürgisser, J. Kjeldgaard-Pedersen, P. B. Miltersen. S. Zachos. M. Mignotte, T. N. Shorey, R. Tijdeman, N. K. Vereshchagin. J. Yu (NP = D, hexagon 2612.00279); [ShortProofNPEqualsD](../ShortProofNPEqualsD/) (second proof, Lean-verified). Earlier package in this series: AnnouncedSkolemAndPositivityStatementsConsistency.

Proofs: [Proof.md](Proof.md).
