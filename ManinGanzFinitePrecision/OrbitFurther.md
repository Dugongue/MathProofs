# Point orbits in Kodaira dimension zero via a rank-seven K3 pencil

*Research draft for independent verification. This refines [the point construction](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/Points.md) using [the companion group construction](AlgebraFurther.md).*

## 1. Proposed result

There exist a fixed smooth projective geometrically integral $W/\mathbb Q$ and a closed embedding $p\colon\mathbb P^1\hookrightarrow W$ over $\mathbb Q$ with all the following properties.

* $W_{\mathbb C}$ is simply connected of Kodaira dimension zero. It is a blowup of a product of K3 surfaces in a disjoint union of smooth centers.
* The full geometric automorphism group is finitely generated and all its elements are defined over $\mathbb Q$.
* On rational parameters $s,t$ the following conditions are equivalent over every field of characteristic zero.

$$
\begin{aligned}
 &\exists a\in\operatorname{Aut}(W)\quad a(p(s))=p(t),\\
 &\operatorname{Bl}_{p(s)}W\simeq\operatorname{Bl}_{p(t)}W,\\
 &W\setminus\{p(s)\}\simeq W\setminus\{p(t)\}.
\end{aligned}
$$

This relation is universal among computably enumerable equivalence relations. Comparison to $p(1)$ is c.e.-complete. The isomorphism tests are unmarked. Every dominant morphism between these point blowups is an isomorphism.

The geometric step is to produce a K3 surface with prescribed actions on two conics and a common fixed point, controlling the full stabilizer by a Picard rank computation. This eliminates the projective bundle of the earlier point construction. The calculation with a quadric of determinant $-1/4$ in §4 is central to the proof.

## 2. The pencil

Use two nonsingular split quadratic forms $q_0,q_\infty$ in three variables as in [the point construction, §§2–3](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/Points.md). Their pure-square coefficients are nonzero. By diagonal rescalings and scalar multiplication we may take both values at $(1,1,1)$ to be one and the three pure-square coefficients of $q_0$ pairwise distinct. The equation of degree $(2,2,2)$ on the product of three projective lines is
$$
 q_0(x,y,z)+R(x,y,z)+x^2y^2z^2q_\infty(1/x,1/y,1/z)=0
$$
in affine coordinates, where $R$ is a homogeneous cubic with individual exponents at most two. The all-zero and all-infinite vertices are ordinary nodes. For $x=at,y=bt,z=t$ divide by $t^2$, giving
$$
 F+tR(a,b,1)+t^2G,\qquad
 F=q_0(a,b,1),\quad G=a^2b^2q_\infty(1/a,1/b,1).
$$

Let $P=(1,1,1)$ and put $u=a-1,v=b-1$. Fix a cubic $R_0$ such that the two-jet at $u=v=0$ of $R_0(a,b,1)+2\sqrt{FG}$ vanishes, using the square root one there. These are six independent rational affine conditions. First jets are supplied by $ab,a^2b,ab^2$ and the three terms $(a-b)^2,a(b-1)^2,b(1-a)^2$ span the second-order corrections. For a column $h=(d,e)^t$ and parameter $\delta$ put
$$
\begin{aligned}
 \Delta&=(x-y)(y-z)(z-x),\\
 Q_h&=-de(x-y)^2z+e(d+e)(y-z)^2x+d(d+e)(z-x)^2y,\\
 R&=R_0-Q_h+\delta\Delta .
\end{aligned}
$$
Take $h$ general with $de(d+e)\ne0$, holding it fixed while varying $\delta$.

Near $P$ divide once more by $t$. Then $F/t+tG-2\sqrt{FG}$ is a square $w^2$ in the local analytic coordinate $w=(t\sqrt G-\sqrt F)/\sqrt t$. Writing $L=du+ev$, the identity
$$
 Q_h(a,b,1)=L^2+(d+e)uvL
