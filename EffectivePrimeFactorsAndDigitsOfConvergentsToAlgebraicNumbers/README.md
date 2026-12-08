# Prime factors and digits of the convergents to an algebraic number: effective rates

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

Let α be a real algebraic number of degree d ≥ 3 with convergents p_k/q_k. Bugeaud and Nguyen (Pacific J. Math. 2023)
list four questions about (q_k): (A) does the greatest prime factor P(q_k) tend to infinity, and how fast? (B) does the
number L(q_k, b) of nonzero base-b digits tend to infinity, and how fast? (C) perfect powers among the q_k; (D)
intersections with linear recurrences. For (A) they note that P(q_k) → ∞ follows easily from Ridout's theorem "but we
have no estimate of the rate of growth" (unconditionally, linear forms in logarithms give only
P(p_k q_k) ≫ log₂ q_k · log₃ q_k / log₄ q_k, with log_j the j-fold iterated logarithm). For (B) they prove L(q_k, b) → ∞
by the p-adic subspace theorem and write that an effective version "seems to be a very difficult problem".

In December 2026 L. Alpöge and a coauthor announced (Lean statements, proofs not yet public) an effective Ridout theorem
with an explicit constant (`EffectiveRidout.lean`) and an effective subspace theorem with explicit exceptional
hyperplanes (`EffectiveSubspace.lean`). What do they give for (A) and (B)?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For every finite set S of primes and t ≥ 0: if log q_k ≥ C(d,t)(1 + log‖f‖₁ + Σ_{ℓ∈S} log ℓ), then [p_k]_S · [q_k]_S < q_k^{1/(t+1)}, where [N]_S is the S-part of N, f the minimal polynomial of α in Z[X], ‖f‖₁ the sum of absolute values of its coefficients and C(d,t) = ridoutExplicit(d,t) | PROVED from `EffectiveRidout.lean` |
| Cor 2 | Answer to (A) with a rate: P(q_k) > (log q_k / C(d,0) − 1 − log‖f‖₁) / 1.017 for every k ≥ 1; similarly P(\|p_k\|) > (log q_k / C(d,1) − 1 − log‖f‖₁)/1.017 once q_k ≥ (2/\|α\|)² + 2. So P(q_k) ≫_d log q_k, against the unconditional log₂·log₃/log₄ for P(p_k q_k) | PROVED from `EffectiveRidout.lean` + Rosser–Schoenfeld |
| Thm 3 | Answer to (B), effective: for each b ≥ 2 and K ≥ 1 there is a computable Q(α, b, K) such that q_k > Q implies L(q_k, b) > K and DC(q_k, b) > K (number of digit changes); the same for \|p_k\| | PROVED from `EffectiveSubspace.lean` (Galois-twisted forms, induction on the number of digits with gap merging) |
| Remark 4 | The rate in Thm 3 is the inverse of a K-fold iterate of an explicit function built from singleBound; it is computable but extremely slow (unlike Stewart's log k / log log k for quadratic α) | honest scope |
| — | (C) perfect powers among q_k and (D) recurrences meeting (q_k) effectively (Bugeaud–Nguyen Thm 1.1 uses Kulkarni–Mavraki–Nguyen, a subspace argument in unbounded dimension) | OPEN here; not attempted |

## Known versus new

KNOWN: P(q_k) → ∞ and [q_k]_S < q_k^ε for large k (Ridout, ineffective); L(q_k, b) → ∞ (Bugeaud–Nguyen, ineffective);
effective results for quadratic α (binary recurrences; Stewart); Erdős–Mahler and Shorey for general irrationals.
NEW (conditional on the named announced statements): the effective S-part bound with an explicit threshold (Thm 1),
the rate P(q_k) ≫ log q_k with explicit constant (Cor 2), and an effective version of the digit result (Thm 3), which
Bugeaud and Nguyen describe as very difficult.

## Weakest step

Theorem 3: the subspace statement is applied to rational points with Galois-twisted forms (Proof.md §3), and the
exceptional-hyperplane case is resolved by an induction on the number of digits in which a bounded gap lets two
digits merge into one bounded coefficient. We check every case of the induction, but the bookkeeping of the bounds is
written qualitatively (computable), not numerically.

## Open questions

- Effective versions of Bugeaud–Nguyen Theorem 1.1 (finitely many coincidences u_n = q_k with a non-degenerate
  recurrence) from the announced statements.
- A numerically usable rate in Theorem 3.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (statements used:
`EffectiveRidout.lean`, `EffectiveSubspace.lean`). Y. Bugeaud and K. D. Nguyen (arithmetical properties of convergents to
algebraic numbers); D. Ridout; W. M. Schmidt and H. P. Schlickewei (subspace theorem); P. Erdős and K. Mahler; T. N. Shorey;
C. L. Stewart; J. B. Rosser and L. Schoenfeld; H. W. Lenstra and J. O. Shallit.

Proofs: [Proof.md](Proof.md).
