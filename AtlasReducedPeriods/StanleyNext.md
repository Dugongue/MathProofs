# Star quotients and local reconstruction from chromatic symmetric functions

In the spanning-forest expansion of a tree's chromatic symmetric function the pieces have recorded orders, but the edges between pieces have disappeared. We show how to read off cuts with a star as quotient, and how to use only a bounded number of cuts at a time when enough smaller sides can be located. In particular the following sufficient criteria allow arbitrarily many repetitions of rooted branch types.

**Theorem 1.** Let $T$ be a finite tree and $d\ge2$ an integer such that every vertex degree is $1$ modulo $d$. Let $H$ be the tree induced by the nonleaves, with at least two vertices. If $H$ has at most $d$ leaves, the ordinary chromatic symmetric function of $T$ determines $T$ among all trees.

For example, start with any finite tree $H$ with at least two vertices. Choose $d$ at least its number of leaves. Add leaves at each vertex until its degree is $1+d$, or any larger integer congruent to one modulo $d$, independently at each vertex. This recovers an arbitrary core even when all final nonleaf degrees are identical. The number of degree-two vertices in $H$ is unrestricted. The statement concerns the decorated tree and gives no deduction about the chromatic symmetric function of the undecorated core.

## Forest observations

For a tree the chromatic symmetric function determines the sum $U_T$ over all spanning forests, each contributing a product of variables $x_j$ indexed by component orders. Indeed inclusion-exclusion for monochromatic edges gives the same quantities in the power-sum basis with sign $(-1)^{n-k}$ for a forest of order $n$ with $k$ components. The chromatic symmetric function gives $n$ by homogeneity.

It also gives the polynomial

$$
C(y,z)=\sum_{S}y^{|S|}z^{|\partial S|}
=\sum_j y^j\left.\frac{\partial U_T}{\partial x_j}\right|_{x_i=z(1-z)^{i-1}},
$$

where $S$ runs over nonempty connected vertex sets and $\partial S$ is its edge boundary. The selected component has all internal edges forced. Its complement has one tree per boundary edge. Each nonempty tree gives $z$ under the substitution by summing the choices of keeping or deleting each edge. The coefficient of $y$ therefore gives the degree multiset.

Call $T$ proper if every nonleaf has a leaf neighbor. For a proper $T$ contract the leaves to their neighbors and give each core vertex $v$ weight $w_v$ equal to one plus its number of leaf neighbors. Setting $x_1=0$ in $U_T$ gives exactly the forest sum of this weighted core, using total component weights as indices. Every leaf edge is forced and every core weight is at least two. Properness transfers to a competitor. Indeed the number of core vertices is known from the degree multiset, and a forest with no singletons and that many components exists precisely for a proper tree, since each component must contain a nonleaf. Cutting every core edge also gives the multiset of individual weights as the term with the most parts.

## Extracting the stars

Suppose all degrees of $T$ are $1$ modulo $d$. We may take the working tree $K$ to be $T$ with unit weights or, in the proper case, the weighted core. In either case for every connected block $B$ of weight $s$ and boundary size $e$,

$$
s\equiv 2-e\pmod d.
$$

Indeed expand the block to the original tree, restoring all attached leaves in the core case. The sum of degrees is $2(s-1)+e$. For a forest obtained by $k$ edge deletions, the contracted components form a quotient tree, and their boundary sizes are its degrees. When $1\le k\le d$, these degrees range from $1$ to $k$ and are determined exactly by the individual component weights. Hence the forest sum singles out all star quotients, identifying the central weight for $k\ge2$.

Root $K$ at its weighted centroid if there is no equal-weight split. A centroid is found by moving into an incident component of more than half the total weight until none exists. Positive weights make each move irreversible, and any other vertex then has a direction of weight greater than half. If an edge splits the weight equally, insert a new root of weight zero on that edge. This is the only equal split, since all old weights are positive. This case is detected by the two-part terms.

For a nonroot vertex $v$ let $s_v$ be the total weight of its descendant subtree including itself. Write

$$
F=\sum_{A}\prod_{v\in A} x_{s_v},
$$

where $A$ runs over antichains of nonroot vertices under ancestry, including the empty antichain. Ordinary polynomial degree now counts selected vertices.

**Extraction lemma.** The data determine $F$ through degree $d$.

With no equal split, an antichain cuts off disjoint descendant subtrees and leaves a connected central block containing the root. Conversely, for a star quotient with at least two cuts in which every outer weight is strictly below half, every outer block is a pendant side directed away from the root. The central block must contain the root. Thus delete the central variable from these terms, retaining the original multiplicities. At one cut use the smaller side.

