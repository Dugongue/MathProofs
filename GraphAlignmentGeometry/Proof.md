# The geometry of simultaneous graph alignment

For $m$ simple graphs of the same order, give each graph a bijection from a common set of labels. On each pair take the number of unordered pairs of labels where adjacency differs, divided by the square of the order. A labeling thus has a **cost vector** indexed by the $\binom m2$ pairs of graphs. The **budget region** consists of all vectors that dominate some cost vector coordinatewise. Its minimal elements form the Pareto frontier. Projecting the region to any subset of coordinates gives precisely the region for those comparisons, since unused labelings may be chosen arbitrarily.

We identify regions up to a common positive scale. Write $I$ for the index set, $m=|I|\ge2$. All the graph realizations below can use connected strongly regular Cayley graphs on one elementary abelian two-group, with identical parameters. We prove the following results.

* For any finite rational metric of pairwise minimum costs, there is a **smallest** budget region among all realizations. It consists exactly of the budgets permitted by trees with edge lengths charged at the given metric. A single family of graphs attains this extremum for all objectives and subfamilies.
* For $m$ pairwise nonisomorphic graphs, the sharp worst-case factor for simultaneously attaining all pair minima is $m-1$. If the bounds are required in expectation under a single random labeling, the worst factor has order $\log m$.
* More generally a finite gluing condition and membership in the cut cone characterize rational Pareto frontiers after an arbitrarily small common additive offset. With positive singleton cuts the characterization is exact without any offset.
* Every budget region of arbitrary simple graphs is realized exactly, up to scale, by strongly regular Cayley graphs. This last transfer requires no condition on cuts.

