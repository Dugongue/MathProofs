# Simultaneous subgroup bounds and canonization by coordinates

A graph may have many automorphisms that are easy to find. We can discard all the recognized subgroups at once, including subgroups obtained from incompatible ways of cutting up the graph. We can also use upper estimates that are accurate on different inputs. A single comparison selects which end of the search interval to use. The remaining comparisons have the cost of a prefix code.

A second result gives explicit ways to obtain large subgroups. It canonizes families of tuples under a subgroup of a product of explicitly listed groups. This permits arbitrary couplings, even when the number of coordinates is unbounded. Applications use partitions, rational point configurations and graphs in which only a few labels remain to be placed.

All graphs are finite, simple and optionally colored. All logarithms are binary. We count **deterministic preliminary** yes/no oracle questions. Only after the answers do we use a polynomial-time nondeterministic procedure, with exactly one accepting path on the actual answers. A canonical group table uses the fixed input order, storing at each successive point stabilizer the least permutation for each attainable next image. It is canonical for a subgroup on a given ordered set. A canonical graph labeling, when asserted, is a stronger output giving identical labeled graphs on isomorphic inputs.

## 1. Simultaneously exploiting upper and lower bounds

The oracle class $M$ has polynomial-time verifiable words of polynomial length, empty on negatives, with a polynomially bounded nonnegative integer score whose maximum is unique on positives. See [Which oracle answers suffice for isomorphism?](../IsomorphismWitnessBounds/Queries.md) for the table convention and for the difference between one query after guessing and queries before guessing. We use a score $\rho$ which strictly increases under proper subgroup inclusion, is additive across normal subgroups and is computable in polynomial time for permutation groups. On subgroups of $S_n$,
$$
0\le \rho(H)\le\min\{\lambda_n,\log |H|\},\qquad
\lambda_n=\lfloor(3n-1)/2\rfloor-b(n)<3n/2,
$$
where $b(n)$ counts ones in the binary expansion, $n\ge1$. The proof and group-theoretic inputs are in [Recovery, Theorem 1](../GraphAndTensorIsomorphismRecovery/Recovery.md). We handle order zero directly. Ordinary group operations, including recomputing a table from its entries and testing membership, use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

**Theorem 1.** Let $A=\operatorname{Aut}(X)$ on $n$ vertices. Suppose uniform procedures supply polynomially many subgroups $K_i\le A$ by generators and positive rational upper bounds $U_j\ge |A|$. They may be deterministic or total unambiguous polynomial-time procedures with unique accepting paths. Include the trivial subgroup and $n!$ among the choices. Put
$$
K=\langle K_i:i\rangle,\quad U=\min_j U_j,\qquad
z=\min\left\{\rho(A)-\rho(K),\ \lfloor\log[A:K]\rfloor,\ \left\lfloor\log\frac{U}{|A|}\right\rfloor\right\}.
$$
For every fixed such system, a single uniform procedure recovers the full table and order with an oracle in $M\cap\mathsf{coAM}$. Its preliminary question count is at most
$$
\min\left\{\log(n+1),\ \log(z+2)+\log\log(z+4)+2\log\log\log(z+16)\right\}+O(1).
$$
The algorithm needs no prior bound on $z$. In particular $z\le \lfloor\log\min([A:K],U/|A|)\rfloor$. It can use an arbitrary polynomial number of available cuts without any query penalty for selecting among them.

**Proof.** Restrict candidate tables to $K\le H\le A$. Use two integer scores
$$
u(H)=\min\{\rho(H)-\rho(K),\lfloor\log[H:K]\rfloor\},\qquad v(H)=\left\lfloor\log(U/|H|)\right\rfloor.
$$
They are nonnegative. A proper inclusion increases both arguments of the minimum by at least one, by strictness of $\rho$ and Lagrange's theorem, so $u$ strictly increases. The same index bound makes $v$ strictly decrease.

