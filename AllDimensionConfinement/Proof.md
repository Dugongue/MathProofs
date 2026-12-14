# One equation for holomorphic disks and families of maps in all dimensions

*Research note. Independent verification is pending.*

## 1. A criterion on the image alone

Let $S\subset\mathbf P^q$ be a complex projective scheme. Place its ambient space linearly in $\mathbf P^N$ with $N\ge3$ and $N-q>\dim S$. Fix a real number $c>0$.

For an integral positive-dimensional projective subvariety $Y\subset\mathbf P^N$, write $A$ for the pullback of the hyperplane bundle to a smooth projective resolution $X\to Y$. Consider the condition

$$
K_X-cA\quad\text{is not pseudo-effective}.
\tag{1}
$$

Here pseudo-effectivity means membership in the closure of the effective cone in the real numerical divisor space. We only need (1) on one such resolution. In particular (1) holds whenever $Y$ is not of general type or $\operatorname{vol}(K_X)< c^{\dim Y}\deg Y$, since $A$ is big and nef.

**Theorem.** In every sufficiently large degree there is a smooth hypersurface $H\subset\mathbf P^N$ containing $S$ with all the following properties.

* The Fubini–Study derivatives at zero of holomorphic disks in $H$ centered in any given compact subset of $H\setminus S$ are uniformly bounded. Distinct points have positive Kobayashi pseudodistance unless both belong to $S$. Every punctured-disk map meeting $H\setminus S$ extends across the puncture.
* Every integral positive-dimensional $Y\subset H$ satisfying (1) is contained in $S$.
* Let $T\to B$ be proper, flat and finitely presented, with a morphism $f:T\to H$. Suppose a geometric fiber is connected, reduced and proper, the map there is nonconstant, and each positive-dimensional irreducible component image on this fiber satisfies (1). Then $f$ factors through $S$ over an open neighborhood of the given base point.

The last assertion concerns geometric images of the individual irreducible components, even when contained in the images of other components. Over algebraically closed extensions one uses the same numerical condition after base change. The equation can be chosen over $\mathbf Q$ for rational input and rational $c$. The hypotheses place no bounds on source dimension, ramification, degree or number of components. All the statements concern classical schemes and maps.

The curve case of the family assertion is related to *Stable maps of every degree and entire curves on a smooth hypersurface*. We use the equations and disk estimate from *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*. The main step is to pass from relations on arbitrary proper spaces above an image to cotangent tensors **on a resolution of the image itself**. A finite cover could have large canonical class even when the image has small canonical class. We use an entire projective bundle of relations and descend ordinary tensors by taking products of conjugates.

## 2. A stronger choice of the coefficients

Use degree-$a$ forms $G_1,\ldots,G_s$ generating the twisted ideal sheaf of $S$ in $\mathbf P^N$, with $a\ge1$. Put $k=N-1$. For an integer $\delta$ fixed below and $k\le e<k+\delta$ choose forms $C_{Bj}$ of degree $e$, varying independently for $|B|=\delta$ and $1\le j\le s$. Set

$$
A_j(x)=\sum_{|B|=\delta} C_{Bj}(x)x^{(r+k)B},
\qquad F=\sum_j G_j A_j,\qquad H=(F=0).
$$

The letter $A$ without subscript continues to denote a line bundle. The degree $a+e+(r+k)\delta$ runs through every sufficiently large integer. This is the equation of the disk construction with coefficients $\sum_jG_j C_{Bj}$. All open conditions there still hold for general choices. Indeed the proof uses independent $k$-jets for each such coefficient away from $S$, supplied by one nonvanishing $G_j$ times arbitrary forms of degree $e$. The independent normal derivatives along $S$ follow from generation of the ideal sheaf, since the linear equations of the old ambient space vanish on $S$. We retain the choice avoiding the coordinate vertices by choosing coordinates with vertices outside $S$.

We need one further open condition. Let $V$ be the vector space of forms of bidegree $(k,1)$ in $x\in\mathbf C^{N+1}$ and $y\in\mathbf C^s$. For a vector $p$ with $p_\ell\ne0$, take the Taylor polynomial in $x$ through order $k$ at $p$ of

$$
x^{(r+k)B}\sum_j C_{Bj}(x)y_j ,
$$

