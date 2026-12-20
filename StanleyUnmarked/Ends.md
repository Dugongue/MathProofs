# Recovering a tree from one end of a central path

These are sufficient results for Stanley's tree chromatic symmetric function conjecture. One identified end determines the opposite end even if none of the latter's branches can be recognized separately. A second result handles a string of degree-two vertices running out of a balanced edge, where the usual two large components at that edge may give no local information. The unrestricted conjecture remains open here.

## Notation and statements

For a tree let $U$ sum over all spanning forests, giving a factor $x_i$ for each component of order $i$. For a rooted tree $X$ let $R_X$ omit the variable of the root component. Give $x_i$ weight $i$, writing $[P]_d$ for weight $d$ and using zero for negative weights. Say that $X$ is identified through $d$ if no other rooted tree of its order has the same $R$ through weight $d$. Explicit families and tests appear below.

The ordinary chromatic symmetric function determines $U$. Inclusion-exclusion on edges whose endpoints share a color gives the power-sum expansion by replacing $x_i$ with $p_i$ and multiplying terms with $r$ components by $(-1)^{n-r}$ on $n$ vertices. This uses that each forest has $n-r$ edges and the power sums indexed by partitions form a basis over the rationals. Two-component terms record the smaller sides of all edge cuts with multiplicity.

**One-end theorem.** Suppose the largest smaller side $b$ occurs just once. Write $a\ge b$ for the two orders at this edge and $c$ for the next largest smaller side, zero if absent. Root each side at its endpoint. It suffices that **either** rooted side of order $u$ be identified through $u-c-1$. There is no identification requirement on the other side.

**Path theorem.** Take a rooted tree $A$ of order $b$ and a rooted tree $C$ of order $h=b-\ell$, joining the roots by a path with $\ell\ge1$ new internal vertices. Assume

$$
h>b/2,\qquad \ell\le k\le h-2
$$

for an integer $k$. Every child branch at either root must have order at most $k$. For $\ell>1$ assume also that no edge has smaller side in $[\ell+1,2\ell-1]$. It suffices that $A$ be identified through $b-k-2$.

Both conclusions distinguish the given unmarked tree from **all** other trees. For example, the first theorem covers joining the center of a star of order $a>b$ to any vertex of any tree of order $b$. In the second theorem take $\ell=1$, $b\ge5$ and $k=b-3$. The end $A$ can be a star rooted at its center. The end $C$ of order $b-1$ is arbitrary provided its root has at least two children. At the balanced edge alone the next smaller side is $b-1$, so the first theorem would only supply weight zero. The path argument supplies weight one, which identifies the star.

## Why one side is enough

A rooted tree $X$ of order $u$ satisfies

$$
U_X=\sum_{j=0}^{u-1}x_{u-j}[R_X]_j,\qquad
R_X=\prod_Y(R_Y+U_Y),
$$

over the child branches $Y$, by keeping or cutting the attachments. Each factor for order $s$ is monic linear in $x_s$, uses only smaller variables elsewhere, and has constant term one. Thus it is irreducible. Its part below weight $s$ is $R_Y$, so unique factorization and induction recover $X$ from $R_X$.

At the unique maximum split every other edge has a side toward that split of order at least $b+1$, so its outward side has order at most $c$. The same holds in every rival with equal $U$. Components larger than $c$ must therefore meet one of the two endpoints. Writing $X,Y$ for the two sides, the part of $U$ of ordinary degree two in variables of index greater than $c$ is

$$
H_X H_Y,\qquad H_X=\sum_{i>c}x_i[R_X]_{|X|-i}.
$$

Indeed the joining edge must be cut to give two such components. Over the field of rational functions in the smaller variables the two linear forms are recovered by factorization. They are normalized by coefficient one on their highest variable. Thus an identified side $Y$ can be matched in a rival, including when the forms agree.

For the remaining side $X$ write $n=|X|+|Y|$. The complete polynomial is

$$
U=U_X U_Y+\sum_{i=0}^{n-2}x_{n-i}[R_X R_Y]_i.
$$

If two possibilities for $X$ differ, let $d\le |X|-1$ be the first differing weight of their rooted polynomials. In the difference of the merged sums the coefficient of $x_{n-d}$ is their nonzero layer difference since $R_Y$ has constant term one and all nonroot variables have index at most $c$. But the difference in the cut terms uses indices at most $\max(|Y|,|X|-d,c)<n-d$. This contradiction proves the one-end theorem. In fact, after identifying a side the same calculation recovers the other side layer by layer.

## Recognizing the path in competing trees

In the path construction the smaller sides above $k$ are exactly $h,h+1,\ldots,b$, each once. The balanced cut divides any rival into two halves. Each of the smaller sides $h,\ldots,b-1$ lies inside one half, away from that cut. Within a half they must be nested, since two disjoint ones would exceed its order.

If the order-$h$ side and a side of order $b-i$, with $1\le i<\ell$, belonged to different halves, cutting their edges would give a forest with component orders

$$
h,\quad b-i,\quad \ell+i.
$$

This term cannot occur in the original tree. With exactly two cuts, the two outer components each have order equal to a side of a single cut. The order $\ell+i$ cannot be outer because it is less than $b$ and excluded by hypothesis. The other two would then be disjoint smaller sides of the indicated orders, whereas those unique sides are nested in the original. Thus all the indicated sides lie in the same half. For $\ell=1$ this is automatic. The successive differences of one vertex force the path with no additional attachments at its internal vertices. The remaining two ends have branch orders at most $k$ as all larger cuts have been accounted for.

## Reading the two ends despite shifts

Call indices greater than $k$ large. A large component meets at least one end root because the internal path has order at most $k$ and all off-path branches have order at most $k$. Define