The analysis combines parity covers, local cut representations, and a realization of arbitrary finite Hamming group actions inside the edit geometry of strongly regular graphs. For background on consistency in graph matching see [Yan and coauthors](https://research.ibm.com/publications/consistency-driven-alternating-optimization-for-multigraph-matching-a-unified-approach). A related simultaneous approximation question in a different setting concerns couplings with small expected transportation costs on every pair, as in [Li and Anantharam](https://arxiv.org/abs/1908.01388).

## 1. Gluing local costs

A cut on a set $J$ is the vector with entry 1 on each pair separated by a given subset and 0 elsewhere. A rational cut representation is a nonnegative rational combination of cuts. Equivalently it is Hamming distance on binary words after multiplying by a positive integer, since each bit gives a cut. We say a representation has **positive singleton cuts** if it includes a positive contribution for every one-point subset. On two points we allow the same cut to be split into two contributions.

Specify finitely many blocks $b$, each carrying a vector $d_b$ on the pairs of a subset $J_b\subseteq I$ of size at least two. Every pair must occur in some block. Define a tree as follows.

* The vertices alternate between point vertices labeled in $I$ and block vertices labeled by blocks. Repetitions are allowed. Each point adjacent to a copy of $b$ must have label in $J_b$.
* Choose one terminal point of each label. Other occurrences of the same label are auxiliary.
* For each pair of terminals charge the path between them. A passage through a block $b$ between point labels $i,j$ costs $d_b(i,j)$, with zero for equal labels. Add all the charges along the path.

Use finite trees throughout. Write $\mathcal T$ for the upward closure of the resulting vectors. This definition uses only the prescribed blocks.

**Gluing observation.** Suppose that each block can be attained or improved by some simultaneous labeling of its subfamily in a fixed family of graphs. Then $\mathcal T$ lies in the budget region.

Indeed root the tree at a point and label its graph arbitrarily. At each successive block, rename the labels of a witnessing labeling so the incoming point has its already chosen labeling. Use these labelings for all outgoing points, including repeated labels. Auxiliary copies need not agree elsewhere. The triangle inequality for disagreements along each path gives the assertion for the terminal labelings.

**Theorem 1.** If every block has a rational cut representation with positive singleton cuts, then $\mathcal T$ is the budget region of a family of strongly regular Cayley graphs up to one scale. Their automorphism groups on the common vertex set can also be taken identical.

We prove this in Sections 2 and 3. First we spell out its consequences.

### The extremal region for a fixed metric

**Theorem 2.** Let $d$ be any rational metric on $I$. Consider all families of simple graphs with pairwise minimum costs proportional to $d$, rescaling costs to make the minima equal to $d$. Among these families there is a smallest budget region under inclusion. It is $\mathcal T$ for the blocks consisting of individual pairs with charges $d(i,j)$.

Indeed the gluing observation applies to all realizations. Theorem 1 applies to these blocks. Any path costs at least the distance of its endpoints, and for any pair there is a tree charging its distance exactly. Thus the constructed family has the required pair minima. Equivalently one may use ordinary trees with vertices labeled in $I$ and edge lengths $d$ between their labels. Insert a block into each edge to pass to the earlier definition. Conversely at a block on two labels identify its incident points of a common label locally and join the two resulting sides by one edge when both occur. This keeps the path charges unchanged and preserves the tree property.

For random labelings the region of budgets on **expected** costs is the convex hull of the original region, by taking mixtures. The same family is therefore extremal for random labelings as well.

### Which subfamilies can attain their pair minima together?

Suppose $d$ is a rational metric and $K$ is a simplicial complex on $I$ containing every pair. There are realizations of $d+\epsilon\mathbf 1$ up to scale, for every positive rational $\epsilon$, in which the subfamilies admitting simultaneous pairwise optima are **exactly** the faces of $K$, if and only if $d$ restricted to every face has a rational cut representation. If $d$ has strict triangle inequalities on distinct points and every such restriction on at least two points has positive singleton cuts, the same construction works with no offset.

Indeed necessity follows by taking limits of the labeled costs on each face, using closedness of the cut cone as justified below. For sufficiency use the maximal faces as blocks with the shifted distances on them. The added singleton cuts have coefficient $\epsilon/2$ each. At zero offset use the representations assumed in that case. Every block is simultaneously attainable at pair minima by Theorem 1, since paths cannot beat the metric and each block extends to a tree by attaching missing labels via pair comparisons.

In either construction all triangles on distinct labels are strict. For positive offset each two-step route gains twice the amount added to the direct distance. A path attaining the distance between distinct terminals must then have exactly one change of label. Within a tree of charges, contract locally the zero passages through each block between point vertices of equal label, keeping a single incident edge to that block from the merged point. This simply folds equal-label neighbors of a block together, preserves the tree property, and leaves charges unchanged. Repeat until no such neighbors remain. Now every optimal terminal pair has a common block neighbor. For three or more terminals this neighbor must be the same throughout, since a tree has unique paths. Consequently any simultaneously optimal subfamily lies in a single block.

### A finite test for frontiers

Take a nonempty finite antichain $P$ of nonnegative rational vectors on the pairs of $I$, ordered coordinatewise. Use all its members as full blocks on $I$. Write $\mathbf 1$ for the all-ones vector. Consider two conditions.

1. Every member has a rational cut representation.
2. Every tree charge vector dominates some member of $P$.

The second condition is finite to test. Prune nonterminal leaves. Mark terminals and vertices of degree at least three. There are at most $2m-2$ marks, including at most $m-2$ marked blocks, since leaves are terminals. Between consecutive marks keep the first and last point labels fixed and erase loops from the sequence of point labels, merging repeated endpoints of a loop. The remaining passages use their original intervening blocks. This can only reduce path charges, because the suppressed parts contain no terminal or branch in their interiors. The end marks are retained, with a point mark used as the merged point when needed. Two distinct point marks of equal label could instead be kept with a single intervening full block of charge zero. Each chain now contains at most $m-1$ internal blocks. Thus it suffices to test trees with at most
$$
m-2+(2m-3)(m-1)
$$
blocks, and one may again prune any unneeded leaves. With point leaves among $m$ terminals and all nonterminal points of degree at least two, the number of points is also bounded in terms of the number of blocks and $m$.

**Theorem 3.** Conditions 1 and 2 are equivalent to realizability of $P+\epsilon\mathbf 1$ as the Pareto frontier up to scale for every positive rational $\epsilon$. It suffices to have realizability along a sequence of positive rational $\epsilon$ tending to zero. If condition 1 holds with positive singleton cuts, condition 2 alone is necessary and sufficient for exact realization of $P$.

For necessity, each attained cost vector is a sum of cuts up to scale, one per pair of vertex labels. The cut cone is closed and a rational vector in it has a rational representation. To see both assertions, reduce any conical combination to linearly independent nonzero generators by subtracting multiples of linear dependencies until some coefficient vanishes at each step. There are finitely many such independent sets. On the span of each the coefficients are continuous linear functions, rational on rational inputs. For condition 2 apply the gluing observation to each fixed tree and let the offsets tend to zero, using finiteness of $P$.

For sufficiency, adding $\epsilon/2$ on every singleton cut gives the required offset. Every terminal path between different labels pays it at least once. Thus condition 2 persists for the shifted family. A single block realizes each member of the shifted family as a tree charge vector. Now apply Theorem 1. The same argument applies at zero offset if the required singleton cuts are already available. This proves the claim. No characterization at zero offset for arbitrary boundary points of the cut cone is asserted.

## 2. From trees to finite Hamming orbits

We use a parity cover construction related to the wall metrics in [Arzhantseva, Guentner and Špakula](https://arxiv.org/abs/1101.1993). Here a block may carry many cuts simultaneously, and we need control of every coordinate in a joint comparison.

Multiply the block vectors by a common integer so they are represented by words $z_{b,i}$ of length $k_b$ with a separate singleton bit for each $i\in J_b$. Construct the bipartite incidence graph $B$ on points and blocks, joining $i$ to $b$ exactly for $i\in J_b$. It is connected since every pair occurs.

### Parity covers

For a finite connected simple graph $H$ with root $o$, let its cover have vertices $(v,A)$, where $A$ is a subset of edges of $H$ whose odd-degree vertices are $o,v$ (none if $o=v$). Crossing an edge toggles that edge in $A$ and moves $v$ to the other end. This gives the local bijection of incident edges required of a cover. It is connected. A path from $o$ to $v$ leaves an even edge set to be toggled, and every even set is a union of edge-disjoint cycles by successive cycle removal. Excursions to these cycles and back along the same routes achieve the desired toggles.

Adding any fixed even edge set by symmetric difference acts transitively on a fibre as the set varies. Every automorphism $g$ of $H$ lifts by
$$
(v,A)\longmapsto (gv,gA\mathbin\triangle E)
$$
where $E$ is the edge set of a path from $o$ to $go$. Thus if a group of automorphisms is transitive above each vertex of a base graph, its lifts and the even toggles remain transitive there. Moreover girth at least doubles in this cover. A simple cycle upstairs projects to a closed walk without immediate backtracking, containing a cycle, and every edge used is used at least twice by parity. Forests have infinite girth.

Put $M=\max_{b,i,j}d_b(i,j)$ in the integral scale, $a=\binom m2$, and $T_j=5^j M$. By iteration obtain a finite connected cover $H$ of $B$ of girth greater than $aT_a$, whose automorphisms over $B$ act transitively on each fibre. Take **one further parity cover** of $H$, rooted at a point vertex. For a point vertex $(v,A)$ there, form a binary word $Z(A)$ as follows. For each block vertex $u$ of $H$ over $b$, take one separate group of $k_b$ coordinates. On it put the binary sum of $z_{b,i}$ over edges of $A$ incident to $u$, using the point label $i$ of the other endpoint.

The word map preserves binary sums of edge sets. Each edge of $H$ has its own singleton coordinate in this map, so
$$
|A\mathbin\triangle A'|\ \le\ \operatorname{Ham}(Z(A),Z(A')).
\tag{1}
$$
The word determines $A$ and hence $v$ by its boundary. Lifts of automorphisms of $H$ over $B$ and even toggles act on the words by permuting the block coordinate groups and adding fixed binary vectors. They thus induce a finite group of Hamming isometries. The words over each label $i$ form a single orbit, by the transitivity just proved. Their stabilizers in this group are trivial. Indeed an automorphism of the connected final cover over $B$ fixing a vertex fixes every neighbor by the local bijection and then every vertex by connectivity. For the induced word action, a word fixed at a point implies the corresponding vertex fixed by injectivity. A lift acting identically on the cover has trivial block permutation and zero toggle.