Ask whether $u(A)\ge v(A)$. On yes, search for $v(A)$, and on no search for $u(A)$. Each comparison is an upward-closed predicate on candidate groups, using $v(H)\le t$ or $u(H)\ge t$ in the searches. Thus each is feasible precisely when the full table passes. Combine the types by a tag. The oracle verifier guesses the unique accepting computations for the auxiliary data, checks a valid candidate table containing $K$ and tests the indicated comparison. Rank feasible tables by $\rho(H)$, so the full table wins uniquely. This gives a total $M$ language. The auxiliary computations are part of the oracle verification. No nondeterministic computation is used by the outer machine to generate these questions.

For the complementary AM test one can certify the full table together with the auxiliary data and the reverse result of the comparison. For completeness, for a valid table of $H\le A$ use $B=n!/|H|$. Uniform random relabelings of $X$ have $n!/|A|$ possible images. This number equals $B$ or is at most $B/2$. For an affine binary hash into $2^t$ buckets, $t=\lceil\log B\rceil+2$, ask for a relabeling hitting bucket zero. Pairwise independence gives success probability at least $(7/8)B/2^t$ in the first case and at most $(1/2)B/2^t$ in the second. Repeat independently and take the midpoint threshold. The gap is constant. Taking enough repetitions makes the error less than $2^{-p-3}$ for first messages of padded length $p$ containing tables and auxiliary computations. Sending all randomness first, including for each possible output length of the hash, costs only polynomial time. A union bound over first messages proves soundness. Malformed inputs are handled deterministically. Thus all comparisons use a fixed total oracle in the stated intersection.

On the chosen side the sought value is $z\in[0,\lambda_n]$. To obtain the comparison bound use the following general fact. Given an ordered polynomial-size list of possibilities and any positive rational probabilities $p_i$ of polynomial bit size summing to one, threshold questions locate entry $i$ in at most $\lceil\log(1/p_i)\rceil+1$ questions. Take consecutive intervals of lengths $p_i$ in $[0,1)$ and take the first $\lceil\log(1/p_i)\rceil+1$ bits after the binary point of each midpoint, using the terminating expansion at dyadic points. The resulting half-open dyadic intervals are contained in the original intervals since their lengths are at most $p_i/2$. Hence the prefixes are ordered and prefix-free. In the binary trie suppress vertices with just one child. Every branch is a threshold test. The trie is constructed using rational arithmetic in polynomial time.

Mix equal parts of the uniform law and the normalized weights
$$
w_i=\frac1{(i+1)(j+1)(l+1)^2},\qquad
j=\lfloor\log(i+1)\rfloor,\quad l=\lfloor\log(j+1)\rfloor ,
\quad 0\le i\le\lambda_n .
$$
Their sum is bounded by an absolute constant. Indeed on each dyadic block of $i+1$ the reciprocals sum to at most one, and the same holds on each dyadic block of $j+1$. What remains is bounded by $\sum_{l\ge0}(l+1)^{-2}$. The two parts of the mixture give the two displayed costs. Once the side and value are known, guess the unique auxiliary computations and a valid table containing $K$ with that value on that side. Strictness forces the full group. $\square$


### Consequences and scope of the comparison bound

