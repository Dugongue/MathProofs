# Effective Mahler and multiplicative Schmidt bounds for algebraic numbers; Mahler's 3/2 problem and Littlewood stay open

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.** No entry of the list is solved here. The two theorems are effective lower bounds, and the remaining rows record that each transcendence entry is unchanged and why.

## Main theorems

**Theorem 1 (effective Mahler bound, algebraic multiplier).** Let ξ > 0 be a real algebraic number of degree d ≥ 2 with minimal polynomial f ∈ ℤ[X]. Let p > q ≥ 1 be coprime integers and t ≥ 0. Then

  ‖ξ (p/q)^n‖ > p^{−n/(t+1)}  for every n > n₁ = log(2 L_f Y₀^d) / log(p/q),

where L_f = d‖f‖₁(1+|ξ|)^{d−1} and Y₀ = exp(C_{d,t}(1 + log‖f‖₁ + log rad(pq))), with C_{d,t} = ridoutExplicit(d, t) the constant of EffectiveRidout. The argument uses only EffectiveRidout and Liouville. Mahler (1957) proved the case ξ = 1 ineffectively from Ridout's theorem, and the ineffective version for algebraic ξ follows the same way. The earlier package EffectiveMahlerFractionalPartsAndIdealWaring treated rational ξ through abc, and remarked that Ridout does not apply there. Ridout does apply for irrational algebraic ξ, and this is that case.

**Theorem 2 (effective multiplicative Schmidt for algebraic pairs).** Let α, β be real algebraic numbers with 1, α, β linearly independent over ℚ, and let ε = 1/(t+1). Then

  n·‖nα‖·‖nβ‖ > ((2+|α|+|β|)·n)^{−ε}  for every n > n₀,

with n₀ explicit (Proof.md §2). The proof uses EffectiveSubspace in dimension 3 over the Galois closure with conjugate forms, then EffectiveRoth and Liouville on the exceptional hyperplanes. Schmidt (1970) proved this with an ineffective n₀.

## Table (entries of the list in this block)

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Mahler's 3/2 problem (Z-numbers) | open | **open**. Thm 1 gives ‖ξ(3/2)^n‖ > 3^{−εn} for algebraic ξ and n > n₁ explicit. That is a bound on how close to an integer the values get, not on where in [0,1) they lie, so it neither excludes nor produces algebraic Z-numbers | Thm 1, Remark 3 |
| Littlewood conjecture | open; known for pairs in one cubic field (Cassels–Swinnerton-Dyer) | **open**. For algebraic pairs the 41 statements give only the *lower* bound of Thm 2; Littlewood asks for liminf = 0, an upper statement | Thm 2, Remark 4 |
| Lehmer's Mahler-measure conjecture | open; Dobrowolski bound | **unchanged**. The only height lower bound among the 41 (Lang–Silverman, statement 31) is for abelian varieties over a fixed field, not for G_m with degree → ∞ | reading of `LangSilvermanConjecture` |
| Schanuel, four exponentials, periods, irrationality of γ, G, transcendence of ζ(3) | open | **unchanged**. Zilber–Pink cannot reach Schanuel (earlier package ZilberPinkCannotReachSchanuelExactGap). The 41 statements contain no transcendence statement about values of exp, log, ζ or periods | earlier package |
| Irrationality measures | Roth (algebraic, ineffective); π, γ open | algebraic numbers: effective exponent 2+ε is statement 11 itself (not repackaged); π, γ unchanged | statement 11 |
| Zilber–Pink | open | literally statement 29 (not repackaged) | statement 29 |

## Open questions
1. Can effective Subspace be combined with Mahler's digit dynamics g_{n+1} = ⌈3g_n/2⌉ to show that no Z-number is algebraic?
2. Does Littlewood hold for (√2, √3), or for any algebraic pair whose ℚ-span with 1 is not a cubic field?
3. Can the threshold n₀ in Theorem 2 be made single-exponential in the heights?

## Credits
Alpöge et al. (Dec 2026), statements EffectiveRidout, EffectiveRoth, EffectiveSubspace and LangSilvermanConjecture. K. Mahler (1957, 1968), D. Ridout, W. M. Schmidt (1970), J. W. S. Cassels and H. P. F. Swinnerton-Dyer (1955), L. Flatto, J. Lagarias and A. Pollington (1995), E. Dobrowolski, all cited by name. Earlier packages: EffectiveMahlerFractionalPartsAndIdealWaring, ZilberPinkCannotReachSchanuelExactGap.

Proofs: [Proof.md](Proof.md).
