# Recovering a path despite missing singleton components

Consider the weighted core of [Layers](Layers.md) with exactly two bare vertices, all other weights divisible by $d\ge3$. Call the bare vertices $a,b$. This proof addresses nonadjacent sites. It gives an alternative to requiring a particular neighbor of globally unique weight.

Write $L\ge3$ for the number of vertices on their path. At each position collect the path vertex and all the rooted branches hanging from it off the path. Call this its piece, rooted at that vertex. The mass of a piece means its total weight. The endpoint pieces each have at least one branch because a bare vertex has degree at least two in the core.

## A test using only the ordinary polynomial

The following data are available by [Layers](Layers.md). They require no external marking.

* The number $k$ of core vertices and the multiset of their weights.
* The path length in vertices $L$ and the pooled multiset of rooted off-path branches. In particular, subtracting their vertex weights from the full multiset gives the path vertex weights.
* The multiset of unordered pairs of masses from cutting one path edge. These are the two-component terms separating the bare sites in the layer with no singleton components.

Distribute the pooled branches among $L$ positions with bare endpoints and arrange the interior vertex weights. Require at least one branch at each endpoint and the observed multiset of unordered splits after cutting the path successively. This is a finite test on masses. Copies of equal mass can have different rooted shapes and all such possibilities must be retained.

**Theorem.** Suppose every distribution passing the test gives the same unordered pair of rooted endpoint pieces. Suppose also that these two pieces have different masses or are isomorphic. Then the ordinary chromatic symmetric function distinguishes the tree from every other tree. The test need not determine how to fill the interior.

For example, let all interior path vertices have weight six, with no restriction on their number. Attach one additional vertex of weight three to each endpoint and no others. Now add arbitrary rooted branches anywhere along the interior, giving their vertices weights divisible by three and at least six. The two endpoint cuts have smaller mass four. No cut strictly between them can realize this minimum because masses are positive. In any distribution passing the test, both endpoint pieces must therefore have mass four, forcing one weight-three vertex at each. No distinction of the interior branches is required.

## Notation

Work over $\mathbb Q(z)$, with $s=1-z$ and a variable $y$. At position $i$ of weight $w_i$ put

$$
g_i=s y^{w_i}\prod_F(z+S_F),\qquad
S_F=\sum_{C\ni\mathrm{root}\ \mathrm{connected}}
 s^{|C|} y^{w(C)}z^{|\partial_F C|},
$$

where the product ranges over off-path branches there. As proved in [Layers](Layers.md), $S_F(1,z)=s$, and a rooted polynomial $S_F$ determines its rooted weighted tree. Write $U=g_1,V=g_L,W=\prod_i g_i$. These are known once the endpoint pieces are ordered. Let $\alpha=z^{d_a-1},\beta=z^{d_b-1}$ for core degrees $d_a,d_b$ and put $A=1-z\alpha,B=1-z\beta$.

Let $P,Q$ be the sums of the nonempty proper prefix and suffix products of the $g_i$, respectively. Let $I$ sum the products on nonempty intervals strictly inside the path. Define

$$
X=BP-s\beta W/V,\qquad Y=AQ-s\alpha W/U.
$$

We compare the tree with any rival, matching the endpoint pieces in the same order. A hat denotes the rival and $\Delta f=f-\widehat f$.

## Three observations

Use only core forests that isolate neither bare vertex, obtained by setting $x_1=0$ in the original forest polynomial. A core component of residue one modulo $d$ contains one endpoint, residue two contains both and residue zero contains neither. Whenever components are selected, give a selected component of mass $i$ the value $y^i$ or $1$ as specified. Give all unselected components $z/s$, and multiply by $s^k$. An unconstrained complementary tree of order $t$ contributes $z/s^t$ before this final multiplication. Thus a selected connected set contributes the factor $s$ per included vertex. All calculations below use these normalizations.

**First observation.** Select both residue-one components, one weighted by $y^i$ and the other by one, summing both orders. Then the answer is

