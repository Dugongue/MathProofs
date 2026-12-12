# The five-term radical exponent reduces to finitely many curves

Let $a_1+\cdots+a_5=0$ with relatively prime integer entries and no nonempty proper vanishing subsum. Put $H=\max_i |a_i|$, $R=\operatorname{rad}(\prod_i a_i)$ and let $Q_5$ be the limsup of $\log H/\log R$ as $H$ tends to infinity. The [Browkin–Brzeziński conjecture](https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/improved-lower-bounds-for-strong-nconjectures/881532D8B69924BBFA5C76A32A52063A) predicts $Q_5=5$. Their lower bound gives $Q_5\ge5$.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Then $Q_5$ is rational and

$$
5\le Q_5\le6.
$$

There is an algorithm producing finitely many geometrically integral curves over $\mathbb Q$ in the zero-sum hyperplane, each spanning it. Write $e$ for the degree of such a curve, $g$ for its geometric genus, and $s$ for the number of distinct geometric points on its normalization above the coordinate hyperplanes. One has the exact formula

$$
Q_5=\max\left(\{5\}\ \cup\
\left\{\frac{e}{2g-2+s}:\ g\le1,\ \#\widetilde C(\mathbb Q)=\infty\right\}\right),
$$

where $C$ ranges over the output. The algorithm may restrict the list to $e>5(2g-2+s)$. Thus any failure of the predicted exponent is witnessed on one rational curve or one positive-rank genus-one curve with a rational point. Conversely every such witness disproves the predicted exponent.

This is a written reduction. It does not determine which curves the algorithm produces, or decide rational solubility and positive rank for the genus-one cases. The key step is a surface estimate with exponent $3+\varepsilon$ away from curves. The threefold estimate by itself would leave arbitrary exceptional surfaces.

## Setup

Identify the zero-sum hyperplane with $\mathbb P^3$. The union of its five coordinate planes is a reduced normal crossings divisor of class $5H_0$, with $H_0$ the hyperplane class. Discard all proper subsum hyperplanes throughout. Write $h=\log H$.

For any geometrically integral positive-dimensional stratum $V$ over $\mathbb Q$ take a smooth projective resolution $\pi:X\to V$ with reduced inverse image $D$ of the coordinate boundary a normal crossings divisor. Put $A=\pi^*H_0$ and $L=K_X+D$. The bundle $A$ is big. For rational points lifting through the isomorphism locus Theorem A gives, off a computable proper closed subset,

$$
h_L\le \log R+\eta h+O(1) . \tag{1}
$$

Indeed use degree one, a positive rational tolerance $\eta$, and exclude finitely many primes so the morphism and boundary pullback extend over the localized integers. At a remaining prime each contact maps to a zero coordinate in primitive reduction. The truncated count charges that prime only once. The discriminant term is zero. The constants are allowed to depend on the stratum.

If a tuple of global sections of $L^{\otimes k}$ represents the original projective point generically, then

$$
h\le k h_L+O(1) \tag{2}
$$

off its common zero locus, by the height bound for a linear system. For example, resolve its base ideal and subtract the height of the effective fixed divisor, which is bounded below off the support. We will exhibit the sections and their common zero loci algebraically.

## A logarithmic determinant on a surface

On a resolved surface write $f_i=a_i/a_5$ in the function field, including $f_5=1$. These functions are units outside $D$. Their logarithmic differentials span the cotangent space generically because the ratios generate the function field. Choose two independent ones $\alpha_1,\alpha_2$, let $W=\alpha_1\wedge\alpha_2$ be a nonzero section of $L$, and write $\partial_1,\partial_2$ for the dual rational derivations.

Suppose first the surface spans $\mathbb P^3$. The three rows $f,\partial_1 f,\partial_2 f$ have rank three over the function field, as seen by using the constant coordinate and the two chosen coordinates. Some second derivative row $\partial_i\partial_j f$ increases the rank to four. Indeed otherwise the row space is stable under both derivations. Put a basis matrix of this space in reduced row echelon form over the function field. Each derivative of a basis row belongs to the space and vanishes in the pivot positions, so it is zero. The basis is constant, as the common constants of the two derivations are $\mathbb Q$ by geometric integrality and characteristic zero. This contradicts the dimension four of the constant linear span of the coordinate functions.

Take those four rows and divide column $\ell$ by $f_\ell$. The cofactor vector of this $4\times5$ matrix represents $[f_1:\cdots:f_5]$, since its kernel is spanned by $f$ by the zero-sum relation. Each signed minor, multiplied by $W^3$, is a regular section of $L^{\otimes3}$.

To verify regularity write $W=w\omega$ in a local logarithmic volume frame. Then $v_i=w\partial_i$ are regular logarithmic vector fields, by the adjugate formula. Replace the last row by $(v_i v_j f_\ell/f_\ell)_\ell$. This multiplies the determinant by $w^2$, since the remaining term is a multiple of the first derivative row for $j$. The new last row is regular because logarithmic vector fields preserve the regularity of logarithmic derivatives of functions supported on the boundary. More explicitly $v_i v_j f/f=v_i(v_j f/f)+(v_i f/f)(v_j f/f)$. Each two-column minor of the first derivative rows is

$$
\frac{d\log f_k\wedge d\log f_\ell}{W},
$$

so multiplication by one further $w$ clears all remaining denominators by expansion in these two rows. This proves (2) for $k=3$.

## Lower ranks and the curve bound

On any positive-dimensional stratum let $r$ be the dimension over $\mathbb Q$ of the span of the five functions. For $r\le3$ choose $r$ of them as a basis. Each other function is a linear combination of some basis functions with nonzero coefficients. Join basis elements occurring together in such a combination. This graph is connected. Otherwise partition the terms according to their connected components. The zero sum splits into proper vanishing subsums by linear independence.

If some combination uses the whole basis, it gives a minimal relation of $r+1$ terms. The same cofactor calculation, now dividing each cofactor by the corresponding nonzero relation coefficient, recovers these coordinates, and constant linear combinations recover the rest. On a surface $r=3$ in this case and only the two first derivative rows are needed. The participating ratios generate the function field, so the rank is three, and the wedge calculation gives $k=1$.

On a curve choose any nonzero logarithmic differential $W=d\log f_j$ and let $\partial$ be its dual. Use rows of orders $0,\ldots,r-1$ under $\partial$. Their rank is $r$ by the characteristic-zero Wronskian criterion. To recall the argument, divide independent functions by the first and use the product rule to reduce the determinant to the Wronskian of the derivatives of the remaining ratios. These derivatives are independent over the constants, since a constant linear combination with zero derivative would give a dependence among the original functions. Induct on $r$. Locally write $W=w\omega$ as before. Replacing order $j$ by $(w\partial)^j$ is triangular with diagonal $w^j$, and all normalized entries are then regular. Thus $k=\binom r2$. This also covers $r=4$ on curves by the full zero-sum relation.

The remaining possibility is $r=3$ with no combination using the whole basis. The connected graph contains a tree of two edges. Each edge comes from a three-term minimal relation. One first derivative row suffices to recover the corresponding projective pair by cofactors, choosing a derivative nonzero on their nonconstant ratio. Multiplication by $W$ clears its poles in either dimension. If the two pairs in order are represented by $(u,v)$ and $(w,z)$, the three basis coordinates are represented by $(uw,vw,vz)$, giving $k=2$. Rank one would give a point.

Consequently every surface has (2) with $k\le3$. Every curve has

$$
0< e\le k\deg L = k(2g-2+s),\qquad
k\le6,
$$

with $k\le3$ unless the curve spans $\mathbb P^3$. Here we subtract the common base divisor of the representing sections on the normalization. In particular the logarithmic degree is positive.

## A finite computation of the candidate curves

On the original threefold $L=H_0$, so (1) gives exponent $1/(1-\eta)$. Pass to the components of the exceptional set. On every surface (1) and (2) give exponent at most $3/(1-3\eta)$ outside a further proper closed subset. Taking $\eta=1/20$ in both steps makes both exponents strictly less than five. Include the images of the base loci and the complements of the open sets of resolution. Components irreducible over $\mathbb Q$ but geometrically reducible contribute rational points only on intersections of conjugate components, of smaller dimension. Discard components in the excluded hyperplanes.

These operations are effective by characteristic-zero resolution and polynomial elimination. Height presentations required in Theorem A can be produced by twisting line bundles by sufficiently high powers of a projective embedding and computing generating sections. The determinant sections above are rational expressions on explicit charts, so one may exclude the complement of any computed nonempty open on which they represent the original point. This gives a finite list of curves over $\mathbb Q$, along with finitely many points. Degrees, genera and reduced boundary degrees are computable by normalization and intersection.

For each curve, heights on its normalization for divisors of degrees $2g-2+s$ and $e$ satisfy

$$
h_L=\frac{2g-2+s}{e}h+o(h)
$$

as $h\to\infty$. This follows by bounding a degree-zero height in both directions by an arbitrarily small positive multiple of an ample height, up to a constant, using positivity of degree on curves. Apply (1) with arbitrarily small $\eta$ on this fixed curve. Each exceptional set is finite, so the curve contributes limsup at most $e/(2g-2+s)$. Faltings removes curves of genus at least two. This proves the upper bound and justifies the pruning of the list.

## Every retained slope with infinitely many rational points occurs

On a genus-one normalization with infinitely many rational points, the height of the reduced boundary is $(s/e)h+o(h)$. Outside finitely many primes, every prime counted by $R$ is a contact with that boundary by properness and the reduced pullback description. The untruncated boundary height dominates this truncated count up to a constant. Thus $\log R\le(s/e)h+o(h)$, giving the reverse bound along any sequence of increasing height.

On a genus-zero normalization with a rational point use a rational parametrization by $\mathbb P^1$. Let $G(U,V)$ be a primitive squarefree binary form of degree $s$ cutting out the marks. At coprime parameters $(u,v)$ put $T=\max(|u|,|v|)$. We have $h=e\log T+O(1)$ and $R\ll\operatorname{rad}(G(u,v))$ away from the marks, by good reduction outside a finite set.

If all marks are rational send two to $0,\infty$ and take $(u,v)=(2^k,1)$. The other $s-2$ linear factors give $R\ll T^{s-2}$. Otherwise choose an irrational finite mark and a prime $p$ at which it has a realization $\alpha\in\mathbb Z_p$, using a completely split prime of a splitting field outside the bad primes. For each $k$, pigeonhole pairs of integers in $[0,\lceil p^{k/2}\rceil]^2$ by the residue of $u-\alpha v$ modulo $p^k$. Subtract a colliding pair and divide by its positive common factor $b$. The resulting primitive pair satisfies

$$
T\le \lceil p^{k/2}\rceil/b,\qquad
v_p(u-\alpha v)\ge k-v_p(b)\ge 2\log_p T-O(1).
$$

These heights tend to infinity since $b\le \lceil p^{k/2}\rceil$ and $\alpha$ is irrational. The factor $U-\alpha V$ divides $G$ over $\mathbb Z_p$, so $p^{v_p(G(u,v))}\gg T^2$. Counting $p$ just once gives

$$
\operatorname{rad}(G(u,v))\le p\,|G(u,v)|\,p^{-v_p(G(u,v))}\ll T^{s-2}.
$$

Omit finitely many parameter values mapping into the boundary, singular points or proper subsum hyperplanes. We obtain the required lower slope $e/(s-2)$. Together with the classical lower bound five this proves the formula.
