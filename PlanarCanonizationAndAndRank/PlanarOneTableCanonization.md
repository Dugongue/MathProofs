# One ternary truth table gives P versus NP canonization on planar read-two graphs

For bits \(a,b,c\), define the one ordered truth table
\[
 T(a,b,c)=(a\lor b\lor c)\land\neg(b\land c).
\]
The first position is distinguished. The zero rows, in the displayed position order, are \(000,\ 011,\ 111\). In particular
\[
 T(a,b,c)=0\quad\Longleftrightarrow\quad a\le b=c ,
\]
where \(0<1\).

**Theorem.** For every fixed \(\epsilon\in(0,1)\), there is one logspace-uniform family \(F\) of invariants on finite binary strings in which every output uses exactly this same table on three distinct raw inputs, and every raw input occurs in at most two outputs. Its incidence graph at length \(\ell\) is planar, has girth at least \(\ell^{1-\epsilon}\), and has cycle rank at most \(\ell^\epsilon\). A polynomial-time explicit canonizer for \(F\) exists if and only if \(P=NP\). The equivalence holds also for nonempty polynomial-time explicit representative lists with pairwise intersection on every fiber.

Thus a fixed three-input table suffices without adding unary predicates, constants as output bits, or nonplanar incidence. The table is not invariant under complementing all three bits. Its asymmetry permits local truth values to be prescribed within planar disks.

## A planar library using just \(T\)

Every expression in the library below describes a relation on its named external bits obtained by existentially choosing the other bits. A target on a test is an output bit of the final invariant. Each gadget has all external ports on its outer face and each external bit occurs only once inside the gadget. Every test uses three distinct raw bits.

- **Binary equality.** Use \(T(t,b,c)=0\) with a fresh free bit \(t\). It extends exactly when \(b=c\).
- **Three-way equality.** Use
  \[
  T(u_0,u_1,x_0)=T(u_1,u_2,x_1)=T(u_2,u_0,x_2)=0 .
  \]
  The three inequalities go around a cycle, forcing \(u_0=u_1=u_2\) and then \(x_0=x_1=x_2\). Either common bit extends. Draw the three tests as a triangle with the \(u_i\) as the three shared edge bits and the \(x_i\) as exterior half-edges. Rotation and reflection allow any cyclic ordering of the three ports.
- **A port pinned to one.** Use \(T(a,b,c)=1\) and tie \(b=c\) by the binary equality gadget. Then \(a=1,\ b=c=0\), and this choice extends by taking the free equality bit zero. Draw the two tests as two vertices joined by the two parallel bit edges \(b,c\), with the port \(a\) and the free equality bit outside that pair of edges.
- **A port pinned to zero.** Use \(T(d,b,c)=1\) with \(d\) free, \(b\) pinned to one by the preceding gadget, and exterior port \(c\). With \(b=1\) the output is \(\neg c\), independently of \(d\). The pin attaches in a single sector.
- **Negation.** Use \(T(d,b,c)=1\) with \(d\) pinned to zero. This enforces \(b\ne c\), as \(T(0,b,c)=b\oplus c\).
- **One-bit readout.** Use \(T(a,b,c)\) with two disjoint pin-zero gadgets for \(b,c\). This output bit is \(a\). Both pins attach inside the readout disk. Thus prescribing a freely chosen output of this test programs the bit on its sole external port.
- **Ternary disjunction.** Use \(T(b',b,t)=0\), \(T(c',c,s)=0\), and \(T(a,b',c')=1\), with \(t,s\) free. The first two give \(b'\le b,\ c'\le c\). If \(a\lor b\lor c=1\), take \(b'=c'=0\) when \(a=1\), or choose one available true literal among \(b,c\) otherwise. The central test also implies that at least one of the three original bits is true. The latter test sits at the center with an external \(a\) port and one branch to each of the two implication tests. The auxiliary bits \(t,s\) are free inside the branches. This tree layout works in any cyclic order of \(a,b,c\). Binary and unary disjunctions use the same gadget with one or two ports pinned to zero.

Expand any variable junction with at least three incident uses by a plane tree of three-way equality gadgets, keeping the prescribed cyclic order of its leaves. A path of trivalent internal nodes with two leaves at each end supplies such a tree. A junction with two uses can simply identify the bit on the two ports. A single use needs no extra constraint. Since each port has one incidence inside its gadget and at most one outside, the expansion reads every raw bit at most twice.

## A planar uniform verifier

