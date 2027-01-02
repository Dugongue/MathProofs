# Certifying graph symmetry with orbits of partial maps

A partial isomorphism can have exponentially many translates even at one level of a comparison. We charge for the number of orbits of surviving partial maps. The maps are **unordered sets of pairs**. Ordering the pairs would sometimes introduce a factorial cost. The main step is to recover the orbits, transporters and stabilizers at the next level without a general set transporter algorithm.

Fix a polynomial budget $B(n)\ge1$ in the original vertex count. Graphs may have vertex colors. A graph meets the condition below when the test in §3 succeeds with its true automorphism group. There are no generators, orders or proposed decompositions in the input.

**Theorem.** The following languages belong to $\mathsf{UP}$.

1. Graphs meeting the condition.
2. Pairs of isomorphic graphs with the condition required on the source.
3. Pairs meeting the condition on both sides with either specified comparison result, including a negative result.

With both sides certified, the same unique record supplies the exact number of isomorphisms, their full coset when nonempty and the least isomorphism. The permitted levels of the test can grow all the way to the number of vertices. Optional tests in §5 allow the method to be combined with the earlier [Sylow test](../UniqueComparison/Graphs.md) and [bounded-degree exclusions](../UniqueComparison/Coverage.md) without competing certificates. The theorem gives a sufficient condition. We do not prove that every graph meets it for some common polynomial budget.

## 1. The partial maps that survive

Let $X,Y$ have the same vertex count. Use supplied subgroups $H\le\operatorname{Aut}(X)$ and $K\le\operatorname{Aut}(Y)$ for the moment. A state is a partial bijection $f$ preserving colors, adjacency and nonadjacency on its domain. Its size is the number of pairs. The group $J=H\times K$ acts by $f\mapsto kfh^{-1}$ for $(h,k)\in J$. All these objects have ordinary finite permutation representations, for example on the disjoint union of both vertex sets with its induced action on ordered source-target pairs.

Start with the empty state. To raise the top level from $d-1$ to $d$, adjoin every state of size $d$ all of whose one-pair deletions are present. Then repeat both deletions below until stable.

* Delete a state if one of its one-pair deletions is absent.
* For a state $f$ of size less than $d$, make a bipartite graph on the unused source and target vertices. Join $u$ to $v$ exactly when $f\cup\{(u,v)\}$ is present. Delete $f$ if this graph has no perfect matching.

Use simultaneous rounds of deletion. Every step is invariant under $J$. At the end all restrictions of every actual isomorphism of size at most $d$ are present. Indeed an actual extension gives the required perfect matching, and induction covers both augmentation and deletion. Once the top level reaches the vertex count, every survivor extends to an isomorphism. Starting with it, take an edge of a perfect matching at each successive level until the state is total.

At the stable end of each level require at most $B(n)$ orbits in total across the levels retained, where $n$ is the original problem size even for a smaller residual graph. A level exceeding the limit is an overflow. The following lemma is what allows the limit to be applied **after** the deletions.

## 2. Lifting through a marked pair

**Lemma.** Given generators for $H,K$, the process through success or first overflow takes polynomial time. At each retained level one obtains a representative and generators of its stabilizer per orbit, and can recognize a concrete surviving state and transport it to its representative in polynomial time.

We use the ordinary polynomial-time operations on generated permutation groups, as in [the canonical group tables](../UniqueComparison/Graphs.md). These include point stabilizers, membership, and shortening generating lists. Orbits and transporters of a single ordered pair can also be obtained by following the generators on the at most $n^2$ pairs and recording paths. For a stabilizer in this small action, the differences between a path followed by a generator and the recorded path to the new point generate the stabilizer by telescoping.

At level zero the stabilizer is $J$. Suppose the data through the previous stable level are available. For each representative $A$ of size $d-1$ consider the states $C=A\cup\{e\}$ with new pair $e$. Regard $e$ as marked. Up to $J$ the marked objects are classified first by $A$, then by the orbit of $e$ under $J_A$, the setwise stabilizer of $A$. Each marked stabilizer is the subgroup of $J_A$ fixing the new pair, a point stabilizer in the small action. Keep only extensions satisfying the state conditions and having every one-pair deletion present. The latter test uses the preceding levels. There are at most $B(n)n^2$ candidate marked representatives before this filtering.

For each retained marked representative $(C,e)$, change the mark to each $f\in C$ in turn. Normalize $C\setminus\{f\}$ by the preceding data, transport $f$ along that normalization and use the resulting parent's stabilizer to bring the new pair to its marked representative. This gives an edge from $(C,e)$ to the normalized marked object, labeled by a concrete element of $J$ transporting the underlying state. Include reverse edges with inverse labels.

