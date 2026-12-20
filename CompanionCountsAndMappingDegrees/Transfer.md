# Universal isomorphism on rational-point closures in a rigid Lefschetz pencil

## 1. Statement

For a projective variety $V/\mathbb Q$ write $R(V)$ for the reduced Zariski closure of its rational points. Isomorphism of closures below means ordinary isomorphism as varieties, without a chosen polarization or ambient map. A computably enumerable equivalence relation is universal if every such relation on the natural numbers reduces to it by a total computable function.

**Theorem.** Assume the OpenAI height estimate stated in [the linear section theorem](Sections.md). For every fixed $b\ge1$ there is one smooth projective hypersurface $H/\mathbb Q$ and a Lefschetz pencil of its hyperplane sections $H_t$ with the following properties.

* Every member at a rational parameter is smooth, geometrically integral, of general type and has trivial geometric automorphism group. Distinct rational parameters give geometrically nonisomorphic members.
* All $R(H_t)$ for rational $t$ are smooth, projective, geometrically integral and simply connected over $\mathbb C$. They are birational to a common product of K3 surfaces and have Kodaira dimension zero. In each member the same closed subvariety after base change is the closure of the points over **every** extension of degree at most $b$ of a purely transcendental extension of $\mathbb Q$ of finite transcendence degree.
* For every admissible field $E$ and every parameter $t$ in the projective line over $E$, even a transcendental one, the closure of $H_t(E)$ is the corresponding embedded fibre $X_t$ and this closure has the Hilbert property over $E$.
* The relation on rational parameters
$$
                 R(H_t)\simeq R(H_u)
$$
is universal computably enumerable. Comparison with one fixed closure is computably enumerable complete. The answer is unchanged on extending the base field to any characteristic-zero field.
* The closures have the same class in the Grothendieck ring of varieties over $\mathbb Q$ and isomorphic rational Chow motives. There is a common finite set of primes outside which their smooth projective models have the same point counts over every finite extension of the residue field.

The isomorphism conclusion combines the height input with the projective-line construction proved in [the simply connected companion](SimplyConnected.md) and its [geometric and group-theoretic ingredients](Ordinary.md), with the [Hilbert-property refinement](Hilbert.md). We include the earlier arguments with this paper for scrutiny. The principal new steps are the density refinement below and passing to the intrinsic rational-point closures of members of one rigid pencil. The claims about motives and reductions refer to the closures. The ambient members themselves have a trivial isomorphism test on parameters.

## 2. Rational density with both exceptional conics prescribed

We can choose each K3 surface in [the fixed-conic theorem](OrbitLattice.md) to have Zariski-dense rational points. This refinement uses no Diophantine conjecture.

Retain the notation $q_0,q_\infty,R$ for the two fixed tangent quadrics and the varying cubic. On the torus in the coordinate plane $x=0$, set $u=1/y$, $v=1/z$. Dividing by $y^2z^2$ gives
$$
 q_0(0,v,u)+A u+B v+q_\infty(1,0,0)=0
$$
where $A,B$ are two independent coefficients of $R$. The other five cubic coefficients are free. This conic is smooth for general coefficients. Indeed the determinant of its homogenized matrix is a polynomial with a nonzero coefficient of a square of a linear-term parameter, by the nonzero pure-square coefficients of $q_0$. In particular this works even if the binary quadratic part is degenerate.

The incidence of a torus point on this conic is rational over $\mathbb Q$ by solving for $A$. It dominates the cubic parameter space with geometrically integral generic fibre. Thus a generically finite integral cover witnessing sparsity of Picard jumping in [§5 of the fixed-conic argument](OrbitLattice.md) stays integral of the same degree after this pullback at the generic point, by regularity of the function-field extension. Apply Hilbert irreducibility on the rational incidence space after restricting to the required opens. Its rational parameter yields an irreducible fibre of the original cover and hence Picard rank five, now with a rational point on the smooth residual conic. All other open conditions used there can be preserved.