$$
shows that the tangent cone is $w^2-L^2$, split over $\mathbb Q$. The cubic $\Delta(a,b,1)$ is nonzero along the null direction $w=L=0$ away from the origin. Thus except at one $\delta=\delta_*(h)$ the point is of type $A_2$, resolved by one blowup with exceptional lines $E_+,E_-$ crossing at a rational point $o$. Indeed the derivative in the exceptional parameter at the intersection is the nonzero cubic value. The other nodes give disjoint exceptional conics $C,D$. When there are no further singularities the resolution is K3 by adjunction, the hypersurface sequence and rationality of these double points. All pure-square coefficients at $P$ in the original translated coordinates are nonzero for general $h$, since scaling $h$ changes them by multiples of $d^2,e^2,(d+e)^2$ respectively.

## 3. The three fixed curves

The base of the pencil lies on the three pairwise coincidence surfaces. The full diagonal contributes only the three vertices, since its affine equation is $s^2(1-s)^2=0$. On $x=y$ write $x=y=s,z=sv$ in this paragraph. After division by $s^2$ the restriction is
$$
 f(v)+s\big(r_0(v)+\kappa(v-1)^2\big)+s^2 g(v)=0,
$$
where $f=q_0(1,1,v)$, $g=q_\infty(v,v,1)$, $r_0=R_0(1,1,v)$ and $\kappa=-(d+e)^2$. These polynomials have degree at most two and $r_0(1)=-2$. The analogous scalars for the other coincidences are $-d^2,-e^2$. Any two scalars vary dominantly as a pair.

For a general scalar this curve is geometrically irreducible. Its discriminant in $s$ is divisible by $(v-1)^2$ by singularity at $s=v=1$. Dividing gives a polynomial of degree at most two of the form
$$
 A(v)+2\kappa r_0(v)+\kappa^2(v-1)^2 .
$$
Its discriminant in $v$ has leading term $-8r_0(1)\kappa^3$, so it is nonsquare in $\mathbb C(v)$ for general $\kappa$. There is no vertical component since $f,g$ have finitely many common roots, none equal to one, and the middle coefficient can avoid vanishing there. No component is lost on the boundary. For the repeated coordinate zero or infinity the corresponding edge meets only its vertex by the pure-square coefficients. With the remaining coordinate infinite and the repeated one finite the equation is not identically zero by the same pure-square test at the zero vertex.

The curves are smooth away from the vertices by Bertini applied to the scalar variation. Indeed on $x=y$ the varying section $x(x-z)^2$ after homogenization vanishes only for the repeated coordinate zero or infinity or on the full diagonal. Thus every member of the $\delta$ pencil is smooth on $\Delta=0$ away from the vertices.

The double projections are finite for general $\delta$. A whole $x$-fibre with $y=z$ would meet the full diagonal at a vertex where the pure square rules it out. With $y\ne z$ either zero or infinity among the two gives an excluded edge by taking $x$ equal to that coordinate. Otherwise at $x=y$ and $x=z$ the equations uniquely specify two different restriction scalars in terms of $y,z$. The map to this pair has finite or empty fibres over a general pair by dimension. Hence for general $h$ there are at most finitely many candidates, each excluded by general $\delta$ since $\Delta$ does not vanish identically there. This applies to all three directions.

## 4. Singularities away from the fixed curves

We show that for general $h$ each finite singular parameter outside the exceptional event at $P$ gives just one additional node and smooths it transversely. The proof uses the variations in both entries of $h$ even though only the $\delta$ pencil is used afterwards.

### The determinant calculation

Work on $\Delta\ne0$. Some coordinate is finite nonzero, and by cycling the indices we may take it to be $z=t$. A cyclic change just cycles the triple $(d,e,-d-e)$, since the coefficients of $(x_i-x_j)^2x_k$ in $Q_h$ are minus the corresponding pairwise products. Use the regular coordinates
$$
 \alpha=1/(a-1),\qquad \beta=1/(b-1)
$$
including zero for an infinite ratio. Here $\alpha\ne\beta$. Writing $\Delta_0=\Delta(a,b,1)$, divide the original equation by $\Delta$ and obtain
$$
 B(t,\alpha,\beta)-h^t Q h+\delta=0,\qquad
 B=\frac{F/t+tG+R_0(a,b,1)}{\Delta_0},