Fix a polynomial-time verifier for 3-CNF satisfiability that receives an \(n\)-bit formula word and \(n\) certificate bits. Reject malformed words. A logspace-uniform family of polynomial-size NAND circuits implements this fixed verifier by a time-by-tape layout of a bounded-alphabet machine, with each local update implemented by a constant-size Boolean circuit and then by NAND gates. Every connection in the circuit can be enumerated in logspace by indexing time, position, and local gate. Require its acceptance output to be one.

A NAND gate with ports \(a,b,z\) has the 3-CNF relation
\[
 (\neg a\lor\neg b\lor\neg z)\wedge (a\lor z)\wedge(b\lor z).
\]
Its three terminals lie on the boundary of a planar disk. Put the ternary clause centrally and the binary clauses along the boundary arcs from \(a\) to \(z\) and from \(b\) to \(z\). Replace the clauses and signed literal connections by the library above. Unit clauses implement the circuit constants or the acceptance requirement.

For completeness an XOR disk can be built with the four NAND gates
\[
 t=\operatorname{NAND}(a,b),\quad
 u=\operatorname{NAND}(a,t),\quad v=\operatorname{NAND}(b,t),\quad
 z=\operatorname{NAND}(u,v).
\]
Call the gates \(G_1,G_2,G_3,G_4\) in that order. Put the alternating vertex sequence
\[
 a,G_1,b,G_3,v,G_4,u,G_2,a
\]
on a cycle. Inside the cycle place \(t\), connected to \(G_1,G_2,G_3\), and outside attach \(z\) to \(G_4\). This exposes \(a,b,z\) on the outer face. The truth relation is \(z=a\oplus b\).

With four terminals cyclically \(a,b,a',b'\), the crossover is the network of three XOR disks
\[
 d=a\oplus b,\qquad a'=d\oplus b,\qquad b'=d\oplus a.
\]
Place the three disks respectively in the boundary sectors \(a,b\), \(b,a'\), and \(b',a\), and connect them to the central \(d\) by radial edges. Their other two incident terminals lie within their sectors. The four exposed ports have exactly \(a'=a,\ b'=b\) as their relation.

To list all crossings uniformly, put vertex disks along the bottom of a routing rectangle with a distinct horizontal coordinate for every gate and junction port. Route each wire vertically from its first port to a height unique to that wire, across at this height, and vertically to its other port. Two wires cross only at interior intersections of one horizontal and one vertical segment, and no three segments cross at the same point. A logspace transducer can enumerate candidate pairs, compare their coordinates, and order the crossings along each wire. There are polynomially many. Replace each crossing by the crossover disk, then replace all gates, disjunctions and junctions using their prescribed cyclic port orders. This keeps the logical relation: opposite terminals at each crossover must agree, and conversely any consistent assignment of the original wire values independently extends across every crossing.

Attach one readout to each of the \(n\) formula bits, with its program bit printed as the first part of the output vector. Thus prescribing those bits to be \(\phi\), and all other outputs to their fixed gadget targets, gives a target attained exactly when \(\phi\) has an accepting certificate. Every target is specified without knowing whether \(\phi\) is satisfiable.

To increase girth, replace each raw bit used twice by a chain of \(H+1\) bits from its first use to its second, connected by \(H\) binary equality gadgets, with fresh free input bits in those gadgets. This preserves the relation and read bound. It stretches the two-edge incidence path between the original two tests to a path of length \(2(H+1)\) with only pendant edges off that path. Each cycle traverses a full stretched segment, so the resulting girth is at least \(2(H+1)\). The cycle rank is unchanged. The equality chains preserve planarity and can be enumerated by additional counters.

## The length encoding

The planar template before stretching has size and cycle rank at most \(K(n+2)^c\) for fixed \(K,c\). Take \(H=(n+2)^a\) with \(a\) a fixed positive integer. Stretching increases size to at most \(K'(n+2)^{a+c}\) for a fixed \(K'\). Let \(k_n=\lceil\log_2(n+2)\rceil\) and \(c_{n,d}=2J(n,d)+1\) where \(J\) is Cantor pairing. Choose \(b=a+c+2\) with \(a\) large enough that \(a>(b+2)(1-\epsilon)\) and \(b\epsilon>c\). For all \(n\) beyond a fixed cutoff and all integers \(b+1\le d\le n\), use the physical short length \(S\), physical long length \(L\), and common output length \(Q\):
\[
 S(n,d)=1+2^{bk_n+1}c_{n,d},\qquad
 L(n,d)=2^{dk_n+1}c_{n,d},\qquad
 Q(n,d)=1+2^{(b-1)k_n+1}c_{n,d}.
\]
Each pair \((n,d)\) is recoverable uniquely within each category by extracting the odd part of the length after subtracting one for the odd categories. Invert \(J\) and check the exponent and bounds using counters. In particular designated short inputs are odd, designated long inputs are even, and \(Q\) is odd and uniquely identifies the pair.

