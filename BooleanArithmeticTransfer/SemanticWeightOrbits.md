# Exact weighted aggregation with few semantic symmetry orbits

Let \(f(x,w)\) be an integer-valued polynomial-time function on witnesses \(w\in\{0,1\}^{\ell(x)}\), for a polynomially bounded, polynomial-time computable length \(\ell(x)\). Let \(G_x\le S_{\ell(x)}\) consist of the coordinate permutations preserving \(f(x,\cdot)\) on all witness strings. Let \(q_x\) be the number of \(G_x\)-orbits of witnesses of nonzero weight.

**Theorem.** If \(P=NP\), then \(\sum_w f(x,w)\) can be computed in deterministic time polynomial in \(|x|\) and \(q_x\). In particular, the sum is in \(FP\) on any promise family with \(q_x\) polynomial in \(|x|\). The same algorithm handles signed integer weights.

## Proof

For prescribed coordinate restrictions, possibly with an additional condition \(g\cdot w=v\), ask whether some \(g\in G_x\) meets all the restrictions. This is in \(\Sigma_2^P\). Guess a permutation, check the restrictions, and universally verify that the permutation preserves the weight. Under \(P=NP\) these queries are in \(P\). In particular, orbit equivalence of two specified strings is in \(P\) under the hypothesis.

Starting with an empty representative list, ask for a string of nonzero weight inequivalent to all previous representatives. For each guessed string the weight and all the equivalence checks are in \(P\). The existence test and its restrictions to prescribed prefixes are therefore in \(P\) under \(P=NP\). Recover the string one bit at a time. Repeat until the existence test fails. There are \(q_x\) successful iterations.

Compute \(|G_x|\) by its pointwise coordinate stabilizer chain. At level \(i\), test all \(\ell(x)\) possible images of coordinate \(i\) under the subgroup fixing coordinates \(1,\dots,i-1\). The number of possible images is the ratio of consecutive subgroup orders. The final subgroup is trivial, so taking the product gives the group order. Repeat with the additional restriction \(g\cdot w=w\) to compute the order of the stabilizer of each representative \(w\).

The orbit of \(w\) contributes exactly \(f(x,w)|G_x|/|\operatorname{Stab}_{G_x}(w)|\). Sum these contributions. All group orders are at most \(\ell(x)!\), the weights have polynomial bit length, and every query has length polynomial in \(|x|\) and \(q_x\). This proves the stated running time. \(\square\)

## Weighted matching example

Start with a bipartite type graph \(T\) and inflate each vertex to a nonempty class of twins. Put the same nonzero integer weight on all entries of each permitted type block. Encode each matching by its Boolean incidence coordinates on the permitted edges. Suppose deleting at most \(h\) edges of \(T\) leaves a spanning forest, for a fixed \(h\). Independent permutations of the twin classes permute the incidence coordinates and preserve both feasibility and weight.

A matching determines a transportation table on \(T\) by recording how many of its edges lie in each type block. Two matchings with the same table are related by independent twin permutations. Pair their matching edges block by block and use the induced endpoint bijections in each twin class. The table values on the nonforest edges determine the values on the spanning forest uniquely, by eliminating leaf vertices using the margin constraints. In an \(n\)-by-\(n\) matrix there are at most \((n+1)^h\) tables, and the full semantic permutation group can only merge the twin-permutation orbits. Thus the theorem applies even to this family's dense instances with factorially many witnesses.

On this explicit family the table proof also gives a direct algorithm by enumerating the bounded number of table entries outside the forest. For row and column class sizes \(r_i,c_j\), each feasible table \(b_{ij}\) contributes

\[
\frac{\prod_i r_i!\prod_j c_j!}{\prod_{ij}b_{ij}!}\prod_{ij}a_{ij}^{b_{ij}},
\]

where \(a_{ij}\) is the block weight. Partition the row vertices into their destination classes, partition column vertices into their source classes, then biject the two sets in each block. The abstract theorem covers implicit symmetry groups with no type graph or representatives supplied. This is a written proof.
