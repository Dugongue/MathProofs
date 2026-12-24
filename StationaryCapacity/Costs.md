# Exact graph realization of synchronized entropy and flow constraints

All graphs are finite, simple and nonempty. Write $`\alpha`$ for the independence number, $`\boxtimes`$ for the strong product, and $`G^n`$ for a strong power, with $`G^0`$ a single vertex. A code is any independent set. Concatenation gives

```math
\Theta(G)=\lim_n\alpha(G^n)^{1/n}=\sup_{n\ge1}\alpha(G^n)^{1/n}.
```

Use binary logarithms. For any nonnegative vector $`x`$ define

```math
E(x)=|x|\log |x|-\sum_i x_i\log x_i,\qquad |x|=\sum_i x_i,
```

with $`0\log 0=0`$. In particular $`E(0)=0`$. This is the continuous, concave, homogeneous extension of entropy from the probability simplex.

## A realization theorem

Let $`P`$ be any nonempty bounded rational polytope. For each $`a`$ in a finite list let $`L_a`$ be a rational affine map into a nonnegative orthant on $`P`$, and let $`r_a`$ be a nonnegative rational. Let $`b_1,\ldots,b_m`$ be rational affine functions with $`m\ge1`$. Define

```math
V=\max_{y\in P}\left\{\sum_a r_a E(L_a y)+\min_j b_j(y)\right\}.
\tag{1}
```

Here $`L_a y`$ denotes evaluation, including the constant term. Repeated occurrences of the same variable in different observations are allowed. Grouping a joint law into rows and summing $`E`$ of the rows gives conditional entropy, so the different conditional entropies can involve overlapping observations of one common law.

**Theorem 1.** There are a connected graph $`Z`$ of diameter two, an integer $`R>1`$, and a constant $`C`$ such that

```math
\Theta(Z)=R\,2^V,\qquad
(n+1)^{-C}\Theta(Z)^n\le\alpha(Z^n)\le\Theta(Z)^n
\quad(n\ge1).
\tag{2}
```

All codes in (2) are unrestricted. The graph and scale are fixed before the length is chosen. Furthermore $`2^V`$ is a real algebraic number. We prove a stronger simultaneous assertion in which one tuple of graphs encodes an entire polytope of resource proportions.

### External input

