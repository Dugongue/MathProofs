# All linear witnesses for the three-slot construction

We determine the full linear transporter for the quadratic systems in the signed construction with pairs and triples in [Cycle](Cycle.md), before the all-one conversion. Over a field this gives exact multiplicities of the isomorphisms of the completed point sets, including the ambiguity from redundant coordinates. The calculation also holds over arbitrary commutative base algebras, so it recovers the infinitesimal witnesses of the systems.

## 1. Statement

Take a field $k$, positive-dimensional finite-dimensional spaces $X,Y,Z$ and two bilinear maps $T,T':X\times Y\to Z$. A tensor witness is a triple of invertible maps $(A,B,D)$ satisfying

$$
T'(Ax,By)=D T(x,y).
$$

Set $E_1=X$, $E_2=Y$, $E_{2+i}=k$ for $1\le i\le3$. Take five spaces $R_j$ of distinct dimensions $d_j$ larger than every $\dim E_\ell$, as in [Cycle](Cycle.md). Use

$$
V=X\oplus Y\oplus k^3\oplus Z^3\oplus\bigoplus_{j=1}^5 R_j,\qquad
(e_1,e_2,e_3,e_4,e_5)=(x,y,u_1,u_2,u_3).
$$

Write $r_j\in R_j$, $z_i\in Z$ for the other variables. Let $\mathcal Q_T$ be the span of the scalar components of the quadratic map

$$
q_T=\left(T(x,y)+\sum_{i=1}^3u_i z_i,\quad (e_j\otimes r_j)_{j=1}^5\right).
$$

