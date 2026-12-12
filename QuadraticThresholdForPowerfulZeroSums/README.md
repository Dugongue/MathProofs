# A quadratic threshold for powerful zero sums in every number of terms

Let $n\ge3$. Consider primitive integral tuples $a=(a_1,\ldots,a_n)$ with sum zero and no nonempty proper vanishing subsum. For each prime dividing the product write $k_p$ for the number of entries it divides. Set

$$
w_k=k-\frac{k(k-1)}{2(n-2)},\qquad q=\binom{n-1}{2},\qquad H=\max_i |a_i|.
$$

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Given $n$ and a finite set of primes $S$, a single algorithm lists all such tuples for which there exist positive integers $m_i$ satisfying

$$
\sum_i\frac1{m_i}<\frac1{n-2},\qquad
\sum_i\frac{v_p(a_i)}{m_i}\ge w_{k_p}
\quad(p\mid {\textstyle\prod_i} a_i,\ p\notin S). \tag{1}
$$

In particular this covers all primitive nondegenerate signed sums of $n$ powerful integers with every positive prime valuation at least $n(n-2)+1$ outside $S$. For six terms the common threshold is $25$, for seven it is $36$. Mixed exponents and overlap between supports are allowed. The output lists the terms, irrespective of any multiplicity of exponent descriptions.

For a quantitative version let $t_i\ge0$ be rational and $\sigma=\sum_i t_i<1/(n-2)$. Define

$$
\delta(a)=\sum_{p\mid\prod_i a_i}
\left(1-\frac{\sum_i t_i v_p(a_i)}{w_{k_p}}\right)_+\log p,
\qquad x_+=\max(x,0).
$$

For any rational $c>q/(1-(n-2)\sigma)$ and rational $M>0$ one can list all tuples with

$$
H\exp(-c\delta(a))\ge M. \tag{2}
$$

Hence one can compute the best multiplier in $H\le C\exp(c\delta(a))$ and every tuple attaining it.