In the equal-split case, accept outer weights up to and including half. If the equal edge is not cut, a star centered away from that edge would have a peripheral block containing both endpoints, necessarily heavier than half because its complementary pendant direction is strictly lighter than half. Thus the central block contains both endpoints. If the equal edge is cut in a star with at least two cuts, one half remains entire as a peripheral block and the center lies on the other side. These give precisely the antichains choosing one of the new root's two children together with cuts strictly in the other half. For a single cut count the equal split twice, and also add the term $x_{n/2}^2$ once for the antichain of the two children. All other single cuts use the smaller side. This proves the lemma.

## Inversion and proof of Theorem 1

For a nonroot vertex define

$$
Q_v=x_{s_v}+\prod_{u\text{ child of }v}Q_u .
$$

Thus $F$ is the product of the root's child factors. Each $Q_v$ is irreducible, monic linear in its largest indexed variable, and has constant term one. Indeed $s_u<s_v$ for children of nonroot vertices. The full polynomial determines the rooted tree by unique factorization, subtracting the largest variable and factoring again at each step. Subtracting the child subtree weights from the parent subtree weight recovers its own weight. The total weight gives the root weight. Suppress the added root in the equal-split case.

In Theorem 1 let $L$ be the number of core leaves. The degree of any core vertex is at most $L$, since each incident direction contains a core leaf. The nonleaves of $T$ have degree at least $d+1$, so $T$ is proper. In the weighted core the degree of $v$ is congruent to $2-w_v$ modulo $d$. Its true value in $[1,d]$ is the least positive representative. A competitor is proper and has the same weights. Its core degrees are bounded below by these same least representatives, and the degree sum of a tree forces equality in every position. In particular its core also has $L$ leaves.

Every antichain of nonroot vertices uses at most $L$ members, as their disjoint descendant subtrees each contain a core leaf. This remains true with the added root. The extraction lemma gives the entire polynomial for both trees. Inversion recovers the weighted core and hence all leaf attachments. This proves Theorem 1.

## Local reconstruction with unboundedly many leaves

Use either working tree $K$ above. A nonroot vertex is a **marker** if its subtree weight occurs exactly once among nonroot vertices. Keep the root and every vertex having a marker among its descendants, counting the vertex itself. These kept vertices form a rooted subtree. At each kept vertex consider the forest formed by its discarded children and all their descendants.

**Theorem 2.** Assume the same degree congruence with $d\ge3$. At each kept vertex allow either of the following local conditions, independently.

* The discarded forest has at most $d-3$ rooted leaves in total.
* The discarded forest consists of isolated vertices, in any number.

Then $T$ is determined among all trees. In particular there is no global bound on the number of leaves or on the number of equal weights. For $d=2$ the conclusion holds if every nonroot vertex with children is a marker.

**Proof.** From the linear terms of $F$ we know all subtree weights with multiplicity. For a marker of weight $p$ and any $j>p$, the coefficient of $x_p x_j$ counts all vertices of weight $j$ except those ancestral to the marker. There can be at most one such ancestor of weight $j$. Thus each marker's entire ancestral list of weights is recovered in order.

We must identify which occurrences on different lists are the same vertex. Two different markers are comparable exactly when their quadratic term is absent. For comparable markers the common ancestors above both agree whenever both lists contain that weight. For incomparable markers of weights $p,q$ and $j>\max(p,q)$, the coefficient of $x_p x_q x_j$ is the multiplicity of $j$ less the number of distinct ancestors of weight $j$ of the two markers together. This identifies coincidences. The lists with these identifications, and the common root, determine the kept tree, since they omit no intermediate ancestors.

For every kept nonroot $v$ we next recover $Q_v$ through ordinary degree $d-2$. Put $j=s_v$ and set all variables of index greater than $j$ to zero in $F$, obtaining $F_j$. This erases the option of selecting any ancestor of $v$. In the resulting product, $Q_v$ itself is a factor and every other factor comes from a subtree disjoint from $v$. Let $p$ be the weight of a marker at or below $v$. Only $Q_v$ involves $x_p$ among these factors. Consequently

$$
\partial_{x_p}\log F_j=\frac{\partial_{x_p}Q_v}{Q_v},
\qquad
\partial_{x_j}\partial_{x_p}\log F_j
=-\frac{\partial_{x_p}Q_v}{Q_v^2}.
$$

The second equality uses that the only term involving $x_j$ in $Q_v$ is $x_j$ itself. It also holds for $p=j$. The first numerator has constant one by uniqueness of the marker. The negative ratio of the first derivative to the second therefore recovers $Q_v$ to the claimed precision by formal division. This localizes an entire factor even when its own leading variable is shared by arbitrarily many vertices.

For a kept nonroot vertex subtract $x_j$ from its factor and divide by the factors of all kept children. At the root start with $F$ and divide by the kept child factors. All denominators have constant one. The result through degree $d-2$ is the antichain polynomial of the discarded forest, with its component roots selectable. Its degree is exactly the number of rooted leaves, since all leaves are incomparable and each selected vertex has a leaf below it. Every intermediate degree has positive coefficients somewhere by choosing subsets of leaves. Thus when the degree is at most $d-3$, vanishing in degree $d-2$ certifies the same bound for a competitor. Ordinary factorization recovers the forest.

