# BivariateMasonStothersEqualityIsOneVariable

**Summary.** Take coprime a + b = c in K[x, y] over a field of characteristic 0, and let N be the maximum total degree. Then deg rad(abc) ≥ N + 1. We show that **equality holds only when a, b, c are one-variable polynomials in a single linear form** ux + vy: the equality cases are exactly the one-variable Mason–Stothers equality cases composed with a linear map.

This gives an unconditional, two-line answer to the first and third configurations of MathOverflow 112662, which asks which polynomial identities the abc conjecture forbids. It also explains why the Lean proof accepted on Left to Solve (lefttosolve2/open-math-agents PR #212212, @AndrewG179) works. In that proof the hypothesis that v^2 = u^4 + k has positive rank is never used beyond k ≠ 0; the theorem holds for every nonzero k.

## Main theorems (full proofs in Proof.md)

- **Corollary 4 (bivariate Mason–Stothers).** deg rad(abc) ≥ N + 1.
- **Theorem 6 (rigidity).** If deg rad(abc) = N + 1, then a = A(ℓ), b = B(ℓ), c = C(ℓ) for a linear form ℓ = ux + vy and univariate A + B = C with deg rad(ABC) = N + 1. The converse also holds. Over the algebraic closure every irreducible factor of abc is a union of parallel lines.
- **Corollary 7.** For a, b, c ∈ Z[x, y] relatively prime with a + b = c: if xy | rad(abc), or if x^4 + k y^4 | abc with k ≠ 0, then deg rad(abc) ≠ deg c + 1. No rank condition is needed.

The proof uses the Wronskians W_i = b∂_i a − a∂_i b. Write W_i = (abc/rad)·U_i. Then every prime factor f of abc satisfies f | D f, where D = U_x∂_y − U_y∂_x. In the equality case U is constant, so D is a constant vector field and kills every f.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| mo-112662 (PR #212212) | the three configurations do not exist (Lean) | faithful; uses deg c where the question writes deg c, and is slightly stronger (no rank hypothesis needed) | equality case classified (Thm 6); parts 1 and 3 follow in two lines (Cor 7); part 2 cited from the Lean proof | written proof, not independently audited |
| mo-414431 (PR #196187) | "abc cannot fail on a variety" | **mistranslated**: the formal statement is one-variable Mason–Stothers (Mathlib `Polynomial.abc`), which the question takes as known | Theorem 6 is the two-variable rigidity relevant to the question's genus-0 remark | see audit package |

**Status:** written proof, not independently audited. Score 4.5/10. The bivariate lower bound is classical. We did not find the rigidity statement (Theorem 6) in the literature, but it is short and may be folklore.

## Open questions

1. Classify the cases deg rad(abc) = N + 2 (the "s = 1" case, where U has degree ≤ 1 and D is an affine vector field). We expect compositions with pencils of lines through a finite point, as well as genuinely two-dimensional examples such as the degree-96 identity in the question.
2. In n ≥ 3 variables, does equality force composition with one linear form?

## Credits

- Question: MathOverflow 112662, with the comments there (including the degree-96 counterexample to a variant).
- Left to Solve: statement credited to @coulterj, Lean proof by @AndrewG179 (PR #212212). mo-414431: @Interne52105110 (PR #196187).
- Mathematics: R. C. Mason, W. W. Stothers (polynomial abc).
