# Set theory from commutation of two-valued retractions

Fix an uncountable cardinal $`\rho`$. Call subsets of $`\rho`$ of size less than $`\rho`$ small. Let $`L`$ be their inclusion order with one formal top $`1`$ added. A test is positive at $`1`$ and on a small set containing some member of a nonempty small family of triggers. We consider two rules.

* **Unary.** All triggers are singletons.
* **Extended.** Allow the unary tests and also tests with one singleton and a nonempty family of pairs forming a disjoint union of stars, with the singleton coordinate in none of the pairs. A star consists of edges joining one center to distinct leaves.

Choose $`a<b`$ in $`L`$ with the test negative at $`a`$ and positive at $`b`$. Output $`a`$ on failure and $`b`$ on success. These maps are monotone idempotents with exactly two values. Form the simple graph of the resulting maps, adjacent precisely when distinct and commuting under composition. Neither the points of $`L`$ nor evaluation nor composition are named.

**Theorem.** The unary graph has decidable first-order theory. The extended graph has first-order theory effectively equivalent to that of $`(H_\rho,\in)`$. In particular $`\rho=\theta^+`$ gives the [fixed hierarchy theorem](Hierarchy.md). These lower bounds also hold if arbitrary small families of singleton and pair triggers are allowed.

## Finding points without constants

For distinct commuting maps their images meet, since their composite takes values in both. Equal images would force equality, since each map fixes its image. With a single common endpoint $`x`$, commutation is equivalent to each map collapsing the other's image to $`x`$. Indeed the common composite must be constant, and the converse follows by composition.

A clique of six maps has a common endpoint $`x`$. Once two images meet at $`x`$, a third meeting them both away from $`x`$ would join their other endpoints. This contradicts the collapse criterion on either of the first two maps. The six other endpoints are distinct. Call the maps lower or upper according as their other endpoint is below or above $`x`$. Within one side the other endpoints are incomparable by monotonicity and the collapse criterion. Opposite sides at $`x`$ always commute.

For a six-clique $`C`$ let $`T(C)`$ consist of vertices adjacent to at least three members of $`C`$. Every vertex of $`T(C)`$ has $`x`$ in its image, since two endpoints cannot hit three distinct outer endpoints. Link two six-cliques when they share at least two maps. This preserves the center. Call $`C`$ good if
```math
T(D)\subseteq T(C)
```
for every six-clique $`D`$ at link distance at most two. These are bounded first-order conditions.

**Claim.** The sets $`T(C)`$ for good cliques are precisely the full sets of maps incident with individual small $`x`$ of size at least three.

For such an $`x`$, three lower maps forming a clique are obtained by deleting separate coordinates from $`x`$, with the deleted coordinate as the singleton trigger in each case. Three upper maps are obtained by adjoining three separate fresh coordinates and testing the respective added coordinate. Any clique with three of each side has the full incidence set as $`T`$, by opposite-side commutation. Every six-clique at $`x`$ contains three on one side, so it overlaps such a balanced clique in at least three maps. Goodness is therefore equivalent to having the full incidence set.

Suppose $`|x|<3`$. At most two maps in $`C`$ are lower. All the upper outer endpoints are small since there are at least four and they are incomparable. Let $`w`$ be their union. Choose six distinct coordinates $`j`$ outside $`w`$ and all coordinates of triggers of the old maps. The six maps with endpoints $`x,x\cup\{j\}`$ testing $`j`$ form a clique $`D`$ and commute with every old upper map. A clique made of two old upper maps and four new maps links $`C`$ to $`D`$. The map with endpoints $`x,w`$ testing for any of the six fresh coordinates or one fixed coordinate of $`w\setminus x`$ commutes with all of $`D`$. It commutes with none of the old upper maps since they take $`w`$ to their outer endpoints and these are strictly below $`w`$. Thus $`C`$ fails goodness.

At $`x=1`$ let the six lower endpoints be $`a_1,\ldots,a_6`$, with union $`w`$. Choose six distinct fresh coordinates $`j`$ outside $`w`$ and put $`d_j=a_3\cup\{j\}`$. For each $`j`$ take the map with endpoints $`d_j,1`$ with a unary trigger set disjoint from $`d_j`$ and meeting $`a_1,a_2,w`$ and each $`d_k`$ for $`k\ne j`$. Such a finite set exists by incomparability and freshness. The new maps form a clique $`D`$ commuting with the first two old maps, since those send $`a_3`$ and hence $`d_j`$ to $`1`$. Again a mixed clique links the two. The map with endpoints $`w,1`$ testing the six fresh coordinates commutes with $`D`$ and with none of $`C`$, since it sends every $`a_i`$ to $`w`$. This proves the claim.