divide by $p^{rB}$ and homogenize in $x$ using $x_\ell=p_\ell$, clearing by $p_\ell^k$. More precisely the order-$i$ term uses displacement $x-px_\ell/p_\ell$ and is multiplied by $(x_\ell/p_\ell)^{k-i}p_\ell^k$. As in the disk construction this is a polynomial vector in $V$ homogeneous of degree $h=e+k\delta$ in $p$, defined globally even at zeros of the denominator.

For any $(k+1)$-plane in $V^\vee$ evaluate a basis on this list of vectors. Regard the rows as polynomials $\sum_B b_B Y^B$ in $N+1$ auxiliary variables. For every subset $I$ of at least two indices with $p_i\ne0$ for $i\in I$, require that the rows restricted to $\mathbf P^{|I|-1}$ in these variables are linearly independent and have finite or empty common zero set. This condition is imposed for every chart $\ell$ with $p_\ell\ne0$, every such plane and every point $[p]$, including points of $S$.

To obtain it put $D_0=N+\dim\operatorname{Gr}(k+1,V^\vee)$ and take $\delta>D_0+N(k+1)+k+1$. Each active column before evaluation varies over all of $V$ by independent Taylor interpolation in the $s$ coefficients, because its monomial is a unit at $p$. Evaluation thus yields an arbitrary matrix in the restricted columns. Rank failure has codimension at least $\delta+1-k$. A positive-dimensional base locus has codimension at least $\delta+1$, by the first failure to cut dimension among the first $|I|-1$ forms. At such a failure a form vanishes identically on a fixed positive-dimensional component of the preceding intersection, imposing at least $\delta+1$ independent conditions by powers of a nonconstant linear ratio. There are finitely many components for each preceding system. Both codimensions exceed $D_0$. The finite incidences therefore leave a nonempty open of parameters. All bounds in this step are independent of $r$.

## 3. A differential for arbitrary moving coefficients

Let $U$ be any smooth irreducible complex variety with morphisms $p:U\to\mathbf P^N$ and $y:U\to\mathbf P^{s-1}$ such that $p$ is nonconstant and

$$
\sum_j y_j A_j(p)=0.
\tag{2}
$$

Write $L=p^*\mathcal O(1)$ and $M=y^*\mathcal O(1)$ additively. Take $I$ to be exactly the coordinates of $p$ not identically zero, $n=|I|-1\ge1$, and set

$$
b=n\delta^{n-1},\quad
l=(k+1)b,\quad t=b k(k+1)/2,\quad
R=r-l(h+k).
$$

We claim there is a nonzero homomorphism

$$
\mathcal O_U(RL)\longrightarrow
(\Omega_U^1)^{\otimes j}\otimes\mathcal O_U(lM),
\qquad 1\le j\le t.
\tag{3}
$$

For a parametrized curve germ on $U$ take local lifts of $p,y$ and the vector $z$ of all products of degree-$k$ monomials of $p$ with single coordinates of $y$. The wedge
$w=z\wedge z'\wedge\cdots\wedge z^{(k)}$ represents a plane as above when the derivative of $p$ is nonzero. Indeed a nonzero coordinate of $y$ times successive powers of a local coordinate of $p$ with nonzero derivative gives a triangular minor. At a point where all active coordinates are nonzero, the rows evaluated on the plane of this wedge vanish at $(p_i^r)_{i\in I}$ by differentiating (2) through order $k$ in the constant-$\ell$ chart. Inactive monomials vanish identically on the germ.

Here are the degrees of the resultant step. The exterior product of rows is linear in $w$ and of degree $(k+1)h$ in $p$. Contract it with $n$ independently varying constant exterior $k$-covectors, giving $n$ forms in the auxiliary variables on the active projective space. Take their resultant with an indeterminate linear form $\sum_{i\in I} Z_iY_i$. At a general point and a germ as above this polynomial is nonzero for some contractions, since contractions span the row space and successive combinations can cut down to finitely many points. It is divisible by $\sum_{i\in I} Z_i p_i^r$ by the common zero just exhibited. The resultant has total degree $b$ in the contracted forms. Thus the quotient has degrees $lh-r$ in the explicit $p$ variables and $b$ in $w$.

