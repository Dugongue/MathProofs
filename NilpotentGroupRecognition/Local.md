# Local permutation groups on trees of orbits

A large local permutation group can be inexpensive if fixing a few directions leaves a group with bounded nonabelian composition factors. The choices of directions need only be counted along a path. They can be different at every node.

We give two applications to the full automorphism group of a finite vertex-colored graph. One gives unique tables on a nilpotence promise. The other recognizes a language in $\mathsf{UP}$ and rejects **every** graph with nonnilpotent automorphism group. Its sufficient condition concerns the actions after pinning. Neither assertion requires a bound on the number of orbits of a given size or on the dimensions of all elementary abelian quotients. Both have other structural hypotheses.

## Transport on a balanced tree

A rooted tree is balanced here if siblings have equal numbers of descendant leaves. Trees are explicit. A group on a tree acts by root-preserving automorphisms. We may keep the group on a larger domain and use the given action, including an action with kernel.

For a fixed $d$ let $\mu_d(J)$ be the product of the orders of nonabelian composition factors of $J$ of order greater than $d$, with multiplicity. It is multiplicative in extensions and nonincreasing on subgroups and quotients. For the subgroup assertion intersect a composition series with the subgroup. The sections embed in the old factors. A subgroup of a cyclic factor contributes nothing, and the contribution from any other section is at most the order of its original factor.

**Tree lemma.** Let $E$ act on a balanced source tree. At each internal node $v$ the action of $E_v$ on its children is contained in a given group $A_v$ with a given subgroup $B_v$. For every path from the root to a leaf suppose

$$
  \prod_{v\text{ internal on the path}}
       [A_v:B_v]\,\mu_d(B_v) \le M.
$$

Given a subgroup $L\le E$ and a tree isomorphism $f$ to a target tree, the elements of $fL$ transporting prescribed leaf colors can be found as an empty set or a coset in time polynomial in the input size and $M$, for fixed $d$. The same holds when the actions are induced on these trees by the maps of the original domains. No compatibility of the $B_v$ across nodes is required.

For example, a bound $m^a$ on the local factor at every node with $m$ children costs at most the number of leaves to power $a$. A further polynomial factor is affordable at the root.

### Proof

Use the primitive group bound in [Lemma 2 on string transport](../LocalCosetTransport/Strings.md). For a primitive permutation group $P$ of degree $r\ge 2$,

$$
                  |P|\le r^k\mu_d(P)
$$

