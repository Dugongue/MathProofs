# A finite list of subgroup directions for formal logarithmic intersections

Let $S$ be of finite type over a field $k$ of characteristic zero. Let $\mathcal G$ be a smooth separated commutative group scheme of finite type over $S$, in an extension
$$
 0\longrightarrow\mathcal V\longrightarrow\mathcal G
    \xrightarrow{\rho}\mathcal M\longrightarrow0,
$$
where $\mathcal V$ is a vector group and $\mathcal M$ is semiabelian. Let $\mathcal X\subset\mathcal G$ be closed. We write $G,V,M,X$ in a geometric fibre and $\mathfrak g=\operatorname{Lie}G$.

For a connected algebraic subgroup $B\subset M$, let $C(B)$ be the smallest connected algebraic subgroup of $G$ mapping onto $B$. Its existence is recalled below. Given a point $x\in X$ and a linear subspace $U\subset\mathfrak g$, put
$$
 d_B(x)=\dim_x\big(X\cap(x+\rho^{-1}B)\big),
 \qquad
 c_B(U)=\dim C(B)-\dim\big(U\cap\operatorname{Lie}C(B)\big).
$$

**Theorem.** There is a finite list of algebraic families of positive-dimensional connected subgroups $B$ of $\mathcal M$, each defined over a finite cover of a locally closed part of $S$, with the following property. In every geometric fibre, take all members supplied by these covers there. For **every** $x\in X$ and **every** $U$, the formal germ at $0$ of
$$
 \{t\in U:x+\exp_G(t)\in X\}
 \tag{1}
$$
is contained, on reduced supports, in
$$
 \ker d\rho\quad\cup\!
 \bigcup_{\substack{B\ \mathrm{on\ the\ list}\\d_B(x)>c_B(U)}}
       (d\rho)^{-1}\operatorname{Lie}B.
 \tag{2}
$$

More precisely, a single positive power of the product of the linear ideals in (2), restricted to $U$, is contained in the ideal of (1), with the exponent uniform in the fibre, $x$ and $U$.

Here the exponential is formal and denotes the inverse of the characteristic-zero formal logarithm. The list depends on the given algebraic family. In particular the directions on the list for one fibre do not depend on the translating point or on the logarithmic subspace. Even for the trivial family of groups, a priori the possible directions may range over infinitely many abelian subvarieties or subtori. The vector directions may vary continuously, which is why (2) is stated after projection.

For example if $G$ is the universal vector extension of an abelian variety $A$ and $B\subset A$ is an abelian subvariety of dimension $b$, then $\dim C(B)=2b$. Hence only members with
$$
 2b\le \dim_x X+\dim U-1
 \tag{3}
$$
can occur in the union. The bound is valid without simplicity. For $G$ itself semiabelian the analogous inequality uses $b$ in place of $2b$.

## 1. Directions and their lifts

Work in an algebraically closed field of characteristic zero. For $B\subset M$ set $L=\rho^{-1}B$. Take a basis of the homomorphisms $L\to\mathbb G_a$. They are determined by restriction to $V$ since $B$ has no additive quotient. These restrictions are independent linear forms, so the resulting vector quotient splits on a subspace of $V$. Its kernel is connected and maps onto $B$. Any connected subgroup $H$ mapping onto $B$ has $L/H$ a vector group, since $V$ maps onto it. The kernel just constructed lies in $H$. This proves existence and minimality of $C(B)$.

For the universal vector extension, the vector kernel is $H^1(A,\mathcal O_A)^\vee$. On pulling back to $B$, the map classifying one-dimensional pushouts is restriction of coherent cohomology
$$
 H^1(A,\mathcal O_A)\longrightarrow H^1(B,\mathcal O_B),
$$

