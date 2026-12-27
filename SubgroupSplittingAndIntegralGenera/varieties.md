# Rational varieties whose integral Chow motives detect an entire local–global genus

## The result

Let $M=\mu_n^X/\mu_n$ for a finite Galois set $X$ of size $s\ge5$ over $\mathbb Q$, with $n\ge2$. Use the diagonal denominator and write $A$ for the kernel of localization on $H^1(\mathbb Q,M)$. Assume that the geometric set $X$ can be labeled by distinct algebraic numbers $b_x$ equivariantly. This always holds by the primitive element theorem with independent rational translations on the orbits.

**Theorem 1.** There is a smooth projective rational variety $Y$ of dimension $s-1$ with geometric automorphism group $M$ as Galois module. Its **full genus** consists of smooth projective rational varieties $Y_a$ indexed by $a\in A$. Let $K$ be any number field, $a,b\in A$, and $\delta$ the restriction of $a-b$ to $H^1(K,M)$. The following conditions are equivalent.

1. The two varieties are isomorphic over $K$, equivalently $\delta=0$.
2. Their geometric Picard groups are isomorphic as integral Galois modules over $K$.
3. Their integral Chow motives over $K$ are isomorphic.
4. Their classes are equal in $K_0(\mathrm{Var}_K)[\mathbb L^{-1}]\otimes\mathbb Q$.
5. The difference of their classes is nilpotent in this last ring.

Moreover, for **any** set of primes $S$, their Chow motives with coefficients in $\mathbb Z[S^{-1}]$ are isomorphic exactly when $\operatorname{ord}(\delta)$ has all its prime factors in $S$. The same holds for the geometric Picard modules with these coefficients. No compatibility of the motivic or linear isomorphisms with the geometric automorphism action is required.

Thus the diagonal modules constructed in [the subgroup splitting theorem](README.md) realize every finite abelian group, with all the indicated simultaneous splitting tests, already among rational varieties and their **unmarked integral motives**. All these rational varieties have the same rational Chow motive and their differences vanish modulo $\mathbb L$. Nevertheless every nonzero difference between distinct classes survives every power of $\mathbb L$ and is nonnilpotent, even with rational coefficients in the ring of varieties. This contrasts with the locally invisible nilpotents constructed from genus-one torsors in *Locally isomorphic surfaces give motivic nilpotents of every order*.

## 1. The configuration

Let $V$ be the rational vector space of the étale algebra belonging to $X$. In geometric coordinates on $\mathbb P(V)$ the all-nonzero locus is a torus $T$ over the ground field, the quotient of the restriction of scalars of the multiplicative group by the diagonal multiplicative group. Its $n$-torsion is $M$. Every $a\in A$ is represented by a fiber of $[n]:T\to T$. Indeed $H^1(\mathbb Q,T)$ injects into the Brauer group by Hilbert 90, so its local kernel is zero by Brauer–Hasse–Noether. This also proves finiteness of $A$ directly in conjunction with the usual finite-module argument. Over a common finite splitting field any locally trivial class restricts to a homomorphism into a constant finite group vanishing on all decomposition groups, hence zero by Chebotarev. Inflation from the finite quotient suffices.

For each $w\in A$ take $m_w$ distinct fibers of class $w$ where the $m_w$ are distinct powers of two at least two. Rational translations give infinitely many choices since $T$ is an open in projective space and $M$ is finite. Make all fibers disjoint, and designate one fiber of class zero to be $M$ itself. Blow up $\mathbb P(V)$ along the union. Above every point $z$ of the designated fiber blow up once more, at the point of the exceptional projective space corresponding to the tangent direction
$$
(z_x b_x)_{x\in X}\pmod{\langle z\rangle}.
$$
The entries are distinct, so the direction is nonzero. These prescriptions are Galois invariant and preserved by $M$. Call the result $Y$.

### Recovering the unmarked centers

