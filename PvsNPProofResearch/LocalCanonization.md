# Exact locality thresholds for polynomial-time canonization

For a uniform family F on finite binary strings, regard x and z as equivalent if F(x)=F(z). A canonizer returns an equivalent string and is constant on every equivalence class. Shortlex orders by length first and then lexicographically. A local predicate is specified by a truth table and its input positions. Uniformity here means a deterministic logspace transducer prints the output predicates and their input positions given the input length in unary. The predicates may depend on length, including constant predicates. Input read bounds count predicates that use a given bit.

## Theorem 1. Two-bit predicates

Every logspace-uniform family of predicates on at most two input bits has a polynomial-time shortlex canonizer. With input read at most two it has a deterministic logspace shortlex canonizer.

Given x, consider each length l=0,...,|x| in increasing order. Reject a length with different output length. A predicate being equal to its bit of F(x) is imposed by forbidding each unwanted truth-table row. Each forbidden row gives one clause of width at most two. Constant disagreements are immediate contradictions. The resulting formula is satisfiable exactly when there is an equivalent string at this length. At the first feasible length, try 0 in each input position with the previously chosen prefix pinned, and use 1 exactly when the trial is infeasible. This proves the polynomial-time statement.

For the read-two statement, first merge parallel binary constraints by intersecting their relations and collect unary constraints by intersecting their allowed bits. The simple graph of binary constraints has maximum degree two. Its components are isolated vertices, paths and cycles. Enumerate each component in logspace by walking from the queried vertex in both directions. The minimum vertex can identify components for a global feasibility scan. Select a canonical orientation using the least endpoint for paths and the least vertex followed by its lesser neighbor for cycles. Every relation and unary pin can be recomputed by scanning the uniform output description and evaluating the required bit of F(x) directly on x. A constant number of index counters suffices.

For a path in traversal order v_1,...,v_k, keep feasibility and the lexicographically least witness on the first j vertices with terminal bit t, for t=0,1. To store these witnesses implicitly, keep the least original input index where the two feasible witnesses differ and which of them has 0 there. If only one witness exists, the order is unnecessary. For each admissible next bit b, choose the lexicographically better surviving predecessor, if any. This is valid because extending any two predecessors by the same bit preserves their order. To compare the new terminal witnesses, use the new vertex if both chose the same predecessor. If the predecessors differ, take the smaller of the stored differing index and the new vertex index and read the order from that position. Thus the summary fits in O(log |x|) bits. To recover a designated witness bit, replay the prefix scan up to successive terminal positions, tracing the chosen predecessor backward without a stack. The number of scans is at most k per output bit. For a cycle, fix its first bit and impose its closing edge as a unary constraint at the last vertex. Compare the at most two resulting witnesses by replaying the bit procedure in original index order. Each component minimizes its own original-index subsequence, so their union minimizes the full word. Scan the lengths for feasibility before printing any bits, then recover one bit at a time. Both space and polynomial time follow from the explicit bounds on scans.

More generally, for any fixed candidate length with predicates of arity at most three, suppose a set of k positions intersects the scope of every three-bit predicate. Branch over those k bits and simplify before invoking the width-two procedure. This yields deterministic 2^k times polynomial-time feasibility and lexicographic recovery at that length. A hitting set of size at most k can itself be sought by branching on one uncovered triple at each step, in 3^k times polynomial time.

## Theorem 2. Three-bit predicates with at most two reads

Fix any unbounded, nondecreasing, unary logspace-computable positive integer function g with g(n) <= n for n >= 1. There is one explicit logspace-uniform family F with predicate arity at most three and read at most two such that these assertions are equivalent:

1. P=NP.
2. F admits a polynomial-time canonizer.
3. F admits a polynomial-time algorithm assigning to each input a nonempty explicit list of equivalent strings such that the lists for two equivalent inputs intersect.

For every nonempty string x, every equivalent string has length at most (|x|+2)^{g(|x|)+1}. In particular, g can be chosen to increase arbitrarily slowly subject to the stated computability condition. At length zero the fiber is a singleton.

### Short blocks and long blocks

Use a fixed standard binary encoding of SAT instances, with malformed instances rejected, and a fixed deterministic polynomial-time verifier with n-bit instances and n-bit certificates. Naming each distinct variable by its rank among the variables appearing in the formula gives at most n assignment bits. A logspace transducer can generate bounded fan-in Boolean circuits of polynomial size for this verifier on each input length. For completeness, a polynomial-time machine can be simulated by a fixed local update circuit on successive configurations of its padded tape. The circuit is indexed by time, cell and a constant gate type, and the wiring indices are computed by counters. A fixed finite alphabet and state set admit constant-size fan-in-two local circuitry. Pad to the known polynomial time bound and keep the accepting state stable.

For each n >= 1 put k_n=ceil(log_2(n+2)). Let J(n,d) be the usual Cantor pairing function and c(n,d)=2J(n,d)+1. For one fixed integer b >= 1 and every b+1 <= d <= g(n), use two physical lengths
[
 S(n,d)=1+2^{bk_n+1}c(n,d),qquad
 L(n,d)=2^{dk_n+1}c(n,d).
]
Choose b large enough that the short length has all coordinates used in the verifier construction below, for every n. Odd physical lengths can be recognized as short by subtracting 1, extracting the odd part, inverting J by bounded counters, and checking the exponent and parameter range. Even lengths are checked directly as long. This also proves disjointness of all designated lengths within each type. In the short design the raw coordinates represent the formula inputs, certificate inputs and circuit wires, with copies as below. Predicates print the n formula bits, gate consistency residues, the accepting-state residue, and the copy consistency residues. A residue is 0 exactly when its constraint is satisfied. In the long design, print the first n raw formula bits and zeroes for all residues. Both types use a common constant prefix beginning with 0 followed by a self-delimiting encoding of (n,d). All undesignated lengths instead output 1 followed by the entire input. Padding bits are ignored at designated lengths.

