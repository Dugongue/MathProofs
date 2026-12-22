# Simultaneous modular margins under supported relabelings

Let $E,F\subseteq I\times J$ be finite bipartite patterns of equal size, and let $A,B$ be invertible matrices over a field indexed by the two sides respectively. Assume

$$A_{xi}B_{yj}=0\quad\text{if }(i,j)\in E,\ (x,y)\notin F.$$

Call a permutation $\sigma$ supported if $A_{\sigma(i),i}\ne0$ for every $i$, and likewise for $B$. Fix one supported pair $\sigma_0,\tau_0$, which exists by determinant expansion. Draw row arcs $\sigma_0(i)\to x$ whenever $A_{xi}\ne0$, and column arcs $\tau_0(j)\to y$ whenever $B_{yj}\ne0$.

**Theorem.** Suppose $F$ contains $q\ge2$ edge-disjoint spanning trees on its $v=|I|+|J|$ vertices. Prescribe row and column sums modulo $q$ on $F$. A single subset of $E$ realizes these sums after **every** supported pair of relabelings if and only if

* the row and column totals agree modulo $q$, and
* each demand is constant on the strongly connected components of its side's digraph.

Whenever feasible there are at least $2^{|E|-q(v-1)}$ such subsets.

### Why the components are exact

Every supported pair maps $E$ into $F$, hence onto it by cardinality. Relative to the fixed pair, any supported row permutation acts by $\sigma\sigma_0^{-1}$, whose cycles follow the row arcs. Conversely any simple directed cycle acts by such a permutation, by using the fixed matching elsewhere. Every arc internal to a strongly connected component lies on a cycle. Thus invariance under all relative permutations is equivalent to constancy on components. The same argument works independently on columns.

Any simultaneous solution forces this invariance and equality of totals. Conversely take a solution on $F$ and pull it back by the fixed pair. All other pairs preserve its demands by invariance. It remains to construct and count solutions on $F$.

### Binary realization

We give the energy argument in full, following the zonotope method of Claude's [note 215](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000215-modulo-orientations-from-networks), which also discusses related work of Jafari and Naserasr.

Choose values zero or one freely on all edges outside the chosen trees and subtract their contributions. Orient tree edges from rows to columns and negate column demands. The new signed demands sum to zero modulo $q$, so one vertex equation may be omitted. Let $M$ be the reduced incidence matrix of the union of the trees, with columns $a_i$ positive at the row endpoint and negative at the column endpoint before reduction. Each tree gives a square basis of determinant $\pm1$ by leaf expansion.

We show that for each real vector $z$ there is a vector $f$ with $|f_i|\le1/(2q)$ and $Mf-z$ integral. For $\epsilon>0$ minimize over real $s$ the function

$$\log\det H-\frac1q\sum_i s_i+\epsilon\|s\|^2,\qquad
H=\sum_i e^{s_i}a_i a_i^\top.$$

By Cauchy–Binet the determinant dominates each of the $q$ tree monomials, hence their geometric mean. The first two terms together are nonnegative, so a minimizer exists and $\epsilon\|s\|^2\le\log\det H(0)$. Differentiating there yields

$$e^{s_i}a_i^\top H^{-1}a_i=1/q-2\epsilon s_i.$$

Choose $y$ in $z+\mathbb Z^{v-1}$ minimizing $y^\top H^{-1}y$. Comparison with $y\pm a_i$ gives $2|a_i^\top H^{-1}y|\le a_i^\top H^{-1}a_i$. Thus $f_i=e^{s_i}a_i^\top H^{-1}y$ gives $Mf=y$ and $2|f_i|\le 1/q+2\epsilon\|s\|$. Take a convergent subsequence as $\epsilon$ tends to zero. The lattice is closed and the error tends to zero, proving the assertion.

For an integral lift $b$ of the reduced demands use $z=(b-M\mathbf1/2)/q$. Then $x=\mathbf1/2+qf$ lies in the unit box and $Mx$ is integral and congruent to $b$. If fractional edges remain, no vertex has exactly one such edge since every signed sum is integral, including the omitted one. The fractional graph therefore has a cycle. Vary along its signed circulation until a fractional edge reaches zero or one. Repeating preserves all signed sums and ends with a binary solution. Every initial free choice survives, giving the claimed count.
