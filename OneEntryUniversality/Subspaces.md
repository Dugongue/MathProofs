# Projective schemes as all optimal subspaces of a tensor pencil

We give a geometric form of universality. Its witnesses are the subspaces in the one-row border-rank formula. We prescribe the entire scheme of those witnesses, with its determinantal equations. No assertion identifying it with the space of all decompositions or degenerations is needed.

## A rank formula over arbitrary fields

Let $A$ have dimension $n$, and let $(g_i,h_i)$ for $1\le i\le m$ be pairs of independent vectors. Define

$$
T=\sum_{i=1}^m (g_i\otimes f_i+h_i\otimes z)\otimes c_i
$$

using bases $(f_1,\ldots,f_m,z)$ and $(c_1,\ldots,c_m)$. In the Grassmannian of rank-$q$ quotients $\pi:A\to Q$, let $D_q$ be the closed subscheme defined by $\pi(g_i)\wedge\pi(h_i)=0$ for every $i$. Over a field, these equations say that $\ker\pi$ meets each plane $\langle g_i,h_i\rangle$ nontrivially. Write $q_*$ for the largest $q$ with a geometric point. Then geometric border rank equals

$$
\underline R(T)=m+n-q_*.
$$

Over the reals, Euclidean border rank obeys the same formula using real points. We include the argument, following Section 5 of *Constant-factor hardness of complex tensor border rank*.

For the upper bound take $W=\ker\pi$ for a maximizing quotient. If $h_i+\lambda_i g_i\in W$, use the simple matrix $g_i\otimes(f_i-\lambda_i z)$ and correct by $(h_i+\lambda_i g_i)\otimes z$. Otherwise $g_i\in W$, and use

$$
(g_i+t h_i)\otimes(f_i+t^{-1}z)-t^{-1}g_i\otimes z
=g_i\otimes f_i+h_i\otimes z+t h_i\otimes f_i.
$$

All corrections together cost at most $\dim W$ terms by expanding in a basis of $W$. This degeneration is defined over the field of the quotient. It is exact whenever every pair has $\pi(g_i)\ne0$ or $\pi(g_i)=\pi(h_i)=0$.

For the lower bound work over an algebraic closure, or over $\mathbb R$ for the Euclidean claim. Choose $u\in A^\vee$ nonzero on all $g_i$. For a variable tensor write its contraction at $y$ as a square top matrix $B(y)$ and last row $b(y)$. On the open set where $B(u)$ is invertible put

$$
M(y)=B(u)^{-1}B(y),\qquad w(y)=b(y)-b(u)M(y).
$$

The rank of the contraction gives the lower bound $m$. Suppose the border rank is $s=m+k$ with $0\le k<n$. On sums of $s$ simple terms whose first factors are nonzero at $u$, normalizing their values at $u$ to one and applying the displayed row operations gives

$$
M(y)=P D(y) H,\quad w(y)=pD(y)H,\quad PH=I_m,\quad pH=0,
$$

with $D$ diagonal of size $s$ and $D(u)=I_s$. Since $K=I_s-HP$ has rank $k$, the map $y\mapsto pD(y)K$ has kernel containing an $(n-k)$-plane $L$. On $L$ the identity

$$
w(y)M(t)=pD(y)(I_s-K)D(t)H=w(t)M(y)
$$

holds for all $y,t\in L$. This existence condition is closed on the invertible open set. Indeed vanishing of the restricted bilinear difference is closed on its product with the Grassmannian, and projection is proper. In the real case use compactness of the real Grassmannian. The nonvanishing restrictions on the first factors are dense in the space of summands, so the condition holds on the border-rank locus in that open set. For our tensor the $i$th skew difference is

$$
\frac{y(h_i)t(g_i)-t(h_i)y(g_i)}{u(g_i)}.
$$

Thus $A\to L^\vee$ is in $D_{n-k}$, as required. In particular the determinantal equations defining $D_q$ are precisely the equations from this lower-bound test.

## Entire projective schemes with four ones per slice

