# Large union-closed families of bounded breadth have an element of frequency at least 1/2 - o(1)

**Status:** informal hand proof, for review; not independently audited. No computation is used. Frankl's union-closed sets conjecture itself remains **open**.

The *breadth* of a finite union-closed family $F$ is the largest $k$ for which some $k$ members each contain a point lying in none of the other $k-1$. It is the breadth of the lattice $F\cup\{\varnothing\}$, it equals the VC-dimension of $F\cup\{\varnothing\}$, and it is at most the height.

| # | Statement |
|---|---|
| 1 | **Few far columns.** Let $0<\zeta<1/2$, let $\lvert F\rvert=m$, and suppose every element has frequency at most $1/2-\zeta$. Then $F$ has more than $(3+\sqrt5)\,\zeta\log_2 m$ elements whose incidence columns pairwise differ on more than $e^{-8/\zeta}m$ members. |
| 2 | **Bounded breadth.** If $F$ has breadth at most $d$ and $m\ge3$ members, some element has frequency greater than $1/2-11d/\ln\ln m$. |
| 3 | **Many frequent elements.** For fixed $d$ and $\zeta$, the number of distinct columns of frequency above $1/2-\zeta$ is at least $\frac{\zeta}{1+\zeta}\log_2 m-O_{d,\zeta}(1)$. |
| 4 | **The breadth-$d$ constant.** Let $c^{(d)}$ be the infimum of the largest frequency over families of breadth at most $d$. Either $c^{(d)}=1/2$, or $c^{(d)}$ is attained by a family of bounded size. So $c^{(d)}$ is computable to any accuracy, in principle. |
| 5 | **Limits of the statement.** For odd $d\ge3$ there are families of breadth at most $d$ and unbounded size whose largest frequency tends to $\frac{3d+1}{4d}$. For $d=3$ this is $5/6$. So the bound cannot be improved to $1-o(1)$. |

The proofs are in [Proof.md](Proof.md).

**Idea.** The two-sample entropy method loses its factor (0.38 instead of 1/2) only at elements where *both* samples are undecided given their histories. Reveal first a net $R$ of representative columns. After that, each sample is undecided at a given element with small probability, so two independent samples are almost never undecided at the same element. The loss becomes negligible, and the only cost is the entropy of $R$, which is bounded when the breadth is bounded.

**What is not covered.** The bound $1/2-o(1)$ is not the exact bound $1/2$, even for large $m$. The cutoffs are doubly exponential in $d/\zeta$, far beyond any enumeration. For unbounded breadth the theorem says only that a counterexample needs many pairwise far columns.

**Open.** (a) For fixed $d$, is the largest frequency at least $1/2$ for all large $m$? (b) What is the limit inferior $g(d)$ of the largest frequency as $m\to\infty$ at breadth at most $d$? Here $1/2\le g(d)$ for all $d$, and $g(d)\le\frac{3d+1}{4d}$ for odd $d\ge3$. (c) Is $c^{(3)}=1/2$? This was asked in [FranklThreePointTransversals](../FranklThreePointTransversals/README.md).

## Relation to earlier work

The entropy method is due to Gilmer (arXiv:2211.09055). The deficit identity in Lemma 1 is recorded by Peng (hexagon 2612.00255) and written as an inner product by Ganz (hexagon 2612.04713), whose notation we follow. Ganz proves strict majorities for large families of small *average coheight*; the repository package [MajoritiesAndReconstruction](../MajoritiesAndReconstruction/README.md) concerns the same regime. Bounded breadth allows unbounded height, for example products of $d$ chains, so the hypotheses differ. Joshi and Waphare proved the exact conjecture for breadth at most two. The general constant is currently above $0.4043$ (Dumitru, hexagon 2612.04815, computer-assisted preprint). Statement 3 is a bounded-breadth case of the question of Das and Wu (arXiv:2412.03862) on the $k$-th frequency. Long (hexagon 2612.06645) shows that the *global* infimum is not attained if it is below $1/2$; statement 4 shows the opposite at fixed breadth. Searches of arXiv and Hexagon on 25 December 2026 for union-closed families with bounded breadth or VC-dimension found no version of statements 1–5, but novelty has not been checked exhaustively.
