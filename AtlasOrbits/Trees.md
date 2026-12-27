# Reciprocal moments at a tree centroid

Let $T$ have $n\ge3$ vertices. For each edge record the smaller order in its two-component deletion. Let $b$ be the maximum recorded order and $m$ its multiplicity. Assume $2b<n$. Root $T$ at its unique centroid. The $m$ branches of order $b$ are rooted at their attachment vertices. Let $r$ count their **distinct rooted isomorphism types** and put $h=n-mb$, the order left after removing these branches.

**Theorem.** The ordinary chromatic symmetric function distinguishes $T$ from all finite trees if $b\ge2$ and
$$
 (m-1)b+h>2r(2b-2). \tag{1}
$$
In particular $m\ge4r+1$ suffices independently of branch size, smaller branches and diameter. No hypothesis on the number of types in a competing tree is needed. For $b=1$ the tree is a star and identification follows directly from the edge data.

The proof uses the common leading coefficients of several rational functions. Squaring a polynomial that vanishes on one list of reciprocal branch values prevents cancellation on the other list. A finer criterion below allows the bound to depend on how early individual rooted types can be separated.

We use the centroid perturbation of [Cinna Davis and OpenAI Codex, *Three ways to identify a tree at its centroid*](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) and the rooted connected-set polynomial used there. See also their [repeated branch result](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/repeated-branches/). For example take nine branches, five of one rooted type and four of another, of any common order $b\ge11$, without any other branches. Then (1) holds while $m<b-1$ and the centroid degree is below $b$. The unrestricted question of Stanley remains open here.

## The coefficient comparison

Use the polynomial $U_T$ summing $\prod_C x_{|C|}$ over spanning subforests, with $C$ ranging over their components. The ordinary chromatic symmetric function determines it. Indeed inclusion-exclusion on edges with equal-colored endpoints gives this sum in power sums with signs $(-1)^{n-\#C}$, where $\#C$ denotes the number of components. The two-part terms give all the recorded orders. A vertex minimizing the sum of distances has all branches of size at most $n/2$, by moving one edge. Under $2b<n$ each such branch is strictly smaller than half, making this minimizer unique by the same distance comparison along paths. Away from this vertex branch sizes decrease strictly under proper descent. Thus the largest orders and their multiplicities are as claimed in every competitor.

For any rooted tree $A$, write
$$
 S_A(y,z)=\sum_{C\ni\mathrm{root}} y^{|C|}z^{|\partial C|},
$$
where $C$ runs over connected vertex sets and $\partial C$ is the set of edges with exactly one endpoint in $C$. Then
$$
 S_A=y\prod_D(S_D+z)
$$
over the rooted branches $D$. Every $S_D+z$ is monic in $y$, reduces to $y^{|D|}$ modulo $z$ and has constant term $z$, hence is irreducible by Eisenstein over $\mathbb Q[z]$. Unique factorization and induction recover the entire rooted tree from $S_A$.

Put $s=1-z$. In $U_T$ substitute $x_j=zs^{j-1}$, adding $w$ just to $x_b$. At $w=0$ any nonempty tree gives $z$ by the independent choices of edges. If the root component is instead given weight $y^{|C|}$, the resulting polynomial is
$$
 F(y,w)=S_H(y,z)\prod_{i=1}^m(P_i(y)+w),
 \qquad P_i=S_{A_i}(y,z)+z ,
$$
where $A_i$ are the largest branches and $H$ is the rooted remainder. Indeed every off-root component of order $b$ is an entire largest branch. At zero perturbation the forest remaining after fixing the root component contributes one factor $z$ per outgoing edge.

For a competing tree with the same ordinary invariant denote corresponding quantities by $\widetilde F$ and $Q_i$. Then
$$
 \deg_y(F-\widetilde F)\le b-1. \tag{2}
$$
For $j>b$ differentiate $U_T$ in $x_j$ before substitution. Only the root component can contribute, recovering $[y^j]F$. For $j=b$ the substituted $U_T$ is $zF(s,w)/s+w[y^b]F$. By the recursion $S_D(s,z)=s$, so $F(s,w)=s(1+w)^m$. This gives the remaining coefficient. In particular a single shared largest rooted branch forces equality, since its monic factor of $y$-degree $b$ divides the difference in (2). Setting $w=0$ then finishes by rooted reconstruction.

## Testing an unknown list with a known list

Work over the field $\mathbb Q(z)$ and put $u=1/y$, $a_i=u^bP_i(1/u)$ and $c_i=u^bQ_i(1/u)$. All have constant coefficient one. Write $L=n-b+1$. For each $k\ge1$,
$$
 \sum_i a_i^{-k}-\sum_i c_i^{-k}=O(u^{L-kb}), \tag{3}
$$
using formal order at zero. Indeed $u^n F(1/u,w)$ and its rival agree modulo $u^L$ by (2), and are units with constant coefficient one. Take formal logs. The $w^k$ coefficient in the first log is $(-1)^{k-1}u^{bk}\sum_i a_i^{-k}/k$ since the remainder factor is independent of $w$. This proves (3). The zeroth moments agree exactly.

Let $a$ range over the $r$ distinct polynomials among the $a_i$. Use the polynomial in $X$
$$
 G(X)=\prod_a(1-aX)^2.
$$
Its coefficients have nonnegative $u$-order and it vanishes on every $a_i^{-1}$. Thus (3) yields
$$
 \sum_{j=1}^m \prod_a(1-a/c_j)^2=O(u^{L-2rb}). \tag{4}
$$
Assume there is no shared branch. For every pair $a,c_j$, their difference has order at most $b-2$. Indeed the corresponding difference of unscaled polynomials is nonzero by rooted reconstruction and vanishes at both $y=0$ and $y=s$. Its degree is at least two. There is no cancellation of the first nonzero terms of the squares on the left of (4), since their leading coefficients are squares in the formally real field $\mathbb Q(z)$. Consequently
$$
 L-2rb\le 2\min_j\sum_a\operatorname{ord}_u(c_j-a)\le 2r(b-2).
$$
This contradicts (1), since $L=(m-1)b+h+1$. In fact the same proof works with the weak inequality $(m-1)b+h\ge 2r(2b-2)$.

For a sharper test let $\delta(a,a')=\operatorname{ord}_u(a-a')$ for distinct entries. For each $c_j$ choose $a_*$ of maximum contact order. The ultrametric inequality gives $\operatorname{ord}_u(c_j-a)\le\delta(a_*,a)$ for $a\ne a_*$. Hence identification already follows if
$$
 L>2rb+2\left(b-2+\max_{a_*}\sum_{a\ne a_*}\delta(a_*,a)\right).
$$
All contacts in this last condition come from the given tree alone. The proof gives no contradiction when the unknown branches can have many high contacts and the available coefficient range is short.
