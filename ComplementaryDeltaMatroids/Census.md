# Exact six-input census for complementary delta-matroids

A predicate on six Boolean inputs is represented by a 64-bit mask. The bit at position \(x\) is the output on the tuple whose coordinates are the binary digits of \(x\). The two output labels are kept distinct in the counts. We use the delta-matroid exchange axiom and the even-neighbor and cover definitions of Kazda, Kolmogorov and Rolínek. [Definitions 9–10](https://arxiv.org/pdf/1602.03124#page=5)

## Census

| Property of the six-input predicate | Number |
|---|---:|
| Both output fibers are delta-matroids on every five-dimensional facet | 171,511,880 |
| Both output fibers are delta-matroids on the full cube | 171,511,816 |
| Both full-cube delta-matroid fibers are coverable | 171,511,816 |
| A full-cube delta-matroid fiber has an even-neighbor component that fails even exchange | 0 |
| Two vertices in the same even-neighbor component at distance two have no path in any face of dimension at most three containing them | 0 |

The last two rows quantify over both output fibers of each predicate counted in the second row. An even-neighbor path stays in the fiber and uses a pair of flips at each step with an infeasible one-flip intermediate vertex.

## Exhaustiveness of the enumeration

Cut a cube by its last coordinate. Fixing a coordinate preserves the exchange axiom because the differing coordinates of two tuples in a facet stay within that facet. Thus any predicate with delta-matroid output fibers has two admissible opposite facets. Given their masks there is one uniquely determined predicate. The masks on the other facets are obtained by concatenating the appropriate slices of these two masks.

The program directly checks all \(2^{16}\) four-input masks and finds 1,256 with both fibers delta-matroid. Joining all ordered pairs of those masks and testing the cross facets gives 71,160 five-input candidates. Testing the full cube leaves 71,128. Once every facet has passed, the full test need only check antipodal pairs. Every non-antipodal pair lies in a common facet, and all of its one- and two-flip exchange candidates belong to that facet. The program also checks the resulting five-dimensional masks by direct full-cube exchange as a control.

The 71,128 five-input masks form 100 orbits under coordinate permutations and bit flips, together with complementation of the predicate output. To count six-input masks, the program pairs one representative from each of these orbits as the low facet with every possible high facet. An action on the first five coordinates extends to the six-cube while preserving the splitting coordinate. Simultaneous complementation of the two facet masks just exchanges the output labels. These operations give a bijection between the admissible high facets over any two low facets in the same orbit, and preserve every property counted here. Thus each successful pair contributes its low facet's orbit size. The program tests 240,702 pairs whose six-input masks pass the full exchange test over the chosen representatives. Their weights sum to 171,511,816.

## Cover and local tests

For each fiber the program finds the components of the even-neighbor graph. Two same-color vertices at Hamming distance two are adjacent exactly when at least one of the two intermediate vertices has the other color. This definition is symmetric in the endpoints. For a component \(S\), a cover must include all of \(S\) and can include only vertices of its parity. A row outside the original fiber is forbidden if it differs from a row of \(S\) by two flips and at least one intermediate vertex is outside the fiber. This is precisely the local restriction on new rows in the cover definition. [Definitions 9–10](https://arxiv.org/pdf/1602.03124#page=5)

The direct cover search starts with \(S\). Whenever there is a failed even exchange between two chosen rows, any extension to a valid cover must contain at least one of the allowed second-flip rows for that exchange. The search branches over exactly those rows, stopping if the list is empty. Each branch adds a row in a finite parity slice. If a cover exists, one branch keeps the chosen rows inside it at every stage. Conversely, a branch with no failed exchange certifies an even delta-matroid containing \(S\) and respecting the forbidden-row restriction.

The local component test uses the same exchange rule but allows no extra rows. The local path test scans each pair at distance two in each component. If the pair is directly adjacent it passes inside its two-dimensional face. Otherwise the program tries each possible third free coordinate. Fixing the other coordinates leaves four vertices of the endpoints' parity in that face. The test checks reachability among those vertices using only the original even-neighbor edges. This covers every face that could witness the claimed path property. Both local tests pass for every complementary delta-matroid predicate at arity six. In particular, the component test also certifies coverability directly, by choosing the component itself as the cover.

The same two local results hold at lower arities by padding a relation and its complement with unrestricted Boolean coordinates. Products with full cubes preserve exchange. An even-neighbor edge cannot change an added coordinate. If both flips change added coordinates, both intermediate rows stay feasible. If one flip changes an original coordinate, any endpoint restored by flipping only the added coordinate would have the same feasibility as that original-coordinate intermediate row. Hence the lifted components are copies of the original ones at fixed added coordinates. A path inside a three-dimensional face of the padded cube projects to a path varying at most three original coordinates.

## Reproduction

The [census source](CensusSource.md) is a standalone C++20 program with no external library dependencies. Save it as `Census.cpp`, compile with an optimizing C++20 compiler, and run its `--local` option to reproduce the full count and both local tests. The default run checks the cover definition directly. The program also prints a histogram by the size of the smaller output fiber.