* If a polynomial-time procedure supplies a list of independently proposed sets of automorphisms, invalid generators can just be deleted. Every certified gain is retained on passing to $K$. There is no need for the proposed subgroups to commute, have disjoint supports or be normal. An upper estimate, on the other hand, must have its stated guarantee.
* For graph comparison add a fresh colored apex to each input and take their disjoint union. The full table gives a swap, or certifies its absence by checking the generators. It also gives both component groups by taking the kernel on the two sides and projecting. An isomorphism can be minimized in its coset by successive point stabilizers. For the union one may use $K_X\times K_Y$ and $2U_XU_Y$. The index and the upper ratio are then bounded by twice the corresponding products. Thus Theorem 1 gives both answer directions with the same true transcript. A promise about the answer-vector continuation on correctly answered queries is sufficient here.
* A projection of a subgroup action onto $r$ labels, with full kernel contained in $K$, gives $\rho(A)-\rho(K)\le\lambda_r$ by additivity. More generally with several available maps this holds for every such map. For a single graph action, kernels of two incompatible projections can together generate the whole group even when each individual index is exponential. For example on $2m$ separately colored pairs of isolated vertices let one projection keep the first $m$ pairs and one the remaining $m$. Each kernel has index $2^m$ and together they generate $A$.
* If a known list of $l$ possible score values contains the actual score, one may instead use ordinary binary search with $\lceil\log l\rceil$ comparisons. Even without a guarantee, mixing a uniform distribution on a prediction list into the positive distribution above keeps the original bound up to an additive constant and gives $\log l+O(1)$ whenever the prediction hits on the searched side. A polynomial family of such predictors with mixture weights $\alpha_j$ of total mass at most $1/2$ costs at most an additional $\log(1/\alpha_j)+O(1)$ for predictor $j$.
* In the abstract ordered-comparison model the leading coefficient one on the second logarithm of $z$ cannot be reduced uniformly while retaining only lower-order corrections. Indeed if for arbitrarily long initial segments the depth at $i$ were at most $\log(i+2)+(1-\epsilon)\log\log(i+4)+O(1)$ uniformly for some fixed $\epsilon>0$, then the Kraft sum of the leaves would diverge by the integral test. The same conclusion holds with that $O(1)$ replaced by $o(\log\log i)$ uniformly. This comparison argument is limited to distinguishing every ordered possibility. It gives no oracle lower bound for GI.

If one knows a usable representation of the kernels in advance, taking their join before comparing scores is important. A single canonical approximation to the order is unnecessary for these bounds.

## 2. Canonical copies under coupled coordinate groups

Let $V_1,\ldots,V_d$ be ordered alphabets. For each $i$ an explicitly listed permutation group $G_i$ acts on $V_i$. The input includes a subgroup $Q\le G=\prod_i G_i$ given by generators and a multiset $R$ of strings in $V_1\times\cdots\times V_d$ listed explicitly. The actions of the coordinate groups need not be faithful on the occupied symbols. The displayed direct product acts on the disjoint union of the alphabets for group computations.

**Theorem 2.** In time polynomial in the explicit input length one can choose a canonical multiset in $Q R$, return a map from $R$ to that multiset and compute generators for the stabilizer in $Q$. Canonicity means identical answers for the multiset on the entire orbit, with fixed alphabet orders and fixed $Q$, independently of the choice of generators. The same holds for a polynomial list of labeled relations, without any bound on the arity.

The group intersection and tuple construction build on [Arvind and Rattan, Section 5](https://arxiv.org/pdf/1408.3510) and [Arvind, Das, Köbler and Toda, *Colored Hypergraph Isomorphism*](https://www.informatik.hu-berlin.de/de/forschung/gebiete/algorithmenII/Publikationen/Papers/chgi.pdf). We give the normalization and the full simultaneous construction.

**Coset intersection.** Given cosets $Pp,Hh$ of generated subgroups of $G$, start with their product in $G\times G$ and require equality of the two components in each coordinate successively. After any prefix the surviving pairs are empty or a coset of a subgroup $J$ acting by left multiplication. At the next coordinate enumerate the image of $J$ in $G_i\times G_i$ together with a lift for each image. There are at most $|G_i|^2$ possibilities. Keep a lift times the current representative that realizes equality, if there is one. For the new group use the preimage in $J$ of the diagonal, intersected with its image condition. Explicitly, use all lifts of diagonal image elements and generators of the kernel. The latter are obtained by recording lifts $t_a$ of image elements with $t_1=1$ and forming $t_{\bar g a}^{-1}g t_a$ for every generator or inverse $g$ and every image $a$, with $\bar g$ its projection. These generate by telescoping. At each step compress generators by retaining only elements outside the subgroup generated so far, using permutation group membership. Each kept generator doubles the order at least, giving a polynomial size bound. At the end either component gives the intersection with its subgroup. This also handles cosets given with the subgroup on the right by conjugation.

**Double cosets.** A least element in $PpH$ under lexicographic ordering of whole coordinate permutations is computable by prescribing one coordinate at a time. A prefix $x$ is feasible precisely when
$$
\pi(Pp)\cap x\,\pi(H)\ne\varnothing
$$
for projection $\pi$ to that prefix, since an element of $Pp$ can then be right multiplied by a lift from $H$ to realize $x$. Use the preceding intersection procedure in the projected product, trying at most $|G_i|$ choices in each coordinate. This computation returns a word in the group, even when neither side has a short list of elements.

**Canonical construction.** First solve the problem for the entire product. Split $R$ into sections $R_a$ by the first symbol $a$, deleting that symbol from the strings in the section. Recursively compute the canonical multiset $C_a$ of each nonempty section under the tail product $G'$, a map $f_a$ taking it there, and $D_a=\operatorname{Stab}_{G'}(C_a)$. For an empty section these are empty, identity and the whole tail group. At zero coordinates the multiplicity of the empty string determines the answer.