$$
s\bigl(X+Y-sy(\alpha B+\beta A)\bigr).
$$

Indeed the two selected sets meet a proper prefix and suffix. They have an extra factor $z$ for a nonempty gap and one for adjacency. The prefix of length one must lose $sy\alpha$ to exclude an isolated endpoint, and similarly the suffix loses $sy\beta$. For a fixed prefix of length $i$ evaluated at $y$, the possible suffixes evaluated at one sum before singleton exclusion to
$z\sum_{j=1}^{L-i-1}s^j+s^{L-i}=s$.
Subtract $zs\beta$ unless $i=L-1$, in which case subtract $s\beta$. Since $L\ge3$, the longest prefix is unaffected by the length-one exclusion. This orientation gives $s(X-sy\alpha B)$. Reversing proves the formula. In particular

$$
B\Delta P+A\Delta Q=0.
$$

**Second observation.** Select both residue-one components at $y$, counting each unordered pair once. The answer is

$$
z(PQ-WI)+s(L-1)W-sy(P+Q-X-Y)+z s^2y^2\alpha\beta.
$$

Without the exclusions the overlapping segment products sum to $WI$ and must be removed. The $L-1$ adjacent products are $W$ each and require factor one in place of $z$. Excluding the singleton at $a$ subtracts $sy\alpha(zQ+sW/U)$, and the correction at $b$ is symmetric. Both singletons leave a nonempty gap and must be added back once. The first observation thus gives

$$
z\Delta(PQ)=zW\Delta I+sy(\Delta P+\Delta Q).
$$

**Third observation.** Select one residue-zero component at $y$. Subtract the terms where it lies wholly inside an off-path branch. These terms are computable without the interior assignment. Indeed for a connected subset of a branch the unrestricted contribution is $s^{|C|}y^{w(C)}z^{|\partial C|}$ using the boundary in the core. In the complementary forests normalized by this term each still free edge is cut with formal weight $z$ and kept with weight $s$. Forbidding an isolated endpoint thus multiplies by $1-z^r$ where $r$ counts its incident edges still free. The two restrictions multiply because the endpoints are nonadjacent. For these branch subsets, $r$ is the full degree except when the chosen subset meets the first vertex of a branch at that endpoint, in which case it falls by one. All this information is in the pool and the known endpoint pieces.

Divide the remainder by $z^2$ for the two boundary edges along the path. The answer is

$$
AB I-s\alpha B(P/U-1)-s\beta A(Q/V-1)
+s^2\alpha\beta W/(UV).
$$

Indeed each interior interval initially has the two endpoint factors $A,B$. Touching the position next to $a$ changes $A$ to $1-\alpha$, a decrease of $s\alpha$. These intervals sum to $P/U-1$ before the endpoint factors. The other end is symmetric, and the whole interior is counted in both corrections. It follows that

$$
\Delta I=\frac{s\alpha}{AU}\Delta P+\frac{s\beta}{BV}\Delta Q.
$$

## Resolving the ambiguity

If $\Delta P=0$, also $\Delta Q=0$. Otherwise substitute $\Delta Q=-B\Delta P/A$ and $\Delta(PQ)=Q\Delta P+\widehat P\Delta Q$ into the second observation. Using the third and dividing by $\Delta P$ yields

$$
Y=\widehat X+\frac{sy}{z}(A-B).
$$

If masses differ this is impossible. In fact $X$ has degree in $y$ equal to the full mass minus the mass at $b$. Only the longest prefix attains that degree and its multiplier after correction is $B-s\beta=1-\beta\ne0$. The corresponding degree for $Y$ excludes the mass at $a$. Both degrees exceed one, so the correction linear in $y$ cannot reconcile them.

If the endpoint pieces are isomorphic then $A=B$ and $U=V$. The equation gives $Q=\widehat P$, hence $P=\widehat Q$. In all cases the unordered pair of rooted polynomials $W+zP,W+zQ$ is determined. Either recovers the entire weighted core by rooted factorization. Restoring the leaves proves the theorem.