Each gate residue has at most three inputs. To enforce read two, allocate one separate port bit for each use of a wire, including its defining gate, formula output predicate, output check, or use by a later gate. Repeated arguments of a gate may also use distinct ports. Tie the ports together by any tree of maximum internal degree three, using the port bits on its leaf edges and fresh bits on its internal edges. At each internal node one residue tests equality of the bits on its incident edges. For two ports use a binary equality, and for one port no check is required. Chain-shaped trees with successive port numbers admit logspace wiring. Each port occurs in one original predicate and at most one equality test, and each internal bit occurs at most twice. Zero residues hold exactly when all ports of every wire agree, all gates evaluate correctly, and the accepting output is 1. This enlarged construction still has polynomial size in n and the circuit and copy-tree predicates can be enumerated in logspace in the physical length. The long predicates have read at most one.

For every formula input phi, the long string consisting of phi followed by zero padding belongs to a fiber containing a short string exactly when phi is satisfiable. This follows in one direction by taking accepting circuit values and copying them to ports, and in the other direction by reading the common wire values from an all-zero-residue short string. All lengths in a designated fiber are among its two labeled physical lengths. Since d>b and k_n>=1, S<L. Moreover,
[
 S(n,d)^{d/b} > (2^{bk_n+1}c(n,d))^{d/b} ge L(n,d).
]
As n<=S and d<=g(n), this proves the stated stretch bound for either member of any two-length fiber. Other fibers have only one length.

### Extraction from a canonizer or intersecting lists

An explicit polynomial-time output on inputs of length s has each element's length at most A(s+1)^t, for fixed A,t with t>=1. Fix an integer d>(b+2)t and d>=b+1. For all sufficiently large n, g(n)>=d. With d fixed, c(n,d) grows at most quadratically in n, and
[
 S(n,d)+1=O(n^{b+2}),qquad L(n,d)=Omega(n^d).
]
This choice guarantees L>A(S+1)^t for all sufficiently large n. Construct the long zero-padded string for the given SAT instance at this fixed d, in polynomial time, and call the proposed algorithm. On a no instance no output element can be short. On a yes instance a short input in the same fiber must have only short output elements, because of the output clock. Intersecting lists force a short element on the long call. A canonizer is the one-element case. Finitely many exceptional input lengths can be decided by exhaustive search, since their bound is fixed for the reduction. This gives P=NP. Conversely under P=NP, query the NP predicate asking whether an equivalent string at a specified length extends a specified prefix. Searching lengths up to the given input length and then recovering the least word in that length gives a polynomial-time shortlex canonizer.

The same extraction implies NP=RP if the algorithm is randomized, always produces valid output lists within a fixed polynomial clock, and on independent coins has inverse-polynomial probability of list intersection for every pair of equivalent inputs. Indeed, on a yes instance use the intersection guarantee with any short input. The event of intersection implies a short element on the long call. Thus one-sided error can be amplified by repeating the long call. Conversely, if NP=RP, query the same NP feasibility predicate with one-sided error, amplified so all polynomially many queries are correct with probability at least 2/3 for every input. After prefix recovery, check the proposed output directly and fall back to the input if it is invalid. Independent outputs on a pair agree at their true shortlex value with probability at least 4/9.

## Theorem 3. Length-preserving shortlex canonization

There is a logspace-uniform invariant with arity at most three and read at most two, with every fiber contained in one input length, whose shortlex canonizer is polynomial-time exactly when P=NP. In the hardness reduction a representative in the desired fiber is supplied.

For each n, build the same verifier circuit with one new selector bit h and accepting predicate h OR verifier. Use the same port construction. Put a port for h in the first physical coordinate. The designated physical length can be (n+2)^b for a sufficiently large integer b. Given a physical length, recover n, if any, by enumerating candidate n with counters and verifying the defining power. Prefix outputs with a logspace-computable self-delimiting encoding of the physical length. At undesignated lengths use the identity after this prefix. At a designated length print the formula bits and all constraint residues, as above. At each designated length an explicit representative with h=1 can be formed in polynomial time from the formula by choosing the all-zero certificate and evaluating the circuit, then copying the wire values. A representative of the same fiber has first bit 0 if and only if the formula has an accepting certificate. So the first output bit of the shortlex canonizer, queried at the explicit representative, decides SAT. For the converse use the polynomial-time prefix procedure under P=NP.

This statement requires the least representative. For this reduction the representative with h=1 is readily available on every relevant fiber. Theorem 2 handles arbitrary canonizers using the output clock.

## Context

For general equivalence relations with polynomial-time complete invariants, see Lance Fortnow and Joshua A. Grochow, [Complexity Classes of Equivalence Problems Revisited](https://arxiv.org/abs/0907.4775). The fixed-family promise here concerns local output predicates on raw input bits, their reads, and equality of outputs across different input lengths.
