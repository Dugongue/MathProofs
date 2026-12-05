# Masked matrix multiplication rank, and hardness as a function of the solver budget

Status: informal written proofs, for review. Spot-checked, but only part of the work has had a line-by-line audit. Labels such as [mem] in the notes mark citations taken from memory.

## Question

We started from a proposed principle: squeezing the solver (fewer multiplications, fewer registers, lower precision) should push a fixed computational problem from easy, to NP-hard, to undecidable. We call this the solver-budget concept. Its three proposed regimes and five implications were tested on bilinear maps, mainly matrix multiplication.

**Verdict: the concept is refuted.** Shrinking the budget makes problems easier, not harder. Undecidability comes from the coefficient ring or from loops, never from the budget. Precision, depth and I/O only change which class a problem belongs to. The correct picture is a trichotomy in the coefficient ring, the same shape as the finite-image law for Manin's bilinear systems.

The work then focused on the natural matrix-multiplication case, **masked matrix multiplication**: the tensor $T_S=\sum_{(i,j,k)\in S}x_{ij}\otimes y_{jk}\otimes z_{ki}$ for a set $S$ of triangles. MASKRANK asks for its rank.

## Main results

| Result | Status | Note |
|---|---|---|
| **Conjecture Q is false.** The 12-point mask BB12 contains no Q7 (a $2\times2\times2$ cube minus a corner), yet $R(\mathrm{BB12})=11<12$, over every field and every nonzero commutative ring. A second 12-point example, $P_3$, has $10\le R\le 11$. | Proved | [BB12AndBiniBundles](BB12AndBiniBundles.md) |
| **Bini bundles.** $m$ Bini masks sharing the two lines of one virtual point have rank $5m+1$. So Q7-free masks can save an unbounded number of products. | Proved | [BB12AndBiniBundles](BB12AndBiniBundles.md) §3 |
| **Single-line inertness (Theorem I).** A Q7 sharing exactly one line with a point-disjoint mask $B$ adds exactly 6: $R(A\cup B)=6+R(B)$. | Proved | [BB12AndBiniBundles](BB12AndBiniBundles.md) §4 |
| **Conditional NP-hardness.** MASKRANK is NP-hard over every field, and NP-complete over finite fields, given one lower bound on an explicit family: $R(T_{S(G)})\ge|S(G)|-\nu(S(G))$ (CONJ X_sub). Includes NP-hardness of maximum induced pseudoforest at maximum degree 4. | Conditional on CONJ X_sub | [ConditionalNPHardness](ConditionalNPHardness.md) |
| **Core calculus.** Move rule and unique core: $R(T_S)=|S\setminus\kappa|+R(T_\kappa)$. The minimum core has 7 points: $R(Q7)=6$, so every mask with at most 6 triangles has rank $|S|$. Masks whose incidence cycles are edge-disjoint (cactus masks) and planar masks have rank $|S|$. | Proved over fields; the size-6 case split is unchecked | [CoreCalculus](CoreCalculus.md) |
| $R(A4)=12=|S|$ for the 12-point mask A4, over every field and every nonzero commutative ring. | Proved | [RankOfA4](RankOfA4.md) |
| Two full cubes sharing a point (the tridiagonal part of a product of $3\times3$ tridiagonal matrices): $R\in\{12,13\}$. A cube point-attached to any mask adds between 5 and 6. | Proved; 13 is supported by computer search only | [TwoCubesSharingAPoint](TwoCubesSharingAPoint.md) |
| **Linear-support rank is NP-hard over every field and over $\mathbb Z$.** Rank of 0/1 tensors with linear support is NP-hard over every field (Theorem L) and over $\mathbb Z$ without any freeing lemma (P2). Peeters' minrank theorem is reproved from the source. | Proved | [LinearSupportHardness](LinearSupportHardness.md), [PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md) |
| Gluing laws, cube exchange, the eat lemma, and Q7 packing in point-glued cube complexes equals a maximum induced pseudoforest. | Proved | [CubeExchange](CubeExchange.md), [Q7RigidityAndGluing](Q7RigidityAndGluing.md) |
| Q7 has a unique orbit of rank-6 decompositions (1 over $\mathbb F_2$, $(q-1)^3$ over $\mathbb F_q$, 8 over $\mathbb Z$). | Conditional on de Groote's theorem for the field in question | [Q7RigidityAndGluing](Q7RigidityAndGluing.md) |
| Elementary lower bound $R(T_S)\ge|S|^{2/3}$, from flattenings and Loomis–Whitney. | Proved | [LiteratureAndBounds](LiteratureAndBounds.md) |

