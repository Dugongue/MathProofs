# Shortlex canonization with two reads

For a family of maps on binary strings, the fiber of a supplied word consists of the words with the same output. The shortlex representative is a shortest word in that fiber, with ties broken in binary lexicographic order, with 0 first. At each length, a deterministic logspace transducer on unary input specifies the ordered list of output predicates and their raw input positions. Read counts predicates incident to a position. The scopes in the symmetric classification are sets of distinct positions. A family is fixed before an instance is given. Its topology can depend on length.

## Exact ternary boundary

Of all 256 Boolean truth tables on three ordered positions, 176 individually give a polynomial-time algorithm for every read-two family. Each of the other 80 can encode a complete problem for polynomial-time computation with an NP oracle in the shortlex representative. The 80 hard tables form three classes of sizes 8, 48 and 24 under coordinate permutations, input flips and output complementation. The proof gives the reductions and an exhaustive, reproducible classification. [All ternary tables](TernaryTables.md)

The original arity comparison uses arbitrary binary predicates. At read two they admit a deterministic logspace transducer, with a stronger nonuniform constant-depth upper bound using parity gates. A third read already gives a P-complete indexed bit using binary OR. [Arity and reads](ArityAndReads.md)

## Symmetric predicates of arbitrary fixed arity

Fix a finite library of symmetric Boolean predicates of any fixed arities, and allow each raw input bit to be read at most twice. For a predicate of arity k write f(j) for its value at Hamming weight j, and let S_b consist of the weights producing output b. Check both output values of every predicate.

* If consecutive elements of every S_b differ by at most two, every uniform family over the library has a polynomial-time shortlex canonizer. Empty sets and singletons pass the test.
* If any S_b has consecutive elements a and a+d with d at least three, there exists a fixed uniform family using that one predicate alone whose shortlex function is complete for FP with an NP oracle under polynomial-time metric reductions. One query to the function and polynomial-time processing suffice. Its indexed canonical bit is complete for P with an NP oracle under polynomial-time many-one reductions. The reduction produces an actual word in the target fiber. All hard fibers are confined to one length.

Thus at arity three precisely two of the sixteen symmetric truth tables admit a hard family: the all-equal test and its output complement, the not-all-equal test. The other fourteen can be mixed arbitrarily at read two and still fall under the polynomial-time theorem. The classification is of the worst case over families using a library. Any library can also have easy individual families.

### The polynomial side

For a candidate length from zero through the input length, discard an output-length mismatch or a false constant test. Make the nonconstant predicates vertices of a graph. A twice-read position is an edge between its predicates. A once-read position is an edge to a new vertex permitting either degree 0 or 1. Ignore unused positions for feasibility. Selecting an edge assigns its bit 1. The desired predicate output at each vertex specifies exactly its set of allowed degrees. To fix a prefix, delete each pinned edge and subtract the number of pinned ones at each vertex from every allowed degree, discarding numbers outside the remaining degree range. This operation preserves the gap condition. An empty allowed set is an immediate rejection. Parallel edges can each be subdivided with an intermediate vertex permitting degrees 0 and 2.

The resulting degree-constrained subgraph exists exactly when the prefix extends to the desired fiber at that length. Cornuéjols's general-factor theorem decides existence in polynomial time when no internal run of forbidden degrees exceeds one. Choose the least feasible length, then test a zero at each successive position, using a one only if the zero trial fails. This proves the bound for all fibers, including those spanning multiple lengths. [Cornuéjols, *General factors of graphs*](https://www.sciencedirect.com/science/article/pii/0095895688900688)

### Producing constants inside a single-predicate family

Suppose f has a gap as above. To use a zero in the reduction, reserve a fresh raw coordinate. Put **all** such zero coordinates before the data-bearing coordinates. We construct the supplied word with this entire prefix zero. At the isolated encoding length its shortlex representative therefore also has this prefix zero. There is no external pinning predicate.

For a one, take the least positive t with f(t) different from f(0). It exists since f is nonconstant. In a fresh f test use k−t private prefix zeros and t fresh variables, with target f(t). The only feasible weight is t once the zeros have been selected, so all t variables are ones. Each can be read once more. Repeat the construction for as many ones as needed. All positions in any test are distinct.

Pin a ones and k−a−d zeros in f. With desired output b, the remaining d-bit test now requires all d bits equal. With desired output 1−b, it requires the d bits to be not all equal. An equality test on three ports uses the d-way equality with d−3 extra fresh positions. Those positions are forced once one port is fixed. An ordinary three-input not-all-equal test uses the d-way test with d−3 extra copies of one argument. Equalities between repeated logical values always use distinct physical ports. The same construction works for individual predicates inside a larger allowed library.

### Programming an ordered witness

