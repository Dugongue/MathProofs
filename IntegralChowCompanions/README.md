# Arbitrarily many local companions with isomorphic integral Chow motives

The [local companion theorem](../LocalCompanions/README.md) separates rational images while preserving all local isomorphism classes and rational Chow motives. We strengthen both the multiplicity and the coefficients. The integral argument uses a counterexample to the normalizer problem for integral group rings. A separate elementary construction works with one chosen prime inverted.

## 1. The result

Fix positive integers $m,n$. Assume the [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130) for the enumerable-image assertion. On one smooth rational cubic over $\mathbb Q$ there are $m$ families of marked linear spaces indexed by $d\in\mathbb Q^\times$. Write $X_{a,k,d}$ for the full scheme of extensions by $k$ dimensions of mark $a$ at $d$, for $1\le a\le m$ and $1\le k\le n$. There are morphisms
$$
 f_{a,k,d}: X_{a,k,d}\longrightarrow\mathbb P^1
$$
compatible on flags. They have the geometric, index and descent conclusions of the local companion theorem. In particular the total spaces are smooth projective geometrically integral with ample canonical bundle. For fixed $d$ we have the following comparisons.

* The $m$ diagrams are mutually isomorphic over every completion of $\mathbb Q$, with the target unchanged.
* At each level the $m$ total spaces have isomorphic **integral Chow motives** over $\mathbb Q$. The same holds for the $m$ smooth fibres over any common rational parameter. The correspondences are supported over equal values of the parameter. In particular the corresponding cohomological local factors agree.
* As $d$ varies through primes, the $m$ nested lists of rational images run through every possible choice of $m$ independently specified nested lists of $n$ computably enumerable subsets of $\mathbb P^1(\mathbb Q)$. Each choice occurs infinitely often.

There is also a version for rational sections as in [the local companion theorem, §6](../LocalCompanions/README.md), with the same integral comparisons for total spaces and smooth fibres. A separate consequence in §5 gives distinct finite rational point counts with no Diophantine-definition hypothesis.

The integral comparison is additive. We make no assertion of an isomorphism respecting the intersection product or preserving effective cycles.

## 2. A criterion using group rings

Let $H$ be the group of a finite Galois extension $K/\mathbb Q$ with cyclic decomposition groups at all places. Suppose there are embeddings $\rho_a:H\to G$ in a finite group, with pairwise nonconjugate images, and a subring $R\subseteq\mathbb Q$ such that for every pair $a,b$ there is a unit $u$ in $R[G]$ satisfying
$$
 u\rho_a(h)=\rho_b(h)u\quad(h\in H).
$$

First, the images of any one $h$ are conjugate in $G$. Indeed the two elements are similar in the complex group algebra, so traces in every irreducible representation agree. Characters separate conjugacy classes. The embeddings are consequently conjugate on each cyclic subgroup by choosing a generator.

Use the construction of [local companions, §§2–4](../LocalCompanions/README.md) with $m$ program lists instead of two. In detail, each index of the universal enumeration specifies an $m$-tuple of nested lists, and each has a distinct prime tag. At each level take the disjoint union of the tagged witness blocks multiplied by the constant sets $G/\rho_a(H)$. Twist by $\rho_b$ on the coset factors and independently by the common quadratic character of $\sqrt d$ on the tag variable. A rational coset on block $a$ exists exactly when $\rho_b(H)$ is contained in a conjugate of $\rho_a(H)$, hence exactly when $b=a$. The original fixed finite block for descent carries the trivial action. Conjugacy on local decomposition groups gives local isomorphisms of the diagrams.

The geometric construction works for this finite $G$ without a commutativity condition. The copies indexed by each coset set occupy separate coordinate blocks, with $G$ permuting them linearly. Orbit products of equations and of linear forms under $G$ times the sign group give invariant equations for the prescribed sets and basepoint-free invariant systems in a common multiple of the group order. The rank and interpolation arguments use only free variation of the values and derivatives in the auxiliary curve directions. Thus the same proof gives the smooth diagrams. The version for sections adds only a block with trivial action.

Here is the coordinate descent replacing the simultaneous eigenbasis of the earlier proof. For each $a$ first twist the ambient coordinate vector space by $\rho_a$ using ordinary Galois descent for vector spaces over $K$. The sign involution commutes with $G$, so it descends linearly, and its two eigenspaces have rational bases. The invariant matrix entries descend to polynomials over $\mathbb Q$ in these coordinates. Their sign invariance makes each monomial of even total degree in the negative coordinates. Replacing those coordinates by $\sqrt d$ times themselves therefore gives coefficients polynomial in $d$. This identifies the two successive twists with the twist by the joint homomorphism, including when the two splitting fields intersect. The same construction on $m$ disjoint external projective lines uses a common degree after homogenization and a common relative quadratic presentation as in the cited proof. The [simultaneous realization](../LinesAndFieldsOnCubics/Simultaneous.md) then gives one ambient cubic. All choices of coordinate bases are made before varying $d$.

