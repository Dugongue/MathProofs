# Planar three-bit canonization with unary pins

For each binary input length, a local map prints a fixed list of Boolean truth-table values on specified positions. A complete invariant is the map itself. A fiber consists of the words with the same entire output. A canonizer writes a word in the fiber and writes the same word on every member of the fiber. The incidence graph joins each predicate to the positions it reads.

**Theorem.** Fix \(0<\epsilon<1\). There is one logspace-uniform complete invariant \(F\) with these properties.

- Every predicate is either the unary identity or the three-bit not-all-equal predicate, abbreviated NAE, on distinct positions. Each position is read at most twice.
- At every input length \(\ell\), the incidence graph is planar, has girth at least \(\ell^{1-\epsilon}\), and has cycle rank at most \(\ell^\epsilon\).
- Explicit polynomial-time canonization for \(F\) is equivalent to \(P=NP\). The same equivalence holds for algorithms that write nonempty representative lists with pairwise intersection on every fiber. Every representative in such a list is an entire explicit word in the fiber.

The two permitted tables are fixed. All unary tests in the accepting-instance targets either copy formula data or pin one bit in the local verifier. The construction below needs no input-dependent choice of a predicate or an incidence edge.

## A planar verifier with the two tables

Use a fixed deterministic polynomial-time verifier for a binary encoding of SAT. At formula length \(n\), it reads \(n\) instance bits and \(n\) certificate bits. There is a logspace-uniform polynomial-size family of bounded-fan-in circuits for this verifier, for example by laying out the machine configurations up to a fixed polynomial time bound and implementing their local transitions. Circuit gates, predecessor identifiers and instance-bit addresses can be enumerated with counters. Take the gates in topological order, replacing each fixed Boolean gate by a constant-size network of NAND gates. Constants are allowed and are pinned by unary tests.

We first describe three planar building blocks as disks with their external wires on the boundary. A copy of a bit at several disk ports means that the port values are constrained equal. All numbered raw ports are made distinct after the disk assembly.

**NAND.** The condition \(z=\neg(a\land b)\) is the conjunction of the clauses
\[
 (a\lor z),\qquad (b\lor z),\qquad (\neg a\lor\neg b\lor\neg z).
\]
Put \(a,b,z\) on the boundary of a triangular disk. Draw the ternary clause as a three-edge star interior to the disk. Draw the two binary clauses near the edges \(az,bz\), respectively. These incidence edges do not cross. A binary clause on literal bits \(u,v\) is \(\operatorname{NAE}(u,v,p)=1\) with a fresh local bit \(p\) pinned to zero by one unary identity test. A ternary clause on \(u,v,w\) is \(\operatorname{NAE}_4(u,v,w,p)=1\) with the same kind of pinned phase. Inside that clause's own disk split the four-bit condition as
\[
 \operatorname{NAE}(u,v,s)=1,\qquad
 \operatorname{NAE}(\bar s,w,p)=1,\qquad
 \operatorname{NAE}(s,s,\bar s)=1.
\]
The last condition enforces complementation. To check the split, if \(u=v\), the first check forces \(s=1-u\), and if \(w=p\), the second forces \(s=w\). These requirements conflict exactly when all four bits agree. An unequal pair imposes no restriction. The clause gadget is a tree of constant-size disks, with the first two literal ports adjacent, then the third and the pinned local phase. It therefore fits in the clause star. A negative literal on an incident wire is a local complement test of the same form \(\operatorname{NAE}(x,x,\bar x)=1\). Copies at a repeated occurrence are tied after the planar assembly.

**XOR.** Four NAND disks implement
\[
 h=\operatorname{NAND}(a,b),\quad
 s=\operatorname{NAND}(a,h),\quad
 t=\operatorname{NAND}(b,h),\quad
 z=\operatorname{NAND}(s,t).
\]
Put \(a,b\) at the upper left and right, \(h\) centrally below them, \(s,t\) at the lower left and right, and \(z\) below \(s,t\). Draw the fanout \(a\) to the first and left disks in the left region and the fanout \(b\) symmetrically. Draw the fanout \(h\) to the left and right disks across the center. The two bottom branches entering the last disk are disjoint. The ports \(a,b,z\) are on the outer face in that order. The equations give \(z=a\oplus b\).

**Adjacent updates.** In a strip with two neighboring vertical tracks, the controlled update \((a,b)\mapsto(a,a\oplus b)\) uses a direct continuation of the first wire and an XOR disk on the second track, with one branch of the first wire to that disk. Its four input and output ports have the track order on the two horizontal sides. The reflected construction updates the first track instead. Three alternating controlled updates exchange the two bits:
\[
 (a,b)\longmapsto(a,a\oplus b)\longmapsto(b,a\oplus b)\longmapsto(b,a).
\]
This implements a swap without any crossing of incidence edges. The analogous adjacent NAND update is \((a,b)\mapsto(a,\operatorname{NAND}(a,b))\), using the NAND disk in the second track.

