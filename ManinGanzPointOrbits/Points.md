# A universal orbit of individual points on a fixed projective variety

*Research draft for independent verification. This uses the group construction in [the ordinary isomorphism papers](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism) but bypasses the geometric Picard rank specialization in those papers.*

## 1. The point problem

**Proposed theorem.** There exist a fixed smooth projective geometrically integral variety $V/\mathbb Q$ and a closed embedding $p\colon\mathbb P^1\hookrightarrow V$ over $\mathbb Q$ with the following property. For rational parameters $s,t$, all four conditions below are equivalent over **every** characteristic-zero field $k$.

1. Some automorphism of $V_k$ takes $p(s)$ to $p(t)$.
2. The blowups of $V_k$ at the two individual points are isomorphic.
3. The complements of the two individual points in $V_k$ are isomorphic.
4. $t\in N(s)$ for the fixed matrix group $N$ of §4.

The relation on rational parameters is universal among computably enumerable equivalence relations under computable reduction. For $t=1$ the set of positive inputs is c.e.-complete under many-one reductions. Thus the target can be a single fixed rational point, a single fixed projective variety or a single fixed open variety, respectively. No marking is required in the two isomorphism problems.

The complex variety $V$ is simply connected and uniruled. The point blowups form a smooth projective family over the projective line. They are all birational and mutually diffeomorphic over the complex numbers.

