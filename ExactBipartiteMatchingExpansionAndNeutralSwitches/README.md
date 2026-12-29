# Exact bipartite matching from expansion and neutral switches

**Status.** The unrestricted deterministic polynomial-time question remains open here. These are research proofs for independent review. The constants in the polynomial bounds can be large. We make no claim of historical priority.

Let $n$ denote the order per shore. A quota $k$ is attainable when a perfect matching uses exactly $k$ red edges. Write $a,b$ for the smallest and largest attainable counts, after testing ordinary feasibility. A two-sided expander with parameter $\alpha>0$ satisfies $|N(S)|\ge (1+\alpha)|S|$ for every set of at most $n/2$ vertices on either shore. Linear spread means $b-a\ge\delta n$ for fixed $\delta>0$.

## Principal results

| Hypotheses | Deterministic conclusion | Proof |
|---|---|---|
| Constant two-sided expansion and linear spread | Outside $O(\log n)$ counts at **each global endpoint**, attainable counts are exactly a union of residue classes modulo a constant. Compute them and recover witnesses in polynomial time. The logarithmic scale is sharp. | [Proximity, Sections 1, 2 and 5](Proximity.md) and [Interior](Interior.md) |
| Constant two-sided expansion, each color has maximum degree at most two and each has a perfect matching | All quotas and witnesses in polynomial time. Includes the blue Hamiltonian cycle with a red permutation matching whenever their union expands. | [Proximity, Sections 3 and 6](Proximity.md) |
| Constant two-sided expansion and linear spread | Either recover the entire spectrum as full progressions in a fixed modulus, or exhibit a set of linear size at most half a shore with only $O(\log n)$ surplus neighbors in one optimal graph. | [Endpoints](Endpoints.md) with [Proximity, Section 2](Proximity.md) |
| Both optimal graphs expand by fixed positive amounts and spread is linear | Every quota and witness in polynomial time by the preceding alternative. | [Endpoints](Endpoints.md) |
| Constant two-sided expansion, arbitrary spread | Assuming Cong's quasipolynomial theorem, solve every quota at distance at least $O(\log^3 n)$ from both extrema, and all quotas when the spread is polylogarithmic. | [Compression](Compression.md) |
| Fixed number of integral quotas, bounded imbalance on alternating cycles admitting no score-preserving switch | Entire set of score vectors and witnesses in polynomial bit time. This covers bounded one-fooling number separately in every counted color, with arbitrary background edges. | [Switches](Switches.md) |

The two optimal graphs are the unions of all minimum and of all maximum perfect matchings, respectively. A large set of small surplus is an alternative output in the third row. It does not imply infeasibility. The expansion and cycle hypotheses are promises except where a recognition test is provided.

## A smaller problem with exactly the same difficulty as the expander case

[Proximity, Section 4](Proximity.md) proves the following equivalence of deterministic polynomial-time solvability, for fixed constants in the bounds.

* All quotas on constant two-sided expanders with linear spread.
* Quotas $t=O(\log n)$ on arbitrary bipartite graphs having an all-blue perfect matching.

The forward construction for a small quota adds an Euler-oriented high-girth expander with red arcs, blue loops and separated attachment sets. It preserves every count through the target and forces linear spread. In the other direction periodicity settles the middle. Nonnegative assignment slacks turn the two logarithmic strips into small red quotas.

This equivalence leaves open whether arbitrary instances reduce to either problem. The earlier [permutation reduction](../AtlasPermutationMatching/README.md) has no expansion guarantee. Conversely the high-girth construction need not give a single blue cycle and one red permutation. Combining the two reductions without their hypotheses would give an unsupported conclusion.

## Proof dependencies

1. [Interior](Interior.md) extracts many different gains of short closed walks by concentration and turns them into disjoint exchanges filling an arithmetic progression. Its branching argument first gives a logarithmic margin relative to each residue's own extremes.
2. [Proximity](Proximity.md) protects successively smaller intervals of a long discrepancy cycle. This shortens a fixed-group witness toward any reference within $O(\log n)$ rows. Combined with the [earlier exterior determinant](../AtlasMatchingSpectra/Algebra.md), it also gives a second proof of the periodicity theorem bypassing the branching argument. The reverse construction and sharpness use [Lubotzky, Phillips and Sarnak](https://doi.org/10.1007/BF02126799).
3. [Endpoints](Endpoints.md) inserts one positive-slack edge while keeping the previous ones. Failed insertions give tight Hall sets whose unions yield the large low-surplus set. The general endpoint result invokes [Gu, You and Zhang, Theorem 1.1](https://arxiv.org/abs/2612.39145) for fixed-modulus optimization. One can alternatively use the fixed-group assignment specialization of [Bodine and Kerger](https://hexagonmath.org/2612.04119v2). The unit-step variant uses ordinary matching.
4. [Compression](Compression.md) uses two minimum cuts to retain small Hall obstructions simultaneously for all choices at designated vertices. Its first two sections prove structural lemmas independently. Its algorithms for growing groups, small spread and the interior without a spread assumption invoke [Cong, Theorem 1](https://hexagonmath.org/pdf/2612.10078v1) only on small residual graphs. This external theorem has not been independently verified here.
5. [Switches](Switches.md) is a separate argument. Score-preserving permutations split alternating cycles. The [Steinitz lemma](https://arxiv.org/abs/1707.00481), supporting faces and induction on the number of quotas give a polynomial algorithm. The two main theorems there use neither Cong nor a modular optimization oracle.

For comparison see [Ryuzaki on fractional cycle packing](https://hexagonmath.org/2612.04941v1), [Gajulapalli on the Dirac threshold and random graphs](https://hexagonmath.org/2612.06396v1), [El Maalouly, Haslebacher and Wulf on dense graphs](https://arxiv.org/abs/2401.03924) and [Goel on general Exact Matching](https://arxiv.org/abs/2612.04427). The [withdrawn polynomial-time claim](https://arxiv.org/abs/2604.01571) supplies no premise.