The arithmetic conclusions are written implications. The geometric theorem below is independent of the OpenAI hypothesis. It replaces the curve-only pole accounting in the [earlier effective finiteness bound](../Powerful/) with an orbifold tensor construction on every stratum. The earlier common-exponent threshold grew cubically. For background on Fermat hypersurfaces and differential methods see [Demailly, *Algebraic criteria for Kobayashi hyperbolic projective varieties*](https://www-fourier.ujf-grenoble.fr/~demailly/source_files/hyperbolic.pdf).

## Geometric theorem

Work over $\mathbb C$. Let $X$ be smooth projective and integral of positive dimension, with a morphism generically finite onto its image in the zero-sum hyperplane. Suppose the image lies in no proper subsum hyperplane. Denote the pulled-back hyperplane bundle by $A$, its coordinate sections by $s_i$, and the reduced union of their zero divisors by $D$. Assume $D$ has simple normal crossings. For each prime component $P$ write

$$
d_{iP}=\operatorname{ord}_P s_i,\qquad
k(P)=\#\{i:d_{iP}>0\},\qquad
\tau_P=\min\left(1,\frac{\sum_i t_i d_{iP}}{w_{k(P)}}\right).
$$

At least two sections are nonzero at every point by generation and the zero-sum equation. Put $J=\sum_P\tau_P P$, $\Delta=D-J$ and $L=K_X+\Delta$. Then

$$
L\text{ is big},\qquad
qL-(1-(n-2)\sigma)A\text{ is pseudo-effective}. \tag{3}
$$

For example, every positive-dimensional subvariety of the diagonal hypersurface $\sum_i c_i Y_i^m=0$ with $c_i\ne0$, meeting the open where no proper subsum vanishes, is of general type for $m>n(n-2)$. Resolve that subvariety and the boundary, use the finite power map with coordinates $c_iY_i^m$ and take $t_i=1/m$. All positive coordinate orders are at least $m$, so every $\tau_P=1$ and (3) applies with $\Delta=0$.

## The tensor of normalized minors

Set $f_i=s_i/s_n$ and let $C_0$ be the constant relations among the $f_i$. Over the function field of $X$ span the rows

$$
(u_i v_1\cdots v_j f_i)_i,\qquad u\in C_0,\quad j\le d,
$$

for arbitrary rational vector fields $v_h$. Write $E_d$ for the resulting space. Its dimension increases strictly to $n-1$. Indeed every row sums to zero, and a plateau would make the space stable under all derivations. The reduced echelon basis would then be constant, since derivatives have zero pivot entries. At rank below $n-1$ this gives a constant annihilating vector with at least two distinct entries. Annihilation of $E_0$ says coordinatewise multiplication by this vector preserves $C_0$. Applying interpolation to the all-ones relation gives an excluded proper subsum.

Choose rows by successively extending a basis of each $E_d$ to one of $E_{d+1}$, starting with $E_0$. Their orders $e_1\le\cdots\le e_{n-1}$ satisfy $e_j\le j-1$. Thus $1\le l=\sum_j e_j\le q$, the lower bound following from positive-dimensional image. Retain the chosen relations and orders but now allow an independent vector field in each of the $l$ derivative slots. Divide column $i$ by $f_i$ and take signed maximal minors. Since the normalized rows annihilate $f$, these minors are proportional to the coordinate vector, including when all minors vanish.

The minors are multilinear **over the function field** in all derivative slots. Multiplying a vector field by a function introduces, besides the desired scaling, only terms of lower order in that row. For an order-$d$ row such terms belong to $E_{d-1}$ before column division. The earlier rows of orders below $d$ either span that space or are already dependent, in either case killing the correction in the determinant. The same argument shows invariance under replacing the common denominator $s_n$ by any rational frame of $A$, since the product rule gives only lower-order corrections after column division.

Divide the corresponding minor by a nonvanishing coordinate section on each chart. The kernel identity glues these quotients into a nonzero rational tensor

$$
T\in(\Omega_X^1)^{\otimes l}\otimes A^{-1}
$$

at the generic point. We need two simultaneous bounds on its poles.

* It is regular in the logarithmic bundle $(\Omega_X^1(\log D))^{\otimes l}\otimes A^{-1}$. A logarithmic vector field $v$ has $vf_i/f_i$ regular, and iteration preserves regularity by $v(gf_i)/f_i=vg+g\,vf_i/f_i$.
* In the ordinary tensor bundle the pole order at $P$ is at most

$$
R_P=\sum_{j=1}^{k(P)}(n-1-j)=(n-2)w_{k(P)}.
$$

Indeed take a regular local frame of $A$ near the generic point of $P$ and regular vector fields. Nonvanishing columns have no poles, and an order-$e$ entry in a vanishing column has pole order at most $e$ by ordinary differentiation. The determinant uses distinct rows, so at most the sum of the $k(P)$ largest orders is lost. The final division can use a coordinate nonzero at the generic point.

## Interpolation in the orbifold cotangent bundle

Put $G=A-\sum_P\tau_P R_P P$. Since $\tau_P R_P\le(n-2)\sum_i t_i d_{iP}$, we have

$$
G\ \sim_{\mathbb Q}\ (1-(n-2)\sigma)A+\text{an effective rational divisor}.
$$

In particular $G$ is big. On a Kawamata cover $\pi:X'\to X$ adapted to $(X,\Delta)$ let $\mathcal E$ denote the adapted orbifold cotangent bundle. We use [Campana and Păun, *Foliations with positive slopes and birational stability of orbifold cotangent bundles*, §5 and Theorems 1.3, 2.9 and 7.11](https://www.numdam.org/item/10.1007/s10240-019-00105-w.pdf). We claim that for an integer $N$ clearing the denominators of $G$ there is a nonzero morphism

$$
\pi^*\mathcal O_X(NG)\longrightarrow \mathcal E^{\otimes Nl}. \tag{4}
$$

To check it at $P$ write $z=0$ for a local equation. A coefficient of $T$ in the logarithmic basis with $j$ normal factors $dz/z$ has order at least $\max(0,j-R_P)$, by the two pole bounds. In the adapted bundle the normal generator is the pullback of $z^{\tau_P}dz/z$ in fractional notation, with integral exponents upstairs. Replacing $A$ by $G$ on the source gives a vanishing allowance $\tau_P R_P$. The required regularity is exactly

$$
\max(0,j-R_P)+\tau_P R_P\ \ge\ j\tau_P.
$$

This holds for every $0\le\tau_P\le1$. Taking $T^{\otimes N}$ adds the inequalities. Where $\tau_P=1$ this uses ordinary differentials, and where $\tau_P=0$ it uses logarithmic ones. At auxiliary branch divisors the bundle uses the pullback of ordinary differentials. The check in codimension one suffices since these are vector bundles on a smooth cover. This proves (4).

Theorem 7.11 of Campana and Păun now makes $L$ big. To see the numerical coefficient, take a movable curve class $\alpha$ on $X$ and slopes with respect to $\pi^*\alpha$. Their Theorem 1.3 gives nonnegative degrees for all torsion-free quotients of $\mathcal E$, since $L$ is pseudo-effective. Thus

$$
0\le \mu_{\max}(\mathcal E)\le c_1(\mathcal E)\cdot\pi^*\alpha
=\pi^*L\cdot\pi^*\alpha.
$$

Indeed the quotient by the maximal destabilizing subsheaf has nonnegative degree, and its complementary subsheaf has rank at least one. By tensor slope additivity and (4),

$$
N\pi^*G\cdot\pi^*\alpha\le Nl\,\mu_{\max}(\mathcal E)
\le Nl\,\pi^*L\cdot\pi^*\alpha.
$$

Cancel $N$ and the cover degree. Duality of the pseudo-effective and movable cones gives pseudo-effectivity of $lL-G$. Since $q\ge l$ and $L$ is big, this proves (3).

## Arithmetic descent and effectivity

Fix the weights in (2). On each geometrically integral projective stratum over $\mathbb Q$ meeting the open set take a smooth resolution of the stratum and the reduced coordinate boundary. The rational divisors $J,\Delta$ descend by their definitions. Choose rational

$$
\frac1c<\alpha<\frac{1-(n-2)\sigma}{q}.
$$

By (3), $K_X+D-J-\alpha A$ is big, since it is a pseudo-effective class plus a positive multiple of the big bundle $A$. A nonzero section of some integral multiple can be found by searching increasing multiples and computing sections over $\mathbb Q$. Nonvanishing is unchanged by scalar extension. Neither the adapted cover nor a test of pseudo-effectivity is needed by the algorithm.

Write $h=\log H$. The effective height comparison in [the earlier bound, equation (5)](../Powerful/) yields a presentation with

$$
h_{K_X+D}(x)\ge\alpha h+\sum_{p\notin S_0}\operatorname{ord}_p J(x)\log p-C_0
$$

off a computable proper closed set, for computable $S_0,C_0$. Briefly, multiply the found section by the canonical section of the corresponding multiple of $J$, the required powers of the coordinates, and powers of generators of a high auxiliary twist. Express the products as homogeneous polynomials in sections of the twist plus $K_X+D$, possible by Serre vanishing on the small diagonal. The coefficient norms bound the archimedean contribution explicitly and the gcd of their evaluations contains the indicated local contacts after excluding finitely many model primes. This uses the reduced boundary $D$ in the height presentation.

Enlarge $S_0$ to spread out the boundary factorizations and the resolving morphism. At a good prime of contact, write $a_P$ for the nonnegative orders of the boundary components at the lifted point, after unramified local splitting if necessary. We have

$$
v_p(a_i)=\sum_P a_P d_{iP},\qquad
\operatorname{ord}_p J(x)=\sum_P a_P\tau_P .
$$

These follow from local primitive coordinates and the monomial factorizations of the sections. If some component met has $\tau_P=1$, its contribution already pays for the contact. Otherwise $k(P)\le k_p$ on every component met. Since $w_k$ increases for $1\le k\le n-2$,

$$
\sum_P a_P\tau_P\ge \frac{\sum_i t_i v_p(a_i)}{w_{k_p}}.
$$

Consequently the truncated contact count is at most $\delta(a)$ plus the intersection sum in the height comparison, even at crossings.

Apply the assumed Theorem A over $\mathbb Q$ in degree one with big bundle $A$, reduced boundary $D$, these model exclusions and rational $0<\eta<\alpha-1/c$. After cancellation, off a further computable proper closed set we get

$$
(\alpha-\eta) h\le\delta(a)+C_1
$$

for a computable constant. Combining with (2) gives a computable height cutoff there. Recurse on the proper exceptions and chart complements. Ignore strata inside forbidden hyperplanes and pass to intersections of conjugates for rational points on geometrically reducible irreducible rational strata. Dimension falls at every step. Solve zero-dimensional strata directly, enumerate to the cutoffs and test (2) by clearing rational powers. The maximum follows by taking a positive rational lower bound for the ratio on $(1,\ldots,1,1-n)$ as $M$.

Finally the signatures of (1) have a finite computable covering by coordinatewise lower bounds satisfying the same strict reciprocal-sum condition. Sort increasingly. At any prefix with remaining positive budget $d$ and $r$ slots, choose $m$ at least the last entry with $r/m<d$. All continuations beginning at least at $m$ are covered by appending $r$ copies of $m$. Recurse on the finitely many smaller first choices leaving positive budget, then restore all permutations. For each covering signature take $t_i=1/m_i$. Lowering the exponents preserves the local tests. In (1) we have $\delta(a)\le\sum_{p\in S}\log p$, so (2) with an admissible integer $c$ and $M=(\prod_{p\in S}p)^{-c}$ suffices. Filtering by the covering signatures completes the algorithm.
