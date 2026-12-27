# Index, integral Chow motives and a full genus of curves

## Main result

For every $k\ge1$ put $A=\mathbb F_2^k$. There is a family of smooth projective geometrically integral curves $C_a/\mathbb Q$, indexed by $a\in A$, forming the **entire genus** of $C_0$, i.e. all rational classes isomorphic to it at every completion. Their geometric automorphism groups are elementary abelian and act freely. There is a multiquadratic field $F/\mathbb Q$ and for each subspace $D\le A$ a subfield $K_D$ with

$$
[K_D : \mathbb Q]=|D|,\qquad K_D K_J=K_{D+J},\qquad K_D\cap K_J=K_{D\cap J}.
$$

The following hold simultaneously.

1. Over $K_D$ the curve $C_a$ has a point exactly when $a\in D$. Its index, its least closed point degree and the period of its degree-one Picard torsor are all **one** for $a\in D$ and **two** otherwise. In particular all but one of the rational classes have adelic points but no zero-cycle of degree one.
2. For $a,b\in A$, each of the following over $K_D$ is equivalent to $a-b\in D$.
   * The curves are isomorphic.
   * Their integral Chow motives are isomorphic.
   * Their Chow motives with $\mathbb F_2$ coefficients are isomorphic.
   * They are stably birational.

   In contrast all members already have isomorphic Chow motives over $\mathbb Q$ with $\mathbb Z[1/2]$ coefficients.
3. A number field identifying all the curves labeled by $D$ has degree divisible by $|D|$, and $K_D$ attains equality. This last bound is for isomorphisms. We do not infer it for arbitrary fields supplying simultaneous points.
4. There is a single abelian variety $B/\mathbb Q$ with finite $B(F)$ and an injection
$$
A\hookrightarrow \ker\left(H^1(\mathbb Q,B)\longrightarrow\prod_v H^1(\mathbb Q_v,B)\right)
$$
whose restriction to $K_D$ has kernel exactly $D$. Each $C_a$ maps to the corresponding $B$-torsor. More generally over every intermediate field of $F$, having a point on $C_a$, having a degree-one zero-cycle on it, and splitting the corresponding torsor are equivalent.

The key distinction from controlling points of bounded degree is that all **odd** point degrees are excluded at once in the insoluble cases. We use a cyclotomic trace kernel to retain the finite cohomology classes inside an abelian variety, followed by a free action on a curve. The construction is existential.

## 1. The elementary splitting module

This is the exponent-two specialization of *Prescribing the splitting of every subgroup of a local–global genus*. We include the argument. Put $T=A^\vee$ over $\mathbb F_2$ and $G=T^m$ with $m=k+2$. Choose $F$ with Galois group $G$ by adjoining square roots of $km$ primes chosen successively congruent to 1 modulo 8 and all preceding primes, avoiding 3 and 5. Dirichlet gives the primes. Independence follows from valuations. Quadratic reciprocity makes every other radical split at each chosen prime. Everything splits at 2 and infinity, and all remaining primes are unramified. Thus all decomposition groups are cyclic.

Let $H_j$ be the kernel of projection to the $j$th copy of $T$ and $L$ the diagonal $T$. Put
$$
X=\coprod_{j=1}^m G/H_j\ \amalg\ G/L,\qquad
M=\mathbb F_2^X/\mathbb F_2\mathbf 1.
$$
For $a\in A$ take the cocycle $c_a(g)$ given by zero on coordinate orbits and by the constant $a(g_1)$ on $G/L$, modulo common constants. This is a coboundary on each cyclic subgroup. Indeed on orbits with no fixed point any constant is a coboundary for an involution (assign opposite entries on the two-cycles for the constant one). On orbits with fixed points the prescribed constants agree, since $L\cap H_j=0$. Subtract that common value. Thus the inflated classes vanish locally.