On the resolved surface let $C$ be the exceptional curve over the zero vertex, $H_1$ the class of $x=\mathrm{constant}$, and $H_2,H_3$ the other coordinate classes. The strict transform of the residual curve has class $H_1-C$. There is no component along the coordinate boundary of $x=0$, by the pure-square coefficients, and the opposite vertex is missed. The function $x$ vanishes to order one at the generic point of $C$ on the blowup since its linear direction does not vanish identically on the smooth tangent conic. The curve has dense rational points by rational parametrization of the smooth conic.

Both deck transformations $\tau_1,\tau_2$ fix $C$ as a divisor. The action on the $H_i$ from [the stabilizer computation](OrbitLattice.md) shows that after applying $(\tau_2^*\tau_1^*)^k$ to $H_1-C$, the first two coefficients are
$$
                         (2k+1,-2k).
$$
Indeed the first reflection replaces $(a,b)$ by $(-a,b+2a)$ and the second by $(a+2b,-b)$, independently of the third coefficient. Thus there are infinitely many distinct rational curves with dense rational points. They are Zariski dense on the surface since a proper closed subset has only finitely many curve components.

## 3. The arithmetic loci

Use the modified family $\mathcal X\to\mathbb P^1$ of [the Hilbert-property argument](Hilbert.md), choosing the surfaces as in §2. In this version another triquadric supplies the levels and an extra fixed centre forces its automorphism to be trivial. The fibres retain the isomorphism test of [the simply connected construction](SimplyConnected.md). They all contain one common dense open $U$ with the Hilbert property over every finitely generated extension of $\mathbb Q$. In particular every such fibre over its ground field has dense rational points. The assertion about the original family and its common open is independent of the height input.

Apply [the linear section theorem](Sections.md) to $\mathcal X\to\mathbb P^1$, with this entire projective line as the prescribed pencil. Write $i$ for the resulting embedding. For every rational $t$ and every admissible field $E$,
$$
 i(X_t(\mathbb Q))\subseteq H_t(E)=i(X_t(E))\subseteq i(X_t)_E .
$$
The first set is Zariski dense even after field extension. For instance in affine charts expand the finitely many coefficients of a putative extra vanishing polynomial in a basis over $\mathbb Q$. Every coefficient polynomial vanishes on the dense rational points. Consequently $R(H_t)=i(X_t)$ and all the asserted base changes follow. At a general $E$-valued parameter the same equality of $E$-point sets holds. The embedded $U_E$ has the Hilbert property by the companion argument, giving the closure and nonthinness statements also in this case.

The computable reduction uses the projective parameters of [§3 of the simply connected argument](SimplyConnected.md) unchanged. The upper bound on logical complexity follows from the enumeration of the same normal subgroup acting on parameters in that argument. It does not require running a procedure to compute the Zariski closure of an arbitrary rational point set. The fixed pencil exists under the height input, with no claimed uniform algorithm for finding its coefficients.

## 4. Coincidence of invariants

The last modification producing $X_t$ is the blowup of one fixed smooth projective $W$ along a smooth centre $Z_t$ of fixed codimension $c$. This centre lies at a fresh level and is the product of a moving rational point with fixed factors. Thus all the $Z_t$ are isomorphic over $\mathbb Q$. With $\mathbb L=[\mathbb A^1]$, the projective bundle formula on the exceptional divisor gives
$$
 [X_t]=[W]+(\mathbb L+\cdots+\mathbb L^{c-1})[Z_t].
$$
For Chow motives the blowup formula gives the direct sum of the motive of $W$ with the motives of $Z_t$ tensored with the positive Lefschetz powers from 1 through $c-1$. One can obtain this decomposition by applying the Chow group blowup formula after product with each smooth projective test variety. Pullback and the exceptional divisor inclusions with powers of its hyperplane class provide the correspondences, which act as isomorphisms on these Chow groups. The identity principle then gives the isomorphism of motives.

Spread the fixed smooth data and the last relative blowup out over the integers with finitely many primes inverted. The family of last centres is a product over the parameter line by construction. Properness of that line allows one common finite exceptional set for smoothness and the blowup description, by removing the images of the bad loci. A rational parameter extends over every remaining local integer ring by properness. On each special fibre the same exceptional divisor calculation gives identical point counts for all parameters and all finite residue extensions. This proves the theorem. $\square$
