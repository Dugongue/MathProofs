# Reassessment and corrections

**Correction to the cycle and joint examples in revision 779ea67bd8d0f7c9b8e0a726eeb4af51c34634a6.** The equality in [Kopparty, Moshkovitz and Zuiddam, Theorem 6.1](https://sites.math.rutgers.edu/~sk1233/GR-tensor.pdf) is for border subrank. Remark 6.2 gives an ordinary upper bound. The assertion of ordinary equality and the claimed ordinary two-sided polynomial estimate in the cyclic examples are withdrawn. Already at side two ordinary subrank is two and border subrank is three. The two diagonal entries give an ordinary restriction of size two, and [Vengrovski's recovery-time argument](https://hexagonmath.org/pdf/2612.04515v1) bounds it above by two after integer rounding.

The [corrected cycle note](Cycles.md) gives the strict upper bound for direct sums of equal even sides and lifts border restrictions by a fixed linear embedding. The [joint example](Joint.md) now specifies a nonzero catalyst and separates three quantities. The border proportion is three quarters, the ordinary proportion has limsup at most one half, and the asymptotic subrank equals the minimum flattening rank. The tree characterization survives because a strict upper bound suffices. The [torsion note](Torsion.md) uses finite removed sets when speaking of open subsets.

## Review of the six starting points

* **Catalysts.** The pair algebra uses opposite multiplication on the second leg. A nonzero common auxiliary tensor has a nonempty block relation. The counting proof uses all test relations and the strict degeneration argument additionally requires an orbit dimension comparison. The new [configuration theorem](Configurations.md) instead uses subspace tuples and induction on rank.
* **Wires.** The three binary rank metrics use nonzero contractions of a division law. The complex capacity calculation is a separate statement, with opposite triangular factorizations and a limit parameter tending to zero. The raw and limit supports require different stabilizer arguments.
* **Companions.** Extending tensor orders to maximal orders before projection and retaining rational padding are both used. The ideal norm argument needs the prescribed quadratic residues. The generator lower bound survives common powers.
* **Determinants.** Halving selected two-primary classes can enlarge the realizing group. The argument bounds the generator count and relies on the norm-one supported ideal condition. No diagonal-action conclusion follows for all slots.
* **Cuts.** The best cut is chosen separately for every word. The triple-to-triangle projection preserves split cost. The residual-cover argument uses an expectation bound on the union of all violations. The [uniform finite estimate](Hypergraphs.md) uses a different cone decomposition before rounding.
* **Trees.** Equality for ordinary subrank uses finite restrictions along tree edges and [partition rank of the diagonal](https://arxiv.org/abs/1701.04475). It is unaffected by the error in the later cyclic examples. The lattice estimate uses a bounded tube and the minimal face, which can be smaller than the face exposed by the gradient.

The subsequent weighted-test, partition, mixed and elliptic constructions were also reviewed. The general weighted test still loses torsion, even though the exact rectangle argument works for the specified Hadamard family. Finite-dimensional catalyst generation and total support size are distinct budgets. The [price formulas](Prices.md) treat both. The analytic interpretation in the elliptic note remains explicitly dependent on its stated external rank input.

## Literature boundaries

The [individual matrix-pencil classification](https://arxiv.org/abs/0911.1803) includes elementary divisors. The [regular-pencil theorem](Jordan.md) concerns their recovery after arbitrary common factors and powers. It does not assert that strict degeneration is impossible for arbitrary Jordan data. Compare the [reported failure of general cancellation for stabilizer states](https://hexagonmath.org/2612.01744v1). The earlier restricted phase theorem and the new configuration theorem concern different classes.

The finite hypergraph argument uses the orthogonal representations and fiber construction of [Vrana and Christandl](https://arxiv.org/abs/1603.03964). The extra step is uniformity over all relative bond dimensions at fixed party count. For iterated matrix multiplication, [Chang, Gesmundo and Zuiddam](https://arxiv.org/abs/2604.19872) already give specific geometric-rank and border bounds. The three-block argument need not be sharp for ordinary uniform cycles.

For clarity, an explicit rectangular geometric-rank calculation in the same rank-stratification framework is as follows. Cut the cyclic list of bond dimensions at a smallest entry $a$ and write the rest in order as $n_1,\ldots,n_k$. The vanishing condition after leaving one party uncontracted is $X_k\cdots X_1=0$, where $X_i$ maps from dimension $n_{i-1}$ to $n_i$, with $n_0=a$. For successive image ranks $r_0=a\ge r_1\ge\cdots\ge r_k=0$, the codimension at step $i$ is $(n_i-r_i)(r_{i-1}-r_i)$ by restricting to the preceding image. On Grassmannian charts the restriction is a surjection of matrix spaces with constant kernel dimension, so these codimensions add. All profiles occur since $n_i\ge a$. With $d_i=r_{i-1}-r_i$, geometric rank is therefore
$$
\min_{d_i\in\mathbb Z_{\ge0},\,\sum d_i=a}
\left(\frac{a^2+\sum_i d_i^2}{2}+\sum_i(n_i-a)d_i\right).
$$
This computation is included for comparison only. It does not identify either subrank in general.

This review is internal. The references were checked selectively and no claim of publication priority is made.