$$
with common chart factors understood at infinity. Direct division gives
$$
 Q=\frac1{\alpha-\beta}
 \begin{pmatrix}
 \beta(\beta+1)&\alpha\beta+(\alpha+\beta)/2\\
 \alpha\beta+(\alpha+\beta)/2&\alpha(\alpha+1)
 \end{pmatrix},
 \qquad \det Q=-1/4 .
$$
Indeed the three squared-difference cubics divided by $\Delta$ are $\alpha-\beta$, $\alpha(\alpha+1)/(\alpha-\beta)$ and $\beta(\beta+1)/(\alpha-\beta)$. We recover $\alpha-\beta=Q_{11}+Q_{22}-2Q_{12}$ and $\alpha+\beta=Q_{22}-Q_{11}-1$. This identifies the ratio chart with an open of the smooth affine determinant quadric.

### Critical equations and their dimension

Write $\mathrm d_r$ for differentiation in the two ratios holding $t$ fixed. The critical equations before recovering $\delta$ are
$$
 F=t^2G,\qquad \mathrm d_r B=\mathrm d_r(h^t Q h).
$$
The first equation defines an irreducible surface on this chart. On the torus $F,G$ are irreducible nonassociate Laurent polynomials since they define smooth conics in direct and reciprocal coordinates with opposite Newton triangles. Thus the ratio is nonsquare and the primitive equation is irreducible. No boundary divisor is a component. At a zero ratio the direct conic does not vanish identically and at an infinite ratio its transformed coefficient is a nonzero pure square.

Over each point of this surface the second equation has finite fibres in $h$. Indeed under the trace pairing the cotangent space of the quadric is the space of symmetric matrices modulo the line through $Q^{-1}$. The second equation prescribes $hh^t$ modulo that line. A line in this direction meets determinant zero in at most two points since $Q^{-1}$ is invertible. Each matrix obtained has at most two presentations as $hh^t$. At $h^tQh\ne0$ the derivative with respect to $h$ is invertible. In fact the tangent plane to the cone of rank-one matrices at $hh^t$ consists of matrices $hk^t+kh^t$, and $Q^{-1}$ belongs to this plane exactly when $h^tQh=0$, by the derivative of the determinant.

We next exclude the latter degeneracy generically. At a fixed ratio point the nonzero $h$ satisfying $h^tQh=0$ give two possible lines of cotangent values, because
$$
 h^tQh=
 \frac{(\beta d+\alpha e)((\beta+1)d+(\alpha+1)e)}{\alpha-\beta}.
$$
At general ratios these two lines of differentials annihilate the tangents to the two pencils given by constant $\alpha/\beta$ and constant $(\alpha+1)/(\beta+1)$. Indeed when one factor vanishes we differentiate only that factor. The two linear factors are independent.

Approach a general point of $F=0$ with $G\Delta_0\ne0$ along the surface $F=t^2G$, allowing $t$ to tend to zero in its closure. The limit of $t\,\mathrm d_r B$ is $\mathrm d F/\Delta_0$. It belongs to neither of the two lines. On the smooth irreducible conic $F=0$ both ratio functions above are nonconstant. The first would otherwise put the conic in a line through $(1,1)$, and the second would put it in a reciprocal line whose closure of degree at most two passes through $(1,1)$, whereas $F(1,1)=1$. In characteristic zero each nonconstant function has nonzero differential at a general point. Thus the bad condition, locally a closed incidence with either line of covectors, fails generically. This also excludes the zero covector generically.

Consequently the bad part of the critical incidence has dimension at most one by finiteness of the fibres in $h$. We may similarly discard the subsets with $FG=0$ or a boundary ratio. On the remaining locus the critical incidence is smooth of dimension two. The $t$ derivative of $F-t^2G$ is nonzero and the other two equations have invertible derivative in $h$. For general $h$ its fibre is finite and reduced by generic smoothness in characteristic zero, discarding components whose images are not dense. These are the three critical equations for $B-h^tQh$ in the three point coordinates, up to units. Their nonsingular Jacobian at fixed $h$ is exactly nondegeneracy of the critical point.

### Separation of critical values

On a local branch of such critical points, differentiating its critical parameter $\delta=h^tQh-B$ with respect to $h$ gives the column $2Qh$ because the point derivatives vanish. If two distinct branches had identical critical parameter generically they would give the same $Qh$. This argument can be made on the fibre product over the $h$ plane of finite étale opens of the critical incidence. Both critical points lie in the torus, so we use the same $z=t$ chart.

