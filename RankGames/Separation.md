# Maximum separation under independent abstract automorphisms

**Theorem.** In every infinite dimension $\kappa$ the [full diameter graph](Support.md) has $2^\kappa$ vertex orbits such that **every vertex of any one is adjacent to every vertex of each other**. Thus the separation after arbitrary independent graph automorphisms is exactly one, the largest possible uniform distance. We make no assumption that these automorphisms preserve the intermediate distances of functions.

We encode a simple graph $R$ on $\kappa$ as a single vertex. Isomorphic graphs give vertices in the same orbit. To handle abstract automorphisms the proof uses only the geometric information in the two endpoint sets.

## A uniform polynomial test

Use the original Hilbert coordinates without the scale factor of [Frames](Frames.md). Put $u=\|x\|^2$ and

$$
B=(u-1)^2+\sum_i x_i^2(x_i-1)^2,
$$

$$
M_R=(u-1/2)^2+\sum_i x_i^2(x_i-1/2)^2+
\sum_{\{i,j\}\notin R,\ i\ne j}x_i^2 x_j^2.
$$

Use each unordered pair once. Let $L_R=B M_R$ and take

$$
p_R(x)=a(1-\exp(-L_R(x))).
$$

The series is entire by absolute majorants. A common positive $a<1/4$ suffices for the Lipschitz bound. Indeed the multilinear estimates in [Frames](Frames.md) give uniform polynomial bounds on the derivative, while $L_R\ge(u-1)^2(u-1/2)^2$. Thus $\exp(-L_R)\|\nabla L_R\|$ is bounded independently of $R$ and $\kappa$.

Its zero set $Z_R$ consists exactly of the basis points and the midpoints for edges of $R$. These are also the only points of approach to zero in the following uniform sense. For every $\epsilon>0$ there is $\eta_\epsilon>0$ independent of dimension and graph such that

$$
p_R(x)<\eta_\epsilon\quad\Longrightarrow\quad d(x,Z_R)<\epsilon .
$$

Otherwise take a sequence of counterexamples with function values tending to zero, varying the graph and dimension freely. On a subsequence either $B$ or $M_R$ tends to zero. In either case write $b=1$ or $1/2$ respectively. Then $u\to b$ and $\sum_i x_i^2(x_i-b)^2\to0$. Outside the indices with $|x_i-b|<b/2$ the squared mass tends to zero. Inside there are boundedly many indices and every retained value approaches $b$ uniformly. Thus their number is eventually $1/b$. In the second case the retained pair must be an edge since otherwise the last sum stays bounded below. This proves the assertion without compactness of a varying unit ball.

## Recovering the graph across a perturbation

Distinct members of $Z_R$ are separated by at least $1/\sqrt2$. All squared distances are multiples of $1/4$ between zero and two. Choose $\epsilon$ with $2\epsilon$ smaller than both the separation and the least positive difference between the square roots of these finitely many multiples. If two configurations can be aligned by an affine isometry to within Hausdorff distance less than $\epsilon$, the unique nearest matching in both directions is a bijection. Paired distances differ by at most $2\epsilon$, hence agree. The basis points are exactly the points that are not midpoints of distinct configuration points, by their individual coordinates. Included midpoints then recover the edges by equality in the triangle inequality and equal distances. This recovers $R$ up to isomorphism.

## Encoding two endpoint sets

Identify the Hilbert space with $H\oplus\mathbb R$ where $H$ already has dimension $\kappa$. Choose $0<2\delta<\eta_\epsilon$ and put

$$
s=p_R(x),\quad T=T_0+\|x\|^2+t^2,\qquad
\Phi(v)=\tfrac12+\frac1{\sqrt\pi}\int_0^v e^{-u^2}\,du ,
$$

$$
q(s,T)=\delta^{-1}\int_s^{2\delta}\Phi(T(\delta-v))\,dv,\qquad
w=(1-se^{-T})q+se^{-T}\cos T,\qquad F_R(x,t)=1-w^2.
$$