Every block can be attained by representatives of the orbits of its labels. Take a lift of that block in the final cover and use its point neighbors. The two incident edges for any pair give precisely the desired bit difference, living in a single coordinate group. The gluing observation also holds for orbit representatives, since isometries move the incoming representative to any prescribed member of its orbit.

### Recovering trees from arbitrary representatives

Choose one word over each point label. Among the $a+1$ disjoint intervals $(T_j,5T_j]$ for $0\le j\le a$, one contains no pair distance. Write $T=T_j$ for this choice. Being at distance at most $T$ is an equivalence relation on these representatives. Two successive such steps have total length at most $2T$, and the gap forces distance at most $T$.

Within each class, take the union in $H$ of all symmetric differences of the chosen edge sets for pairs of members. By (1) it has at most $aT$ edges and is a forest. Each individual difference has odd boundary exactly its two point endpoints. In a forest it must be the unique path between them, because the difference with such a path would be an even forest. Thus the union for a nonsingleton class is a tree, and each path's Hamming cost equals its block charge. Indeed each block vertex on a simple path occurs only once. For a singleton use its point alone.

Take disjoint copies of these trees and in each choose one terminal as a center. Join the centers in a star, inserting a single block containing each required pair of labels. Within classes nothing changes. Across classes the new path costs at most $2T+2M<5T$, strictly below the old distance. Thus each choice of representatives has a cost vector at least that of some tree. Together with gluing this proves equality of the orbit budget region and $\mathcal T$ in the chosen scale.