with $k$ depending only on $d$. Indeed the product of the abelian factor orders is polynomial by [Guralnick, Maróti and Pyber, Corollary 6.7](https://arxiv.org/abs/1603.00187), and the composition length is logarithmic by [Glasby, Praeger, Rosa and Verret, Theorem 1.3](https://arxiv.org/abs/1712.05520). This bounds the contribution from the remaining factors of order at most $d$.

At a node $v$ the current subgroup $J$ on the original domain fixes $v$ and the current representative $g$ specifies its target. For a leaf compare the colors. Otherwise let $\rho$ be the action of $J$ on the $m$ children. Traverse the orbit of the coset $B_v$ under left multiplication by $\rho(J)$ on $A_v/B_v$. Equality of cosets is tested by membership in $B_v$. The traversal gives representatives in $J$ and Schreier generators of

$$
               J'=\{h\in J\mid \rho(h)\in B_v\}.
$$

There are at most $[A_v:B_v]$ representatives. Treat each coset $g h J'$ separately. This restriction is entirely on the source. It makes no assumption on the target subgroup at $g(v)$.

Within a branch use the [Luks recursion](https://ix.cs.uoregon.edu/~luks/iso.pdf) on invariant sets of children, called windows. For a window require color agreement on the union of the descendant leaves of its children. Keep subgroups on the original domain.

* On an intransitive window process the orbits successively, shrinking the candidate coset each time.
* On a transitive window of size greater than one take a maximal proper block system, allowing singletons. The action on the $r$ blocks is primitive. Enumerate its elements with lifts, and on each coset of its kernel process the blocks successively.
* On a singleton window the current subgroup fixes its child. Enter the solver at that child with the entire remaining coset. This is the only transition down a tree edge.

Each window is invariant under the corresponding source subgroup. Any two successes differ on the right by an element preserving the source colors on the specified leaf set, and every such element of the subgroup preserves success. Thus the entire answer to a window or node is empty or a coset. At each merger keep one successful representative $h_0$, the source subgroups of all successes, and the ratios $h_0^{-1}h_i$ to the other representatives. These generate exactly the required subgroup since they lie in it and recover all successes. This applies also to the merger over $J/J'$, even when $J'$ is not normal.

For the count, within one branch charge a window of size $t$ and current child image $Q$ the weight

$$
                             t^{k+1}\mu_d(Q).
$$

Use the image on all $m$ children of $v$, even for a smaller window. Intransitive calls fit by summing the powers of their sizes. In the transitive case let $R$ be the kernel in $Q$ of the block action $P$. The total child charge is at most

$$
       |P|\,r\,(t/r)^{k+1}\mu_d(R)
          \le t^{k+1}\mu_d(Q).
$$

The sizes strictly decrease within a branch. Hence one entry at $v$ makes at most

$$
                     m^{k+1}[A_v:B_v]\,\mu_d(B_v)
$$

entries at its children in total. The number of internal window calls has at most an extra factor $m+1$. Each enumerated block permutation costs at least one block call if no early exit is used. The bounds on entries multiply along paths, taking the maximum over children after counting their total entries. The product of the $m$ on every path equals the initial leaf count by balance. Thus the number of entries at any depth is at most $M$ times the initial leaf count to power $k+1$. The depth is bounded by the explicit tree size.

All other work per visit or enumerated coset is polynomial. One can coarsen equality to a maximal proper block system by repeatedly trying a pair identification and closing under the generators and equivalence, accepting a proper coarsening whenever possible. Use [the permutation group algorithms of Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for stabilizers, membership and shortening generating lists. Action kernels can also be obtained by stabilizing the image points successively on a disjoint copy of that action. These operations retain the kernels on the original domain. This proves the lemma.

## Graph data

Fix integers $b\ge 2$, $a\ge 1$, $\ell\ge 1$. We use $d=b!$. The graph $X$ has $n\ge 2$ vertices and the supplied group $H\le\operatorname{Aut}(X)$ is nilpotent. We describe an admissibility test on this side alone. All rules for auxiliary labels below are fixed deterministic polynomial-time rules, invariant under graph isomorphisms conjugating the supplied groups. Labels have a common total order. One can ignore extra pin colors in auxiliary labels while retaining the underlying colors. All colors, including all pins, are tested on the final maps.

We recall the tree of [Theorem 2 on local normalizers](../IsomorphismWithFewWitnesses/Nilpotent.md). Start a tree at each orbit of $H$. At a nonsingleton node $T$ take the transitive action $A$ of the setwise stabilizer on $T$. Let $p$ be the smallest prime dividing $|T|$ and $P$ its Sylow $p$-subgroup in $A$. Use the orbits of the characteristic subgroup

$$
                      D=A_{p'}\Phi(P)
$$

as children, where $A_{p'}$ is the product of the remaining Sylow subgroups. For $x\in T$, $D A_x$ is proper. Otherwise the projection of $A_x$ to $P$ would generate modulo $\Phi(P)$ and thus be all of $P$, contrary to $p\mid [A:A_x]$. The group $A/D$ is elementary abelian, so the children form a regular translation space for $A/(D A_x)$. Child stabilizers are transitive within children since they contain $D$. The tree is balanced. All these operations, including coordinates for this translation space, are polynomial as detailed in the cited theorem.

A map conjugating the groups acts affinely on corresponding children, since it conjugates regular translations. At such a node write $V=\mathbb F_p^e$ for child coordinates and $m=p^e$. Take auxiliary labels of ordered pairs of children. These are invariant under all simultaneous translations, by the action of the source stabilizer. Thus they have the form $c(y-x)$ for a table $c$ on $V$. Examples are counts of edges between the two children and histograms of the numbers of walks between their vertices with prescribed internal colors. One can use a tuple of such labels. Under a genuine conjugating map the linear part transports $c$.

## Anchors and projected lines

Here is a polynomial rule for constructing a local coset of affine maps. It can retain groups of superpolynomial order.

Choose up to $\ell$ vectors $\alpha=(\alpha_1,\ldots,\alpha_j)$ as anchors. For each $u\in V$ form a label from $c(u)$ and the $c(u-\alpha_i)$, using a fixed rule. For example one may order equalities of two entries ahead of inequalities and then use the entries themselves. Start with $W_0=0$. Given $W_i\ne V$, take the least label attained outside $W_i$. Project all vectors outside $W_i$ with that label to $V/W_i$ and let $\mathcal L_i$ be the set of lines they span individually. Define $W_{i+1}/W_i$ as the span of these lines. Write $s_i=|\mathcal L_i|$. Call the anchors successful if

$$
                          \prod_{i:s_i>b} s_i! \le m^a .
$$

The flag increases strictly. Try all permitted tuples, including the empty tuple. A successful node is one with a successful tuple. This property is invariant under linear transport of $c$.

At a successful node take **all** affine maps whose linear parts transport $c$. We now show how to obtain this coset and a small-index subgroup of the source action. Choose just one successful source tuple and try every target tuple of the same length. For corresponding flags require equal dimensions, selected labels and line counts. First find all linear maps preserving the flags and taking each selected line set to its counterpart in the corresponding quotient.

On a quotient of dimension $h$ enumerate the bijections on the $s_i$ lines. There are at most $\max(b!,m^a)$ to try. Choose a basis from the source lines. Try the nonzero scalar choices on their prescribed images, at most $p^h\le m$ trials. Check invertibility and all prescribed line images. This gives the exact quotient list. Work with bases adapted to the flags. Lift quotient maps by block diagonal maps and allow all matrices inducing identity on every step and preserving the flag. The latter group is generated by elementary shears between the appropriate blocks. One choice per step gives a representative. Independent source quotient generators and the shears give the source group $F$ of this preliminary coset. The steps are never enumerated jointly.

The subgroup $F_0\le F$ fixing individually all lines in the sets with $s_i>b$ has index at most $m^a$. It is obtained by point stabilizers in the induced actions. Its image on the remaining line sets lies in a product of groups of order at most $b!$. The kernel on all line sets induces a diagonal group in a basis from the selected lines on each quotient. The kernel on all quotients is unitriangular. Hence $\mu_d(F_0)=1$.

Impose the original table $c$ and the anchor images by the tree lemma on one level on $V$, with group $F$ and subgroup $F_0$. Mark each vector by the list of anchor positions it occupies as well as its table entry. Merging over all target tuples gives precisely the full linear transporter of $c$. Indeed each actual linear transporter induces one of the flags tried, and the final test is exact. Add arbitrary translations.

On the source, let $A_v$ be the resulting affine group. The linear parts fixing the chosen anchor tuple have index at most $m^\ell$ in the linear group and are contained in $F$ for the source flag. Further requiring individual fixation of the large line sets costs at most $m^a$. With all translations included this gives $B_v$ with

$$
               [A_v:B_v]\le m^{a+\ell},
               \qquad \mu_d(B_v)=1 .
$$

Generators are obtained by the stated point stabilizations on the linear parts and adding translations. No preferred tuple need be respected by the full group.

At a node without successful anchors use the full affine group, $B_v=1$, and charge its order as an exceptional factor. Require corresponding nodes to have the same success status, and the same $p,e$. This fallback is independent of the choice of coordinates. The rules for maps between nodes compose and invert.

## Comparing many orbits of one type

Use the coarse vertex color and orbit size, then refine by orbit tree type. Two trees have the same type when they admit a tree map following the local rules just given. This can be tested bottom up, considering all pairs of nodes at equal remaining heights, including pairs on the same side. All siblings have the same subtree type by transitivity of their parent's stabilizer. Thus once the child types match, every allowed child permutation lifts. Choose a reference identification for each child tree with a model of its type. Lift child permutations by these identifications, and include independent automorphism groups of the child trees. This gives a representative and generators for all allowed maps. Use the union of the two sides for type comparisons. Computing the types within a single side gives the same partition there since the maps compose and invert.

The orbit roots of any one type form a bucket of size $r$. On these roots take a directed graph with named arc colors, allowing a pair to have several colors. Use any fixed polynomial-time invariant rule as above. For example, use the existence of an edge between orbits or a prescribed colored walk between them. Discard every arc color for which some vertex has more than $b$ outgoing arcs of that color. Apply the following rules in order.

1. If all vertices are reachable from a tuple of at most $\ell$ starting vertices in the retained graph, use all isomorphisms of this retained graph. Require the target to satisfy the same reachability condition.
2. Otherwise match only to another such bucket of the same size, allow every bijection, and charge $r!$ as an exceptional factor with trivial subgroup.

For the first rule, we show that the whole transporter can be obtained, with a subgroup of index at most $r^\ell$ having $\mu_d=1$. Choose one covering tuple of distinct starts and try each image tuple. Use directed distance from the tuple. With the starts matched we have a single map on distance zero. Inductively keep all bijections on the vertices reached through distance $i$ matching the tuple and transporting all arcs out of vertices at distance less than $i$. The source group has $\mu_d=1$.

On the current frontier impose the vector of outgoing counts by color, using ordinary string transport with $\mu_d=1$. If successful, attach a separate occurrence of each outgoing arc to its tail. Every remaining map lifts by choosing arbitrary bijections of the corresponding occurrences at each tail in each color. A lift of the representative, lifts of generators and the independent symmetric groups of these fibers give the extended coset. The kernel is a product of symmetric groups of degree at most $b$, so the extended group still has $\mu_d=1$.

Represent every old vertex by itself and every arc occurrence by its head. Impose the binary relation of representing the same vertex on the union of the old vertices and the occurrences, using string transport on ordered pairs. Project to its equivalence classes. These are exactly the vertices reached through distance $i+1$. The surviving maps induce precisely the required bijections there. Indeed they preserve all newly exposed arcs, and every bijection preserving the enlarged structure lifts by sending each arc occurrence to its corresponding occurrence. The new source group is a quotient of a subgroup of the extended group. Iterate through the last frontier, including the arcs out of that frontier. Check that the target is fully reached as well.

All string tests here use [the ordinary string lemma](../LocalCosetTransport/Strings.md), or the one-level case of the tree lemma. Merging the tuple trials yields the entire transporter. On a self-comparison the subgroup fixing the chosen tuple has the claimed index and factor bound. The argument does not require a bound on the number of arc colors.

## Assembly and recognition

Call a side **admissible** if on each path from a bucket root down to an individual vertex the product of the exceptional factors from the two constructions is at most $n^a$. All choices of labels and constants are fixed in this definition. The test is polynomial. Large factorials and orders need only be compared to the cutoff. Even in the exceptional cases generators of symmetric and affine groups are available without listing their elements, by transpositions and by translations and elementary linear operations.

**Comparison theorem.** Given two admissible sides with supplied nilpotent subgroups, a deterministic polynomial-time algorithm computes a coset, possibly empty, consisting of graph isomorphisms and containing every graph isomorphism conjugating the two supplied groups. When both groups are full, the result is the full isomorphism coset.

Match buckets of corresponding type, requiring equal multiplicities. Failure of a necessary type or bucket match gives the empty set. Lift the bucket cosets through the orbit trees by the same model identifications as for sibling subtrees. Allow independent actions inside the orbit trees. We now have a single coset containing every conjugating isomorphism. At an internal orbit node with $m$ children the stabilizer acts inside the indicated affine group. At a bucket root it acts inside the indicated bucket group. Thus on each path the index and factor product in the tree lemma is at most

$$
                          n^a n^{a+\ell}.
$$

Here the nonexceptional contributions use the product of the branching numbers, at most $n$. The trees are balanced because every orbit in a bucket has the same size.

Encode adjacency and both endpoint colors on ordered pairs, including loops. For each ordered pair of buckets graft the second tree below every leaf of the first. Apply the tree lemma to these ordered pairs using the induced maps of the current coset. Stabilizing a node in the first part implies stabilizing the original node there. In the second part it implies stabilizing the first vertex and the original node of the second tree. Hence each child image lies in the stated local group, even for two equal buckets. The path bound is at most the square of the preceding one. Each imposition replaces the current coset by its exact survivors, retaining all kernels. This proves the comparison theorem.

**Corollary on a nilpotence promise.** Suppose the full group $G$ is nilpotent and its action on the unpinned graph is admissible. Then its canonical table has an unambiguous polynomial verifier. Guess a [canonical table](../IsomorphismWithFewWitnesses/Reduction.md) for a nilpotent subgroup $H\le G$, require admissibility, and require that the self-comparison returns exactly $H$. The answer contains $N_G(H)$, which strictly contains $H$ if $H<G$ by the normalizer property in a finite nilpotent group. The full group passes. This includes the earlier local normalizer bound after increasing $a$ if necessary, by using the original colors and charging even all the former factorials and affine orders.

**Corollary without a promise.** Consider the language of graphs with nilpotent full group for which every side of every [two-pin comparison](Recognition.md) made with the true table is admissible with its indicated stabilizer. This language is in $\mathsf{UP}$. In particular no graph with nonnilpotent full group is accepted, regardless of any admissibility failure. Graphs of size at most one can be handled directly.

Guess and check a canonical nilpotent subgroup table $H\le G$. Write $H_i,G_i$ for pointwise stabilizers of the first $i$ vertices. For each $y>i$ outside the $H_{i-1}$-orbit of $i$ and each $z>i$, fix the earlier vertices and compare pins

$$
                         (i,z)\longmapsto (y,i)
$$

with groups $(H_i)_z,(H_i)_y$. Require admissibility of every side and an empty answer to every comparison. For the true table these comparisons are all negative. If $H<G$, take the largest $j$ with $H_j<G_j$ and set $i=j+1$. Then $H_i=G_i$. By orbit-stabilizer some missing $y$ is reached by a member of $G_{i-1}$, and the preimage $z$ of $i$ under that member is greater than $i$. The corresponding two supplied groups are full. Either some admissibility test fails or this particular comparison returns a nonempty coset. Thus no improper table passes. All work after the unique table guess is deterministic.

## Examples

### Many large orbits and many singleton orbits

Take $t\ge 5$ layers indexed by a cycle of length $t$. In each layer take the cube on $\mathbb F_2^t$, subdivide each edge once, and give each subdivider the color of the edge direction $j$. Give the original vertices color zero. Join corresponding vertices of consecutive layers, including corresponding subdividers. In addition to their colors, give all vertices of two consecutive layers distinct layer tags, one tag per layer. Leave the other layers untagged.

The full group is the diagonal translation group. Indeed edges between unequal base colors recover the connected subdivided layers. The tags kill the dihedral action on their cycle. In each layer the direction colors force a map on originals to commute with each basis translation, so it is a translation. Its effect on subdividers is then determined, and the consecutive matchings synchronize all translations.

Each original orbit is regular of dimension $t$, and each direction-$j$ orbit is regular of dimension $t-1$ on the quotient by direction $j$. Both the old factorial bound for the $t-2$ untagged layers and the old affine order bound fail for every fixed exponent as $t$ grows, since $n=t(2^t+t2^{t-1})$.

For the new rules forget layer tags and all pins in the auxiliary data. For original vertices use walks inside a layer through a subdivider of color $i$. For color-$j$ subdividers use walks through an original, a color-$i$ subdivider and an original, with $i\ne j$. On distinct endpoints of the same base color these respective relations give precisely the basis shifts by $i$, modulo direction $j$ in the second case. Use the least such direction as difference label, with all other differences last. The flag thus adds one direction at a time. In the bucket graphs use these walk relations and the corresponding-vertex edges between consecutive layers. Ignore loops. For the full action the orbit buckets of each base color give cycles. For the trivial action the singleton buckets of each base color are connected by the displayed shifts and the cycle edges, with outdegree at most two per color. Use the base colors for the buckets. The tree types within each bucket agree because the auxiliary data ignore layer tags and pins.

Number an original vertex first. Every two-pin subgroup of the full group is then trivial, since the first vertex is fixed on each side. Both corollaries apply, with $b=2$ and $\ell=1$.

### An anchor changes the flag

Let $V=\mathbb F_2^t$ for large $t$ and $u=e_1$. Partition $V$ into pairs $\{v,v+u\}$. For $i=2,\ldots,t$ give both entries of the pair containing $e_i$ the label $i$. On each remaining pair give one entry label zero and the other a label from $2,\ldots,t$, distributing the latter labels as evenly as possible. This defines a difference table $c$.

Every label occurs on exponentially many nonzero vectors. Over $\mathbb F_2$ these give distinct lines, so even the first unanchored step exceeds every fixed polynomial factorial budget in $|V|$. With anchor $u$, order equal entries of $(c(v),c(v-u))$ first. Each equal label pair occurs on just $\{e_i,e_i+u\}$. These pairs span $V$. The first step uses two lines and the subsequent steps one apiece after projection. Thus $b=2$ suffices.

This table can occur in the graph setting. Use a main layer indexed by $V$. For each label add a layer of copies of $V$ and a separate marker layer, each layer with its own color. The marker at $v$ is adjacent just to the main vertex at $v$ and the corresponding copy at $v$. Join the main vertex at $x$ to the copy at $y$ in the label-$i$ layer exactly when $c(y-x)=i$. Add further copy and marker layers in the same manner for the individual relations $y-x=e_j$. Every map on the main layer determines all others by the markers, and the latter relations force the main map to be a translation. All translations work. On every layer read the difference table through the marker identifications with the main layer, using only the label layers for this table. These rules depend only on the named colors and incidences. They can return constant data if the required matchings or labels are ill-defined. The full action has one regular orbit per layer and one orbit per bucket.

### Large groups at repeated nodes

For a local illustration take $V=\mathbb F_2^s\oplus\mathbb F_2^t$ with $t=\lceil s\log_2 s\rceil$. Give the first $s$ basis vectors a common first label. Among vectors with nonzero second component, use successive labels for the last nonzero coordinate in that component, in increasing order. Give the remaining vectors a final label. The first flag step has $s$ lines and costs at most $s!\le |V|$. All later steps have one projected line. The linear group preserving this table contains the symmetric group on the first $s$ basis vectors and the full upper unitriangular group on the last $t$. Its order exceeds every fixed power of $|V|$ for large $s$.

Put this same local rule independently at every internal node of a balanced tree of height two with $|V|$ children per node. The full tree group contains the direct product of $|V|$ copies of the symmetric group of degree $s$ at the lower nodes. For fixed $d$ and large $s$ its $\mu_d$ is at least $(s!/2)^{|V|}$ by subgroup monotonicity. The tree lemma still gives polynomial time in the number of leaves, since a path visits only two internal nodes and both admit the local index bound.
