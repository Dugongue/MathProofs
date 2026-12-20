# Recovering bare vertices from forests without singleton components

For a tree on at least three vertices, its **core** is the tree induced by its nonleaves. Give each core vertex weight one plus the number of its leaf neighbors in the original tree. A vertex of weight one is **bare**. It has degree at least two in the core. The weighted core determines the original tree.

**Theorem.** Each of the following hypotheses suffices for the ordinary chromatic symmetric function to distinguish a tree from every other tree.

1. There is one bare vertex and all other weights are divisible by a common integer $d\ge2$.
2. There are two adjacent bare vertices and all other weights are divisible by a common integer $d\ge3$.
3. There are two bare vertices and all other weights are divisible by a common integer $d\ge3$. At each endpoint of the path joining them, remove the first edge toward the other endpoint and take the side containing that endpoint. The two endpoint sides have different total weights. At the lighter endpoint there is an off-path neighbor of weight $u$ such that the only subset of nonbare vertices of total weight $u$ is this neighbor alone.

For instance, in case 3 it suffices that the smallest nonbare weight occur once and be at such a neighbor. The distance between the bare vertices is arbitrary. One can use a path with bare endpoints and any number of interior vertices of weight six, with one additional core neighbor of weight three at the first endpoint and one of weight six at the last. Rooted branches using weights divisible by three can also be added freely along the interior, keeping the weight three unique.