## 3. From finite group actions to strongly regular graphs

**Theorem 4.** Let a finite group $G$ act by isometries on a binary Hamming cube of length $k\ge1$. Fix words $z_1,\ldots,z_m$. The budget region for choosing one representative of each orbit, measured by Hamming distance, is realized up to scale by strongly regular Cayley graphs. If all the word stabilizers are trivial the graphs have identical automorphism groups on their common vertices.

This proves Theorem 1 in view of Section 2. It also transfers the budget region of **any** family of simple graphs of common order at least two. Take adjacency words on unordered pairs and the permutation group of their underlying vertices. Graphs of order one have only zero costs, obtained by repeating any single graph.

### Restricting linear maps to the prescribed action

Take a binary vector space $R$ consisting of sufficiently many copies of the regular permutation representation of $G$. Distinct elements $g,h$ have $\operatorname{rank}(g-h)\ge 2l$, where $l$ is chosen with $|G|2^{-l}<1/4$. This holds with $2l$ copies since distinct elements differ on a basis vector in each copy. There is a free orbit $\{ge:g\in G\}$ in $R$ using one such basis vector $e$.

Put $V=\mathbb F_2^r\oplus R$, $W=V^*\oplus V$, $D=\dim V$, $N=4^D$. Write $x=(u,v)$ and $v=(s,c)$. Give $x$ the label $(s,Gc)$. An invertible linear map $T$ of $W$ either has the form
$$
v(Tx)=(s,hc)\qquad\text{for one fixed }h\in G
\tag{2}
$$
or changes labels on at least a quarter of $W$. Indeed a change of the linear $s$ component affects at least half the inputs. For the $c$ component the maps $x\mapsto c(Tx)-hc$ have rank at least $l$ with at most one exception, by the rank bound on differences. Unless one map vanishes identically, their kernels cover at most $1/2+|G|2^{-l}<3/4$ of $W$.

For all sufficiently large $r$ there is a binary mask $K(v)$ constant on labels, zero at zero, of density at most $2p$ for $p=2^{-20}$, such that every invertible linear $T$ violating (2) has
$$
\Pr_x[K(v(x))\ne K(v(Tx))]\ge p/8.
\tag{3}
$$
Assign independent Bernoulli bits of mean $p$ to labels other than the label of zero. Expected disagreement is at least $p/4$, since unequal labels disagree with probability at least $p$. Changing one label of input mass $\mu$ affects either density or disagreement by at most $2\mu$. Reveal bits successively. The conditional expectation increments have mean zero given the past and absolute value at most $2\mu$. By convexity their conditional exponential moments at $t$ are bounded by $\cosh(2t\mu)\le \exp(2t^2\mu^2)$. Since $\sum\mu^2\le 2^{-r}$, multiplying these bounds conditionally and optimizing the exponential Markov inequality gives one-sided tail at deviation $p/8$ at most $\exp(-p^2 2^r/512)$. There are at most $2^{4D^2}$ linear maps to test, so the union bound suffices.

### Graphs and exact costs for the prescribed maps

Write $Q(u,v)=u(v)$. Reserve $k$ distinct nonzero values $s_1,\ldots,s_k$ of $s$. Let
$$
D_i(s_t,ge)=(g^{-1}z_i)_t
$$
and use zero elsewhere for $D_i$. Put $M_i=K+D_i$ over the binary field. Join $x,y$ in graph $i$ when
$$
Q(x+y)+M_i(v(x+y))=1.
$$
Write $\eta=10^{-5}$, $\tau=p/32$ and $\sigma=k2^{-r}$. Increase $r$ so that $\sigma<\tau/(10m)$, hence $M_i$ has density at most $2p+\sigma<\eta$.

