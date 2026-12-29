# From graph comparisons with given groups to tensors with only inner symmetries

Fix a prime $p$. We use ordinary three-tensor isomorphism over $\mathbb F_p$. Call the symmetries of a concise tensor **inner** if they belong to the product of the three subgroups fixing one mode pointwise. This is the terminology of [inner automorphisms of tensors](https://arxiv.org/abs/1812.00275). A tensor with only inner symmetries has a single comparison class on every positive pair, with a polynomial-time unique witness check by [canonical cosets for commuting unit groups](CommutingUnits.md).

We give a reduction from graph comparisons with given automorphism groups to comparisons of two such tensors. It applies in particular to **arbitrary elementary abelian automorphism groups of characteristic $p$**, with no bound on the number of generators, global base size or support size of the linear dependencies. It also applies to nonabelian groups. The point is a lifting result in which the only global information to be added to local comparisons is a single affine space over the prime field.

## Statement

Use the notation and tuple structure of [Lifting comparisons from tuple orbits](SubdirectLifting.md). The full group $H$ of a graph $X$ is given by generators. The graph may have named vertex colors and labels on ordered pairs. Its vertex orbits $\Omega_i$ have induced groups $G_i$ with bases of size at most a fixed $b\ge1$. Write $G_{ij}$ for the joint projection, and
$$
 D_{ij}=\{u\in G_i:(u,1)\in G_{ij}\},\qquad
 Q_{ij}=G_i/D_{ij}\simeq G_j/D_{ji}
$$
for $i\ne j$. The isomorphism of the quotients is induced by the joint projection.

**Theorem.** Assume for each $P=Q_{ij}$ that

1. the abelianization $P/P'$ has exponent dividing $p$,
2. for every normal subgroup $M$ of $P$ one has
$$
                 Z(P/M)\cap (P/M)'=1 .
$$

Then two graphs with their full groups supplied and these bounds admit a polynomial-time reduction to ordinary tensor isomorphism over $\mathbb F_p$. Each output has only inner symmetries. The construction of the output for each graph can be made separately. A comparison of the tensors determines a graph isomorphism in polynomial time. Moreover, the matching of the tuple-orbit nodes, when it exists, is unique.

The hypotheses on pairs are testable in polynomial time. The groups $G_i$ have order at most $n^b$ and the pair projections at most $n^{2b}$. The second condition says exactly that every $x\in P'$ is in the normal closure of $\{[x,y] : y\in P\}$. A failure yields a quotient exhibiting the forbidden element. Conversely a nontrivial central derived element in a quotient has a lift in $P'$ for which the test fails.

Elementary abelian $H$ qualifies because every abelian transitive permutation group is regular, giving local bases of size one. The pair hypotheses also allow, for example, $S_m$ for $m\ge5$ at $p=2$, by the normal subgroup structure of $S_m$. Only the indicated pair quotients need these properties. Neither $H$ nor the $G_i$ are required to have abelianizations of exponent dividing $p$.

## 1. Lifting from the abelian quotients

As in the tuple construction, an isomorphism of the tuple structures determines individual realizations on each orbit and simultaneous realizations on each pair. To recall why, record all tuple orbits on at most two vertex orbits through length $2b+1$, their sizes, labels and projections, and the simultaneous subtuple records through length $4b+1$. A base tuple $t$ in the local union has length at most $2b$ and can be chosen to meet each involved orbit. Its orbit has maximum size, the local group order. Once its target representative is chosen, the tuple orbit of $(t,x)$ forces the image of each point $x$, and the records of $(t,s)$ force the image orbit of every recorded tuple $s$. Aligning the base also proves that all local realizations form one coset of the respective induced group. These arguments use only the actions on one or two orbits.

Use individual realizations to identify the target points with the source. Then pair realizations are cosets
$$
 C_{ij}=c_{ij}G_{ij}\subseteq G_i\times G_j
$$
and the target pair groups are $c_{ij}G_{ij}c_{ij}^{-1}$. Put $K_i=G_i'G_i^p$. Say that the **abelian conditions** hold if one can select $g_i\in G_i$ with
$$
                  (g_i,g_j)\in C_{ij}(K_i\times K_j)
                  \qquad\text{for every }i\ne j.
$$
These are linear coset equations on $G_i/K_i$. Under the theorem's assumptions, they suffice for a global lift.

First change the separate identifications by one solution of the abelian conditions. Each new pair coset now meets $K_i\times K_j$. In the common quotient $Q_{ij}$ the images of $K_i,K_j$ are exactly the derived subgroup, by the exponent assumption. Thus each coset can be written
$$
                         (a_i,1)G_{ij},\qquad a_i\in G_i',
$$
with $a_i$ depending on the pair. Indeed modulo the two kernels the subgroup is the diagonal, so the discrepancy is a product of two derived elements and can be lifted in $G_i'$. Corrections by elements of the individual derived groups preserve this property.

Align the orbits successively. Suppose the pair cosets on an earlier set $I$ have become the actual groups $G_{ik}$. Attach $j$ by taking $a_i$ as above for the pairs $ij$. Put
$$
 L=\{v\in\prod_{i\in I}G_i:(v_i,v_k)\in G_{ik}\text{ for distinct }i,k\in I\},
 \qquad L_* =L\cap\prod_{i\in I}G_i'.
$$
Write $P_i=Q_{ij}$ and let $\pi$ be the map onto $\prod_{i\in I}P_i$ by the indicated coordinate quotients. Write
$$
    V=\pi(L),\qquad V_*=\pi(L_*),\qquad u=\pi((a_i)_i).
$$
Thus $V'\le V_*\trianglelefteq V$, and $u\in\prod_i P_i'$. Let $W$ be the projected image under $\pi$ of the restriction of $H$ to $I$. It is subdirect and lies in $V$.

We have $uWu^{-1}\le V$. For any source automorphism $h$ choose a target automorphism with the same action on orbit $j$, possible because the individual projections coincide. Its restriction to $I$ lies in $L$ by the earlier alignments. In coordinate $i$, after conjugation by $a_i^{-1}$, it agrees with $h_i$ modulo $D_{ij}$ by the pair condition. This proves the inclusion.

We need $u\in V_*$, which is stronger than $u\in V$. In particular it is important to take the derived restrictions **before** projecting. Fix any ordering of $I$. Make the entries of $u$ successively one by left multiplication by elements of $V_*$. At each stage $uWu^{-1}\le V$ still holds, and every entry of $u$ is still in its derived group. For coordinate $i$ let $M$ be the image there of the subgroup of $V_*$ whose earlier coordinates are one. It is normal in $P_i$ since $V$ projects onto $P_i$ and normalizes $V_*$. For $w,w'\in W$ we have
$$
                 [u,w]\in V,\qquad [[u,w],w']\in V'\le V_*.
$$
Earlier coordinates of this last commutator are one. Consequently $[[u_i,x],y]\in M$ for all $x,y\in P_i$ by surjectivity. Modulo $M$ each $[u_i,x]$ is both central and derived. It vanishes by the second hypothesis. Now $u_i$ itself is central modulo $M$ and derived, so it too vanishes. An element of $V_*$ therefore cancels its coordinate while preserving the previous ones. This proves $u\in V_*$.

Take a lift in $L_*$ and use its entries on $I$, leaving orbit $j$ unchanged. It realizes all required pair cosets on $I\cup\{j\}$ and preserves the abelian conditions elsewhere. Induction gives the desired global realization. All lifts here are polynomial-time operations. Intersect the product of the individual derived groups successively with each pair condition, listing the current two-coordinate image with lifts and kernel. Each such image has polynomial order. To impose the prescribed quotient images proceed one coordinate at a time by the same method. Only polynomial-degree permutation groups and polynomial-size individual factors occur.

## 2. Recording the abelian conditions without chosen bases

On each vertex orbit use **all** $G_i$-orbits of length-$b$ base tuples as indices $\alpha$ over $i$. Pad by repetitions when necessary. These indices are tuple nodes detectable by the maximum orbit size. The representatives in one index form a regular $G_i$-set $B_\alpha$. For every ordered pair of distinct indices $\alpha,\beta$ over $i,j$, take the set
$$
      T_{\alpha\beta}
       =(B_\alpha\times B_\beta)/\bigl(G_{ij}(K_i\times K_j)\bigr).
$$
If $i=j$ take the diagonal subgroup as $G_{ii}$ on the two copies. The denominator is normal in the product of the two local groups and the quotient group is elementary abelian. Since both base actions are regular, $T_{\alpha\beta}$ is an affine space for this quotient acting by translations, with no preferred origin.

Include its points as nodes linked to the corresponding nodes of concatenated tuple orbits and to the two ordered indices. The links determine every new node. The local realizations transport these spaces by affine maps, with linear part induced by conjugation on the local abelian quotients. This linear part can equally be computed using two separate individual realizations, since inner conjugation is trivial on abelian quotients. For $i=j$ use the single realization on both copies.

Write $\mathcal D$ for the set of simultaneous records in $\prod_{\alpha\ne\beta}T_{\alpha\beta}$ obtained by choosing **one representative per index**. It is an affine subspace, since changing the representatives independently acts by the image of the product of the $G_i/K_i$, one copy per index. One record and the images of generators give a polynomial-size description.

An isomorphism of the tuple records and the linked nodes carries $\mathcal D$ to the target space if and only if the abelian conditions hold. Here is the verification.

* If the conditions hold, take the individual realizations corrected by $g_i$. On each pair they induce the prescribed map on $T_{\alpha\beta}$, because they differ from a pair realization by the denominator of that quotient. This is also true within one orbit. Sending all representatives by these corrected maps proves equality.
* Conversely choose one simultaneous source record and target representatives realizing its prescribed image. For each index the individual realization can be adjusted by a unique $g_\alpha\in G_i$ on the source to match the chosen base tuple, by regularity. When two indices lie over the same $i$, their record for the diagonal subgroup gives equality of these adjustments modulo $K_i$. Thus there is one common choice $g_i$ modulo $K_i$. For $i\ne j$ the matching of one record entry means that the two adjusted maps agree with a pair realization on that entry modulo the denominator. Since the action on the two base tuples is free, their difference belongs to that denominator. This is exactly the abelian condition.

The same-index-orbit records prevent unrelated choices of adjustments on different bases of the same action. By Section 1 the resulting comparison lifts to the whole graph.

### Permutation coordinates

For each affine space $T_{\alpha\beta}$ include a coordinate for **every** affine function $\lambda$ to $\mathbb F_p$, including constants. Record its complete evaluation table by labeled incidences to the points of that space. There are $p|T_{\alpha\beta}|$ functions, and each space has at most $n^{2b}$ points. The functions can be listed by choosing an origin and a basis in the translation group, with no such choice kept in the output. The evaluation maps give an affine injection of the product into a permutation space on these coordinates. Every prescribed affine map transports the coordinates by precomposition with its inverse, with exactly one extension to the function nodes. This uses all constant translates and needs no period assumption on any label sequence.

Encode the bounded-arity structure with these links as a vertex-colored simple graph $Y$ by relation vertices and position vertices, one copy for each distinct record with its ordered arguments. Keep the function vertices distinguishable by type. Every isomorphism on the original records extends at most once through the auxiliary vertices. The affine space $\mathcal D$ has become a nonempty affine subspace $D$ over $\mathbb F_p$ indexed by the function vertices. Extend by zero to all other vertices of $Y$. We have proved that comparisons of $(Y,D)$, meaning color-preserving graph isomorphisms carrying the affine space by permuting coordinates, are exactly the maps induced by the original graph isomorphisms. In particular $(Y,D)$ is rigid, because every automorphism of the input belongs to the supplied group and hence fixes each tuple orbit.

## 3. A tensor with the same residual comparisons

We spell out the last encoding, using the diagonal seed principle in [graph transport](../UniformTensorIsomorphism/GraphTransport.md). Add one vertex of a fresh color to $Y$ with no edges to the other vertices. If $D=d+W$ on the old vertex set, take the linear space
$$
                 L=\langle (d,1),\ (w,0)\ (w\in W)\rangle
$$
on the enlarged vertex set $J$. At last coordinate one it recovers exactly $D$. Thus the relevant isomorphisms are precisely the permutations respecting colors, pairs and the linear space $L$.

Put $F=\mathbb F_p$, $V=F^J/L$ and let $v_j$ be the image of the $j$th basis vector. On the direct sum of $V$ with a separate space of basis $e_0,(e_j)_{j\in J}$ use the following colored projective points. A displayed nonzero vector denotes its line.

* $e_0$ in a unique color, and $e_j$ colored by the enlarged graph's vertex color.
* $e_0+e_j$ for every $j$ in one new color.
* $e_i+e_j$ for each graph edge in another new color.
* All distinct nonzero lines of the $v_j$ in another new color.
* $e_j+v_j$ whenever $v_j\ne0$, in one final color.

These sets are disjoint. A color-preserving linear comparison on these lines acts by a permutation of the $e_j$ times a common scalar, also used on $e_0$, by the first two sets. It preserves the graph by the third. The pure $v_j$ lines span $V$, forcing its transport as a subspace. The last set now forces the images of the $v_j$ as vectors with the very same scalar, including the zero cases by absence of the corresponding line. Hence the permutation transports $L$, the relation space of the list $(v_j)_j$. Conversely every such permutation gives exactly one map up to common scalar, by passage to the quotient.

Give the point colors distinct positive integer multiplicities, matched between instances. Vertex colors and relation types can use polynomially bounded integer labels in the construction, since the arity bound is fixed, tuple orbit sizes are polynomial, and the original colors can be taken from an ordered polynomial alphabet. For larger labels first use a common renaming on the compared pair. Use the displayed ambient vector space as the dual of the first tensor mode. For label $x$ in that mode form the diagonal matrix with entry $\ell(x)$ repeated with the indicated multiplicity for each representative $\ell$. The corresponding trilinear form is concise since the representatives are nonzero and span the dual.

To see that comparisons give exactly the specified projective comparisons, consider the pairs $(P,Q)$ satisfying $Q M(x)=M(x)P$ for every slice $M(x)$. Between distinct lines both entries must vanish by linear independence of the two forms. Within a repeated block the matrices agree and are arbitrary. Therefore the primitive central idempotents of this paired algebra recover precisely the blocks, with their sizes. A comparison transports the algebra by conjugation on the two matrix spaces, so it matches blocks of equal size and the corresponding lines. Conversely any projective comparison respecting sizes lifts by matching blocks and absorbing their scalar discrepancies in one matrix mode.

For a self-comparison of the resulting tensor, the rigidity of $(Y,D)$ forces the first mode to act by a scalar. Such a scalar can be removed by an inverse scalar on a second mode, a symmetry fixing the third. The remaining map fixes the first mode. Thus every symmetry is inner. These same constructions recover a graph comparison from a tensor comparison, using linear equations for the abelian conditions and then Section 1.

## 4. Consequence for unknown groups

The positive test for the resulting tensors is unambiguous. To infer full group certificates from this reduction one needs the **negative** test as well. More precisely, suppose tensor nonisomorphism has an unambiguous verifier under the promise that both tensors are concise and have only inner symmetries. Consider the [maximum-orbit test](MaximumOrbits.md) on a proposed group of a graph. Require the base and pair conditions here on both stabilizers in every tied rooted comparison. This is a polynomial test on the candidate groups. Under the stated negative-verifier hypothesis the conjunction of this condition on the true group with graph isomorphism belongs to UP.

Indeed guess a canonically encoded subgroup of automorphisms by the usual least representatives in its point stabilizer chain. For the true group all the tied comparisons are nonisomorphic with full groups given, so the reductions give promised negative comparisons with exactly one word each. For any proper candidate passing the structural tests, at the last strict stabilizer inclusion along the maximum-orbit pins there is an isomorphic tied comparison with both supplied groups full. Its reduced tensors are promised isomorphic, forcing rejection. Outside the full-group promise all constructions can be stopped on inconsistent data. Finally normalize a graph isomorphism by the verified source group.

For example every point stabilizer chain in an elementary abelian group remains elementary abelian. The source-restricted assertion therefore also applies when requiring the full group to be elementary abelian of exponent dividing $p$, checked directly on the candidate. The negative-verifier hypothesis has not been proved here. Neither this conditional consequence nor the unconditional comparison reduction settles unrestricted GI or TI in UP.
