# Undirected graphs with fractional Haemers bound three and undecidable attainment

**Theorem.** There is an effective family of finite simple graphs $G$ for which
$$
\alpha(G)=\Theta(G)=\mathcal H_f(G;k)=\xi_f(\overline G)=3
$$
for every field $k$ of characteristic different from two. Here $\mathcal H_f$ is the fractional Haemers bound and $\xi_f$ is complex projective rank. For each graph either all the displayed infima are attained at a common block length or none is attained at any block length. Deciding the alternative is undecidable. The minimum fitting rank at block length $l$ is $3l+O_G(1)$.

Three is the smallest possible **integer** value exhibiting nonattainment. We give a quantitative proof for the lower endpoint two.

The construction changes the four-part encoding of [Undecidable attainment of fractional Haemers bound four](../UndecidableFractionalHaemers/README.md) to a three-color construction. For the use of triangle and prism constraints in encoding synchronous games see Samuel J. Harris, [Universality of graph homomorphism games and the quantum coloring problem](https://arxiv.org/abs/2305.18116). We give the full color reduction, including an explicit rule for reading a third event from two binary events. It works over arbitrary fields with ordinary idempotents. The approximate direction will use only polynomial expressions.

## 1. Input and conventions

A partition instance asks for idempotents in a common matrix algebra, grouped into lists summing to identity, with both products zero for distinct events within each list and for designated conflicting pairs. We use the following input from Sections 1, 3, 4 and 5 of [the preceding proof](../UndecidableFractionalHaemers/README.md).

* There is an effective family of partition instances, with list lengths at most three, for which the existence of a positive-dimensional model is undecidable. Existence holds simultaneously over every field of characteristic different from two, or over none. In the affirmative case there are common-size models, including a real model by orthogonal projections.
* All instances have bounded-rank approximate models in dimensions with bounded gaps over every such field, with real models symmetric modulo bounded rank. That is, each required polynomial equation has residual of bounded rank independent of dimension.

The source combines Slofstra's undecidability theorem with a squaring relation approximated by doubling on an odd cycle and a separate point. For the rank-error arguments one may work in the product of matrix rings modulo the ideal of sequences of bounded rank, with transpose acting on the quotient. We will only need to construct models in the quotient, never to extract an exact finite partition from an approximate one.

A three-color model of a graph $X$ assigns to each vertex a partition into three idempotents indexed by colors. Adjacent vertices have conflicting events for equal colors. We construct $X$ from the input.

## 2. Palette and commutation

In a three-color model, adjacent vertices have mutually commuting partitions. Indeed let $P_i,Q_i$ denote their events. For $i\ne j$,
$$
P_i Q_a P_j=0
$$
for $a=i,j$ by the conflicts and hence for the remaining color by summing. Thus $Q_a$ is block diagonal for the first partition. On a triangle all three partitions therefore commute. Expanding their product of sums, only the six permutations of colors can survive. In particular the three events of any fixed color sum to identity across the triangle.

Use a palette triangle $A,B,C$. To make a binary vertex $x$ allowed the two palette colors $A,B$, give it an edge to $C$. Add two fresh vertices $y,z$ to make a triangle $x,y,z$ with matching edges $xC,yA,zB$. This prism ensures that every event of $x$ commutes with the entire palette.

Here is the verification. For fixed colors $i,j$ write $a,b,c$ for the color-$i$ idempotents on $A,B,C$ and $p,q,r$ for the color-$j$ idempotents on $x,y,z$. These are two partitions. We have $[p,c]=[q,a]=[r,b]=0$ by adjacency. Then
$$
apb=a(I-q-r)b=0
$$
and likewise $bpa=0$. Together with $[p,c]=0$ this gives commutation with $a,b$ as well. The other choices of binary palette work by relabeling.

When the palette is fixed to three distinct scalar colors, every binary choice extends through the prism. For $x$ colored $A$, give $y,z$ colors $B,C$ respectively. For $x$ colored $B$, give them colors $C,A$. Combining the choices on an idempotent and its complement yields polynomial formulas for the extension.

## 3. A three-color encoding of the lists

For every event $P$ introduce binary vertices $P_B,\bar P_B$ allowed $A,B$, and $P_C,\bar P_C$ allowed $A,C$, each with its own prism. Put edges between the two vertices of each binary pair. Add the two cross edges
$$
P_B\bar P_C,\qquad \bar P_B P_C .
$$

To extract a model, restrict to a nonzero palette permutation summand, which exists by the triangle argument. All binary vertices preserve it by the prism calculation. On this summand the palette has definite colors, which we denote by $A,B,C$. In each binary pair the two events of color $A$ are complementary by the triangle with the forbidden palette vertex. The cross edges identify the $A$ events of $P_B$ and $P_C$, since each annihilates the complement of the other. Denote the common idempotent by $P$.

A conflict between $P$ and $Q$ is imposed by the edge $P_B Q_C$ since the palettes share only $A$. A singleton list requires $P=I$ by making $P_B$ adjacent to palette vertex $B$. A binary list requires $P=I-Q$ by identifying the $A$ events of $P_B$ and $\bar Q_C$ with the same two cross-edge rule, using their complements.

For a triple $(P,Q,R)$ make a triangle on $P_B,Q_C$ and a fresh vertex $T$. Also put edges from $T$ to $\bar R_B,\bar R_C$. Each color event of $T$ is identity minus the corresponding two events of the other triangle vertices, so $T$ preserves the palette summand as required. Its three events in order $A,B,C$ are
$$
I-P-Q,\qquad P,\qquad Q.
$$
The last two edges force $(I-P-Q)(I-R)=0$ and $PR=QR=0$, with reversed products zero as well. These equations give $R=I-P-Q$. Thus every list and conflict holds in the extracted model.

Conversely choose a scalar palette and the indicated binary vertices with $A$ events $P,I-P$. Extend through the prisms and assign $T$ the displayed triple. All equations hold, since the original list is a partition. These formulas work also in the bounded-rank quotient and preserve symmetry. The reverse argument used a palette summand only for exact models.


## 4. Balancing and the graph parameters

Let $H$ have vertices $(v,i)$ for vertices $v$ of $X$ and three colors $i$. Join all distinct colors of the same vertex, and join equal colors of adjacent vertices. Take $G=\overline H$. The triangles in $H$ give $\alpha(G)\ge3$.

A fitting matrix on $G$ has identity diagonal blocks and zero blocks on edges of $H$. Its minimum rank at block length $l$ is denoted $h_l$. The bound $\mathcal H_f$ is $\inf_l h_l/l$. The value $h_l=3l$ is equivalent to having idempotents of rank $l$ in dimension $3l$ with both products zero on the edges of $H$. Indeed in a rank factorization take the vertex column block times its corresponding row block. Conversely factor each idempotent through its image. The triangles then sum to identity, giving a three-color model on $X$. If one starts with a projective realization of $H$ in ratio three, meaning subspaces of dimension $l$ in dimension $3l$ orthogonal on edges, their orthogonal projections give the same implication over the complex field.

Conversely, given a three-color model of dimension $d$, at each $(v,i)$ take the direct sum of the three events on $v$ starting with color $i$ and cycling the colors. These are idempotents of rank $d$ in dimension $3d$ with zero products on edges. For a real orthogonal model this gives the corresponding realization of projective rank. Thus the two exact attainment criteria agree on the input family.

For the approximate models this cyclic sum has rank $d+O(1)$ after replacing the individual events by genuine idempotents at bounded rank cost. Indeed the kernel of $P^2-P$ has bounded codimension, is invariant, and one may extend the restriction there by zero on a complement. In the real case symmetrize first and use an orthogonal complement. In each partition the sum of ranks is at least $d-O(1)$ by the sum equation. It is at most $d+O(1)$ since intersecting each image with the kernels of the other events loses only bounded dimension by the product bounds, and the remaining images are independent.

All products on edges of $H$ still have bounded rank. Intersect each image with the kernels of all neighbors and take a subspace of dimension $d-C$, for one fixed constant $C$ and all sufficiently large $d$. Each loss is bounded by the sum of the corresponding product ranks. Project onto the chosen subspace after applying the original idempotent. This gives exact idempotents with zero products on edges. In the orthogonal case the subspaces themselves are orthogonal on edges. The ratios thus approach three, and dimensions with bounded gaps give $h_l\le3l+O_G(1)$ by further restriction. The triangle lower bound applies to both parameters.

Finally, taking tensor powers of a fitting matrix gives fitting matrices for strong graph powers, with ranks and block lengths raised to the corresponding powers. Restriction to an independent set gives an identity matrix. Hence the Shannon capacity is at most $\mathcal H_f=3$ and at least $\alpha(G)\ge3$. The decision claim follows from the input family.

## 5. The integer threshold

If $H=\overline G$ contains a cycle of length $2m+1$, then over **every** field
$$
\mathcal H_f(G;k)\ge 2+\frac1m,\qquad
\xi_f(H)\ge 2+\frac1m .
$$
Indeed in a representation by rank-$l$ idempotents in dimension $2l+e$, let $U_i$ be their images along the cycle. Neighboring images are disjoint. Both $U_{i-1},U_{i+1}$ lie in the kernel of the middle idempotent, of dimension $l+e$, so their intersection has dimension at least $l-e$. Along the path $U_0,U_2,\ldots,U_{2m}$ at most $e$ dimensions are lost per step when intersecting successively, while the endpoints are disjoint. Thus $l\le me$. This also applies to orthogonal projections.

Consequently a nonempty graph with either parameter at most two has bipartite $H$. If $H$ has an edge, two coordinate lines according to the bipartition attain two, and that edge forces two. If it has no edge, a single common line attains one. This proves the integer threshold. $\square$