Use a fixed chart construction and fixed contractions giving a nonzero result at one such germ. The same divisibility holds on the entire bundle of $k$-jets by density. Indeed on each open $p_i\ne0$ for $i\in I$ polynomial division in $Z_i$ uses only powers of that invertible coordinate. Its remainder vanishes on a dense open of the jet bundle. These opens cover $U$, so the quotient coefficients are regular even where some coordinates vanish or the jet drops rank.

Changing lifts by functions $\lambda,\mu$ multiplies the wedge by $(\lambda^k\mu)^{k+1}$ by triangularity. A nonzero quotient coefficient therefore gives a polynomial on curve jets of weight $t$ twisted by $-RL+lM$. Take its leading part under the filtration by derivative orders, comparing first the number of highest derivatives, then of the next highest and so on. Under coordinate changes each derivative transforms by the linear Jacobian plus terms in lower derivatives, so the leading piece is a tensor product of symmetric powers of the cotangent bundle with this same twist. Its total number $j$ of factors lies between one and the weight $t$. Symmetrization in characteristic zero gives (3).

## 4. Descending tensors to the image

Let $Y\subset\mathbf P^N$ be integral and positive dimensional, and $T_0$ any integral proper variety mapping onto $Y$. Let $L_0$ denote the pulled-back hyperplane bundle. We prove the stronger implication

$$
0\ne (u_j)_j\in H^0(T_0,L_0^a)^s,\qquad
\sum_j u_j A_j=0
\quad\Longrightarrow\quad
K_X-cA\ \text{is pseudo-effective}
\tag{4}
$$

on every smooth projective resolution $X\to Y$, once $r$ is large enough. In particular no equation for $Y$ is being assumed.

Take a proper integral model $T'$ dominating $T_0$ over $X$, for example the closure of the graph of the rational lift, and write $\rho:T'\to X$. Let $E$ be the image of