We use [Ganz, Theorem 8.1](https://hexagonmath.org/pdf/2612.03090v1#page=28). For finitely many rational linear forms on a nonnegative orthant with pointwise minimum $`h`$, there are graphs $`X_i`$ of diameter two and a common integer $`S>1`$ such that for every vector $`c`$ of nonnegative integer counts,

```math
\tfrac12 S^{|c|}2^{h(c)}
\le\alpha(X(c))\le\Theta(X(c))=S^{|c|}2^{h(c)},
\qquad X(c)=\boxtimes_i X_i^{c_i}.
\tag{3}
```

Only this lower-envelope theorem of the cited preprint is needed. The argument below adds simultaneous linear constraints and independent conditional entropy terms, including the elimination of all matching requirements on their counts.

## Independent blocks and a common cost

Partition the coordinates $`i`$ into nonempty groups $`I_g`$, and each $`I_g`$ into nonempty blocks $`B`$. Let $`\sigma x`$ be the vector with entries $`\sum_{i\in I_g}x_i`$. Put

```math
J(x)=\sum_B E(x_B),\qquad
V_h(u)=\max_{x\ge0,\ \sigma x=u}\{J(x)+h(x)\}.
```

For the graphs from (3) form

```math
Y_g=\bigvee_{B\subseteq I_g}\left(\bigsqcup_{i\in B}X_i\right),
\qquad Y(u)=\boxtimes_g Y_g^{u_g}
```

for integer $`u\ge0`$. The join puts in every edge between distinct blocks, and the disjoint union puts in none between its different summands. We may add a universal vertex to each $`Y_g`$ to give diameter two. Indeed each $`X_i`$ has a nonedge, and a new universal vertex can be sent to an arbitrary old vertex by a map preserving all distinct nonadjacent pairs. Thus adding these vertices preserves independence numbers of all products.

**Lemma 2.** For all integer $`u\ge0`$,

```math
\Theta(Y(u))=S^{|u|}2^{V_h(u)},\qquad
\alpha(Y(u))\ge (|u|+1)^{-C_0}\Theta(Y(u))
\tag{4}
```

for a constant $`C_0`$ independent of $`u`$.

**Proof.** Fix counts $`c`$ with $`\sigma c=u`$. In each group prescribe the positions assigned to every block, and within each block take all arrangements of its summands. Different arrangements already distinguish. This gives a code of size

```math
s(c)\alpha(X(c)),\qquad
s(c)=\prod_B\binom{\sum_{i\in B}c_i}{(c_i)_{i\in B}}.
```

Conversely let $`A`$ be the size of a code of these counts, with completely arbitrary block choices. Give each block a slot at every position of its group, blank whenever that block is absent. Any two words have a distinction in a slot occupied by both, because different blocks in a join are confusable.

For each block of positive count $`c_B=\sum_{i\in B}c_i`$, pad its slots with blanks to $`d c_B`$, where $`d\ge2`$ is large enough for every block. Ignore the blocks of count zero. Concatenate $`l`$ independent choices from the code. In each block fill its $`(d-1)lc_B`$ blanks in order, using all arrangements with counts $`(d-1)lc_i`$ together with a maximum code in the corresponding product. Different outer choices retain a distinction. For identical outer choices, the blank locations agree, so distinctions inside the filling survive. Thus

```math
A^l\,s((d-1)lc)\alpha(X((d-1)lc))\le s(dlc)\alpha(X(dlc)).
```

The multinomial estimate $`\log s(kc)=kJ(c)+O(\log(k+1))`$ for fixed $`c`$, and (3), give $`A\le 2^{J(c)} S^{|u|}2^{h(c)}`$ by taking $`l`$th roots. Summing over counts costs at most $`(|u|+1)^{\#\{i\}}`$.

For the lower bound round an optimal real vector to integers preserving each group total, at distance at most one per entry. The cost $`h`$ changes by a bounded amount. Each term $`z\log z`$ changes by $`O(\log(|u|+1))`$ for bounded changes of nonnegative arguments when $`|u|\ge1`$, by continuity near zero and the derivative bound elsewhere. The same uniform logarithmic error holds for the multinomial estimate by the factorial bounds. The preceding lower construction and (3) therefore give the proposed lower bound with $`S^{|u|}2^{V_h(u)}`$ in place of capacity. Apply both bounds to multiples of $`u`$, using homogeneity of $`V_h`$, to obtain the capacity identity. At $`u=0`$ both statements are immediate.

## Simultaneous exact penalties

Let $`U`$ be a nonempty rational polytope in the simplex $`|u|=1`$, with nonnegative entries. For each $`u\in U`$ impose a finite system

```math
K_u=\{x\ge0:\sigma x=u,\ Ax\le Bu\}
```

with rational matrices, using two inequalities for an equality. Suppose there is a vector in $`K_u`$ with all coordinates strictly positive at each vertex of $`U`$. This condition is on the jointly allowed counts, with no condition on the maximizing counts. For a single $`u`$ it always holds after discarding coordinates identically zero on the feasible set and empty groups.

**Theorem 3.** For any minimum $`h_0`$ of finitely many rational linear forms there is a single tuple $`Y_g`$ as above and a single integer $`S>1`$ for which, whenever $`u`$ is a nonzero integer vector with $`u/|u|\in U`$,

```math
\log\Theta(Y(u))=|u|\log S+
\max_{x\in K_u}\{J(x)+h_0(x)\}.
\tag{5}
```

Here the same homogeneous inequalities define $`K_u`$ for unnormalized $`u`$. The uniform independence estimate in (4) holds as well. Normalized log capacities therefore determine all values on $`U`$ by continuous homogeneous extension from rational directions.

**Proof.** For normalized pairs $`(x,u)`$ with $`x\ge0`$, $`\sigma x=u\in U`$, set

```math
d(x,u)=\max(0,\max_j(Ax-Bu)_j),\qquad
b(x,u)=\min_{y\in K_u}\|x-y\|_\infty .
```

There is a finite rational constant $`C_1`$ with $`b\le C_1 d`$. To see this, the epigraph of $`b`$ is the projection of the finite rational linear system specifying $`y\in K_u`$ and $`|x_i-y_i|\le z`$ at height $`z`$. Elimination of the coordinates of $`y`$ gives a polyhedron. Hence $`b`$ is piecewise affine on this compact domain, as is $`d`$. On a common finite polyhedral subdivision take the maximum of $`b/d`$ over vertices with $`d>0`$, or zero if none. At all other vertices $`b=0`$ as well. Affinity on each piece gives the bound.

Choose a rational $`\delta>0`$ such that each $`K_u`$ contains a vector $`z`$ with every entry at least $`\delta`$, by convex combinations of strictly positive choices at the finitely many vertices of $`U`$. Take a nearest $`y\in K_u`$ and put

```math
\tau=\frac{b}{b+\delta},\qquad y'=(1-\tau)y+\tau z.
```

Then $`y'\ge(1-\tau)x`$ coordinatewise. Thus if $`\tau>0`$, $`y'=(1-\tau)x+\tau v`$ for some probability vector $`v`$. For the concave function $`L=J+h_0`$, choose a rational bound $`M`$ for its oscillation on the full simplex, using the number of coordinates and the largest absolute coefficient of the forms. We have

```math
L(x)\le L(y')+M\tau
\le\max_{K_u}L+M C_1 d(x,u)/\delta .
```

The same holds at $`\tau=0`$. This step avoids a Lipschitz assumption on entropy at zero. For any rational $`P_0>M C_1/\delta`$ take

```math
h(x)=h_0(x)-P_0d(x,\sigma x).
```

This is again a minimum of finitely many rational linear forms. Now every maximizer for the unrestricted problem on the given fiber is feasible, and the optimal values agree. Homogeneity and Lemma 2 prove (5). Continuity of $`V_h`$ follows by rescaling the coordinates of each group to new totals, distributing an increase from zero arbitrarily, and using uniform continuity on a bounded domain.

## Proof of Theorem 1

Represent $`y\in P`$ by a convex combination of its finitely many rational vertices, with coefficient vector $`\lambda`$. Take a single group of total one. Reserve one singleton block for each coordinate of $`\lambda`$ with mass $`\lambda_i/D`$. For each $`a`$ include a block with coordinate vector $`r_a L_a y/D`$. Take $`D`$ a positive integer so large that all the indicated masses together are strictly less than one for every $`y\in P`$. Give the remaining mass to a singleton block. These prescriptions are rational linear constraints on the new vector $`x`$, after using its total for constants. Indeed $`\lambda`$ is recovered by multiplying the reserved singleton masses by $`D`$, and $`y`$ depends linearly on $`\lambda`$. Delete all coordinates identically zero and any resulting empty blocks. A strictly positive feasible vector exists by averaging witnesses for the remaining coordinates.

On the allowed set $`J(x)=\sum_a r_a E(L_a y)/D`$. Use as $`h_0`$ the minimum of the linear forms representing $`b_j(y)/D`$. Theorem 3 gives a graph $`Y`$ with $`\Theta(Y)=S2^{V/D}`$ and the estimate (4). Take $`Z=Y^D`$ and $`R=S^D`$ in (2). The diameter of a strong product of connected graphs is the maximum of the diameters by padding shorter paths with stays. A fixed change of length preserves the polynomial estimate.

### A finite dual and algebraicity

To justify the last assertion of Theorem 1, let $`h(x)=\min_j a_j\cdot x`$ be the final cost with penalties. For fixed integer totals $`u`$, the minimax theorem for a continuous function concave in the counts and affine in a probability vector $`\lambda`$ gives

```math
2^{V_h(u)}
=\min_{\lambda\in\Delta}
\prod_g
\left(\max_{B\subseteq I_g}\ \sum_{i\in B}
2^{\sum_j\lambda_j a_{ji}}\right)^{u_g}.
\tag{6}
```

Indeed after taking the convex combination of the rows, the maximum of entropy plus a linear reward within one block of unit mass is the logarithm of the displayed sum, by relative entropy against the normalized weights. For an arbitrary block mass this scales linearly. Each group therefore puts all its mass on a best block.

Take a common positive denominator $`d`$ of the $`a_{ji}`$ and let $`z_j=2^{\lambda_j/d}`$. Their domain is exactly $`z_j\ge1`$, $`\prod_j z_j^d=2`$. Each summand in (6) is a Laurent monomial with integral exponents in these variables. The objective and domain are semialgebraic over the rationals and the minimum is attained. Real closed field elimination makes the minimum algebraic, as claimed. Thus these finite rational programs give ordinary capacities with a controlled source of exact algebraic values.

## Application to weighted walks with synchronized tests

Take a finite strongly connected directed multigraph with at least one edge. Use one coordinate per edge, with one block per source vertex. Let $`P`$ consist of nonnegative edge frequencies of total one satisfying conservation of flow and any finite list of rational linear equalities and weak inequalities. Assume $`P`$ contains a flow positive on every edge. Let $`b_j`$ be rational affine functions on $`P`$. For a positive integer $`n`$ define

```math
W_n=\sum_{\pi}2^{n\min_j b_j(p_\pi)},
```

over closed walks of length $`n`$ with a designated starting position and empirical edge frequencies $`p_\pi\in P`$. Parallel edges are distinct. Empty sums have value zero. Then

```math
\limsup_n W_n^{1/n}
=2^{\max_{p\in P}\left(\sum_v E((p_e)_{\mathrm{source}(e)=v})+\min_j b_j(p)\right)}.
\tag{7}
```

Consequently one ordinary finite graph $`Z_0`$ and a positive integer $`R_0`$ have $`\Theta(Z_0)=R_0\limsup_n W_n^{1/n}`$, with the polynomial independence estimate in (2). This is a comparison with all codes in an ordinary graph. There is no walk condition on the graph code.

For (7), with a fixed count vector $`c`$, record the starting vertex and the ordered list of departures at each vertex. They determine the walk, giving the product of the outgoing multinomial counts times at most the number of vertices. There are polynomially many count vectors. This proves the upper bound.

For the reverse take a rational strictly positive $`p\in P`$ and a multiple $`n`$ of its denominator. Fix a root and a directed spanning tree pointing toward it, which exists by strong connectivity. At every nonroot vertex require its last departure in the list to be its tree edge. This loses a factor of at most $`n`$ per vertex by the multinomial formula. Start at the root and take the listed departures in order. Flow conservation forces the first stopping point to be the root. If any unused edge remained, the unused balanced flow would have a nonroot vertex with a remaining departure. Following the last departures toward the root would force a remaining departure at the root as well, a contradiction. Thus all lists yield closed walks and are recovered from them. Taking roots proves the desired lower bound at $`p`$. Strictly positive rational points are dense in $`P`$ by rationality and the positive-flow hypothesis, completing the argument.

For example, when no extra tests or rewards are present this gives the spectral radius of every irreducible nonnegative integral adjacency matrix of positive spectral radius up to an integer factor. Indeed the closed-walk count is the trace of its $`n`$th power. The trace is bounded by the order times the spectral radius to power $`n`$. Conversely the total number of walks has that exponential base by the spectral radius formula, and one can close any fixed pair of endpoints by adding a bounded number of edges. A largest endpoint class along an infinite subsequence gives the matching lower bound. Formula (7) also permits simultaneous edge-frequency tests across different vertices and a reward determined by the least favorable one of several linear scores.

The finite penalty argument explains the scope. A fixed number of linear costs can enforce the stated constraints without changing the asymptotic answer, even at entropy boundaries. This construction alone does not yield an ordinary capacity of halting degree.