The [bare-root reconstruction argument](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/bare-root/) uses two layers for one bare vertex and $d\ge3$. Here the layer with no singleton components already supplies the needed rooted data once the core weights are read. The replacement for the missing root term is an evaluation identity. The proof also explains how to find an attachment path after rooting the two sides. We use the connected-set viewpoint of [Burghart](https://arxiv.org/abs/2302.08394) and give the needed arguments below.

## Reading the core weights

Let $U$ sum over all subsets of tree edges, with one factor $x_i$ per component of order $i$, including isolated vertices. Inclusion-exclusion on monochromatic edges gives the ordinary chromatic symmetric function in the power-sum basis by replacing $x_i$ by $p_i$ and multiplying each term with $r$ factors by $(-1)^{n-r}$. Indeed a component contributes one power sum and the retained forest has $n-r$ edges. Thus $U$ is known.

We include a proof of the leading-partition rule related to [Gonzalez, Orellana and Tomba](https://arxiv.org/abs/2404.06002). Use coordinates

$$
Y_j=\sum_{h=0}^{j-1}\binom{j-1}{h} x_1^h x_{j-h}.
$$

This is triangular with diagonal one and $Y_1=x_1$. Fix the retained core edges. A core component of $r$ vertices and weight $w$ has $w-r$ incident leaf edges, so summing over their choices gives

$$
\sum_{i=0}^{w-r}\binom{w-r}{i}x_1^i x_{w-i}
=\sum_{h=0}^{r-1}(-1)^h\binom{r-1}{h}Y_1^hY_{w-h}.
$$

The binomial identity follows by multiplying $(1+t)^{w-1}$ by $(1-t/(1+t))^{r-1}$. Sort indices decreasingly and compare partitions lexicographically. The smallest choice for this component groups all the excesses of the weights over one into one part $1+w-r$, leaving $r-1$ ones. The partition is unchanged from the individual weights exactly when at most one vertex is nonbare. Otherwise the largest changed index increases. Any smaller $h$ strictly increases the partition as well. These comparisons are preserved on adjoining a common multiset.

For the coefficient of the original weight partition, sum $(-1)^{|E'|}$ over retained core edge sets $E'$ joining no two nonbare vertices by a path. Identify all nonbare vertices into a single vertex, allowing loops and parallel edges. The permitted subsets are exactly the acyclic subsets of this multigraph, since the original core was a tree. There is no bridge, as both sides of each core edge contain a core leaf, which is nonbare.

For clarity, the alternating sum over acyclic edge sets of any bridgeless multigraph is nonzero of sign $(-1)^{|V|-\#\mathrm{components}}$. A bridge makes the sum zero by toggling it, and loops can be removed. For a nonloop nonbridge edge the sum equals the deletion sum minus the contraction sum by keeping track of whether the edge was selected. Contraction leaves no bridge because each remaining edge still lies on a cycle, possibly a loop. Deletion keeps the rank $|V|-\#\mathrm{components}$ and contraction lowers it by one. Induction starting at edgeless graphs proves the sign assertion. This shows that the least partition indeed gives the weight multiset, also in every rival.

## Completing a rooted observation

For a weighted rooted tree $E$ with root $v$ let

$$
S_E(y,z)=\sum_{C\ni v\text{ connected}} y^{w(C)}(1-z)^{|C|}z^{\partial C},
$$

where $w$ sums vertex weights and $\partial C$ counts boundary edges inside $E$. With $s=1-z$, the recursion is

$$
S_E=s y^{w(v)}\prod_F (z+S_F)
$$

over rooted child branches $F$. In particular $S_E(1,z)=s$. Each $z+S_F$ is irreducible in $y$ over $\mathbb Q(z)$ by Eisenstein at $z$. Modulo $z$ only the full vertex set survives, and the constant coefficient in $y$ is $z$. Thus factorization with these constant coefficients normalized to $z$ recovers the child polynomials. The least exponent of $y$ recovers the root weight. Recursion reconstructs $E$.

For a bare root, let $P_E$ count the spanning forests in which the root is **not** isolated. Use $t_i$ for its component of weight $i$ and $x_i$ for all other components. Assume $E$ has at least two vertices. The maximum number of factors in $P_E$ is $|E|-1$, attained by retaining one edge at the root. Replace $t_i$ by $y^i$, all $x_i$ by $z/s$, and multiply by $s^{|E|}$. For a fixed root component $C$, every complementary tree of order $h$ contributes $(z/s)(1+z/s)^{h-1}=z/s^h$, and there are $\partial C$ such trees. The result is $S_E$ missing only its term of degree one in $y$, from $C=\{v\}$. Its coefficient is determined by $S_E(1,z)=s$. Thus $P_E$ determines the rooted tree without any forest isolating its root.

## Isolating the bare sites

Set $x_1=0$ in $U$. All original leaf edges must be retained. This gives exactly the weighted core forests in which no bare vertex is isolated. In case 1, the unique component of weight congruent to one modulo $d$ contains the bare vertex. Changing that component variable to $t_i$ gives $P_E$ for the entire core and proves case 1.

For the two-bare cases, residues $0,1,2$ are distinct. Write $D$ for the part with the two sites separated, changing the two variables of residue one to $t_i$ and retaining $x_i$ for all others. In two-component terms of $D$ only a single path edge was cut. Conversely every path edge works because both endpoints have off-path neighbors. Thus the distance between the two sites is known.

If they are adjacent, let $A,B$ be their respective sides after cutting this edge. Then $D=P_A P_B$. These polynomials are nonzero linear forms in the $t_i$ over the field of rational functions in the $x_i$. The coefficient of the highest $t_i$ in each is one, from retaining the entire side. Unique factorization with this normalization recovers both, even if they agree. Rooted completion and joining the roots prove case 2.

## Cutting at a separated endpoint

For case 3 assume now that the distance exceeds one. Denote the bare vertices by $a,b$ with lighter endpoint side $A$ at $a$. Let $N$ be total core weight and let $B$ be the tree left after removing $A$, rooted at $b$. Thus $B$ includes the interior of the path. Write $m=w(A)$.

The largest index among the $t_i$ in $D$ is $N-m$. Indeed a component containing $b$ but missing $a$ misses all of $A$. The other orientation gives a strictly smaller bound by the heavier endpoint side. Equality requires the whole of $B$ connected, with the edge toward $A$ cut. The coefficient of $t_{N-m}$ in $D$ therefore equals $P_A$. A rival must also have unequal endpoint masses. If they were equal the sum of coefficients of two-factor terms involving the largest marked index would be two from the two endpoint cuts, whereas here it is one. The path has at least two edges and every interior cut farther from the relevant endpoint loses strictly positive weight. Hence $A$ is recovered in the rival as well.

Choose the neighbor of weight $u$ specified in case 3, now recognizable inside $A$ using the global weight multiset. A component of weight $1+u$ containing just one bare vertex must consist of that neighbor and $a$. The neighbor is off the path and cannot be adjacent to $b$. This holds in every rival. Thus

$$
[t_{1+u}]D=\bigl([t_{1+u}]P_A\bigr) P_B .
$$

Indeed the indicated component forces the edge leaving $A$ to be cut, and all remaining choices on the two sides are independent. The divisor is nonzero because one can retain just the specified edge inside $A$. No second component can have this same marked weight. Exact division now recovers $P_B$, and hence $B$ rooted at $b$.

## Locating the attachment inside the rooted side

It remains to determine which vertex of $B$ was joined to $a$. Use the terms in the no-singleton layer where both bare vertices are together. Designate the component of residue two by replacing its variable of index $i$ with $y^i$, set all others to $z/s$, and multiply by $s^k$ for core order $k$. The same complementary-tree calculation yields

$$
s^{|L|} y^{w(L)} \prod_{F\text{ off }L}(z+S_F),
$$

where $L$ is the vertex set of the path from $b$ to $a$. In fact every connected set containing both endpoints includes the whole path. Factorization recovers the multiset of all rooted branches leaving it. Remove the child branches of $A$ at $a$. What remains is the multiset of branches off the path inside $B$ from its root to the unknown attachment vertex.

Here is a general path rule. Given a rooted tree and the multiset of all rooted branches off a path starting at its root, the path is determined up to rooted automorphism. If the path stops at the root the multiset consists of exactly its child trees. Otherwise one child tree $J$ is entered. Relative to the list of all child trees, one copy of $J$ disappears and is replaced only by strictly smaller trees inside $J$. Thus the unique type with a count deficit identifies the next step, and equal copies can be interchanged. Remove from the given multiset the children not entered, and repeat inside $J$. Induction proves the rule. This identifies the attachment in $B$, completing case 3.

These are sufficient families. The proof leaves open the unrestricted tree conjecture, including the general problem of recognizing separated bare endpoints without a distinguishing observation.