Knowing $Qh$ and $\det Q$ uniquely determines the symmetric $Q$ when $h^tQh\ne0$. In a basis starting with $h$ one knows the first row and column, and the determinant specifies the last entry. We recover both ratios and then $t$ since $F/t+tG=2tG$ and $G\ne0$. Thus the two points coincide, a contradiction. After excluding the resulting proper closed subsets of the $h$ plane all critical values are distinct. Variation in $\delta$ is transverse because its coefficient is one.

The parameter $\delta_*(h)$ of §2 depends only on the direction of $h$, since the cubic term of $Q_h$ vanishes on $L=0$. Thus it cannot coincide generically with any of these critical parameters, whose radial derivative is $2h^tQh\ne0$.

## 5. The special member and the Picard number

Fix a general direction $h_0=(d_0,e_0)^t$ and put $h=c h_0$, $\lambda=c^2$. To study the fibre at $\delta_*$ after one blowup at $P$, choose affine vectors $(U(s),V(s))$ linear in $s$ with $d_0U(s)+e_0V(s)=s$ and nonzero constant vector in the null direction. Use the chart
$$
 u=rU(s),\qquad v=rV(s),\qquad w=rW .
$$
The strict transform near the crossing has equation
$$
 W^2-\lambda s^2
 +r\big(B_3(s,\delta)-\lambda(d_0+e_0)U(s)V(s)s\big)
 +r^2 B_4(r,s)=0 .
$$
Here $B_3,B_4$ are independent of $\lambda$, obtained from the cubic and higher terms of $R_0+2\sqrt{FG}+\delta\Delta_0$. At $\delta_*$ the constant term $B_3(0,\delta_*)$ vanishes and its derivative in $\delta$ is nonzero. Consequently the crossing is an ordinary node of the strict transform for general $\lambda$. The quadratic block in $(r,s)$ has determinant
$$
 -\lambda B_4(0,0)
 -\frac14\big(\partial_s B_3(0,\delta_*)-\lambda(d_0+e_0)U(0)V(0)\big)^2
$$
with nonzero leading coefficient. The two exceptional lines are smooth points of the surface away from their crossing by the tangent cone criterion. Thus even this member has just a single additional node on the blown-up family. The local smoothing parameter need not be transverse here.

All the general choices required of $h$ are simultaneous on a nonempty Zariski open, so take $h$ rational. Blow up the three fixed vertices throughout the pencil over the affine $\delta$ line, taking strict transforms. Over the smooth-fibre open the geometric generic Picard number is **seven**. Here are the monodromy and divisor counts.

First work over $\mathbb C$. After finite étale cover of a possibly smaller nonempty open spread a basis of rational geometric generic divisor classes by line bundles, clearing denominators. Use a connected cover. A meridian around each excluded parameter has trivial action on the transported classes. For a smooth excluded fibre this follows by extension. At a singular member use the single node established above. By the Morse lemma with parameter the local family is a base change of $\sum z_i^2=\epsilon$, possibly ramified at $\epsilon=0$. The variation of any class is supported in the Milnor ball by smooth triviality off that ball. Hence by excision and relative duality it is a rational multiple of the dual of the vanishing sphere, since the smooth local fibre retracts onto that sphere. This argument is unchanged by ramification.

The sphere has square $-2$ and is orthogonal to a relative ample class. The normal bundle is the tangent bundle with orientation reversed by the complex orientation comparison, and the ample class is trivial locally on a small ball. No nonzero rational multiple of its dual can be algebraic. Otherwise the integral dual itself is algebraic by Lefschetz $(1,1)$, and one of its two signs is effective by K3 Riemann–Roch, contradicting ampleness. Both endpoints of any transported spread class are algebraic by path lifting, so the variation vanishes. This is the [single-node argument of the lattice paper](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefPicard.md). The affine line with a finite set deleted has fundamental group generated by these meridians. No analysis at infinity is needed.

