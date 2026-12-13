# All low-genus stable maps and all entire curves on one smooth hypersurface

*Research note in characteristic zero. The written arguments await independent review. No claim of priority is made.*

## 1. Result

Let $S\subset\mathbf P^q$ be a projective scheme over a characteristic-zero field $k$. Choose $N\ge 5$ with $N>q+\dim S$ and include this space linearly in $\mathbf P^N$. Fix any integer $g_0\ge1$.

**Theorem.** In every sufficiently large degree there is a smooth hypersurface $H\subset\mathbf P^N$ over $k$ containing $S$ such that

$$
 \overline{\mathcal M}_{g,n}(S,e)
 \ \xrightarrow{\ \sim\ }\
 \overline{\mathcal M}_{g,n}(H,e)
 \qquad (0\le g\le g_0,\ n\ge0,\ e\ge1).
$$

These are the classical stacks, including the full structure over nonreduced bases. One hypersurface works for all the indicated degrees and markings simultaneously. Even for curves of arbitrary genus, a nonconstant map to $H$ from a connected nodal family factors through $S$ near any base point at which at least one component maps nonconstantly and **each nonconstant component has reduced image of geometric genus at most $g_0$**. The genera and degrees of covers of those images may be arbitrarily large.

For every embedding of $k$ into $\mathbf C$, every nonconstant holomorphic map $\mathbf C\to H(\mathbf C)$ also factors through $S$. Thus for an arbitrary complex projective scheme, the inclusion induces equality of the sets of nonconstant entire curves. In particular, the reduced complex spaces underlying $H$ and $S$ are Brody hyperbolic simultaneously.

For example, take $S=W\times\mathbf P^1$ in a Segre embedding, with arbitrary projective $W$. The union of the images of nonconstant entire curves on $H$ is **exactly** $W(\mathbf C)\times\mathbf P^1(\mathbf C)$, since these points are all on the ruling lines. If $W$ has no rational curves, the entire genus-zero tower in degree $e$ is
$$
 W\times\overline{\mathcal M}_{0,n}(\mathbf P^1,e).
$$
Indeed every geometric component projects constantly to $W$, and the projection descends to the base by properness and the universal equality $\pi_*\mathcal O=\mathcal O$ for families of connected nodal curves. These two examples concern, respectively, the point set swept out by entire maps and the scheme structure of the classical algebraic mapping problem.

The proof combines the Wronskian and forest argument of [2] with descent of relations from arbitrary covers and a first nonzero coefficient calculation in families. Cartan's second main theorem supplies the entire-curve counterpart. The image confinement argument in [2] already handles geometric rational and elliptic curves. The extra issue for classical stacks is that even a family supported on $S$ can a priori move in nilpotent normal directions.

## 2. Choosing the equation

Choose $a\ge1$ so that $V=H^0(\mathbf P^N,\mathcal I_S(a))$ generates the twisted ideal sheaf. Fix a basis $G_1,\ldots,G_r$ and choose $m\ge r+5N+2$. Set
$$
 A=m^2(a+3)+a+2,\qquad B=3m^2+2,
 \qquad D>NA+NB\max(g_0-1,0).
$$
The equation has degree $D+a$ and is
$$
 F=\sum_{i=1}^m F_i L_i^D,\qquad
 F_i=\sum_{j=1}^r c_{ij}G_j .
$$
We impose the following conditions.

1. Every $N+1$ of the linear forms $L_i$ are independent.
2. For every forest of $2N-1$ edges on these indices, no line has nonzero restrictions of all the forms at used vertices and proportional restrictions across each edge.
3. Every $r$ rows of $(c_{ij})$ are independent, and $H=V(F)$ is smooth.

For the second condition fix a line and root each tree. Restrictions of the linear forms to the line vary independently among binary linear forms. Each nonroot must be a nonzero multiple of its parent's nonzero restriction, giving one condition per edge. Lines vary in dimension $2N-2$, so the closure of this bad incidence projects into a proper closed subset after taking closure. There are finitely many forests. Fix linear forms satisfying the first two conditions. Off $S$ the varying $F_i$ give a basepoint-free system, so Bertini gives smoothness there. At a point of $S$ some $L_i$ is nonzero, and varying $F_i$ supplies at least $N-q>\dim S$ independent normal derivatives using the new coordinates. Smoothness follows by dimension count. These finitely many open conditions have a simultaneous solution over the infinite field $k$. Their geometric exclusions persist after field extensions.

## 3. A bound on arbitrary relations on a curve