Conversely a locally trivial class factors through $G$ by Chebotarev over $F$, and is trivial on cyclic subgroups by Chebotarev over $\mathbb Q$. Its obstruction to lifting to $H^1(G,\mathbb F_2^X)$ is a central extension by $\mathbb F_2$, split on each $H_j$ by evaluation at the fixed zero coset. Every two coordinate basis vectors lie in a common $H_j$. Their lifts therefore commute, and each may be chosen of order two, giving a global splitting. Shapiro now identifies the restriction data with one character per stabilizer modulo restrictions of a common global character. Cyclic triviality forces agreement on intersections by evaluating at fixed cosets. The coordinate characters consequently glue to a unique global character by their basis values. After subtracting it only a character on $L$ remains. The $c_a$ realize all of these, giving precisely $A$.

Set $J_D=\{g:g_1\in D^\perp\}$ and $K_D=F^{J_D}$. The field identities follow by duality. The $c_a$ for $a\in D$ vanish identically on $J_D$. Conversely if $c_a$ is a coboundary on any $J\le G$, lifting that coboundary to functions gives a common character $\lambda$ on $J$ vanishing on $J\cap H_j$ and agreeing with $a$ on $J\cap L$ (evaluate at fixed zero cosets). For $J_D$ the coordinate summands generate, forcing $\lambda=0$, hence $a\in D$.

If $[G:J]<2^k$, every such $\lambda$ vanishes. Otherwise it factors separately through each coordinate, yielding nonzero linear forms $\alpha_j$ on $T$ after extending from the projected subspaces. The $m-1$ independent forms $\alpha_j(g_j)-\alpha_1(g_1)$ for $j>1$ annihilate $J$, impossible. Thus if all $c_a$ for $a\in D$ die, $J\cap L\subseteq\operatorname{diag}D^\perp$, giving $[G:J]\ge|D|$ in this case as well. For any number field take $J$ its Galois image in $G$. Inflation from this image is injective and the index divides the degree. This proves the divisibility for the splitting module.

## 2. A rank-zero host retaining the classes

