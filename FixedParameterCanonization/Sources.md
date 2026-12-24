# Sources for the proofs

[Proof index](README.md)

The results used for comparing two given inputs, choosing a model in one orbit, and decomposing a graph have different roles. Below, manuscript references specify the versions used for numbering.

<a name="ycl"></a>

## YCL

Xuda Ye, Deming Chu and Guang Lin. [Graph Isomorphism at Bounded Maximum Degree is FPT](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/main.pdf). Manuscript dated December 23, 2026.

Chapters 3–5 give the permutation, algebra and simple group routines. Chapters 6–7 supply the table, mixed action and vector structure. Chapters 9–12 give the link and affine projections, the small permutation images and the recursive cut. Chapters 23–24 supply the coordinate bounds and compatible-table comparison. Corollary 24.12 is used only with specified inputs. The restriction method also draws on Srinivasan Arunachalam, Arkopal Dutt and Louis Schatzki, [Graph Isomorphism in Parameterized Quantum Polynomial Time](https://arxiv.org/abs/2612.37693v1), Section 5.

<a name="ycz"></a>

## YCZ

Xuda Ye, Deming Chu and Zhihan Zhang. [Graph Isomorphism with an Excluded Topological Minor](https://github.com/xuda-ye-math/Graph-Isomorphism-Exclude/blob/658f655bf50b59c0182c1b73d475dd431c2e0389/Paper/main.pdf). Manuscript dated December 23, 2026.

Sections 4–5 supply the graph recursion. Sections 6–8 give the marks for local position groups. Appendix B gives the moment method and nonmodular representation inputs. Section 10 asks about canonical labeling at the isomorphism time bound.

<a name="liston"></a>

## Liston

M. Liston. [Canonical forms for graphs in time $`n^{O(\log n)}`$](https://doi.org/10.5281/zenodo.24024501). Zenodo, November 6, 2026. Theorem 2 is used for ordinary strings on polynomially bounded auxiliary domains.

<a name="qs"></a>

## QS

Youming Qiao and Xiaorui Sun. [Canonical forms for matrix tuples in polynomial time](https://arxiv.org/abs/2409.12457). FOCS 2024. Corollary 1.2 and the algorithmic primitives of Theorems 3.2 and 3.4. The proof on mixed actions explains the deterministic substitutions with characteristic charged by value.

<a name="wolf"></a>

## Wolf

Thomas R. Wolf. [Solvable and nilpotent subgroups of GL(n, qᵐ)](https://doi.org/10.4153/CJM-1982-079-5). Canadian Journal of Mathematics 34 (1982), 1097–1111. Order bounds for solvable completely reducible groups.

<a name="macedo"></a>

## Macedo

André Macedo. [The Hasse norm principle for $`A_n`$-extensions](https://arxiv.org/abs/1806.11563). Lemma 2.6 on Schur multipliers.

<a name="sagan"></a>

## Sagan

Bruce E. Sagan. *The Symmetric Group*, second edition, Springer, 2001. Specht modules, the hook-length formula and the Pieri rules.

<a name="neuentopo"></a>

## NeuenTopo

Daniel Neuen. [Isomorphism testing for graphs excluding small topological subgraphs](https://arxiv.org/abs/2011.14730v3). ACM Transactions on Algorithms 20 (2024). Theorem 2.1 supplies the extremal bound. Section 4 develops the closure graph, quotient colors and the shortest-path argument used in the cubic refinement.

<a name="gnw"></a>

## GNW

Martin Grohe, Daniel Neuen and Daniel Wiebking. [Isomorphism testing for graphs excluding small minors](https://arxiv.org/abs/2004.07671v2). SIAM Journal on Computing 52 (2023), 238–272. Theorem 4.1 in the form quoted by Neuen gives the ordinary boundary estimate.

<a name="gns"></a>

## GNS

Martin Grohe, Daniel Neuen and Pascal Schweitzer. [A faster isomorphism test for graphs of small degree](https://arxiv.org/abs/1802.04659). SIAM Journal on Computing 52 (2023).

<a name="luk82"></a>

## Luk82

Eugene M. Luks. Isomorphism of graphs of bounded valence can be tested in polynomial time. Journal of Computer and System Sciences 25 (1982), 42–65.

<a name="sim70"></a>

## Sim70

Charles C. Sims. Computational methods in the study of permutation groups. *Computational Problems in Abstract Algebra*, Pergamon, 1970, 169–183.

<a name="fhl80"></a>

## FHL80

Merrick Furst, John Hopcroft and Eugene Luks. Polynomial-time algorithms for permutation groups. FOCS 1980, 36–41.

<a name="ser03"></a>

## Ser03

Ákos Seress. *Permutation Group Algorithms*. Cambridge University Press, 2003.

## Further background on canonical labeling

- László Babai and Eugene M. Luks. Canonical labeling of graphs. STOC 1983, 171–183.
- László Babai. Canonical form for graphs in quasipolynomial time. Preliminary report, STOC 2019, 1237–1246.
- Pascal Schweitzer and Daniel Wiebking. [A unifying method for the design of algorithms canonizing combinatorial objects](https://arxiv.org/abs/1806.07466). STOC 2019.
- Daniel Wiebking. [A decomposition-compatible canonization framework for the graph isomorphism problem](https://doi.org/10.18154/RWTH-2021-06242). Doctoral dissertation, RWTH Aachen University, 2021.
- Daniel Neuen. [Hypergraph isomorphism for groups with restricted composition factors](https://arxiv.org/abs/2002.06997). ACM Transactions on Algorithms 18 (2022).
