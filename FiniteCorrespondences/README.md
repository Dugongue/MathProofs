# Integral transfers on all finite étale covers and point counts over bounded extensions

The [integral Chow companions](../IntegralChowCompanions/README.md) admit a stronger comparison before passage to rational equivalence. We use it on all finite étale covers simultaneously. The point counts can be kept pairwise distinct over every number field of any prescribed bounded degree.

## 1. Statement

Fix integers $m,b\ge1$ and any nonnegative integers $c_1,\ldots,c_m$. There are $m$ smooth projective geometrically integral varieties $X_a$ over $\mathbb Q$ of arbitrarily large dimension and ample canonical bundle, each a full scheme of one-dimensional enlargement of a marked linear space on the same smooth rational cubic. There is a common smooth projective geometrically integral variety $A$, a point $o\in A(\mathbb Q)$ and morphisms $\pi_a:X_a\to A$ with the following properties.

1. All the $X_a$ are isomorphic over $A$ at every completion of $\mathbb Q$. They have index one and nonempty étale Brauer–Manin sets.
2. Pullback along each $\pi_a$ is an equivalence from the category of finite étale covers of $A$ to that of $X_a$. For every finite étale map $T\to A$, the covers
$$
 X_{a,T}=X_a\times_A T
$$
   are isomorphic over $T$ at every completion. Over $\mathbb Q$ they are isomorphic by **integral finite correspondences**, naturally for maps of covers, and have isomorphic integral Chow motives. These comparisons hold simultaneously for the entire category. In this construction the geometric fundamental groups are infinite.
3. For each number field $E$ with $[E: \mathbb Q]\le b$ there is a positive integer $M_E$, independent of $a$ and $T$, such that
$$
 \#X_a(E)=c_a M_E,\qquad
 \#X_{a,T}(E)=c_a M_E\,\#T_o(E).
$$
   In particular taking distinct $c_a$ makes the varieties pairwise nonisomorphic and nonbirational over every such $E$. The same holds for the corresponding covers when $T$ is geometrically connected and $T_o$ has a rational point. The multipliers need not be one.

These assertions about finite counts need neither a Diophantine definition of the integers nor an arithmetic uniformity conjecture. The auxiliary variety and the marked spaces may depend on $b$. We prove the comparison of correspondences first. It applies also to the earlier families with independently prescribed enumerable images.

## 2. Integral finite correspondences