Put $d=s-1$. In the blowup of a smooth $d$-fold at a reduced finite center, any geometric divisor isomorphic to $\mathbb P^{d-1}$ either is an exceptional component or misses every exceptional component. Indeed intersection with a distinct exceptional divisor, if nonempty, contains a curve since $d\ge3$. The contraction would then contract a curve in the given projective space, hence all of it by pulling back an ample line bundle. This forces it to be exceptional.

Apply this twice. The intrinsic divisors isomorphic to $\mathbb P^{d-1}$ with normal bundle $\mathcal O(-1)$ are precisely the last exceptional divisors and the first exceptional divisors above the undesignated fibers. Indeed a divisor missing the exceptional loci and descending to projective space has positive normal bundle there. The first exceptional divisors over the designated fiber have been blown up at a point and are no longer projective spaces. Contracting the intrinsic collection gives the blowup of projective space just at $M$. Every automorphism descends through this contraction and then, by the same argument, to projective space. Descent follows since the composite is constant on each fiber and the base is normal, or by taking the image of the graph and using finite birationality. The descended projectivity preserves $M$ as a set, and must preserve the second centers over it since those lie on the remaining exceptional divisors, unlike the other contracted centers.

The degree-$n$ forms vanishing on $M$ are exactly the diagonal combinations $\sum_x a_x z_x^n$ with $\sum_x a_x=0$. Restrict monomials to roots of unity in each coordinate. Distinct exponents give distinct characters except that the pure powers all give the trivial character. The singular forms in this linear system constitute the hyperplanes $a_x=0$, each with general member singular at the single corresponding coordinate vertex. A projectivity preserving $M$ thus permutes the vertices and is monomial. Its diagonal part belongs to $M$ by evaluating on the all-ones point. The permutation must preserve the list $(b_x)$ up to one affine transformation by the tangent condition.

Choose the labels with trivial geometric affine stabilizer. This is a nonempty open condition on the entries since an affine transformation preserving a generic ordered configuration up to permutation is the identity (compare the ratios of differences for all triples). The rational points of $V$ are Zariski dense. Thus the full group is $M$, acting diagonally, and the Galois action on it is the prescribed action. The automorphism scheme introduces no additional forms in characteristic zero, where group schemes locally of finite type are smooth.

Twisting by $a$ translates the class of each center $w$ to $w+a$, using the convention that descent is modified by the given cocycle. The ambient projective space stays split because the cocycle dies in $H^1(\mathbb Q,T)$. Hence every twist in the genus is rational. Ordinary descent accounts for all companions, since isomorphism over a completion implies isomorphism over the algebraic closure by specialization. As $M$ is abelian, the obstruction to isomorphism over $K$ is exactly $\delta$.

## 2. A coefficient bound for abelian twists

**Theorem 2.** Let a finite abelian Galois module $N$ of exponent $e$ act over a number field $k$ on a smooth projective variety $Z$. For every everywhere locally trivial class $\alpha\in H^1(k,N)$ the twist $Z_\alpha$ has the same Chow motive as $Z$ over $k$ with coefficients in $\mathbb Z[1/e]$. The comparison is by an invertible linear combination of geometric action graphs and works even if the action is not faithful. If only the primes dividing the order of $\alpha$ are inverted the conclusion still holds.

Apply the Fourier construction and graph descent of [Section 5 of the point interpolation note](points.md). There the group used in the proof may be any finite abelian Galois module acting on the variety. Only the cocycle condition and cyclic triviality enter the construction of the unit. In the nonfaithful case push the two inverse group-ring elements along the action, adding coefficients when graphs coincide. Their graph sums are invariant and still compose to the diagonal by the group-ring identity. Pullback by these graph sums also gives inverse maps on geometric Picard modules commuting with Galois. The primary reduction in that proof inverts only the primes dividing the order of the twisting class.

For Theorem 1 apply Theorem 2 to $Y_b$ over $K$ with twisting class $\delta$. The group still acts since it is abelian, and restriction preserves local triviality. This proves the sufficient direction for all coefficient claims.

## 3. Detecting each missing prime