Connected components give exactly the orbits of the underlying unmarked states. In fact, if $gC=C'$ for two representatives $(C,e),(C',e')$, change the mark in the first to $g^{-1}e'$. The normalization must arrive at $(C',e')$ by uniqueness of marked representatives. If its label is $a$, then $ga^{-1}$ belongs to the marked stabilizer at the destination. Thus the edges and marked stabilizers generate all transports. In particular, choose a root per component and transports $t_i$ from the root to its marked vertices along a spanning tree, with $t_{\rm root}=1$. The unmarked stabilizer at the root is generated by

$$
 t_j^{-1}a t_i \quad\text{for edges }i\xrightarrow{a}j,
 \qquad t_i^{-1}J_{(C_i,e_i)}t_i \quad\text{for vertices }i.
$$

These elements all fix the root's underlying state. Conversely any transport returning to that state factors by the preceding argument, and inserting the tree transports and their inverses proves generation.

To recognize an arbitrary concrete state of the new size, mark just **one** of its pairs by a fixed rule. Normalize the parent, then the pair, look up the marked representative and transport along its component tree to the root. Missing records imply rejection. There is only one recursive parent call per level. Testing all deletions during construction uses separate calls to this already constructed recognition procedure. Recognition itself never branches over choices of deleted pairs.

Now each round of §1 can be run on representatives. Recognize one-pair deletions and extensions, checking current orbit activity at the destination. During deletion rounds keep the original normalization tables for the level and its parents, with separate activity flags. Thus even when a parent is deleted the tables still locate its former children. At the end a surviving state has every deletion surviving, so the same one-parent normalizations remain available. The stabilizer of a retained state is unchanged. The number of deletion rounds is at most one more than the number of candidate and old orbits. Bipartite matching and the preceding group operations are polynomial, and generator lists are shortened after each stage. This proves the lemma.

## 3. The self-comparison condition and its certificate

Pinning one vertex means deleting it and adjoining one extra color bit to each remaining vertex, recording adjacency to the deleted vertex. At successive pins retain all earlier color information. The pointwise stabilizer of the deleted vertices acts faithfully on the residual graph and is exactly its automorphism group if we started with the full group. Indeed a color-preserving residual automorphism extends by the identity on all deleted vertices.

For the basic condition start with $X$ and its true group. At each nonempty residual graph $Z$ with current group $H$, run §1 on $(Z,Z)$ with $H\times H$. After each stable level within budget, call $u$ resolved if the surviving one-pair states satisfy

$$
\{v\mid \{(u,v)\}\text{ survives}\}=Hu.
$$

At the first level with any resolved vertex choose the least such vertex, pin it, pass to its stabilizer and restart §1 on the residual graph. Failure is overflow before resolving a vertex, or reaching the final level without resolving one. The condition is success down to the empty graph. The rule can use the input labeling. If an invariant domain is desired one can instead fix an invariant ordering of resolved orbits whenever such an ordering is available, choosing any least labeled member of the first orbit. Only a deterministic rule is needed below.

Guess just the canonical stabilizer-chain table of a subgroup of $\operatorname{Aut}(X)$. Verify the generators on $X$, reconstruct the table and check equality as in [Unique comparison, introduction](../UniqueComparison/Graphs.md). Use fixed encodings and unique padding. Run the described procedure on this proposed group. Whenever a vertex is resolved, its proposed orbit equals the true orbit, even if the subgroup has not yet been proved full. The proposed orbit lies inside the true orbit, and the true orbit lies inside the surviving images by §1. At the bottom the stabilizer is trivial. Ascending one step, equality of the point stabilizers and of the orbit sizes gives equality of group orders by orbit-stabilizer, and inclusion gives equality of groups. Thus the original table was necessarily the true table. Every successful proposal follows the defining procedure with the true group. There is exactly one accepting word when the condition holds and none otherwise.

A useful variant fixes the next pivot by a deterministic rule before starting the levels. In this variant every vertex need not be tested for resolution at each level. Another permits a direct pin whenever a proposed orbit fills a whole current color class. The same inclusions prove validity for each fixed rule.

To test a positive comparison to an arbitrary target, include one actual comparison $g$ and check that it is the least map among $gH_0$, where $H_0$ is the certified original source group. Least representatives are computed by stabilizer chains as in [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md). Since the comparison set, when nonempty, is this single coset, there is exactly one accepted extension.

## 4. Transport without guessing a map

For an input pair with both groups certified, follow the source pivots of §3. Use the true target group, updating it by stabilizers as target vertices are pinned. The target pins need not be the pivots of its own certificate.

Suppose the next source pivot $u$ was resolved at level $d$. Run the cross-comparison process through level $d$ with the two current groups. Reject on overflow or if no image of $u$ survives. Otherwise choose the least surviving image $v$ and pin $u,v$ respectively. Reject mismatched colors and finally check the assembled bijection on the original graphs.

To prove correctness, suppose the current graphs admit an isomorphism $g$. It conjugates the full current groups. Sending each cross-state $f$ to $g^{-1}f$ identifies the cross-level process with the source self-comparison at every level, including all deletion rounds and the orbit counts. Thus there is no overflow. For every surviving image $v$ the vertex $g^{-1}v$ belongs to $Hu$ by resolution. For some $h\in H$ we therefore have $ghu=v$, so pinning even the first surviving image preserves the existence of a comparison. This proves success on positives by induction. The final check ensures rejection on negatives.

