# Diameter-two representative lists for a P versus NP canonization problem

For a map on finite binary strings, a fiber is the set of inputs giving one common value. A representative list at x is a nonempty list of members of x's fiber. On a fiber the list-intersection graph has every fiber member as a vertex, joining different inputs whose lists intersect.

**Theorem.** There is one explicit logspace-uniform family F of output truth tables, each using at most three input bits and each input bit used in at most two tables, with all of the following properties.

1. F has a polynomial-time canonizer if and only if P=NP. More generally, the existence of a polynomial-time algorithm giving pairwise intersecting representative lists on every fiber is equivalent to P=NP.
2. Unconditionally there is a polynomial-time algorithm giving lists of size at most two whose list-intersection graph on every fiber has diameter at most two.
3. P=NP is also equivalent to a polynomial-time representative list algorithm with the following weaker requirement: on each input that has an equivalent shorter string, there is an edge from that input to some shorter string in the list-intersection graph.
4. A polynomial-time list algorithm whose lists at two long inputs in the same fiber coincide, and whose list-intersection graph on every fiber is connected, exists if and only if P=NP. The terms short and long refer to the explicit construction below.

These distinctions apply to the same fixed F. The construction can make the growth of the maximum fiber length relative to the minimum arbitrarily close to polynomial, in the following sense. For any unbounded nondecreasing unary logspace-computable g with 1 <= g(n) <= n, use a family for which every member of the fiber through a nonempty x has length at most (|x|+2)^{g(|x|)+1}.

## A fixed local map

Use a standard binary encoding of SAT instances. On input length n, a fixed deterministic polynomial-time verifier accepts the formula word phi given a certificate of length n exactly when phi is satisfiable. Invalid encodings are rejected. There are enough certificate bits because an encoding of length n has at most n distinct variables. A fixed local transition circuit for the verifier's padded tape over polynomially many times gives logspace-uniform polynomial-size circuits V_n with gates of fan-in at most two. Its gates can be indexed by time, tape position, and constant-size local gate index. The uniform transducer enumerates the gates and their wires with logarithmic-size counters.

Let k_n = ceil(log_2(n+2)) and c(n,d) = 2J(n,d)+1, with J the Cantor pairing function. For one fixed large integer b and b+1 <= d <= g(n) use a short length S and a long length L:
\[
 S(n,d)=1+2^{bk_n+1}c(n,d),qquad
 L(n,d)=2^{dk_n+1}c(n,d).
\]
Choose b so that S accommodates all the short input coordinates below and q(n), the size of its label, is at most S. This is possible because both are polynomially bounded in n. These lengths are effectively recognizable in logspace in the unary physical length. For an odd length subtract one, then separate the power of two from the odd part. For an even positive length do not subtract. A bounded counter search inverts J and verifies the indicated power of two and range for d. Zero and all lengths that fail belong to neither type. Odd and even lengths are disjoint and neither type has internal collisions of labels. Also L >= 4(S-1) since d>b and k_n>=2. With b large enough this implies L >= q(n)+2(S+1).

A short input stores one bit per port of a circuit wire. Make a separate port for each wire use, including its defining gate, each destination gate, and any designated output check. Print every formula bit through a designated port. Also print a residue bit for each gate, which is zero exactly when its gate equation holds, and an acceptance residue which is zero exactly when the accepting bit is one. Each gate involves at most two input ports and one output port. To identify different ports of one wire, arrange them as leaf-edge bits of a tree with internal degree at most three. Use fresh bits on internal edges. At each internal node one residue is zero exactly when the incident bits agree. For two ports use an equality check, and one port needs none. This ensures each raw bit serves at most two predicates, as the port is used once in the original circuit or formula query and at most once in the copy tree. A fresh internal bit is read at its two ends. A chain of trivalent internal nodes gives such a tree and lets the uniform transducer enumerate it using the port indices. Unused positions are ignored. The label of the short input is the ordered string of q(n) bits consisting of the formula and every residue.