Take $T_0$ large, uniformly in the graph and dimension. Symmetry gives $q(0,T)=1$, and $0\le q<1$ on $0<s\le2\delta$. For $s\ge2\delta$ the negative tail satisfies

$$
|q|\le\frac{1}{\delta T}\int_{\delta T}^\infty
\frac{1}{\sqrt\pi}\int_y^\infty e^{-u^2}\,du\,dy
\le\frac{e^{-\delta^2 T^2}}{2\sqrt\pi\,\delta T}.
$$

The last bound follows by exchanging integrals and bounding $u-\delta T$ by $u$. Thus $|w|<1$ for $s>0$, since it is a strict convex combination with a term of absolute value below one. The zero set is **exactly** $Z_R\times\mathbb R$.

These functions are entire. For the parameter integral substitute $v=s+(2\delta-s)r$ and integrate the power series on $0\le r\le1$ using the uniform absolute majorants on each bounded ball. Differentiating gives

$$
|\partial_s q|\le1/\delta,\qquad
|\partial_T q|\le1/(\delta\sqrt\pi\, T^2).
$$

For the second inequality integrate $|\delta-v|\exp(-T^2(\delta-v)^2)/\sqrt\pi$ over the real line and divide by $\delta$. Since $\|\nabla T\|\le2\sqrt T$ and $s$ is 1-Lipschitz, these bounds and exponential damping give one finite Lipschitz bound for all $F_R$. Replace every input by the input divided by a common sufficiently large constant. This gives graph vertices. We work below in the original units, which conjugates affine isometries to affine isometries and keeps the common Lipschitz bound finite.

## Why the one-set detects displacement

Put $W_R=\{F_R=1\}$. On $s\ge2\delta$ at $\cos T=\pm1$ the oscillating term in $w$ dominates the displayed tail for large $T$, since $2\delta e^{-T}$ decays more slowly. Two consequences of this sign change will be used.

1. A line parallel to the added coordinate at base distance at least $\epsilon$ from $Z_R$ meets $W_R$. Any line with unbounded base projection also meets $W_R$. In the first case $s\ge2\delta$ along the line. In the second this holds eventually on a ray since $Z_R$ is bounded. Successive opposite cosine extrema and continuity give the intersection.
2. Along points tending to infinity whose base distance is at least $2\epsilon$, the distance to $W_R$ tends to zero. Moving radially outward to two successive opposite extrema costs at most $2\pi$ in $T$, thus a distance tending to zero. Throughout this segment the base stays at least $\epsilon$ away.

By [Support](Support.md) an abstract automorphism moves the two endpoint sets by one affine isometry, with a possible exchange. Suppose independently transformed vertices have uniform distance strictly below one. If their endpoint orientations agree, each transformed zero cylinder avoids the other transformed one-set. The first property forces the two cylinder directions to be parallel. In the quotient by their common line direction the same property makes the two base configurations mutually within $\epsilon$. The matching argument recovers isomorphism. More precisely each point has a partner at distance strictly below $\epsilon$, which suffices even if the supremum of these distances equals $\epsilon$.

If the orientations disagree, take a ray perpendicular to both cylinder directions. Its projections in the original two coordinate systems escape both bounded configurations. By the second property the two transported original one-sets have points at distances tending to zero. These points now have opposite endpoint values. The Lipschitz bound on the transformed vertices forces uniform distance one, a contradiction.

Finally isomorphic graphs give orthogonally equivalent functions by coordinate permutation. There are $2^\kappa$ isomorphism types of simple graphs on $\kappa$. For detail, color an initial ordinal of size $\kappa$ by an arbitrary subset. Replace each ordered comparison $i<j$ by a fresh length-three path from $i$ to $j$. Attach two leaves to its first interior point and three to its second. Attach four or five leaves to each original vertex according to its color. Deleting the degree-one vertices leaves original vertices of infinite degree and interior vertices of degree two. The original leaf counts give directions and colors. An isomorphism would preserve the well-order, whose only automorphism is the identity. The upper bound on the number of functions follows from values on a dense set of size $\kappa$. This completes both counts.
