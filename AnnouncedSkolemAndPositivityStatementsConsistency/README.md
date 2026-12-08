# The announced Skolem and positivity statements: exact content and consistency

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

In December 2026 L. Alpöge and a coauthor released Lean statements (all ending in `sorry`) claiming, among other
things, that the Skolem problem is decidable for all integer linear recurrences, with an explicit bound for the first
zero, and that positivity is decidable for all simple recurrences and for a class of "tame" non-simple ones. This
package reads `SkolemProblem.lean`, `SkolemPositivity.lean`, `EffectiveSubspace.lean` and `EffectiveRidout.lean`
exactly, and checks them against what is known.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | For fixed order and coefficient size there are finitely many sequences, so every explicit-threshold clause (first-zero bound, positivity threshold, sign threshold) is *equivalent* to the corresponding algorithm; existence of some bound is trivial | PROVED |
| Lemma 1.2 | Internal redundancy: SkolemProblem.Statement is equivalent to the periodicity clause plus the explicit positivity clause (plus trivial computability) | PROVED |
| Section 2 | Order ≤ 5 positivity, ultimate positivity of simple sequences, class forms: already KNOWN (Ouaknine–Worrell 2014). New: Skolem in general, positivity of all simple sequences, effective sign thresholds | KNOWN / literature check |
| Prop 3.3 | A class that is not Stable, not Oscillating and not simple-dominant has dominant count ≥ 6, and count 6 or 7 forces count 6 with one real and one conjugate pair of double dominant roots. So the announced "count ≤ 5" and "count = 7" tame cases are automatically Stable, Oscillating or simple-dominant | PROVED |
| Prop 3.5 | In that residual shape, the classes with \|B\| > 2πA (and those with nonzero constant defect E < 0) are negative infinitely often (three-gap theorem plus Baker). The announced cut \|B\| < 7A uses the least integer above 2π; the Ouaknine–Worrell order-6 hard instances lie in 0 < \|B\| ≤ 2πA, inside the excluded region | PROVED (unconditional) |
| Corollary | `PositivityTame` adds no arithmetic content beyond `PositivityStableOrOscillating` and `PositivitySimpleDominant`; all claimed non-simple cases are elementary or Baker-level. The deep clauses are positivity of simple sequences, Skolem, and effective sign thresholds | PROVED (given Props 3.3, 3.5) |
| Prop 4.1 | Skolem decidability, the zero-set description, effective sign thresholds and positivity of simple sequences all follow from the announced effective subspace statement (effective S-unit equations; effective Evertse / van der Poorten–Schlickewei growth) | KNOWN-IMPLICATION, CONDITIONAL on `EffectiveSubspace.lean` (sketch) |
| Remark 4.2 | The Lean subspace statement uses forms over the same field as the points; it still gives effective Roth/Ridout via the Galois closure and conjugate forms. For r = 2 it is a pure height bound, consistent with `EffectiveRidout.lean` | PROVED |
| Section 5 | No tension with NP-hardness of Skolem or with the Ouaknine–Worrell order-6 hardness: the announcement does not claim positivity for non-simple order-6 sequences in the hard shape | consistency check |

## Known versus new

The reductions "effective subspace ⇒ Skolem / positivity of simple sequences" are folklore (Section 4). New here:
the exact shape of the non-tame residue, the observation that the count-7 and count ≤ 5 tame cases are redundant, the
elementary treatment of |B| > 2πA (which explains the constant 7), and the equivalence of the explicit bounds with
plain decidability.

## Weakest step

The effective induction in Proposition 4.1 is a sketch of the standard subspace-to-unit-equation argument. The
Baker step in Proposition 3.5 (lower bound for the inhomogeneous distance) is standard.

## Open questions

- The true universal one-sided inhomogeneous constant κ* (we use κ* ≤ 2 from the three-gap theorem); it gives the
  exact unconditional cut |B| > πκ*A.
- Is positivity in the critical shape with 0 < |B| ≤ 2πA decidable assuming the full announcement? The announcement
  does not claim it, and Ouaknine–Worrell's reduction suggests it is as hard as computing one-sided inhomogeneous
  approximation constants of numbers arg(λ)/2π.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J. Ouaknine and
J. Worrell (positivity of low-order and simple recurrences; ultimate positivity); M. Mignotte, T. N. Shorey,
R. Tijdeman and N. K. Vereshchagin (Skolem for order ≤ 4); Y. Bilu, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser,
J. Worrell (Skolem meets Schanuel); V. Blondel and N. Portier (NP-hardness); J.-H. Evertse, A. J. van der Poorten,
H. P. Schlickewei (growth of recurrences); W. M. Schmidt (subspace theorem); J.-H. Evertse and K. Győry (unit
equations); A. Baker; the three-distance theorem (Sós, Świerczkowski).

Proofs: [Proof.md](Proof.md).
