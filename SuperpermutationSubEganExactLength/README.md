# The Lean sub-Egan superpermutation: exact length, margin, and a transfer principle

**Status: written proof, not independently audited.** It is a reconstruction of a published Lean proof, an exact length count, and an audit of the statement. It is not a new record. The construction is weaker than the best published bound, as the table below shows.

## Summary

On 2026-12-11 Left to Solve accepted a 4,677-line Lean proof by @aleph-rho (PR #252005, github.com/lefttosolve2/open-math-agents/pull/252005) of

```
∀ n, 7 < n → ∃ s : List (Fin n), IsSuperpermutation s ∧ s.length < eganBound n
```

where `eganBound n = n! + (n-1)! + (n-2)! + (n-3)! + n - 3`. We read the whole construction and extract three things.

1. **Fidelity.** The statement is faithful. `IsSuperpermutation s` says that every `List.ofFn σ` with `σ : Equiv.Perm (Fin n)` is a contiguous infix of `s`. `eganBound` is Egan's formula, with no truncated subtraction for n > 7. The one weakness is that the question is out of date. The statement file presents it as open, following Wikipedia, but Egan − 1 constructions for n ≥ 8 were posted in July 2026 (Raudvere for n = 8, Echols for n = 9 and 10, and a general Egan − 1 construction credited to Raudvere). Pantone proved the much stronger bound `(43/80 + o(1))(n-3)!` in Lean on 2026-09-29. The site files the result as a known result, now formalized. That is correct.
2. **Exact length (Theorem A).** For n ≥ 9 the Lean word has length exactly
   `L_PR(n) = n! + (n-1)! + (n-2)! + (4/5)(n-3)! + (2n-7)(n-4)!/40`.
   For n = 8 it is 46185. Its margin below Egan is `(6n-17)(n-4)!/40 + n - 3`, which is about `(3/20)(n-3)!`. The coefficient of (n−3)! is therefore **17/20**, against 1 for Egan and 43/80 for Pantone.
3. **Transfer principle (Theorem B).** The induction only ever multiplies counts. Any "good state" at a single alphabet size, with short-slice density σ and connector divisor c, gives `L(n) ≤ n! + (n-1)! + (n-2)! + 2σ(n-3)! + (2n-7)(n-4)!/c` for every larger n. This beats Egan asymptotically if and only if `2σ + 2/c < 1`. The PR's base, found by Raudvere at k = 7, has σ = 2/5 and c = 40.

## Comparison

| n | Egan | Lean PR #252005 (Thm A) | Pantone, Lean (2026-09-29) | best posted (2026-10) | lower bound (Raudvere 2026-07) |
|---|---|---|---|---|---|
| 8 | 46205 | **46185** | 46181 | 46181 | 46093 |
| 9 | 408966 | **408849** | 408736 | 408732 | 408289 |
| 10 | 4037047 | **4036266** | 4034894 | 4034889 | 4032273 |
| 11 | 43948808 | **43942626** | 43930689 | 43930678 | 43910408 |
| 12 | 522910089 | **522854640** | 522748520 | 522745581 | 522562987 |
| 13 | 6749568010 | **6749014608** | 6747967798 | 6747918066 | 6746084365 |
| coeff. of (n−3)! | 1 | **17/20** | 43/80 | 4061/7560 (not formalized) | 0 (excess ~ (n−4)!/2) |

The Egan column, the Lean PR column and the n = 12 and 13 lower bounds are computed by us from the formulas. The other figures are as posted on the superpermutators mailing list; we have not re-verified them. Some of Pantone's small-n words also use a computer search for local improvements.

| question | previous best | ours | status |
|---|---|---|---|
| Is the Lean statement faithful? | "statement being verified" | faithful; the "open" framing is stale | audit done |
| Length of the PR's word | not stated (only `< eganBound`) | exact closed form, Theorem A | written proof |
| Margin below Egan | > 0 | `(6n-17)(n-4)!/40 + n - 3` | written proof |
| Does the PR beat the state of the art? | — | no: 17/20 > 43/80 | killed as a record |
| Base-to-all-n transfer | implicit in the Lean induction | explicit, with parameters (σ, c) (Theorem B) | written proof |

## Open questions

- Is there a good state with `2σ + 2/c < 43/80`, which would beat Pantone? Equivalently: a k = 7 (or larger) closed-trail decomposition with short density below about 1/4 and the anchor-hitting property.
- Is there a lower bound of order `ε(n-3)!` for some fixed ε > 0? The best known excess over n! + (n−1)! + (n−2)! + n − 3 is `⌈((n-3)!-1)/(2n-1)⌉`, which is o((n−3)!). The true coefficient of (n−3)! lies in [0, 4061/7560] asymptotically.
- Is the constraint that the total shift is divisible by (m − 1), which forces short slices, a real lower-bound obstruction for slice-type constructions?

## Credits

- Lean proof: @aleph-rho, PR #252005, github.com/lefttosolve2/open-math-agents/pull/252005, Left to Solve problem `wp-superpermutation`.
- The construction method is slice completion and transport by Jay Pantone (2026). The k = 7 base decomposition and the July 2026 lower bound are by Uku Raudvere (2026). The n = 9 and 10 Egan − 1 words are by William Echols (2026). All are as posted on the superpermutators group.
- The upper bound is Greg Egan's (2018), adapting Aaron Williams's Cayley-graph Hamiltonian path. The lower bound is by the Anonymous 4chan poster, Houston, Pantone and Vatter (2018).
- The other Left to Solve results of 2026-12-11 are @deetilya / bufoproover (PR #252142, github.com/lefttosolve2/open-math-agents/pull/252142, Rosenfeld's Vizing generalization, Open Problem Garden) and @zaileron (PR #197934, github.com/lefttosolve2/open-math-agents/pull/197934, Bondy's conjecture, arXiv 2606.03696). They are not used here.
