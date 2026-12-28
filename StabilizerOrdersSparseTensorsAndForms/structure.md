# Prescribing entire local–global fibres with arbitrary abelian transition maps

## 1. The diagram theorem

Let $K$ be a global field. For a finite étale group scheme $A$ over $K$ and a finite extension $E/K$, write
$$
 \mathrm{Sha}^1(E,A)=\ker\left(H^1(E,A)\longrightarrow\prod_v H^1(E_v,A)\right),
$$
where $v$ runs over the places of $E$. For noncommutative $A$ the kernel means the fibre over the distinguished point. The main existence theorem uses commutative $A$.

**Theorem 1.** Fix $r\ge 0$ and assign a finite abelian group $B_I$ to each subset $I$ of $\{1,\ldots,r\}$. For each inclusion $I\subseteq J$ choose any homomorphism $f_{IJ}:B_I\to B_J$. Require only identities and compatibility under composition. Let $m\ge 2$ annihilate every $B_I$.

There are mutually linearly disjoint cyclic extensions $K_i/K$ of degree $m$, a Galois extension $L/K$ containing all of them with group
$$
 Q=C_m^r\times V,\qquad V=\prod_{p^a\Vert m}(C_p)^{a+1},
$$
and a finite commutative étale group scheme $A$ killed by $m$ and split by $L$ such that, for $K_I$ the compositum over $I$ and $K_\varnothing=K$, the **entire** groups and base change maps are
$$
 \mathrm{Sha}^1(K_I,A)\cong B_I,\qquad
 \operatorname{res}_{K_J/K_I}=f_{IJ}
$$
under these identifications. Every decomposition group of $L/K$ is cyclic. The extension can split completely at any prescribed finite set of places.

One smooth projective geometrically integral curve over $K$ of arbitrarily large genus realizes this diagram as its everywhere locally isomorphic forms, with origin the given curve. The group structure comes from an identification of its automorphism group scheme with $A$. The degree $m$ for each independent field and total splitting degree $m^{r+1}\operatorname{rad}(m)$, where $\operatorname{rad}(m)$ is the product of the distinct primes dividing $m$, are simultaneously optimal as uniform bounds in this setting.

Thus the maps may have arbitrary kernels and cokernels. For example all groups can be zero except a single nonzero group at an interior vertex. New classes then appear only there among the selected fields and disappear on every subsequent proper step. The [earlier construction for entire genera](../WholeGeneraOverFieldLattices/README.md) prescribes quotient maps from one initial group. Here the change is to present the *whole diagram* by two permutation modules. No statement that every class descends from the ground field is needed.

Every finite poset embeds in a subset lattice by principal downsets. A diagram of finite abelian groups on it extends to that lattice by assigning to a subset the colimit of the groups at the principal downsets it contains. Explicitly, take their direct sum modulo the identifications from their arrows. At a principal downset there is a terminal object, so its group is unchanged. The same exponent bound works. Consequently Theorem 1 also realizes arbitrary finite poset diagrams on a selection of intermediate fields.

## 2. A finite description of the local condition

Fix a finite Galois extension $L/K$ with group $Q$. For each place $w$ of $L$ let $Q_w\le Q$ be its decomposition group. Let $\mathscr S$ consist of all subgroups of these groups, allowing every $w$. This is a family closed under subgroups and conjugacy and contains all cyclic subgroups by Chebotarev. In the function field case the degrees of primes may vary, as required by the action on constants.

Suppose $A$ is split by $L$, and write $A$ also for its group of geometric points with the specified $Q$-action. For $D\le Q$ there is a natural identification
$$
 \mathrm{Sha}^1(L^D,A)=
 \ker\left(H^1(D,A)\longrightarrow
    \prod_{\substack{R\le D\\R\in\mathscr S}} H^1(R,A)\right).                 \tag{1}
$$
This works for noncommutative finite $A$ as well.

Indeed, over $L$ a locally trivial cocycle is a homomorphism of the absolute Galois group into a finite constant group that is trivial at all completions. Chebotarev applied to its kernel makes this homomorphism trivial. The original cocycle therefore factors through $D$. Two factored cocycles are cohomologous exactly when related by the same element of $A$ at the finite level. At a completion the corresponding finite image is $D\cap Q_w$. A cocycle inflated from this image is a coboundary precisely when it is one there, since the local map onto the image is surjective. Taking subgroups gives (1). For finite $A$ the analogous argument is independent of the characteristic, including when it divides $|A|$.

For a commutative $A$ and any $D$, restriction to a cyclic subgroup $C$ kills a class in (1). Corestriction back multiplies it by $[D:C]$. Taking the gcd over $C$ gives
$$
 \frac{|D|}{\exp D}\,\mathrm{Sha}^1(L^D,A)=0.                                      \tag{2}