Work over any algebraically closed extension. Let $Y$ be an integral curve of degree $e>0$ in $\mathbf P^N$, with normalization $C$ of genus $g$ and map $\gamma:C\to\mathbf P^N$. Put $l_i=\gamma^*L_i$ and $g_+=\max(g-1,0)$. Suppose $w_1,\ldots,w_r$ are sections of one line bundle of degree $M=ae+2g$ on $C$, not all zero, and
$$
 \sum_{i=1}^m f_i l_i^D=0,\qquad
 f_i=\sum_j c_{ij}w_j . \tag{1}
$$
We claim that
$$
 (D-NA)e\le NB g_+. \tag{2}
$$

At most $r-1$ of the $f_i$ vanish identically, and at most $N$ of the $l_i$ do. Join two surviving indices if they occur in a common minimal linear dependence of the nonzero terms over the constant field. No vertex is isolated since each term lies in the span of the others. There are more than $4N$ vertices, so take $2N-1$ edges of a spanning forest.

For each edge choose a minimal dependence of size $s$ containing it. Subtract the common zero divisor of its terms. The resulting sections $T_i$ of one line bundle of degree $b$ have no common zero. If $n_i$ counts their distinct zeros then
$$
 b\le(s-2)\sum_i n_i+(s-1)(s-2)(g-1).
$$
Indeed, any $s-1$ terms form a basis of the span. Their Wronskian has degree $(s-1)b+(s-1)(s-2)(g-1)$ and is nonzero by characteristic zero, as is seen by choosing distinct leading orders in a local parameter and using the Vandermonde determinant. The degree follows by the triangular change of rows under a change of parameter or local frame. At any point omit a term nonzero there. The remaining terms of orders $v_i$ contribute at least $\sum_i\max(0,v_i-s+2)$ to the order of the Wronskian. The choice of basis changes it by a nonzero constant. Summing proves the inequality, including the proportional case $s=2$ where $b=0$.

Each $n_i\le M+e$. The ratio of two terms of the dependence has pole degree at most $b$, and that of the sections $f_j/f_i$ has pole degree at most $M$. Hence on each retained edge
$$
 D\deg(l_i/l_j)\le b+M
 \le m^2(M+e)+m^2 g_++M\le Ae+Bg_+,
$$
using $M\le(a+2)e+2g_+$.

Represent each ratio by $u/v$ from a basepoint-free pair of sections of a line bundle of its degree, allowing constant pairs. The rows $vL_i-uL_j$ annihilate the generic point of $\gamma$ and have rank $N$ over the function field. Otherwise the projective kernel contains a line through that point, violating condition 2 since the used linear forms do not vanish there. Choose $N$ independent rows. Their signed maximal minors give the coordinates of $\gamma$ generically, as sections of the tensor product of the row bundles. Removing their common zeros gives the same morphism on the proper smooth curve. Thus $e$ is at most the sum of the corresponding $N$ ratio degrees. This gives (2), which excludes (1) when $g\le g_0$.

## 4. Descent from covers and formal factorization

Suppose a finite cover $\rho:C'\to C$ from a smooth integral projective curve admits a nonzero tuple of sections $u_j$ of $\rho^*\gamma^*\mathcal O(a)$ satisfying
$$
 \sum_{i,j} c_{ij} u_j\,\rho^*l_i^D=0. \tag{3}
$$
Let $E$ be the subsheaf of $\rho_*\rho^*\gamma^*\mathcal O(a)$ generated by these sections. It is a vector bundle of positive rank $b'$. Twisting it by the inverse of any line bundle of degree $ae+1$ leaves no sections by the projection formula and negative degree upstairs. Riemann–Roch yields $\deg E\le b'(ae+g)$. For a line bundle $T$ of degree $ae+2g$ this gives $\chi(E^\vee\otimes T)\ge b'$. Choose a nonzero map $E\to T$. Its values $w_j$ on the generators are not all zero and satisfy (1), since (3) holds in $E\otimes\gamma^*\mathcal O(D)$ by the projection formula. Consequently (3) too is impossible for $g\le g_0$.

Now consider a map from a proper flat finitely presented family of connected nodal curves to $H$. At the chosen base point work over a Noetherian local ring $(R,\mathfrak m)$ first. If the pulled-back $G_j$ do not all vanish to every order over the special fibre, choose the first nonzero layer modulo $\mathfrak m^{p+1}$, $p\ge0$. Flatness identifies this layer of the pulled-back line bundle with its special fibre tensored with $\mathfrak m^p/\mathfrak m^{p+1}$. Extend to a geometric residue field and choose a linear functional on the second factor keeping some section nonzero. The equation of $H$ now yields (3) on the geometric special fibre, with $l_i$ interpreted by pullback. On a contracted component all the sections are constant, so vanishing on every nonconstant component would propagate over the connected reduced curve. Normalize a nonconstant component with a nonzero section. Its map factors through a finite cover of the normalization of its reduced image. This contradicts Section 3 and the descent argument.