Quotient good cliques by equality of $`T`$. Distinct recovered points have different incidence sets, using a fresh upper endpoint to distinguish them. Two distinct points are comparable exactly when their incidence sets intersect, since a coordinate in the difference supplies the required retraction. On a triple of distinct pairwise comparable points the middle one is identified by commutation of maps joining it to the other two. At an extreme the remaining endpoints are comparable on the same side, so commutation fails. Points never in the middle are exactly the three-element sets. For comparable distinct $`u,v`$ we have $`u<v`$ if $`u`$ is minimal or $`u`$ lies between some minimal point and $`v`$. This orients the order.

## Reading the tests

Fix a recovered minimal set $`A`$. Its upper cone represents all small subsets of the complement of $`A`$. Identify each such subset $`z`$ with $`A\cup z`$. The covers of $`A`$ represent single coordinates. Fix one such coordinate $`a`$ and a map $`e`$ with endpoints $`A,A\cup\{a\}`$. Its value is readable throughout the cone. If $`a\in z`$ the test is positive by monotonicity. At the base it is negative. For nonempty $`z`$ missing $`a`$ it is negative exactly when $`e`$ commutes with some map with endpoints $`A,A\cup z`$. The latter map can test one coordinate of $`z`$, sending $`A\cup\{a\}`$ to $`A`$, so the collapse criterion proves both directions.

Given a binary relation $`R`$ between two small sets of coordinates, choose a disjoint small set $`W`$ with one witness $`w`$ per ordered pair $`(i,j)\in R`$, and a fresh $`a`$. Use two tests of the preceding form with singleton $`a`$. In the first add pairs $`\{w,i\}`$ and in the second pairs $`\{w,j\}`$. Each family of pairs is a union of disjoint stars. Empty families use the unary rule. Read $`(i,j)`$ by existence of a common $`w\in W`$ for which the respective tests on the two pairs are positive. Pairs are definable as joins of covers. This includes diagonal pairs and allows arbitrary cross relations. Any extra choices of tests still read actual relations. The cone supplies all subsets, so the [collapse proof](Hierarchy.md) applies.

## Two upper bounds

In the extended case each map has a small description consisting of its endpoints with a top flag and its triggers. These triggers are exactly the minimal positive small sets. Thus equality is extensional and commutation uses just evaluations at endpoints and comparison of endpoints, by the collapse criterion for distinct maps.

Here and in the [Cayley graph](Symmetry.md) a small support need not be bounded in $`\rho`$. For precision, represent a finite tuple of descriptions on an ordinal $`\beta<\rho`$ by relabeling the union of its supports, recording the common label space. Such representatives belong to $`H_\rho`$. All the finite-set, star and containment conditions on these descriptions are absolute there. For a quantified new vertex allow an ordinal tail of length $`\gamma<\rho`$ and any valid new description on $`\beta+\gamma`$ keeping the old ones unchanged. Require every fresh label to occur in the new support. Each actual extension is so representable by enumerating its new coordinates, and each coded extension is realizable over any actual tuple by choosing fresh coordinates. Ordinal sums of two such ordinals stay below $`\rho`$. Induction on formulas from the empty tuple gives the reverse translation, even for singular $`\rho`$.

For the unary graph each vertex is described by at most three small subsets and a finite flag. Validity, equality and commutation are Boolean combinations of inclusion, emptiness and disjointness tests and flag conditions. Indeed a unary trigger family tests intersection with its set of coordinates. Replace each vertex quantifier by small-set quantifiers and finite cases. For a tuple of sets, record sizes of the nonzero membership cells truncated at $`2^r`$ with $`r`$ set quantifiers remaining. The all-zero cell always has size $`\rho`$. At rank zero these records decide the tests. With one more set, each ordinary cell splits into two. For a cell of size at least $`2^r`$ the possible truncated child sizes at threshold $`2^{r-1}`$ are exactly the pairs with at least one saturated entry. For smaller cells use the exact size. The outside cell can furnish any truncated size to the selected part while retaining size $`\rho`$ outside. Finitely many small pieces have small union. Thus the possible new records are determined and finite at each step, giving decidability.

## Class version

Replace the coordinates by the ordinals and small sets by arbitrary sets of ordinals, keeping a formal top. Use the descriptions as set codes for the class maps. The reconstruction and witness arguments are unchanged. Every set is represented after well-ordering its transitive closure together with itself. Conversely the graph predicates are definable in set theory. This gives translations with the universe for individual formulas in the extended case. The unary proof still has an inexhaustible outside cell.