Let $G$ act on a smooth separated scheme $Y$ of finite type over $\mathbb Q$. Let $K/\mathbb Q$ be finite Galois with group $H$, and let $Y_a$ be the forms with descent actions $\rho_a(h)h$ for homomorphisms $\rho_a:H\to G$. Assume $G$ finite and
$$
 u\rho_a(h)=\rho_{a'}(h)u
 \quad(h\in H),\qquad u\in\mathbb Z[G]^\times .
$$
For a common additional commuting twist, take $Y$ to have undergone that twist already. Suppose also that $Y\to A$ is $G$-invariant, with trivial action on $A$, whenever a base is specified.

Recall the category of integral finite correspondences, as in Mazza, Voevodsky and Weibel, *Lecture Notes on Motivic Cohomology*, Lecture 1. A morphism is an integral linear combination of integral closed subvarieties of the product finite and surjective over a component of the source. Its coefficients may have either sign. Composition is by intersection and proper projection on the supports. The graph of an ordinary morphism gives such a correspondence.

Write $u=\sum_g n_g g$. Over $K$ use the graph cycle
$$
 Z_u=\sum_g n_g[\Gamma_g]
$$
on $Y_a\times Y_{a'}$ after the identifications with $Y$. The Galois action on the sum is left multiplication on the coefficients in the group ring by $\rho_{a'}(h)$ and right multiplication by $\rho_a(h)^{-1}$. Hence the cycle is invariant. As in [the integral descent argument, §3](../IntegralChowCompanions/README.md), its coefficients are constant on orbits of prime components. Each orbit descends as an integral cycle since the pullback of its reduced image is the orbit with multiplicities one. This uses étaleness of the field extension and proves injectivity on cycles.

In fact each descended prime support is finite over both sides. After extension its support is a finite union of graphs of isomorphisms between components. Such a union is quasi-finite over either side and proper over it, since it has a proper surjective cover by the disjoint union of the graphs, proper over the corresponding side. Equivalently, universal closedness follows by taking images from that disjoint union after every base change. Thus the projections are finite, and finiteness descends. The image of each descended prime in the source is a full component, as is checked after base change using the graph components and irreducibility downstairs. All supports are over equal values in $A$.

The inverse comes from $u^{-1}$. Indeed on a triple product over $K$ every pair of successive graphs intersects after pullback in the conditions $y=g(x)$ and $z=g'(y)$, with intersection multiplicity one by transversality. Projection gives the graph of the composite with multiplicity one. The intersection formula for finite correspondences commutes with this étale extension of the field, including the proper projection on supports. The products of the group-ring elements therefore give the diagonal cycles upstairs, hence downstairs by injectivity **on cycles**. This yields inverse morphisms already in the category of finite correspondences. It applies to nonproper smooth schemes too.

In particular the presheaves represented in that category are isomorphic by composition. For smooth projective schemes of the same pure dimension one also obtains the integral Chow motive isomorphisms by passing to rational equivalence. No preservation of the positive cone of cycles is asserted.

If $f:Y\to Y'$ is equivariant, then $f\circ g=g\circ f$ shows that the same unit gives a commuting square with the graphs of the twisted maps. This gives naturality for all such morphisms. If several forms are compared one may choose intertwiners $u_a$ from a fixed reference and use $u_{a'}u_a^{-1}$ for each pair, obtaining compatibility under composition. The augmentation of each reference unit can be arranged to be one by choosing its sign. Applying this argument with diagonal actions treats smooth powers and ordered configuration opens. It does not identify the diagonal-action correspondence on a power with the external power of the correspondence.

## 3. All finite étale covers

For the total spaces of [Integral Chow companions](../IntegralChowCompanions/README.md) the group acts trivially on the auxiliary factor $A$ of the incidence construction. The same is true for the sign action. The projections to $A$ induce isomorphisms on geometric fundamental groups by the Morse comparison of [Smooth extensions, §5](../SmoothExtensions/README.md), with the parameter line or product of lines included as in [Fixed plane images, §3](../FixedPlaneImages/README.md). This comparison is geometric and thus persists on every twist. The arithmetic fundamental group exact sequences have the same absolute Galois quotient and isomorphic kernels, giving isomorphisms of arithmetic fundamental groups with compatible geometric base points. The classification of finite étale covers gives the asserted equivalences. This holds also on each common smooth fibre over a rational value of the parameters.

For a finite étale cover $T\to A$, pull back the original $G$-scheme to $T$. Its twists are exactly the pullbacks of the twisted forms, since the descent action on the base factor is unchanged. Use the same unit in §2. Every morphism of covers induces an equivariant morphism before twisting, giving the claimed simultaneous natural comparisons. At any given completion, a conjugating element of $G$ for the restricted homomorphisms induces compatible ordinary isomorphisms over all the covers there. All these arguments remain valid after extension of the ground field.

For example in the product-of-curves construction one can take covers of unbounded degree with a rational point above the distinguished origin. For an elliptic factor use multiplication by any positive integer on that factor. More generally for a curve factor of positive genus with rational origin, pull multiplication on its Jacobian back along its Abel–Jacobi map using that origin. These are geometrically connected covers since the induced map on integral first homology is surjective, and the zero of the Jacobian lifts the origin. Pull back further along the projection from $A$. Thus the pointed-cover conclusion of §1 can apply in unbounded degree.

## 4. Repeating the group embeddings

