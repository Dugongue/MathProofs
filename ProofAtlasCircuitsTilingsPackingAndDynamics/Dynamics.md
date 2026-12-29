# A weight-two dynamical counterexample on a rational Fano threefold

## Status and precise results

The special-subvariety formulation of dynamical Manin–Mumford is due to [Ghioca and Tucker, Definition 1.1 and Conjecture 1.2](https://personal.math.ubc.ca/~dghioca/papers/DMM-intersection-1209.pdf#page=2). It was rank 351 in [ProofAtlas edition 36, status 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) and rank 342 in status 11. [Status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) retired it after [Zhang and Yang, Theorem 1.1](https://hexagonmath.org/pdf/2612.02288v2#page=1), which gives a degree-five endomorphism of projective four-space and a smooth quadric surface.

We adapt their use of conjugate complex multiplications, a transient subvariety and an orbit of normal coefficients. A projective bundle allows dimension three and polarization weight two, the least possible integral weight. At weight two the zero section has transverse ramification index one. The argument for its preservation instead uses the nef cone and factorization of sections on a product of lines.

**Theorem 1.** There exist a smooth rational Fano threefold $X$ over $\mathbb Q$, an endomorphism $F$ with $F^*(-K_X)\simeq(-K_X)^{\otimes 2}$ and a smooth rational curve $Z$ over $\mathbb Q$ such that

* the algebraic preperiodic points of $F$ on $Z$ are Zariski dense,
* the only closed subset $Y$ containing $Z$ with $F^n(Y)=Y$ for some $n>0$ is $X$,
* for every polarizable endomorphism $G$ of $X$ commuting with some $F^n$, the forward orbit of $Z$ under $G$ is infinite.

The last two assertions hold geometrically. Thus the original question already has a negative answer for curves on smooth rational Fano threefolds. As in the cited Atlas statement, invariance here means equality. Allowing a reducible $Y$ with mere forward inclusion changes that requirement.

**Theorem 2.** In this construction there is an exact criterion for a point to have a dense orbit, given in Section 5. One can further choose the data so that for every number field having a place with residue field $\mathbf F_3$, with arbitrary ramification, every point over that field satisfies dynamical Mordell–Lang for every closed target. This last result applies to the ramified endomorphism on the whole threefold.

Theorem 2 and the elementary height consequence in Section 5 concern particular systems in the settings of ProofAtlas status 12, ranks 297, 327 and 161. It makes no assertion about arbitrary dominant rational maps or arbitrary morphisms. The existence of dense orbits for polarized maps is already addressed in far greater generality by [Goel, Hexagon 2612.03021](https://hexagonmath.org/2612.03021v2). The classification of the orbits here uses the geometry of this particular bundle.

## 1. The two base maps

Use the elliptic curve and endomorphisms
$$
 E\colon y^2=x^3-35x+98,\qquad
 \alpha_\pm=(1\pm\sqrt{-7})/2,\qquad k=\mathbb Q(\sqrt{-7}).
$$
The curve has complex multiplication by the maximal order of $k$. The conjugate degree-two endomorphisms $[\alpha_\pm]$ are defined over $k$. See [*Iterative constructions of irreducible polynomials from isogenies*, case (iii)](https://arxiv.org/pdf/2302.09674#page=7) for formulas. The quotient $\pi:E\to E/\{\pm1\}=\mathbf P^1$ gives maps $B_i\pi=\pi[\alpha_i]$ for $i=+,-$. Each $B_i$ has degree two. The ratio $\alpha_+/\alpha_-$ is not a root of unity, since the only roots of unity in $k$ are $\pm1$.

Put $S=\mathbf P^1\times\mathbf P^1$, $T=B_+\times B_-$ and $L=\mathcal O_S(1,1)$ over the splitting field. Choose conjugate linear forms $\ell_i$ whose zeros $p_i$ are wandering for the corresponding $B_i$. This is possible even subject to a chosen nonzero reduction at a fixed good prime by Northcott's theorem, since there are infinitely many lifts with distinct zeros and only finitely many preperiodic points of bounded field degree. Put $s=\ell_+\ell_-\in H^0(S,L)$. Choose an isomorphism $\iota:L^2\to T^*L$ by tensoring conjugate isomorphisms for the two factors.

Two elementary consequences will be useful.

1. Every preperiodic irreducible curve on $S$ is a coordinate fiber over a preperiodic point. Indeed a curve dominating both factors stays dominant under finite coordinate maps. If such a curve were preperiodic, replace it by a periodic image. Above the latter under $\pi\times\pi$ one of the finitely many dominating curve components is periodic under the diagonal isogeny. Its normalization has a self-map of degree $2^r$ for some $r>0$, by either projection to $E$. It has genus one by Riemann–Hurwitz and the existence of a nonconstant map to $E$. Pulling back invariant differentials from each factor gives two nonzero vectors in the same one-dimensional space, with eigenvalues $\alpha_+^r,\alpha_-^r$. This is impossible. The same proof before taking the quotient works on $E^2$.
2. On the diagonal $\Delta\subset S$, images of torsion points of $E$ give infinitely many preperiodic points. Both multiplications preserve every finite torsion group. Yet the curves $T^m\Delta$ are pairwise distinct by the first assertion.

## 2. The threefold

Use the subline convention
$$
 X=\mathbf P_S(\mathcal O\oplus L),\qquad
 \rho:X\longrightarrow S,\qquad
 \xi=\mathcal O_X(1)\otimes\rho^*L .
$$
Write fiber coordinates as $[u:v]$ with $v$ taking values in $L$. On $u\ne0$ write $z=v/u$. Let $W$ be the zero section and $I$ the infinity section. Define the map over $T$ by
$$
 [u:v]\longmapsto [u^2:\iota(v(v-us))] .
$$
This is everywhere defined and finite, as is seen on fibers and by properness. In particular $F^*\mathcal O_X(1)=\mathcal O_X(2)$ by the homogeneous formula. All these data descend to $\mathbb Q$ using the swap of the two factors under conjugation. More explicitly $S$ descends as the Weil restriction of the projective line from $k$, containing the Weil restriction of the affine line, which is affine two-space. The bundle $L$ descends by the natural interchange of the factors in the tensor product. The formulas for $s,\iota$ are fixed by this descent. Both $S$ and $X$ are rational over $\mathbb Q$.

Write $H_i$ for the two pulled-back ruling classes and use additive notation for line bundles. The anticanonical class is $2\xi+H_++H_-$. Indeed the relative tangent bundle has determinant $\mathcal O_X(2)\otimes\rho^*L$. The class $\xi$ is globally generated by the sections from $L\oplus\mathcal O$, and is relatively very ample. The map given by $\xi$ together with $\rho$ embeds $X$ into a product of projective space and $S$. Thus the displayed anticanonical class is ample. Each of $\xi,H_+,H_-$ pulls back to twice itself, giving the stated polarization.

Let $Z$ be the graph $z=s$ over $\Delta$. It descends as a projective line. Its first image lies in $W$ and its subsequent images correspond to $T^m\Delta$ for $m\ge1$. This gives the preperiodic points of Theorem 1. Every positive-step subsequence of these images is dense in $W$ in the sense of union, because a surface has only finitely many irreducible curve components in a proper closed subset. If an irreducible periodic closed set contains $Z$, it contains $W$ and has points outside $W$, hence equals $X$. For a reducible closed set mapped onto itself, a finite surjective self-map permutes the irreducible components. Indeed every target component must be the image of a source component, and the numbers are equal. A component containing $Z$ is therefore periodic as required.

## 3. Preserving the zero section

Let $G$ be polarizable and commute with $F^n$ for some $n>0$. It is finite and surjective. Replacing it by a positive power is harmless for checking whether the orbit of $Z$ is finite.

The nef cone of $X$ over an algebraic closure is the positive orthant generated by $\xi,H_+,H_-$. They form a Picard basis by the projective bundle formula. Their nefness was established above, and the reverse inequalities on coefficients follow by testing a projective fiber and the two rulings of $I$, where $\xi$ restricts trivially. Pullback by a finite surjection reflects nefness by lifting curves. It therefore permutes the extremal rays. After taking a power, all three classes are multiplied by the same integer $q>1$, by comparing coefficients of a polarizing ample class. From now on $G$ denotes this power.

The two ruling systems show that $G$ covers a split map $A=k_+\times k_-$, each $k_i$ of degree $q$, with $A T^n=T^n A$. In fact a morphism to the line with pullback $qH_i$ is defined by two sections depending only on that coordinate. The divisor $I$ has class $\xi-\rho^*L$. Every positive multiple $jI$ is alone in its linear system since
$$
 H^0(X,\mathcal O_X(j))=H^0(S,\operatorname{Sym}^j(\mathcal O\oplus L^{-1}))
$$
has dimension one. Hence $G^{-1}I=I$ setwise. Its restriction to $W$ has affine fiber coordinate given by a global section $h$ of $A^*L=\mathcal O(q,q)$.

Suppose $h$ is nonzero. The functional equation $G F^n=F^n G$ on $W$ gives a divisibility of sections
$$
 h(h-A^*s)\ \mid\ (T^n)^*h
$$
using the bundle identifications along the iterate. This follows already from the first fiber step on the right of the functional equation, since each subsequent polynomial has zero constant term. The case $h=A^*s$ would force $(T^n)^*h=0$, impossible. Every component of the divisor of $h$ is preperiodic under $T$, since $T^n$ maps this divisor's support into itself and is finite. The same is true of the divisor of $h-A^*s$ since its components map into the former support. By Section 1 both sections are products of binary forms in the two separate factors. Every root in either factor is preperiodic.

On the other hand $A^*s$ is a product with exclusively wandering roots. Indeed a preperiodic root would map under one of the $k_i$ to the wandering point $p_i$, contradicting commutation with $B_i^n$. The nonzero difference of two simple tensors can be simple only if the first factors or the second factors are proportional, by taking the rank on their spans. Applying this to $h$ and $h-A^*s$ would give a common degree-$q$ factor with $A^*s$, contradicting the disjointness of their root types. Hence $h=0$ and $G(W)=W$.

## 4. Rigidity on the zero section

Use the first nonvanishing normal coefficient as in [Zhang and Yang, Lemma 4.2](https://hexagonmath.org/pdf/2612.02288v2#page=5). The fiber expansion of $G$ starts with $z^b U$, where $b\ge1$ and $U$ is a nonzero section of $A^*L\otimes L^{-b}$. For $F^m$ it starts with $z C_m$, where the divisor of $C_m$ is the sum of the pullbacks of the divisor of $s$ by $T^r$ for $0\le r<m$. Both facts follow by using local frames of $L$ and the fiber polynomial. For every positive multiple $m$ of $n$, comparison gives equality of the divisors of
$$
 C_m^b (T^m)^*U\qquad\text{and}\qquad U A^* C_m .
$$
Here composition identifies the line bundles canonically.

Fix $i$ and a point $a$ with $k_i(a)=p_i$. The right side vanishes along the fiber at $a$. Its images by $T^m$ are distinct, since their images under $A$ are the fibers at the distinct points $B_i^m(p_i)$. They cannot all be components of the divisor of $U$. Thus for some $m$ the factor $C_m$ must vanish along the fiber at $a$, giving $B_i^r(a)=p_i$ for some $r\ge0$. For all positive multiples $l$ of $n$,
$$
 k_i B_i^l(a)=B_i^l(p_i)=B_i^r B_i^l(a).
$$
The infinitely many distinct inputs give $k_i=B_i^r$. The degrees give the same $r>0$ for both factors. Consequently $G|_W=T^r$. The curve $F^n(Z)$ has infinite orbit under this map by Section 1. Commutation makes this impossible if $Z$ is preperiodic under $G$. This proves Theorem 1.

## 5. Which orbits are dense?

**Criterion.** An orbit is Zariski dense exactly when both base coordinates are wandering and the orbit never meets $I\cup W$.

Necessity follows from the invariant sections and projection. For sufficiency, Section 1 first gives base density. Indeed the closure of a sufficiently late tail of the orbit is invariant with equality by Noetherianity and properness, so its components are periodic. Neither a periodic curve nor a point can contain the tail, even allowing a finite union, when both coordinates wander.

A proper periodic subvariety of $X$ dominating $S$ must be a surface. We claim the only such irreducible surfaces are $I$ and $W$. Suppose another one exists. Base change via $\pi\times\pi:E^2\to S$ and take a periodic irreducible component dominating $E^2$, which exists by finiteness and the induced isogeny $D=([\alpha_+],[\alpha_-])$. Let $r>0$ be a period. Normalize $E^2$ in this component's function field to get a finite normal cover $a:B\to E^2$. The induced map $b$ on $B$ lifts $D^r$ and is finite. Indeed the function field embedding carries elements integral over a base chart to elements integral over its inverse image, hence defines a morphism on the normalization. Finiteness follows from properness and the finite map $D^r a$.

This cover is étale. If $R$ is the effective ramification divisor of $a$, composition at codimension-one points gives $R=R_b+b^*R$, since $D^r$ is étale. Here pullback of Weil divisors uses ramification indices under finite maps. For the ample class $H$ pulled back from a product of equal-degree ample divisors on $E^2$, one has $b^*H\equiv 2^rH$ and $\deg b=2^{2r}$. The projection formula gives $(b^*R\cdot H)=2^r(R\cdot H)$. Effectivity forces $R=0$, and purity of the branch locus over smooth $E^2$ gives étaleness.

The affine fiber coordinate is a rational section $u$ of the pullback of $L$ to $B$. Its pole divisor $P$ satisfies $b^*P=2^rP$ by the monic fiber polynomial up to a unit. In local trivializations the leading term is the unique term of most negative order at any pole. The map $b$ is étale by its commuting diagram with the two étale maps. Thus a nonempty finite support of poles is impossible, since the order at the forward image of a pole would multiply by $2^r$ at every step. Normality makes $u$ regular.

Choose an origin over zero on $B$. A connected finite étale cover of an abelian variety with such an origin is an abelian variety with $a$ an isogeny. This also follows over the complex numbers from finite-index sublattices and the projectivity of the cover. After extending algebraically closed fields these arguments are unchanged, or one can descend the finitely many defining data to a finitely generated field and embed it in $\mathbb C$. An iterate $b^l$ fixes the origin if one initially chooses a periodic point in the finite fiber over zero as the origin. It is then a group homomorphism. Choose an isogeny $j:E^2\to B$ with $a j=[M]$ for a positive integer $M$, by factoring multiplication through the quotient by the kernel of $a$. Then $b^l j=jD^{rl}$ because the two homomorphisms agree after $a$ and differ by a map into a finite kernel.

On pulling the section back along $j$, put $u'=j^*u$ and $s'=[M]^*(\pi\times\pi)^*s$. The same first-step argument as in Section 3 gives
$$
 u'(u'-s')\ \mid\ (D^{rl})^*u' .
$$
The case $u'=0$ gives $W$, and $u'=s'$ would imply $u'=0$ since the first step then enters $W$. Thus the two nonzero sections $u'$ and $u'-s'$ have divisors made up entirely of preperiodic coordinate fibers on $E^2$. A section of an external tensor product supported in this way is a product of sections on the two factors. Indeed its two divisors on the factors determine the two line bundles by restriction to slices, and sections with equal divisors differ by a scalar. The external factors have positive degrees. But $s'$ is a product with exclusively wandering zeros, since multiplication by $M$ commutes with the isogenies. The same simple-tensor contradiction proves the claim.

Finally a dense base projection forces a periodic component of the tail closure to dominate the base. For an orbit avoiding both sections the component cannot be either section, as the tail is dense in its closure. Hence the orbit is dense in $X$.

**Arithmetic consequences.** Dense rational orbits occur already by choosing the base to be $(p_+,p_-)$ and taking the fiber coordinate nonintegral at a good finite place. Indeed outside finitely many primes the line bundles, section and isomorphisms extend to integral models. In integral frames along the base orbit the ensuing absolute values of the coordinate square at every step, so neither section is reached. Dense orbits imply absence of nonconstant invariant rational functions. Indeed invariance under each iterate makes the function constant on the part of the orbit in its domain of definition, by equality of morphisms on the common domain. For algebraic points the rank-327 prediction also follows immediately. For an ample anticanonical height $h$, the relation $h(Fx)=2h(x)+O(1)$ gives $h(F^m x)=2^m\widehat h(x)+O(1)$ by summing a geometric series. The limit height is positive at a wandering algebraic point by Northcott, since all iterates lie in one number field. Comparison of ample heights gives arithmetic degree two for any ample height. The first dynamical degree is two by the pullback action on the Picard basis. These height conclusions are standard for polarized endomorphisms.

## 6. Return times over number fields with residue degree one above 3

This section specifies a choice of the section $s$ in Theorem 1. For this choice let $K$ be any number field with a place $v$ of residue degree one above 3. Put $M=K_v$, write $\mathcal O_M$ for its valuation ring and choose a uniformizer $\varpi$. Thus $M/\mathbb Q_3$ is totally ramified, and the unramified quadratic field that splits the two factors remains quadratic over $M$. For every $x\in X(K)$ and every closed subvariety $V$, the set of nonnegative $m$ with $F^m(x)\in V$ is a finite union of arithmetic progressions, allowing singletons. One may take $V$ defined over $K$, since for testing $K$-points one can expand the finitely many coefficients of equations over any larger field in a basis of their $K$-span. No assertion about all algebraic points at places of arbitrary residue degree is made here.

### Choice of reduction

The prime 3 is inert in $k$, and $E$ has good reduction there by its displayed equation. The isogenies have degree two prime to 3 and extend over the good model, giving separable degree-two maps on the quotient in the residue field. We use integral bundle identifications at 3. In detail, the isogenies extend by the Néron mapping property, their kernels are étale and the quotient by the sign involution is the projective line in the $x$ coordinate. The pullback line bundles agree with $\mathcal O(2)$ on the relative line, so the two conjugate identifications can be scaled to be integral isomorphisms. For a rational choice of the first identification over $k$ this requires only adjusting its valuation at the single prime over 3. The Weil restriction and conjugate bundle constructions descend over the unramified quadratic extension of $\mathbb Z_3$.

The square of 3-Frobenius on the reduced elliptic curve is $[-3]$. For instance Frobenius interchanges the two eigenspaces of the conjugate complex multiplications on the rational 2-adic Tate module, so has trace zero and determinant three. The eigenspaces are distinct lines since the degree polynomial of $[\alpha_+]-[m]$ is the quadratic norm polynomial, also after good reduction. Equivalently one can use the inert-prime supersingular reduction of this CM curve.

Every point of $\mathbf P^1(\mathbf F_9)$ lifts to a point $R$ of $E$ with $[-3]R=\pm R$, hence to $E[4]$. On $E[4]$ the map $[\alpha_+]$ is contracting on one cyclic summand of order four and invertible on the other. Indeed its characteristic polynomial $t^2-t+2$ has two distinct roots modulo 2, giving the direct sum decomposition on the 2-adic Tate module by Hensel lifting. On the unit summand the action modulo four is $\pm1$. Thus every point of the line over $\mathbf F_9$ eventually maps to one of the three fixed points of $B_+$ given by the unit summand modulo sign. The conjugate statement holds for $B_-$. At a fixed point the derivative on the line is nonzero, since the isogeny is étale and the quotient ramification indices at $R$ and $[\alpha_+]R=\pm R$ agree.

The reduced base $\mathbf F_3$-points correspond to $a\in\mathbf P^1(\mathbf F_9)$ paired with their conjugates. At each of the three fixed points choose the norm frame of $L$, the tensor product of a frame in the first factor and its conjugate. Write $c\in\mathbf F_3^\times$ for the value of $\iota$ in this frame. We will arrange $s$ to have value $-1/c$ in that frame. Then, writing $z=s t$ at that point, the reduced fiber map in the coordinate $t$ is $t\mapsto -t(t-1)$. Every finite point over $\mathbf F_3$ eventually reaches zero and the derivative at zero is one.

To see simultaneous realizability, change projective coordinates over $\mathbf F_9$ to put the three fixed points at $[1:0],[0:1],[1:1]$. In the corresponding evaluation frames the three values of $s$ are norms of $a,b,a+b$ for the linear form $aX+bY$. Arbitrary nonzero target values for these three norms are possible. Fix $a$ of the required norm and let $u,v$ be the required norms of $b/a$ and $1+b/a$. It suffices to prescribe norm $u$ and trace $v-1-u$. The discriminant of the corresponding quadratic over $\mathbf F_3$ is $(v-1-u)^2-u$. If $u=1$ this is zero or $-1$, and if $u=-1$ it is $-1$. In either case a root in $\mathbf F_9$ has the required trace and norm, including the double-root case. This proves the required interpolation. Lift the form and its conjugate with wandering zeros as in Section 1.

### Integral fiber coordinates

Every base point extends over $\mathcal O_M$ by properness. Use integral frames of the pulled-back line along the orbit. At every step the fiber polynomial is a unit times $z(z-s)$ with integral $s$. An integral initial fiber coordinate stays integral, and the preceding reduction shows the orbit eventually lies in the residue class of a fixed point on $W$ with invertible differential. The derivative is block triangular there with the two invertible base derivatives and unit fiber derivative.

Here is the local argument. In smooth integral parameters centered at a lift of the fixed residue point, divide the parameters by $\varpi$ on this residue class. The resulting self-map on the unit polydisk is given by restricted power series over $\mathcal O_M$ whose reduction is an invertible affine map. Indeed the constant term before division is divisible by $\varpi$ and coefficients of terms of degree at least two become divisible by $\varpi$. A positive iterate reduces coefficientwise to the identity since the affine group over the residue field is finite. If a restricted map is the identity modulo $\varpi^a$ for $a\ge1$, its third iterate is the identity modulo $\varpi^{a+1}$. Indeed, writing the map as $x+\varpi^a H(x)$, the change after three steps is $3\varpi^a H(x)$ modulo $\varpi^{2a}$ by substitution. Iterate until $a\,v_3(\varpi)>1/(3-1)$, with $v_3(3)=1$. By [Poonen, Theorem 1](https://arxiv.org/pdf/1307.5887#page=1) each associated progression now admits restricted analytic interpolation in the iterate index. Local equations of the target evaluated along each interpolated orbit give analytic functions on the unit disk, by working in a chart containing the whole residue class and clearing coefficient denominators. Each is identically zero or has only finitely many zeros by Strassmann's theorem. This proves the assertion in this case.

### Infinity and escape

On $I$ the map is $T$. Lifting to the étale isogeny on $E^2$ proves the return assertion by [Bell, Ghioca and Tucker](https://arxiv.org/abs/0808.3266) applied to the inverse image of the target. It also proves the corresponding return assertion for any closed target on the base.

It remains to treat an affine coordinate of absolute value greater than one. Its absolute value in integral frames is raised to the second power at every iterate. Since the two coordinates of the base are conjugate over $M$, they are either both preperiodic or both wandering. In the former case the base orbit is eventually periodic. Restricted to a returning fiber, membership concerns a whole projective line or a finite subset of it. Repeated visits to any one point force eventual periodicity, giving the assertion.

In the latter case the base orbit is dense and visits every proper closed subset only finitely often. Indeed every positive-step subsequence is dense by the base argument of Section 5 applied to the corresponding iterate. The base return theorem therefore rules out infinitely many visits. A proper irreducible target whose projection does not dominate the base is settled, using properness. We may assume the target is an irreducible divisor $V$ dominating $S$, different from $I$. Use a finite number field extension to split the base, define the equations and lift the initial base point to $P\in E^2$. Fix a place above $v$. The subsequent lifts are $P_m=D^mP$, all in this one number field.

The divisor $V$ has a fiber polynomial equation $\sum_{i=0}^j a_i z^i=0$ with section coefficients on $S$, since its line bundle is $\mathcal O_X(j)\otimes\rho^*\mathcal M$ for some $j>0$ and line bundle $\mathcal M$ on $S$. The leading coefficient $a_j$ is not identically zero as $I$ is not a component. The value of $a_j$ is measured in the induced frame of $\mathcal M\otimes L^{-j}$. In integral frames all the coefficients are bounded at the chosen place, by compactness of the integral model or by extending sections after a fixed scaling. At any hit of $V$ with base outside $V(a_j)$, dividing the equation by $z_m^j$ gives
$$
 |a_j(T^m\rho(x))|\le C |z_m|^{-1}=C |z_0|^{-2^m}.
$$
Thus a local height for the effective divisor of $a_j$ is at least $c 2^m-O(1)$ for some $c>0$ at such hits. The same bound holds after pulling back to $E^2$. Add a sufficiently positive effective divisor on $S$ and pull it back as well so the sum on $E^2$ is ample. The additional local height is bounded below away from the support in the sense of a uniform lower bound on its complement, and the base orbit meets the added support only finitely often.

Now apply [Faltings' approximation theorem, as stated in de Jong and Müller, Theorem 4.1](https://arxiv.org/pdf/1306.4030#page=5). For an ample divisor on an abelian variety over a number field and one place, outside its support only finitely many rational points have local height exceeding any fixed positive multiple of a chosen ample height. Local height choices differ by bounded functions here. The points $P_m$ are distinct, and their heights for a symmetric product polarization are $O(2^m)$ by the two isogeny degrees. This contradicts the local lower bound at infinitely many hits. In the special case of a nowhere-zero leading coefficient the displayed inequality already rules out infinitely many hits. Passing to finite unions and including the finite initial segment proves Theorem 2.

The proof of return times uses a special reduction at 3 and a number-field approximation theorem in the escaping case. An unrestricted residue degree, arbitrary transcendental 3-adic coordinates in that case, and the general return-time question remain outside its scope.