All layers therefore vanish. Krull intersection in the local rings of the total space along the fibre and properness give factorization through $S$ over an open neighbourhood. Noetherian approximation of the proper flat family and the map extends this argument to arbitrary bases [5], since only the geometry of the selected fibre enters. Each component of a connected nodal curve of arithmetic genus at most $g_0$ has normalization of genus at most $g_0$, and Riemann–Hurwitz gives the same upper bound for the geometric genus of its nonconstant image. Applying the argument at every point proves the stack assertion. Closed immersion of targets preserves stability and all automorphisms.

## 5. Entire curves on the same hypersurface

Over the complex numbers suppose a nonconstant entire curve $f : \mathbf C\to H$ has image outside $S$ at some point. A rational parametrization would extend to the projective line, already excluded. Hence $f$ is transcendental. Write $T_f(R)$ for its Nevanlinna characteristic. We use the first main theorem, the elementary characteristic inequalities for products and projective coordinates, and Cartan's truncated second main theorem [3].

Use a reduced entire lift of $f$ and the terms $F_i(f)L_i(f)^D$. There are again more than $4N$ surviving terms and the same forest argument applies. For a minimal dependence of size $s\ge3$, after removing common zeros, the projective tuple of its terms gives a linearly nondegenerate curve $p$ in the relation hyperplane $\mathbf P^{s-2}$. The $s$ coordinate hyperplanes there are in general position by minimality. Cartan gives
$$
 T_p(R)\le\sum_i N^{[s-2]}_i(R)+o(T_f(R))
 \le s(s-2)(a+1)T_f(R)+o(T_f(R)).
$$
Indeed the remaining zeros come from $F_i(f)$ or $L_i(f)$, so the first main theorem bounds their distinct counting functions by $(a+1)T_f+O(1)$. Also $T_p\le(D+a)T_f+O(1)$ by the homogeneous formula. A rational $p$ contributes only $O(\log R)=o(T_f)$ and can be treated separately. For transcendental $p$ the usual error $O(\log^+ T_p+\log R)$ outside a set of finite measure is $o(T_f)$ because $T_f/\log R\to\infty$. Only finitely many such exceptions are needed. For $s=2$ the ratio of the terms is constant.

On any retained edge the characteristic of the ratio of its terms is at most $T_p+O(1)$. The ratio $F_j(f)/F_i(f)$ costs at most $aT_f+O(1)$. Thus
$$
 D T_{L_i(f)/L_j(f)}(R)
 \le [m^2(a+1)+a] T_f(R)+o(T_f(R)).
$$
The $N$ independent rows from Section 3 work over the field of meromorphic functions. Their minors give $f$ by multihomogeneous polynomials of degree one in each of the $N$ chosen ratio pairs. Hence $T_f$ is at most the sum of their characteristics plus $O(1)$. Both this inequality and the preceding coordinate bounds follow from the norm bound on homogeneous polynomials applied to reduced lifts, since removing common zeros only decreases characteristic up to a bounded constant. Consequently $D\le N[m^2(a+1)+a]$ on taking limits outside the exceptional sets. This contradicts our choice of $D$ and proves the assertion.

## Sources and limitations

1. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), especially §7.
2. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. We use its choice of linear forms, minimal-dependence estimate and reconstruction by a forest. The proof here gives the details for arbitrary relation sections and the analytic variant.
3. H. Cartan, *Sur les zéros des combinaisons linéaires de p fonctions holomorphes données*, Mathematica (Cluj) **7** (1933), 5–31. See also S. D. Quang, [Degeneracy second main theorems for meromorphic mappings into projective varieties with hypersurfaces](https://arxiv.org/abs/1610.03951), Theorem A.
4. B. Shiffman and M. Zaidenberg, [Hyperbolic hypersurfaces in projective space of Fermat–Waring type](https://arxiv.org/abs/math/0101126), for earlier use of large powers of linear forms in constructing hyperbolic hypersurfaces.
5. The Stacks Project, [Limits of schemes](https://stacks.math.columbia.edu/download/limits.pdf), Lemmas 8.7, 10.1 and 13.1 in the linked chapter.

The analytic assertion is about actual entire maps. It imposes no equality of infinitesimal analytic mapping spaces or of Kobayashi pseudodistances. The algebraic assertion concerns ordinary stable-map stacks and does not identify virtual classes.
