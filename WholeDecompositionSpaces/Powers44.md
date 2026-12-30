# Whole-space universality for shortest Waring decompositions

Let $k$ be a field of characteristic zero. Weighted summands are nonzero points on the affine Veronese cone, with no choice of a root for the weight. We impose the sum equations scheme-theoretically and forget the order of the summands.

**Theorem.** For **every** geometrically nonempty affine scheme $X$ of finite type over $k$ and **each** fixed $d\ge3$, there is a concise absolutely irreducible degree-$d$ form $F$ over $k$ such that

* its geometric Waring and ordinary polarization ranks are equal, say $N$,
* its **entire unordered length-$N$ Waring scheme** is isomorphic over $k$ to $X\times R_0$ for a smooth geometrically integral rational variety $R_0$ with a $k$-point,
* over every extension $K/k$, attainment of rank $N$ for ordinary tensors, for split weighted Waring lists, and existence of a $K$-point of the unordered scheme are all equivalent to $X(K)\ne\varnothing$.

In particular all components and all local singularities up to smooth factors are controlled at once, including nilpotents. The weighted scheme is also the incidence locus of unordered reduced independent supports, with weights recovered by linear algebra.

**Projective consequence.** Every geometrically integral variety is stably birational over $k$ to a **geometrically integral variety of sums of powers** in each degree $d\ge3$. Here the variety of sums of powers is the reduced Hilbert-scheme closure of the locus of reduced shortest supports, as in the discussion of [Ranestad and Schreyer](https://arxiv.org/abs/math/9801110). Use any nonempty affine open of the given variety. On the independent distinct locus a nonzero minor recovers the coefficients regularly after ordering, and hence by descent. The condition of lying in the span is closed there, and no coefficient can vanish by minimality. This proves the consequence by taking the closure. There is no assertion about additional components of a scheme of all apolar subschemes.

For broader context on rationality and rational connectedness of varieties of sums of powers see [Massarenti and Mella](https://arxiv.org/abs/1010.1707). The advance over [component universality](../ComponentsAndArithmetic/Geometry43.md) is control of the full scheme of shortest lists. We modify [the symmetric rank transfer](../CurveTestsAndOptimalLists/Transfer40.md) in two ways. We make the auxiliary power basis rigid, and then show that no minimum Waring decomposition mixes the auxiliary summands with the terms encoding the input.

## 1. A sparse space with a unique power basis

Put $e=d-1$. Fix nonzero vector spaces $V_1,\ldots,V_d$ and write
$$
         V'= \bigoplus_i V_i,\qquad V=V'\oplus U .
$$
The dimension $n$ of $U$ will be chosen sufficiently large. Call a monomial's support the set of **numbered** blocks it uses, ignoring $U$. Use ordinary monomial coordinates in each symmetric power. Let $J\subseteq\operatorname{Sym}^d V$ be spanned by monomials missing at least one numbered block.

**Lemma.** There are vectors $l_i$ in $V$, $1\le i\le s$, each supported on at most $d-2$ numbered blocks, for which $W=\langle l_i^e\rangle$ has the following properties.

1. The powers are independent and $V W=J$ under polynomial multiplication.
2. The scheme $\{[l]\in\mathbb P V:l^e\in W\}$ consists of precisely the $s$ reduced points $[l_i]$.
3. Any nonzero element of $W$ with first flattening of rank at most two is a combination of at most two of the chosen powers.

**Construction.** Let $W_+$ be the span of degree-$e$ monomials whose support has size between one and $d-2$, of dimension $m=O(n^{e-1})$ with all numbered spaces fixed. Powers from vectors with support of size at most $d-2$ project onto a spanning set of this space by polarization in each allowed subspace. Select $m$ with projections forming a basis. Retain their numbered parts and allow the $U$ parts to vary generally. The basis condition persists on a nonempty open.

Choose $n$ a large multiple of $e$ and put $D=\dim\operatorname{Sym}^e U$. Add $D-(n/e)^e$ pure-$U$ powers whose products with $U$ span $\operatorname{Sym}^{e+1}U$. To see existence, split $U$ temporarily into $e$ equal blocks. Degree-$e$ monomials missing a block have precisely this dimension and admit a basis of powers by polarization. Every degree-$(e+1)$ monomial can lose a factor to become one missing a block, by removing a singleton block if necessary. This spanning property too holds for general choices.

Thus $s=m+D-(n/e)^e$ and $D-s$ grows faster than $n$. The $s$ projections of our vectors to $U$ may be simultaneously general, since the constraints so far are nonempty open conditions on the same affine space. The products of the combined powers with $V$ span $J$. Indeed pure-$U$ monomials are covered. For a monomial of degree $d$ with $1$ to $d-1$ numbered blocks remove a factor leaving a monomial of $W_+$. When all $d-1$ are used choose a singleton, and when only one numbered variable occurs with exponent one and no others are present choose a factor from $U$. Lifting by the first $m$ powers leaves only a correction in $\operatorname{Sym}^e U$ times the removed factor. If this factor is numbered, remove a $U$ factor from each correction monomial and repeat, now leaving a pure-$U$ correction. The reverse inclusion follows from support.

**General powers in $U$.** For $n$ large the $s$ general powers $p_i^e$ in $U$ are independent. Their span meets the affine tangent space $p_i^{e-1}U$ only in the line of $p_i^e$ for every $i$. Indeed the other general powers are independent modulo this tangent space since all powers span and $D-n\ge s-1$.

No combination with at least three nonzero coefficients has first flattening of rank at most two. Otherwise, fixing a support of size $t\ge3$ on which this happens generically, write
$$
                 \sum_{i=1}^t c_i p_i^e=\sum_{j=0}^e b_j v^j w^{e-j},
                           \qquad c_i\ne0.
$$
Indeed symmetry forces the tensor into the symmetric power of the image of that flattening, by putting the image in every slot. The equation defines an incidence variety with a component dominating the $t$ free vectors. In characteristic zero the differential of this projection on the reduced component is surjective at a general smooth point. Differentiate modulo the span of the $t$ powers. Thus the image of $\sum_{i=1}^t p_i^{e-1}U$ in the quotient has dimension at most $2n+e+1$, by the number of parameters on the right.

Already the first three tangent spaces have sum of dimension at least $3n-3$, by using the three independent vectors as coordinate vectors and counting monomials. The remaining $t-3$ general powers are independent modulo that sum since $D-3n\ge s$. Thus the image has dimension at least $3n-6$, a contradiction for large $n$. There are only finitely many supports, so this excludes all of them on a nonempty open. All open choices can be made over $k$ by infinitude.

Apply these facts to the $U$ projections $p_i$ of the $l_i$. Projection is injective on $W$ and cannot raise flattening rank. This proves property 3. A combination of exactly two powers of independent vectors has flattening rank two, so the power points are exactly the indicated points. At each of them a tangent vector $l_i^{e-1}v$ in $W$ projects to a multiple of $p_i^e$, whence by injectivity it is a multiple of $l_i^e$. This kills the projective tangent space and proves property 2.

## 2. The form and the lower bound

Take the tensor $T\in A\otimes B\otimes C$ and rank $r$ of [the matrix construction](Matrix44.md). Use $V_1=A,V_2=B,V_3=C$ and $d-3$ one-dimensional numbered blocks with fixed generators. Extend $T$ by their product. Its rank and shortest lists are unchanged under the canonical identifications. For the ordinary and polynomial versions use the same letter $T$, interpreting products across the disjoint blocks in the polynomial. Apply §1. Let $Z=W^*$ have basis $y_i$ dual to the powers. In $\operatorname{Sym}^d(V\oplus Z)$ take
$$
                  F=d!\,T+d\sum_i y_i l_i^e,\qquad N=ds+r .
$$
Thus the polarization has $T$ on every transversal of the numbered blocks and the identity $C_W\in Z\otimes W$ on the one-$Z$ part at each slot. The $l_i$ span $V$: otherwise all products in $VW$ vanish in the symmetric algebra of the nonzero quotient by their span, whereas $J$ contains the $d$th powers of every coordinate. Consequently the form is concise by comparing the terms with and without $Z$ in any null directional derivative. The coefficients of its linear $Z$ part have no common factor since there are independent powers, so the form is absolutely irreducible.

In an ordinary list eliminate $s$ pivots in each slot in turn, choosing the corresponding $Z$ parts to be a basis. Map that slot to $V$ by the identity on $V$ and the correction on $Z$ killing these factors. The other $Z$ slices stay unchanged since the tensor contains no part with two $Z$ slots. At the end the pure-$V$ tensor differs from the polarization of $d!\,T$ by insertions of vectors into $W$, which vanish on every transversal of the $d$ numbered blocks. Thus at least $r$ terms remain, and the field lower bound is $N$.

Conversely lift a shortest list of $T$ to $r$ weighted powers in $V$ by adding the factors of each product and taking the $d$th power. The difference on $V$ belongs to $J$. As $J=VW$, it can be absorbed into the coefficients $y_i$ by a shear adding vectors of $V$ to them. Each remaining term $d(y_i+v_i)l_i^e$ is a sum of $d$ weighted powers by the centered interpolation formula in [the minimum-list theorem, §3](../ShortestListsAndSmoothPoints/Frames42.md). This proves geometric attainment and also the claimed rank equivalences for split lists over fields.

## 3. No mixing at the minimum

Consider any weighted Waring list of length $N$. Work first over a geometric field. In fact the argument separating the summands works even for ordinary lists. Choose disjoint sets of pivots as above. Instead of dropping the $Z$ parts, make the same corrections by invertible shears in the separate slots. Thus each pivot term has a pure $Z$ factor in its own slot. Write $v_{tq}$ for the new $V$ part of a factor of term $t$ in slot $q$. Call the $r$ remaining terms residual. For them the products on every transversal give a minimum decomposition of $T$, so each $v_{tq}$ has nonzero projection to **every** numbered block.

Fix slot $p$ and a pivot there. Reading the one-$Z$ part against the dual of that pivot's $Z$ vector in the pivot basis gives
$$
        0\ne Q=\bigotimes_{q\ne p} v_{*q}
                   +\sum_{t\ \mathrm{residual}} c_t
                                  \bigotimes_{q\ne p}v_{tq}
                \quad\in W .                                      \tag{1}
$$
Here $*$ denotes the pivot and the $c_t$ read the same coordinate of the residual $Z$ parts. Other pivot groups do not enter since they are pure $Z$ in another slot. All scalar weights are absorbed in factors.

Read (1) on $d-1$ different numbered blocks, omitting $A$. The left side vanishes by support. The residual products here are independent since they are the complementary products of a shortest tensor decomposition. Indeed a linear dependence would permit deletion of one term by modifying factors in the omitted slot. By the rigidity property of the matrix construction, a nonzero pure product in their span is a multiple of one of them. The extra one-dimensional blocks have no effect. Thus at most one coefficient $c_t$ is nonzero.

Suppose this coefficient is nonzero. Read (1) on **each** injection of the remaining slots into the numbered blocks. Every pivot factor then projects in each numbered block to a nonzero multiple of the corresponding residual projection. For fixed slot $q$ the multiplier is independent of the block: hold the other $d-2$ choices fixed avoiding the two blocks to be compared. The product of multipliers is always $-c_t$. Hence $Q$ projects to zero on $(V')^{\otimes e}$, even on repeated blocks.

But $Q$ has flattening rank at most two, hence is a combination of at most two of the chosen powers by §1. Since its projection to $(V')^{\otimes e}$ vanishes, their numbered parts are zero or proportional when the coefficients are nonzero. Thus the image of each one-slot flattening of $Q$ is supported on at most $d-2$ numbered blocks. This contradicts (1). Indeed if the two complementary products are independent in some flattening, its image contains the full-support residual factor. Otherwise the complementary products are proportional for every slot, so the two products themselves are proportional since $e\ge2$. Their nonzero sum again has full-support factors. This proves $c_t=0$ for all $t$.

**Infinitesimal separation.** Work now in the local ring at the list, using the same pivot minors. For (1) let $I$ be the ideal generated by its $c_t$, contained in the maximal ideal. Modulo $I$, the pivot product is a unimodular symmetric pure tensor in $W$ because $Q$ belongs to a basis of $W$. The factors are proportional by contraction after normalization. By the reduced finite power scheme in §1 their common direction is one fixed $l_i$ over the whole local quotient.

Choose $d-1$ distinct numbered blocks including two absent from $l_i$. The pivot product there lies in $I^2$. The residual products there are independent modulo the maximal ideal, by the complementary-product argument for the remaining numbered block. A unit minor now gives $I\subseteq I^2$, so $I=0$ by Nakayama. Repeating for all pivot coordinates in all slots shows that the residual terms have zero $Z$ parts scheme-theoretically. These projections were unchanged by the shears.

For a Waring list, therefore, precisely $r$ summands are pure-$V$ powers, and the other $ds$ have nonzero $Z$ projection. The distinction is locally constant in the ordered scheme by the pivot opens just used and is intrinsic after forgetting order.

## 4. Recovering the auxiliary summands

The residual powers have the required transversal $T$. For their sum $G$, the difference $d!\,T-G$ belongs to $J$ over the whole list scheme, since the transversal condition is linear in the sum. Fix a linear right inverse of
$$
        (v_i)_i\longmapsto d\sum_i v_i l_i^e
$$
onto $J$. Thus subtracting the residual powers from $F$ leaves a specified shear of the tensor $d\sum_i y_i l_i^e$. The shear and its inverse are regular in the residual list, invariant under its reordering.

It follows that the unordered list scheme splits as the product of the unordered residual lifts of shortest $T$ lists and the unordered length-$ds$ Waring scheme of $d\sum_i y_i l_i^e$. Indeed the extraction works locally on ordered charts by §3, and is invariant on forgetting order. Conversely take the union after restoring the shear. The auxiliary lists always have nonvanishing $Z$ projections by the minimum-list theorem. All summands are distinct geometrically by minimality. The constructions are inverse over rings on the ordered covers and therefore descend through the finite étale ordering maps.

The auxiliary factor is smooth, geometrically integral and rational. Indeed the only power frame up to ordering is the set of the $l_i$, reduced by §1. Label its directions once and for all. By [the full-support charts](../ShortestListsAndSmoothPoints/Frames42.md) and [the unordered frame description](../ComponentsAndArithmetic/Geometry43.md), there is a free parameter in the fixed linear kernel of symmetric shears and for each $i$ an unordered configuration of $d$ distinct centered scalars. These are global coordinates here: the $Z$ direction identifies the group, normalization to $y_i$ makes its mean $V$ part the shear at $y_i$, and the differences from the mean are multiples of $l_i$. The configurations are exactly monic separable degree-$d$ polynomials with zero coefficient of degree $d-1$. All these factors have rational points.

## 5. The residual factor

Projecting a residual summand $c w^d$ to one transversal gives $c w_1\otimes\cdots\otimes w_d$, where $w_j$ is its projection to $V_j$. By §3 and the fixed sum these give a shortest list of $T$. Conversely the only constraint on the lifts of such a list is this transversal equality term by term, because the remaining difference is absorbed in §4.

Recall the notation of [the matrix construction, §§2–3](Matrix44.md). Its $s$ missing entries will be counted here by $s_0$ to distinguish them from the auxiliary power basis. The $s_0$ intrinsically labeled terms have first factors $f_l-z_l f_0$ and fixed matrix products $U_l V_l^t$. The other $R$ terms have first factor $f_0$ and their matrix products form a shortest decomposition of $N(z)$. Normalize the $A$ part of $w$ to exactly this specified first factor in either case. These normalizations are regular since the corresponding coordinate is one.

For each labeled term choose any nonzero multiple of $U_l$ and of $V_l$, any nonzero scalars in the last $d-3$ numbered blocks, and an arbitrary vector in $U$. The weight $c$ is then uniquely fixed. These are constant torus and affine factors.

Globally write $N(z)=H_z J_z^t$ by the fixed invertible minor, taking $H_z$ to be the selected columns and using the minor inverse to recover $J_z^t$. Both maps are split injections on $k^R$ after base change to $X$. For the other terms choose an ordered basis $b_1,\ldots,b_R$ of $k^R$ with dual basis $b_i^*$, using coordinate identification for the dual space. Their $B,C$ projections are exactly
$$
                    H_z b_i,\qquad \lambda_i J_z b_i^*
$$
for arbitrary units $\lambda_i$. In fact the chosen $B$ factors determine the $b_i$ uniquely, and multiplication by the inverse basis matrix fixes the remaining weighted factors. The additional numbered scalars and the $U$ vector are free as before and the weight is again determined. All inverses use split coordinates and units. Forgetting the order acts only by simultaneous permutation of the $R$ basis vectors and their decorations. The quotient is smooth and geometrically integral. It is open in a symmetric power of affine space since each decorated vector ranges in an open of affine space and the basis condition is open. Rationality follows by the same interpolation of coordinates as in the matrix construction. A rational basis with rational decorations supplies a rational point.

These parameters are independent of $X$. Thus even after passage to unordered summands the residual factor is $X$ times a smooth rational variety with a rational point. Combining with §4 proves the theorem.

## 6. Exact Galois actions and smooth projective models

Write $s_0,R$ as in §5 and $s=\dim W$. The Galois sets of summands of unordered geometric optima defined over $K$ are precisely the following.

* If $X(K)$ is empty there are none.
* Otherwise take $s_0$ fixed labels, one arbitrary Galois set of size $R$, and $s$ arbitrary Galois sets of size $d$, in disjoint union. Here finite actions are continuous.

Indeed the $s_0$ fixed labels are distinguished by the first-factor directions of their transversal projections. The other residual labels and the individual auxiliary groups have exactly the permutation freedoms in §§4–5. Conversely choose a point of $X(K)$. A size-$R$ Galois set can be realized by an unordered basis in $K^R$ after geometric extension: take a primitive element of its étale algebra and use the Vandermonde columns on its conjugate values. Take constant decorations. For each size-$d$ set use similarly the distinct values of a primitive element with their mean subtracted. Such elements exist because coincidences of geometric values exclude only finitely many proper linear subspaces after base change and $K$ is infinite. Take zero kernel parameter. These choices realize all the indicated actions. Compare [the earlier étale type theorem](../ComponentsAndArithmetic/Geometry43.md), where the auxiliary frames can themselves carry nontrivial Galois actions.

For a smooth projective geometrically integral variety $X_0$, use a nonempty affine open $X\subset X_0$. Then **every smooth projective model** of the resulting variety of sums of powers has points over exactly the same field extensions as $X_0$. Indeed the two are stably birational, so apply Lang–Nishimura in both directions after taking products with projective spaces. In particular their sets of finite splitting fields and their indices agree. This last assertion concerns smooth projective models. The original projective closure may have singular boundary points to which the argument does not apply.