These are simple Cayley graphs. Summing signs over $u$ first gives degree $(N-2^D)/2$ because $M_i(0)=0$. The difference of the defining bit under a nonzero shift $(u_0,v_0)$ is balanced. When $v_0\ne0$ there is a nonzero linear term in $u$, and otherwise the difference is $u_0(v)$. Thus distinct rows differ on $N/2$ entries, so every pair of distinct vertices has $N/4-2^{D-1}$ common neighbors, positive for $D\ge2$. For the classical binary Cayley graph background see [Bernasconi and Codenotti](https://doi.org/10.1109/12.755000).

Let $\mathcal A$ consist of affine permutations with linear part preserving $Q$ and satisfying (2). The map $\psi\colon\mathcal A\to G$ taking the element $h$ of (2) is a surjective homomorphism. The linear action $P(s,c)=(s,hc)$ lifts to $(u,v)\mapsto(u\circ P^{-1},Pv)$. For an alignment in $\mathcal A$ from graph $i$ to graph $j$ with image $h$, translations disappear on differences and the masks cancel. On the slots over $ge$ one compares $g^{-1}z_i$ with $g^{-1}h^{-1}z_j$. Since $x+y$ is uniform for independent uniform $x,y$, the normalized unordered cost is
$$
\frac{|G|}{2\cdot 2^r |R|}\operatorname{Ham}(z_i,h^{-1}z_j).
\tag{4}
$$
For labelings $a_i\in\mathcal A$ from common labels to graph vertices the relative alignment is $a_j a_i^{-1}$. Thus (4) gives exactly the scaled costs for representatives $\psi(a_i)^{-1}z_i$. All these costs are at most $\sigma/2$. In contrast, an affine map preserving $Q$ in its linear part but violating (2) has cost at least $(p/8-2\sigma)/2>\tau$ by (3).

### Correction of unrestricted permutations

We give the argument because a comparison against the prescribed group alone would not imply the result. Suppose a bijection $\pi$ comparing graphs $i,j$ has cost at most $\tau$. Then
$$
Q(x+y)=Q(\pi x+\pi y)
$$
fails on at most $4\eta N^2$ ordered pairs, counting the two perturbations. Call rows with at most $N/100$ failures good. At most $0.004N$ rows are bad. For each $z$ choose $x,x+z$ good and put $Tz=\pi x+\pi(x+z)$. Adding the two equations gives
$$
B(z,y)=B(Tz,\pi y)+b
$$
for at least $0.98N$ choices of $y$, with $b$ constant and $B$ the nondegenerate bilinear polarization of $Q$. This determines $Tz$ independently of the choice, because a nonzero linear form cannot be constant on more than half the space. Choosing $x,x+z,x+z+w$ good proves additivity, and $T$ is injective by bijectivity of $\pi$. Consequently $\pi$ agrees with a fixed affine map $a(x)=Tx+t$ on good rows.

The function $Q(Tz)+Q(z)$ has density at most $4\eta+0.008$ by taking $z=x+y$ in the original test on uniform pairs. A nonzero binary quadratic has density at least $1/4$. After multilinear reduction, fix all variables outside a monomial of highest degree. Its coefficient stays nonzero and at least one assignment to the remaining at most two variables succeeds. Thus $T$ preserves $Q$.

Whenever an alignment differs from such an affine map on a set $E$ of at most $0.01N$ vertices, replacing it by the affine map strictly improves cost if $E$ is nonempty. Indeed for each vertex in $E$ the two images have unperturbed neighborhoods differing on $N/2$ vertices. Out to the complement of $E$ the old alignment has at least $N/2-|E|-2\eta N$ errors there and the new one at most $2\eta N$. The savings exceed the possible loss of $\binom{|E|}2$ internal edges. In particular the affine map obtained above still costs at most $\tau$ and hence lies in $\mathcal A$. Applied to self-comparisons of zero cost, this argument and (4) give the automorphism group $\psi^{-1}(\operatorname{Stab}_G(z_i))$.

For arbitrary simultaneous labelings $\pi_i$, connect indices temporarily if the current cost on their pair is at most $\tau/m$. In each component choose $o$ and correct $\pi_i\pi_o^{-1}$ to $a_i\in\mathcal A$, using $a_o=\mathrm{id}$. These comparisons cost at most $\tau$ by the triangle inequality along component paths. Use $a_i$ as the new labelings. Within a component $a_j a_i^{-1}$ differs from the previous relative map on at most $0.008N$ vertices by the two individual bounds, so cost never increases. Across components all new costs are at most $\sigma/2<\tau/m$, strictly better. This proves Theorem 4. $\square$

## 4. Sharp worst-case simultaneous distortion

For pair minima $d(i,j)>0$ define the deterministic factor as the smallest $C$ for which one labeling has every pair cost at most $C d(i,j)$. Define the random factor by requiring the same bounds on **expected** costs under a single distribution on labelings.

**Theorem 5.** Over families of $m$ pairwise nonisomorphic graphs the largest deterministic factor is $m-1$. The supremum of the random factor is $\Theta(\log m)$. The lower bounds hold among strongly regular Cayley graphs with common parameters and common automorphism group.

For the deterministic upper bound take a minimum spanning tree on the metric $d$. Every edge on the path from $i$ to $j$ costs at most $d(i,j)$, by the exchange obtained by adding $ij$. Apply gluing. For the lower bound use the unweighted cycle metric on $m\ge3$ points and Theorem 2. Orient the cycle positively. Map each tree edge to a shortest cycle walk between its labels, reversing the same walk when the edge is reversed. Concatenating the terminal paths in cycle order traverses each tree edge equally often in each direction. The total signed number of cycle steps must therefore be zero. Each segment between consecutive terminals has signed number congruent to 1 modulo $m$. At least one is negative, so has length at least $m-1$. For $m=2$ the factor is one.

For the random upper bound we give the partition argument of [Fakcharoenphol, Rao and Talwar](https://doi.org/10.1016/j.jcss.2004.04.011) in a form with all tree vertices labeled in $I$. Choose one uniform random permutation of $I$ and $\beta$ uniform in $[1,2)$ independently. At level $j$ assign each point to the first center of the permutation within radius $\beta 2^j$. Start sufficiently high that every point has the same assignment and descend until the assignment is injective. Group points by their entire assignment history down to each successive level. The classes form a tree, and we label each class by an arbitrary member. The bottom singleton classes are terminals. A class at level $j$ has diameter at most $4\cdot 2^j$. If a pair first separates at level $j$ its tree distance with edge lengths charged at $d$ is at most
$$
2\sum_{t\le j}4\cdot 2^{t+1}=32\cdot 2^j.
$$

For that pair $x,y$, order centers by $a_z=\min(d(x,z),d(y,z))$ with ties broken arbitrarily, and put $b_z=\max(d(x,z),d(y,z))$. If assignments differ at level $j$, the first center covering either point has $a_z\le\beta 2^j<b_z$. Given the radius, a center of rank $h$ in the $a_z$ order has chance at most $1/h$ of being first among eligible centers, since at least $h$ are eligible if it is. Summing over $j$, the quantities $2^j\Pr(a_z\le\beta 2^j<b_z)$ sum to at most $b_z-a_z\le d(x,y)$ by the disjoint dyadic intervals. Thus the expected tree distance is at most $32 d(x,y)\sum_{h=1}^m 1/h$. Gluing these trees proves the upper bound.

For completeness we give an elementary expander argument for the random lower bound. On $m$ points take $20$ independent uniform permutations, drawing an undirected edge with multiplicity from each point to its image for each permutation. There is a choice for which every subset of size $1\le s\le m/2$ sends at least $s$ directed images outside. For a fixed subset, failure requires at least $19s$ specified internal images among $20s$ trials for some selection of the trials. For any selection the probability is at most $(s/m)^{19s}$ by sampling without replacement within each permutation. A union bound gives failure probability at most
$$
\sum_{s\le m/2,\ s\ge1}
\binom ms\binom{20s}{s}(s/m)^{19s}
\ \le\ \sum_{s\ge1}(20e^2/2^{18})^s<1.
$$
The resulting multigraph is connected and has degree at most 40 counting multiplicities. In its shortest-path metric the sum of distances over unordered pairs is $\Omega(m^2\log m)$, since a ball of radius $\lfloor(\log_{40} m)/2\rfloor$ contains at most $1+40+\cdots+40^{\lfloor(\log_{40} m)/2\rfloor}=O(\sqrt m)$ points.

For any cut, the sum of its entries on all pairs is at most $m$ times its sum over multigraph edges by expansion. The same inequality holds for every nonnegative combination of cuts, including every labeled graph cost vector and its expectation. Use a graph realization of the shortest-path metric by Theorem 2 and rescale to that metric. Expected costs dominate the metric, so their sum on the $20m$ edges is $\Omega(m\log m)$. Some nonloop edge of metric length one has expected cost $\Omega(\log m)$, as required. $\square$