By connectedness of the cover the norm of each spread bundle divided by the cover degree supplies its class rationally on a fixed smooth fibre from the total family. The classes stay independent by constancy of intersection numbers and nondegeneracy of the generic intersection form.

Away from $\Delta=0$ the total family is an open of the product of three projective lines, since the equation solves uniquely for $\delta$. Its Picard group is generated by the coordinate classes by divisor localization. The missing divisors on the resolved smooth family are the four exceptional components and the three strict transforms of the fixed curves of §3. Each of the latter has class in the span of the coordinate and exceptional classes, by pulling back the equation of its coincidence surface. Indeed the restriction there is reduced and irreducible and the only corrections are over the vertices. Thus the upper bound is seven. Independence follows from the coordinate block with zero diagonal and off-diagonal two, the two orthogonal $(-2)$-classes and the negative $A_2$ block. This also gives the geometric generic rank over $\mathbb Q$ by extension of the ground field.

Apply [Maulik–Poonen, Definition 8.1 and Theorem 8.3](https://arxiv.org/pdf/0907.4781#page=19) to the smooth projective family over the open of the rational affine line. The jumping set is sparse. Shrink so the irreducible cover witnessing sparsity is finite étale, and use Hilbert irreducibility to take a rational parameter with irreducible fibre in that cover. Thus rank seven occurs over $\mathbb Q$ with all the projection conditions of §3.

## 6. The marked stabilizer

Let $M$ be the span of the three coordinate classes. The automorphisms preserving $C,D$ individually and the pair $\{E_+,E_-\}$ preserve $M_{\mathbb Q}$ by orthogonality and rank seven. By [the coordinate descent argument, §3](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/Points.md) this group is generated by the three deck involutions. Indeed the only required hypotheses are finite double projections, the three singularities with nonzero pure squares, and absence of ambient symmetries fixing the first two vertices separately. Such a symmetry also fixes the third vertex and is therefore a permutation, excluded by the three distinct pure squares at zero. The deck involutions preserve the pair since they fix $P$.

Each involution exchanges the two exceptional lines. Its derivative at $P$ is a quadratic root exchange, hence a reflection in the corresponding coordinate vector of nonzero norm. It fixes the radical of the tangent form pointwise and induces a reflection on the nonsingular binary quotient. The latter swaps the two isotropic directions, proving the assertion. Thus marking the two lines individually imposes precisely even word parity. This is the symplectic subgroup by the residue form calculation, and it fixes the rational point $o$ of their intersection.

For each pair of simultaneous projective generators required in the group construction choose the tangent forms as in [the matrix construction, Theorem 2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitSurfaces.md). Namely on each conic for matrices $A,B$ without a common fixed point use the three normals $R,AR,BR$ in the determinant form on trace-zero matrices, $R=AB-BA$ for chosen lifts. These independent nonsingular normals give the required triples of reflections. The two successive products with the first give $A,B$. Hence the even words realize exactly the specified paired actions. The input pair at every vertex freely generates, so its input action determines the entire surface automorphism. All such automorphisms are defined over $\mathbb Q$.

## 7. The variety and the line

Use the unpinned system of [the companion paper, §3](AlgebraFurther.md), including the two extra endpoint vertices. We recall its precise input. The solution group $H$ is finitely generated and acts at the two endpoints by the full fibre product
$$
 K\times_{K/N}K,\qquad K=\langle d,d'\rangle,\qquad
 d(t)=t+4,\quad d'(t)=t/(1-4t),
$$
for a normal subgroup $N$ with universal quotient equality and c.e.-complete word problem in $K/N$. Here the matrix letters are unrelated to the pencil parameters. Each solution is specified by its first-curve actions at all vertices. The equations are implemented by graphs between curve labels, with each vertex giving one of the two paired actions from [the two-vertex realization](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefGroups.md).

Use the K3 surfaces $S_i$ just constructed for these vertices. Take
$$
 Z=T\times\prod_i S_i^3
$$
with the [quartic K3 surface of van Luijk, Theorem 1.6](https://pub.math.leidenuniv.nl/~luijkrmvan/ps/trivautoms.pdf#page=1) with trivial geometric automorphism group and dense rational points as $T$. At distinct rational levels of $T$ perform the following blowups, with one fresh level for each center and unused coordinates unrestricted.

1. For each surface copy mark each of its four curves $C,D,E_+,E_-$ individually by blowing up the locus with that coordinate on the curve.
2. Mark the small diagonal of each triple.
3. Mark each required graph between specified parametrized curves, using the first copy of the source and the second copy of the target even for a loop.

This gives $W$. All centers are smooth and disjoint. The two intersecting lines are marked at different levels. Their markings already force parity, so no second blowups in exceptional divisors are needed.

For detail on recovery, any birational map of $Z$ permutes the individual two-form lines by pullback, since these are the nonzero forms with exterior square zero up to scaling. Indeed the global two-forms are spanned by the factor volume forms, their pairwise products are independent, and regular forms extend over the indeterminacy set by smoothness and properness in codimension one. At general points their kernels force the differential of each projected map to vanish along every source factor except one. It depends rationally on just that factor, by characteristic zero on the geometrically integral generic fibre. Applying the same argument to the inverse and using minimality of K3 surfaces gives a product automorphism up to permutations. The factor $T$ is unique with trivial group and is fixed pointwise.

Consequently any automorphism of $W$ commutes with this product action on blowdown by separatedness. The loci with positive-dimensional blowdown fibre recover the centers at their levels. The four individual marks exclude permutations and force exactly the even deck actions by §6. The diagonals identify these actions within each triple. The graphs give the stated equations, and conversely all solutions lift uniquely. Thus the full geometric automorphism group of $W$ is $H$ with rational lifts. These arguments persist over algebraically closed extensions in characteristic zero, since the geometric Picard groups of the K3 surfaces are discrete and unchanged by such extensions. The complex simple connectivity and Kodaira dimension zero follow from the corresponding product properties and invariance under smooth blowups in codimension at least two.

At one unused rational level use one surface copy of the first extra vertex and one of the last extra vertex. On their output curves take respectively the points $1$ and $s$. In every other surface coordinate use $o$ from §2. This defines the closed embedded line $p$. The point $1$ has trivial stabilizer in $K$ by [the free action argument, §5](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefGroups.md). In brief, cyclically reduced mixed words are hyperbolic by alternating norm growth for the two unipotents and have no rational fixed direction. Conjugates of pure powers fix only translates of $0$ or $\infty$, distinct from $1$ by reduction modulo two. Thus moving $p(s)$ to $p(t)$ forces the first endpoint to be the identity. The allowed second endpoints are exactly $N$ and all other coordinates already match by the common fixed point. Hence
$$
 p(s)\sim_{\operatorname{Aut}(W)}p(t)\quad\Longleftrightarrow\quad t\in N(s).
$$
For $s=u(1),t=v(1)$ this is precisely $vu^{-1}\in N$, which gives the lower bounds. Enumeration of solutions gives the c.e. upper bound on all rational parameters. The positive cases have rational lifts. For the separate question of finite precision see [the companion analysis](FinitePrecision.md).

Finally each isomorphism of point blowups recovers all centers including the new point by the same descent to $Z$. For complements, the induced product map on $Z$ also commutes with the restricted blowdowns by separatedness. Their images omit exactly the respective projected points. The positive-dimensional fibres still identify every earlier center. Thus in both tests one recovers an automorphism matching the two points, and the converse follows by functoriality.

For a dominant morphism between the point blowups, the two-form argument still gives a permutation and dominant rational maps on the factors, since generically finite separable pullback on the space of two-forms is injective. Each factor map extends to a morphism by restricting to a whole copy of that surface missing the source centers. For a surface in a triple take a general unused level, and for $T$ take the other coordinates general outside the finitely many proper subsets imposed by the centers. Choose the slices to meet the dense open on which the product description holds. Each resulting K3 morphism is an isomorphism by pulling back a volume form and using simple connectivity. A target center now pulls back under the product automorphism inside the source center at its level. Otherwise its inverse image ideal would be Cartier on a nonempty unmodified piece by pullback of the exceptional divisor under the dominant morphism, impossible in codimension at least two. Equal dimensions and irreducibility force equality. Lifting through the disjoint blowups gives an isomorphism agreeing everywhere with the original morphism, as claimed.