Write NAE for the positive not-all-equal test. An equality node of degree three ties three ports. To distribute a logical wire, give each use its own port and join the ports by a tree with internal nodes of degree three imposing equality. For two ports an additional private third port suffices, and one port needs no tie. A port appears in at most one original predicate and one equality constraint. An internal tree edge appears in two equality constraints. Constant fan-in and a chain-shaped equality tree give logspace-enumerable wiring. This construction also separates repeated arguments of one logical predicate.

With a logical zero available, NAE(x,y,y)=1 defines negation y=¬x. For z equal to the disjunction of a and b impose
\[
  \operatorname{NAE}(\neg a,z,0)
  \;\land\; \operatorname{NAE}(\neg b,z,0)
  \;\land\; \operatorname{NAE}(a,b,\neg z).
\]
The first two implications force z=1 whenever either input is 1. With both inputs zero, the third condition forces z=0. Thus OR and negation have uniquely determined logical outputs. NAE(x,0,0) exposes a chosen data bit as an output. All remaining gate checks and equality checks have prescribed output values.

At each logical input size build one circuit verifying whether an encoded CNF formula e is satisfied by a certificate w, in a fixed declared variable order. Require unused padding in w to be zero. Formula bits are exposed through the data tests. Use a selector h and require either h=0 and a satisfying w, or h=1 and the all-zero w. The latter branch always has a polynomial-time computable witness. Reserve distinct ports for h and for the ordered bits of w before other logical ports, after the private zero prefix. They may be leaves with no external use in their respective copy trees. Realizing each gate and evaluating the h=1 circuit gives a concrete input word. With the zero prefix fixed, h=0 is feasible exactly when e is satisfiable. If it is, the output contains its lexicographically least satisfying assignment. Complementing the chosen priority ports implements the opposite preference when desired.

A fixed polynomial-time verifier has polynomial-size logspace-uniform circuits by the bounded-time configuration tableau. All trees, gates, reserved coordinates and degree lists here are indexed with counters of logarithmic size. For strict use of one f, choose polynomials M(n)=(n+2)^c and N(n)=(n+2)^C. Choose c so M(n) exceeds the number of tests on formulas of length n, and C so that N(n) exceeds the number of variables after padding to M(n) tests with disjoint fresh copies of f. Use physical length N(n), put all new padding after the priority ports, and fill it with zeros in the supplied word. Off these lengths use the empty list of predicates. Counts M(n) are positive and distinct, hence every encoding fiber has only length N(n). In the model permitting nullary metadata one can instead tag every length to confine every fiber everywhere to one length.

For completeness of the reduction, simulate any deterministic polynomial-time NP-oracle computation. Existential variables include its proposed answer transcript in order, and a certificate for every claimed yes. A verifier runs the machine on those answers, validates each claimed yes, and checks its final result bits, with a fixed padding convention after termination. Every truthful prefix has an extension using the truthful remaining answers. A false yes after a truthful prefix has no certified extension. Prioritizing yes at each transcript position therefore selects the true transcript by induction. Compile this verifier to a CNF with transcript variables first (complement their raw values to favor yes), then named final result bits, then certificates and auxiliary values. Ordinary gate clauses preserve every assignment to the designated variables exactly when it has a verifier extension. This formula is always satisfiable. A single call on the constructed representative recovers the machine's output, and a single indexed bit recovers its decision. In the other direction an NP oracle tests candidate-length prefix feasibility for any uniform local family. This establishes both stated completeness results. [Krentel, *The complexity of optimization problems*](https://www.sciencedirect.com/science/article/pii/0022000088900396)

### Relation to prior classifications

The graph algorithm is the general-factor result above. Feder studied how limiting variable occurrences changes Boolean constraint satisfaction. Later work treats degree-two CSPs under language and constant restrictions. Reith and Vollmer classify lexicographic optimization for explicit propositional constraint languages. Feige and Jozeph study hardness when factor graphs can be fixed by length. Here the input is a member of the fiber of a single uniform map, either output value of a predicate can occur, and ordered coordinates supply the constants needed in the hard direction. The constructions above establish these combined restrictions directly. [Feder](https://doi.org/10.1016/S0304-3975(99)00288-1), [Kolisetty, Le, Volkovich and Yannakakis](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.FSTTCS.2019.21), [Reith and Vollmer](https://arxiv.org/abs/cs/9809116), [Feige and Jozeph](https://arxiv.org/abs/1204.6484)

### Further results and verification

Ternary majority has an indexed bit complete for the comparator-circuit class CC. One planar NAE family has polynomial-time ordinary canonization and an NP-oracle-complete shortlex function. A separate NAE construction gives exact fiber counts. [Majority](Majority.md) · [Ternary NAE](NotAllEqual.md)

The complexity theorems have written proofs. Seven lemmas have kernel-checked Lean proofs, including the equality gadget for the 48-table class, its clause simulation, and the closed-chain lemma for the 24-table class. [Gadget lemmas](Gadgets.md)
