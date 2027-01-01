# Transport with arbitrary repeated nonabelian simple factors

**Theorem 1.** On each of two explicitly given graphs, let a product of nonabelian simple subgroups of its automorphism group be given by generators of the individual direct factors. Write $H=\prod_i T_i$ on the source and $H'$ on the target. Let $P,P'$ be their sets of vertex orbits. Suppose a coset of allowed bijections $P\to P'$ is given whose source group has all composition factors of order at most a fixed $c$. One can compute, in deterministic polynomial time, the full coset of graph comparisons conjugating $H$ to $H'$ and inducing an allowed bijection, including the empty answer.

In particular a prescribed orbit matching is enough. Neither the orders of the simple groups nor their multiplicities are bounded. No condition is imposed on the permutation group on the factors. The products need not be normal in the graph groups. This extends [the bounded-order transport theorem](../GraphCentralizerTests/OrbitTransport.md) and replaces the joint refinement test of [GraphSimpleFactors, Theorem 5](../GraphSimpleFactors/Transport.md) by a condition on the orbit maps alone.

## 1. A product bound for one point

Let $B=Hx$, let $I$ consist of the factors moving $x$, and work in $T=\prod_{i\in I}T_i$. The active set $I$ is the same throughout $B$ by normality. Write $D=T_x$ and $K_i=D\cap T_i$. All logarithms are binary.

**Lemma.** For an absolute constant $a$,

$$
        \prod_{i\in I}|T_i x|=\prod_{i\in I}[T_i:K_i]\le |B|^a.
$$

Choose any ordering of $I$. Put $L_i=\pi_i(D\cap\prod_{j\le i}T_j)$, and define $R_i$ by using $j\ge i$. Taking successive kernels gives

$$
 \prod_i[T_i:L_i]=[T:D]=\prod_i[T_i:R_i].
$$

Put $V_i=L_i\cap R_i$. For any two elements of $V_i$, lift one into the prefix and the other into the suffix, both in $D$. Their commutator is supported on $i$ alone. Hence
$V_i'\le K_i\le V_i$. By [Sabatini, Theorem 3, in particular the simple-group case](https://arxiv.org/pdf/2106.04472#page=9), there is an absolute $b$ with $[V_i:V_i']\le [T_i:V_i]^b$. Consequently

$$
 \prod_i[T_i:K_i]\le
 \left(\prod_i[T_i:L_i][T_i:R_i]\right)^{1+b}
 =|B|^{2(1+b)}.
$$

This uses the actual intersections with the point stabilizer. The stabilizer can be diagonal, or have relations involving arbitrarily many coordinates.

In particular $|I|=O(\log |B|)$. Also $\prod_{i\in I}|\operatorname{Out}(T_i)|\le |B|^{O(1)}$. Indeed $T_i$ acts faithfully on $T_i x$ by simplicity and $|\operatorname{Out}(T_i)|=O(\log |T_i|)$ by the classification bound used by [Luks and Miyazaki, Section 3](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16). Thus each outer order is polynomial in $|T_i x|\ge 2$ with an absolute exponent. For the union of active sets at two orbits the product bounds multiply, still polynomial.

## 2. Comparing tables by permutations of their coordinates