Now evaluate the verifier in a plane of parallel vertical tracks. Reserve permanent tracks for each source wire and existing gate value, and sufficiently many initially zero tracks for copies and new results. To prepare copies of the two inputs to a gate, move each source and a zero track next to each other by an explicit sequence of adjacent swaps, copy the source to the zero track by one controlled update, and undo those swaps. Move the temporary copies to two neighboring tracks, compute the NAND into the second of them, and undo the swaps again. This stores the new gate value in its permanent track while restoring all other permanent tracks. A gate with identical predecessors first obtains two distinct temporary copies. Unary predicates at the top print the formula bits, leaving the certificate bits free. One unary predicate at the end checks the accepting bit. All inactive tracks at each time step use an equality connection. The number of tracks, time layers, and vertices is polynomial in \(n\). Generating an adjacent-swap route to a specified pair of track indices, its inverse route, and the gate indices needs only logarithmic-size counters. Thus the layout is logspace-uniform. In particular no topological sorting or nonuniform search for an embedding is needed.

Here are the details of limiting reads without introducing crossings. At each wire junction list the incident occurrences in their cyclic order in the construction. Allocate one position for each occurrence, including repetitions in a complement test. Connect them by a tree with leaves in that order, internal degree three, and each leaf edge carrying the corresponding occurrence bit. The tree can be built by a path of internal nodes with leaf ports attached in order along its outer face. Each internal node is a NAE test with desired value zero, forcing its three incident edge bits equal. If there are two ports, use one such test with a fresh third bit. For one port no extra test is needed. Repeated occurrences at a predicate are drawn as parallel strands in its disk and receive distinct leaf bits. A raw bit now appears in at most one original test and one equality test, or in the two equality tests at the ends of an internal edge. Padding positions are unused. The formula bits come first in the output order. The remaining outputs in the accepting target have prescribed constants, including the zero pins and the acceptance value one. The target is attained exactly when the supplied formula is satisfiable.

To enlarge girth, for each resulting bit incident to two tests, replace the connection by a chain with \(H+1\) distinct bits, using \(H\) equality tests between consecutive bits. Each equality test is NAE with a third fresh pendant bit and target zero. A previous incidence path of length two between tests becomes one of length \(2(H+1)\), with pendant edges. This is a planar subdivision with leaf attachments, so preserves the cycle rank and the read bound. Every cycle traverses a full stretched path. The new layouts therefore have girth at least \(2(H+1)\), while their cycle ranks are bounded by the polynomial size of the original layout.

## Two planar lengths for each instance size

Write \(k_n=\lceil\log_2(n+2)\rceil\), \(c(n,d)=2J(n,d)+1\), where \(J\) is the Cantor pairing function. Set \(H=(n+2)^a\). Let \(c_0\) be an integer such that the unpadded verifier has at most \(C(n+2)^{c_0}\) tests and incidence edges before stretching. Choose \(b=a+c_0+3\) and then choose the integer \(a\) large enough that
\[
 a>(b+2)(1-\epsilon),\qquad b\epsilon>c_0.
\]
For \(n\) beyond a fixed cutoff and \(b+1\le d\le n\), designate physical lengths
\[
 S=1+2^{bk_n+1}c(n,d),\qquad L=2^{dk_n+1}c(n,d),
\]
and the common odd output length \(Q=1+2^{(b-1)k_n+1}c(n,d)\). The short predicates just constructed fit in \(Q\) output slots beyond the fixed cutoff, since here they are \(O((n+2)^{a+c_0})\). Pad them to exactly \(Q\) tests using disjoint NAE triples. All positions fit since there are at most \(3Q\) occurrences and \(S\ge3Q\) beyond the cutoff. At length \(L\), use \(Q\) pairwise disjoint NAE triples. Every target \(Y\) of length \(Q\) has an explicit representative at \(L\) obtained by writing each triple as \((Y_i,0,0)\) and all other positions as zero. All undesignated lengths use \(2\lfloor\ell/6\rfloor\) disjoint triples. Their output lengths are even.

Recover the pair \((n,d)\) from either physical length by subtracting one in the odd case, removing powers of two, decoding the odd Cantor code and checking the exponent and range. Apply the analogous check to the output length \(Q\) to distinguish all pairs. The length calculations are logspace in a unary physical length. All generated layouts are logspace-uniform there. Each designated fiber spans at most its own \(S,L\). For all \(d\le n\), \(S=O((n+2)^{b+2})\), so the short girth and cycle-rank bounds follow from the choices of \(a,b\), increasing the cutoff if needed. The long and undesignated layouts are forests.

## Extracting SAT

For a formula \(\phi\), form the long representative of its accepting target, using its data bits and the fixed prescribed test values at the short length. Its fiber has a short member exactly when \(\phi\) is satisfiable. For any proposed polynomial-time representative-list algorithm, there are constants \(A,t\) such that a call on length \(S\) writes each member using at most \(A(S+1)^t\) bits. Fix \(d>(b+2)t+b+1\). For sufficiently large \(n\) this is an admissible pair and \(L>A(S+1)^t\), since \(L=\Omega(n^d)\). A list on a short representative therefore contains only short words. Pairwise intersection forces the algorithm on the long representative of a satisfiable formula to output some short word. For an unsatisfiable formula no valid list contains one. The long representative has polynomial size for fixed \(d\), so this decides SAT in polynomial time. Canonizers are the special case of one-element lists. Finite excluded lengths are decided by a fixed exhaustive procedure.

If \(P=NP\), at each candidate length at most the input length, feasibility of a specified prefix in its fiber is an NP predicate. Find the least feasible length, then choose the lexicographically least feasible word using prefix queries. This is an explicit polynomial-time canonizer. The unconditional construction shows that planarity and sparse incidence graphs coexist with the exact \(P\) versus \(NP\) equivalence when unary identity tests are allowed.
