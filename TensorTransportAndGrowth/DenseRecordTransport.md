# Transport of dense records by successive small extensions

*Research note with an informal proof*

We use Xuda Ye, Deming Chu and Guang Lin, *Graph Isomorphism at Bounded Maximum Degree is FPT*, preprint dated 17 December 2026, Corollary 24.12, printed p. 315. The bound below depends on its full mathematical statement. The partial formalization advertised for the graph problem does not certify this corollary.

**Input theorem used.** For an explicitly generated permutation group whose composition factors embed in $S_t$ with $t\ge5$, string transport in any explicit finite action costs $2^{O(\log^2(t+2))}$ times a polynomial in the explicit size and $t$. A nonempty answer includes one witness and generators of the full source stabilizer. We only need the case of trivial quotient kernel. We also use closure of this class of groups under extensions, quotients and subgroups as in the preprint's discussion of Luks classes.

## A parameter for dense structures

Take a finite set $V$ with polynomially many explicit colored relations of bounded arity, viewed as arrays including absence. Fix a constant $s$. Supply any polynomial-time equivariant rule which for a reached set $U$ assigns to each ordered tuple of at most $s$ elements of $U$ and each of polynomially many fixed relation names a subset of $V\setminus U$. Include the empty tuple if useful. The rule must respect all full isomorphisms, with corresponding names fixed. For instance take all points completing the tuple with a given record color or a given multiset of colors over a remaining index.

Start with one root. Simultaneously add every subset of size at most $t$ given by this rule. Repeat until stationary. Let $t\ge5$ be the least threshold allowing some root to reach all vertices. Include the rule giving the whole complement, so this always exists. Scanning roots and thresholds is polynomial even for rules that are not monotone.

**Claim.** Given the input theorem, one can decide isomorphism, find a match, count matches and generate both automorphism groups in deterministic time
$$
 2^{O(\log^2(t+2))}\operatorname{poly}(N)
$$
for source threshold $t$ and explicit length $N$ on successful comparisons and source self-comparison. On failure the bound for generating both groups uses the larger of the two thresholds. In particular the records being tested may be dense and of arbitrarily high incidence.

### Proof

Try each target image of a successful source root. Maintain a coset of candidate bijections of reached sets, initially a singleton. It must include the restrictions of all full matches respecting the root. A representative identifies the target with source coordinates. Thus any further string test on an explicit action of the current source group can be performed with the input theorem, updating the representative and generators.

First compare the string of named subset sizes truncated at $t+1$, indexed by all reached tuples and names. The group acts explicitly on this whole domain. For each surviving small subset use a separate flag for each of its members, indexed by tuple, name and a local number. Extend the coset to the old points and flags by allowing all bijections within corresponding fibers. Lift generators using equal local numbers and include generators of each local symmetric group. The kernel is a product of symmetric groups of degrees at most $t$, so the extended group still meets the hypothesis.

Each flag refers to a new endpoint, possibly shared among several fibers. Transport the binary equality-of-endpoints string on ordered flag pairs. Surviving maps descend to genuine bijections on the enlarged reached set. Take induced permutations of the generators and a representative. This quotient stays in the group class. Every full match lifts by sending flags to the flags of its images. Conversely no false positive can survive the final test, where we transport every original array on the entire set by the induced explicit action on tuples. Different arities and relation names use a disjoint union of domains.

There are at most $|V|$ enlargements. All explicit domains and generator lists have polynomial size. For self-comparison the identity root branch gives the point stabilizer. Add one representative for every possible root image to generate the whole group. Counting follows by successive point fixing and orbit sizes using permutation group algorithms, or by repeating the same computation with fixed-point tests only at the end, keeping the original extension rule. On success conjugate to get the target group. Empty sets are immediate.

## Application to hidden tensors

In the notation of *Graph isomorphism, ordinary tensors and determinant-one tensors on a common class*, first recover the connected graph $G$ and core $C$ in hidden bases. For each scalar case compare adjacency and the ordered records of $D^2 C$ against those of $C'$. In odd characteristic keep all entries. In characteristic two discard diagonals and replace the six mixed entries on each edge by their ordered pairwise differences, with slots explicitly indicated. This encodes precisely the quotient by vertex and edge cubes. The resulting strings have arity at most six. Include separate absence colors. Use a common color palette.

The rule taking neighbors outside $U$ proves $t\le\max(5,\Delta(G))$ for every core. One can include nonneighbors and subsets selected by the histogram signatures in *Smoothed transport of ternary arrays at logarithmic expected row noise*. These signatures ignore global scaling and the cube ambiguity. More generally one can recompute the rule per scalar comparison and take the largest source threshold used.

For a concrete dense example take $G$ complete on a hub and at least three other vertices. Put ones exactly on ordered triples consisting of the hub followed by a directed consecutive pair of a path through the other vertices. Use subsets of possible second indices with a nonzero distinct-index completion at the root, refined by whether the index ever occurs last on such a triple. This finds the initial path vertex alone. Given the root and current vertex the next vertex is unique. These rules are defined by records on arbitrary inputs. Thus threshold five suffices despite both graph degree and the number of records growing without bound.

Every compatible vertex count can be substituted directly in the block formula of the common-class note, and each match lifts by the indicated orthogonal and shear choices. This gives ordinary and prescribed-determinant counts and witnesses with the displayed cost over each fixed field. No sparsity of the core is required for the degree bound.