For context, [Poonen's automorphism problem](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf) asks about taking a point into a subvariety. Here the target in the orbit test is itself a point. In the [previous construction, §3](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md), prescribing one coordinate still left a positive-dimensional center. We need simultaneous fixed points in **all** the unused coordinates. We obtain these from a third singularity of a triquadric. A projective bundle will control additional automorphisms that might arise at higher Picard rank.

## 2. Two prescribed conics and a common fixed point

We construct a K3 surface $S$ with disjoint marked smooth rational curves $C,D$ and three deck involutions. On each curve we may prescribe a triple of projective involutions over $\mathbb Q$ whose reflection normals in the three-dimensional conic model are independent. We also obtain a rational point $o$ off both curves fixed by all three involutions.

For the conic model use the determinant on trace-zero two-by-two matrices. Its projective zero locus is the projective line via the kernel of a nilpotent. Conjugation by a trace-zero invertible matrix induces on the conic the corresponding projective involution. In a diagonalizing basis this conjugation has a one-dimensional fixed space spanned by the matrix and acts by minus one on its orthogonal complement. It therefore gives projectively the reflection in that normal. For each triple choose its three normals as basis. This gives split nonsingular ternary forms $q_0,q_\infty$ with all pure-square coefficients nonzero. Rescaling each basis vector independently and multiplying the forms by scalars, arrange
$$
 q_0(1,1,1)=q_\infty(1,1,1)=1
$$
and make the three pure-square coefficients of $q_0$ pairwise distinct. These are nonempty open choices followed by normalization. The marked parametrizations change with the bases.

Separately homogenize to degree $(2,2,2)$ on $(\mathbb P^1)^3$ the equation
$$
 q_0(x,y,z)+R(x,y,z)+x^2y^2z^2 q_\infty(1/x,1/y,1/z)=0,
$$
where $R$ is a homogeneous cubic with individual exponents at most two. The all-zero and all-infinite vertices are ordinary double points. We impose a third singularity at $P=(1,1,1)$.

On the torus put $x=at,y=bt,z=t$ and divide by $t^2$. The equation becomes
$$
 F(a,b)+tR(a,b,1)+t^2G(a,b)=0,\quad
 F=q_0(a,b,1),\quad G=a^2b^2q_\infty(1/a,1/b,1).
$$
Both $F,G$ equal one at $(1,1)$. Prescribe the value and first derivatives of $R(a,b,1)$ there to be those of $-F-G$. This makes the equation and all three derivatives vanish at $P$. Those three conditions are independent by the monomials $ab,a^2b,ab^2$. The remaining four directions are
$$
 (x-y)^2z,\quad (y-z)^2x,\quad (z-x)^2y,\quad
 \Delta=(x-y)(y-z)(z-x).
$$
Indeed the first three have independent quadratic parts on the slice $t=1$, and the last has order three.

Write $u=a-1,v=b-1,w=t-1$. Completing the square gives quadratic part
$$
 (w+\ell(u,v))^2+H(u,v),
$$
with $\ell$ fixed and $H$ an arbitrary binary quadratic. Choose $H=\lambda(du+ev)^2$ with $\lambda de(d+e)\ne0$. The null direction of this rank-two ternary form has $u,v,u-v$ all nonzero on a nonzero representative. In particular the cubic initial form of $\Delta$ does not vanish on it. The three pure-square coefficients in the original translated coordinates are nonzero for general $\lambda$, as their slopes in $\lambda$ are $d^2,e^2,(d+e)^2$. A general coefficient of $\Delta$ makes the cubic term on the null direction nonzero.

This is an $A_2$ point. Directly, after blowing up the point the exceptional conic is a pair of distinct geometric lines. Away from their intersection the strict transform is smooth by the tangent cone. In the chart along the null direction the derivative in the exceptional parameter at their intersection is the nonzero cubic value just arranged. The lines meet transversely there, and the intersection $o$ is rational since it is the unique null direction. This works even when the lines are conjugate.

### Avoiding other singularities and whole fibres

We justify the generic choices, including at the boundary of the torus. The homogenization of $\Delta$ vanishes precisely on the three pairwise coincidence surfaces. Off their union, Bertini applied to the pencil varying its coefficient gives smoothness. On the full diagonal the affine equation is $s^2(1-s)^2=0$, with the third zero at infinity after homogenization.

On $x=y$ away from the full diagonal the remaining variation is by a scalar times $x(x-z)^2$ in affine coordinates. Homogeneously the section is the product of the two homogeneous coordinates of the repeated point and the square of the bracket with the third. It is nonzero unless the repeated point is zero or infinity. On those edges there is no point of the hypersurface off the diagonal, by the pure squares of $q_0,q_\infty$. The same description holds on the other two coincidence surfaces.

The three restriction scalars, measured from one fixed cubic satisfying the first-jet conditions, are translates of the evaluations of $H$ on $(1,1),(1,0),(0,1)$, in some order. This follows by restricting the three quadratic directions above, or by taking their second-order terms on the three lines in the slice $t=1$. Any two evaluations vary dominantly as a pair even on the rank-one cone, since evaluation of a linear form on two independent directions gives independent values and squaring is dominant. Bertini on each coincidence surface now gives a smooth restriction off the diagonal for general $H$, hence smoothness of the hypersurface there.

A whole fibre in the $x$ direction with $y=z$ would meet the diagonal at one of the three vertices, where the nonzero pure-square coefficient rules it out. For $y\ne z$ with either coordinate zero or infinity, set $x$ equal to that coordinate to reach an excluded edge. Otherwise evaluating at $x=y$ and $x=z$ determines two different restriction scalars uniquely as functions of $y,z$. The map from this two-dimensional parameter space to the pair of scalars has generically finite or empty fibres, according as it is dominant or not. Thus general $H$ leaves only finitely many candidate lines. The section $\Delta$ is nonzero at a general point of each such line, so a general last coefficient excludes them all. The same argument works in the other two directions.

All choices are simultaneous on nonempty opens in rational parameters, so rational choices exist. The projections forgetting one coordinate are finite of degree two. The hypersurface is integral, since it has only isolated singularities and is connected by the hypersurface sequence, hence normal and connected. Blowing up the three singular points resolves it crepantly by the multiplicity-two adjunction formula. The resolution is K3 by adjunction, the hypersurface sequence and rationality of the double points.

The quadratic root exchanges are regular on the normal double covers and lift to the resolution. Each fixes each singular point, since the three images under each projection are distinct and each singular fibre there has a double root. In local coordinates at either ordinary node the induced linear map changes one coordinate by the other root of the tangent quadratic and fixes the other two. This is exactly the reflection with normal that coordinate vector. The exceptional curves there therefore have the required actions. At $P$ each lift preserves the pair of lines and hence fixes $o$.

## 3. Exactly the needed subgroup in arbitrary Picard rank

Let $H_i$ be the pullbacks of the coordinate classes, $M=\sum\mathbb Z H_i$ and $H=\sum H_i$. **Among automorphisms preserving $C,D$ individually and $M_{\mathbb Q}$ setwise, the full group is generated by the three deck involutions.** This is the descent argument of [the lattice paper, §§3–4](RefPicard.md) with the following details for the extra singularity.

The Gram matrix has diagonal zero and off-diagonal two. Each $H_i$ has exactly two independent sections by normality, the hypersurface sequence and cohomology on the product of lines. The determinant is 16. An index greater than one in the saturation would yield a half sum of distinct generators in the lattice. Half sums of two or three have odd square. If $H_i=2A$, Riemann–Roch on the K3 gives two independent sections of $A$ since $A^2=0$ and $H\cdot A>0$ with $H$ nef. Their three quadratic products are independent, an impossibility. Hence $M$ is primitive.

A general coordinate section and its conjugate add to the pullback of a bidegree $(2,2)$ divisor on the projection base. They avoid all three singularities, since a section with general constant coordinate avoids them and the exchange fixes them. Thus the exchange in direction $i$ sends $H_i$ to $-H_i+2H_j+2H_k$ and fixes the other two. For the image $\sum x_iH_i$ of $H$, we have integral coefficients, $\sum x_i>0$ by big nef intersection, and $\sum_{i<j}x_ix_j=3$. Reflecting at a negative coefficient decreases the positive sum. At termination, up to permutation, the only possibilities are $(1,1,1)$ and $(0,1,3)$. The latter pairs to two with an element of $M$, whereas $H$ pairs only in multiples of four.

After these exchanges the automorphism fixes $H$. It permutes the $H_i$, since an integral isotropic vector in $M$ pairing to four with $H$ has coefficient sum and sum of squares both one. The complete pencils descend the automorphism to an ambient product symmetry. Fixing the two ordinary vertices separately and then the unique third singularity leaves only coordinate permutations. A permutation preserving $q_0$ up to scale must preserve its three distinct nonzero diagonal entries individually. Indeed the scalar would be rational of finite order, and minus one is impossible on an odd number of nonzero entries. The permutation is trivial, proving the assertion.

Each exchange negates a generating two-form, by the residue expression $dy\wedge dz/(\partial f/\partial x)$ for the equation $f=0$ and its cyclic variants. Hence the symplectic part consists exactly of even words. For any prescribed pair of projective matrices $A,B$ without common geometric fixed point, take the triple $R,AR,BR$ with $R=AB-BA$ for matrix lifts. These are independent invertible trace-zero matrices by [the matrix argument in Theorem 2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitSurfaces.md). The two products with the first involution give $A,B$. This works independently on the two conics, so the image of the even words is exactly the group generated by the two prescribed pairs of simultaneous actions. Every such word fixes $o$.

## 4. A line of points on an auxiliary variety

We specify the group input to isolate the dependence on earlier work. Use the finite system in [the main paper, §§2–5](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md) and [the group paper](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitGroups.md). A variable consists of two simultaneous actions as at the end of §3. Fixed graph constraints impose conjugacies between labels. Pin the first endpoint to the identity and omit the final variable edge. The possible output labels are exactly a normal subgroup $N$ of the free matrix group $F=\langle x,z\rangle$, with $x(t)=t/(1-2t)$ and $z(t)=t+4$. Equality in $F/N$ is universal for computably enumerable equivalence relations and its word problem is c.e.-complete. This is the group-theoretic input. No selection by Picard rank is used here.

Form
$$
 Z=T\times\prod_i S_i^3
$$
using §2 for each variable and the [quartic K3 of van Luijk, Theorem 1.6](https://pub.math.leidenuniv.nl/~luijkrmvan/ps/trivautoms.pdf#page=1) with trivial geometric automorphism group and dense rational points for $T$. Use the blowups in [the level construction, §2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md), obtaining $W$ with blowdown to $Z$. More explicitly, at separate rational levels of $T$ blow up each individual curve mark in its coordinate, each triple's small diagonal, the three point conditions $0,1,\infty$ for a pinned label and the specified graphs between first and second copies for the fixed edges. Unused coordinates are free. Over each small diagonal, also blow up the smooth quadric in the exceptional divisor given in normal coordinates by
$$
 \omega_i(v,w)=t_1^2+t_2^2,
$$
where $v,w$ are tangent differences on $S_i$, $\omega_i$ is a generating two-form, and $t_1,t_2$ are tangent coordinates on $T$ at that level.

Every automorphism of $W$ descends to a product automorphism of $Z$. Indeed the induced birational map permutes the lines of individual two-forms, characterized by vanishing exterior square. Their kernels force each projected map to depend on a single factor by characteristic zero. The inverse yields birational surface maps and minimality makes these isomorphisms. The factor $T$ is distinguished by its trivial automorphism group. The loci with positive-dimensional blowdown fibres recover the first centers separately at their levels. The individual marks exclude permutations, the diagonals identify the three actions, and the second centers recovered over the first blowups force preservation of $\omega_i$. The graphs and pins give exactly the required constraints. Conversely all matching actions lift by functoriality.

Let $G\subseteq\operatorname{Aut}(W)$ consist of the automorphisms preserving the coordinate span $M_{\mathbb Q}$ on every surface copy other than $T$. **We impose no claim that this is the entire group.** By §3 the image on the output curve is precisely $N$, and every permitted solution lifts over $\mathbb Q$.

At one unused rational level put a variable point $s$ on the output curve in the first copy of its surface. In every other coordinate of the product of triples, including both remaining copies of this surface, put the corresponding fixed point $o$ of §2. This gives a closed embedded line $p_0$ in $W$ because the level misses every modification. It is invariant under $G$, whose action on it is exactly $N$.

## 5. Making the span condition intrinsic

For each surface used in the triples let
$$
 D_S=M^\perp\cap\operatorname{NS}(S_{\overline{\mathbb Q}}).
$$
This lattice is negative definite by the Hodge index theorem since $M$ contains $H$ of positive square. Its integral isometry group is finite, by bounding the possible images of a basis. The deck involutions and Galois group preserve it. Take a finite set of nonzero classes spanning it, closed under both actions, for instance the orbits of a basis. Use the same set on repeated copies and pull the line bundle classes to $W$ via the product. These are actual geometric line bundle classes because the Picard variety of a K3 is trivial. Pullback is injective and independent across factors by restriction on the product and injectivity under smooth blowups.

Choose a finite Galois extension $K/\mathbb Q$ where representatives $L_\alpha$ for every class in this union are defined. With $h\colon W_K\to W$ put
$$
 E=\mathcal O_W\oplus\bigoplus_\alpha h_*L_\alpha,\qquad
 V=\mathbb P_W(E)
$$
in the convention of one-dimensional quotients. Over the algebraic closure every nonzero selected class occurs with multiplicity $[K : \mathbb Q]$ and the trivial line occurs once. Each rational deck solution lifts to $V$ carrying the section defined by the trivial quotient to itself. Indeed its pullback permutes the chosen classes, and geometrically isomorphic line bundles over $K$ are isomorphic over $K$ by base change for global sections of their quotient. Push those isomorphisms down and keep the trivial summand separate. Composing $p_0$ with this section gives the required $p$.

**Descent.** Write $\pi\colon V\to W$ and $d=\dim W$. The space of global $d$-forms on $V$ is one-dimensional, pulled back from $W$. This follows on trivializing opens since projective space has no global positive-degree differential forms, and on $W$ by birational invariance from $Z$, whose canonical bundle is trivial. At a general point the kernel of a generator is precisely the vertical tangent space. An automorphism therefore sends general fibres into fibres, by vanishing of the differential along the geometric generic fibre in characteristic zero. The resulting base map is regular everywhere by composing with local sections of $\pi$ and gluing by agreement on dense opens. The inverse descends as well.

If the descended automorphism is $g$, then $g^*E$ and $E$ agree up to a line bundle twist. Indeed the relative hyperplane bundle must go to one of fibre degree one, and the projective bundle formula for the Picard group followed by pushforward gives the assertion. Over an algebraic closure the multiset of line summands is intrinsic. Composing a splitting isomorphism with its inverse on one summand writes the identity as a sum of scalars. A nonzero term matches that line isomorphically to a summand on the other side. Cancel the matched pair by elementary block operations and continue.

Consequently $g^*$ preserves the rational span of **differences** of summand classes, independent of the twist. The zero summand class ensures this span equals the direct sum of the pulled-back $D_S\otimes\mathbb Q$. The product descent in §4 already distinguishes each individual copy. Intersecting with its Picard subspace recovers its own complement, and orthogonality on that K3 recovers $M_{\mathbb Q}$. This proves $g\in G$. All these arguments hold over algebraically closed extensions, since the geometric Picard groups of the K3 surfaces are discrete and unchanged by such extension.

Thus taking $p(s)$ to $p(t)$ forces $t\in N(s)$ just by projection. Conversely the rational lifts give every required comparison. This does not require arbitrary bundle automorphisms to preserve the chosen section.

## 6. Recovering the point from either unmarked variety

Suppose we have an isomorphism of the two blowups or of the two complements. It gives a birational self-map of $V$. By birational invariance of regular differential forms it preserves the line of $d$-forms of §5. Thus it induces a birational base map by the same generic kernel argument applied in both directions. In fact the base map is regular everywhere. Near any base point take a local section avoiding the single source point, pass through the given isomorphism and project to $W$ using the target blowdown if needed. Such sections exist since the fibres have positive dimension, and the local maps agree generically. The inverse works in the same way.

Away from the two base points consisting of the source projection and the inverse image of the target projection, we now have an isomorphism of projective bundles over this base automorphism. It extends uniquely across the omitted set. Trivialize the two bundles locally after identifying the bases. The isomorphism is a map to the affine algebraic group $\mathrm{PGL}_{\operatorname{rank} E}$. Regular functions extend across codimension at least two on the smooth base, so this map extends and the local extensions glue. We obtain an automorphism of $V$. For the complements it carries one omitted point to the other by equality on the given opens. For the blowups it commutes with both blowdowns by agreement on a dense open, so must match the unique points of positive-dimensional fibre. Conversely any automorphism matching the points induces both isomorphisms.

## 7. Complexity and topology

The stabilizer of $1$ in $F$ is trivial by [the projective line argument, §3](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md). Thus on inputs $s=u(1),t=v(1)$ with $u,v\in F$, the criterion is exactly $vu^{-1}\in N$. The c.e. upper bound on all rational parameters follows by enumerating $N$. All geometric positive cases on rational parameters already have rational witnesses. This establishes the stated field independence and complexity. The construction is existential for a fixed rational model. The reductions need only its finite defining data and the rational parametrization once fixed.

The projective bundle has positive-dimensional fibres since the exceptional conics give nonzero classes in the complement. It is uniruled, and simply connected over the complex numbers by the homotopy sequence, since $W$ is obtained from a product of K3 surfaces by smooth blowups in codimension at least two. Blowing up the graph of $p$ in the constant family gives a smooth projective family, so its complex fibres are mutually diffeomorphic by proper smooth local triviality. The Kodaira-dimension-zero assertion of the earlier positive-dimensional-center construction does not extend to this bundle.