## 3. Integral descent at the cycle level

Let $Y$ denote one of the smooth projective total spaces or a corresponding smooth fibre, after performing just the common sign twist over $\mathbb Q$. The action of $G$ remains defined over $\mathbb Q$. Over $K$ identify its forms $Y_a,Y_b$ with $Y$ as above. For $u=\sum_g c_g g$ put
$$
 Z_u=\sum_g c_g[\Gamma_g]
$$
on $(Y_a\times Y_b)_K$ using the graph of each automorphism of $Y_K$. This is an actual cycle with coefficients in $R$. Galois acts on the formal sum by $u\mapsto\rho_b(h)u\rho_a(h)^{-1}$. The intertwining identity makes the cycle invariant.

For a finite Galois extension in characteristic zero every invariant cycle descends uniquely as a cycle. Indeed each prime subvariety downstairs pulls back to the sum of the primes in a single orbit with multiplicity one by étaleness. Conversely each orbit arises by taking the reduced image of any member under the finite projection and then pulling it back. Thus pullback on cycle groups is injective and identifies the image with the invariant cycles. No division by $[K: \mathbb Q]$ is involved.

Apply the same construction to $u^{-1}$. The compositions of the two descended cycles can be calculated by proper intersection on the triple products followed by projection. Over $K$ each pair of graphs in the composition intersects transversely after pullback to the triple product. The conditions are $y=g(x)$ and $z=g'(y)$, yielding the graph of $g'g$ with multiplicity one upon projection. Properness of the intersections descends through the field extension. Their intersection cycles with multiplicities commute with this étale base change, as does proper pushforward. Equivalently one may use the local intersection multiplicity formula and flat extension of the local rings with separable residue extensions. Consequently the composition cycles over $K$ are literally the diagonal cycles by the group-ring identities. Injectivity on **cycles** proves the same downstairs. Passing to rational equivalence gives mutually inverse Chow correspondences with coefficients in $R$.

This proof bypasses the possible torsion kernel of pullback on Chow groups. Every graph used above respects the parameter map, giving the support assertion and the same construction on the smooth fibres.

## 4. Integral units from an outer automorphism

Use Hertweck's counterexample to the normalizer problem in [*A counterexample to the isomorphism problem for integral group rings*](https://annals.math.princeton.edu/articles/10997), Annals of Mathematics 154 (2001), 115–138. The input is a finite solvable group $H$ with an automorphism $\alpha$ which is not inner in $H$ but is induced by conjugation by a unit $w\in\mathbb Z[H]^\times$. Solvability also follows from the two-prime order of the example by Burnside's theorem.

By the locally cyclic form of Shafarevich's theorem, stated in [Kim and König, Theorem 5.1](https://arxiv.org/pdf/1911.08742#page=13), choose a Galois extension of $\mathbb Q$ with this group and all decomposition groups cyclic.

Take $G=H^{r+1}$ with $2^r\ge m$. For a binary string $\lambda$ of length $r$ put
$$
 \rho_\lambda(h)=(h,\alpha^{\lambda_1}(h),\ldots,\alpha^{\lambda_r}(h)).
$$
If two images were conjugate by $(g_0,\ldots,g_r)$, comparison in the first coordinate would force the reparametrization of $H$ to be conjugation by $g_0$. In any coordinate where the strings differ, this would express $\alpha$ or its inverse as a composition of inner automorphisms, a contradiction.

The ring isomorphism $\mathbb Z[G]\simeq\mathbb Z[H]^{\otimes(r+1)}$ gives the unit
$$
 1\otimes w^{\mu_1-\lambda_1}\otimes\cdots\otimes w^{\mu_r-\lambda_r}
$$
intertwining $\rho_\lambda$ with $\rho_\mu$. Use any $m$ strings and apply §§2–3 with $R=\mathbb Z$. This proves the stated result.

## 5. Distinct finite point counts

There is a simpler application of the same group action. Fix arbitrary nonnegative integers $c_a$ and take just one level. In place of the tagged blocks use $c_a$ copies of $G/\rho_a(H)$ at a single rational parameter for each $a$, with no sign action. Retain the disjoint finite block having local points and no rational point. These are projective input schemes directly, so this application needs no hypothesis on Diophantine definitions.