At \(S(n,d)\), output the stretched verifier predicates and enough disjoint padding triples to bring the output to \(Q(n,d)\) bits. They fit, because \(Q\) eventually exceeds the stretched predicate count and \(S-1\ge4(Q-1)\) implies \(S\ge3Q\) for these lengths. At \(L(n,d)\) use \(Q(n,d)\) disjoint triples. The word with initial triples \((Y_i,0,0)\), followed by zero padding, attains any vector \(Y\) of length \(Q\) because \(T(Y_i,0,0)=Y_i\). At every undesignated \(\ell\) use \(2\lfloor\ell/6\rfloor\) disjoint triples. Their even output length isolates them from all designated fibers. These rules give a fixed logspace-uniform family on all lengths, including \(\ell=0\).

Since \(d\le n\), we have \(S\le C_b(n+2)^{b+2}\) with \(C_b\) independent of \(n,d\). The two strict inequalities in the choice of \(a,b\) show that, beyond the fixed cutoff, girth at \(S\) is at least \(S^{1-\epsilon}\) and cycle rank at most \(S^\epsilon\). At long and undesignated lengths the incidence graphs are forests. The short and long lengths are the only possible lengths in a designated fiber.

## The explicit-output equivalence

For an \(n\)-bit formula \(\phi\) consider its fixed verifier target with zeroes on padding triples. The target is obtainable at \(S(n,d)\) if and only if \(\phi\) is satisfiable, and the long word attaining it can always be written by the disjoint-triple rule.

Suppose a polynomial-time algorithm outputs explicit lists of fiber members and the lists of any two members of the same fiber intersect. Its running time on a short word of length \(s\) is at most \(A(s+1)^t\), with fixed \(A,t\). Fix an integer \(d>(b+2)t+b+1\); for all sufficiently large \(n\) this is an admissible parameter. Since \(S=O(n^{b+2})\) and \(L=\Omega(n^d)\), the algorithm on a short word cannot write a member of length \(L\). On a satisfiable instance some short word exists, so pairwise intersection forces the list on the known long word to contain a short word. On an unsatisfiable instance this is impossible. For fixed \(d\), the long word has polynomial length in \(n\). The finitely many other input lengths can be decided by fixed exhaustive search. This decides SAT in polynomial time and gives \(P=NP\). Canonization is the singleton-list case. In the other direction, under \(P=NP\) one can decide prefix feasibility for any given candidate length at most the input length by checking the prefix of a guessed representative and evaluating \(F\). Scan lengths up to the input length, then choose the successive least feasible bits at the first feasible length. This gives an explicit polynomial-time shortlex representative and hence a singleton list.

The proof gives an equivalence for unrestricted polynomial-time canonization of a fixed planar family. The distinction from the planar NAE predicates is in the truth table, not in the allowed degree or embedding of the incidence graph. [Moret, Planar NAE3SAT is in P](https://doi.org/10.1145/49097.49099)


## All single-row changes of the NAE table

The table \(T\) is obtained from NAE by changing the value at \(011\) from one to zero. The complete classification of single-row changes follows from the theorem and two simple transformations. A simultaneous complement of the three input bits takes weight-one rows to weight-two rows and vice versa. Together with permutations of the three positions it carries each of the six unequal rows to \(011\). Substituting that permutation into every scope, and globally complementing all physical words when required, preserves uniformity, incidence graphs, and canonization equivalence. Thus each single-row change that turns an unequal row into a zero gives one fixed planar read-two family whose explicit polynomial-time canonization is equivalent to \(P=NP\).

The two other single-row changes turn \(000\) or \(111\) into a one, leaving a unique zero row. In the first case, that row is \(111\), so every zero-target predicate fixes all of its positions to one. Set the positions not forced by any zero target to zero. This assignment attains every target attainable at that length, since a one target only excludes the all-one pattern and the assignment is coordinatewise least among those respecting the forced ones. In the second case, the unique zero is \(000\), and the dual assignment sets the positions not forced to zero to one. Scanning candidate lengths up to the input length gives a deterministic polynomial-time canonizer in both cases, with no planarity restriction. This completes the classification of the eight one-row perturbations for explicit polynomial-time canonization of all fixed planar read-two families.
