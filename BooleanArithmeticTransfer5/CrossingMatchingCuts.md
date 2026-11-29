# Hamiltonian-cycle circuits from crossing matching blocks

Let a directed bipartite host have two layers of \(r\) vertices each, with independent variables on the permitted arcs and no arcs within a layer. A directed cycle cover is one supported matching in each direction, and the cover is Hamiltonian exactly when the composition is a single cycle on the first layer. Suppose supported reference matchings identify both layers with \(U\), and normalize the two directions so that their matchings are \(d\) and \(pe\), where \(p\) is the full cycle from the reference cover. Assume there is a partition into blocks \(\mathcal B\) such that each normalized layer has only within-block choices for \(d\) and \(e\). More explicitly, before undoing the fixed relabeling, first-layer arcs stay within a block and second-layer arcs go from \(B\) into \(p(B)\). The permutation of a full cover on \(U\) is \(ped\). The partition may cross in the circular order of \(p\).

## Contract every run to two ports

Traverse the cycle \(p\) and write down the block of each vertex. If more than one block exists, each maximal consecutive run of a single block has an incoming and an outgoing boundary link. Label the links by their positions in the circular word and form a directed multigraph \(T\) on the blocks. Consecutive runs contribute one link from their first block to their second. Parallel links are distinct. At every vertex \(B\) the indegree and outdegree are both the number of runs of \(B\). The reference cyclic order visits all links, so \(T\) is connected and each nonempty proper subset of its vertices has at least one entering and one leaving link.

Choose supported local matchings \(d_B,e_B\) and write \(q_B=e_Bd_B\). For every \(u\in B\), if \(q_B(u)\) is not the end of its run, draw an internal arc from \(u\) to \(p(q_B(u))\) in \(B\). Otherwise attach \(u\) to the outgoing port of the run ending at \(q_B(u)\). Each incoming port enters the first vertex of its run. Since \(q_B\) is a bijection, the finite local system is a collection of disjoint directed cycles and paths from incoming ports to outgoing ports. A local cycle cannot participate in a spanning cycle when there is another block, so discard that local pair. Each surviving pair gives a bijection from the incoming links of \(B\) to its outgoing links. Keep its product of arc variables as the weight of this transition, or sum all local monomials realizing the same transition.