Fix a prime $p$ such that the $p$-primary component of $\delta$ is nonzero. Work over $K$. Choose a Sylow pro-$p$ subgroup $P$ of the absolute Galois group, or work in a common finite quotient and take its Sylow subgroup for all the permutation calculations. For a finite-dimensional $\mathbb F_p$-representation $U$ write
$$
d_P(U)=\operatorname{rank}\bigl(U^P\longrightarrow U_P\bigr),
$$
using invariants and coinvariants. This is additive on direct sums. On permutation modules it counts the points fixed by $P$, since a nontrivial transitive orbit has size divisible by $p$ and its orbit sum maps to zero. In particular it is multiplicative on tensor products of permutation modules.

A torsor of class $w+a$ has a $P$-fixed geometric point exactly when the restriction of $w+a$ to $K$ has zero $p$-primary part. Indeed positive cohomology of a finite $p$-group is killed by its order, and corestriction after restriction multiplies by the prime-to-$p$ index on the finite quotient. Inflation into absolute cohomology is injective for the quotient through which the action factors. When such a point exists the number of fixed points is $|M^P|$.

Write $r_a$ for the fixed count of all the geometric blowup centers, including the last blowup. Thus
$$
r_a=|M^P|
\sum_{w : \ \operatorname{res}_K(w+a)_p=0}
(m_w+\mathbf 1_{w=0}).
$$
The indexing sets for $a,b$ are different cosets, since $\delta_p\ne0$. They are nonempty since $-a,-b$ respectively are eligible. By our choice of multiplicities the sums are different by uniqueness of binary expansion, including the possible unit contribution from the final center. Hence $r_a\ne r_b$.

The geometric Picard group has a permutation basis consisting of a hyperplane class and the total transforms of all successive exceptional divisors. Its reduction modulo $p$ thus has invariant $1+r_a$ on $Y_a$. This excludes an isomorphism with coefficients in any $\mathbb Z[S^{-1}]$ omitting $p$. An isomorphism of Chow motives would also give an isomorphism on geometric codimension-one Chow groups equivariant for Galois, proving the same exclusion.

### Surviving inversion of the affine line

For explicitness take the split Grothendieck ring of finite-dimensional continuous $\mathbb F_p$-representations of the absolute Galois group of $K$. Only direct sum relations are imposed. With an indeterminate $t$, send smooth projective $W$ to
$$
\sum_j [H^j_{\mathrm{et}}(W_{\overline K},\mathbb F_p)]t^j.
$$
This defines a ring map from $K_0(\mathrm{Var}_K)$ by [Bittner's presentation](https://arxiv.org/abs/math/0111062), the projective bundle and blowup decompositions and Künneth. The decompositions are Galois equivariant with these coefficients. For the blowup along a smooth codimension-$c$ center they use pullback from the original and exceptional pushforward of the pullbacks of center classes times powers $0,\ldots,c-2$ of the relative hyperplane class. Their invertibility can be checked by comparison with ordinary cohomology over $\mathbb C$. The affine line maps to $t^2[\mathbb F_p(-1)]$, invertible after adjoining $t^{-1}$.

Apply the additive functional $d_P$ coefficientwise. Tate characters over $\mathbb F_p$ are trivial on $P$. On the subring generated by these varieties and the invertible affine line this evaluation is multiplicative because all the restricted modules are permutation modules, including all their tensor products. The difference $[Y_a]-[Y_b]$ maps to
$$
(r_a-r_b)\sum_{j=1}^{d-1}t^{2j}.
$$
This is a nonzero integer polynomial. Consequently every positive power survives after rationalization and inversion of $\mathbb L$. Indeed the difference is transcendental over $\mathbb Q$ in that ring. But the ordinary blowup identity makes the difference a multiple of $\mathbb L$ since both series of centers have codimension $d$. This proves Theorem 1.

**Scope.** The comparison uses integral Chow motives and their coefficient localizations, and separately the ring of varieties with the affine line inverted. Rationalizing that ring is different from passing to rational Chow motives. The latter lose every distinction in this family. The filtered degree prescriptions come from the indicated arithmetic input, while the point configurations and the comparison theorem apply to every diagonal module of the stated form.
