# An exact rank defect on a fixed monomial support

Let $F$ be an explicitly listed homogeneous multilinear form of even degree $D>0$ on $n$ variables, with all listed coefficients one. Its order-$j$ derivative matrix $C_j$ has rows indexed by differentiated $j$-subsets and columns by residual $(D-j)$-subsets. Entries are the coefficients of their disjoint unions, and zero if the two subsets overlap. Write $h_j$ for rank and $H=\sum_j h_j$. Compare $h_j$ with two quantities.

* The **generic rank** $g_j$ replaces the coefficient of each listed monomial by its own indeterminate, reusing it at every occurrence in the matrix. Take rank over the resulting rational function field.
* The **term rank** $s_j$ is the maximum matching size in the bipartite graph of nonzero entries. Equivalently one permits a separate indeterminate for every nonzero entry, by the determinant expansion. For the standard matrix convention see [SciPy's structural rank implementation](https://github.com/scipy/scipy/blob/v1.15.1/scipy/sparse/csgraph/_reordering.pyx).

Thus $h_j\le g_j\le s_j$. Use sums over orders for the corresponding total bounds. A common generic coefficient vector realizes the individual generic ranks simultaneously over the algebraic closure, by taking a nonzero maximal minor at each order and multiplying.

**Theorem.** Over any fixed field it is PSPACE-complete to decide whether the given form attains the generic rank, or whether it attains the term rank, for either middle or total dimension. Hardness holds on absolutely irreducible forms with totally unimodular derivative matrices, with $g_j=s_j$ at every order and with just two possibilities for the deficit, zero and two. Only the middle order can have a deficit.

More generally for every polynomial-space computable integer $0\le w(x)<2^q$ with known polynomial bound $q\ge1$, a polynomial-time construction gives a single such form, now allowing variable deficit, with
$$
 s_j=g_j=h_j+2w(x)\mathbf 1_{\{j=D/2\}}.
$$
The same form works in every characteristic. One common parameter $t$ replacing the coefficient of at most $q$ specified monomials attains **all** these upper bounds at every $t\ne0,1$ in any extension field. In particular over the rationals a sign change suffices, and the decision version needs only one sign change. The generic rank over a finite field refers to indeterminates, without requiring an attaining vector in its base field.

## Proof by changing a path coefficient

Use the machine, saturation and two-edge path of [Exact thresholds](../IntegralDerivativeGeometry/Threshold.md), based on [Huang's rule encoding](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) for the question of [García-Marco et al.](https://arxiv.org/abs/1607.05494). In the block for bit $a$ use a decider accepting when $w_a=1$, with **no complement**. Keep the reserve inspection. Change just the path term
$$
 W_A Z_s x_S\quad\text{to}\quad t W_A Z_s x_S .
$$
Here the path joins the start state $s$ through a new intermediate state to the terminal state. All other coefficients stay one. We check term rank as well as ordinary rank, since a rank calculation at one parameter value need not give an upper bound.

In the blocks with both labels on one side, an index on that side specifies at most one entry. Thus all nonzero weights give term rank. Consider the incidence block with the state on the row side and the rule label on the column side. Before the path, the following conclusions follow from the disjoint groups of rows and columns in the exact count proof.

1. Rows for padding, for private saturation fillers, and for pure subsets missing a cell have individual singleton columns. They attain their row bounds. Rows using a private rule helper have at most one entry each and attain the count of supported columns.
2. On pure subsets meeting all cells, the signed incidence columns form a forest. They attain the column bound. This uses the clock on all assignments and deletion of rules at doubled cells.

For each subset of $S$ of the prescribed size the path inserts two columns. A subset using a new helper gives three fresh rows and two independent columns. If a cell is missing without helpers, the two old endpoints already have unit vectors in the column span, so the only gain is the fresh intermediate row. This attains the row bound of the enlarged missing-cell group. All claims hold for $t\ne0$.

The remaining subsets meet every cell. Their old paths are in mutually disjoint components because the entire reserve pattern is invariant and the nonreserve choices are fixed at the endpoints. If the endpoints are disconnected, the insertion joins two trees by a path, attaining the column bound by leaf elimination with nonzero weights. This always happens when a reserve cell is doubled, as the inspection is blocked. Otherwise the two endpoints are connected precisely on acceptance. This can happen only at the middle order and there are then $2^a$ such paths.

In the connected case the tree with one inserted path has equally many rows and columns. After signing the state rows by phase, a left kernel vector is constant on the old tree, with common value $c$. The unchanged second path column forces the intermediate value to be $c$ too. The modified first column now imposes $(t-1)c=0$. Thus the rank is full for $t\ne0,1$ and exactly one less for $t=1$. In particular the term rank is full, even in characteristic two by passing to an extension. Complementary blocks transpose and double the middle loss. Summing disjoint bit blocks with one extra disjoint monomial as in Exact thresholds yields precisely the claimed deficit, as all interior matrices are direct sums and the two endpoint ranks are one. The irreducibility proof there works at every nonzero parameter. Total unimodularity is claimed for the all-one member.

## Upper bounds and consequences

Ordinary rank uses [the implicit rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md). Generic rank also uses polynomial space. A nonzero maximal minor has degree at most $2^n$ in the coefficient parameters. It stays nonzero somewhere on a grid with more than $2^n$ distinct nonzero elements in each coordinate, by successive univariate interpolation. Over characteristic zero enumerate integers $1,\ldots,2^n+1$. The rank algorithm still applies because the entries have polynomial bit length. In the Hadamard estimate the bit bound for minors is $O(N(n+\log N))$ for matrix size at most $N$, so one may take primes through $(N+n+2)^4$ for large instances. In fixed positive characteristic use an extension of the prime field of degree $O(n+1)$ large enough for the grid. Find an irreducible polynomial by enumeration and trial division in polynomial space. The determinant recursion and unique lowest-weight minor argument work over this extension. The number of parameters is at most the sparse input length, so a grid point and the running maximum fit in polynomial space.

Term rank uses [Fenner, Gurjar and Thierauf, §§1–2](https://arxiv.org/abs/1601.06319) on uniform quasi-NC bipartite perfect matching. To test for at least $r$ matched pairs on sides of sizes $u,v$, add $v-r$ new left vertices adjacent to every original right vertex and $u-r$ new right vertices adjacent to every original left vertex. Do not join the new vertices to one another. A perfect matching now exists precisely when the old graph has a matching of size at least $r$. The expanded size is at most exponential and indexed adjacency is accessible in polynomial space, using subset enumeration if necessary. Their uniform circuits have polylogarithmic depth and address length in the expanded size, and local wiring queries use polylogarithmic time. Depth-first evaluation, recomputing gates as needed, therefore uses polynomial space. Loop over $r$ and the orders. All dimensions and sums have polynomial bit length.

This proves membership for arbitrary sparse forms in the stated class. For hardness use a one-bit computation and closure of PSPACE under complement. Exact computation of either deficit is complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions, with postprocessing just division by two on the hard instances.

## Specializing an apolar algebra

Over $\mathbb Q$ it is PSPACE-complete to test whether formation of the apolar algebra commutes with specialization at $t=1$ in a family obtained by replacing **one** unit coefficient by $t$. Even the length of the kernel of the specialization map can be promised to be zero or two.

Indeed work over $R=\mathbb Q[t,t^{-1}]$. The quotient of the polynomial ring in differential operators by the relative annihilator of $F_t$ is the image of the map $P\mapsto P(\partial)F_t$ as an $R$-module. This is finite free since it embeds in a finite free module over a principal ideal domain. Its rank is the sum of the generic derivative ranks **along this family**. Upon specializing, the quotient surjects onto the actual apolar algebra at $1$. Its kernel dimension is the difference between that sum and $H(F_1)$. The same grid argument with one parameter proves membership. The hard family above with $q=1$ gives kernel dimension $2w$. Thus the specialization question remains hard even though the relative quotient itself is flat. With $q$ moving coefficients the entire output is recovered from the kernel dimension.