Choosing one transition at each block partitions the distinct links of \(T\) into directed circuits. Expanding the local paths gives a bijection between these circuits and the cycles of the corresponding cover. In particular, the formal Hamiltonian-cycle polynomial is the weighted sum of the selections giving exactly one circuit. This is a directed circuit-partition reduction with arbitrary local weights. Directed Euler transitions and interlacement are classical, including when every vertex has two incoming and two outgoing links. [Traldi, directed circuit partitions](https://arxiv.org/abs/0903.4405)

## Single-exponential boundary compression in every characteristic

Give the compiler a binary tree whose leaves are the blocks. For a subtree with proper nonempty leaf set \(S\), let \(k(S)\) be the number of links entering \(S\) from outside. This also equals the number leaving, since \(T\) is balanced. Set \(w=\max_S k(S)\) and \(b=\max_B |B|\). The formal Hamiltonian-cycle polynomial has a division-free arithmetic circuit constructible with

\[
O\!\left(\sum_B |B|(|B|!)^2 + 2^{O(w)}\operatorname{poly}(r)\right)
\tag{1}
\]

field operations and gates. Local weights use polynomial variables, while the coefficients for the boundary basis are constants in the field. For a sole block, enumerate directly and test whether \(ped\) is a full cycle. For fixed finite fields the uniform compiler has the same parameter dependence in bit operations up to polynomial overhead. Over the rationals the feature entries are \(0,1,-1\), so exact Gaussian elimination has polynomial bit overhead in the feature-table size.

For a proper subtree, combine local transitions along the links fully inside its leaf set. Discard any assignment that already closes a circuit internally. Each remaining assignment induces a boundary pairing \(\mu\) from entering to leaving links, with one path per paired pair. At an internal tree node, glue two such pairings by identifying each shared link, then trace the resulting paths and check for a closed circuit. At the root, record the product of the weights exactly when the gluing has one circuit. These operations give a direct dynamic program with up to \(k(S)!\) pairings at a boundary.

The following smaller representation is enough to preserve every continuation. Number the entering and leaving links of a cut, and let \(P_\mu\) be the \(0,1\) row permutation matrix of the boundary pairing. A fixed assignment outside the cut either already closes an outside circuit, making all completions invalid, or gives a reverse pairing \(\nu\). In the latter case the two sides form one circuit exactly when \(\nu\mu\) is one cycle. For any permutation matrix \(P_\pi\) on \(k\) indices, fix a root index and let \(J\) be its complement. Then

\[
\mathbf{1}_{\pi\text{ is one cycle}}=\det((I-P_\pi)_{J,J}).
\tag{2}
\]

For one cycle, deleting the root turns the remaining successor edges into a directed path, and the matrix in path order is triangular with diagonal entries one. If some cycle avoids the root, its indicator vector in the remaining coordinates lies in the kernel. This proves (2) over all fields, with the empty determinant equal to one for \(k=1\). The accompanying Lean proof checks the injectivity criterion for the underlying root-deleted difference map.

Expand (2) into principal minors and apply the Cauchy–Binet identity to \(P_\mu P_\nu\). The completion value for a valid outside pairing is

\[
\sum_{A\subseteq J}\ \sum_{D\subseteq [k],\,|D|=|A|}
  \det((P_\mu)_{A,D})\,(-1)^{|A|}\det((P_\nu)_{D,A}).
\tag{3}
\]

The vector of first factors is an explicit feature vector for \(\mu\). Its dimension is

\[
R(k)=\sum_a \binom{k-1}{a}\binom{k}{a}
     =\binom{2k-1}{k-1}\le 4^k .
\]

At a subtree, choose a linear basis of the feature vectors for its candidate pairings by Gaussian elimination over the coefficient field. For each discarded pairing, express its vector in that basis and add its polynomial weight times the corresponding field constants to the retained weights. Formula (3) shows that this operation preserves the sum against every fixed outside assignment. It does not claim the weights are counts of particular pairings after compression.

This invariant justifies compression before later joins. In a join, first hold the other child and all later choices fixed. Replacement on the first child preserves the completed value for each such choice. Then apply the replacement to the second child, using linearity and the fact that each retained first-child pairing is represented by a possible set of transitions in that child. The argument applies even to signed polynomial weights. Closed circuits detected at a proper subtree have zero value against every completion. At the final join the invariant gives exactly the original weighted sum.

Each internal join has at most \(R(w)^2\) candidate pairs and takes \(2^{O(w)}\operatorname{poly}(r)\) operations including feature construction and basis selection. At a leaf with \(k\le |B|\) runs, first enumerate and collect all supported local pairs by their induced port permutation. Checking and weighting a pair takes \(O(|B|)\) operations after adjacency and run lookup tables are prepared. A trie on the port images groups equal permutations in \(O(k)\) steps per pair. Computing features and compressing the at most \(k!\) distinct weights takes \(k!2^{O(k)}\operatorname{poly}(k)\) additional operations. This is \(O((|B|!)^2)\), because \(k!\) dominates every fixed exponential times a fixed polynomial. These bounds give (1).

In particular, \(w=O(\log r)\) and \(b=O(\log r/\log\log r)\) give a uniform polynomial-size circuit, with bounded \(r\) treated separately. Under \(P=NP\) one can search for the reference cover, partition and binary tree on families promised to admit them with those bounds. Verifying all the edge constraints and widths from the supplied data takes polynomial time. The weighted-basis idea belongs to the established rank-based dynamic programming method for connectivity. The specific compression here uses directed run ports and the cofactor features to construct the exact formal polynomial over any field. [Bodlaender, Cygan, Kratsch and Nederlof, rank-based connectivity algorithms](https://arxiv.org/abs/1211.1505)

## A connected chain of crossings with a constant-width circuit

Let \(m\ge2\). Use \(m\) blocks, each containing two different vertices of \(U\). In the circular order of \(p\), put their labels in the word that starts \(1,2,1\), appends \(j,j-1\) in order for \(j=3,\ldots,m\), then ends with \(m\). In each normalized direction permit both bijections of each pair. A reference with \(d=e=1\) is Hamiltonian. For any joint choice with \(d=e\) on each pair, the composition is again \(p\). Hence there are at least \(2^m\) distinct Hamiltonian monomials, and every retained edge lies on some Hamiltonian cycle. The word for \(m=5\) is \(1,2,1,3,2,4,3,5,4,5\).

Use the binary tree that adds the blocks one at a time in index order. At every proper initial segment of blocks, its occurrences in the circular word occupy two runs. Exactly two links enter that cut. A singleton block also has at most two entering links, so \(w\le2\) everywhere. Each block has constant size. The boundary features and splices have constant size, and the relevant link lists can be updated by scanning the circular word. The compiler gives a linear-size arithmetic circuit.

In the first layer the full two-by-two subgraph on an original pair forces the two vertices of the pair into the same block of any admissible new partition. Every new block is thus a union of original pairs. Consecutive original pairs alternate in the reference cyclic word, so the graph that joins alternating pairs is connected. A proper nonempty union of original pairs cannot form a single interval in that word, since an interval has no alternating pair straddling its cut. Therefore at least two links leave every such union under \(p\). Changing to any other supported Hamiltonian reference replaces \(p\) by \(pq\) with \(q\) a permutation within each original pair. The image of every union of pairs is unchanged, so the number of arcs leaving it remains at least two. A noncrossing partition with more than one block has a proper interval block, which would have exactly one outgoing arc in the new reference order. Thus a noncrossing certificate requires a single block containing all \(2m\) positions. The constant-width theorem supplies the small circuit on a family with intrinsically crossing matching blocks.

The sufficient condition is on the normalized matching layers and their run-cut tree. A polynomial-size structure of this kind has not been obtained for unrestricted directed Hamiltonicity under \(P=NP\).
