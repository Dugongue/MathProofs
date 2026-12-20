# An optimum supplied and a discrete space of alternatives

**Theorem.** From a graph $G$ on $m\ge 2$ vertices one can produce in polynomial time a binary three-way tensor symmetric in the last two factors, with a supplied shortest decomposition. Its rank and border rank equal the first flattening rank $r$. Its slice space meets the projective rank-one locus in precisely

$$
r+\#\{\text{labelled proper three-colourings of }G\}
$$

reduced points. Exactly $r$ of these belong to the supplied decomposition. On negative instances even the length-$r$ subscheme of this intersection is unique. On positive instances there is a different shortest decomposition obtained by replacing a single direction in the given matrix basis and adjusting the first factors.

Consequently deciding nonuniqueness is NP-hard even with the optimum supplied. Uniqueness here identifies permutations and rescalings. The construction uses the small and large clique alternatives of David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/pdf/2612.02001v1). The extra ingredient is a known affine basis of the large alternatives with exactly one further point per solution.

## The graph

Make a conflict graph on the $3m$ vertex-colour pairs, joining different colours at one vertex and equal colours at adjacent vertices. Join this entire graph to an independent set $D$ of size $m$, adding all cross edges. Call the result $H$, with $h=4m$ vertices. Independent sets of size $m$ are exactly $D$ and the colourings.

Make a compatibility graph with $k=h+1$ parts, one for each bit $x_i$ of a subset of $H$ and one for a bit $z$. Each part has vertices labelled zero and one. Allow every cross-part pair except two ones corresponding to a conflict in $H$. Write $E$ for the allowed edges. A full clique gives an independent set and a free bit. We want the full cliques satisfying

$$
\sum_i x_i=1+(m-1)z.
$$

For $z=0$ these are the $h$ singletons. For $z=1$ they are $D$ and the colourings. The singletons and $D$ form an affine basis of this hyperplane in the $h+1$ bits. Indeed the singletons span the sum-one plane at $z=0$ and $D$ is outside it.

## Matrix space

Use symmetric matrices with one extra index $*$ and indices $a$ for compatibility vertices. Set

$$
M_{**}=c,\quad M_{*a}=M_{aa}=u_a,\quad M_{ab}=v_{ab}\quad(ab\in E)
$$

and all other off-diagonal entries among compatibility vertices zero. Define $q_a=u_a-\sum_{b:ab\in E}v_{ab}$. Impose the linear equations

* the sum of the two $q$ values in each part is a common $s$,
* $\sum_{i=1}^h q_{i,1}=s+(m-1)q_{z,1}$,
* $2kc-(k+1)\sum_a u_a+2\sum_{ab\in E}v_{ab}=0$.

Call the space $W$. The $v$ coordinates are free, $c$ is determined, and the $q$ coordinates have dimension $h+1$ by the homogenized hyperplane. Thus $r=\dim W=|E|+h+1$.

Every projective rank-one matrix in $W$ is a square. In its square root the star coordinate cannot vanish since then every diagonal entry vanishes. Normalize that coordinate to one. The remaining coordinates satisfy $t_a^2=t_a$ and form the indicator of a clique by the forbidden entries. These Boolean equations also imply reducedness scheme-theoretically. Indeed in the rank-one chart symmetry identifies row and column parameters and the coordinate ring is a quotient of a product of copies of $\mathbb C$. There is no support outside the chart.

For a clique of size $j$ the last equation becomes $(j-2)(j-k)=0$ and $q_a=(2-j)t_a$. Thus every edge works, and the full cliques are exactly the specified alternatives. Edge squares form a basis of the kernel of the $q$ projection, since they give unit vectors in the edge coordinates. The singleton and $D$ full squares project to a basis by the affine calculation. This gives an explicit binary matrix basis of $W$.

## Tensor and amplification

Take these basis matrices as the slices of the tensor. The supplied sum with standard first factors attains the flattening lower bound, which persists in limits. Every shortest decomposition has independent first factors and gives a rank-one basis of $W$. Conversely any such projective basis determines the first factors uniquely after representatives are fixed, by expanding the slices. Every extra point can replace a basis element with nonzero coefficient in its expansion. If there are no extra points the reduced intersection has length $r$ so it contains just one subscheme of that length. This last assertion concerns schemes inside the slice section.

For $b$ independent copies take block direct sums in all three modes. Every rank-one matrix in the resulting slice space is supported on a single block since matrix ranks add. Hence the number of unordered shortest decompositions is exactly the $b$-th power of the original number. There are no infinitesimal cross-block directions either, since with a pivot in one block every entry of the other blocks is forced to zero by a two-row minor. Thus for any polynomially bounded $b$ one gets a gap between one and at least $2^b$ shortest decompositions with known optimum on both sides. This is a gap in the number of optima, distinct from a gap in rank.