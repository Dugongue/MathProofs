# Unordered tensor systems with small local relations

Work over a fixed coordinatized finite field $F$ of order $q$. We allow arbitrary permutations of tensor occurrences and of sites, including arbitrarily large classes of identical colors. The quantity controlling a site is computed on **indecomposable pieces of the relations between its support maps**. Both the total support dimension and the total number of linear dependencies can be unbounded at every site.

Two graph algorithms give different results. The treewidth result uses [bounded-treewidth canonization](https://arxiv.org/abs/1404.0818). The rank-width result uses the [rank-width transfer](../RankWidthCanonization/README.md) and inherits its dependence on [Graph isomorphism parameterized by rank-width, treewidth and leafage, Theorem 4.3](https://hexagonmath.org/pdf/2612.07401v1). The structural reduction itself is independent of both.

## 1. Input and parameters

A colored site $i$ has a finite-dimensional based space $V_i$. A colored tensor occurrence has an ordered list of slots, each referring to a site and specifying a vector or covector position. Slots may repeat sites. An equivalence consists of color-preserving permutations of sites and occurrences respecting dimensions and slot references, and one linear isomorphism per site acting naturally on vector slots and by inverse transpose on covector slots. Additional colored objects with specified binary relations among themselves and the sites and occurrences are allowed. Use a fixed finite vocabulary. All colors are fixed values. Multiplicity of occurrences matters.

Specify each tensor by a binary tree network of explicitly written local arrays with labeled slots. Equivalent occurrences use the same layout. For dense tensors the optimum layout can instead be chosen from the flattening ranks by subset recursion, breaking ties by slot order. Use the reductions in [compressed tensor canonization, Theorems 1 and 2](../RecursiveTensorRealizations/README.md). They give one intrinsic support space for each subtree, of dimension equal to the corresponding flattening rank, and a distinguished root line with generator the tensor itself for each nonzero tensor. A binary node specifies the inclusion of its support into the product of its child supports. Leaf supports map injectively to their vector or covector slots. Zero tensors use their flags with slot references and no support spaces. Scalars are literal values. Write $r$ for the largest support dimension, rounded up to one.

At $i$ sum all its vector leaf maps and all its covector leaf maps over their respective source sums:
$$
 P_i: \bigoplus_{v\in I_i^+} E_v\to V_i,\qquad
 Q_i: \bigoplus_{v\in I_i^-} E_v\to V_i^* .
$$
Here $E_v$ is a copy of the corresponding support space. Retain the two kernels and the pairing $Q_i^{\mathsf T}P_i$. For clarity these direct sums keep separate summands for every occurrence, even for identical support images.

**Lemma 1.** A subspace $K\le\bigoplus_{v\in I}E_v$ has a unique finest partition of the summands into parts $C$ satisfying
$$
 K=\bigoplus_C K_C,\qquad K_C=K\cap\bigoplus_{v\in C}E_v.
$$
The partition is intrinsic under blockwise linear isomorphisms and permutations. It is obtainable in polynomial time.

*Proof.* A subset of indices is a union of parts of a permissible two-sided split exactly when its coordinate projection preserves $K$. These subsets form a Boolean algebra by multiplication and complementation of the projections, so the atoms give the finest partition. To find them, choose a reduced row echelon basis of $K$ on scalar coordinates. Link the summand containing each pivot to every summand meeting its row support. A projection preserves $K$ precisely when it cuts none of these links. In fact the projected row has pivot entries of the original row or all zeros according to the pivot's retention, so membership forces the original row or the zero row, respectively. Conversely every such uncut projection preserves the span. The connected components are the atoms. $\square$

Apply this lemma to each of the two kernels at every site. For a part $C$ let $D_C=\bigoplus_{v\in C}E_v$. Use an auxiliary space $B_C$ with dimension
$$
 b_C=\min\{\dim K_C,\dim D_C-\dim K_C\}.
$$
If the first quantity is smaller or equal, store an injection $B_C\to D_C$ onto $K_C$. Otherwise store a surjection $D_C\to B_C$ with kernel $K_C$. Either is specified by one linear map per incident leaf. Basis choices in $B_C$ are free. Write $b=\max(1,\max_C b_C)$, taking one if there are no parts.

For example, $m$ pairs of identical vectors with the $m$ different vectors linearly independent give $m$ two-leaf parts of relation dimension one. Both the total rank and kernel dimension are $m$. A single global kernel basis or a single quotient basis could be arbitrarily larger than every local space used here.

## 2. The reduced system

Form the following typed vertices. We call each vertex a module for the remainder of this note, referring only to the unit of graph expansion.

- Include each site, occurrence and additional object. Include slot vertices with position and variance and links to the site and occurrence, also for zero tensors. Record the chosen ordered binary layout, including its leaf order, as a fixed color of the occurrence.
- Include a module for each support with its vector space. Link the root to the occurrence, marking its distinguished vector. Link leaf supports to slots.
- For each binary inclusion include one module containing three local copies of the participating spaces and the linear map from the first to the tensor product of the other two. Connect those copies to the three support modules by linear identifications, marking the three roles.
- Include each $B_C$ with its direction, site and sign, all memberships, and all linear maps defined above.
- Retain every nonzero block of $Q_i^{\mathsf T}P_i$ as a bilinear pairing of its two leaf spaces, using the signs for the argument order.

Links and memberships are directed binary relations of a bounded number of types. Include links even if a corresponding linear map is zero. The original binary relations are also retained. The local spaces at a module are distinguished by role. All referring links use separate role types. An equivalence of the reduced system preserves these data by permutations and independent changes of local bases compatible with the recorded maps.

**Theorem 2.** The reduction is exact on equivalences, admits polynomial-time reconstruction and lifts all reduced symmetries. The kernel of the action on the reduced system has polynomially obtainable generators, with cost polynomial in $q$ and the input length.

*Proof.* Every original equivalence acts on the intrinsic supports. It therefore transports their inclusions, their kernels, the kernel parts and the pairings. It induces the required movements on all copies, injections and quotients. Conversely a reduced equivalence identifies the two kernels at each matched site and their common pairing after moving the leaf coordinates. The following argument checks the lift including when the two kernels are large.

Factor out these kernels. There is an injection $p:U\to V_i$ and a surjection $l:V_i\to W^*$, the transpose of the resulting dual injection. Their product is known on the two quotient spaces. Begin a basis of $V_i$ with the images of a basis of $U$ adapted to $\ker(lp)$, adjoin lifts of a basis complementary to $lpU$ and finish by completing $p(\ker(lp))$ inside $\ker l$. Applying $l$ verifies independence. This gives fixed matrices for both maps from the data, using ordered quotient coordinates and deterministic complements. Matching the adapted bases lifts the equivalence. Internal changes cancel on the tree contractions. This construction also recovers a based tensor family from any numbered version of the reduced system.

The ambient kernel fixes $pU$ pointwise and satisfies $lg=l$. It is generated by general linear transformations on the last completion vectors, their shears into $p(\ker(lp))$, and additions to the complementary lifts from $\ker l$. Indeed these generate the permissible restrictions to $\ker l$ first and then correct all free lifts. Elementary linear generators and prime-field bases for the additive terms suffice. There are no extra independent copy movements, since the identifications, injections and quotient maps force them. $\square$

## 3. Two structural parameters

The interaction graph joins modules linked by a relation or a nonzero map, including a pairing. Write $t$ for its treewidth. Another parameter permits dense interactions.

Encode any cross-module linear map $f:X\to Y$ as a bilinear form on $X\times Y^*$ by $(x,\lambda)\mapsto\lambda(fx)$. Separate all map types and endpoint roles into a fixed number $c$ of channels. Each channel is a directed block matrix on modules over $F$, with row and column dimensions given by the two endpoint roles, zero where the role is absent. A directed unweighted relation is a separate channel of scalar zeros and ones. Use distinct channels for the different types of linear data and for their incidence links. Absent entries of a bilinear channel are zero. Local data may be omitted from these matrices. Define
$$
 \rho(X)=\sum_{\ell=1}^c\left(
 \operatorname{rank}_F M_\ell[X,\bar X]+
 \operatorname{rank}_F M_\ell[\bar X,X]\right)
$$
and let $w$ minimize the maximum of $\rho$ on subcubic leaf trees on the modules. For at most one module put $w=0$. Each block transformation uses invertible row and column operations at its ends, so this parameter is intrinsic to the reduced system. Neither an optimal tree nor any width bound needs to be supplied.

**Theorem 3.** Canonical representatives, witnesses and generators of the full automorphism group of the original unordered system are obtainable in time
$$
 f(q,r,b,t)N^{O(1)}
$$
on the treewidth parameter. Assuming the rank-width transfer cited above, the same holds in $g(q,r,b,w)N^{O(1)}$ on the second parameter. The vocabulary is fixed and $N$ is the given input length. No parameter for the number of slots or the size of a color class is needed.

*Proof.* Make a colored graph with a hub per module. Every other vertex in its local gadget is joined to that hub and its sort is distinct from hub sorts. Hub colors include all fixed data and local dimensions. Encode the points of each local space and its dual by separate color sorts. Enforce addition, scalar multiplication and evaluation by putting a center for every relation tuple, colored by operation and any fixed scalar value, with one separately colored role vertex per argument joined to the center and argument point. Use distinct types for different local roles. This forces linear maps and the corresponding inverse transposes. Mark distinguished points. For a binary inclusion $C:E\to E_1\otimes E_2$, encode the values
$$
 (\lambda_1\otimes\lambda_2)C(x)
$$
on all triples using the same local tuple construction. These values determine the map. Encode local loops of unweighted relations as hub data.

For every channel and every nonzero scalar make separately colored sending and receiving copies of the points in the indicated endpoint roles at each module where applicable. Tie each copy to its local point by an edge. Use a single dummy point per endpoint for unweighted relations. Between distinct modules join the sending point to the receiving point exactly for the indicated scalar value of the bilinear form, or the presence of the unweighted relation. Sending and receiving colors keep the orientation even in a simple undirected graph. No intermediate vertices on such edges are used. All off-diagonal data are recovered since the missing value is zero. The construction is exact on isomorphisms and the added vertices are determined by the induced maps on modules and points.

Each local gadget has size at most some $L=L(q,r,b)$, since there are boundedly many roles and point tuples of bounded length. Colors naming positions or large dimensions do not increase the number of vertices at a module. Replacing each bag of a tree decomposition by the union of its gadgets gives width at most $L(t+1)-1$. Apply bounded-treewidth canonization. To simulate vertex colors if needed, attach distinct numbers of leaves at least two for the different colors, retaining the sorted palette. This preserves bounded treewidth, and original vertices are identified by degree.

For rank-width consider a cut consisting of whole modules. For a given oriented channel rectangle of field rank $d$, the matrix of evaluations on all its endpoint points has field rank at most $d$ by block multiplication. This applies also to the scalar relation channels. It has at most $q^d$ distinct rows. Thus its binary indicator of any fixed nonzero value has binary rank at most $q^d$ and vanishes when $d=0$. Adding the two directions across all channels, the binary cut rank is at most
$$
 (q-1)w q^w.
$$
This sum accounts for every crossing edge because all copies and relation data are otherwise local. Expanding each leaf of the witnessing tree by a binary tree on its gadget gives internal cut ranks at most $L$. Apply the conditional rank-width theorem on this colored graph.

Order the modules canonically in the returned graph. Inside each vector set take successively the first points extending an independent set using the recovered linear operations. Decode all maps in those bases, then reconstruct by Theorem 2. The colored graph isomorphism to the canonical copy gives a witness after this reconstruction. For graph generators, pointwise stabilize previous vertices and find all feasible images of the next point by comparing individually colored copies. The canonical labelings give witnesses to these images. These transversals generate by successive cancellation. Individualization does not change the underlying widths. Lift the resulting generators by Theorem 2 and adjoin its kernel generators. This proves the theorem. $\square$

## 4. Algebras with unbounded multiplicities of simple factors

**Corollary 4.** For split basic associative unital algebras over $F$, the same two bounds apply with no simple-factor multiplicity parameter, using the reduced system below. A split semisimple quotient with arbitrary matrix sizes also works given its quotient presentation. The rank-width version retains the same conditional dependency.

*Proof.* Use [the radical corner reduction](../RadicalCornerCanonization/README.md), Section 2 and the split basic character construction in Section 5. The quotient factors give extra objects colored by matrix size. For every ordered pair $i,j$ put a site for $e_i J e_j$ with links to its two indices, even for zero dimension. For every ordered triple use one multiplication tensor with links to the three ordered indices and slots for $e_i J e_j$, $e_j J e_k$ and $e_i J e_k$, the first two dual. Include zero tensors. Permutation of slots is forbidden. Every admissible factor permutation induces exactly the corner and triple permutations under these links. Every diagram isomorphism reconstructs an algebra isomorphism by matrix multiplication on the outside indices. Conversely every algebra isomorphism induces a diagram isomorphism after composition with inner maps by the cited reduction. Apply Theorem 3 to this signature and reassemble the canonical algebra. Adjoin inner automorphism generators as in Section 5 of that reduction. $\square$

A sparse version of the last signature is often preferable. Omit zero-dimensional corners and omit zero products. Restore them by their missing ordered indices when decoding. The omissions are intrinsic and do not change the induced maps on the surviving data or the algebra. Both bounds apply using the parameters of this sparse version. For instance the product of arbitrarily many copies of one fixed split basic algebra then has interaction graph a disjoint union of bounded components, even though the simple-factor color multiplicities can grow without bound.