For each proposed first-coordinate permutation $g\in G_1$ process its target symbols in order. A single common tail permutation must be used for all sections. Initially the available set $L$ is $G'$. At target $b$ write $a=g^{-1}b$. Among the tail group elements carrying $C_a$ to an available image of $R_a$, take the least $z$ in
$$
L f_a^{-1}D_a .
$$
This is a double coset. Set the target section to $z C_a$ and update
$$
L\ \longleftarrow\ L\cap zD_a f_a.
$$
This intersection is nonempty by the choice of $z$, and constitutes exactly the maps realizing all target sections processed thus far. Its computation uses coset intersection. The target choice is independent of the particular realizing map $f_a$ since all such maps are in $D_a f_a$.

If the original sections are simultaneously changed by $h\in G'$, their canonical sections remain the same and one may use $f_a h^{-1}$ in place of $f_a$. At every stage $L$ changes to $Lh^{-1}$. Therefore the double coset, its least element and the target section remain unchanged. Changing the input first-coordinate labels by an element of $G_1$ merely reindexes the trials. Take the lexicographically least resulting multiset over the trials, sorting the strings for comparison. The maps to this answer are exactly the union of $\{g\}\times L$ over the trials attaining it. To see exhaustion, for a fixed first coordinate every tail map realizing the chosen multiset survives all its intersections. If a first coordinate admits such a map, its own normalization returns that same multiset: compare with one attaining trial after applying the two first-coordinate permutations, so the two respective arrays of sections differ by just one common tail map.

The union of realizing maps is a transporter coset. Choose one representative $f$, and multiply that union on the right by $f^{-1}$ to get the target stabilizer. Generators consist of the subgroup generators of each constituent left coset and one representative per coset after this translation. Indeed every such subgroup consists of quotients of elements in the union. Conjugate back to obtain the source stabilizer. There are at most $1+d|R|$ nonempty prefix subproblems. No recursive computation is repeated for different $g$, so the running time is polynomial.

For the given subgroup $Q$, let $C=fR$ be the full-product canonical multiset with target stabilizer $D$. Choose the least $z$ in $Q f^{-1}D$ and return $zC$. Under replacement of $R$ by $qR$, $q\in Q$, the coset is unchanged, and the realizing maps are exactly $Q\cap z D f$. This gives all requested outputs. Labels on different relations can be appended as coordinates with trivial action. Repeated uses of the same alphabet in a tuple use separate copies with the subgroup acting diagonally, and unused fields use a fixed blank symbol. $\square$


## 3. Concrete families and residual actions