$$
Here $\exp D$ is the lcm of element orders. This includes nonabelian splitting groups $D$.

## 3. A criterion on a fixed splitting field

For a subgroup $D$ put $T_D=\mathbb Z[Q/D]$. Use the category whose objects are the $T_D$ and finite direct sums and whose arrows are **all** integral $Q$-module maps. For $D\le H$ the projection $T_D\to T_H$ induces restriction in any contravariant functor. This is the permutation-module formulation of cohomological Mackey functors, related to [Yoshida's theorem](https://doi.org/10.2969/jmsj/03510179). We give the construction directly.

**Theorem 2.** Fix a collection $\mathscr H$ of subgroups containing $\mathscr S$ and use the full additive category on its $T_D$. A finite abelian diagram on $\mathscr H$ with the given restriction maps is realizable by the groups (1) of some finite commutative $A$ split by $L$ if and only if it extends to an additive contravariant functor $F$ on this category with $F(T_R)=0$ for all $R\in\mathscr S$. If $m$ annihilates the values of $F$, it can annihilate $A$ as well. A specified action of all arrows is realized.

### Necessity

Use
$$
 H^1(D,A)=\operatorname{Ext}^1_{\mathbb Z Q}(T_D,A)
$$
by induction and restriction, or Shapiro's lemma. In the extension description, lift the basis element $D$ and take the cocycle of its differences under $D$. Projection and conjugation have the usual restriction and transport effects. We check stability of (1) under every pullback.

An arrow $T_R\to T_H$ is specified by its value at $R$, an $R$-fixed sum of cosets in $Q/H$. Each orbit sum for $qH$ factors through $T_U$ for $U=R\cap qHq^{-1}$. The first arrow sends $R$ to the sum of $R/U$ and the second sends $U$ to $qH$. When $R\in\mathscr S$, pulling back a locally trivial class along the second arrow gives zero by (1). Therefore the class pulls back to zero under all arrows from local objects. Conversely this vanishing implies (1) by taking projections. The description is stable under precomposition and defines the required functor.

### Sufficiency

Choose a presentation on the selected objects
$$
 \operatorname{Hom}_Q(-,P_1)\xrightarrow{u_*}
 \operatorname{Hom}_Q(-,P_0)\longrightarrow F\longrightarrow 0,              \tag{3}
$$
where $P_i$ are finite sums of the $T_D$. To see this, take generators of each of the finitely many groups $F(T_D)$ and one summand $T_D$ in $P_0$ per generator. An arrow to that summand acts on its generator by $F$. These maps jointly surject by using identities. At every $T_D$ the kernel is a subgroup of a finite rank free abelian group, hence has finitely many generators. Take a summand in $P_1$ for each relation and use the corresponding map into $P_0$ to define $u$. This proves exactness.

Evaluation at $T_1$ gives a surjection $P_1\to P_0$, since $1\in\mathscr S$. Reduce the modules modulo $m$, writing $\overline P_i=P_i/mP_i$, and take
$$
 0\longrightarrow A\longrightarrow\overline P_1
 \xrightarrow{\bar u}\overline P_0\longrightarrow0.
$$
This $Q$-module defines a finite commutative étale group scheme by descent. The fixed submodules of a permutation module have a basis of orbit sums, which also works modulo $m$. Thus evaluation of (3) at $T_D$ and right exactness of reduction give
$$
 \operatorname{coker}\big((\overline P_1)^D\longrightarrow
                            (\overline P_0)^D\big)=F(T_D)/mF(T_D)=F(T_D).
$$
The connecting homomorphism embeds this cokernel in $H^1(D,A)$. All its classes vanish on the local subgroups because the cokernel there is zero.

Conversely, the locally trivial part of $H^1(D,\overline P_1)$ vanishes. Indeed the restriction of $\overline P_1$ is a sum of permutation modules $(\mathbb Z/m)[D/U]$. By Shapiro each cohomology component is a homomorphism $U\to\mathbb Z/m$. Its restriction to a cyclic subgroup of $U$ is detected by that subgroup's restriction of the original cocycle and the coordinate at $U$. All such cyclic restrictions vanish by (1), so every homomorphism is zero. Exactness now identifies the cokernel with the entire group in (1). All identifications commute with the arrows by naturality of the connecting map for $\operatorname{Hom}_Q(T_D,-)$ and its derived functor. This proves Theorem 2. $\square$

## 4. Realization and sharp degrees

### Choosing the extension

We use the cyclic construction in [Prescribed local-global fibres and exact persistence, Section 1](../AlternatingSignsAndPersistenceOfForms/persistence.md#1-a-bicyclic-extension) repeatedly. We include the details to specify precisely the arithmetic input. We use the standard Chebotarev theorem, the $S$-unit theorem and the existence and reciprocity theorems of global class field theory.

Enlarge the prescribed finite set $S$ to contain the infinite places and sufficiently many places so the ring of $S$-integers has trivial ideal class group, taking $S$ nonempty. We seek a cyclic degree $m$ extension split at $S$, ramified only at one new prime $v$ and totally ramified there. The prime can be required to split in any previous finite Galois extension. Write $m=m'p^a$ in characteristic $p>0$ with $p\nmid m'$, and take only $m'=m$ in characteristic zero. Choose $v$ by Chebotarev split also in the extension adjoining the $m'$-th roots of unity and $m'$-th roots of generators of the $S$-units, avoiding primes dividing $m'$. The residue units have a quotient $C_{m'}$ killing those generators.

For $a>0$ let the residue cardinality be $q$. In the principal units modulo $1+\mathfrak m_v^h$, the size of the image of $p^i$-th powering is $q^{\lfloor(h-1)/p^i\rfloor}$ by the equal-characteristic series expansion. Taking the base-$p$ logarithm of the ratio for $i=a-1,a$ counts cyclic factors of order at least $p^a$. This tends to infinity with $h$. Project to more copies of $C_{p^a}$ than there are generators. Elementary divisor reduction over $\mathbb Z/p^a$ gives a surjective linear functional killing all their principal-unit projections. Extend trivially on residue constants.

Together these local quotients give one cyclic quotient of order $m$ killing the $S$-units. Every idele class has a representative with unit components off $S$ by the class group condition. Evaluating the quotient at $v$ is well defined because two such representatives differ by an $S$-unit. This yields a continuous idele class character, trivial at $S$, surjective on units at $v$, and unramified at all other places. Continuity follows already on the open subgroup of ideles that are units off $S$, which maps onto the class group of ideles. Global class field theory gives the claimed cyclic extension.

Take $r$ extensions of degree $m$ and, for every $p^a\Vert m$, another $a+1$ extensions of degree $p$ by the same argument, adding previous ramified primes to $S$ and splitting the new prime completely in the earlier compositum. Each new field is disjoint from that compositum by total ramification at the new prime. At every ramified prime only one cyclic factor contributes, and elsewhere decomposition groups are cyclic by unramifiedness and splitting at infinity. This gives $L$ as required.

### The diagram on permutation modules

Use the first $r$ cyclic factors to define $K_i$ and let
$$
 H_I=\operatorname{Gal}(L/K_I)=V\times\prod_{j\notin I} C_m
$$
where the product runs over the first $r$ indices. Since $|V|=m\operatorname{rad}(m)$ and $\exp V=\operatorname{rad}(m)$, one has $m\mid |H_I|/\exp H_I$ for every $I$. Indeed on adjoining a cyclic factor of order $m$ the order grows by $m$ and the exponent grows by a divisor of $m$. The family $\mathscr S$ consists exactly of the cyclic subgroups. For $\mathscr H$ take these and the $H_I$.

For an arrow $a:T_D\to T_H$ write $\epsilon(a)$ for the sum of the coefficients of $a(D)$. Every column has the same sum, so this integer is additive and multiplicative under composition. Since $Q$ is abelian every $D$-orbit in $Q/H$ has length $[D:D\cap H]$, a divisor of $\epsilon(a)$. It follows that

* for $a:T_{H_J}\to T_{H_I}$ with $I\not\subseteq J$, the sum is divisible by $m$, since a full factor of $H_J$ is missing in $H_I$,
* for $a:T_{H_J}\to T_C$ with $C$ cyclic it is also divisible by $m$, since $|H_J\cap C|$ divides $\exp H_J$.

Set $F(T_{H_I})=B_I$ and set $F$ equal to zero on cyclic objects. On $a:T_{H_J}\to T_{H_I}$ with $I\subseteq J$ put $F(a)=\epsilon(a)f_{IJ}$. Put zero on all other arrows between the generating objects and extend by matrices to finite sums. This is a functor. A composable pair within the nesting order respects composition by the two multiplication laws. If the endpoints are selected and either step fails the order or the middle object is cyclic, the composite has column sum divisible by $m$. If an endpoint is cyclic the claim is immediate. Projection has column sum one. Theorem 2 now realizes the diagram.

By [Bragg, Theorem 1.2](https://arxiv.org/pdf/2304.02778#page=1) there is a smooth proper geometrically integral curve of arbitrarily large genus with automorphism group scheme $A$. Galois descent identifies its forms with $H^1$ of this group scheme, compatibly with extension and completion. Indeed choosing an isomorphism over a separable closure gives the descent cocycle, changing that isomorphism changes it by a coboundary, and descent of a projective curve is effective using its invariant pluricanonical embedding in genus at least two. Taking the locally trivial fibre proves the geometric assertion. This conclusion uses Bragg independently of the [hypersurface realization](../AlternatingSignsAndPersistenceOfForms/geometry.md). Subject to that additional realization the same diagrams hold on the Calabi–Yau hypersurfaces there.

### Sharpness

Take $B_I=C_m$ at every vertex and set every strict arrow to zero. Any realization by a commutative group scheme as in the theorem forces $m\mid[K_i:K]$ by corestricting the zero map out of the ground vertex. Hence the compositum has degree divisible by $m^r$ under joint linear disjointness. Let $T$ be the compositum and let $L'$ be any finite Galois extension of $K$ containing $T$ and splitting the coefficient group. Set $D=\operatorname{Gal}(L'/T)$. By (2), $m\mid |D|/\exp D$. For each prime $p$ dividing $m$, the order of $D$ is divisible by $p$, so its exponent is divisible by $p$ by Cauchy's theorem. Thus $m\operatorname{rad}(m)\mid |D|$. The total degree is divisible by $m^{r+1}\operatorname{rad}(m)$ as asserted. The elementary abelian primary factors in $V$ matter here. Replacing $V$ by $C_m^2$ also gives a construction but costs excess degree for nonsquarefree $m$. This finishes Theorem 1. $\square$

## 5. Exact counts and their input model

The finite reduction (1) distinguishes three questions. Their input sizes need to be specified separately.

**Finite fields.** For a finite étale group over a finite field let $A$ be the group of geometric points and $\sigma$ the Frobenius action. Continuous cocycles up to equivalence are the orbits on $A$ under $x\mapsto a^{-1}x\sigma(a)$. Indeed the value $x$ at Frobenius is unrestricted, since $(x,\sigma)$ has finite order in $A\rtimes\langle\sigma\rangle$. The number of isomorphism classes equals the number of ordinary conjugacy classes stable under $\sigma$. In the orbit-counting sum over $a$, a fixed point requires $x^{-1}ax=\sigma(a)$. Each stable conjugacy class of $a$ contributes $|A|$ before division by $|A|$, and every other class contributes zero. This is a deterministic polynomial-time count for an explicit group table and Frobenius permutation. For abelian $A$ the group of classes is $A/(\sigma-1)A$. This counts all torsors, with no global localization condition.

**Global fields with abelian coefficients.** Supply a table for $Q$, the subgroup $D$, the decomposition subgroups at ramified and infinite places, and the action on a finite abelian $A$ presented by cyclic factors in binary and matrices. Include all conjugates of the supplied subgroups and all cyclic subgroups, and intersect with $D$. This polynomial-size list suffices for (1), since the remaining decomposition groups are cyclic and all cyclic subgroups occur. The arithmetic data are assumed correct.

The invariant factors of (1), its cardinality and restriction maps between specified vertices can be found in deterministic polynomial time in this explicit input. Use one variable $z_g\in A$ for each $g\in D$ with equations $z_{gh}=z_g+g z_h$, and one $a_U\in A$ per listed intersection $U$ with $z_u=u a_U-a_U$ for $u\in U$. Project the solution group onto the $z$ coordinates and quotient by the subgroup of global coboundaries. This projection removes the multiplicity of local trivializations. Equivalently, for the integer homogeneous congruences use one slack variable per equation for its modulus, take an integer kernel basis, project its columns, then include the coordinate period lattices. Quotient the projected lattice by the lattice generated by the global coboundaries and those periods. Smith and Hermite normal forms with transformation matrices give the asserted data by [Kannan and Bachem](https://doi.org/10.1137/0208040). Restriction deletes coordinates before converting to the quotient bases.

**Global fields with general finite coefficients.** Supply a multiplication table also for $A$ and action permutations. Each cocycle is a tuple of $|D|$ elements satisfying $z_{gh}=z_g\,g(z_h)$. Test local triviality by trying every $a\in A$ on each listed subgroup. Require lexicographic minimality under the $|A|$ transformations $z_g\mapsto a^{-1}z_g\,g(a)$. With fixed encodings this counts each class once and gives a #P function. Requiring that a class be nontrivial or restricting it to specified classes at other vertices also works. A deterministic bound is $|A|^{\lceil\log_2|D|\rceil}$ times a polynomial in the input length, since a generating list of that length exists by successive doubling and values on generators determine a cocycle uniquely. Extend by a fixed word for each group element and check all relations via the table. The trivial group uses the empty list.

These bounds do not include finding a splitting field, the automorphism group or the decomposition data from a variety given by equations. They give no general bound of this kind for infinite automorphism groups, as in the quite different setting of [Ganz, *Infinitely many companions of a smooth projective sixfold*](https://hexagonmath.org/pdf/2612.01546v1). Counting classes is a function problem. Membership of a decision language in a restricted acceptance class requires a separate verifier argument. The realization theorem is existential and makes no polynomial bound on the size of the curve or the coefficient group in terms of the diagram. Historical priority has not been established.