We call the components of the five products the tag forms. Use any commutative $k$-algebra $S$ with identity and extend all spaces and forms to $S$. A linear witness is an invertible map $F$ with $F^*\mathcal Q_{T'}=\mathcal Q_T$. We use homogeneous polynomials, so this definition is functorial even over rings with nilpotents.

**Theorem.** The following formulas give each linear witness exactly once.

$$
\begin{aligned}
x'&=Ax,\qquad y'=By,\qquad u_i'=a_i u_i,\qquad r'_j=L_j r_j,\\
z'_i&=a_i^{-1}\left(Dz_i+H_i r_{2+i}+\sum_{\ell=1}^3 K_{i\ell}u_\ell\right).
\end{aligned} \tag{1}
$$

Here $(A,B,D)$ is any tensor witness, $a_i$ are arbitrary units, $L_j$ are arbitrary automorphisms of $R_j$, $H_i:R_{2+i}\to Z$ are arbitrary linear maps, and the $Z$-valued array $K$ has $K_{ii}=0$ and $K_{i\ell}=-K_{\ell i}$. In characteristic two the diagonal is still required to vanish.

These are identities of functors. In particular the automorphism group of the tensor is a retract of that of the quadratic system, and the extra parameters are products of general linear groups, unit groups and affine spaces as schemes. This last product description is for the underlying schemes, with composition given by the formulas.

## 2. Intrinsic tags over a field

For a quadratic $f$ write $b_f(v,w)=f(v+w)-f(v)-f(w)$. First work over any field extending $k$. Write $f\in\mathcal Q_T$ as a functional $\phi$ on the output and five tag terms, each given by a matrix between its two blocks. These data are unique by the coefficients of $u_1 z_1$ and the tag monomials.

If $\phi\ne0$, restriction of $b_f$ to the scalar variables and the three copies of $Z$ has rank six. If $\phi=0$, its rank is twice the sum of the matrix ranks of the five tags. Thus polar rank two picks out exactly nonzero products $\alpha(e_j)\beta(r_j)$ with both covectors nonzero, one tag at a time.

On the lines of rank-two forms join two distinct lines when the sum of suitable nonzero representatives has rank two. Distinct tags never join. Within one tag, rank-one products with one common factor join, and any two products can be connected by changing one factor at a time. This identifies the five tag systems as the spans of the five connected components.

Inside tag $j$ the largest dimension of a subspace consisting of products and zero is $d_j$. Indeed a sum of products with independent first factors and independent second factors has matrix rank two. Consequently a linear space consisting of rank-one matrices and zero must have a common first factor or a common second factor. To see this for dimension at least two, choose two independent products in the space. If they have a common first factor, a third product with a different first factor would need its second factor proportional to each of their independent second factors. The other case follows by interchanging the roles. This proves the assertion, including when $\dim E_j=1$.

It follows that each tag is identified by its own $d_j$. Its dimension-$d_j$ product subspaces are precisely $\alpha\cdot R_j^*$ for lines of covectors $\alpha\in E_j^*$. Their common linear divisor, unique up to scale, is $\alpha$ since $d_j>1$. Unique factorization of polynomials then identifies both factor spaces under pullback. Indeed the pulled-back common divisors span $E_j^*$, and division in each product subspace recovers $R_j^*$. Thus any field witness has separate invertible blocks on the $e_j$ and the $r_j$, without contributions there from any other variable.

## 3. No additional mixing over rings

Localize at a maximal ideal of $S$. Reduction to the residue field gives the previous conclusion. Fix one product of coordinate functions on $E'_j$ and $R'_j$ and denote its pullback by $f=ab$ with $a,b$ the respective pulled-back linear factors. There are vectors $v\in E_j$ and $w\in R_j$ on which the two-by-two evaluation matrix of $(a,b)$ is invertible. This follows from the separate invertible blocks modulo the maximal ideal. In particular

$$
b_f(v,h)=b_f(w,h)=0\quad\Longrightarrow\quad a(h)=b(h)=0 \tag{2}
$$

since $b_f(v,h)=a(v)b(h)+b(v)a(h)$ and likewise for $w$.

Choose any $i$ with $2+i\ne j$. For $h$ in the $i$th copy of $Z$ both pairings on the left of (2) vanish for every member of $\mathcal Q_T$. Hence $a,b$ vanish on that copy of $Z$. Pairing it instead with the $u_i$ axis shows the functional $\phi$ of $f$ is zero exactly over the local ring. This avoids any rank inference involving nilpotents.

Now apply (2) to every $h$ outside the pair of blocks, meaning $h$ in the direct sum of all other coordinate spaces. All mixed pairings with $v,w$ vanish for tag forms. Thus both factors depend only on $E_j\oplus R_j$. The polynomial $ab$ vanishes on $E_j$ alone and on $R_j$ alone. On $E_j$ the restriction of $a$ has a unit coefficient. By an invertible change of coordinates it becomes one variable, and multiplication by that variable is injective on the polynomial ring. Hence $b$ vanishes on $E_j$. Likewise $a$ vanishes on $R_j$.

This holds for every coordinate product and at every maximal ideal. Vanishing of the forbidden entries and invertibility of the diagonal blocks follow globally. In particular the entire tag subsystem is preserved. The quotient by that subsystem gives the invertible output map $D$ by duality. In coordinates,

$$
T'(Ax,By)+\sum_i a_i u_i z'_i
=D\left(T(x,y)+\sum_i u_i z_i\right)+\sum_j M_j(e_j,r_j)
$$

for some bilinear $Z$-valued maps $M_j$. The $xy$ terms give the tensor identity. Comparing the $u_i z_\ell$ terms specifies the whole dependence of each $z'_i$ on $Z^3$. The $u_i x$ and $u_i y$ terms force the corresponding contributions to vanish. Of the $u_i r_j$ terms only $j=2+i$ can survive. The remaining scalar products give the alternating array of (1) by comparing the coefficients of $u_i^2$ and $u_i u_\ell$. Conversely (1) is invertible by its block structure, preserves the tag system and transforms the output as displayed. This proves the theorem.

## 4. Redundant coordinates and projective witnesses

Let $\pi:\widetilde V\to V$ be a split coordinate surjection as in [Cycle](Cycle.md), with $N=\ker\pi$ and $h=\dim N$. Use the corresponding primed notation and suppose the kernel ranks agree. Over every $S$ the common polar radical of $\mathcal Q_T$ is zero. Pairing with the coordinate vectors of all tags first forces all $e_j,r_j$ to vanish, and pairing with the scalar axes then kills the three remaining vectors. Thus the common polar radical of $\pi^*\mathcal Q_T$ is exactly $N$ after every base change.

Consequently in chosen splittings $\widetilde V=V\oplus N$, each linear witness on the larger spaces has the unique form

$$
(v,n)\longmapsto(Fv,\ Mv+Ln),
\qquad M:V\to N',\qquad L:N\xrightarrow{\sim}N',
$$

where $F$ is given by (1). Necessity follows by descending through the polar radicals. Sufficiency follows by pullback. For automorphisms fix the same splitting on the two sides.

Both $a_1$ and the induced maps $(A,B,D)$ are multiplicative under composition. In the quotient by common invertible scalar multiplication there is a unique representative with $a_1=1$. Equivalently the projection from scalar classes onto tensor witnesses is

$$
(A,B,D,a_1)\longmapsto (a_1^{-1}A,\ a_1^{-1}B,\ a_1^{-2}D).
$$

It is split by setting all $a_i=1$, taking the identity on each tag space, zero for all the free linear and alternating terms and the identity in fixed kernel coordinates. This also describes the scalar quotient as a scheme since the unit coordinate supplies a global normalization.

Over $\mathbb F_q$, for each fixed tensor witness the number of projective lifts, in the sense of invertible linear maps modulo scalars, is therefore

$$
(q-1)^2
\left(\prod_{j=1}^5 |\mathrm{GL}_{d_j}(\mathbb F_q)|\right)
|\mathrm{GL}_h(\mathbb F_q)|
q^{(\dim Z)(d_3+d_4+d_5+3)+h\dim V}.
$$

When $h=0$ the associated group has order one. This counts isomorphisms of the completed point sets induced by projective linear maps of the whole ambient space, with distinct ambient projectivities counted separately. For those signed systems in the prime-field incidence model of [Completion, §1](../CurvatureComplexity/Completion.md) it counts the lifts to homeomorphisms modulo isotopy, since the labels forgotten after completion are precisely replaced by the incidence structure and the marked point set.

For this last interpretation the degree-two equations must be the full space of quadrics vanishing on the given seeds, as is proved in [Cycle](Cycle.md). Indeed the span of the squares of the seeds is unchanged by completion. Its annihilator among quadratic polynomials is exactly the quadratic system, so a projectivity preserving the completed sets preserves the systems and conversely. Over nonfields the result above concerns base change of these polynomial systems. It requires no identification of polynomial identities with tests on the ring's points.

## 5. Local lifting and singularities

Write $\mathcal T$ for the tensor transporter scheme, and $\mathcal W$ for the scalar-normalized linear witness scheme on $\widetilde V$. These schemes are defined by finitely many coefficient equalities with the invertibility determinants inverted. In the case of $\mathcal W$, testing pullback on the listed basis of quadrics and requiring the resulting coefficient matrix to be invertible expresses exact subspace transport. The expansions giving (1) and the block expression on the redundant coordinates are functorial inverses to extraction of those blocks. Thus the projection $\mathcal W\to\mathcal T$ is a product projection with fiber a nonempty open subset of affine space of dimension

$$
b=2+\sum_{j=1}^5d_j^2+(\dim Z)(d_3+d_4+d_5+3)+h\dim V+h^2.
$$

In particular the projection is smooth of relative dimension $b$, even when $\mathcal T$ is nonreduced. At any rational witness $w$ above $t$, the completed local ring is

$$
\widehat{\mathcal O}_{\mathcal W,w}
\simeq \widehat{\mathcal O}_{\mathcal T,t}[[s_1,\dots,s_b]] .
$$

This follows by translating the free coordinates to their values at $w$ and completing the polynomial ring, since the inverted determinants are units there. Thus tangent dimensions increase by $b$ and regularity is preserved and reflected, by the dimension and embedding dimension formulas for power series rings.

Concretely, suppose $S\to S_0$ is a surjective algebra map with nilpotent kernel and a normalized witness over $S_0$ is fixed. A lift of that witness over $S$ exists precisely when its extracted tensor witness lifts. For any proposed tensor lift the remaining coordinates may be lifted arbitrarily since units lift across nilpotent ideals. More particularly, for a fixed normalized witness over $\mathbb F_q$ and an integer $l\ge1$, the number of its lifts over $\mathbb F_q[t]/(t^l)$ is the number of lifts of its tensor witness multiplied by $q^{b(l-1)}$.

These formulas compare the quadratic systems before further modifications of the seed list. If an additional construction changes the space of all annihilating quadrics, the lift count for that new space requires a separate argument.

