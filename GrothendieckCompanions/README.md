# Polynomial subrings invisible to local and motivic comparison

Fix $B\ge1$. We exhibit countably many algebraically independent differences in the Grothendieck ring of varieties over $\mathbb Q$, all killed by every completion, by algebraic closure and by the integral Chow motivic measure. Independence persists modulo the affine line and after base change to **each** number field of degree at most $B$. For each separately constructed finite collection we can also compute the comparison kernels exactly, with all varieties coming from marked linear spaces on one smooth rational cubic.

## 1. A test for independence

Write $K(k)=K_0(\operatorname{Var}_k)$ and $\mathbb L=[\mathbb A^1]$, over a characteristic zero field $k$. We use [Bittner, Theorem 3.1 and Corollary 4.3](https://arxiv.org/pdf/math/0111062). Two consequences will be useful.

* There is an additive map from $K(k)$ to the free abelian group on stable birational classes of integral smooth projective varieties over $k$. It takes a smooth projective variety to the sum of its component classes. Indeed in the blowup relation the blowup is birational to the original variety and each exceptional projective bundle is stably birational to its centre. Split disconnected centres into components. This map kills $(\mathbb L)$ since a product with a projective line preserves each class and smooth projectives generate additively.
* There is a ring map to the split Grothendieck ring of Chow motives, taking smooth projectives to their motives. The blowup and projective bundle decompositions used here work with integral coefficients, as do the graph correspondences below.

Suppose $U,V$ are smooth projective geometrically integral with ample canonical bundle. If they are stably birational they are isomorphic. Indeed neither is geometrically uniruled. To recall the argument, a dominating family of rational curves would after slicing the parameter give a dominant generically finite rational map from a product with a projective line. On taking a smooth projective model of the parameter, the source product has no positive pluricanonical sections. Pullback of a nonzero pluricanonical section along the generically finite map gives one, since the map is separable and regular in codimension one. This is impossible.

Now a birational map $U\times\mathbb P^a\dashrightarrow V\times\mathbb P^b$ composed with projection to $V$ is constant on general projective-space fibres. Otherwise lines on those fibres would give a dominating family of nonconstant rational curves on $V$. Thus the projection factors rationally through $U$ over $k$, as one can check by evaluating at a general constant point of the projective-space factor over the infinite field. Applying the same argument to the inverse gives inverse birational maps of the bases. Their graded pluricanonical rings agree by pullback in both directions, and taking Proj recovers the varieties by ampleness. The argument includes a base equal to a point.

Consequently if a collection of such varieties has finite $k$-point counts equal to pairwise distinct primes, their classes are algebraically independent over $\mathbb Z$ even in $K(k)/(\mathbb L)$. Indeed all their finite products with repetitions still have ample canonical bundle, and the point counts distinguish the monomials by unique factorization, including the empty product. Thus the additive test sends the monomials to distinct basis elements. This does not require point counting on arbitrary varieties to define a motivic measure.

## 2. Exact comparison kernels in any finite number of variables

For an arbitrary $m\ge2$ choose distinct primes $p_1,\ldots,p_m$. Apply [Exact companions, §6](../ExactCompanions/README.md) with counts $p_i$. This gives smooth projective geometrically integral varieties $X_i$ with ample canonical bundle, all full one-step extension schemes on a single smooth rational cubic. For every number field $E$ of degree at most $B$ the classes of their base changes generate a polynomial ring
$$
 R_E=\mathbb Z[x_1,\ldots,x_m]\subset K(E),\qquad x_i=[X_{i,E}],
$$
since their counts over $E$ are the same primes. The map to $K(E)/(\mathbb L)$ is injective on this ring.

Each of the following maps restricted to $R_E$ has kernel exactly
$$
 (x_2-x_1,\ldots,x_m-x_1).
$$

* Base change to $K(E_w)$ at any single place $w$.
* Base change to $K(\overline E)$.
* The integral Chow motivic measure over $E$.

Indeed the varieties become isomorphic at each completion by base change of the local isomorphisms over the rationals. The twists split geometrically. For the motivic assertion the integral isomorphisms already exist over the rationals. It remains to see that the common image of $x_1$ is transcendental over $\mathbb Z$. For the first two maps we can even reduce modulo the respective affine line. Distinct Cartesian powers of the one variety, have different dimensions and hence different stable birational classes by §1. For the motivic map extend to the complex numbers and take the graded rational Betti realization. The polynomial of graded dimensions of the common motive has positive degree with leading coefficient one by the top cohomology of a connected smooth projective variety. Tensor products multiply this polynomial by Künneth, so no nonzero integral polynomial in that motive class can vanish. This proves the kernel assertions by taking the quotient identifying the variables.

The same finite construction works after any common geometrically connected finite étale pullback $T\to A$ of the auxiliary variety in [the cover comparison](../FiniteCorrespondences/README.md), provided the distinguished fibre has a rational point. The covers are geometrically connected by the fundamental group comparison and have ample canonical bundle by étaleness. For fixed $E$ their counts are $p_i c$ with $c=\#T_o(E)\ge1$. These integers are still multiplicatively independent. If $\prod_i(p_i c)^{a_i}=1$ with integral exponents, put $a=\sum_i a_i$. Taking the valuations at the $p_i$ gives $a_i=-a v_{p_i}(c)$. Summing forces $a=0$ and then every $a_i=0$. All the comparisons persist on these covers.

## 3. Countably many differences

Take disjoint pairs of primes over a countable index set, applying §2 separately to each pair. Write $D_i=[X_{i,1}]-[X_{i,2}]$. The entire collection of individual varieties has distinct prime counts over each allowed $E$, hence algebraically independent classes even modulo $\mathbb L$. Substitution of the differences of disjoint pairs into a polynomial ring is injective, as is seen by formally setting the second member of each pair to zero. The $D_i$ therefore have the claimed independence. All polynomials in them without constant term belong to the common kernel of every comparison in §2.

The countable construction allows the cubic to vary between pairs. Nothing here asserts independence after inverting the affine line.
