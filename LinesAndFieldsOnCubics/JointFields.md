# One full symmetric field for many cubic hypersurfaces

The letters in a configuration now label points on a **product**. There must be one field of definition shared by all the factors. We also keep a zero-cycle class fixed and allow thin-set avoidance.

Let $X_1,\ldots,X_s$ be smooth projective cubic hypersurfaces of dimension at least two over $k=\mathbb Q$. Put $X=\prod X_i$ and let $U_N$ be the open of reduced degree-$N$ cycles in $\operatorname{Sym}^N X$. For each factor choose either a rational point $P_i$ or a transverse rational line section $D_i$ of degree three. Denote the resulting cycles by $A_i$. If $t$ line sections were chosen, put
$$
 N=m3^t,\qquad Z=m(A_1\times\cdots\times A_s),\qquad m\ge1.
$$
Here a transverse line section is the intersection with a line in the ambient projective space. Such lines always exist by Bertini.

## Theorem

Let $M/k$ be any finite extension. In any prescribed neighborhoods of $Z$ in $\operatorname{Sym}^N X(k_v)$ at finitely many places one can find a point of $U_N(k)$ outside any prescribed thin subset of $U_N(k)$ with the following properties.

1. The cycle is one closed point of degree $N$, with residue field $K$. Its normal closure has group $S_N$ and is linearly disjoint from $M$.
2. Each projection to $X_i$ also has residue field $K$.
3. The cycle represents $[Z]$ in $\mathrm{CH}_0(X)$ and is linked to $Z$ by at most two rational curves in the proper symmetric power.

A proper closed exceptional set can be included in the thin set. Thus these conclusions hold on every nonempty open. Repeating the theorem gives infinitely many jointly disjoint normal closures if $N>1$. In particular **every** collection of $s$ such hypersurfaces has a common point over some degree-$3^s$ field with full symmetric normal closure. Simply adjoining $s$ cubic witnesses would generally produce intermediate subfields, impossible in an $S_{3^s}$ point field for $s>1$.

## 1. Coupled intersections with full monodromy

Reorder the line-section factors first and suppose $t\ge1$. Write $F_i$ for their cubic equations. In $\mathbb P^t$ use the system
$$
 F_i(L_i(u))=0\quad(1\le i\le t)
$$
where $L_i$ consists of independently varying homogeneous coordinate forms of degree $e_i$, with $e_i=1$ for $i<t$ and $e_t=m$. The coefficients vary in one affine space $B$. Exclude parameters where a common root has some $L_i=0$ or the common zeros fail to form a transverse zero-dimensional complete intersection. This gives an open $B^0$ by projectivity and the Jacobian test.

There is a rational parameter $b_0\in B^0$ whose roots map to the cycle $Z$. In affine coordinates $u_1,\ldots,u_t$, parametrize the first $t-1$ chosen lines by $a_i+b_i u_i$ with infinity away from $X_i$. Parametrize the last by $a_t+b_t u_t^m$ with zero and infinity away from $X_t$. Homogenize to the specified degrees. There is no root at infinity since there every $u_i$ would vanish. The grid is transverse and every tuple of points in the chosen sections occurs $m$ times. Use the fixed $P_i$ in the other factors. The root cover on $B^0$ is finite étale of degree $N$ by transversality and Bézout. Its images give a morphism $B^0\to\operatorname{Sym}^N X$ allowing repetitions, by descent after ordering the roots.

The **geometric** monodromy is doubly transitive. Over the variety of ordered pairs of distinct points $u,w\in\mathbb P^t$, evaluations of the $L_i$ at $u,w$ are jointly surjective vector bundle maps since $e_i\ge1$. Locally trivialize the two evaluation lines. Requiring each value to lie on the punctured affine cone over $X_i$ gives locally a product of a vector space and pairs of geometrically integral cones with their vertices removed. The incidence is geometrically integral. Its nonempty open over $B^0$ is the ordered distinct-pair cover, proving the assertion.

Here is a transposition, with all choices in this paragraph over an algebraic closure. Keep the first $t-1$ equations of the grid. They leave parallel affine lines indexed by tuples $w=(u_1,\ldots,u_{t-1})$. Fix one tuple $w_0$. Choose an affine linear form $\phi$ zero there and nonzero at every other tuple, using zero if there is only one. Use
$$
 L_t=B_*(u_t)+\phi(w)v
