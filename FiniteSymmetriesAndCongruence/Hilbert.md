# A universal isomorphism problem on varieties with the Hilbert property

## 1. Statement

For an integral variety over a number field $K$, a thin set is a subset of a finite union of proper closed subsets and images of $K$-points of dominant generically finite maps of degree greater than one from integral varieties. The variety has the **Hilbert property** over $K$ if its $K$-points are not thin.

**Theorem.** The smooth projective family over $\mathbb P^1_{\mathbb Q}$ in [the simply connected construction](SimplyConnected.md) can be chosen with the following additional properties.

* For every number field $K$, every fibre over $\mathbb P^1(K)$ has the Hilbert property over $K$. The total space and the fixed variety before the moving blowup have it as well.
* There is one fixed open variety $U/\mathbb Q$ with this property over every number field such that $U\times\mathbb P^1$ is an open subfamily, dense in every fibre.
* More generally, over every finitely generated extension $E/\mathbb Q$, the same set $U(\mathbb Q)$ gives a nonthin set of $E$-points in each fibre over $\mathbb P^1(E)$. The total space and the fixed variety also have the Hilbert property over $E$.

In particular the fibres over rational parameters retain their universal computably enumerable isomorphism relation, with comparison to one fixed fibre complete for computably enumerable sets. These answers agree over every characteristic-zero extension of $\mathbb Q$. The complex fibres are simply connected, mutually diffeomorphic, of Kodaira dimension zero and birational to a fixed product of K3 surfaces. The last operation remains a blowup in one moving smooth centre. No conjectural arithmetic input is needed.

We prove the strengthening below. The group encoding and the original geometric recovery arguments are included in the companion papers [Ordinary](Ordinary.md), [OrbitSurfaces](OrbitSurfaces.md), [OrbitLattice](OrbitLattice.md) and [SimplyConnected](SimplyConnected.md). The changes concern the choice of the surfaces and one extra fixed centre that determines the surface used for the levels.

## 2. The triquadrics

Use the K3 surfaces $S$ of [OrbitLattice, §§1–5 and Appendix](OrbitLattice.md) with geometric Picard number five and with the prescribed actions on the two exceptional conics $C,D$. Recall the choice giving density from [Transfer, §2](Transfer.md). The nodal model has equation
$$
 q_0(x,y,z)+R(x,y,z)+x^2y^2z^2q_\infty(1/x,1/y,1/z)=0,
$$
separately homogenized in the three coordinates. The two quadratic forms are nonsingular and all pure-square coefficients are nonzero. The homogeneous cubic $R$ has individual exponents at most two.

On $x=0$ put $u=1/y$, $v=1/z$. Division by $y^2z^2$ gives
$$
 q_0(0,v,u)+a u+b v+q_\infty(1,0,0)=0,
$$
with $a,b$ independent cubic coefficients. The conic is generically smooth because its homogenized determinant has a nonzero coefficient of $a^2$ by the pure-square assumption. The incidence on $uv\ne0$ is rational by solving for $a$, and the geometric generic fibre over the cubic parameter space is integral. Consequently the irreducible finite étale cover used for the Hilbert specialization in [OrbitLattice, §5](OrbitLattice.md) stays irreducible after this pullback. Hilbert irreducibility on a rational open supplies the specified rank and stabilizers together with a rational point on the smooth residual conic.

The strict transform of this residual curve has class $H_1-C$, where $H_i$ are the coordinate classes. Indeed the boundary contains no component by the pure-square terms, the divisor avoids the infinity node, and $x$ vanishes with order one at the generic point of the first exceptional conic in the blowup. This curve is rational over $\mathbb Q$ by the point just obtained. The three deck involutions $\tau_i$ fix $C,D$, fix $H_j$ for $j\ne i$, and satisfy
$$
 \tau_i^* H_i=-H_i+2H_j+2H_k,\qquad \{i,j,k\}=\{1,2,3\}.
$$
Thus $(\tau_2^*\tau_1^*)^e(H_1-C)$ has first two coefficients $(2e+1,-2e)$ for $e\ge0$. The infinitely many distinct rational curves give Zariski-dense rational points.

## 3. The Hilbert property on each surface