Use the multiple-alphabet code equivalence method of [Babai, Codenotti, Grochow and Qiao, Section 5](https://doi.org/10.1137/1.9781611973082.107). Here are the details needed for colored tables. There are $k=O(\log n)$ coordinates, each with a type specifying a fixed alphabet of size $d_i\ge 1$, and $\prod_i d_i\le n^{O(1)}$. We want all type-preserving coordinate bijections carrying one array on this grid to another. Letters themselves are unchanged. Extra restrictions can be given by any coset on the coordinates.

First ignore the extra coset. Memoize a result for every pair of partial assignments, one in each grid, with the same multiset of remaining coordinate types. The result is the coset of bijections of the remaining coordinates transporting the two slices. For no remaining coordinates compare the two table entries. Otherwise select one remaining source coordinate and try each same-type target coordinate. For that prescribed match intersect the previously stored cosets obtained by assigning the same letter on both sides, over **all** letters of this type. Adjoin the prescribed match. The union over target coordinates gives exactly the required transporter, so if nonempty it is a coset. For a union of pieces $f_j U_j$ known to be a coset, choose one $f_0$ and generate the source group by the $U_j$ and $f_0^{-1}f_j$. Use this convention throughout.

There are at most $\prod_i(1+d_i)^2$ states when the type counts agree. Every intersection, including the final restriction, uses [Babai, Corollary 1.1.2](https://arxiv.org/pdf/1512.03547#page=4) on at most $k$ points. Quasipolynomial time in $k$ is polynomial in $n$. A decision test gives a representative by successive point images, then stabilizer-chain transversals by the same queries on the intersection subgroup. Each prescribed prefix restricts each coset separately by point stabilizers. The whole calculation is polynomial even when $k!$ is superpolynomial.

## 3. Groups and the recursion on positions

Use left actions, writing a coset as $fU$. Use [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) for generator operations, including kernels on auxiliary permutation domains, membership, lifting and compression. For example, carry the original permutations and their images on a disjoint copy together, and fix the image domain pointwise to obtain the kernel. To pull back an allowed image coset lift its representative and subgroup generators and restore the kernel.

Use common abstract models for equal simple types, effective identifications on generators, and one automorphism for each outer class. We use precisely the [simple group data and reduction in GraphSimpleFactors, Section 2](../GraphSimpleFactors/Transport.md#2-simple-group-data), including [Kantor, Luks and Mark, Theorem 6.2](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=35) and [Luks and Miyazaki, Proposition 3.18 and Corollary 3.19](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16). Maps given on generators are evaluated by straight-line programs. To recover an inner conjugator one can also use the faithful permutation representation of the automorphism group there, express the inner map in the images of the inner generators by constructive membership, then evaluate the same word in the simple group. No list of the inner automorphisms is required.

The following recursion will be used twice. The positions are an invariant set for the current source group, with bounded orders of all composition factors in its **image on positions**. This bound persists in subgroups and images by intersecting a composition series and refining. On any invariant subset the required transport conditions compose and invert, so matching that subset into its prescribed image gives a coset or the empty set. On several position orbits process them successively, updating the current coset. On a transitive set of size $z>1$, take a maximal proper invariant equivalence by successively adjoining pairs and closing under the generators while the equivalence stays proper. The action on its $q\ge2$ classes is primitive, of order at most $q^e$ for a fixed $e$ by [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4). Branch over that image with lifts, then handle the $q$ classes successively in each kernel coset. Reassemble the answers. The number of single-position calls is at most $z^{e+1}$ by $q^e q(z/q)^{e+1}=z^{e+1}$ and superadditivity. This is the [position recursion](../GraphSimpleFactors/Centralizers.md#2-the-recursion-used-for-lifting). Only a polynomial procedure at a fixed position remains to be given.

## 4. Matching the action on each orbit

Record for each factor its simple type and the set of orbits where it is active. Impose on the given orbit coset the transport of this multiset of subsets, one type and positive multiplicity at a time, by [Neuen, Theorem 1.1](https://arxiv.org/pdf/2002.06997#page=2). Check the total counts. The group hypothesis suffices since each composition factor embeds in $S_c$. Pull the target back by the current representative and use successive image queries if needed. Lift to every matching of factors respecting these data. A representative and each source generator can be lifted by any such matching, adding arbitrary permutations within each class of identical type and support.

Attach to each name a copy of its model outer group. Allow all left translations between corresponding copies, independently, retaining the maps of names and orbits. This records a coordinate isomorphism modulo inner automorphisms. We impose transport of the transitive actions by the position recursion on $P$. At a fixed orbit $B$ the current coset sends $B$ to a specified $B'$. Its active names must go to the active names there.

List one outer label per active source name. For any such list take a fixed actual representative $\alpha_i$ in model coordinates. Restriction to this list in the current coset is polynomial. In source copy $i$ mark the inverse of the chosen label, and require the set of marked points to be sent to the set of target identities in the active copies. The orbit of the source set has size at most the product of the active outer orders, since it has one point per active copy. Orbit traversal with stabilizer generators enforces the restriction, including any existing correlations of labels with name permutations.

Fix $x\in B$ and try each $y\in B'$. Write $D=T_x$ in the active product, $D'$ for the analogous target stabilizer. A name matching $\pi$ with the fixed labels gives a coordinate isomorphism $\phi$ by placing $\alpha_i$ in position $\pi(i)$. A bijection intertwining this map and sending $x$ to $y$ exists exactly when $\phi(D)=D'$, by the coset action description. If a different choice of representatives permits an intertwiner, composing with a single target product element corrects all inner differences, possibly changing $y$.

First require $\alpha_i(K_i)=K'_{\pi(i)}$ as coordinate types, including the simple model in the type. Test subgroup equality by membership in common models. In each such type choose a common ordering of the cosets $gK$ in the model, enumerated by generator traversal. On the source take the indicator of $(\prod_i\alpha_i)(D)$ on the grid of these cosets, on the target the indicator of $D'$. These are well defined because the products of the individual stabilizers lie inside the respective subgroups. Evaluate entries by membership, or by applying the inverse coordinate maps and testing point fixation. Section 1 bounds both grid sizes. Section 2 gives all coordinate matches, intersected with the current image on active names. Pull back to the current coset. Combining the choices of $y$ and outer labels gives precisely the coset for the position. Indeed existence of an intertwining bijection modulo inner choices is closed under composition and inversion.

After all orbit tests, lift the surviving representative and generators to actual vertex maps. Choose the representatives of all coordinate isomorphisms once per global map. On each orbit try the images of a basepoint and propagate along the factor generators. The previous tests ensure success for the simultaneous choices. Adjoin the source product $H$ and all independent permutations on individual orbits commuting with $H$, found by the same propagation. These generate the whole kernel on orbit, name and outer data. An element in this kernel induces only inner automorphisms of the factors, which can be cancelled simultaneously by a single element of $H$. What is left commutes on every orbit. Conversely all the stated kernel generators work. This argument needs no splitting of an outer automorphism extension.

## 5. Enforcing a rectangle in the surviving group

Use ordered orbit pairs $(B,C)$ as positions, including repeated pairs. Color ordered vertex pairs by adjacency, distinguishing the diagonal and encoding vertex colors there. The lifted coset carries product actions but still has to respect this table. At a fixed position write the current coset as $fU$. Throughout the recursion $H\le U$. This holds initially, $H$ fixes positions, and all the imposed colors are $H$-invariant. A nonempty branch retains $H$.

Let $I$ be the union of the two active sets, and $T=\prod_{i\in I}T_i$. The group $U$ preserves $I$. Work with the original maps in $U$ so that constraints elsewhere remain in force. Define $U_0$ by requiring that conjugation on $T$ merely reindex the coordinates, with identity model maps. The following reduction avoids listing either $T$ or all name permutations.

1. Compute the subgroup $U_1$ having trivial outer labels on $I$, allowing name permutations. This is the stabilizer of the set of model identities in the outer copies. Its index is polynomial by Section 1. Compute coset representatives by traversal.
2. One has $U_1=T U_0$ with $T$ normal and $T\cap U_0=1$. Indeed the induced isomorphisms are inner in the target coordinates after reindexing. Cancel them by left multiplication with one element of $T$. Uniqueness follows from trivial centers. The projection $U_1\to U_0$ obtained this way is a homomorphism since $T$ is normal, so correcting generators suffices. Inactive factors need no correction.
3. Choose $x\in B$ and $z\in C$, with $z=x$ for $B=C$. Let $V$ be their pointwise stabilizer in $U_0$. Its index in $U_0$ is at most $|B||C|$. Hence $U$ is covered by polynomially many pieces $r T V$, using the two lists of representatives and normality of $T$. Each piece is a coset. Since $r$ normalizes $T$ and the source table is $T$-invariant, $frtv$ works on the rectangle if and only if $frv$ works, for $t\in T$ and $v\in V$.

For a piece put $p=fr$. Write $\chi$ and $\chi'$ for the pair colors. For $g\in T$ form the tables

$$
             F(g)=\chi(x,gz),\qquad F_p(g)=\chi'(p x,p(gz)).
$$

Both represent functions on the grid of $g_i (T_i)_z$, taking the one-letter alphabet for a factor inactive at $z$. The bound in Section 1 applies. Color coordinate types by the simple model and its subgroup $(T_i)_z$. Every $v\in V$ preserves these types and acts by a literal reindexing $\pi_v$ of the grid, using the same alphabet ordering for equal types. The required test is exactly

$$
                       F(g)=F_p(\pi_v g)\qquad\text{for every }g.
$$

In fact $v$ fixes $x,z$, so this is the rectangle test on all pairs $(x,gz)$. Every pair in $B\times C$ can be carried to such a pair by $T$. Its image under $pv$ undergoes a conjugate motion in the target product, also preserving colors. This proves sufficiency even if a coordinate is active on both orbits or if many grid entries represent the same vertex.

Apply Section 2 in the actual image of $V$ on $I$, pull back including the kernel in $V$, restore $T$, and combine successful pieces. This gives the exact coset at the position. The recursion keeps one common assignment of each factor across every rectangle and every cycle. Combining all positions proves Theorem 1. $\square$
