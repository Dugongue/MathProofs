# A regular cubic boundary with a persistent extra Selmer class

Take the divisor $D\subset\mathbf P^1_{\mathbf Z}$ defined by the homogeneous cubic
$$
 F(T,Z)=T^3-5TZ^2-5Z^3.
$$
Write $t=T/Z$, $\mathcal X=\mathbf P^1_{\mathbf Z}\setminus D$, and take $b=\infty$. We use [ProofAtlas 187](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and the integral conditions of [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2.1–2.7 and 3.1–3.3](https://arxiv.org/pdf/1209.0640v4#page=8). In particular $U_n$ is the depth $n$ quotient of the geometric $\mathbf Q_p$-unipotent fundamental group by the descending central series. Write $L_n$ for the preimage of the localized Selmer set under the local Kummer map on $\mathcal X(\mathbf Z_p)$.

**Theorem.** The boundary $D$ is irreducible and regular. This model uniquely minimizes the absolute primitive binary discriminant under rational changes of coordinate, up to integral projective changes. Even so, at $p=3$,
$$
 \mathcal X(\mathbf Z)=\{\infty,-1\},\qquad
 L_n=\{\infty,-1,0\}\quad(n\ge1).
$$
The point $0$ survives at every depth for **every** odd good prime. Its global path class is locally represented by integral points at every finite place and is distinct from both global integral classes, already after localization at $p$ in depth one. No rational change of coordinate even makes $0$ and $\infty$ simultaneously integral on the corresponding complement of a reduced horizontal divisor.

Thus failure of eventual equality and of global Kummer surjectivity in this formulation persists under discriminant minimization. The special fibre of the boundary at $5$ is nonreduced. We make no assertion about formulations requiring an everywhere étale boundary or about proper curves.

## 1. The local calculation away from the coefficient prime

Let $X$ be the projective line over a finite extension $K$ of $\mathbf Q_\ell$ with finitely many geometric punctures $\alpha_i$, invariant as a set under Galois. Assume $\ell\ne p$ and use a rational base point that we place at infinity. Then
$$
 H^1(G_K,U_n)\longrightarrow H^1(G_K,U_1)
 \quad\text{is injective for every } n .
 \tag{1}
$$
Consequently two points $x,y\in X(K)$ have the same class at every depth if and only if for every $i,j$,
$$
 v\left(\frac{x-\alpha_i}{x-\alpha_j}\right)
 =
 v\left(\frac{y-\alpha_i}{y-\alpha_j}\right)
 \tag{2}
$$
in a splitting field, with the ratio interpreted as $1$ at infinity.

Here is a direct proof, specialized to the punctured line. For the general theory of reduction graphs and local Kummer maps see [Betts and Dogra, Theorem 1.1.2](https://arxiv.org/pdf/1909.05734#page=3). Over a finite Galois extension $K'$ splitting the punctures, $U_1$ is a direct sum of copies of $\mathbf Q_p(1)$. Indeed the puncture loops generate the geometric abelianization with one sum relation, and the maps $(t-\alpha_i)/(t-\alpha_j)$ with $j$ fixed and $i\ne j$ give coordinates, by their orders at those punctures. The path classes in these coordinates are the ordinary Kummer classes of the ratios, by taking compatible $p$-power roots. Local Kummer theory identifies the classes over $K'$ with valuations since $\ell\ne p$. Restriction to this field is injective on vector-space cohomology in degree one by restriction and corestriction. This proves (2) at depth one.

For $j\ge2$ the central layer $W_j=\ker(U_j\to U_{j-1})$ is a quotient of $U_1^{\otimes j}$ by the iterated bracket on the associated graded Lie algebra. Hence over $K'$ it is a sum of copies of $\mathbf Q_p(j)$. We have
$$
 H^1(G_{K'},\mathbf Q_p(j))=0.
$$
In fact a cocycle restricts to a homomorphism on inertia, as the twist is unramified. It kills wild inertia, a pro-$\ell$ group. For residue cardinality $Q$ and arithmetic Frobenius $\phi$,
$\phi\tau\phi^{-1}=\tau^Q$ modulo wild inertia. This follows by acting on the tame roots of a uniformizer, where inertia multiplies the roots by roots of unity and Frobenius raises those multipliers to the $Q$th power. Compare [the GLn Frobenius conjugation lemma](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/AbsoluteGrothendieckConjecture/ThricePuncturedLine/TameInertia/FrobeniusTameRelation.lean#L66). Applying the cocycle shows that $Q^j-Q$ kills its inertia values, so they vanish. The remaining unramified cocycle is a coboundary since $Q^j-1$ is invertible in $\mathbf Q_p$.

Restriction and corestriction now give $H^1(G_K,W_j)=0$. Two cocycles equal up to equivalence at depth $j-1$ can be made literally equal there by lifting a change of representative, possible by the exponential coordinates of unipotent groups in characteristic zero. Their quotient is a $W_j$-cocycle by centrality, hence a coboundary. This proves (1).

In particular, for an integral model with $b=\infty$ integral, all the $\alpha_i$ are integral over the local ring. For an integral point written in primitive projective coordinates $[A:B]$, each $A-B\alpha_i$ is a unit. Thus the local image of integral points is the singleton trivial class. A rational point belongs to the inverse image of that class exactly when the numbers $A-B\alpha_i$ have a common valuation. This common value need not be zero or even integral.

## 2. The cubic and the extra class

Let $\alpha_i$ now be the roots of $f(t)=t^3-5t-5$. This is Eisenstein at $5$ with discriminant $-175=-5^2\cdot7$. Its horizontal divisor is finite flat of degree three and disjoint from $\infty$. The ring $\mathbf Z[\alpha_i]$ is maximal at $5$ by Eisenstein, and maximal everywhere else since no other prime square divides the discriminant. Thus $D$ is regular, with three complex points, and the data have good reduction away from $5,7$. Also $f(-1)=-1$, giving a second integral point.

The point $0$ is integral away from $5$. At $5$ it meets the boundary, but the three roots all have valuation $1/3$ in the normalization $v(5)=1$. By (2) the path class of $0$ there coincides with that of $\infty$ at all depths for every good odd $p$.

To spell out the global condition, take $T=\{5,7,p\}$. The rational point $0$ gives a Galois-equivariant path torsor on the pointed generic curve. Its class is crystalline at $p$ since it comes locally from an integral point at good reduction. Outside $T$ the action on $U_n$ is unramified by good reduction, and the local class is trivial by Section 1. Thus a representing cocycle vanishes on inertia there and on the closed normal subgroup they generate, so descends to $G_{\mathbf Q,T}$. At $7$ use $0$ itself and at $5$ use $\infty$ as integral representatives. This proves $0\in L_n$ for all $n$.

The three local classes at $p$ are different already in $U_1$. Take the real root $\alpha_1>0$ and a nonreal root $\alpha_2$. Then $\alpha_1^3=5(\alpha_1+1)>5=\alpha_1|\alpha_2|^2$. Hence $r=\alpha_1/\alpha_2$ has modulus greater than one. Under $(t-\alpha_1)/(t-\alpha_2)$ the points $\infty,0,-1$ give $1,r,r^3$. Their pairwise ratios cannot be roots of unity. In a finite splitting field at $p$ the kernel of the local $\mathbf Q_p(1)$ Kummer map is the torsion subgroup by the local unit structure. This separates the classes.

## 3. The global constraint at depth one

Fix $p=3$, and let $M$ be the splitting field of $f$ over $\mathbf Q$. Put
$$
 A=\mathbf Q_3[u]/(u^3-5u-5),\qquad R=\mathbf Z_3[u]/(u^3-5u-5).
$$
Use $\alpha$ for the image of $u$. The algebra $R$ is étale, reducing to $\mathbf F_3\times\mathbf F_9$ since $f$ modulo three has exactly the simple root $1$ in $\mathbf F_3$. In particular units of $R$ admit logarithms by taking one eighth of the logarithm of their eighth powers.

We claim that a point $z\in L_1$ satisfies
$$
 \log V(z)\in \mathbf Q_3\cdot 1 + \mathbf Q_3\cdot\log\alpha ,
 \qquad
 V(z)=
 \begin{cases}
 z-\alpha & z\in\mathbf Z_3,\\
 1-\alpha/z & z\notin\mathbf Z_3 ,
 \end{cases}
 \tag{3}
$$
using $1/z=0$ at infinity. The indicated elements are units since the point is integral on the open curve.

Indeed restrict a witnessing global class at level one to $M$ and apply the ratio maps of Section 1. This gives a Galois-equivariant family of classes $c_{ij}$ with $c_{ij}+c_{jh}=c_{ih}$ in additive Kummer notation. Each comes from
$$
 \mathcal O_M^\times\otimes_{\mathbf Z}\mathbf Q_3 .
$$
For clarity, the restricted classes are unramified outside finitely many places. Kummer theory identifies the corresponding first cohomology with the span of units after inverting those places and the primes over three. The class group term disappears in the limit because the class group is finite. At each of the inverted places the valuation is zero since the local class is represented by an integral point, using $z$ at three. The ratios are units there by the primitive coordinates argument of Section 1. This gives the asserted global unit space.

Write $c_i=\frac13\sum_j c_{ij}$, so $c_{ij}=c_i-c_j$. It follows by equivariance that $c_i$ lies in the unit space for $\mathbf Q(\alpha_i)$, by averaging over the stabilizer or taking norms. This cubic field has signature $(1,1)$ and unit rank one. The unit $\alpha_i+1$ has infinite order by its real conjugate and $f(-1)=-1$ gives its unit norm. Hence each $c_i$ is a scalar multiple of the class of $\alpha_i+1$, with the **same** scalar for all three by transitivity.

Embed $M$ in a splitting field over $\mathbf Q_3$. Under the embeddings of $A$ the differences of the logarithms of the components of $V(z)$ are therefore the same scalar times the corresponding differences for $\alpha+1$. This is local Kummer functoriality at three. Since $\alpha^3=5(\alpha+1)$, these latter differences are three times those for $\alpha$. Removing the resulting multiple of $\log\alpha$ leaves equal components, hence an element of $\mathbf Q_3$. This proves (3).

## 4. Exactly one point in each allowed disc

By the cubic relation,
$$
 \alpha^8=150\alpha^2+375\alpha+250,\qquad
 \frac{8\log\alpha}{3}\equiv
 \frac{\alpha^8-1}{3}\equiv2\alpha^2+2\alpha+2\pmod{3R}.
$$
Write $8\log\alpha/3=a+b_1\alpha+b_2\alpha^2$ and define the integral linear form
$$
 \Lambda(x_0+x_1\alpha+x_2\alpha^2)=b_2 x_1-b_1 x_2 .
$$
Equation (3) forces $\Lambda(\log V(z))=0$.

There are exactly three allowed residue discs, centered at $0,-1,\infty$. Use the parameter $h=z-z_0$ at the first two centers and $h=1/z$ at infinity. The ratio $V(z)/V(z_0)$ equals $1+hB$, where the three respective values of $B$ are
$$
 -1/\alpha,\qquad -1/(1+\alpha),\qquad -\alpha.
$$
All three give $\Lambda(B)$ a unit in $\mathbf Z_3$. Indeed $1/\alpha=(\alpha^2-5)/5$, $1/(1+\alpha)=\alpha^2-\alpha-4$, and $b_1\equiv b_2\equiv2\bmod 3$. For $0\ne h\in3\mathbf Z_3$,
$$
 \frac{\Lambda(\log(1+hB))}{h}\equiv\Lambda(B)\pmod3 ,
$$
since $j-1-v_3(j)\ge1$ for $j\ge2$. Thus no second point of the disc can satisfy (3), as its center already does by Section 2. It follows that $L_1=\{\infty,-1,0\}$. The inclusions $L_n\subseteq L_1$ and Section 2 give all the equalities claimed, including that for global integral points.

## 5. An obstruction to simultaneous integrality

Consider the analogous situation with arbitrary distinct finite geometric punctures $\alpha_i$ on the rational line, Galois stable, with $\infty$ selected as base point. Given a finite rational point $x$ outside the punctures, a rational change of coordinate makes both $\infty,x$ integral on the complement of the transformed horizontal boundary if and only if at every finite prime $\ell$ the values
$$
 v_\ell(\alpha_i-x)\qquad\bigl(v_\ell(\ell)=1\bigr)
$$
in a splitting field have a common value in $\mathbf Z$.

For necessity send the image of the rational base point back to infinity by an integral unimodular change, possible by primitivity of its coordinates. The resulting transformation is affine, $t\mapsto at+b_0$. All transformed punctures $\beta_i$ are integral because the base point is integral. Write $y=ax+b_0$. If $y$ is $\ell$-integral then avoidance requires every $\beta_i-y$ to be a unit. Otherwise their valuations all equal $v_\ell(y)$. Subtracting $v_\ell(a)$ gives the assertion. Conversely, given common integral values $n_\ell$, necessarily zero almost everywhere, use
$$
 t\longmapsto(t-x)/\prod_\ell \ell^{n_\ell}.
$$
The transformed punctures are algebraic units, so $0,\infty$ are both integral.

Thus the common valuation criterion for the actual path class in Section 1 omits an integrality condition on that value. For the cubic, $x=0$ has common value $1/3$ at $5$, which prevents simultaneous integrality in any rational coordinate.

## 6. Discriminant minimality

We give the general argument for a primitive integral binary form $B$ of degree $d\ge3$ with regular horizontal zero divisor and nonzero discriminant. After a rational change of coordinates, scale the transformed form to primitive integral coefficients. At a fixed prime $\ell$ represent the substitution by a primitive matrix over $\mathbf Z_\ell$ and write $r$ for the valuation of its determinant. Smith decomposition reduces the substitution, up to invertible coordinate changes on both sides, to $(T,Z)\mapsto (T,\ell^r Z)$.

After the first invertible change write the coefficients of $T^d,T^{d-1}Z$ as $c_0,c_1$. Either $c_0$ is a unit, or $c_1$ is a unit, or $v_\ell(c_0)=1$. Indeed if $c_0\in\ell^2\mathbf Z_\ell$ and $c_1\in\ell\mathbf Z_\ell$, the local equation at $[1:0]$ lies in the square of the maximal ideal $(\ell,Z/T)$, contradicting regularity of the divisor. Thus the content removed after substitution has valuation $h\le r$ for $r>0$, and $h=0$ if $r=0$.

The discriminant changes in valuation by
$$
 d(d-1)r-2(d-1)h\ \ge\ (d-1)(d-2)r
$$
by its determinant weight and scalar degree, also immediate from the product of squared pairwise determinants of linear factors. Every nonintegral projective substitution has $r>0$ somewhere, as seen by choosing a primitive integral matrix globally. Thus absolute primitive discriminant strictly increases except under $\operatorname{PGL}_2(\mathbf Z)$. Applying this to $F$ proves the remaining assertion. $\square$