The only nondeterministic data here are the two canonical group tables. A successful comparison supplies one map, and the source table supplies the rest of the coset and its size. For a negative comparison return the empty set and count zero. This proves the theorem. The same argument permits deterministic polynomially adaptive requests for these data. Conjoin either prescribed output with the condition that both graphs of every request on the true path satisfy the test. The first incorrect answer is impossible, and a first out-of-domain graph has no valid table. Hence there is at most one accepting transcript.

## 5. Combining tests on a single table

The self-comparison test can use several methods in a fixed priority order on the **same** proposed table. No certificate for a choice of method is needed. Here are two options, applied anew at each residual graph.

1. First try the unconditional prime-by-prime normalizer verification in [Unique comparison, §4](../UniqueComparison/Graphs.md) at a fixed parameter. If successful, end this branch with a certified full residual group. For a two-sided request also apply the same test to the target's current group at this point. If the target test fails, there can be no isomorphism since the source and target groups are full and the bounds are invariant under transport. Otherwise use the Sylow $2$-subgroup tree comparison there in §6 to finish the residual comparison.
2. Before running the levels, try to resolve a vertex by [the degree-bounded permutation equations](../UniqueComparison/Coverage.md) over $\mathbb F_2$ at a fixed degree. For this option use the test pinning each outside image separately. Choose the least vertex whose every outside image has a refutation. An actual automorphism rules out a refutation of its image, proving orbit equality. In the cross-comparison test the possible target images individually by the same degree bound. Under any actual comparison, relabeling target rows identifies these systems with the source systems and preserves the degree test. Thus any image without a refutation extends to a true comparison whenever one exists, just as in §4.

In both cases, an early full-group verification or a resolved pivot gives the same ascending argument. The resulting domain contains the basic one if the additional tests are used only as fallbacks when the basic process cannot resolve a vertex at that step. On this fallback convention the source certificate determines the branch used in the cross-comparison. The procedure does not use closure of $\mathsf{UP}$ under arbitrary unions.

## 6. Size of the quotient

Fix $r\ge2$. Take $M$ disjoint cliques of size $r$ in one color and an arbitrary graph on $k$ vertices in another color, with no edges between the parts. Write $n=Mr+k$ and suppose $(k+1)^k\le (n+1)^a$ for a fixed $a$. Number the cliques first in consecutive blocks. The acting group on the first part contains every permutation of cliques and every independent permutation within a clique.

In a partial self-isomorphism the nonempty pieces of the source cliques map to pieces in distinct target cliques, since adjacency means belonging to the same clique within the first part. Under independent source and target actions these matches are determined up to orbit by the number of pieces of each size $1,\ldots,r$. This gives at most $(M+1)^r$ possibilities across all levels. The other part has at most $(k+1)^k$ partial maps even with no symmetries, by recording an image or omission at each vertex. Thus one can retain even the full depth at the initial comparison within a polynomial orbit budget, although just the total maps already number at least $(r!)^M M!$.

Under the basic pivot rule, vertices of the first part are resolved at level one as long as the earliest unfinished clique is the only partially deleted one. Indeed its remainder, if present, is distinguished by the color bit from a previous pin and is transitive. The untouched cliques together are transitive. The ordering therefore preserves this property. Even if all levels were constructed at these steps, the same bound up to a constant factor holds by treating the single distinguished remainder separately. After removal of the first part the second part alone fits the original polynomial budget down to the last pin. This is an example of the size accounting, with no claim that other methods fail on these graphs.

## 7. Reciprocal witnesses

For clarity take the basic rule and $B(n)\ge n+1$. Each language in the theorem can be given a symmetric loop-free polynomial-time witness relation of degree one on its members and zero elsewhere. Thus its unique witness function is a fixed-point-free involution on the accepted language.

Here are the encodings needed for [the reciprocal extension theorem](../IsomorphismClassMap/Witnesses.md). Use colored graphs with self-delimiting canonical encodings. For a payload of length $m$ take an edgeless graph on $2m+2$ vertices with colors numbered by the labels, interchanging colors in consecutive pairs $(2i-1,2i)$ according to the bits for $1\le i\le m$. Every color is unique. At each residual stage the first level contains at most $n$ singleton states and the empty state, and every vertex is resolved. This remains true with arbitrary edges. Use this graph alone for the recognition language, a pair of identical copies for either positive comparison language, and the same pair with the last two vertices joined in just the second graph for the negative comparison language. The payload is uniquely recoverable and the ranges are decidable by checking these rules.

On this easy range replace the verifier by one accepting a single fixed word. The reciprocal construction cited above now has degree one at every accepted vertex, including the easy ones, and degree zero elsewhere. The reciprocal edge represents the unique certificate. The actual map count comes separately from the certified group.
