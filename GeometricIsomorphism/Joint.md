# A graph and a tensor on one six-manifold

The two inputs are independent. Let $G$ be any finite simple graph and $T$ an integral trilinear form on three ordered free modules of positive ranks. Set

$$
Z(G,T)=X_G\mathbin{\#} P_T,
$$

using dimension six in [the graph construction](Gluing.md) and the simply connected spin manifold of [the triple cup construction](Tensors.md). No decomposition is marked in the output.

**Theorem.** For any $r\ge0$ the following are equivalent, with $\mathbb T^r$ the $r$-torus.

1. $G\cong G'$ and $T\cong T'$ under independent unimodular mode maps.
2. $Z(G,T)$ and $Z(G',T')$ are orientation-preservingly diffeomorphic.
3. $Z(G,T)\times\mathbb T^r$ and $Z(G',T')\times\mathbb T^r$ are homotopy equivalent.
4. The unstabilized manifolds have isomorphic fundamental groups and isomorphic graded integral cohomology rings, even if the two isomorphisms are given independently.

Every homotopy equivalence in (3) yields witnesses for both inputs, and every pair of witnesses is realized by an orientation-preserving diffeomorphism times the identity. Even with unknown format, the tensor is determined by the homotopy type of **any connected finite cover** of $Z(G,T)$, without knowing its sheet number or the graph. With $G$ fixed, existence of homotopy equivalent connected finite covers of two outputs is equivalent to integral tensor isomorphism.

At fixed graph order all these unstabilized manifolds share the same sharp volume, mass and slice bounds under the comparison hypothesis of §4. The equivalences and finite-cover assertions are independent of that hypothesis.

## 1. Separating the two inputs

The group of $Z$ is the group of $X_G$ by van Kampen. By [Gluing, §3](Gluing.md) it determines $G$, and graph witnesses lift to oriented isometries on the first summands. The group has trivial center. Indeed any central element preserves the fixed vertex of each vertex group in the associated tree because that group fixes no other vertex. It therefore fixes the entire tree, and the stabilizers of two distinct edges at a vertex intersect trivially. There are such edges since the cyclic edge stabilizers have infinite index in their incident vertex groups.


We need also $\pi_2 X_G=0$. Each vertex piece has zero second homotopy group. A two-sphere there contracts in the original hyperbolic manifold, and the contracting three-ball can be perturbed relative to its boundary to miss the core circles by transversality. The complement retracts onto the tube complement. Each edge section $S^1\times S^4$ injects on fundamental groups. The universal cover therefore consists of copies of universal covers of pieces joined over the tree by cylinders with cross sections $\mathbb R\times S^4$. The lifted pieces have zero second homology by Hurewicz, and the cross sections have zero first homology. Mayer–Vietoris on finite subtrees and passage to the union give zero second homology upstairs. Another application of Hurewicz proves the claim.

Here is a general intrinsic recovery rule. Let $Y=B\mathbin{\#} P$ with $B$ a closed connected oriented six-manifold satisfying $\pi_2B=0$ and $P$ simply connected. Write $H=H^2(Y,\mathbb Z)/{\rm torsion}$ and $\mu$ for its triple cup form evaluated on the fundamental class. Define

$$
D=\{x\in H\mid \langle x,f_*[S^2]\rangle=0\ \text{for every }f:S^2\to Y\},
\qquad
D^\perp=\{x\in H\mid \mu(x,D,H)=0\}.
$$

In the connected sum splitting $D$ is precisely the free degree-two part of $B$. Indeed the pinch to $B$ kills every sphere class. Conversely every second homology class in $P$ is spherical by Hurewicz and can be represented off the deleted ball by general position and radial retraction. The integral pairing detects every nonzero free cohomology component there. The summands are orthogonal for $\mu$, so $D^\perp$ is the free degree-two part of $P$ plus the radical of the form on $D$. Consequently

$$
D^\perp/(D^\perp\cap D)\ \cong\ H^2(P,\mathbb Z)
$$

with the triple form induced by $\mu$. This quotient also maps isomorphically onto $H/D$. In particular the latter has a natural triple form by taking lifts in $D^\perp$. It is essential to choose these lifts when the form on $D$ is nonzero.


Apply this to $Y=Z(G,T)$. An unstabilized homotopy equivalence induces by pullback an isometry of the recovered forms up to the orientation sign. Project to tensor witnesses by [Tensors, §§1–2](Tensors.md), absorbing the sign in the first mode. Invert that witness for the covariant direction. Both the graph and tensor projections respect composition. Conversely take the isometry realizing a graph witness and the oriented diffeomorphism realizing the inverse tensor witness on cohomology by [Tensors, §4](Tensors.md). They can be adjusted by isotopy on oriented balls to give a connected sum diffeomorphism inducing the specified witnesses. This is a realization of individual witnesses.

For assertion (4), first use the group isomorphism to identify the two graph manifolds up to diffeomorphism. The ring isomorphism gives an isometry of triple forms up to sign, which can be absorbed by global negation. Apply the integral cancellation lemma of [Tensors, §4](Tensors.md) to the now common graph summand. This recovers integral tensor isomorphism without a compatibility assumption on the two isomorphisms.

## 2. Products with tori

Write $Y=Z(G,T)$, $Y'=Z(G',T')$. Given a homotopy equivalence $f:Y\times\mathbb T^r\to Y'\times\mathbb T^r$, form

$$
g=\operatorname{pr}_{Y'}\circ f\circ i_Y
$$

where $i_Y$ uses a point of the torus. On fundamental groups this is the induced isomorphism modulo the center, since the center on each side is precisely the torus subgroup. On all higher homotopy groups it is an isomorphism since tori are aspherical. Whitehead's theorem shows that $g$ is a homotopy equivalence. This proves (3) implies (1), and the converse via (2) follows by taking products. It also gives (4) from (3).

The resulting witness maps still compose even though the intermediate projections need not respect composition as maps of spaces. For the graph this follows from the central quotient. For the tensor, evaluation on spheres embeds $H/D$ in the dual of $\pi_2 Y$. Its induced pullbacks therefore compose, since on $\pi_2$ inclusion and projection are inverse. Basepoint changes have no effect on sphere evaluations of cohomology classes. The sign multiplier on the recovered form is determined by this pullback because the cubic polarization is nonzero and integral. Hence signs multiply as well.


## 3. Finite covers, even after torus products

A connected $d$-sheeted cover of $Y$ is a connected sum of a connected $d$-sheeted cover of $X_G$ with $d$ copies of $P_T$. Indeed the punctured simply connected summand lifts trivially and the punctured graph summand carries the whole fundamental group. The capped graph cover has zero second homotopy group. Thus the quotient in §1 on this cover gives exactly

$$
\underbrace{\mu_T\perp\cdots\perp\mu_T}_{d\ \mathrm{copies}}.
$$

**Even the number of copies is intrinsic without fixing the format.** Temporarily pass to the rationals. As in [Tensors, §1](Tensors.md), take the span $W$ of vectors whose contractions on the full space have rank at most two. It is the direct sum of the auxiliary spaces of the copies. Indeed individual auxiliary slots have rank at most two, and any nonzero mode component gives rank at least four already on the auxiliary spaces. On the quotient by $W$, measure each vector by the rank of its contraction restricted to $W\times W$. This is well defined since triple products in $W$ vanish. The rank is

$$
\sum_{j=1}^d\sum_{i\,:\,x_{ji}\ne0}2m_i,\qquad (m_1,m_2,m_3)=(2,3,4),
$$

where $x_{ji}$ is mode $i$ of copy $j$. Hence the nonzero vectors of rank four are precisely the union of the punctured first modes of the individual copies. The maximal subspaces whose nonzero vectors all have rank four are exactly those $d$ first modes, since adding vectors from different copies gives rank eight. Counting these subspaces recovers $d$.

Return to the integral forms. Equal orthogonal sums with the same number of copies give equal single forms up to isometry. Indeed the multiset of indecomposable nondegenerate summands and the radical rank in the cancellation proof of [Tensors, §4](Tensors.md) are multiplied by $d$. Here nondegenerate means zero radical, without any unimodularity assumption on a flattening. Global negation absorbs an orientation change. Now apply the cubic recovery theorem. This proves the finite-cover assertion.

In fact, if any two connected finite covers of $Y\times\mathbb T^r$ and $Y'\times\mathbb T^r$ are homotopy equivalent, the same tensor conclusion holds. Put $\Pi=\pi_1Y$, $\Pi'=\pi_1Y'$. Every finite-index subgroup of $\Pi$ is centerless by the tree argument of §1 using its finite-index intersections with vertex groups, which remain noncyclic. Likewise for $\Pi'$. Hence the center of a finite-index subgroup $L\le\Pi\times\mathbb Z^r$ is exactly its intersection with the torus subgroup, by projecting to $\Pi$.

Let the equivalence induce $L\cong L'$. Modulo centers it gives an isomorphism of their projections. Restrict this to the finite-index subgroup $A=\{\gamma:(\gamma,0)\in L\}$ and denote its image by $A'\le\Pi'$. The inclusion of the $A$-cover of $Y$ at a torus point lifts to the $L$-cover of the product. Compose with the equivalence and the covering projection followed by projection onto $Y'$. The result lifts to the $A'$-cover of $Y'$. This lifted map induces the isomorphism $A\cong A'$ and is an isomorphism on higher homotopy groups by the covering and product formulas. Whitehead's theorem reduces us to the preceding paragraph. There is no requirement that the given covers split as products.


## 4. Sharp constants on the covers

Assume [Stephen McCormick's smooth comparison theorem, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1) as stated in the preprint. Let $q=2|V(G)|+3$, and write $W_q=q\cdot q!\,V_6$ for the sum of the hyperbolic block volumes in [Gluing](Gluing.md). For **every** connected finite cover $\widehat Y$ of $Y$ of degree $d$, including $Y$ itself, the following conclusions hold.

* The Yamabe invariant is $-30(dW_q)^{1/3}$. The infimum of volumes with scalar curvature at least $-30$ is $dW_q$. Neither is attained.
* Remove finitely many open balls and points, at least one in total. With the hypotheses on convex reference boundaries, spherical ends, regularity, mean curvature and scalar curvature of [Volume mass, §§1 and 5](../ComparisonAndGluing/Mass.md), the exact total mass range is $(10dW_q,\infty)$. The independent prescribed angular data allowed there give the same range.
* On $\widehat Y\times S^1$, with scalar curvature at least $-30$, the infimum over metrics of the least integral cycle mass in the slice class is $dW_q$, unattained.

Indeed [Petean's theorem](https://arxiv.org/abs/math/9808062) gives nonnegative Yamabe invariant for $P_T$. Connected sum subadditivity of the normalized volume cost, as in [Wedges, §4](../ComparisonAndGluing/Wedges.md), therefore bounds the cost of $Y$ above by $W_q$. Lifting metrics gives the upper bound $dW_q$ for the cover. Compose the covering map with the pinch to $X_G$ and the comparison map to the complete hyperbolic manifold of [Gluing, §4](Gluing.md). Each individual core period is multiplied by $d$, so the sum form of comass at most one gives exactly the reverse bound by that comparison argument. There are always at least two positive periods. Thus the same rigidity argument rules out equality, even for a degree-one map from another closed oriented source onto $\widehat Y$ composed with this comparison map.

The period realizes the whole normalized cost. Now apply [Volume mass, §§5, 7–8](../ComparisonAndGluing/Mass.md). Mass equality would require a sphere as the capped space, impossible by the fundamental group. Slice equality would give a fiber of degree one up to sign over $\widehat Y$ with volume $dW_q$ at the scalar bound by [Splitting, §1](../ComparisonAndGluing/Splitting.md). The preceding period argument rules this out. In hypersurface dimension six smooth minimizing support follows from ordinary codimension-one regularity.

Thus at fixed graph order and sheet number these sharp constants ignore both inputs, while the tensor can be recovered even after forgetting the covering map and passing to homotopy type.