Use the solvable group $H_0$, outer automorphism $\alpha$ and integral unit $w$ inducing $\alpha$ by conjugation from [Integral Chow companions, §4](../IntegralChowCompanions/README.md). Choose $r,u\ge1$ with $2^r\ge m$ and $2^u>b$. Put
$$
 G_0=H_0^{r+1},\qquad H=H_0^u,\qquad G=G_0^u .
$$
Choose distinct binary strings $\lambda(a)$ of length $r$ for $1\le a\le m$. Write
$$
 \delta_a(h)=(h,\alpha^{\lambda(a)_1}(h),\ldots,
                        \alpha^{\lambda(a)_r}(h)),\qquad
 \rho_a=\delta_a^{\times u}:H\longrightarrow G .
$$
The graph subgroups $\delta_a(H_0)$ are pairwise nonconjugate in $G_0$. Indeed comparison on the first coordinate forces the reparametrization of $H_0$ to be inner. A coordinate where the strings differ would then make $\alpha$ inner. The intertwining unit from $a$ to $a'$ is the $u$-fold tensor power of
$$
 1\otimes w^{\lambda(a')_1-\lambda(a)_1}\otimes\cdots
   \otimes w^{\lambda(a')_r-\lambda(a)_r}
$$
under the group-ring product identification. By the locally cyclic realization of solvable groups [Kim and König, Theorem 5.1](https://arxiv.org/pdf/1911.08742#page=13), fix $K/\mathbb Q$ with group $H$ and cyclic decomposition groups. The embeddings are conjugate on each cyclic group since the unit gives equality of characters on individual elements, and ordinary complex characters separate conjugacy classes.

Take a number field $E$ of degree at most $b$ inside a common algebraic closure, and let $H'$ be the image of its absolute Galois group in $H$. Then
$$
 [H:H']=[E\cap K: \mathbb Q]\le b .
$$
Write $J_j=\operatorname{pr}_j H'\le H_0$. At least one $J_j$ is $H_0$, since otherwise containment in $\prod_j J_j$ would give index at least $2^u$. Consequently the action of $\rho_{a'}(H')$ on $G/\rho_a(H)$ can have a fixed coset only if $a'=a$. Projecting the containment of subgroups for a fixed coset to the surjective coordinate forces conjugacy of the two full graph subgroups there.

In the matching case there is an exact formula. The coset set is the product of $u$ copies of $G_0/\delta_a(H_0)$. A tuple is fixed precisely when each coordinate is fixed by $\delta_a(J_j)$, even if $H'$ is not a product. Normalize a representative in the $j$-th copy by right multiplication by a unique graph element so its first component is one. Then $\delta_a(h)$ acts on each remaining coordinate $i$ by conjugation by $\alpha^{\lambda(a)_i}(h)$. The cardinality of the fixed set is therefore
$$
 M_E=\prod_{j=1}^u |C_{H_0}(J_j)|^r .
$$
This is positive and independent of $a$. The formula is invariant under the conjugacy ambiguity in the choice of an embedding of $E$.

## 5. Realizing the counts with one cubic

We give the one-column construction directly, with no internal parameter line required. Take the finite $G$-set
$$
 T_*=\coprod_{a=1}^m\coprod_{j=1}^{c_a}G/\rho_a(H)
$$
as a constant scheme. Add a disjoint finite scheme $Z$ with trivial action, using [Towers, §2](../LinesAndFieldsOnCubics/Towers.md) with two primes larger than $b$. It has local points everywhere, zero-cycles of coprime degrees and no point over any field of degree at most $b$. Embed $T_*$ by coordinate points and $Z$ in a separate fixed block of $\mathbb P^N$, taking $G$ to permute the first coordinates.

Use the product of high-gonality curves $A$ of [Smooth extensions, §2](../SmoothExtensions/README.md), with its distinguished rational point $o$ and finite reduced subscheme containing every point of degree at most $b$. Choose the number of factors after choosing the equations and the row count below. Let $G$ act trivially on $A$. At $o$ impose the finite union $T_*\sqcup Z$ as the geometric zero set of a column of invariant equations. Indeed take homogeneous equations in a common degree generating the ideal on charts and include their translates. At a point outside this union a rational linear combination is nonzero at its whole orbit by avoidance of finitely many proper linear conditions. Its product over $G$ gives an invariant form nonzero at that point. A basis of the span of such products cuts out precisely the required set. Only the set of field-valued points is used on this slice. On the remaining prescribed slices impose no common zero by a basis of invariant forms of the same degree. They generate everywhere since orbit products of linear forms avoiding a given orbit can be raised to the requisite power.

More explicitly take a large row count $s>N+1$, padding the column as needed, and use sections of $L\boxtimes\mathcal O(h)$ on $A\times\mathbb P^N$ with $h$ the common invariant degree and $L$ sufficiently ample. Require $\dim A-s>N+5$. Interpolation gives the indicated restrictions, using a trivialization of $L$ along the finite set in $A$. Off these slices arbitrary evaluations are available by multiplying sections vanishing on the finite set by invariant forms. Generic smoothness applies to the incidence of zeros since the universal zero locus there is an affine bundle over the ambient open. Above $o$ derivatives in the $\dim A$ directions are free by first-jet interpolation with the same invariant forms. Rank loss costs $\dim A-s+1>N$ conditions, excluding it everywhere for a general choice. Thus a rational invariant choice gives a smooth complete intersection $Y$ of dimension $\dim A+N-s$, with ample canonical bundle by adjunction. Lefschetz gives geometric connectedness and the fundamental group comparison with $A$. The geometric group is infinite since the curve factors have genus greater than one.

Twist by each $\rho_a$. The ambient projective coordinates descend from an honest linear representation by Galois descent of vector spaces, so each ambient product remains split. This gives the $X_a$. Their other prescribed slices still have no geometric points. Over every $E$ under consideration the projection to $A$ must therefore equal $o$. The fixed block $Z$ contributes nothing over $E$, and §4 gives exactly $c_aM_E$ points, all on the single slice. The formula for every $X_{a,T}$ follows by taking the product with $T_o(E)$ on points. The fixed block does give the index and descent assertions as in [Smooth extensions, §5](../SmoothExtensions/README.md), since its local points project to $o$ and the Brauer comparison holds also over finite étale pullbacks on $A$. Twisting does not change this comparison, by the split ambient presentation.

Use the disjoint union of $m$ rational points as external parameter scheme, with the $X_a$ as fibres of a single projective morphism. [Simultaneous realization](../LinesAndFieldsOnCubics/Simultaneous.md) makes each fibre the full one-step extension scheme of its marked space on one smooth rational cubic. The comparison of §3 applies to the $X_a$ by their fundamental group calculation and the common equivariant construction.

Finally a birational map between smooth projective varieties with ample canonical bundle gives an isomorphism, by birational invariance of the pluricanonical ring and reconstruction by its projective spectrum. The same applies to geometrically connected finite étale covers, since the canonical bundle pulls back. Distinct finite counts thus give all the asserted nonbirationality conclusions. This comparison of covers uses the same $T$ on both sides. Arbitrary unrelated covers need not have the same factor $\#T_o(E)$.

## 6. Other choices of fundamental group

For a fixed finite list of number fields we can instead choose the auxiliary variety in [Perfect extensions](../PerfectExtensions/README.md) using their compositum. It has only finitely many accessible points for this list. Enlarge the primes for $Z$ and take $2^u$ larger than all the degrees as above. The proof uses the same interpolation and gives the same count formulas for that list. The geometric fundamental groups then have trivial abelianization and no connected cover of any degree from two up to a prescribed cutoff, while remaining infinite. This variant does not claim the counts for all number fields of a bounded degree at once.

Alternatively under the explicit uniform point bound of [Simply connected extensions](../SimplyConnectedExtensions/README.md) the auxiliary variety there supplies the full bounded-degree count result with simply connected geometric fibres. In this case all arithmetic finite étale covers come from the ground field. The comparison of §2 still applies without change. These are alternatives to the infinite geometric groups of §1.
