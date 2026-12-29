# Algebraic extensions before exponentiation over a curve

Let $X\subset\mathbf C^k$ be an irreducible algebraic curve and write $x=(x_1,\ldots,x_k)$ for its coordinates. Put $\mathbb T^k=(\mathbf C^\times)^k$. Let
$$
 B\subset X\times\mathbb T^k
$$
be irreducible of dimension $k$, dominating $X$, with torus coordinates $u$. Suppose $B$ is free, meaning that no nonzero integral form in $x$ and no nontrivial monomial in $u$ is constant. Write $P(u)=\sum_{m\in A}p_m u^m$ for the irreducible Laurent equation of the generic fibre over $X$.

Let $Z\subset B\times\mathbf C^l$ be irreducible, dominating $B$, with new coordinates $y$. Assume the combined coordinates $(x,y)$ are additively free on $Z$. We seek points
$$
 (x,u,y,v)\in V=Z\times\mathbb T^l,\qquad
 u=\exp x,\quad v=\exp y .
 \tag{1}
$$
In particular $y$ can be algebraic over $(x,u)$. Then even when $u$ is determined by $x$, imposing algebraic exclusions on $v$ involves exponential values of algebraic functions of both $x$ and $\exp x$.

**Theorem.** On the smooth compact model of $X$, suppose there is a pole with a meromorphic local function $\tau$ of pole order $D>0$ such that
$$
 x_j=\lambda_j\tau+O(1),\qquad \lambda_j\in\mathbf R,\qquad
 \#\{m\cdot\lambda:m\in A\}\ge2 .
 \tag{2}
$$
Then the transverse points (1) are Zariski dense in $V$. For instance, (2) always holds for a free line of real direction.