$$
in the affine chart, with $v$ a general constant vector. Choose $B_*$ with leading vector off the cone, no zero vector at the roots, and $F_t(B_*(z))$ having one double root and all others simple. For $m=1$ take a tangent at a nonflex on a smooth plane section with infinity off the cubic. For $m\ge2$ start with a transverse line parametrized by $a+br$ with finite roots $\lambda_1,\lambda_2,\lambda_3$, and substitute
$$
 r=\lambda_1+c(P(z)-P(z_0)),\qquad P(z)=z^m+z
$$
where $z_0$ is a critical point. All critical points are simple with distinct critical values. A general nonzero $c$ therefore works.

On every other grid line, translation by $\phi(w)v$ makes the roots simple for general $v$. Indeed the translated incidence in $(z,v)$ is a product of the affine line with the cone after changing coordinates. Away from the vertex it is smooth, and generic smoothness applies to its generically finite projection to $v$. The vertex locus has nondense image. The leading vector still excludes all roots at infinity. Moving the constant coefficient of $B_*$ in a direction transverse to the smooth cone at the double root unfolds a simple branch. More explicitly, in a complex transverse parameter $h$ the local equation has nonzero $h$-derivative and a double zero in $z$ at $h=0$. The implicit function theorem writes $h$ as a unit times the square of a local coordinate. A small loop exchanges just two roots. This permutation belongs to geometric monodromy by the comparison for finite étale covers. Double transitivity now gives $S_N$, by conjugating this transposition to every pair.