$$
\mathcal O_X^s\longrightarrow (\rho_*\mathcal O_{T'})\otimes\mathcal O_X(aA)
$$

defined by the pulled-back tuple. It is coherent, torsion-free and nonzero. The relation with coefficients $A_j$ holds in the corresponding twist of $E$. Work first on the open $X^\circ$ where $E$ is locally free, whose complement has codimension at least two. Use the projective bundle $\pi:P\to X^\circ$ of one-dimensional **quotients of $E$**, with tautological quotient $\mathcal O_P(1)$. The generating sections give $y:P\to\mathbf P^{s-1}$ with $M=\mathcal O_P(1)$. The map $p$ pulled back from $X^\circ$ and this $y$ satisfy (2). This use of every quotient avoids any need to choose one functional on $E$ globally.

Apply (3) on $P$. Filter the target by the relative cotangent sequence. A nonzero graded part gives a nonzero map to a tensor with $i$ factors pulled back from $\Omega_{X^\circ}^1$ and $j-i$ factors of $\Omega_{P/X^\circ}^1$, with twist $\mathcal O_P(l)$. The Euler injection
$\Omega_{P/X^\circ}^1\hookrightarrow \pi^*E\otimes\mathcal O_P(-1)$
leaves twist $l-(j-i)$. For rank at least two this must be nonnegative by restricting to a general fiber. For rank one there are no relative factors. Push forward using $\pi_*\mathcal O_P(m)=\operatorname{Sym}^m E$ for $m\ge0$ and symmetrize into tensor powers. We obtain

$$
\mathcal O_{X^\circ}(RA)\longrightarrow
(\Omega_{X^\circ}^1)^{\otimes i}\otimes E^{\otimes l},
\qquad 0\le i\le t,
\tag{5}
$$

nonzero. In particular, the total exponent of $E$ has stayed equal to $l$.

The generic stalk of $\rho_*\mathcal O_{T'}$ is a finite field extension of $\mathbf C(X)$ by properness and integrality. Normalize $X$ in its Galois closure, obtaining a finite map $\nu:Z\to X$ of degree $d_0$. Evaluation at the field embeddings gives a generically injective map from $\nu^*\rho_*\mathcal O_{T'}$ to a sum of trivial bundles. The entries are regular because the algebra is finite over $\mathcal O_X$ and $Z$ is normal. After pulling (5) to $\nu^{-1}(X^\circ)$, composing in each factor and choosing a nonzero component, we obtain a nonzero section of

$$
\nu^*\left((\Omega_X^1)^{\otimes i}\otimes\mathcal O_X(-(R-al)A)\right).
$$

This section extends over $Z$ by normality since the omitted set has codimension at least two. Multiply all its Galois conjugates in the symmetric algebra of this pulled-back bundle. The product is nonzero at the generic point because a symmetric algebra over a field is a domain. It descends to $X$ since $(\nu_*\mathcal O_Z)^{\rm Gal}=\mathcal O_X$. Embedding the symmetric power into a tensor power gives

$$
\mathcal O_X\big(d_0(R-al)A\big)
\hookrightarrow (\Omega_X^1)^{\otimes i d_0}.
\tag{6}
$$

Choose $r$ so large that $R-al>ct$ for all the finitely many $n,e$. All other degree bounds in the disk construction can be met simultaneously. The left side of (6) is big, so $i>0$. Now use [Campana–Păun in the form proved by Schnell, Sections 1–3](https://arxiv.org/abs/1704.03034). The canonical bundle is big and every torsion-free quotient of $\Omega_X^1$ has pseudo-effective first Chern class. For a movable curve class $\beta$ the maximal slope of $\Omega_X^1$ is therefore at most $K_X\cdot\beta$, by the nonnegative slopes of all Harder–Narasimhan factors. Maximal slopes add under tensor product. Applying this to (6) gives

$$
d_0(R-al)A\cdot\beta\ \le\ i d_0 K_X\cdot\beta .
$$

Thus $(K_X-cA)\cdot\beta\ge0$ for every movable curve class. [Duality of cones](https://arxiv.org/abs/math/0405285) proves (4). In particular the degree of the field extension cancels. This agrees with the positivity argument in *Four exceptional sets on a single smooth hypersurface*, now for a tuple upstairs on an arbitrary proper space.

All algebraic implications also hold over algebraically closed extensions of $\mathbf C$. For the positivity step one may transport the smooth projective model, the line bundle and the nonzero map (6) to $\mathbf C$ from a finitely generated field of definition. To see why the conclusion returns to the original field, for rational $c$ add any positive rational multiple of an ample class defined on this model. The sum is big over $\mathbf C$, and bigness transfers by invariance of dimensions of sections under extension of fields. Let the added multiple decrease to zero. For real $c$ one can use a slightly larger rational value in the choice of $r$.

## 5. Families

Apply (4) to the tuple $G_j$ on any integral $Y\subset H$ satisfying (1). It must vanish. For the family statement we give the argument to include nilpotent parameters. First work over a Noetherian local base $(D,\mathfrak m)$ at the specified point, with $L=f^*\mathcal O(1)$ on $T$. Suppose inductively the sections $f^*G_j$ lie in $\mathfrak m^v L^a$, starting at $v=0$. By flatness their classes modulo $\mathfrak m^{v+1}$ lie in the sections of

$$
L_{\rm fiber}^a\otimes_{D/\mathfrak m}(\mathfrak m^v/\mathfrak m^{v+1}).
$$

If one is nonzero, extend to the geometric point and apply a linear functional on the coefficient space retaining some nonzero entry. This gives a nonzero tuple satisfying the relation of (4) on the geometric fiber. By (4) it vanishes on every component with positive-dimensional image. On each contracted integral component the sections are constant in the trivialization at the image point, since the component is proper. Vanishing thus propagates across all components by connectedness and holds on the fiber by reducedness. This contradiction proves the induction step.

Krull intersection gives vanishing in every stalk over the given fiber. The support of the pulled-back image ideal is closed and its projection is closed by properness, giving the required neighborhood. For arbitrary bases descend the proper flat finitely presented family and its map locally to a finitely generated algebra by the usual [limit theorems for schemes](https://stacks.math.columbia.edu/tag/01ZB). One may use the original geometric point by composition with the map to that stage, since the geometric fiber and its morphism are unchanged. Pull back the neighborhood obtained there. This proves the theorem.

## 6. Consequences for moduli

Take $c>2g_0-2$ with $c>0$. In a stable map of genus at most $g_0$, every moving component has image of geometric genus at most $g_0$ by Riemann–Hurwitz. Thus (1) holds for every such image. Applying the family assertion at every base point yields an isomorphism of classical stable-map stacks

$$
\overline{\mathcal M}_{g,m}(S,d)\ \simeq\
\overline{\mathcal M}_{g,m}(H,d)
\qquad (0\le g\le g_0,\ m\ge0,\ d>0).
$$

The same equation works for all positive degrees and in higher dimension. For example take **all** smooth connected projective varieties $V$ of all dimensions having no dominant rational map to any positive-dimensional variety of general type. For each such $V$ the nonconstant morphism schemes from $V$ to $S$ and to $H$ agree, including their nilpotent structure. Indeed apply the theorem to the universal family on the nonconstant locus, which is open by constancy of the intersection degree with a fixed ample polarization of $V$. Each positive-dimensional image fails to be of general type by assumption. This applies in particular to varieties with numerically trivial canonical class. A dominant rational map from such a variety to a smooth projective variety of general type would, by taking the exterior power of its differential on the regular domain and extending in codimension two, give a line subsheaf of a cotangent tensor of positive degree against an ample complete-intersection curve. Here [Campana–Păun, Theorem 1.2](https://arxiv.org/abs/1508.02456) for the whole tangent bundle gives pseudo-effective quotient determinants since the canonical bundle is pseudo-effective. Thus the maximal cotangent slope is zero, ruling this out.

More generally the theorem applies to families of maps generically finite on each moving component with uniformly bounded canonical volumes of their smooth models. Indeed after resolving the dominant map to the resolved image, the canonical divisor dominates the pulled-back canonical divisor by ramification. If the image model is of general type, its canonical volume is bounded by the source volume divided by the generic degree. Taking $c$ greater than both one and the prescribed volume bound forces (1). Together these consequences concern ordinary families of maps and make no identification of derived obstruction theories.

## 7. All maps from sources of bounded birational type

For any birationally bounded class of integral sources the generically finite hypothesis can be dropped. More precisely, increase $c$ once for the class. Then **every** positive-dimensional image of a source in the class satisfies (1), including the closures of images of rational maps. Thus the same family comparison holds when the moving components belong to the class, regardless of the relative dimension of their maps.

To see this, take smooth projective birational representatives $V$ in finitely many smooth projective families of finite type, with relative very ample classes $B$. Such models follow from birational boundedness by resolving over the generic points, spreading out and applying Noetherian induction. If needed, one first makes a generically finite base change to define the geometric components and their resolutions, then shrinks so all components are covered and the resulting models are smooth with fiberwise birational maps. There are a uniform integer $m>0$ and degree bound $D$ such that $B^{\dim V}\le D$ and each $\Omega_V^j$ embeds into a sum of copies of $\mathcal O_V(mB)$. Indeed one can generate its twisted dual on the families by relative Serre generation on a finite affine cover of the bases.

Suppose a dominant rational map $V\dashrightarrow X$ to a resolution of the image $Y$ had $K_X-cA$ pseudo-effective. Resolve the map by $\tau:V'\to V$, obtaining $g:V'\to X$. With $d=\dim V$ and $j=\dim X>0$, the determinant of the differential induces a nonzero map from the line bundle of the divisor $\tau_* g^*K_X$ into $\Omega_V^j$. Here one uses the rational map on its regular domain and extends in codimension two. In particular

$$
mD\ \ge\ g^*K_X\cdot (\tau^*B)^{d-1}
\ \ge\ c\,g^*A\cdot(\tau^*B)^{d-1}\ \ge\ c .
$$

The middle inequality uses pullback of pseudo-effective classes by a dominant morphism and nefness. The last intersection without $c$ is a positive integer because the moving system cuts a nonzero divisor on $V$. Taking $c>mD$ proves the assertion.

By [Hacon and McKernan on birational boundedness](https://arxiv.org/abs/math/0504327), this includes **all smooth projective varieties of general type of fixed dimension and bounded canonical volume**, even after arbitrary birational modifications. By [Hacon, McKernan and Xu on boundedness of stable pairs](https://arxiv.org/abs/1412.1186), it also includes the irreducible components of all connected stable varieties of fixed dimension and fixed canonical volume. Consequently, over the moduli of those stable sources, the functors of families equipped with nonconstant classical morphisms to $S$ and to $H$ agree in every degree. Stability here is a condition on the source itself. No properness claim for the extra morphism data is needed.