**Theorem.** Given any closed subscheme $X$ of a projective space over $\mathbb Z$ specified by finitely many homogeneous equations, there is such a binary tensor with $n=2d$ for some $d\ge2$, with at most four ones in each third-direction slice, for which

$$
D_2\simeq X,\qquad D_q=\varnothing\quad(q>2).
$$

These statements hold over $\mathbb Z$ and commute with base change. Over a field $F$ the geometric border rank is $m+2d-2$ if $X(\overline F)$ is nonempty, and $m+2d-1$ otherwise. The analogous Euclidean rank test uses $X(\mathbb R)$. If a point over a chosen field is given, one can order the pairs so that ordinary rank also attains $m+2d-2$ over that field.

**Proof.** Choose a Veronese degree at least one and at least the degrees of all generators. In the new coordinates the Veronese image has the binomial equations $a_i a_l=a_j a_k$ for equal products of monomials. These generate the kernel over $\mathbb Z$ since any two groupings of a common multiset into equal-size groups are connected by exchanges between two groups. Multiply each original equation by all monomials raising it to the chosen degree. The resulting linear equations cut out the desired subscheme on the image, as may be checked after inverting each pure-power coordinate.

After adding auxiliary coordinates we can require each linear equation to be the vanishing of a sum of at most three distinct coordinates. Introduce negatives by $a+b=0$, copies by two negations and sums by $a+b+c=0$ followed by a negation. Use distinct copies for repeated inputs and doubling and addition for integer coefficients. Each new coordinate is uniquely determined and the resulting graph is a linear embedding of the ambient projective space before the final equations are imposed. A coordinate forced to zero can ensure $d\ge2$. No polynomial bound in a compressed encoding of the initial homogeneous system is asserted.

Take a basis $v_1,\ldots,v_d,w_1,\ldots,w_d$ of $A$. For every $i<j$ use the three pairs

$$
(v_i,v_j),\qquad (w_i,w_j),\qquad (v_i+w_i,v_j+w_j).
$$

The first two groups imply that every quotient over a field has dimension at most two. In rank two some images of $v_i,w_j$ form a basis on an open neighborhood of each point. In that basis the images of the two lists have the respective forms $(a_k,0)$ and $(0,b_k)$, with $a_i=b_j=1$. The third group forces $a_i b_j=a_j b_i$, so $b_i$ is a unit. This also holds if $i=j$ directly. Consequently the opens where $v_i,w_i$ map to a basis cover the scheme. In that basis the equations give $a_i=b_i=1$ and $a_k=b_k$ for every $k$, even over nonreduced rings. The transition maps are exactly projective coordinate changes. The scheme so far is $\mathbb P^{d-1}_{\mathbb Z}$.

For each binomial use $(v_i+w_j,v_k+w_l)$, omitting identical vectors. For each linear sum supported on $S$ use $(\sum_{k\in S}v_k,w_j)$ for every $j$. On the open normalized at $i$, the determinants are the binomials and the linear sums times $a_j$, with $a_i=1$. This proves equality of ideals on the covering opens. All pairs are independent over every field and have at most four ones in total. Every rank-one quotient satisfies the wedge equations, giving the stated rank dichotomy. At a prescribed point put a vector with nonzero image first whenever possible. The upper bound then uses exact corrections throughout. This proves the theorem.

The same construction works over any field for targets defined there if arbitrary scalar entries are allowed, by retaining their original linear forms. A fixed finite binary array cannot encode uncountably many mutually nonisomorphic complex projective schemes.

## Ordinary rank and the open torus

Over any field $F$ there is an exact companion formula

$$
R_F(T)=m+\min_{\lambda\in F^m}\dim_F\langle h_i-\lambda_i g_i:1\le i\le m\rangle.
$$

The simple remainders $g_i\otimes(f_i+\lambda_i z)$ and a basis of the correction space give the upper bound. For the reverse inequality take a decomposition of length $m+k$. The $m$ top rows $g_i\otimes c_i$ are linearly independent. Hence we can select $m$ terms whose second factors project to a basis modulo $z$. Quotient $A$ by the span of the first factors of the other $k$ terms. In this quotient the last row is a scalar combination of the top rows, since on the selected second factors the last coordinate is a fixed linear combination of the first $m$ coordinates. Comparing coefficients of $c_i$ gives $\pi(h_i)=\lambda_i\pi(g_i)$ for all $i$. This proves the formula.

