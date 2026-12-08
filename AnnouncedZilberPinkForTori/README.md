# The announced Zilber–Pink statement, read on algebraic tori

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Question

The announced Lean statement ZilberPinkConjecture.lean encodes "mixed Shimura varieties" by Lie lattices with a grading, a weight-2 subspace u and arithmetic groups. Does this encoding contain the simplest case, the torus G_m^N with torsion cosets as special subvarieties? If so, what does the announced count give there, and can it be made effective?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | The datum with Lie lattice Qw ⊕ Q^N, [w, e_i] = 2e_i, w as grading element and u = 0 satisfies every axiom of the Lean Datum. Its period domain is C^N, its arithmetic group is the translations by (1/2)Z^N, its forms are Laurent polynomials, and **its special subvarieties are exactly the torsion cosets of subtori**. Size s = N + 1, index 1; a variety with exponents ≤ E is cut out in weight 2E. With u = g_2 instead, only the whole torus is special | PROVED (checked against the Lean definitions) |
| Thm 2 | For X ⊂ G_m^N cut out by Laurent polynomials with exponents ≤ E, there are at most ack(26, 2E + N + 2) optimal subvarieties. Every point of X^{oa} lying in an algebraic subgroup of codimension > dim X is optimal, so there are at most that many such points | CONDITIONAL on the announced statements ZilberPinkConjecture.lean / MixedShimura.ZilberPink and MixedShimuraBounds.EffectiveBound (Alpöge and coauthor, Dec 2026; statements released without proof). The optimality lemma is PROVED |
| Thm 3 | For X over a number field, X^{oa} ∩ ⋃_{codim H > dim X} H is computable | CONDITIONAL as Thm 2, plus KNOWN inputs: Bombieri–Masser–Zannier structure theorem, Habegger's bounded height theorem, Northcott, relation lattices |
| — | Consistency: Theorem 2 recovers Maurin's theorem and the Bombieri–Masser–Zannier theorems for curves, and contradicts no known infinite family | PROVED (comparison) |
| Cor 4 | Pell families of case (c) with value conditions over a k-dimensional parameter space: the parameters mapping to X^{oa} are finite and computable when the number of conditions exceeds dim X; the anomalous part reduces to smaller tori | CONDITIONAL; termination of the recursion OPEN (settled for k = 1, unconditionally, in PellFamiliesWithJetConditions) |

## Known versus new

- KNOWN: Zilber–Pink for curves in tori (Maurin; Bombieri, Habegger, Masser, Zannier) with effective forms (Habegger); the bounded height conjecture for tori (Habegger); the structure theorem for anomalous subvarieties (Bombieri, Masser, Zannier). Zilber–Pink for subvarieties of G_m^N of dimension ≥ 2 is open in general.
- NEW: the explicit check that the announced Lean encoding contains G_m^N with the correct special subvarieties, and that the parameter u must be zero for this; the resulting explicit count ack(26, 2E + N + 2); and the effective procedure of Theorem 3, conditional on the announced count.

## Weakest step

The effectivity of the bounded height bound for X^{oa} when dim X ≥ 2, which we cite (it is fully effective for curves). An alternative route through the announced heights statement ZilberPinkHeights.lean needs a comparison between the asserted model and the standard monomial model. That comparison is sketched only.

## Open questions

1. Does the recursion on anomalous loci in Corollary 4 always terminate in a decision?
2. Write out the comparison of the existential model of ZilberPinkHeights.lean with the standard model for tori and for Kuga varieties. This would remove the weight-bound caveat in the Pell-family packages.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. R. Pink (mixed Shimura varieties and the Zilber–Pink conjecture). B. Zilber. E. Bombieri, D. Masser and U. Zannier (intersecting curves with algebraic subgroups; anomalous subvarieties). G. Maurin. P. Habegger (bounded height conjecture; effective height upper bounds on algebraic tori). D. Masser; G. Ge (multiplicative relations). D. Masser and U. Zannier (Pell equations in families).

Proofs: [Proof.md](Proof.md).