**Corollary 3.** Suppose a graph comes with, or uniformly yields, a polynomial list of coordinate maps $p_i:V(X)\to V_i$. Their joint map is one-to-one. The coordinate positions are fixed under isomorphisms, and each alphabet has a canonical ordered copy with its allowable relabeling group explicitly listed in polynomial time. Require that any graph isomorphism between inputs carries the maps to each other by allowable relabelings on corresponding copies. Then the graph has deterministic polynomial-time canonization, with a realizing map and full automorphism group.

More generally it suffices to compute the maps on one graph and require equivariance only under its automorphisms for the **group computation alone**. In either formulation it suffices to have the conditions after fixing a list of anchors individually, to compute their pointwise stabilizer.

**Proof.** Encode vertices by the strings $(p_i(v))_i$, retaining their colors as fixed labels. Encode both orientations of every edge by concatenating the endpoint strings, with a different relation tag. Require the actions on the two copies of each coordinate to agree, as well as on all uses of that coordinate in the vertex relation. Apply Theorem 2. In the canonical target, sort the distinct vertex strings and assign their indices as new vertex labels. This decodes an isomorphic graph. The assumed compatibility ensures identical results on isomorphic graphs. Every allowed map stabilizing the records induces a graph automorphism. Conversely all automorphisms arise, so the induced images of generators generate the full group, even if the alphabet action has a kernel. Individualization just adds unique labels. $\square$

Here are two sources of coordinates.

* Use any polynomial number of isomorphism-equivariant partitions into at most $d$ parts each, allowing any permutation of the parts. If these partitions separate the vertices and $d\log(2d)=O(\log n)$, the computation is polynomial by listing all $d!$ possibilities per coordinate. An equivariant list means that the partition at each index transports to the same index. It is not enough to have an unindexed invariant family of partitions which can permute among themselves.
* One may take a polynomial list of rational point configurations, with a vector $p_i(v)$ of dimension at most $d$ attached to each vertex, where an isomorphism preserves Euclidean distances in each configuration. The same bound $d\log(2d)=O(\log n)$ suffices. The combined positions must separate vertices. There is no requirement of orthogonality or a shared basis between the different configurations. Here the dimension bound is on the supplied rational coordinates. A bound on the multiplicity of a real eigenvalue alone does not supply those coordinates.