$$
A_p=\sum_{i>k} x_i[R_A]_{b+p-i},\qquad
C_q=\sum_{i>k} x_i[R_C]_{h+q-i}.
$$

These forms allow $p$ or $q$ consecutive internal vertices to join the corresponding root. Write $W_t$ for the forest polynomial of a path on $t$ vertices, with $W_0=1$. The degree-two part in large variables is precisely

$$
\sum_{p,q\ge0,\ p+q\le\ell} A_p C_q W_{\ell-p-q}.
$$

Indeed both root components must be large and separate. The unclaimed middle vertices form a path with both boundary edges cut when nonempty. With no vertices left between the two components the single separating edge is cut.

We prove that both rooted polynomials agree with the rival through $D=b-k-2$. If not, take the first differing weight $d\le D$ in either end. Write $\alpha,\gamma$ for the differences at that weight at $A,C$, respectively. The constant terms agree so $d\ge1$. Extract the weight-$d$ part **in small variables only** of the difference of the displayed degree-two expressions. Every term with a nonempty middle path cancels, since $W_t$ has positive weight $t$ for $t>0$. All terms with both rooted weights below $d$ cancel as well. We get

$$
0=\alpha\sum_{p=0}^{\ell}x_{b+p-d}x_{h+\ell-p}
 +\gamma\sum_{p=0}^{\ell}x_{b+p}x_{h+\ell-p-d},
$$

omitting a term whenever either index is at most $k$. The first sum has no omissions since $b-d\ge k+2$ and $h>k$. Its largest index is $\max(b+\ell-d,b)$, attained with positive coefficient. In the second sum $p$ runs from zero through $\min(\ell,b-d-k-1)$, since $h+\ell=b$. Its largest index is

$$
b+\min(\ell,b-d-k-1).
$$

This strictly exceeds the largest index of the first sum. Indeed the minimum is at least one and exceeds $\ell-d$ since $d\ge1$ and $b-k-1>\ell$. The coefficient of a monomial with this largest index forces $\gamma=0$ in the polynomial ring on small variables. Then $\alpha=0$, also impossible. Thus the visible layers agree.

The identified end $A$ now matches across the balanced cut. The one-side comparison already proved recovers the entire opposite half, including the internal path and $C$. This proves the path theorem.

## Checking an end locally

For an end of known order $u$, the coefficient of $x_j$ alone in $R$ counts edges with outward side of order $j$, by taking a single cut. Consequently the sum of these coefficients through weight $d$ equals $u-1$ exactly when all child branches have order at most $d$. This also excludes hidden larger branches in any rival. A star at its center is identified at weight one. Any end with branches of orders at most two is identified at weight two, since the number of order-two branches is the coefficient of $x_2$.

Here is a recursive extension. For a product of branch factors of known total order $N$, the same sum equals $N$ when all sizes are visible. The largest variable index $s$ is the largest order and the coefficient of $x_s$ is its multiplicity. If it occurs once, differentiating with respect to $x_s$ removes its entire factor, leaving the other factors through weight $d-s$. If this identifies the remainder of known order $N-s$, formal division by the recovered remainder gives the unique large factor through weight $d\ge s$, hence in full. For example, one arbitrary branch of order $s>2$ with any number of additional branches of orders at most two is identified at weight $s+2$. Thus the recognized end can itself have branches of unrestricted depth.

This proof uses the large-component approach of the [centroid-layer notes](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/), the [central-edge layer](../StanleyTreeMethods/Centroid.md) and [branch differentiation](../StanleyTreeMethods/Derivatives.md).

## A second route when the branches are known without their locations

**Assignment lemma.** At any edge whatsoever, suppose the pooled multiset of rooted branches off its two endpoints is known, without their allocation to the two sides. Together with $U$ this determines the tree with that edge up to reversal. In particular any method recovering the pool at a uniquely recognizable split needs no further conditions on the distribution of sizes or types between the two endpoints.

For a tree $T$ let

$$
J_T=\sum_{S} y^{|S|} z^{\partial S},
$$

over nonempty connected vertex sets, with $\partial S$ counting edges leaving $S$. This polynomial follows from $U$. For each component occurrence of order $i$ in a forest with $r$ components, add $y^i z^{r-1}(1-z)^{n-i-r+1}$. To see why, fix the chosen connected set. Its complement has $\partial S$ tree components before extra cuts and $n-i-\partial S$ freely cuttable edges. Summing over these cuts multiplies $y^i z^{\partial S}$ by $(z+(1-z))^{n-i-\partial S}=1$.

For a rooted tree $X$ let $S_X$ be the sub-sum containing its root. Then

$$
S_X=y\prod_F(z+S_F)
$$

over its child branches. The factor $z+S_F$ is monic in $y$ and reduces modulo $z$ to $y^{|F|}$, since only the full set has zero boundary. Its constant coefficient in $y$ is $z$. Eisenstein at $z$ proves irreducibility over $\mathbb Q(z)$, and unique factorization followed by recursion identifies the rooted tree.

Write $X,Y$ for the two sides at the chosen edge. Connected sets missing both endpoints lie in one pooled branch $F$ and contribute $J_F+(z-1)S_F$ there, accounting for its attachment. Subtract all these known terms from $J_T$. The remainder is

$$
S_X S_Y+z(S_X+S_Y).
$$

Indeed a set meeting both endpoints combines two rooted sets, and one meeting only one endpoint has an extra boundary edge. The product $S_X S_Y=y^2\prod_F(z+S_F)$ is known from the pool. Thus the sum is determined too, and a quadratic recovers the two rooted polynomials as an unordered pair. This argument specializes the connected-set factorization of [Burghart](https://arxiv.org/abs/2302.08394) and the [two-mark method](../StanleyTreeMethods/TwoMarks.md) to an ordinary unmarked polynomial with a known pool.