This gives a family of dense lifts for [ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The general case without the condition at a pole is left open. The two ingredients are a bound on algebraic exclusions for lifts of polynomial growth and a contour argument giving many base points with control of arbitrary denominators.

## 1. Reduction and quantitative bounds

We can assume $\dim Z=k$. To prove density, start with a prescribed nonempty open in the smooth locus of $V$. Its projection contains a nonempty open in $Z$. At a point there where $Z\to B$ is smooth and both varieties are smooth, choose a tangent vector projecting nontrivially and with nonzero derivative under all nonzero integer forms in $(x,y)$. Choose the point avoiding the vanishing of all these differentials first. This is possible by countability and Baire's theorem over $\mathbf C$, since each function is nonconstant in characteristic zero. Intersect $Z$ with $\dim Z-k$ affine linear equations through that point, annihilating the tangent vector with independent restrictions to the vertical tangent space. The component through the point is smooth there and generically finite over $B$. It remains additively free by the tangent condition. Its product with $\mathbb T^l$ meets the prescribed open, and transversality within this product implies transversality in the original smooth locus.

We use [Counting exponential points over algebraic curves](../AdditiveExponentialCurves/Counting.md), referred to below as the curve estimate. Its counting argument is related to [Yao's structure theorem for polynomial phases](https://arxiv.org/abs/2612.14963). On replacing $\tau$ by $x_j/\lambda_j$ for some $\lambda_j\ne0$, we may take it rational on the curve. Work on a specified punctured neighborhood at the pole. In the region
$$
 R/2\le|\tau|\le3R,
 \tag{3}
$$
the curve estimate bounds the number of base points on any prescribed proper algebraic subset of $B$, or failing transversality, by $O(R^{1/2}(\log R)^{C_0})$. Indeed the reciprocal of a rational uniformizer has size comparable to $R^{1/D}$, requiring only finitely many fixed-ratio annuli, and the maximum pole order for the support differences is exactly $D$ by (2).

Restrict $B$ to a nonempty smooth open over which $Z\to B$ is finite étale and surjective. Also require that $P$ defines $B$ over the ordinary part of $X$ in use, with coefficients regular there.

**Polynomial growth estimate.** For any fixed $M>0$ and proper closed subvariety $Y\subset V$, the number of points of (1) above this open in (3) with $\|y\|\le R^M$ which lie in $Y$ is
$$
 O(R^{1/2}(\log R)^{C_1}).
 \tag{4}
$$
This estimate alone only requires the maximum pole order of support differences to be $D$ and that of $\tau$ to be $D$. The real direction hypothesis will enter in finding many lifts of polynomial growth.

## 2. Proof of (4)

Use the block argument of Sections 3–5 of the curve estimate with **all** the period coordinates. We give the change to that proof. In the real relation use $q\in\mathbf R^k$, $r\in\mathbf R^l$ and set
$$
 f=x-2\pi i q,\qquad g=y-2\pi i r,\qquad
 (x,e^f,y,e^g)\in Y ,
$$
requiring every imaginary part of $f,g$ to have magnitude at most $\pi$. The period vectors have size at most a fixed power of $R$ by the pole orders and the growth restriction. The equations have bounded restricted Pfaffian complexity uniformly in $R$, by scaling bounded boxes as in Section 4 of the curve estimate. For fixed $q,r$ there are finitely many choices of $x$ because $P(e^f)$ is not identically zero, by independence over a curve, and finitely many choices of $y$ by our restriction to the finite cover.

Separate the multiplicities of the first equation in a local curve parameter, bounded by its Wronskian as in the curve estimate. After cell decomposition choose continuous lifts, each locally analytic on the base cells by the simple-root equation obtained by differentiation and the étale cover for $y$. Consider a real analytic arc in such a cell on which $x$ varies and $(q,r)$ is algebraic over the field of the parameter $s$. Use complexified germs. By the dimension of $Y$ and the one-parameter bound for these algebraic germs,
$$
 \operatorname{trdeg}_{\mathbf C}\mathbf C(f,g,e^f,e^g)
 \le (k+l-1)+1=k+l .
$$
For the one-parameter bound compare [GLn](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, file `ZilberPink/SiegelEffective/PointCount/ArcGerms.lean`, theorem `dep`. Adjoining algebraic functions of $s$ contributes at most one to transcendence degree. By [Ax's theorem](https://annals.math.princeton.edu/1971/93-2/p03) some nonzero integral linear combination $af+bg$ is constant.

We claim that a relation can be taken involving $f$ alone. Otherwise Ax applied to $f$ gives
$$
 k+1\le\operatorname{trdeg}_{\mathbf C}\mathbf C(f,e^f)
 \le\operatorname{trdeg}_{\mathbf C}\mathbf C(x,e^f,y,q,r)\le k+1 .
$$
The last inequality uses $\dim Z=k$. Thus $(x,e^f,y)$ is Zariski dense in $Z$ and the arc parameter $s$ is transcendental over its field of coordinates. But
$$
 ax+by=\text{constant}+2\pi i(aq+br)
$$
is algebraic over $\mathbf C(s)$. Since $s$ is transcendental over the coordinate field, this common element is constant. This contradicts additive freedom on $Z$ and proves the claim.

Now the relation for $f$ alone implies $x$ algebraic over $\mathbf C(s)$, because every nonzero integral form in $x$ is nonconstant on the curve. Grouping the monomials of $P(e^f)$ according to equality of exponents modulo constants, as in Section 3 of the curve estimate, yields two independent rows $a_1,a_2\in A-A$ with $a_1 f,a_2 f$ constant. Indeed the groups vanish separately by exponential independence for algebraic germs. Rank one for all their differences would make $P$ vanish on a fixed codimension-one torus coset over the entire curve, contrary to irreducibility and freedom of $B$.

The rest of the block proof now uses only these two **base** coordinates. For clarity, [the restricted Pfaffian block theorem](https://arxiv.org/pdf/2202.05305#page=2) gives at most a power of $\log R$ blocks in the period cells. Each is relatively open in a smooth semialgebraic manifold of complexity polynomial in $\log R$ at fixed format. Use the local constancy sets of $x$ or one of the above pairs on that manifold, inside the relative interior of the period cell there. They have only polynomially many connected components in $\log R$ by sharp cell decomposition. Their union is dense on each block by the arc result. Indeed otherwise a Nash coordinate patch and a generic line segment in it would give an arc on which $x$ and every candidate pair vary. Continuity extends the fixed values to the relative closures.

A fixed $x$ allows boundedly many points above it at integral periods by the finite cover. For a constant pair the two values $(a_1x,a_2x)$ lie on the plane image curve and in a translate of $(2\pi i\mathbf Z)^2$ in a box of side $O(R)$ at integral periods. The plane curve gives bounded fibres from $X$, and a line allows at most one lattice point by freedom. Otherwise [Pila's plane curve estimate](https://people.maths.ox.ac.uk/pila/alcurves.pdf#page=1) gives $O(R^{1/2}(1+\log R)^{C_2})$ points as in Section 5 of the curve estimate. This proves (4).

## 3. Many points with controlled denominators

Let $Q(x,u)$ be any Laurent polynomial over the curve function field nonzero on $B$. We show there are $\gg R$ distinct base exponential points in (3) such that
$$
 \max_j (|u_j|+|u_j|^{-1})\le R^L,\qquad
 |Q(x,u)|\ge R^{-L}
 \tag{5}
$$
for some fixed $L$. We work at first without excluding any proper subset of $B$. By the curve estimate's bound on exclusions, afterwards we can impose any fixed nonempty open and transversality on $B$.

Choose a local sheet with $t=\tau^{1/D}$, so $x=\lambda\tau+h(1/t)$ with $h$ holomorphic at zero. Substituting $u=e^x$ in $P$ gives
$$
 F(\tau)=\sum_{\nu} C_\nu(t)e^{\nu\tau},
 \tag{6}
$$
with distinct real $\nu=m\cdot\lambda$ and coefficients meromorphic at $t=\infty$. Each grouped coefficient is nonzero as a germ by exponential independence on $X$.

Write $C_\nu(t)=t^{m_\nu}c_\nu(1/t)$ with $c_\nu(0)\ne0$. Choose a real $\sigma$ at which the maximum
$$
 H=\max_\nu(m_\nu/D+\nu\sigma)
$$
is attained at least twice. Such a corner exists because the extreme slopes differ. For large real $L_0$ set
$$
 \tau=i L_0+\sigma\log L_0+\zeta,\qquad
 \phi(L_0)=(e^{i\lambda_j L_0})_{j=1}^k .
 \tag{7}
$$
Here $\zeta$ varies in a fixed bounded disc to be chosen. Write $K$ for the compact group closure of the flow $\phi$. The expression $L_0^{-H} F(\tau)$ has a limiting form with phase parameter $\phi\in K$,
$$
 F_\infty(\zeta,\phi)=
 \sum_{m_\nu/D+\nu\sigma=H}
 i^{m_\nu/D} c_\nu(0)\,\phi^{a(\nu)} e^{\nu\zeta},
 \tag{8}
$$
where $a(\nu)\in A$ has $a(\nu)\cdot\lambda=\nu$. The notation $i^{1/D}$ uses our sheet. Characters from two representatives agree throughout $K$. The limit means the difference from (8) at $\phi(L_0)$ tends uniformly to zero on compact discs.

At the identity phase the exponential polynomial (8) has a zero. Indeed otherwise it has an entire logarithm with real part bounded above by $C(1+|\zeta|)$, hence linear logarithm by the Borel–Carathéodory and Cauchy estimates on growing discs. This contradicts linear independence of distinct exponentials. Take a fixed closed disc about a zero with boundary avoiding the zeros, and take a sufficiently small relatively open neighborhood $U$ of the identity in $K$ so that the boundary stays zero-free even on its closure. For large $L_0$ with $\phi(L_0)\in U$, the normalized function has a fixed positive number $b$ of zeros inside by Rouché.

There are linearly many disjoint such discs as $L_0$ ranges from $R$ to $2R$, even on replacing $U$ by any smaller nonempty relatively open subset. Indeed the return times to such a set have bounded gaps. The translates by flow elements cover $K$ by density and have a finite subcover. Taking $L_0$ separated by more than the disc diameter gives disjoint discs in $\tau$, and they lie in (3) for large $R$. Condition (2) already gives the bounds on the $u_j$ in (5) there.

## 4. A product on the contour

It remains to control $Q$. Normalize $Q(x,e^x)$ in (7) by a power $L_0^{-H'}$ just as in (8), choosing $H'$ as its own largest exponent of $L_0$. Denote the two normalized functions by $\mathcal F,\mathcal Q$. Both are evaluations of holomorphic functions of $\zeta$, of the complex phase tuple near $U$, and of finitely many small variables
$$
 L_0^{-1/D},\qquad L_0^{-1}\log L_0,\qquad L_0^{-\delta_1},\ldots,L_0^{-\delta_m},
 \qquad \delta_j>0 .
$$
Indeed the additional powers are precisely positive gaps from the respective maxima. The coefficient germs are evaluated using
$$
 t=L_0^{1/D}
 \left(i+\sigma L_0^{-1}\log L_0+L_0^{-1}\zeta\right)^{1/D},
$$
whose factor after $L_0^{1/D}$ is a holomorphic unit of the small variables. The phases in the grouped formulas are Laurent monomials in the phase tuple.

Take the product of $\mathcal Q$ over the $b$ zeros of $\mathcal F$ inside the disc with multiplicities. This is holomorphic in the same parameters near zero in the small variables and near $U$ in the phases, shrinking $U$ if needed. Indeed the power sums of those values for $1\le j\le b$ are given by
$$
 \frac1{2\pi i}\oint
 \mathcal Q^j\frac{\partial_\zeta\mathcal F}{\mathcal F}\,d\zeta ,
$$
and Newton identities give the product.

Substituting the small variables in the convergent Taylor series gives a convergent expansion
$$
 \sum_{\alpha\ge0} L_0^{-\alpha} P_\alpha(\log L_0,\phi)
$$
where the exponents belong to a finitely generated additive semigroup of nonnegative reals and each $P_\alpha$ is polynomial in its first argument with holomorphic phase coefficients. The strictly positive generators have positive minimum, so only finitely many exponents lie below any bound and every grouping is finite. This is also an asymptotic expansion uniformly on a smaller phase neighborhood. Indeed truncation by total Taylor degree gives an error bounded by a constant times the corresponding power of the largest small variable.

Not all the coefficients vanish identically on the relative phase neighborhood. Otherwise the product would vanish on every sufficiently large actual return, so at least one zero per disc would satisfy $Q=0$. This contradicts the curve estimate, which permits only $O(R^{1/2}(\log R)^{C_0})$ such zeros. Take the smallest exponent with a coefficient not vanishing identically there and then the highest log degree at that exponent with this property. On a smaller nonempty relatively open subset its leading coefficient is bounded away from zero. Thus along the corresponding returns the product is at least a fixed inverse power of $L_0$ in modulus. Since each factor is bounded above, every factor has such a lower bound. Undoing the normalization proves (5).

## 5. Completion

Apply (5) to a common denominator for the coefficients of monic equations for the $y_j$ over $\mathbf C(B)$. These coefficients are expressible as ratios of Laurent polynomials in $u$ over the curve field. Numerators have at most polynomial growth at the chosen points by the pole orders of their coefficients and (5). We obtain $\gg R$ transverse base points in the finite étale open at which all lifts $y$ have norm bounded by $R^M$ for some fixed $M$, by the polynomial root bound. Every such lift gives (1) on setting $v=\exp y$. The combined graph intersection is transverse because the first $k$ equations already have full rank on the étale cover and the last $l$ can be varied independently through $v$.

By (4) any prescribed proper algebraic exclusion removes only $o(R)$ of these points. Thus the lifted points are Zariski dense as required.