The rational points of the resulting total space for twist $a$ are confined to the distinguished slice as in the companion proof. There is exactly one kernel line when the one-column matrix is zero, since the matrix has one input coordinate. The exact number of rational points is therefore
$$
 c_a\,[N_G(\rho_a(H)): \rho_a(H)].
$$
Indeed the fixed cosets on each matching copy are precisely the normalizer cosets. For the graph embeddings of §4 the index is $|Z(H)|^r$, where $Z(H)$ denotes the centre. Given the first component $g_0$ of a normalizer element, its $i$-th component must be $\alpha^{\lambda_i}(g_0)$ times an arbitrary central element. The formula follows by dividing by $|H|$.

Thus one obtains arbitrarily large finite collections of pairwise nonisomorphic smooth projective geometrically integral varieties of ample canonical bundle, isomorphic at every completion and with isomorphic integral Chow motives, distinguished by their finite numbers of rational points. Taking one $c_a=0$ permits an empty rational locus despite the nonempty étale Brauer–Manin set. These varieties are actual extension schemes on one rational cubic.

## 6. Smaller groups after inverting a chosen prime

For comparison there is a direct group construction for $R=\mathbb Z[1/p]$ at any chosen prime $p$. It explains a limitation of using only $p$-groups for integral intertwiners.

Let $F=\mathbb F_{p^2}$, $H=(F,+)$ and $U$ the upper unitriangular group of degree three over $F$. Write its coordinates $(x,y,z)$ in positions $(1,2),(2,3),(1,3)$. Its centre $Z$ is the $z$ coordinate. In $G=U^r$ consider the maps
$$
 a\longmapsto \big((a,0,\lambda_i a^p)\big)_{i=1}^r,\qquad
 \lambda\in\mathbb F_p^r .
$$
Take $r\ge1$ with $p^r\ge m$. The maps are embeddings. Conjugation preserves the first coordinates and can change $z$ on this subgroup only by adding $ba$ for a constant $b\in F$. Frobenius is not multiplication by a scalar on $F$. Thus distinct strings give nonconjugate images.

For a subgroup $D$ of $Z$ of order $p$ write $e_D$ for the group average, and write $e_Z$ for the full average. The central idempotents
$$
 e_Z,\qquad e_D-e_Z\quad(|D|=p)
$$
are pairwise orthogonal and sum to one. Indeed distinct lines generate $Z$, so $e_D e_{D'}=e_Z$ for distinct lines. Every nonzero central element belongs to one line, giving the sum identity by counting coefficients.

In one factor choose $b_D\in F$ with $\lambda a^p-b_D a\in D$ for every $a\in F$. The map sending $b$ to the linear map $a\mapsto ba\bmod D$ is injective between two-dimensional $\mathbb F_p$-spaces and hence surjective. Pick $g_D=(0,-b_D,0)$, whose conjugation adds $b_Da$ to $z$ on $(a,0,z)$. Then
$$
 u_\lambda=e_Z+\sum_{|D|=p}(e_D-e_Z)g_D
$$
is a unit in $R[U]$, with inverse obtained by replacing the $g_D$ by their inverses. It intertwines $(a,0,0)$ with $(a,0,\lambda a^p)$ because multiplication by $e_D-e_Z$ ignores central translations in $D$, and $e_Z$ ignores them all. Taking tensor products and inverses gives the required pairwise units.

The locally cyclic extension here can also be obtained directly. Take a prime $l_1\equiv1\bmod p$ and a different prime $l_2$ splitting completely in
$$
 \mathbb Q(\zeta_p,\zeta_{l_1},\sqrt[p]{l_1})
$$
by Chebotarev. The degree-$p$ subfields of the two prime-conductor cyclotomic fields are linearly disjoint by ramification. Each ramified prime splits in the opposite subfield, since $l_2\equiv1\bmod l_1$ and $l_1$ is a $p$-th power modulo $l_2$. Their compositum has group $H$ with cyclic decomposition groups everywhere.

Finally, for any two embeddings of a finite $p$-group with nonconjugate images, the transport action
$$
 h\cdot g=\rho_b(h)g\rho_a(h)^{-1}
$$
has no fixed element. Its orbits all have size divisible by $p$. Any integral intertwiner has coefficients constant on the orbits, hence augmentation divisible by $p$. A unit must have augmentation $1$ or $-1$. Even an invariant formal integral sum of action graphs of this kind cannot induce an isomorphism on degree-zero cohomology of a geometrically connected variety, since it acts by the augmentation. This is an obstruction to this particular integral construction. It does not exclude other integral correspondences for those same varieties.
