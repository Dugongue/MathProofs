# A common decoding lemma

We work with nonempty simple graphs. Width counts distinct variable names, with equality and rebinding, without counting quantifiers unless specified. A relation defined using $`k`$ names can be reused inside a width $`k`$ formula on any list of arguments that are variables. Reserve its actual free names and rebind the others locally. This convention applies also to quotient relations.

We use the matching construction of Michael Albert described in [Even-Zohar and Linial, Section 3](https://arxiv.org/abs/1306.5637). For a square binary matrix $`M`$ double every row and column into a pair with bits $`0,1`$. On each side join just the two members of each pair. Across sides join bits $`i,j`$ when $`i+j=M(x,y)`$ in the two-element field. Forget all labels. Call this graph $`G(M)`$.

### Support lemma

Assume at least four indices per side. On each side require the following conditions on supports, the sets of opposite indices carrying ones.

* Four or fewer supports miss at least three common positions.
* Each support has a private point against any three or fewer other supports, and at least three against just one other.
* For each two supports there are two distinct indices whose supports both miss their union.

Then $`G(M)`$ is triangle-free, of diameter two and chromatic number four, and realizes every triangle-free extension by one vertex over at most three specified vertices. We call this last property 3-extension. The degree is the number of opposite indices plus one. Five names recover the two sides up to exchange, global bit equality and the original incidence relation between indices. All such graphs agree on all four-name sentences.

**Proof.** A matched pair has disjoint neighborhoods. Opposite nonneighbors have exactly two common neighbors, their mates. Different indices on one side have at least three common neighbors, using common zeros for equal bits and private points for unequal bits. This gives the distance and degree assertions. Two separate palettes suffice for four colors. With three colors, two row pairs would use the same palette. Order both by color. Each column pair shares a color with that palette, forcing identical matchings in the new orders. The rows would be equal or complementary, contrary to the two support bounds. This argument already gives a finite obstruction by taking four rows and columns witnessing agreement and disagreement for every pair of those rows.

For extension, prescribe adjacency to an independent subset. If desired vertices occur on both sides, take a desired opposite pair. With a third desired vertex use the mate of the vertex alone on its side. A third unwanted vertex cannot block both mates since their only common neighbors are the original pair. If it is itself one mate use the other.

With desired vertices on one side take a fresh opposite index. The constraints from the first side prescribe up to three entries up to simultaneous complement. A pair with just one desired member imposes one consistent condition. Realize a constant pattern by common zeros and any other by a private point, complementing if necessary. For three distinct constraints no index is forbidden on the opposite side, and with fewer the margins allow avoiding the specified opposite indices. If a whole matched pair is unwanted, there is room for just one desired vertex. On the pair's side use that vertex's mate, and on the opposite side meet it from a fresh index on the pair's side. With no desired vertices take a fresh pair on the more populated side and avoid at most one opposite vertex. This proves extension. With four names each binding leaves at most three free names. Repeated values and precisely those new patterns allowed by extension give effective elimination down to equality and adjacency diagrams.

For recovery let $`P(u,v)`$ assert distinctness and three distinct common neighbors. This is exactly same side with different indices. Two steps of $`P`$ give the same-side relation. Failure of $`P`$ there means equality of indices.

For $`P(u,v)`$ let $`C(u,v)`$ consist of opposite indices where adjacency to a representative agrees for $`u,v`$. This is independent of representative. For differing bits it is the symmetric difference of supports, and for equal bits its complement. The former holds exactly if $`C(u,v)`$ is disjoint from another such class on the same side with a different unordered pair of indices. In fact take differing bits at the two indices supplied by the last hypothesis. Conversely two complements intersect by common zeros. A symmetric difference of a different pair meets the original complement at a private point of an index outside the original pair. This test takes four endpoints and a test point. At a common index bit equality is literal equality.

For opposite $`u,v`$ consider the neighbors of $`v`$ having the bit and side of $`u`$. They select in that bit copy the support of $`v`$ for differing bits, its complement otherwise. Again the support case is equivalent to disjointness from such a set for the same $`u`$ and some $`v'`$ at a different index on the side of $`v`$. Use the last hypothesis, common zeros and private points. This recovers global bit equality. Incidence is adjacency for unequal bits and nonadjacency for equal bits. All the predicates use at most five names. $`\square`$

### A linear form and elementary maps

We record the second matrix used below, including the proof to fix the interpretation on infinite structures. Each vertex of $`X`$ contributes 145 rows and 145 columns. One of each is a root and the others are indexed cyclically modulo 144. Inside each block put ones on ordinary pairs with
```math
j-i\in\{0,1,3,4,12,13,27,33\}.
```
The root row marks four ordinary columns starting at zero with consecutive cyclic gaps $`34,35,36,39`$. The root column marks four rows with gaps $`34,35,37,38`$. Root-to-root entries are the adjacency matrix of $`X`$. Put zeros elsewhere. Write $`L(X)`$ for the matching graph.

The starting points of the three consecutive doubletons and two singletons divided by three are $`0,1,4,9,11`$. Their ten positive differences are distinct. Thus among ordinary translates only offsets $`\pm1`$ have three common ordinary entries, and every other nonzero offset gives at most two. Indeed differences within one of distinct multiples of three cannot coincide, and the distances are at most 33. Difference six occurs only for the two singletons. The same bounds hold reflected. Each marker set hits an ordinary translate at most once by spacing.

The support lemma applies. For a root use its four markers. For an ordinary row against three others use $`3+2+2<8`$ unless both adjacent translates occur. Both miss the two singletons, which no further row contains together by uniqueness of difference six and marker spacing. Against one other there are at least three private entries. Four supports together cover at most 32 ordinary entries per block. To avoid both of two supports choose an ordinary row in any one block, excluding the four rows meeting its root column and at most $`2\cdot8^2`$ rows meeting either support at ordinary columns. These arguments apply on either side.

In the recovered incidence structure relate distinct indices on one side by three common opposite indices. Among the neighbors of a root, each of the four markers is isolated for this relation. Two markers share only the root, and a marker and a neighboring root share at most one ordinary and one root index. An ordinary index has at most three isolated neighbors since the three doubletons are related within pairs. Four isolated neighbors therefore define roots using five names, with isolation tested separately.

Remove root-to-root entries. The connected components are the blocks since consecutive translates intersect and both roots attach. Paths of length at most 289 suffice. Three common ordinary neighbors on the ordinary positions on a side give the cycle of length 144. Root rows have markers at cycle distance 36, root columns do not, by the gaps. These bounded distances use three names with local substitutions. Root rows represent the vertices of $`X`$, with two representatives apiece. Read an edge by incidence to the root column in the second vertex's block. Every step uses five names. An isomorphism induces an input isomorphism, which conversely acts on blocks leaving all 580 tags unchanged.

**Elementary map lemma.** For every elementary embedding $`f:X\to Y`$ the map $`L(f)`$ preserving tags is elementary. Every elementary embedding of lifts induces an elementary embedding of inputs. Moreover, for any $`k\ge5`$ the least quantifier rank distinguishing inputs in width $`k`$ and the corresponding rank on lifts differ by at most an absolute additive constant, with infinity allowed.

Indeed for fixed tags on free variables, translate any lift formula back. Atoms depend only on tags, equality and input adjacency. An existential is a disjunction of 580 ordinary existentials. This preserves rank and width and proves elementarity upwards. Conversely the fixed quotient definitions translate formulas including parameters, giving elementarity downwards. Their maximum depth adds only a constant along any branch since representatives are singletons and each quantifier gains a parallel domain test. This proves the rank assertion.