We give the argument for every number field $K$. It follows the elimination in [Demeio, Theorem 1.2 and §4](https://arxiv.org/pdf/1808.09808#page=11). We need only the absence of connected finite étale covers of degree greater than one on the complement of the two conics.

**The complement.** Over $\mathbb C$, write $S^\circ=S\setminus(C\cup D)$, the smooth locus of the nodal model. Suppose it has a connected finite étale cover of degree $e$. Normalize the nodal model in this cover. Over a small punctured neighborhood of an ordinary surface double point, the connected local pieces have degree one or two. Indeed the germ is $\mathbb C^2/\{\pm1\}$ and the punctured ball in $\mathbb C^2$ is simply connected. By uniqueness of normal finite extension, these pieces fill in respectively by the same node or by a smooth point. Resolving all remaining nodes gives a smooth connected projective surface $S'$ with trivial canonical bundle. In fact the pullback of the volume form has no zeros or poles away from the finitely many points on the normalization, the canonical divisor there is Cartier and trivial, and node resolutions are crepant.

Euler characteristic with compact supports gives
$$
 e_{\rm top}(S')\ \ge\ e\,e_{\rm c}(S^\circ)=e(24-2-2)=20e,
$$
since the added points and exceptional projective lines have positive Euler characteristic. Noether's formula and Serre duality give
$$
 e_{\rm top}(S')=12\chi(\mathcal O_{S'})=12(2-h^1(\mathcal O_{S'}))\le24.
$$
Thus $e=1$.

**Fibrations and translations.** Each coordinate projection $f_i:S\to\mathbb P^1$ has smooth geometrically integral generic fibre of genus one. Indeed a general fibre is smooth by generic smoothness and is a divisor of bidegree $(2,2)$ on the other two lines, hence connected by the hypersurface sequence and of genus one by adjunction. The only curves vertical for all three projections are $C,D$, since their product map resolves the nodal model.

For the other indices $j,k$, the product $\tau_j\tau_k$ acts over the base of $f_i$ and has infinite order by the same computation of coordinate classes as in §2. It therefore acts with infinite order on the generic fibre. An automorphism of a genus-one curve over an algebraically closed field of characteristic zero is a translation followed by a finite-order automorphism fixing the origin. If the latter is nonidentity, subtracting it from the identity gives an isogeny, so the composite has a fixed point and finite order. Thus our automorphism is translation by a nontorsion point of the generic Jacobian, rational over the base function field by uniqueness of the translation element. This description spreads out on a nonempty open.

By [Merel's theorem](https://doi.org/10.1007/s002220050059) the orders of torsion points on elliptic curves over $K$ are uniformly bounded. A common multiple of those orders does not kill the generic section, so only finitely many base values in $\mathbb P^1(K)$ must be discarded to ensure nontorsion specialization. On each remaining fibre containing a $K$-point, choosing that point as origin gives a group of positive rank.

**Elimination.** Suppose $S(K)$ is thin. After resolving graphs and adding proper closed exceptions, take the covering maps to be generically finite morphisms to $S$ from smooth projective geometrically integral surfaces. Sources failing geometric integrality contribute only proper closed exceptions by intersections of conjugate components. Measure branching on the finite normalization of $S$ in each covering field.

For one fibration $f_i$, discard finitely many fibres. Every geometric component of a source fibre now maps finitely onto the elliptic fibre. If some branch curve is horizontal, all components are ramified, hence have genus greater than one. Otherwise all are unramified. Indeed on the geometric generic fibre horizontal branching is exactly ramification of the curve maps, and the components are conjugate over the function field of the base, by integrality. The degrees and genera persist after shrinking by smoothness and Stein factorization. Exceptional curves of the resolution contracted to points of $S$ affect only finitely many fibres.

On such a fibre with a $K$-point, a component containing a $K$-point is defined over $K$ since the geometric components are disjoint. The ramified cases contribute finitely many points by [Faltings](https://doi.org/10.1007/BF01388432). Each unramified case with points contributes a coset containing, after translation to the origin, the multiples by its degree of the elliptic group, by the dual isogeny. A proper closed exception contributes only finitely many points after discarding any fibres it contains. If the unramified cases miss a point, they miss its coset modulo the factorial of the largest covering degree, an infinite set by positive rank. This is impossible. Hence the covers with horizontal branch can be deleted, adding just finitely many fibres to the closed exception.

Repeat for all three projections. Every surviving normalization is unramified away from $C,D$ by purity, contradicting the complement calculation. The remaining proper closed exception cannot contain $S(K)$ by §2. This proves the Hilbert property.

## 4. Fixing the surface of levels by an additional centre

Take $Y=\prod_{i=1}^m S_i^3$ as in [OrbitSurfaces, §§1–3](OrbitSurfaces.md), choosing each $S_i$ as above. Replace the auxiliary quartic in [SimplyConnected, §2](SimplyConnected.md) by another copy $T$ of a surface of §2. It is harmless for $T$ to be isomorphic to a factor of $Y$. Use the product $Z=Y\times T$, with distinct rational points of $T$ for all the levels including the level for the final moving centre. These exist by density.

Choose a smooth geometrically integral curve $A$ of genus greater than one on $T$, defined over $\mathbb Q$, missing the levels and with trivial stabilizer in the geometric automorphism group. Indeed use a very ample complete system. Its polarized automorphism group is finite, since it is a closed subgroup of a projective linear group and has zero Lie algebra by absence of vector fields on a K3 surface. The projective action is faithful by the embedding. Every automorphism preserving a member preserves its line bundle. Avoid the proper projective fixed loci of all nonidentity polarized automorphisms, and impose avoidance of the levels and geometric smoothness and integrality by Bertini. Rational choices exist in this nonempty open, and adjunction gives the genus. The stabilizer remains trivial over algebraically closed extensions since the polarized group is finite.

Add one fixed first blowup centre
$$
 Z_*=\{(y,t)\in Y\times T:t\in A,\ y_{1,1}\in C_1\},
$$
where $y_{1,1}$ is the first copy of the first surface. Its codimension is two. It is disjoint from every operation at a prescribed level. At those levels retain the individual curve marks on **each** copy, the small diagonals, the point marks and the graph centres of [OrbitSurfaces, §2](OrbitSurfaces.md). Every such first centre has codimension at least three since it imposes a point of $T$ and at least one condition on $Y$. At a small diagonal the second centre in the exceptional divisor is as in [SimplyConnected, §2](SimplyConnected.md),
$$
 \omega_i(v,w)=t_1^2+t_2^2 ,
$$
using the two tangent differences on $S_i^3$ and a rational basis of the tangent plane of $T$ at that level. This relative quadric is smooth by nondegeneracy. At the last, previously unused level, prescribe a point $p$ of the output curve in one surface copy, with every other surface coordinate free. This moving centre has codimension four and is disjoint from the fixed modifications. As $p$ varies on the parameter line it is a smooth family of products of the remaining factors. These blowups thus give a smooth projective family.

**Recovery.** An isomorphism of two fibres induces a birational self-map of $Z$. Over an algebraically closed field of characteristic zero this is a product of factor isomorphisms up to permutation, as proved in [SimplyConnected, §2](SimplyConnected.md). Indeed pullback acts invertibly on global two-forms by extension in codimension two. The lines of the individual volume forms are detected by square zero. Their kernels force the projected rational maps to have zero differential along all other factors, hence to depend on the indicated factor alone by characteristic zero and geometric integrality of the projection fibres. Applying the same reasoning to the inverse gives birational maps on the K3 factors, regular by minimality. This product map commutes with the composite blowdowns by separatedness.

The positive-dimensional fibre locus downstairs is the disjoint union of the first centres, including the moving centre if present. The second blowups are surjective and lie over the small diagonals. Thus the unique codimension-two component $Z_*$ is preserved. Exactly one factor projection of $Z_*$ is a curve of genus greater than one. The others are a rational curve and full surfaces. Therefore the factor $T$ is fixed and its automorphism preserves $A$, forcing the identity. In particular no level can move.

The individual curve marks now exclude every permutation among the remaining factors and force preservation of both conics on every copy. The small diagonals force identical actions on each triple. Lifting the product map to the first blowups and recovering the second centres by their positive-dimensional fibres forces preservation of $\omega_i$, as the right side of the quadric equation is fixed and can take the value one. All point and graph conditions are consequently unchanged. Conversely every allowed action preserves the extra centre since it fixes $T$ and preserves $C_1$. It lifts through every blowup by functoriality.

This recovers exactly the group encoding of [Ordinary, §§2–5](Ordinary.md) with the modification of [SimplyConnected, §3](SimplyConnected.md). In particular for the fixed system there the allowed actions on the output curve still form the specified subgroup $N$, and the moving blowups at $p,q$ are isomorphic precisely when $q\in N(p)$. All allowed actions lift rationally. The same recovery before the last blowup preserves the orbit problem on centres. The isomorphism complexity follows as in those papers. Simple connectivity and plurigenera are unchanged by the extra smooth blowup in codimension two, and proper smooth local triviality over the connected complex parameter line gives the diffeomorphism assertion.

## 5. One open subset for the whole family

Let $P$ be the finite set of levels and put
$$
 U=Y\times\bigl(T\setminus(A\cup P)\bigr).
$$
All modifications miss this product. By §3 and the [product theorem of Bary-Soroker, Fehm and Petersen](https://arxiv.org/abs/1302.4038) the product $Y\times T$ has the Hilbert property over every number field. Passing to a dense open preserves the property in both directions by restriction of covers and closure of their graphs, since omitted closed sets are thin. Thus $U$, the fixed variety, and every fibre over its field of definition have the asserted property over number fields. The total space contains the dense open $U\times\mathbb P^1$, giving the result there by the same product theorem and Hilbert irreducibility. $\square$

## 6. The same rational points work over finitely generated fields

Use the definition of thinness in §1 with any characteristic-zero field in place of a number field. We recall the descent of thin sets of [Bary-Soroker, Fehm and Petersen, Proposition 3.2](https://arxiv.org/pdf/2312.16219#page=4). If $V$ is a smooth geometrically integral quasi-projective variety over $\mathbb Q$ and $E/\mathbb Q$ is finitely generated, a subset of $V(E)$ thin over $E$ meets $V(\mathbb Q)$ in a set thin over $\mathbb Q$.

Here is a proof in this setting. Shrink to a dense open $O$ of $V_E$ avoiding the closed exceptions and on which all the defining maps are finite étale of the original degrees, at least two. We can assume their sources are geometrically integral. Indeed an integral finite étale source over this smooth open is smooth, and if it is not geometrically connected its disjoint conjugate components preclude $E$-points.

Write $E=\mathbb Q(B)$ with $B$ smooth integral. Spread $O$ to an open $\mathcal O\subset V\times B$ and spread the covers to finite étale maps over it, shrinking $B$ as needed. We may assume that each fibre of $\mathcal O$ over $B$ is nonempty and that the corresponding source fibres are geometrically integral, by constructibility of geometric integrality for families of finite presentation and the generic-fibre conditions. Choose a closed point $s\in B$ and write $K=\kappa(s)$. Restrict to the nonempty open $V_0\subset V$ whose base change to $K$ lies in $\mathcal O_s$, obtained by removing the finite image in $V$ of $V_K\setminus\mathcal O_s$. This image has smaller dimension.

For $x\in V_0(\mathbb Q)$ the constant section above $B$ belongs to $\mathcal O$ in a neighborhood of $s$, hence also generically. A lift of its generic point to any one of the covers extends over $\mathcal O_{B,s}$ by finiteness and normality of this local ring. Thus the lift specializes to a $K$-point of the corresponding cover over $x$.

Finally take the Weil restriction to $\mathbb Q$ of each specialized cover restricted to $(V_0)_K$, and pull it back to $V_0$ by the diagonal map to the Weil restriction of $(V_0)_K$. Rational lifts to this new finite étale scheme detect the required $K$-lifts. Geometrically it is the fibre product of all conjugate covers over the same base. Each connected geometric component dominates any one factor, since its projection to that factor is finite étale with nonempty image and the factor is connected. Its degree over the base is therefore at least two. Taking irreducible components and restoring $V\setminus V_0$ proves descent.

Apply this to $V=U$. The set $U(\mathbb Q)$ remains nonthin inside $U_E$ for every finitely generated $E/\mathbb Q$. In the fibre over any $t\in\mathbb P^1(E)$, even a transcendental parameter, its copy under $u\mapsto(u,t)$ is still nonthin by restriction to the dense open. The same descent applied to the total space and the fixed variety proves the remaining assertions over such fields. $\square$