The ordering cover is consequently geometrically integral. For any finite Galois extension $M'/k$, take its product with the constant extension by $M'$. The result is integral. By Hilbert irreducibility with weak approximation on affine space, we can require the fibre of this product to remain integral while taking $b\in B^0(k)$ arbitrarily close to $b_0$ at the specified places. This is the standard Hilbert subset theorem over number fields, for example Serre, *Topics in Galois Theory*, Chapter 3. The root algebra is a field $K$ and the joint Galois image is $S_N\times\operatorname{Gal}(M'/k)$. The root images define a point in $X(K)$ and a cycle $Z_b$ arbitrarily close to $Z$. They need not yet be distinct in every projection.

The line in $B$ from $b_0$ to $b$ gives a rational curve between the cycles after extension by properness. They also agree in $\mathrm{CH}_0(X)$. Normalize the projective parameter line in each generic field factor of its root algebra, using the finite étale family on the good open of the line. Maps from these normal curves to $X$ extend by properness. Pull back the difference of the two parameter values, a principal divisor, and push forward to $X$. This gives precisely the difference of the cycles, counting multiplicities.

For $t=0$ use the generic monic polynomial of degree $m$ and the constant tuple of rational points. The ordering cover is geometrically integral by the free root parameters. The cycle is already $Z$. For $N=1$ take $K=k$.

## 2. Keeping the field, moving the witnesses

Use the [moving and twisting lemmas for cubic configurations](../CubicArithmetic/Configurations.md). Here the ordering group $S_N$ acts on the $N$ copies of the **whole** product $X$.

In detail, shrink $U_N$ so the finitely many covers describing the thin set are finite étale of degrees greater than one, taking integral sources. Delete also the closed locus of repetitions in any projection. Pull back each cover along the ordered configuration torsor. The geometric components are permuted transitively by the joint action of the ordering group and the absolute Galois group. This follows by first taking the quotient by the ordering group, which gives back the integral source. Enlarge $M'$ in Section 1 in advance to contain $M$ and fields of definition of all these components. The Galois action after twisting by the degree-$N$ field $K$ is still transitive on each component set by the full joint image. Thus all covers pull back integrally with unchanged degrees to the twist.

This twist is open in $Y=\operatorname{Res}_{K/k} X_K$. A point of $X(K)$ from Section 1 is a rational point $y$ on $Y$, possibly outside the open. The map $Y\to\operatorname{Sym}^N X$ is defined on all of $Y$ by taking the unordered tuple of conjugates. The moving lemma applies to $Y$, a product of restrictions of point-bearing smooth cubics. Its proof gives a generically finite parametrization from projective space defined at a rational preimage of $y$ and retaining integrality of the indicated covers on a dense open. It uses [Kollár's unirationality theorem](https://arxiv.org/abs/math/0005146), third-intersection involutions moving branch divisors and purity on the simply connected geometric product. Hilbert irreducibility with local approximation near the preimage gives $y'$ in the desired open avoiding all covers, as close as needed at the given places.

The line between these two preimages maps to a rational curve on $Y$ by properness, allowing a constant map. Over $K$ its evaluation gives a rational curve on $X_K$. Pushing the resulting rational equivalence to $X$ shows that the final cycle still represents $[Z]$. Composing with the symmetric-power map gives the second link. Distinctness of all conjugates in every projection proves the residue field assertions. This proves the theorem.

## 3. Arithmetic scope

Assume the rational solubility decisions of [*Rational points on cubic surfaces and the decidability of cubic equations*, Theorem III](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf). Applying the decision on projective charts determines the number $t_0$ of factors without a rational point. The theorem gives all degrees divisible by $3^{t_0}$, since one can choose points in the other factors. Its proof needs no decision theorem when the choices are supplied.

If $t_0>0$, the [degree obstruction for configurations](../CubicArithmetic/Configurations.md), using Theorems I and II there, rules out degrees prime to three. Indeed, even a cycle with repeated projections gives a closed point of degree prime to three in the nonsoluble factor if the total degree is prime to three. Equivalently, in the local-global argument one can corestrict the obstructing class along the universal marked point using that factor's projection. For $t_0=0,1$ this gives the exact degree criterion for nonempty opens, the Hilbert property and adelic existence orthogonal to the 3-torsion Brauer group. For $t_0>1$ we do not assert necessity of the power $3^{t_0}$. Repeated identical factors can already share one witness.

## 4. Arbitrary local algebras for one cubic

For a single smooth cubic hypersurface $X/k$ of dimension at least two, let $N=3m$. At any finite collection of places where a smooth plane section has a local rational flex one can prescribe **any** étale algebra of degree $N$ for $K\otimes_k k_v$, including ramified factors. These places include all but finitely many primes. The full group, disjointness and thin-set avoidance still hold. This is a separate choice of specialization, without asserting approximation to the grid $Z$ in the first theorem.

Indeed use the family of smooth plane sections $C$ and divisors in $|\mathcal O_C(m)|$. It is a projective bundle over an open in a Grassmannian by restriction of degree-$m$ plane forms modulo the multiples of the cubic. On its reduced-divisor open the ordering cover is geometrically integral. Over the geometric generic plane, after choosing an elliptic origin the line bundle fixes the sum of the $N$ points, with the last uniquely determined by the others. The ordered space is thus a nonempty open in $C^{N-1}$, and finite étaleness prevents any component supported over a proper closed subset of the parameter space.

Over $k_v$ take the flex as origin $O$, so the system is $|NO|$. For a prescribed algebra $A$ use the kernel of the sum map
$$
 \operatorname{Res}_{A/k_v} C_A\longrightarrow C.
$$
Over an algebraic closure the kernel is $C^{N-1}$. The diagonals of the coordinates in $C^N$ cut out a proper closed subset of this kernel since $N\ge3$. Its local points near the identity are Zariski dense by smoothness and the local inverse function theorem. Choose one off the diagonals. Its divisor is in $|NO|$ with étale algebra $A$. The algebra is locally constant on the reduced open by local stability of finite étale algebras. The parameter space has rational charts, and the local parameters may first be slightly perturbed into a common dense rational chart. Now use Hilbert irreducibility with local approximation and then Section 2 to avoid the thin set while retaining the field.

Here is why the flex hypothesis holds almost everywhere. Fix a smooth cubic surface section $S/k$ by Bertini. On the open in $S$ where the second fundamental form has two distinct null directions, their incidence is a geometrically connected étale double cover. To see this, work over an algebraic closure. There is a triangle of three lines on $S$ with distinct vertices. In the classical description of a smooth cubic surface as the anticanonical blowup of six points in general position in the plane (see Dolgachev, *Classical Algebraic Geometry*, Chapter 9), fix a point $j$ and the conic through the other five. Choose $i$ among those five for which the line $ij$ is not tangent to the conic, possible since there are at most two tangents through $j$. The exceptional line at $i$, the strict transform of $ij$ and the strict transform of that conic give the triangle. Their sum is anticanonical. At each vertex the tangent plane therefore cuts the surface in the triangle with two distinct local tangents.

If the cover split, each of the three lines on its nonempty open would select one of the two global sections by its own tangent direction. The selection is constant along that open of the line because the cover is étale and the open is irreducible. At each vertex the incident lines must select opposite sections. A triangle cannot be colored this way. This proves geometric connectedness, hence geometric integrality by smoothness.

Remove directions whose lines are contained in $S$, a proper closed subset since there are only 27 lines. The resulting smooth geometrically integral variety has points over $\mathbb Q_p$ for all sufficiently large $p$, by spreading out, Lang–Weil and Hensel lifting. Such a line cuts $S$ with multiplicity three at the chosen point because its direction is null for the second fundamental form. A general plane through it has smooth intersection with $S$ by Bertini away from that point and by avoiding the tangent plane there. This supplies the required local flex.