At the long length the label is simply the first q(n) raw bits. Give both types a constant prefix beginning with zero followed by a common self-delimiting encoding of (n,d). These are truth-table constants and impose no reads. At undesignated lengths return 1 followed by the entire word. Thus each designated fiber is indexed by (n,d,z), with z one arbitrary label of length q(n). It contains every long word with prefix z, and the short words giving label z. An undesignated word is a singleton. For z consisting of phi and zero residues, the short words exist exactly when phi has an accepting certificate. In one direction copy all evaluated wire values into the designated positions. In the other read the common wire values from the zero consistency residues.

If a fiber has two lengths, its larger length satisfies L < S^{d/b} and d <= g(n) <= g(S). This follows by expanding (2^{bk_n+1}c)^{d/b} and using d>b and c>=1. The required length bound follows also at a long member, since g is positive. For short-only or singleton fibers all lengths are already equal.

## Why the hard list guarantees suffice

Any polynomial-time list algorithm, on every short input of length S, writes only words of lengths at most A(S+1)^t for fixed A,t. Pick a constant d>(b+2)t with d>=b+1. For all sufficiently large n, the pair (n,d) is available, and S+1=O(n^{b+2}) while L=Omega(n^d). As a result L>A(S+1)^t. Finite exceptional formula lengths can be decided by exhaustive search in a constant-size part of the resulting machine.

Given phi, form the long word with label phi plus zero residues and zero padding. This takes time polynomial in n because d is fixed. If phi has no witness, no valid output at this word can be short. If phi has a witness and pairwise intersection holds, its list intersects the list at a short input. Every member of that latter list is short by the clock. Therefore the long list contains a short string. The same reasoning applies if an edge to some shorter input is guaranteed at the queried word. This proves the implication to P=NP in assertions 1 and 3.

For assertion 4, any path from the queried long input to a short input has an edge crossing from the long length to the short length. The short endpoint cannot list a long word by the clock, hence the long endpoint lists a short word. Constancy of the list among long members of the fiber means the queried input lists a short word too. Conversely under P=NP, existence of a representative at a given length extending a fixed prefix is an NP predicate with bounds polynomial in the input length whenever the length is at most that of the input. Scan lengths up to that of the input, then choose successive least feasible bits at the first feasible length. The resulting unique shortlex representative gives all the required list properties.

## Two representatives suffice for diameter two

For a designated label z, call the long word with first q(n) bits z and zero in every other position its anchor. For an undesignated or short input x, return its singleton list containing x. At a long input read two enable bits and two S-bit payload slots after the label. Each enabled payload is retained as a candidate exactly when it has the same F-value as the long input. If two candidates are retained, return them, discarding a duplicate. Otherwise return the anchor and the retained candidate if there is one. The output is always a valid list of size at most two. At a long input one can compute S, check the payloads and write the anchor in polynomial time in L.

In any fiber, every list entry is the anchor or a short member, except at an undesignated singleton. Given two different entries from this set of allowable entries, some long input of the fiber lists both. For two shorts load the two enabled slots. For an anchor and a short, enable just that short. Given two fiber members, their lists already intersect if some entries agree. If they are disjoint, select one entry from each and use the long input that lists both. It is adjacent to the original two fiber members. This proves diameter at most two. For two inputs with the same list entry the edge already exists, so the two-slot construction never needs a separate path for this case.

The label, zero-residue test and length comparison are all explicit. In particular the diameter-two list algorithm never needs to test whether short members exist. Different long inputs can present different short candidates. At a hard long input with both slots disabled the list contains only its anchor, regardless of whether the same fiber has shorter members.

## Context

The distinction between polynomial-time complete invariants and polynomial-time canonization goes back to Blass and Gurevich. The pairwise and diameter-two requirements here differ on one fixed local invariant. [Fortnow and Grochow, Complexity Classes of Equivalence Problems Revisited](https://arxiv.org/abs/0907.4775)