For the second assertion, take the distinct occupied points of a configuration. The [Arvind–Rattan rational point-set canonization theorem](https://eccc.weizmann.ac.il/report/2014/070/download/) gives congruence testing and canonical data in $d^{O(d)}$ times a polynomial in the explicit input size. For clarity one can implement ordered marks on distinct points for these tests in one extra dimension. Embed the original set in the plane of last coordinate zero and place an additional point above each marked point, at distinct prescribed heights exceeding a common upper bound for the original diameter by at least a factor of three. Use heights separated by more than this diameter. A positive bound can be computed from the distance matrix. With at least two original points the original points are exactly those having another point within the original diameter. Each marker has a distinguished height by its distance to the nearest original point, which is unique. A congruence preserving marks extends to these markers by equality of pairwise distances. The singleton case is immediate. Assign a canonical ordering up to congruence by successively appending a mark minimizing the resulting canonical data. Ties extend by congruences preserving the earlier marks, so the final distance matrix is canonical.

Using the same marked tests, find point stabilizers and transporters by successive image tests, as with graph tables. To bound the list size, subtract the centroid. Every isometry on the finite set acts faithfully and linearly on the span of the centered vectors, by preservation of their Gram matrix. In a basis of rational centered vectors this gives a finite subgroup of $\mathrm{GL}_e(\mathbb Q)$ for $e\le d$. Its order divides $(2e)!$ by [Minkowski's theorem as presented by Serre](https://www.college-de-france.fr/media/jean-pierre-serre/UPL3821667391778701726_6___Bounds_for_the_orders.pdf), since the valuation terms $\lfloor e/(p^j(p-1))\rfloor$ are bounded by $\lfloor2e/p^{j+1}\rfloor$. Hence all allowable permutations can be listed by generator closure in the asserted time. This argument uses the rationality of each configuration.

### Paying only for the remaining images

Suppose that after marking each vertex of some input set $D$ of size $r$, a procedure as in Corollary 3 computes the pointwise stabilizer $K_D$. Then $[A:K_D]\le n^r$. Theorem 1 applies even if the sets tried are not invariant, as long as their stabilizers are correctly computed. For known $r$, the integer score $\lfloor\log[H:K_D]\rfloor$ on groups containing $K_D$ takes at most $1+\lfloor r\log n\rfloor$ values. Thus at most
$$
\left\lceil\log(1+\lfloor r\log n\rfloor)\right\rceil
$$
preliminary decisions suffice. If $D$ is known to be invariant setwise, $K_D$ is the kernel of an action on $r$ points, so the count improves to $\lceil\log(1+\lambda_r)\rceil$ for $r\ge1$, and zero for $r=0$. This conclusion also applies to any computed kernel of an action on $r$ derived labels. The kernel can be much larger than a quasipolynomial in $n$.

For an example with no supplied structural data, perform ordinary stable color refinement. Let $D$ be the union of cells larger than $d$ with $d\log(2d)=O(\log n)$. Mark all of $D$. Each other cell supplies a coordinate distinguishing its members individually and assigning an additional blank outside it. Allow all permutations inside the cell, fixing the blank. Fixed labels distinguish $D$. Corollary 3 computes $K_D$ on every input. Thus only the number of vertices in the **large** cells enters the last query bound. The same works for any polynomial-time invariant ordered refinement. For pairs, in the two-side graph of Section 1 keep the apex vertices and both residual sets as labels, using compatible refinements on the sides. The kernel fixing them is the product of the two computed kernels. This gives a single bound with $r_X+r_Y+2$ labels for both decisions and search. The fixed refinement procedure makes the residual set invariant for all inputs.

In the invariant-set case the comparison language can even be restricted to GI itself, at the price of replacing $\lambda_r$ by $O(r\log(2r))$. The image group $P$ of $A$ on $D$ has a stabilizer chain for an ordering of $D$. Each row size $a_i$ counts positive GI answers for an automorphism fixing earlier labels and assigning the next one a prescribed image, enforced by colors. The integer
$$
T(P)=\left\lfloor r^{-1}\sum_{i=1}^r \lfloor 2r\log a_i\rfloor\right\rfloor
$$
is greater than $2\log|P|-2$ and at most $2\log|P|$. It strictly separates the full image from every proper subgroup. Its thresholds reduce to GI as in [Which oracle answers suffice for isomorphism?, Theorem 5](../IsomorphismWitnessBounds/Queries.md). In detail, each $[a_i\ge j]$ is a monotone threshold of GI bits. Write $\lfloor2r\log a_i\rfloor$ as a sum of these bits for $2\le j\le r$, weighted by consecutive differences of $\lfloor2r\log j\rfloor$. The weights are polynomial and nonnegative. A second monotone threshold tests the sum. Both levels admit polynomially constructible logarithmic-depth monotone formulas by majority with padding, and the graph ordered-pair constructions for conjunction and disjunction yield one GI question. Binary-search $T(P)$ and guess the full table containing $K_D$ at the recovered image score. These bounds cover the case where large geometric or combinatorial symmetries survive in the kernel and their couplings are fully retained.


### Substitution and ordered attachment vertices

The canonical result can be used at every node of an isomorphism-equivariant modular decomposition. At a node, record each child by the canonical labeled graph already computed on it. Color the quotient vertices by these records and apply Corollary 3 to that **colored** quotient, using serial or parallel sorting at complete or empty quotients. Substitute the recorded child copies in canonical quotient order. The definition of a module makes each cross pair of children complete or empty. Hence substitution reconstructs the graph and every tie among equal records gives the same labeled graph. The full group acts on the children, with image exactly the automorphism group of this colored quotient, since equal records allow arbitrary matching isomorphisms. Its kernel is the product of the child groups. Lift generators by the stored labelings and adjoin the child generators. This proves the induction for both outputs. Here the hypothesis is the coordinate condition on the colored prime quotients that actually arise.

A version for decompositions along small interfaces is useful. Suppose an isomorphism-equivariant rooted tree decomposition of polynomial size is available with at most a fixed number $a$ of attachment vertices per tree edge. Each graph edge is recorded at its highest containing bag, uniquely defined by connectedness of the bags containing both endpoints. For each node compute, for every ordering of its parent interface, a canonical copy of the descending structure with the interface marked in that order. A bag now carries its own edges, its ordered parent interface, and for every ordered tuple of distinct vertices of length at most $a$ the multiset of child codes at that tuple. A child contributes once for **each** ordering of its interface, using the code for that order. Empty tuples may also occur. Require the coordinate condition of Corollary 3 on these enriched bags, extending the encoding from edge pairs to bounded-length tuples by Theorem 2.

Canonize each such bag. At each child attachment set take the tuple in increasing canonical order, and glue the sorted child records for that tuple at their marked vertices. The tree decomposition conditions imply that child interiors are disjoint and have no edge across them. The copy therefore reconstructs the marked object and is independent of all ties. This proves bottom-up canonization at a cost of at most $a!$ states per node. Conversely every bag symmetry preserving the records lifts by choosing bijections between children with equal records at corresponding ordered tuples and using their stored maps. The subgroup fixing the bag acts by permutations of equal branches at each attachment set together with the internal pointwise-interface groups. If tracking the action on the decomposition, quotient by elements acting trivially on all graph vertices by taking the induced generators on the graph. Equivariance ensures all graph automorphisms are represented at the root.

This covers the rooted block-cut representation by using a singleton node for a cut vertex, one bag per block, and a canonical root at the center (choose the cut-vertex endpoint of a central edge). It also applies when a canonical decomposition by separating pairs is supplied with its skeletons and real edges. One may insert a root bag on a central separator, use the skeleton vertex sets as bags and carry the child records on the two possible orientations. In particular reversal of an attachment pair is permitted only when the ordered records allow it. A bound on the number of skeleton vertices by itself does not bound the number of parallel attachments. Multiplicities are represented by the multisets in this construction.

## 4. Exact powers with linear size and high connectivity

The order-bound method has a stronger consequence when an estimate is available on all graphs in the following restricted family. The construction keeps a prescribed order on the copies, so no factorial correction is needed.

**Theorem 4.** For every simple graph $X$ of order $n\ge2$ and every integer $k\ge3$, one can construct in polynomial time in $kn$ an uncolored bipartite modular-prime graph $Y$ satisfying
$$
N=|Y|=k(4n+2)+3,\qquad
\operatorname{Aut}(Y)\cong\operatorname{Aut}(X)^k.
$$
Its parts differ in size by one. Its diameter is three, its minimum degree is at least $\lfloor N/2\rfloor-(n+2)$ and its vertex connectivity is at least $\lfloor N/2\rfloor-2(n+2)$. The input may be disconnected and may have arbitrary twin classes.

**Proof.** Build a bipartite graph $B$ first. In each of $k$ ordered blocks put two hub vertices $a_i,b_i$ and $n$ disjoint paths
$$
x_{i,v}\;-\;s_{i,v}\;-\;t_{i,v}\;-\;y_{i,v}\qquad(v\in V(X)).
$$
Put $a_i$ adjacent to all $x_{i,v}$, and $b_i$ to all $y_{i,v}$. Within a block join $x_{i,u}$ to $y_{i,v}$ for every ordered adjacent pair $(u,v)$ of $X$. Join the hubs into the path
$$
a_1,b_1,a_2,b_2,\ldots,a_k,b_k.
$$
Attach a path with one new vertex at $a_1$ and one with two new vertices at $b_k$. These are all the edges. A bipartition uses $a_i,s_{i,v},y_{i,v}$ on one side and $b_i,x_{i,v},t_{i,v}$ on the other, alternating along the two attached paths. The side sizes are $M=k(2n+1)+1$ and $M+1$.

The hubs are exactly the vertices of maximum degree $n+2$. In fact $x,y$ have degrees at most $n+1$ and all remaining vertices have degree at most two. Among the two endpoints of the induced hub path, only $a_1$ is adjacent to a leaf. Thus all hubs are fixed. Repeatedly deleting leaves removes exactly the two appended paths, because everything else has degree at least two even without them. So both paths are fixed pointwise. The $x$ and $y$ sets per block are recognized by their hub neighbors. Each $x$ has a unique neighbor outside the hubs, $x,y$ sets and appended paths, namely its $s$, and the path through $t$ identifies the matching $y$. The simultaneous permutation of the two endpoint sets preserves exactly the adjacency matrix of $X$. Every such permutation extends independently in each block, proving the required direct product on $B$.

No vertices on one side of $B$ have identical neighborhoods. Hubs are distinguished by degrees and their neighbors in the blocks. The $x$ and $y$ sets are distinguished by hub neighbors and their private path neighbors. Internal $s,t$ vertices have no hub neighbor and are distinguished by their neighbors of type $x,y$. The appended leaves have different neighbors and the internal vertex of the longer appended path is distinguished by its leaf neighbor.

Let $Y$ be the bipartite complement of $B$, reversing only the cross pairs. The degree lower bound follows immediately. After deleting fewer than $M-2(n+2)$ vertices, any two surviving vertices in one side still have a common surviving neighbor by counting their excluded vertices opposite them. At least one crossing edge survives, so the graph remains connected. Originally two nonadjacent opposite vertices are at distance three by first stepping to a neighbor and using the same-side bound, and such pairs exist. The unequal part sizes and connectivity make the parts intrinsic, hence $\operatorname{Aut}(Y)=\operatorname{Aut}(B)$. The absence of equal neighborhoods in one side persists under complementation. A proper module meeting both sides in a connected bipartite graph would have an outside neighbor, which cannot see all its members. A module within one side consists of vertices of identical neighborhood. Thus $Y$ is modularly prime. $\square$

**Corollary 5.** Fix $0<\epsilon\le1$ and $0<\eta<1$. Suppose there is a total unambiguous polynomial-time upper estimate
$$
|\operatorname{Aut}(Y)|\le U(Y)\le
2^{N^{1-\epsilon}}|\operatorname{Aut}(Y)|
$$
just on modular-prime bipartite graphs of diameter three with parts differing by one and vertex connectivity at least $\lfloor N/2\rfloor-N^\eta$. Then unrestricted graph automorphism tables and least-isomorphism search with a distinguished failure output are in total $\mathsf{FUP}$, and $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.

**Proof.** Choose an integer $k\ge3$ ensuring $N^{1-\epsilon}<k$ and $2(n+2)\le N^\eta$. For fixed rational parameters one can take $k$ of order
$$
\max\{1,n^{1/\epsilon-1},n^{1/\eta-1}\}
$$
with a sufficiently large constant, since $4kn\le N\le6kn$ here. For arbitrary fixed positive parameters use smaller positive rational constants. This is a polynomial construction. Guess a valid subgroup table of $H\le\operatorname{Aut}(X)$ and use the unique computation of $U(Y)$ to test
$$
2^k |H|^k> U(Y).
$$
The full group passes and every proper subgroup fails. Apply this on the paired connected construction in Section 1 for comparisons and transporter recovery. It can be made uncolored by making both input graphs connected by complementation when both are disconnected, handling a mismatch directly. $\square$

For a general time bound $t$ and defect at most $2^{N/\psi(N)}$ with positive nondecreasing $\psi$, the same single-call recovery costs $t(N)+\operatorname{poly}(N)$ whenever $\psi(4kn)>6n$ and any required connectivity condition holds. This is a sufficient scaling rule. A particular estimator could be much better than its displayed worst-case guarantee.

