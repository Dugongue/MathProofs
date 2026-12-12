# A limitation on three-way matching of pointed keys

**Conditional observation.** This note uses [Arithmetic tensor geometry, Theorem 1.1 and Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=3), from the [2026-12-12 release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md). We use the stated bound as a hypothesis. The tensor search and group-counting proofs do not require it.

Suppose one tries to compare three tables of pointed records by computing a universal trilinear match of their key frequencies. Use $b$-bit keys. With a common encoding, the quantity at issue is
$$
                  \sum_{z\in\{0,1\}^b}a_z b_z c_z .
$$
For example, the third table might select the keys allowed by another constraint. Even if some table uses a permuted encoding, a local permutation undoes it. The coefficient tensor for arbitrary input tables is the diagonal $Y=\sum_z e_z\otimes e_z\otimes e_z$. Testing on all triples of one-hot tables already fixes every coefficient.

Place the three tables at the vertices of a unit equilateral triangle. Model one summand of a proposed implementation by pairwise shared indices on edges, followed by arbitrary local linear maps. Each index of size $m$ costs $\log_2 m$ bits on its edge. Let $C$ be the greatest sum of edge costs in any one of $R$ summands. Write $Z$ for their combined coefficient tensor over the complex numbers.

Assume $Z$ has dyadic entries of denominator dividing $2^h$ and
$$
 Y=Z+G+L,\qquad G\in 2^u\mathbb Z^{2^b\times2^b\times2^b},\qquad
 \|L\|_F\le\eta\|Y\|_F,
$$
for $u\ge1$. Put $\epsilon=\log_2(1+3\eta)+h/(h+u)$. When $\epsilon<1$, the cited estimate yields
$$
 C+\tfrac32\log_2 R
       \ \ge\ \tfrac32 b-\tfrac92\epsilon b-\tfrac32\log_2 3 .
$$

Indeed the diameter is one, the half-perimeter is $3/2$, the entry count has binary logarithm $3b$, and the spectral value of the diagonal is $3b/2$. The direct-sum estimate in the proof of Corollary 1.2 bounds the value for $Z$ by $C+(3/2)\log_2 R$. Substitution gives the displayed inequality. In particular the edge budget $C\le b$ forces $R\ge 2^{b/3-3\epsilon b}/3$. For a direct match on a half-dimensional table with $b=(n/2)\log_2 q+O(1)$ and $\epsilon=o(1)$, this would require at least $q^{n/6-o(n)}$ summands in that budget.

The restriction to a universal three-table operation matters. A two-table equality tensor on one edge costs just $b$ bits. The reference comparison in [Exact quantum search](ExactQuantum.md) also has no need to distribute the full key to three independently acting tables. The bound gives no lower bound for a general streaming algorithm, for promised inputs only, or for testing whether a sum is nonzero without reproducing its coefficients.
