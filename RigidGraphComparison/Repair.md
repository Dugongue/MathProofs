# Unambiguous comparison from overlapping families of rigid graphs

Consider several graphs whose vertex sets have been independently renamed. Even without a list of which pairs are close or how to match them, a single unambiguous transcript can recover all exact comparison answers under conditions below. We also give a recursive criterion on **one** graph at a time and a separate result allowing missing and duplicated vertices in an approximate comparison.

We use robust asymmetry in the sense of [Feige](https://arxiv.org/abs/1402.1047) and [Goldreich and Wigderson](https://theoretics.episciences.org/9619). For background on recovering consistent maps from pairwise correspondences see [Pachauri, Kondor and Singh](https://proceedings.neurips.cc/paper_files/paper/2013/file/3df1d4b96d8976ff5986393e8767f5b2-Paper.pdf). Here even the existence of a pairwise correspondence within the allowed error is implicit.

## 1. Two measures of discrepancy

Take simple undirected graphs of order $n\ge2$. For a bijection $p:X\to Y$ of vertex sets, let $d(p)$ be the maximum, over $v$, of the number of $w$ with
$$
                X(v,w)\ne Y(p(v),p(w)).
$$
We write the graph symbol for its adjacency matrix, including the zero diagonal. The value is preserved by inversion and subadditive under composition. Let $e(p)$ count disagreeing unordered pairs. Then $2e(p)\le n d(p)$.

Call $X$ robust with parameter $\lambda$ if for every permutation $s$ of its vertices,
$$
                        e(s)\ge\lambda n|\operatorname{supp}s|,
                   \qquad 0<\lambda\le 1 .
$$
Two distinct adjacency rows differ in at least $\lambda n$ positions even outside their two indices. Indeed transposing them gives twice that external difference count. If $d(s)\le a$, the support has size at most $a/(2\lambda)$. At any moved point the disagreement on fixed positions alone is at least $\lambda n-|\operatorname{supp}s|$. Thus
$$
                 a(1+1/(2\lambda))<\lambda n
              \quad\Longrightarrow\quad
              d(s)\le a\ \Longrightarrow\ s=1.                 \tag{1}
$$

## 2. An implicit graph of comparisons

Let $X_1,\ldots,X_m$ have the same order $n$, take integers $b\ge3$, $k\ge0$, and put an edge $ij$ in a graph $H$ of indices if $i\ne j$ and some bijection $X_i\to X_j$ has $d\le k$. Do not supply these edges or maps. Assume each $X_i$ has no nonidentity self-permutation with $d\le bk$. In particular (1) with $a=bk$ suffices.

**Theorem 1.** If $H$ is connected and has no induced cycle longer than $b$, there is an unambiguous polynomial-time procedure recovering $H$, all its edge maps and the complete exact comparison table of the $X_i$, including a map for every positive answer. The conclusions hold more generally if every closed walk reduces to the empty walk by inserting and deleting closed subwalks of length at most $b$.

**Proof.** An edge map is unique, since comparing two induces a self-permutation of discrepancy at most $2k$. Around any closed walk of length at most $b$, the composite is the identity by the self-permutation assumption. This holds around every closed walk by the reduction condition. For the induced-cycle version first split at repetitions, then split each long simple cycle along a chord and apply induction, canceling the two opposite traversals of the chord.

Consequently path composition from index 1 to each $i$ gives a well-defined bijection $f_i:X_1\to X_i$, with $f_1$ the identity. Guess only this list in fixed array format. Form a graph $H_f$ by testing which pairs have $d(f_j\circ f_i^{-1})\le k$. Require connectivity of $H_f$. The true list passes. Any passing list induces the true maps on each edge of $H_f\subseteq H$, so along paths in $H_f$ it is forced everywhere. Thus $H_f=H$ on the unique transcript. Every exact comparison between different inputs gives an edge, hence is necessarily the implied map. Test the matrices under the implied maps to recover all exact answers. $\square$

Neither root choice nor path choice is guessed. Although the list uses index 1 for normalization, its maps $f_j\circ f_i^{-1}$ are intrinsic, also under reordering of the inputs.

**A variant without a promise on cycles.** Compute any invariant supergraph $H_0$ of $H$, for example using the necessary bound $\big||E(X_i)|-|E(X_j)|\big|\le nk/2$. Keep the self-permutation assumption. Ask that $H$ be connected and that the endpoints of every edge of $H_0$ have distance at most $b-1$ in $H$. Also require that the edge maps of $H$ have identity composition on every closed walk. The last condition is automatic under Theorem 1's cycle hypothesis.

This whole condition on $H$ has a unique accepting transcript if true and none otherwise. Guess the same normalized list. Check connectivity and the distance condition on $H_f$. For any edge of $H$, use the path of length at most $b-1$ in $H_f$ between its endpoints. The path map and the edge map coincide by the short closed walk test. Hence $H=H_f$ and all true edge maps are induced by the list, proving identity on every closed walk. Conversely identity on all closed walks gives the list by paths. Connectivity forces uniqueness. This works even with unbounded diameter if $H_0$ is sufficiently selective.

For an ordinary language version one can replace the self-permutation promise by the following polynomial-time sufficient test with rational $\lambda$ satisfying (1). Use a doubly stochastic matrix $P$ and nonnegative variables $Q_{ij,ab}$ for $i<j$, with $Q_{ij,aa}=0$ and respective marginals $P_{ia}$ and $P_{jb}$ on the first and second images. Require that the minimum of
$$
        \sum_{i<j}\ \sum_{a,b : \ X(i,j)\ne X(a,b)} Q_{ij,ab}
                   -\lambda n\sum_i(1-P_{ii})
$$
be nonnegative. This is a rational linear program of polynomial length. Every permutation gives a feasible point and pair indicators with objective $e(s)-\lambda n|\operatorname{supp}s|$, as required. Additional valid linear constraints can strengthen the sufficient test. It need not certify every robust graph. With this test and the variant on $H_0$, recognition of the list domain and either exact comparison answer within that domain are ordinary $\mathsf{UP}$ languages.

## 3. Recursive canonical labeling of individual graphs

We state the criterion on finite sets with a color on every ordered pair, including the diagonal, using a fixed ordered alphabet or explicitly encoded ordered colors. This includes ordinary graphs. Fix an invariant polynomial-time rule with the following alternatives at each structure.

* At a leaf require ordinary directed color refinement to be discrete, starting from the diagonal colors. Sort each round's signatures lexicographically, using incoming and outgoing counts by color and previous class. The resulting intrinsic order labels the vertices.
* Otherwise the rule gives an unordered partition into $m\ge2$ blocks of the same size $n\ge2$ and on each block an auxiliary simple graph. These must be transported by every isomorphism of the structure. For instance one can take a symmetric relation on each block. Require Theorem 1 on that family with parameters specified by the rule.

At a partition node obtain the maps of Theorem 1. Use any fixed input order to number the blocks for this calculation. Write $C$ for the ordered-pair colors and regard $a,b$ as vertices of the first block. Define a structure on these coordinates by the colors
$$
                   D(a,b)=
              \{\!\{ C(f_i(a),f_j(b)):1\le i,j\le m\}\!\}.
$$
Sort these multisets with multiplicity. Recursively label $D$, obtaining an ordered list $a_1,\ldots,a_n$. Define another structure on the block names by the colors
$$
                B(i,j)=\big(C(f_i(a_s),f_j(a_t))\big)_{s,t=1}^n
$$
in the fixed matrix order. Recursively label $B$. Require that both recursive calls satisfy the criterion. Order the original vertices by block order and then coordinate order within the block. The rule may use equality and order of the colors after replacing them by their ranks among the distinct colors present at that node. In comparing final labeled structures retain the original colors exactly.

**Theorem 2.** Structures satisfying this recursive criterion are rigid and admit unambiguous polynomial-time canonical labeling on the promise. In particular rigid nonisomorphism on the class has a promise $\mathsf{UP}$ verifier.

**Proof.** An isomorphism permutes the blocks and transports the auxiliary graphs. By uniqueness of their implied maps, in the two systems of coordinates it acts by a **single** coordinate permutation in every block. This follows by transporting each pairwise map and using path composition. The permutation therefore transports $D$ to its counterpart. Induction on size makes the coordinate order intrinsic. Then the block permutation carries $B$ to its counterpart. A second use of induction makes the block order intrinsic. Thus every isomorphism preserves the computed order, proving rigidity. Equality of the final colored ordered structures is equivalent to isomorphism.

Use unique transcripts in a fixed traversal order, with no guessed order of blocks. At a split of size $mn$ the two recursive sizes are $m,n$, with sum at most $mn$, and each is at most half the parent size. The depth is logarithmic and total size at each depth is bounded by the initial size. Using rank replacement as specified, all newly formed colors have polynomial bit lengths before replacement. Thus even with unbounded recursion depth the transcript and deterministic work are polynomial. $\square$

Using the recognition version in Section 2 at every node gives an ordinary $\mathsf{UP}$ domain and ordinary $\mathsf{UP}$ languages for either answer restricted to it. Indeed a successful parent transcript uniquely determines both recursive structures in order. No assumption on acceptance outside a promise is needed in that variant.

## 4. A family with long chains and equal degrees

We exhibit families satisfying Theorem 1 in which endpoints differ on $\Omega(n^2)$ unordered pairs under **every** bijection. Ordinary color refinement sees only one class in every graph. We also give uncolored regular graphs realizing the recursion of Theorem 2.

Let $h$ be large and even, $n=3h$, $\lambda=1/512$. Partition the vertices into $h$ triples. Between every pair of triples choose independently a uniformly random perfect matching. Put no edges within a triple. Fix
$$
                  r=\lfloor\lambda^2 n/100\rfloor
$$
edge-disjoint perfect matchings on the $h$ triple indices. They exist by pairing one distinguished index with $a$ and pairing the remaining residues as $a+i,a-i$ modulo $h-1$, for successive residues $a$ and $1\le i\le(h-2)/2$. At step $j$ change the matching for each pair in the $j$th index matching by postcomposing on a specified side with a fixed 3-cycle of that triple. This gives $r+1$ graphs $X_0,\ldots,X_r$ of degree $h-1$. Each individually has the same random law. The identity between steps $i,j$ has exactly $2|i-j|$ errors at **each** vertex.

Here is an existence proof of simultaneous robustness. Fix a permutation moving $s>0$ points. At least $s(n-2)/2$ unordered pairs are moved as pairs, since at most $s/2$ pairs meeting the support are fixed. Discard those within one triple or mapped within one triple, losing at most $4s$ pairs. Each remaining comparison involves at most two independent matching choices, indexed by the unordered triple pairs. Each matching choice appears in at most 18 comparisons, nine at each end. Greedily selecting comparisons with disjoint random variables therefore gives at least $sn/100$ independent comparisons for large $n$. Two distinct positions within the same random matching disagree with probability at least $1/3$. If they share an endpoint it is $2/3$, and otherwise it is $2/3-2/6=1/3$. For two independent matching choices it is $4/9$. The expected number of selected disagreements is at least $sn/300$. By the multiplicative Chernoff bound the probability of fewer than $\lambda sn$ disagreements is at most $\exp(-c sn)$ for an absolute $c>0$. Summing over at most $n^s$ permutations for each $s$ and over the $r+1$ graphs gives a probability tending to zero.

Also each pair in different triples has a common neighbor in some third triple simultaneously in every graph with probability tending to one. The choices at each of the $h-2$ third triples give independent chances $1/3$ and there are only polynomially many events to consider. Fix a realization satisfying both conclusions. Each edge belongs to a triangle. Each graph is connected since vertices in different triples are joined by paths, and two in the same triple may use a vertex in another triple.

Use $k=2$, $b=3$. Any map of row error at most two between two members, composed with the identity in reverse, gives self-error at most $2r+2$, within (1) for large $n$. Thus $H$ is exactly the path of the sequence. Between endpoints, if a comparison moves $s\ge 2r/\lambda$ labels, the unordered error is at least $\lambda ns-nr\ge nr$ by triangle inequality with the identity comparison. For smaller $s$ at least $nr-2rs\ge nr/2$ identity errors remain on fixed pairs. This proves the quadratic assertion.

**One uncolored graph.** Use $2n-1$ blocks, one copy of every step and enough repeated copies of any steps to reach that number. The auxiliary graphs will be these induced graphs. In the hidden comparison graph each path vertex is replaced by a clique with complete adjacency between consecutive cliques. This is connected with no induced cycle of length at least four, as is seen by taking the leftmost index of a proposed cycle. Its two neighbors on the cycle are adjacent. The intrinsic pairwise maps are all identities in the construction coordinates.

Arrange the blocks on a cycle and join each to the next by a perfect matching with the following sets of fixed coordinates in order. For each $i=0,\ldots,n-2$, use $\{1,\ldots,i\}$ twice in succession. Use $\{n-1\}$ once at the end. Such permutations exist by cycling all coordinates outside the prescribed set. Include no other cross edges. The graph is connected and regular of degree $h+1$. Cross edges lie in no triangles, since each cross block pair is joined only by a matching or is empty and the block cycle is triangle-free. The components of the edges in triangles therefore give exactly the desired partition.

For the coordinate structure $D$, the number of ones on its diagonal at coordinate $a$ equals twice the number of matching permutations fixing $a$. For $a\le n-2$ the latter counts are $2(n-1-a)$, while the last two counts are 1 and 0. The coordinate order is thus determined by diagonal colors. In the block structure $B$, each block sees two nonempty off-diagonal matrices whose diagonal supports record the adjacent two fixed sets in this common order. The unordered pairs of these sets distinguish every block: a run of two equal sets contributes one repeated pair, and the successive boundaries yield distinct pairs around a cycle of distinct sets. This proves discreteness by a single refinement. Both recursive leaves pass, while ordinary refinement on the initial regular graph leaves a single class.

## 5. One-sided recovery with omissions and repeated images

Take two simple graphs $X,Y$ of order $n$ and assume robustness only for $X$. Call a partial **function** $f:Y\to X$ admissible if it has at least $n-k$ distinct images and, at every $y$ in its domain, at least $n-k$ distinct inputs $z$ in its domain satisfy
$$
                         Y(y,z)=X(f(y),f(z)).
$$
Different inputs may receive the same image. Let $k$ be fixed by the instance and satisfy
$$
                         \lambda n>4k/\lambda+4k.
$$

**Theorem 3.** There is a unique greatest admissible function under inclusion whenever any exists. It can be certified in unambiguous polynomial time. Thus on the promise of existence both exact comparison answers are in promise $\mathsf{UP}$, even without assuming rigidity of $Y$.

**Proof.** Retain one input per image of $f$ and extend this injection to a permutation between the two sets. The extension has at most $2nk$ unordered errors, since there are at most $nk$ among retained inputs and at most $nk$ touching other inputs. For two admissible functions the resulting permutations disagree on at most $4k/\lambda$ inputs by robustness of $X$. There are therefore at least $n-4k/\lambda-2k$ inputs retained by both where the images coincide, with distinct images on this set.

For any input defined by both functions their two image rows agree on those distinct positions except possibly $2k$ failures. The row separation from Section 1 forces identical outputs. Thus all admissible functions agree on common inputs. Their union is a function and is admissible since adding consistent pairs preserves every earlier agreement. This proves existence of the greatest one.

Given any admissible $f$, form the set of all pairs $(y,x)$ with at least $n-2k$ agreements $Y(y,z)=X(x,f(z))$ over $z$ in the domain of $f$. These pairs include all admissible functions, by the common-input agreement and at most $k$ missing inputs of $f$. They form a function: two outputs for the same $y$ would give $n-4k$ agreeing positions on $f$ and hence at least $n-5k$ distinct agreeing image positions, impossible by row separation and $\lambda n>5k$. Repeatedly delete all inputs with fewer than $n-k$ agreements relative to this current function. No admissible subfunction is ever damaged. At stabilization the remaining function contains $f$ and thus has at least $n-k$ distinct images. It is admissible, so is the greatest one.

Guess an admissible function in a fixed encoding and require that this completion returns it unchanged. Exactly one transcript passes if any admissible function exists. An exact isomorphism would itself be admissible with full domain, hence must be precisely this greatest function. Test bijectivity and exact equality of the matrices. $\square$

For example, if deleting at most $k$ vertices on each side gives isomorphic induced graphs on equal numbers of remaining vertices, the partial isomorphism is admissible. Neither deletion set has to be known. Under the robustness assumption, existence alone has an unambiguous verifier, but this procedure gives no negative comparison witness in the absence of any admissible function. None of these criteria is asserted to hold for arbitrary rigid graphs.

## 6. Residual symmetries inside the blocks

The synchronization argument also works when the auxiliary objects have large automorphism groups. For this section allow a matrix of named colors on ordered pairs as each auxiliary object $X_i$, counting entry disagreements in the definition of $d$. Inversion and subadditivity are unchanged.

Use the following **relative** condition in place of (1).
$$
          d(s)\le bk\quad\Longrightarrow\quad
          s\in K_i=\operatorname{Aut}(X_i)
          \qquad\text{for permutations of }X_i .
$$
Again suppose $H$ connected with no induced cycle longer than $b$, where $b\ge3$. Only one root group $K=K_1$ has to be known.

**Lemma 4.** One can unambiguously recover all groups $K_i$, all exact comparisons between the auxiliary objects and the cosets of all maps along paths from the root in polynomial time.

**Proof.** If $u:X_i\to X_j$ has error at most $k$, the full set of maps of error at most $k$ is
$$
                  \{u\circ a:a\in K_i\}
                    =\{a'\circ u:a'\in K_j\}.
$$
Indeed composition with an automorphism preserves error, and comparing any two such maps gives an exact automorphism on each side by the relative condition. Hence $u$ conjugates $K_i$ onto $K_j$. A path therefore gives one coset of maps. A short closed walk has composite in the starting automorphism group. Cutting cycles along chords as in Theorem 1 proves the same for all closed walks, since a transported automorphism remains an automorphism under conjugation by a path. Thus the path cosets depend only on their endpoints.

Guess $f_1=1$ and, for each $i>1$, one map $f_i:X_1\to X_i$ in fixed format, required to be the lexicographically least of the maps $f_i\circ a$ for $a\in K$. This can be tested by successively minimizing each image with point constraints and orbit traversal in the remaining coset. Require $H_f$ connected as before. Along any path in $H_f$ the implied maps compose to the guessed relative map, so the guessed maps are in the forced path cosets, proving uniqueness. Conversely the least representatives make every true edge pass, since every representative of the corresponding coset passes. Recover $K_i=f_i K f_i^{-1}$ and test the implied maps for exact comparison. If any exact comparison exists it is an edge map and all maps in its coset are exact. $\square$

**Theorem 5.** Suppose an invariant polynomial-time rule partitions an input graph into equal blocks and gives auxiliary objects on them satisfying Lemma 4. Require the parameters to be invariant. Let the rule also identify a nonempty set of possible root blocks. Require unambiguous polynomial-time recovery and complete comparison of the auxiliary objects on possible roots, including emptiness. Require these groups to be in $\mathcal D_{r,h}(t)$ with the series available, in the notation of [Tower](../GraphOrbitDescent/Tower.md), for fixed $r,h$ and $\log^2(t+2)=O(\log(2N))$ where $N$ is input length.

For each possible root use Lemma 4 and its maps to express all blocks in root coordinates. On the block names use the following colors.

* Mark the root. Color each block by the orbit of its original internal matrix under $K$, with the same map on both coordinates.
* Color each ordered pair of distinct blocks by the orbit of its original cross matrix under independent copies of $K$ on its two coordinates.

Assume that ordinary directed color refinement of these names leaves classes of size at most $t$ for at least one possible root. Then full graph group recovery and complete comparison, including emptiness, are in unambiguous polynomial time on this promise.

**Proof.** The colors do not depend on the chosen path representatives. Compute equality of colors by string transport under $K$ or $K\times K$ by Tower. There is no need for canonical representatives of the matrix orbits. Try roots in fixed order and choose the first successful source one. Try every possible target image, including in self-comparison. If root auxiliary objects do not match, discard that choice. Otherwise identify the target root with the source via any one map from the computed coset and compute color equality jointly. Changing that identification by a root automorphism does not change any equality test. Every genuine comparison respecting the root choice carries the auxiliary graphs and paths, so in these coordinates its map at every block belongs to $K$. Hence it preserves the colors and the refinement.

For corresponding stable classes allow every bijection of their block names, requiring the root match. Reject inconsistent classes or sizes. Allow independent copies of $K$ within blocks using the coordinates above. In this coset impose all original entries by [Blocks, Theorem 1](Blocks.md). The name group is a product of symmetric groups of degree at most $t$ and the block groups are in the stated class. Thus this computation is polynomial. Every graph comparison survives for its own root image and every output is a genuine comparison. The union over the trials, if nonempty, is the full comparison coset. One representative, the constituent stabilizers and pairwise differences of representatives suffice. All trials are processed deterministically after the unique transcripts, which proves the assertion. $\square$

For instance, a concrete choice of possible roots uses auxiliary objects whose equal-sized interchangeable cells are recovered by refinement, with all relations constant between cells and constant separately on and off the diagonal within each cell. With cell sizes at most $t$, these have directly computable groups in $\widehat\Gamma_t$ and comparisons by matching the refinement signatures.

To see the effect of nontrivial groups, take the sequence of Section 4 and duplicate every vertex into a pair of twins. On the first graph alone add an auxiliary color bit marking the complete directed relation from each twin pair to the next along a directed path of the pairs. Its pair partition is now distinguished by directed refinement. Use $k=6$, $b=3$. A self-map with at most 18 errors per row must carry twin pairs to twin pairs: two equal rows cannot be carried to distinct underlying rows which differ in at least $2\lambda n$ positions. On the unduplicated adjacency data it induces at most nine errors per row and hence the identity by (1) for large $n$. Thus the self-group is exactly the product of all independent pair flips, of order $2^n$, also for the marked first graph. Each consecutive comparison costs at most four errors per row for the changed matchings plus at most two for the mark. No nonconsecutive comparison costs at most six: the same twin argument applies to the underlying rows, and the induced unduplicated map of cost at most three must be the identity by (1) with $a=2r+3$. But the identity costs at least four there. Hence the hidden graph is still a path. Using the same sequence data as internal colors distinguishes all blocks by their different exact comparison types, so the name test passes even with arbitrary additional cross entries, with the block partition marked. This is an illustration for colored structures.


