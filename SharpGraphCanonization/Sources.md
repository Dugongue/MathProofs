# Sources for the proofs

[Proof index](README.md)

The numbering in the proofs refers to the versions linked here. The [bibliography for the earlier reductions](../FixedParameterCanonization/Sources.md) gives the other references for permutation algorithms, local group structure and graph decomposition.

<a name="ycl"></a>

## YCL

Xuda Ye, Deming Chu and Guang Lin. [Graph Isomorphism at Bounded Maximum Degree is FPT](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/main.pdf). Manuscript dated December 23, 2026.

We use these inputs from this manuscript, including the classification-dependent group results.

- Chapters 3–5 give the permutation, finite field, algebra and simple group algorithms. Proposition 5.16 supplies deterministic algebraic primitives with the characteristic charged by value.
- Chapters 6–7 give compatible tables, the cyclic-space and mixed-action definitions, the support tests and the vector reductions. The ambient group on the complement and the actual projected group play distinct roles in Definitions 6.34–6.35.
- Chapters 13–16 give the two-unit transport machinery, normalization costs, history operations, semisimple tests and radical descent. The recursive accounting in Section 13.4 and Proposition 16.9 is used in [Letters](Letters.md).
- Chapters 18–22 give movement tests, the named linear group reductions and the width and index bounds used in [Heavy](Heavy.md).
- Chapters 23–24 supply the refined fourth-power projections and the group covers with quantitative estimates, especially Lemma 23.16, Proposition 24.8 and Corollary 24.9. The earlier reductions use Corollary 24.12 for two specified inputs.

The proofs here adapt transport arguments to the choice of canonical representatives. The claims about these choices and their cost are proved separately in the linked files.

<a name="ycz"></a>

## YCZ

Xuda Ye, Deming Chu and Zhihan Zhang. [Graph Isomorphism with an Excluded Topological Minor](https://github.com/xuda-ye-math/Graph-Isomorphism-Exclude/blob/658f655bf50b59c0182c1b73d475dd431c2e0389/Paper/main.pdf). Manuscript dated December 23, 2026.

Sections 4–5 supply the graph recursion. Sections 6–8 give the marks for local position groups. Appendix B gives the moment method and nonmodular representation inputs. Section 10 asks about canonical labeling at the isomorphism time bound.

<a name="liston"></a>

## Liston

M. Liston. [Canonical forms for graphs in time $`n^{O(\log n)}`$](https://doi.org/10.5281/zenodo.24024501). Zenodo, November 6, 2026. Theorem 2 is used for ordinary strings on polynomially bounded auxiliary domains.

<a name="qs"></a>

## QS

Youming Qiao and Xiaorui Sun. [Canonical forms for matrix tuples in polynomial time](https://arxiv.org/abs/2409.12457). FOCS 2024. Corollary 1.2 and the algorithmic primitives of Theorems 3.2 and 3.4. The unit model construction in [Letters](Letters.md) explains the deterministic substitutions with characteristic charged by value.

<a name="wolf"></a>

## Wolf

Thomas R. Wolf. [Solvable and nilpotent subgroups of GL(n, qᵐ)](https://doi.org/10.4153/CJM-1982-079-5). Canadian Journal of Mathematics 34 (1982), 1097–1111. Order bounds for solvable completely reducible groups.