In the projective construction include both orders $(v_i,v_j)$ and $(v_j,v_i)$ for every $i<j$. In each linear equation pair place $w_j$ first. These choices preserve the scheme $D_2$ and the support bound, with $m$ now counting the enlarged list. Ordinary rank is $m+2d-2$ exactly when $X$ has an $F$-point at which **all coordinates in the final presentation** are nonzero. Indeed, equality gives a two-dimensional quotient satisfying the scalar equations by the formula and the exclusion of larger quotients. If one $v_i$ vanishes there, the equations force all $v_j$ to vanish, which is impossible. Conversely at such a point every first vector of a pair has nonzero image, so all corrections are finite. Over an infinite field, ordinary rank is exactly one greater when that open set has no $F$-point. A linear functional nonzero on every $g_i$ gives a one-dimensional quotient satisfying all scalar equations.

## A constant approximation gap with prescribed optimal geometry

Fix such an $X$ and a complex point, and order the pairs as above. Set $b=m_X+2d-2$ for this fixed arrangement. For any nonempty simple graph $G$ with $e$ edges and no isolated vertices replace each vertex by two independent twins, replacing each edge by the complete bipartite graph between its twin pairs. For every resulting edge $ij$ include the pair $(e_i+e_j,e_j)$ in a new coordinate space. Take $L$ independent copies of this arrangement and the single arrangement for $X$ on disjoint first-mode coordinates. Use fresh column labels for all pairs and **one shared row** $z$ in the formula for $T$.

**Corollary.** The ordinary and complex border ranks both equal

$$
b+L(4e+2\tau(G)).
$$

The entire scheme $D_{q_*}$ over $\mathbb C$ is a disjoint union of $N(G)^L$ copies of $X_{\mathbb C}$, where $N(G)$ counts maximum independent sets of $G$. This family still gives NP-hardness of distinguishing $R\le r$ from $\underline R>(470/469)r$.

**Proof.** In a graph block the images of a basis subset forming a quotient basis must correspond to an independent set. The largest such size is $2\alpha(G)$, and attaining it means selecting both twins of each vertex of a maximum independent set. In the chart of that basis, every omitted vertex has a selected neighbor, so its images must be dependent with each of the two distinct basis images of that neighbor. This forces zero by linear equations. The chart is therefore one reduced point. Distinct basis choices give disjoint charts. The selected coordinate quotient satisfies the exact-correction criterion. In the combined arrangement each block spans at most its individual maximum dimension. Equality of the total dimension forces equality in every block and a direct sum of the spans over fields. On each corresponding basis open over general rings, the same linear vanishing forces omitted graph coordinates to zero. In the projective block each $v_k$ is a multiple of the selected $v_i$, and likewise for $w_k,w_i$, by their wedge equations in the full basis. Hence there are no additional cross-block parameters, including infinitesimal ones. This proves the product description and the formula by the rank test. The argument needs no direct-sum conjecture for tensor rank.

Use the maximum-degree-four vertex-cover gap of [Chlebík and Chlebíková, Theorem 17 and Corollary 18](https://pure.port.ac.uk/ws/portalfiles/portal/1887750/3DM_JOURNAL_revision_old.pdf#page=24) as in *Constant-factor hardness of complex tensor border rank*. The promises are $\tau(G)\le K$ and $\tau(G)>(53/52)K$. Isolated vertices can be removed. Edgeless graphs or $e>4K$ are decided immediately and can be replaced by a fixed positive or negative promised instance, respectively. For example use a single edge or a triangle with $K=1$. Thus $K\ge1$ and $e\le4K$. Choose the fixed integer $L\ge26b$ and put $r=b+L(4e+2K)$. In the positive case the rank is at most $r$. In the negative case the excess is greater than $LK/26$, while $r\le(18+1/26)LK=469LK/26$. This gives the asserted ratio. The threshold is supplied and need not equal the largest flattening rank.

[Overview and companion proofs](README.md)
