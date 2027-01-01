# Equal capacities, independent ranks

Fix any positive rational $\varepsilon$. Take any finite list of computably enumerable Turing degrees, with arbitrary repetitions. There are graphs $G$ of the same order, one for each entry of the list, with the following properties for common integers $k,L$.

$$
\begin{aligned}
\omega(G)=\alpha(\overline G)=\Theta(\overline G)
  =\vartheta(\overline G)&=k,\\
\chi_f(G)=\chi(G)&=L,\\
k<\xi_f(G)&<k+\varepsilon.
\end{aligned}
$$

Here $\Theta$ is Shannon capacity and $\vartheta$ is the Lovász number. The projective ranks are algebraically independent Liouville numbers of the specified degrees. They remain exactly the same with any of the three basis or alphabet restrictions in [The exact degree spectrum](Degrees.md), denoted by D. Meanwhile rational real vectors of support at most three give exactly $L$ on every graph.

There is a uniform version with an infinite sequence of graphs and computable $k_i,L_i$ allowed to grow. One can prescribe any computable sequence of positive rational gap bounds tending effectively to zero. Computability of the rank remains $\Sigma^0_3$-hard even when the common integer values in the first two lines for each individual graph are supplied and all the projective ranks are algebraically independent.

## 1. Graph operations

Ordinary projective rank adds on a join, which puts all edges between the summands. Their total spans must be orthogonal, and conversely take direct sums after common amplification to equalize column counts. On a disjoint union take the maximum by embedding both representations in the larger ambient space after equalizing counts. Whenever the values agree with the restricted ones in D, both constructions preserve agreement. In the block case spare coordinates can be filled by unselected basis blocks after amplification by four. An ordinary coloring also gives all the restricted upper bounds at its number of colors, by using separate four-axis spaces with the indicated full bases. For the Gaussian pattern use the row and column phases of [the block construction, §7](../AllOrders/Ranks.md), and for the flat real pattern use a Hadamard basis.

For the Lovász number of the complement use its handle characterization, minimizing a bound $b$ for which unit vectors orthogonal across edges have squared overlaps at least $1/b$ with one unit vector. A rank-$r$ representation in dimension $D'$ gives $b=D'/r$ using normalized projections and normalized identity in the trace inner product. Bounds add on joins by taking orthogonal spaces with handle components of lengths $\sqrt{b_j/\sum b_j}$. On disjoint unions use the maximum by aligning handles. We will only need these upper bounds. For completeness they bound the capacity of the complement since on the $a$th strong power an independent set yields orthogonal tensor vectors with squared overlaps at least $b^{-a}$ against the tensor handle.

For the odd cycle $C_{2p+1}$, $p\ge2$, all four projective ranks are $2+1/p$. Indeed successive rank-$r$ spaces are orthogonal. Spaces two steps apart have intersection of dimension at least $3r-D'$ since both lie in the middle orthogonal complement. Along $p$ two-step moves one reaches a neighbor of the start, so $p(D'-2r)\ge r$ by subadditivity of the codimension of intersection. For equality use the $2p+1$ cyclic translates of a maximum independent set, assigning a coordinate to each translate and selecting the $p$ containing a given vertex. Amplify each coordinate to four and use the full bases above. For the pentagon we have the better handle bound $\sqrt5$. Use a common axial component of squared length $1/\sqrt5$ and planar components at successive angles $4\pi/5$. The adjacent inner products vanish.

## 2. Put the rank in a short interval

Use D for infinite sets of the desired degrees, adjoining a computable infinite part as in its final paragraph. Write the resulting ranks as $N_i-\lambda_i$ with $0<\lambda_i<1$. For a desired positive tolerance choose $p\ge2$ with $1/p$ below it. Arrange $\lambda_i<1/p$ by postponing rewards. For a finite list a sufficiently long common initial delay suffices. For a computable sequence $p_i$, in group $m$ insert at least $p_{i_m}$ additional idle steps before the reward, counting these steps in the ordinary budget of D, §2. This depends on the group alone, never on the input counter. All positions for index $i$ then exceed $p_i$, so the geometric tail gives $\lambda_i<1/p_i$. The proof of D, including the ratio of successive reward times, is unchanged.

Join the resulting graph to four pentagons and one cycle $C_{2p_i+1}$, taking $p_i=p$ for the finite list. The rank becomes

$$
k_i^0+1/p_i-\lambda_i,\qquad k_i^0=N_i+12 .
$$

The complementary Lovász bound is at most $N_i+4\sqrt5+2+1/p_i<k_i^0$. For any integer $k\ge k_i^0$, join also a clique of order $k-k_i^0$, omitting an empty summand. Take the disjoint union with a clique of order $k$. The bound is now exactly $k$ by that clique, as are the clique number and complementary capacity. The projective rank is $k+1/p_i-\lambda_i$ in every model. The chromatic number is at most $k+C_i$ for an explicit integer $C_i$ independent of $k$, for example the order of the graph before the two clique operations.

## 3. Fix both coloring numbers too

We need one finite graph $B$ with $\chi_f(B)=\chi(B)=b$ and all four projective ranks at most $b-1$. Take any graph $A$ in D with the characteristic-two gap at least one above its integer $N$. Then $\chi_f(A)\ge N+1$ since a fractional coloring gives coordinate idempotents. Let $a$ clear denominators of an optimal rational fractional coloring, which exists by finite linear programming. Replace each vertex by an $a$-clique and each edge by a complete join of the two cliques. This is $B$. The cleared coloring assigns at least $a$ available colors at each old vertex from a palette of $b=a\chi_f(A)$ colors, enough for a proper coloring. Conversely any fractional coloring of $B$ projects onto independent sets of $A$ with coverage at least $a$, since each set meets each clique at most once. Thus both numbers equal $b$. Splitting a representation at each vertex into $a$ equal groups after amplification gives all the projective bounds at most $aN\le b-1$.

Choose $r$ so large that $r\ge C_i$ and $k=r(b-1)\ge k_i^0$ for every graph in the finite list. Carry out §2 with this $k$. Adjoin as a disjoint component the join of $r$ copies of $B$. Its rank in each model is at most $k$, so the first line and the projective ranks are unchanged. Its two coloring numbers are $L=rb$ since an independent set in a join belongs to one summand. The old graph is colorable with $k+C_i\le L$ colors, proving the second line. Add isolated vertices to equalize orders. D gives the rational three-coordinate assertion. The rank changes were rational translations, preserving degree, the Liouville property and joint algebraic independence.

For the sequence choose $r$ separately by the same inequalities. The auxiliary graph and coloring data are fixed finite constants. The last reduction of D now supplies the hardness statement.

## 4. How much dimension is needed

There is another interpretation of each prescribed degree. In any of the four models let $M(j)$ be the least ambient dimension in which the ratio is below $\xi_f(G)+2^{-j}$. The function $M$ has precisely the prescribed degree. Moreover **every eventual upper bound** on $M$ computes that degree.

Indeed the rank determines $M$ by testing finite dimensions successively, since all candidate ratios are rational and the infimum is irrational. At fixed dimensions the questions are decidable by real closed fields or finite enumeration, as in D. Conversely the minimum ratio through a dimension bound for $M(j)$ approximates the rank within $2^{-j}$. An eventual bound works after hardwiring a finite initial exception threshold. In particular a single finite graph here can force every computable dimension budget to fail at infinitely many precisions, even for unrestricted complex vectors and with exact complementary capacity supplied.