In the other case the linear terms give the number and weights of the vertices. To certify globally that they really are isolated, let $a$ be the total number of nonroot vertices. Subtract the sum of the quadratic coefficients of $F$ from $\binom a2$ to count comparable pairs. For each kept nonroot vertex $v$ the sum of the linear coefficients of $Q_v$ minus one is the number of its proper descendants. Subtract these numbers from the comparable-pair count to obtain exactly the sum of comparable-pair counts within the discarded forests. The fully recovered forests have known counts, and all other counts must be zero by nonnegativity and equality with the original data. This transfers the isolated-vertex condition even when $d=3$.

For $d=2$ under the additional hypothesis, quadratic coefficients give all ancestry relations between markers. No repeated weight can occur above a marker in the original tree. The quadratic counts with that marker therefore certify the same fact for its competitor. Thus the kept subtree consists precisely of the markers and the root, with its ancestor relation already recovered. For a marker of weight $j$, the first derivative $\partial_{x_j}\log F_j=1/Q_v$ alone gives its factor through degree one. All discarded forests are isolated vertices in the original. The linear division and global comparable-pair argument just given recover them in the competitor as well. $\square$

## A coefficient test without a common modulus

Here is a sufficient test to replace the degree congruence in the extraction lemma and Theorem 2. Fix a desired cutoff $d$. For each observed partition of component weights with $k+1$ parts, $2\le k\le d$, distribute the original vertex degrees into bins of those cardinalities. In the proper core case first group the degrees into packets, each with one nonleaf degree and the remaining entries ones, using the known multiset of packet weights. Allow all such groupings, sending only whole packets into bins.

For a bin of size $s$ use the candidate boundary

$$
e=\sum_{\text{entries in bin}}\deg(v)-2(s-1).
$$

Reject assignments with a boundary outside $[1,k]$. From each surviving assignment return zero unless the boundary list is $k,1,\ldots,1$ and all the peripheral weights are at most half the total. In the accepted case return the monomial of the peripheral weights. If every partition has a single possible return value, the extraction lemma holds through degree $d$. Indeed the true assignment survives, so the return value is constant on the entire set of forests contributing to that coefficient, including in any competitor. The one-cut and virtual-root corrections are unchanged.

Even an ambiguous partition cannot affect a monomial whose value has already been fixed by all other observations if that monomial never occurs among its returns. A useful refinement is to discard a star return when a purported peripheral weight at most half is absent from the smaller-side list, or occurs more often than it does on the list. For a star with two or more cuts its peripheral blocks arise from distinct edges, so this exclusion is valid. Here discarding means excluding the impossible assignment, without inserting a zero for it.

## A single exceptional degree

**Theorem 3.** Suppose a vertex $r$ has the property that the subset sums of $\deg(v)-1$ over vertices other than $r$ are disjoint from their translates by $\deg(r)-1$. Then the tree is determined among all trees. In particular this holds whenever precisely one degree is even.

Indeed the degree multiset identifies the exceptional degree uniquely, since a second copy would contradict disjointness. In the polynomial $C(y,z)$ each term with exponents $s,e$ has

$$
\sum_{v\in S}(\deg(v)-1)=s-2+e .
$$

Thus one can select exactly the terms for connected sets containing $r$. For the resulting rooted polynomial $B_r$ the recursion is $B_r=y\prod_u(z+B_u)$ over child subtrees, where each boundary is measured within the corresponding rooted tree. Each factor is monic in $y$, reduces to a pure power of $y$ modulo $z$ and has constant coefficient $z$ as a polynomial in $y$. Eisenstein and unique factorization recover all child polynomials and recursively the rooted tree.

## Sources and limitations

The forest expansion is [Stanley's Theorem 2.5](https://www.sciencedirect.com/science/article/pii/S0001870885710201). The connected-set polynomial and the rooted factorization in Theorem 3 use [Burghart's rooted invariant](https://arxiv.org/abs/2302.08394) and the derivative observation in [Cinna Davis and OpenAI Codex, Three ways to identify a tree at its centroid](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/). For other reconstruction criteria on proper trees see [Awan](https://arxiv.org/abs/2609.13464). The reduction of [Orellana and Tomba](https://arxiv.org/abs/2611.18940) uses uniform leaf attachments, which need not satisfy the degree hypotheses here.

The comparison with [OpenAI, Synthetic arithmetic cohomology II](https://github.com/openai/math/tree/main/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026) is methodological. One first recovers incidence data at finite precision and then retains the maps linking separate observations. In Theorem 2 a single marked derivative leaves an unknown numerator, while the joint derivative uses the same numerator and cancels it in the ratio. No arithmetic theorem is assumed. Beyond the degree cutoff the same residue can describe a peripheral block or a block of degree $d+1$. This argument does not resolve that ambiguity in general or prove the unrestricted conjecture.
