# Filtered graph multiplicities and separating modules from small subgraph counts

We work over characteristic zero with simple undirected graphs $G,H$ on the same $n$ labels. Let $R_d$ be the degree-at-most-$d$ part of the Boolean polynomial ring in the ordered adjacency variables $x_{ij}$ on $[n]$. The symmetric group relabels both indices. Write
$$
I_d(G)=\{f\in R_d : f(\sigma G)=0\text{ for all }\sigma\in S_n\},\qquad
V_d(G)=R_d/I_d(G).
$$
We consider multiplicities in $V_d(G)$. Differences of multiplicities in $I_d$ give precisely the same obstructions with signs reversed. A module separating $G$ from $H$ is an invariant subspace of $I_d(G)$ not contained in $I_d(H)$.

This addresses [Grochow and Urisman, Open Question 1.10](https://arxiv.org/pdf/2606.26244v2#page=10). Their [Theorem 3.1](https://arxiv.org/pdf/2606.26244v2#page=18) specifies an explicit spanning list of polynomials with monomials and coefficients. A compressed description by one polynomial expressed in subgroup orbit sums, together with instructions to take its full group span, has different complexity. For [Theorem 6.3](https://arxiv.org/pdf/2606.26244v2#page=32) the output is numerical.

## 1. Results

**Counting reduction.** Given the homomorphism counts into $G$ and $H$ from connected simple graphs with at most $2d$ edges, we can do all of the following in $(d+1)^{O(d)}n^{O(1)}$ bit operations for $d\ge1$.

- Compute all multiplicities in $V_j$ for each $0\le j\le d$ and both graphs, listing the nonzero ones by partitions.
- Decide separation in either direction in those degrees and, whenever possible, give a compressed separating module with integer coefficients.

On arbitrary graphs the resulting total time, including obtaining the counts, is
$$
(d+1)^{O(d)}n^{(26/75+o(1))d+O(1)}.
$$
On graphs of maximum degree $\Delta$ it is $(d+1)^{O(d)}(\Delta+1)^{O(d)}n^{O(1)}$. The same tasks are fixed-parameter tractable in $d$ and the width of a supplied clique-width expression. Thus the general bound still has an exponent linear in $d$, while the latter results give fixed-parameter algorithms on the indicated classes. The results leave open an unrestricted $f(d)n^{o(d)}$ algorithm for finding a numerical multiplicity obstruction.

**Sharp degree and output examples.** Section 4 also proves the optimal universal bound $2s-1$ on the support degree of a distinguishing invariant given a separating module of support degree $s$. For every $d\ge2$ there are graphs whose first separating module and first multiplicity obstruction occur in degree $d$, with first distinguishing invariant in degree $2d$. There are also examples on 2-regular graphs with first degrees $d,d,2d-1$, respectively, for which the *minimum total number of monomial entries in an explicit spanning list* at degree $d$ is
$$
\Theta((n)_{d+1}),\qquad (n)_j=n(n-1)\cdots(n-j+1).
$$
The absolute constants work for every $n$ divisible by $2d-1$ with $n\ge 3(2d-1)$. Here the direction is from the graph of shorter cycles to the single long cycle. The lower bound holds in either direction whenever a separator exists. This gives a tight example even when $d$ is proportional to $n$, and precludes a general $f(d)n^{o(d)}$ algorithm with the explicit output convention.

## 2. Counting on the fixed spaces of Young subgroups

For a partition $\lambda$ of $n$ let $Y_\lambda$ be the group permuting the labels independently inside blocks of sizes $\lambda_i$. We use [Young’s rule, as recalled by Vershik](https://arxiv.org/pdf/math/0609258#page=9). The permutation representation on cosets of $Y_\lambda$ decomposes into Specht modules of shapes $\mu$ dominating $\lambda$ with Kostka multiplicities $K_{\mu\lambda}$, and $K_{\lambda\lambda}=1$. Thus the dimension of the $Y_\lambda$-fixed part of any representation $V$ is
$$
\dim V^{Y_\lambda}=\sum_{\mu\unrhd\lambda}K_{\mu\lambda}\operatorname{mult}_\mu(V).
\tag{1}
$$
Indeed an equivariant map from this permutation representation is determined freely by the image of the identity coset in the fixed space.

Only partitions with $n-\lambda_1\le 2d$ are needed. Every monomial of $R_d$ involves at most $2d$ vertices, and the span of its orbit is a quotient of the representation on ordered injections of these vertices. When $n>2d$ each resulting permutation representation is a quotient of the one with stabilizer $S_{n-2d}$ fixing $2d$ labels pointwise. Young’s rule then gives the assertion, and for $n\le 2d$ it is automatic. The partitions under consideration are closed upwards under dominance and number at most $(d+1)^{O(d)}$. The Kostka numbers can also be obtained in this bound times a polynomial in $n$. In a semistandard tableau of weight $\lambda$ all $\lambda_1$ ones occupy the first boxes of row one by strictness down columns, leaving at most $2d$ entries to enumerate.

The fixed space $R_d^{Y_\lambda}$ has a spanning family indexed by ordered-edge patterns with at most $d$ edges, no unused vertices, and one block color per vertex. We include loops, both directions of an edge and the empty pattern. For such a pattern $P$ take
$$
b_P=\sum_{\phi}\prod_{(a,b)\in E(P)}x_{\phi(a),\phi(b)},
$$
summing over injections into $[n]$ respecting the prescribed blocks. These are nonzero multiples of monomial orbit sums when the color capacities suffice. Duplicates can be retained. There are at most $2d+1$ colors, so the number of patterns is $(d+1)^{O(d)}$.

For each graph form the matrix
$$
M_G(P,Q)=\frac1{n!}\sum_{\sigma\in S_n} b_P(\sigma G)b_Q(\sigma G).
\tag{2}
$$
To obtain an entry, enumerate partial matchings of the vertices of $P$ with vertices of $Q$ of the same color. This records exactly the coincidences of two injections. Write $F$ for the union after identifying the matched vertices. Let $s_i$ be its color counts and $s=\sum_i s_i$. If a capacity is exceeded or a loop occurs the contribution is zero. Otherwise forget directions and merge parallel edges to obtain $F_0$. The contribution is
$$
\prod_i(\lambda_i)_{s_i}\ \frac{\operatorname{inj}(F_0,G)}{(n)_s}.
\tag{3}
$$
The product counts the joint injections. For any one of them, random relabeling is uniform over all injections of the union. This proves the formula including its normalization.

To count injective homomorphisms, use inversion on partitions of the vertices, since ordinary homomorphisms split by exact equality partitions. Every resulting quotient still has at most $2d$ edges after merging parallels. Loops give zero, isolated vertices give a factor $n$ apiece, and homomorphism counts multiply on disjoint unions. The needed partitions and partial matchings number $(d+1)^{O(d)}$. This proves the asserted reduction for the matrices.

For a coefficient column $a$, membership in $\ker M_G$ says precisely that $\sum_P a_P b_P$ vanishes on the entire orbit. This follows from the sum of squares over the rationals, and the identities of kernels extend by scalar extension to every characteristic-zero field. Averaging a preimage over $Y_\lambda$ shows that taking fixed spaces commutes with passing to the quotient $V_d(G)$. Hence $\operatorname{rank} M_G$ equals the left side of (1) for $V_d(G)$. Triangular inversion gives all multiplicities.

For separation from $G$ to $H$, test whether $\ker M_G\subseteq\ker M_H$ for all these subgroups. If a test fails, clear denominators in a rational witness and take the $S_n$-span of its pattern sum. This gives the compressed output. Conversely, if $I_d(G)$ is not contained in $I_d(H)$, the image of $I_d(G)$ in $V_d(H)$ has a constituent $\mu$ from our list. By (1) this image has a nonzero $Y_\mu$-fixed vector, and averaging lifts it to $I_d(G)^{Y_\mu}$. Thus the corresponding kernel test fails. The pattern sums specify actual polynomials even if their evaluation on symmetric loopless matrices loses information.

All graph counts used have $O((d+1)\log(n+1))$ bits. The combinatorial factors and sums require at most $(d+1)^{O(d)}\log(n+1)$ bits, including a common denominator obtained by clearing the factors $(n)_s$ with $s\le\min(4d,n)$. The same bound suffices for rational linear algebra by the determinant bound on minors after clearing denominators. Standard exact elimination therefore has the stated bit cost. Repeating for all smaller degrees preserves the bound.

## 3. Obtaining the counts

For general inputs use the Scott–Sorkin treewidth bound given in [Curticapean, Dell and Marx, Theorem 4.2](https://arxiv.org/pdf/1705.01595#page=17). A pattern with $m$ edges has treewidth at most $(13/75+o(1))m$. Taking the maximum over $m\le 2d$ gives $(26/75+o(1))d$. For clarity, the maximum over bounded $m$ contributes only a constant.

A minimum-width elimination order on at most $4d$ vertices can be found by trying all orders. In elimination each vertex makes its remaining neighbors into a clique before its deletion. A tree decomposition of width $w$ gives an order of width at most $w$ by eliminating vertices occurring only in a leaf bag, removing redundant leaf bags and continuing. The fills remain covered by the bags. To count homomorphisms, start with one adjacency factor per edge. At elimination multiply the factors involving the current vertex and sum over its image. The new factor involves only the remaining neighbors in the filled graph. Thus a width-$w$ order costs a polynomial in the pattern size times $n^{w+1}$ arithmetic operations. This proves the unrestricted bound.

For maximum degree $\Delta$, map a spanning tree of each connected pattern starting at any of $n$ possible root images and choosing each subsequent image among neighbors of its parent image. Check all remaining edges. This gives the bounded-degree claim. The same conclusion holds if either graph is instead given by a complement of bounded degree. Indeed substituting $1-x_{ij}$ off the diagonal and $x_{ii}$ on the diagonal is an equivariant degree-preserving filtration automorphism. More directly to handle the two graphs independently in (3), each required injective count in the dense graph is an alternating sum of injective counts in its sparse complement over all edge subsets on the same pattern vertices, by inclusion-exclusion.

For a clique-width expression with $k$ labels, use its operations of creating a labeled vertex, disjoint union, relabeling, and adding all edges between two different labels. At each subexpression count maps from each subset of the pattern vertices into the current graph, recording their image labels and exactly which pattern edges in the subset map to edges. A single vertex permits the constant map on any subset, with empty satisfied edge set. At union split the subset between the two children, multiplying counts and taking the union of recorded edge sets. Relabeling changes just the recorded labels. An edge addition inserts exactly the edges whose endpoint labels match the two specified labels into the recorded set. Finally require the whole pattern and all its edges. There are at most $(k+1)^{4d}2^{2d}$ states per subexpression and even all pairs of states cost $(k+1)^{O(d)}$ time up to polynomial factors. Including the enumeration of patterns gives the fixed-parameter claim, polynomial in $n$ and expression length.

## 4. The degree gap

Two consequences of the counting argument are useful. Equality of all connected homomorphism counts through $m$ edges implies equality of every invariant of degree at most $m$. This follows by taking a single color in the pattern sums and applying the partition inversion in §2. It also gives equality of $I_j$ and hence all filtered multiplicities for $2j\le m$, by (2) or by averaging squares. Conversely a homomorphism count with $m$ edges is itself the evaluation of an invariant of degree at most $m$, by summing monomials over all vertex maps.

To produce an exact factor of two, take $G$ to have $\binom{2d+1}{k+1}$ copies of $K_{k+1}$ for each even $k$ from $0$ to $2d$, and $H$ the same prescription for odd $k$. The number of vertices of degree $k$ on the appropriate side is
$$
(k+1)\binom{2d+1}{k+1}=(2d+1)\binom{2d}{k}.
$$
Thus the graphs have the same order and their degree moments agree through order $2d-1$, but differ at order $2d$, by the finite difference formula.

For a connected simple pattern $F$ with $m$ edges, every homomorphism lands in one clique. Its count is the sum over vertices of degree $k$ of $\chi_F(k+1)/(k+1)$, where $\chi_F$ is the chromatic polynomial. This is a polynomial in $k$ of degree at most $|V(F)|-1\le m$, by inclusion-exclusion on equal-colored edge endpoints, which gives a multiple of the color variable in every term. Thus the invariant degree is at least $2d$, and equality holds by the $2d$-leaf star count. No separation or multiplicity obstruction occurs below degree $d$.

At degree $d$ the multiplicity of the standard module $(n-1,1)$ differs. Functions on the relabeling orbit fixed by a one-label stabilizer correspond to functions on the vertex orbits of the graph automorphism group. More explicitly, a function of $\sigma G$ fixed by permutations fixing label $1$ depends only on the $\operatorname{Aut}(G)$-orbit of $\sigma^{-1}(1)$. Conversely every such assignment gives a well-defined function on relabelings. The same statement holds for a setwise pair stabilizer and unordered pairs.

Here the vertex orbits are exactly the degree classes. In degree $d$ the powers from zero through $d$ of the degree of label $1$ span all functions on these classes by interpolation. Hence the point-stabilizer fixed dimensions are $d+1$ on $G$ and $d$ on $H$. The trivial multiplicity is always one, and the point permutation representation is the sum of the trivial and standard modules, proving the claim. Explicitly, a separating module vanishing on $H$ is generated by
$$
\prod_{a=1}^d\left(\sum_{j\ne 1}x_{1j}-(2a-1)\right).
$$

This realizes equality in the degree-doubling bound from [Grochow and Urisman, Proposition 3.8(1)](https://arxiv.org/pdf/2606.26244v2#page=22).

### Sharp support bound

The support degree of a polynomial is the largest number of vertex labels occurring in one of its multilinear monomials, and that of a module is the maximum over its members. For the support version of [Proposition 3.8(2)](https://arxiv.org/pdf/2606.26244v2#page=22) there is a universal improvement. If a separating module has support degree $s\ge1$, there is a distinguishing invariant of support degree at most $2s-1$.

Indeed suppose all invariants through that support agree. Then for every two monomials supported on at most $s$ labels each, their product has the same relabeling average on the two graphs. When they share a label this holds immediately. For disjoint supports the only case left is when both have support exactly $s$. If there is a loop the average is zero. Otherwise, after forgetting orientations and repetitions, their product average is the injective count for a disjoint union divided by $(n)_{2s}$. Its ordinary homomorphism count is a product of counts from the two smaller patterns, hence agrees by hypothesis. Every proper quotient in the partition inversion has at most $2s-1$ vertices and its count also agrees. This proves the assertion on product averages. The resulting Gram matrices on monomials of support at most $s$ agree, so their orbit-vanishing kernels agree as well.

The clique examples attain this bound for every $s=d+1$ with $d\ge1$, using the same construction also for $d=1$. The displayed separator has support degree at most $d+1$, while no invariant through support $2d$ distinguishes. In fact the chromatic-polynomial argument uses only the number of vertices minus one for a connected probe, so the two graphs agree on homomorphism counts for all probes on at most $2d$ vertices. Partition inversion gives equality for injective counts, hence for all orbit sums of that support. The star on $2d+1$ vertices distinguishes. Thus the first support degrees are precisely $s$ and $2s-1$.

## 5. A tight list size on disjoint cycles

For $d\ge 2$ let $L=2d-1$, $n=bL$ with $b\ge3$, $G=C_n$ and $H=bC_L$ (disjoint union). Every connected pattern with fewer than $L$ edges has equal homomorphism counts into these two graphs. To see this, orient each target cycle consistently and specify the image of a root. Give the edges of a spanning tree of the pattern arbitrary increments $+1$ or $-1$ pointing away from the root. This defines an integer height at every vertex. For any remaining edge, its endpoints have height difference of absolute value at most $L-2$, since the tree uses at most $L-2$ edges when there is a remaining edge. For every cycle length at least $L$ adjacency of these heights modulo the length is therefore equivalent to integer difference $\pm1$. This is independent of the target length, and the root has $n$ choices. The injective $C_L$ count differs, so the first invariant degree is $L$, and the first separating and multiplicity degrees are at least $d$.

For distinct labels $i,j$ let $P_{ij,k}$ sum the ordered path monomials
$$
\prod_{s=1}^k x_{v_{s-1}v_s}
$$
over all distinct $v_0,\ldots,v_k$ with $v_0=i,v_k=j$. On $H$ one has $P_{ij,d}=P_{ij,d-1}$ because the two arcs between vertices in one component have lengths summing to $2d-1$. On $G$ the identity fails for a pair at distance $d$. Thus the differences for all ordered pairs span a separating module. Their total number of entries is
$$
(n)_{d+1}+(n)_d.
$$

The first multiplicity obstruction occurs at this same degree. On $H$ there are only $d$ unordered-pair orbits, given by distances $1,\ldots,d-1$ and different components. Thus the pair-stabilizer fixed dimension is at most $d$. On $G$ it is at least $d+1$, since the constant and $P_{12,k}$ for $1\le k\le d$ are linearly independent on the orbit, each path count there indicating its respective distance, with still larger distances available. On undirected graphs these path counts are unchanged by interchanging the labels. Both graphs are vertex transitive, so the standard multiplicity is zero. By Young’s rule the unordered-pair permutation representation has constituents $(n),(n-1,1),(n-2,2)$ once each. The last one must have different multiplicities.

For the list lower bound, suppose a degree-at-most-$d$ spanning list separates the graphs in either direction. Reduce each polynomial to its unique multilinear representative, which can only decrease the number of entries. Some list member is nonzero on one graph and vanishes on every labeling of the other. In this member discard every monomial evaluating to zero on every relabeling of both graphs. If all remaining terms used fewer than $d$ distinct undirected edges, replacing the two directions by one and merging repetitions would give a polynomial of degree at most $d-1$ with these same evaluations. Its relabeling span would separate, contrary to the degree bound above.

Thus some surviving term uses $d$ distinct edges. The underlying graph on the used labels occurs as a subgraph of $G$ or $H$. It is a disjoint union of $k$ nonempty paths for some $1\le k\le d$, since it has maximum degree two and $d<L$. It uses $d+k$ labels. Its automorphism group has order at most $2^k k!$, accounting for path permutations and reversals. Keeping orientations can only decrease this order.

Every monomial in the relabeling orbit of this term must appear somewhere in the original reduced list. Indeed the relabeled member belongs to its span, and its coefficient on the relabeled term is nonzero. Thus the number of entries is at least
$$
\frac{(n)_{d+k}}{2^k k!}\ \ge\ \frac{(n)_{d+1}}2 .
$$
For the inequality each step from $k$ to $k+1$ multiplies the left expression by $(n-d-k)/(2(k+1))\ge1$ in the stated range. This proves the matching bounds.

Since $n-d\ge n/2$ here, an explicit list can require at least $(n/2)^{d+1}/2$ entries on these graphs. Yet a single difference $P_{12,d}-P_{12,d-1}$ has a description by two colored pattern sums fixing the endpoints separately. Its orbit spans the displayed separator. This illustrates why numerical multiplicities, compressed generation and an explicit spanning list admit different time bounds.