### The solver-budget axes

| Result | Status | Note |
|---|---|---|
| **Coefficient ring.** $\mathrm{rank}_A T\le r$ is NP-complete over finite reduced rings, equivalent to $\mathrm{HTP}(\mathbb Q)$ over $\mathbb Q$, $\exists\mathbb R$-complete over $\mathbb R$, and $\Sigma_1$-complete over every infinite finitely generated domain. New here: the finite/infinite split for finitely generated rings, and rank over a product ring equals the maximum over its factors. | Proved, via Shitov | [SynthesisOverRings](SynthesisOverRings.md) |
| **Registers.** With recomputation and cancellation allowed, the minimum register count for a bilinear map has a closed form, so it is decidable in linear time. Pebbling hardness belongs to a fixed DAG, not to the map. **Computing $x\mapsto Ax$ in place, division-free, with no extra register is impossible for $n\ge2$**; with division, no extra register is needed. | Proved; the closed forms are probably folklore | [RegisterBudgets](RegisterBudgets.md) |
| **Precision.** The minimum precision exponent satisfies a trichotomy $b_{\min}(p)\in\{O(1),\ \kappa p+O(1),\ \infty\}$ with $\kappa$ rational and $\kappa\le h/(3g)$, tight for W. Bounded-coefficient rank is NP-hard, but that part is prior art (Håstad with Hillar–Lim). | Proved after the audit's fix | [PrecisionDepthIO](PrecisionDepthIO.md), [AuditOfPrecisionResults](AuditOfPrecisionResults.md) |
| **Budget window over $\mathbb F_q$.** $r=O(1)$ is in P; $N^\varepsilon\le r\le N-N^\varepsilon$ is NP-complete; $r\ge N^2$ is trivial; hardness is not monotone in the budget. Synthesis over a finitely generated ring is decidable iff the ring is finite (then NP-complete). Tally sets give a barrier: a fixed family such as $\langle n,n,n\rangle$ cannot be NP-hard unless P = NP. | Proved; the padding lemma is proved over fields only | [BudgetWindows](BudgetWindows.md) |

## Corrections made along the way

- Conjecture Q, proposed in [CoreCalculus](CoreCalculus.md), is refuted in [BB12AndBiniBundles](BB12AndBiniBundles.md).
- Claim C14 of [Q7RigidityAndGluing](Q7RigidityAndGluing.md) (rank 12) is refuted; the rank is 11.
- The "counterexample" to JaJa freeing over $\mathbb Z$ in [UnitDiagonalMinrankOverZ](UnitDiagonalMinrankOverZ.md) is not one, and Lemma 13′ there is false.
- Bounded-coefficient NP-hardness in [PrecisionDepthIO](PrecisionDepthIO.md) is prior art.

Each affected note starts with a "Later corrections" box.

## Open questions

1. **MASKRANK.** Is it NP-hard over $\mathbb F_q$? Is it $\Sigma_1$-hard over $\mathbb Z$? The cleanest route is CONJ X_sub, whose base case is two full cubes sharing a point: is the rank 13?
2. A rank formula for masks that counts merges of Bini corrections at shared virtual points.
3. $R(P_3)$: 10 or 11?
4. JaJa freeing over $\mathbb Z$.
5. The scope of de Groote's uniqueness theorem over $\mathbb F_q$, $q\ge3$.
6. Is $\mathrm{rank}_{\mathbb Z}\langle n,n,n\rangle$ computable? Is NP-hardness of border rank for masks provable?
7. Extra registers for in-place $x\mapsto Ax$: between 1 and $n-1$ in general.

## Credits

Shitov's theorems on tensor rank over rings, Håstad's NP-completeness of tensor rank, Peeters' minrank theorem, JaJa–Takche freeing, Bini's approximate algorithms, de Groote's uniqueness theorem for Strassen's algorithm, Hackbusch's border-rank divergence rates, Vrana's masked-matrix-multiplication tensors, and the Mahaney / Ogihara–Watanabe sparse-set theorems. Computer searches were used only as evidence, never in a proof.