surjective by Poincaré reducibility in characteristic zero. Its kernel consists exactly of those linear forms extending to homomorphisms on $L$, by the splitting criterion for a pushout. Thus $C(B)$ has $b$-dimensional vector kernel, proving the formula used in (3). Here we use the standard description of universal vector extensions, for example [Bost, *Algebraization, transcendence, and D-groups*](https://www.imo.universite-paris-saclay.fr/~jean-benoit.bost/Accueil_files/AlgTranscDDef20130107bis.pdf#page=27).

We will need two facts about $M$.

* Its connected subgroups form a countable collection. In a torus this follows from the character lattice, and in an abelian variety from Poincaré reducibility and finite generation of the endomorphism group. In the extension, specify the identity component of the intersection with the torus and the abelian image. After quotienting by that torus component, the remaining subgroup maps isogenously to the abelian image. It is unique if it exists. Indeed two such lifts agree after pullback to a common isogeny cover, since their difference maps from an abelian variety to a torus. The connected component of the fibre product supplies such a cover.
* No new connected subgroups arise over larger algebraically closed fields. One proof uses Zariski density of torsion in any semiabelian variety. Its torus torsion is dense, and its torsion maps onto the torsion of its abelian quotient by divisibility of the torus. All geometric torsion belongs to the smaller field, and the closure of any collection of such points commutes with algebraically closed extension, as is seen by expanding coefficients in a basis. Apply this to the subgroup in question.

The minimal lift is also unchanged under algebraically closed extension. To see this, a homomorphism to $\mathbb G_a$ defined over a larger field spreads over a finitely generated algebra over the smaller field. If its restriction to the vector subgroup were outside the span of the old restrictions, the same would hold on a nonempty open, hence at a closed point. This is impossible.

## 2. An inequality for a single arc

We include the differential argument, following the method of J. Ax, *Some topics in differential algebraic geometry. I. Analytic subgroups of algebraic groups* (1972). Let $t(z)\in zU[[z]]$ be an arc of (1) over an algebraically closed coefficient field $K$, with nonzero projection to $\operatorname{Lie}M$. Let $Y$ be the Zariski closure in $G$ of $\exp t(z)$ and $H$ the closed subgroup generated by $Y$. The variety $Y$ is irreducible and contains zero. Thus $H$ is connected. Write $B=\rho H$, of positive dimension.

The restrictions to $Y$ of invariant forms on $H$ are linearly independent over $K$ when the original forms are independent. Indeed some finite sum of copies of $Y-Y$ dominates $H$, by stabilization of the dimensions of their irreducible sum closures. If an invariant form vanishes on $Y$, its pullback by this sum map vanishes by additivity. Pullback by a dominant map is injective on rational differentials in characteristic zero.

Take a basis of the invariant differentials annihilating $U\cap\operatorname{Lie}H$. Its restrictions to $Y$ all kill the arc derivation
$$
 K(Y)\hookrightarrow K((z))\xrightarrow{d/dz}K((z))
$$
by the formal logarithm equation. They are independent even over $K(Y)$. In fact take a maximal function-field independent sublist $\omega_1,\ldots,\omega_l$. If another form equals $\sum f_i\omega_i$, exterior differentiation gives $\sum df_i\wedge\omega_i=0$ because invariant forms on a commutative group are closed. Contract with the arc derivation while retaining the remaining differential slot over $K((z))$. This gives $\sum f_i'\omega_i=0$, forcing $f_i'=0$, hence $f_i\in K$. That contradicts independence over $K$.

The derivation is nonzero since the arc is nonconstant. Hence
$$
 c_B(U)
 \le \dim H-\dim(U\cap\operatorname{Lie}H)
 \le \dim Y-1\le d_B(x)-1.
 \tag{4}
$$
The first inequality uses $C(B)\subseteq H$ and monotonicity of projected dimension in $\mathfrak g/U$. The last uses $x+Y\subset X\cap(x+\rho^{-1}B)$ and $0\in Y$. Finally $d\rho(t(z))\in\operatorname{Lie}B[[z]]$ by functoriality of formal logarithms.

## 3. From arcs to finitely many directions at a geometric generic point

We may extend an algebraically closed coefficient field further so that it is uncountable. In the formal power series ring on $U$, consider any minimal prime of the ideal of (1). We claim its formal component either has zero projection or is contained in the inverse image of the Lie algebra of a single $B$ satisfying (4).

If it is not, list the vertical subspace and all the indicated inverse images, a countable collection by Section 1. In the complete local domain $R$ of the component, for each listed subspace choose one of its linear equations nonzero in $R$. Call the resulting elements $f_i$. The domain has positive dimension $l$, since zero-dimensional reduced components are supported at the origin.

There is a formal arc avoiding simultaneous containment in **any one** of the listed subspaces. To see this, take a finite injective local normalization map
$$
 K[[u_1,\ldots,u_l]]\longrightarrow R
$$
given by a system of parameters (formal Noether normalization). For each $i$ there is a nonzero series $g_i$ in the source lying in $(f_i)R$, by integrality and the domain property. Choose a line $u_j=a_j z$ on which none of these series vanishes identically, by avoiding the zero sets of their lowest homogeneous parts. This is possible over an uncountable field, for instance using coordinates algebraically independent over the countable field generated by those coefficients over $\mathbb Q$.

Take a prime of $R$ over the kernel of this substitution. Its one-dimensional quotient avoids every $f_i$. Normalizing this complete local curve gives an embedding into a one-variable formal power series ring over $K$. This supplies the required arc, contradicting Section 2. The claim follows.

Taking one witness for each nonvertical minimal prime proves (2) with finitely many $B$ at the given point. A power of the product ideal lies in the germ ideal by Noetherianity.

## 4. Spreading a formal inclusion

Here is the elementary uniformity argument. Let $R$ be an integral domain with field of fractions $L$, and $F_1,\ldots,F_a\in R[[t_1,\ldots,t_m]]$. A finite list of series over $R$ belonging to their ideal over $\overline L[[t]]$ belongs to their ideal over $R[1/r][[t]]$ for some nonzero $r\in R$. This remains true if membership is known over an arbitrary extension of $L$.

First descend membership to $L[[t]]$ by applying a linear projection of the extension onto $L$, fixing $L$, coefficient by coefficient to the multipliers. Order monomials by degree and then lexicographically, using the least term as initial. The initial monomials of elements of the ideal over $L[[t]]$ generate a finitely generated monomial ideal. Choose finitely many combinations of the $F_i$ realizing generators. Truncating the multipliers to the degrees of these initial terms leaves the initial terms unchanged. After one localization these combinations are defined with polynomial multipliers and have unit leading coefficients.

Now successively cancel the initial term of each given series by these fixed combinations. Every remainder still lies in the ideal over $L[[t]]$, so its initial monomial can be canceled. All coefficients stay in the same localization. Since only finitely many monomials have bounded degree, an infinite sequence of cancellations converges formally, giving membership with coefficients in $R[1/r][[t]]$. Thus the inclusion can be specialized throughout a nonempty open, despite involving infinitely many coefficients.

## 5. Uniformity over all three parameters

Parametrize $(s,x,U)$ by the relative Grassmannians of $\operatorname{Lie}\mathcal G$ pulled back to $\mathcal X$, with one for each relative rank. On each irreducible reduced parameter variety $P$ it suffices to prove the result over a nonempty open of $P$, by Noetherian induction. Let $S_0$ be the closure of its image in $S$ with the reduced structure. The geometric generic point of $P$ gives a fibre over an algebraically closed extension of the function field of $S_0$.

Apply Section 3 at this point using an uncountable algebraically closed extension. The finitely many groups $B_i$ and their minimal lifts $C_i$ are defined over a finite extension of the function field of $S_0$ by Section 1. After shrinking $S_0$ to a nonempty open they therefore spread to a finite cover of this open. Shrink further as needed so they are smooth connected subgroups fibrewise, $B_i$ are positive dimensional and $C_i$ map onto $B_i$. These are open or constructible conditions holding generically, using the finite-type models of the subgroup inclusions, group laws, and Chevalley's theorem for surjectivity. In special fibres $C_i$ need only contain the minimal lift.

Take an irreducible component of the pullback of $P$ to this finite cover that dominates $P$ and corresponds to the chosen field embedding at the generic point. Shrinking on this component is harmless. Its image still contains a dense open of $P$, and geometric points of that image have lifts. On this component keep the strict inequalities
$$
 d_{B_i}(x)>\dim C_i-\dim(U\cap\operatorname{Lie}C_i)
$$
by shrinking, since the local fibre dimensions at the marked points and the linear ranks are constructible. This implies $d_{B_i}(x)>c_{B_i}(U)$ by minimality in every remaining fibre.

Work on a dense affine open with coordinate ring $R$ and chosen frames for the vector bundles in question. The ideal of (1) is given by finitely many series over $R$. Indeed use relative étale coordinates around the identity for the smooth group and translate local equations of $\mathcal X$ near $x$ back to the identity. In these coordinates the formal logarithm and its inverse have coefficients in $R$ and commute with specialization. One can integrate the invariant differential matrix term by term, using closedness and the rational denominators available in characteristic zero, then invert the series with identity linear term. Restrict the result of the substitution to the tautological subspace $U$. The linear ideals in (2) for the chosen groups also have generators defined over $R$, using frames for the quotient Lie algebras.

A single power of the product of these linear ideals satisfies the desired inclusion geometrically at the generic point. Apply Section 4 to its finitely many generating polynomials. This proves the inclusion on a nonempty open. Adding further admissible directions only decreases the product ideal. Combining the finite lists from Noetherian induction and taking the maximum of the exponents now proves the theorem. $\square$

### Context

The anonymous project *gln* formulates a finiteness question for atypical intersections in a [universal mixed setting](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ZilberPink/UniversalFamily/Statement.lean). Here the logarithmic subspace may be arbitrary. The finite list controls a formal germ at each translating point, with a strict inequality needed before a direction enters the union. This does not imply finiteness of all special translates or of optimal subvarieties. The proof is informal.