Take the elliptic curve
$$
E : \quad y^2=x(x-5)(x-15).
$$
Let $\mathbb Q_j$ be the degree-$2^j$ layer of the cyclotomic $\mathbb Z_2$-extension of $\mathbb Q$. Its intersection with $F$ is trivial since $F$ splits at 2. The ranks of $E(F\mathbb Q_j)$ stabilize. Indeed the rational Mordell–Weil representation of $G$ decomposes over $\mathbb Q$ into sign characters, with the corresponding summands the rationalized Mordell–Weil groups of the quadratic twists of $E$ over $\mathbb Q_j$. Each has bounded rank by the cyclotomic finite-generation theorem for elliptic curves over $\mathbb Q$ (Rohrlich and Kato, see [W. Stein, *Visibility of Mordell-Weil Groups*, p. 594](https://ems.press/content/serial-article-files/26014), proof following Proposition 3.0.3). Only finitely many twists occur.

Also $E(F\mathbb Q_j)[2^\infty]=E[2]$. In fact in a split equation with roots $e_i$, if a nonzero two-torsion point $(e_i,0)$ is twice a point, then both $e_i-e_h$ for $h\ne i$ are squares. To see this, shift $e_h$ to zero and write the equation as $y^2=x^3+ux^2+vx$. The doubling formula gives $x(2P)=(x(P)^2-v)^2/(4y(P)^2)$. The fields are totally real, excluding all but the largest root. For it the difference 15 is not a square by the valuation at 5 since our fields are unramified there.

Choose $j\ge1$ beyond rank stabilization. Put
$$
R=\ker\left(\operatorname{Res}_{\mathbb Q_j/\mathbb Q} E
 \xrightarrow{\mathrm{Tr}}
 \operatorname{Res}_{\mathbb Q_{j-1}/\mathbb Q} E\right).
$$
Here the restrictions use the corresponding base changes of $E$. Over an algebraic closure the map adds disjoint pairs, so the kernel is an abelian variety. Its $F$-points are the trace-zero subgroup for $F\mathbb Q_j/F\mathbb Q_{j-1}$. It is finite by the equality of ranks and multiplication by two on the lower group. Its two-primary part is precisely the constant $E[2]$, since all those points have trace zero. This is a trivial $G$-module.

Now use the abelian variety
$$
B=R^X/R_{\mathrm{diag}}
$$
with permutation descent on the factors. Over $F$ the diagonal inclusion splits by any coordinate, so $B(F)=R(F)^X/R(F)$ equivariantly and is finite. Choosing a basis of $E[2]$ identifies its two-primary part with $M\oplus M$. A line in $E[2]$ gives a Galois-equivariant group scheme embedding $M\hookrightarrow B$ inducing the first summand.

For every $J\le G$ the map
$$
H^1(J,M)\longrightarrow H^1(J,B(F))\longrightarrow H^1(F^J,B)
$$
is injective, first by the direct summand property and then by inflation–restriction. Let $B_a$ be $B$ twisted by translations through $c_a$. The above argument proves the claimed injection and the exact splitting test over all intermediate fields. In particular these classes are locally trivial of order two when $a\ne0$. No finiteness conjecture for the Tate–Shafarevich group is involved.

## 3. A free action with no extra automorphisms

We construct an $M$-equivariant morphism $C\to B$ with $C$ a smooth projective geometrically integral curve having a rational point and full geometric automorphism group $M$. The action on $B$ is translation.

In $B/M$ cut a smooth curve $D$ through the origin by successive sufficiently ample hypersurfaces through that point over $\mathbb Q$. Bertini away from the origin and freedom of first jets there suffice, with rational choices by density. Its inverse image $W$ in $B$ is smooth by étaleness and geometrically connected by connectedness of successive ample divisors, applied after each cut. Thus $W$ is geometrically integral. Both curves have genus greater than one by adjunction with ample cuts, since $\dim B>1$. The map $p:W\to D$ is a connected étale $M$-torsor. In particular $W$ contains zero, and its geometric automorphisms over $D$ are precisely $M$.

To remove any further automorphisms take a high-degree line bundle $U$ on $D$ over $\mathbb Q$. In its total space take the cubic cover given by
$$
w^3-3s w+2t=0,\qquad s\in H^0(D,U^2),\qquad t\in H^0(D,U^3).
$$
Fix $s(0)=1,t(0)=0$ in a rational trivialization. Pull this cover back to $W$, calling the resulting degree-three map $q:C\to W$. It has a rational point above zero at $w=0$.

Choose $s,t$ so the divisor of $s^3-t^2$ is reduced and its inverse image on $W$ has stabilizer precisely $M$ in $\operatorname{Aut}(W_{\overline{\mathbb Q}})$. For high degree all first jets away from zero are free by Riemann–Roch. Common vanishing or a multiple discriminant zero imposes at least two conditions per point, so a general pair has only simple branching, off zero. For each of the finitely many $\gamma\notin M$ choose a geometric point $z$ with $p(z)\ne p(\gamma z)$ both different from zero. Force discriminant vanishing at the first and nonvanishing at the second by evaluation surjectivity. This shows that preserving the pulled-back divisor is a proper closed condition (equality of effective divisors in the symmetric power). Intersecting these finitely many open conditions still allows rational choices.

The monic equation gives finite flatness and direct image of the structure sheaf on $W$ equal as module to $\mathcal O_W\oplus p^*U^{-1}\oplus p^*U^{-2}$. Thus $C$ is geometrically connected. Simple discriminant gives smoothness and at each branch value one point of ramification index two and one unramified point, by the local cubic equation. The resulting smooth projective geometrically integral curve has genus arbitrarily large by Riemann–Hurwitz. The map $q$ has no nontrivial geometric deck group since a separable cubic extension admitting a nontrivial automorphism would be Galois, incompatible with simple branching.

Choose the degree so $g(C)>6g(W)+4$. For any geometric automorphism $\alpha$ of $C$, the maps $q$ and $q\alpha$ give the same subfield. Otherwise by primeness of three they generate the full function field, contradicting Castelnuovo–Severi. Explicitly the image in $W\times W$ would be a curve $Z$ birational to $C$ of bidegree $(3,3)$. The sum of two fiber classes is ample of square two and intersects $Z$ in six, so $Z^2\le18$ by Hodge index. Adjunction gives arithmetic genus at most $6g(W)+4$. Consequently $\alpha$ descends to a branch-preserving automorphism of $W$, hence an element of $M$. All elements of $M$ already lift by construction and the deck kernel is trivial. This identifies the full automorphism group Galois-equivariantly. Its action is free because it is free on $W$. The composite $C\to W\hookrightarrow B$ is the required equivariant morphism.

## 4. Index, period and motive tests

Twist $C$ by the cocycles of Section 1 to obtain $C_a$. The full automorphism calculation and Galois descent give precisely the asserted genus. A locally isomorphic curve is geometrically isomorphic by specialization of the isomorphism and inverse. The group is abelian so the isomorphism torsor of two twists is governed by their difference. The equivariant map gives $C_a\to B_a$. The curve has points everywhere locally because $C$ has a rational point.

Let $K=F^J$. When the class of $c_a$ dies over $K$, the curve is isomorphic to $C$ over $K$. Otherwise $B_a$ has order two as a torsor over $K$. Every closed point degree of $C_a$ is even by restriction and corestriction for that torsor. Conversely $c_a$ dies on the kernel of the single linear functional $g\mapsto a(g_1)$ restricted to $J$. This kernel has index two in the nontrivial case. Thus a quadratic extension suffices and the least degree and index are two. By the universal property of the Albanese torsor, the morphism to $B_a$ factors through the degree-one Picard torsor of $C_a$, inducing its class under a map of abelian varieties. Hence the Picard torsor has order at least two and its order divides the index. This proves the period assertion.

If $a-b\notin D$, choose a subspace $D'$ containing $D$ such that exactly one of $a,b$ lies in $D'$. In the quotient take the span of one nonzero class if both are nonzero and otherwise take zero. Over $K_{D'}$ one curve has a point and the other has even index. The unit motive splits off the motive of the first with $\mathbb F_2$ coefficients, and cannot split off that of the second. Indeed the two maps to and from the unit are represented by a scalar multiple of the fundamental class and a zero-cycle, with composition given by the corresponding multiple of its degree. This excludes isomorphism over $K_D$ already with $\mathbb F_2$ coefficients, hence also integrally. Stable birationality is impossible as well. A dominant rational map from a product with projective space to a positive-genus curve factors rationally through the base by restriction to general lines and Riemann–Hurwitz. Applying this to both directions would give birational, hence isomorphic curves.

Finally an elementary graph argument compares Chow motives after inverting two. For the difference cocycle $c:G\to M$, every $c(g)$ lies in $(g-1)M$ by local triviality and Chebotarev. In the group ring $\mathbb Z[1/2][M]$ seek a unit $u$ with $[c(g)]g(u)=u$, writing $[x]$ for basis elements. Fourier evaluation splits this ring into one copy of the coefficient ring for each sign character $\chi$ of $M$. Take the value one at each orbit representative and transport by $u_{g\chi}=(g\chi)(c(g))u_\chi$. This is consistent by the cocycle law, since every stabilizer fixes the chosen value by $c(g)\in(g-1)M$. The resulting tuple of signs is a unit. Its coefficients on the geometric isomorphism graphs are Galois invariant for the affine action $x\mapsto c(g)+gx$. Summing the graphs with these coefficients thus descends as a cycle by summing full orbits. Use $u^{-1}$ on the inverse graphs for the opposite correspondence. The compositions give the diagonal as actual cycles since graph composition is transverse, giving group ring multiplication over the algebraic closure, and base change is injective on cycles. This proves the last motive assertion.

The construction separates prime-to-two motivic agreement from integral agreement without changing the full genus and retains the separation over its prescribed lattice of fields. The auxiliary curves and the cyclotomic layer are chosen existentially.
