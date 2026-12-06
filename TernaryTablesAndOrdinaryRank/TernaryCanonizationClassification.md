# All 256 ternary tables for planar read-two canonization

For a Boolean function of three ordered positions, its mask puts the value at \((a,b,c)\) in position \(a+2b+4c\) of an eight-bit integer. A local family at input length \(\ell\) applies the same table to a specified list of ordered triples of distinct positions. Each position occurs in at most two triples. Its incidence graph has input positions and tests as vertices. The family is logspace-uniform when a transducer generates the list on unary input \(\ell\). A canonizer explicitly writes one fixed word in every fiber of the family.

**Theorem.** Exactly 184 masks fall in the algorithmic classes below. Every logspace-uniform family for such a mask has polynomial-time explicit canonization on planar incidence graphs. For each of the 72 other masks there is a fixed logspace-uniform planar read-two family whose polynomial-time explicit canonization is equivalent to \(P=NP\). The equivalence also holds for nonempty explicit representative lists intersecting pairwise on each fiber. The hard examples can have cycle rank at most \(\ell^\epsilon\) for any fixed \(0<\epsilon<1\). The orbits of masks 25, 26, and 62 can simultaneously have girth at least \(\ell^{1-\epsilon}\).

The classification uses argument permutations, complementing all three inputs at once, and complementing the output. These operations preserve the conclusions: permute the specified scopes, complement whole input strings, or complement target vectors, respectively. The least masks of the 26 orbits and their algorithms are:

| Proof method | Least masks |
| --- | --- |
| Horn or dual Horn | 0, 1, 2, 3, 10 |
| Bijunctive | 7, 11, 14, 15, 23, 27, 43, 46 |
| Affine | 60, 105 |
| Even delta-matroid after one parity bit | 6, 9 |
| General factor | 22, 41 |
| Planar signed cut | 24, 126 |
| SAT reduction | 25, 26, 30, 45, 62 |

The five orbits in the last row have sizes 12, 24, 12, 12, and 12. To reproduce the orbit table, for every mask apply each of the six permutations of the positions and each of the four choices of global input and output complementation. Retain the least resulting integer, then discard repeated least integers.

## Feasibility and canonization in the algorithmic classes

For a fixed candidate length and fixed target word, each constraint requires a tuple in either the support of the table or its complement. In the first three rows both of these relations are closed under the indicated operation: coordinatewise AND or OR, ternary majority, or ternary parity. This is checked by taking respectively all pairs or all triples of each relation's at most eight rows. The corresponding Horn, dual Horn, two-clause, or linear-equation algorithm gives feasibility. These classes are closed under substituting fixed coordinates, so prefix self-reduction also computes shortlex. [Schaefer, The complexity of satisfiability problems](https://doi.org/10.1145/800133.804350)

In the even delta-matroid row, append a fresh parity bit to each ternary constraint and require the four coordinates to have even parity. For masks 6 and 9, the lifted supports and complements, as sets of integers, are respectively
\[
 \{9,10\},\ \{0,3,5,6,12,15\},
 \qquad
 \{0,3\},\ \{5,6,9,10,12,15\}.
\]
For any two members \(x,y\) of each set and every coordinate \(i\) where they differ, there is a distinct differing coordinate \(j\) such that flipping \(i,j\) in \(x\) stays in the set. This is the even delta-matroid exchange axiom, verified directly by these small sets. Appending the parity bit places no restriction on the original variables other than the original test. To treat positions occurring only once, take two copies of the whole lifted instance and connect each such position to its counterpart by a binary equality relation, another even delta-matroid. Now every used variable appears exactly twice, and a solution exists exactly when the original instance has one. The even delta-matroid edge-CSP algorithm applies. Prespecified bits can be substituted first, because fixing an entry and deleting that coordinate preserves the exchange axiom and fixed parity. This permits prefix self-reduction, with no planarity hypothesis. [Kazda, Kolmogorov and Rolínek, Even delta-matroids and the complexity of planar Boolean CSPs](https://arxiv.org/abs/1602.03124)

Masks 22 and 41 are exact-one on the three positions, the latter after locally complementing its first position. The allowed degree sets are \(\{1\}\) and \(\{0,2,3\}\). View the predicates as vertices and twice-used input bits as edges representing selected or unselected status. A once-used variable goes to its own degree-one vertex permitting either status. For a bit whose two occurrences have opposite signs, insert a degree-two vertex requiring exactly one incident edge selected. Same-sign occurrences need no such vertex and the original assignment is recovered by applying the sign at either endpoint. If simplicity is desired, subdivide duplicate edges into equality paths with internal allowed degree set \(\{0,2\}\). All allowed sets have no gap of length greater than one. The general-factor algorithm applies, and after fixing some bits, shifting and truncating each degree set preserves the gap bound. Again prefix self-reduction yields shortlex without planarity. [Cornuéjols, General factors of graphs](https://doi.org/10.1016/0095-8956(88)90068-8)

Masks 24 and 126 are invariant under complementing all inputs. For one target, define \(q_0,q_a,q_b,q_c\) to be twice the indicator of success on the all-equal assignment and the assignments isolating position \(a,b,c\), respectively. These four cases cover all assignments up to complement. Replace the test star by a triangle in its incidence embedding. Give its edge \(ab\) weight \((q_a+q_b-q_c-q_0)/2\), with the other weights obtained by permuting names. The triangle contributes exactly twice the indicator of success minus \(q_0\). To see planarity, draw the three edges near the original star and use its cyclic order at the center and at each variable endpoint. Parallel edge weights add. Thus feasibility is equivalent to attaining the upper bound \(\sum(2-q_0)\) in a signed planar maximum cut, and a maximizing cut gives an assignment. One explicit dual procedure compares a cut to the set of all positive edges. The loss is the absolute-weight cost of their symmetric difference. A cut has even incidence on every planar dual vertex, so minimizing the loss is a minimum dual \(T\)-join, with \(T\) the odd-degree set of the positive edges in the dual. Shortest paths and weighted perfect matching on \(T\) find this join. Propagate the resulting cut parities along a primal spanning forest to recover the bits. [Glass and Feder, Maximum Cut Algorithms and Upper Bounds for Planar and Toroidal Graphs](https://arxiv.org/abs/2606.28478)

For any input word \(x\), compute the common target and test lengths \(0,\ldots,|x|\), skipping wrong output lengths. The first feasible length is determined wholly by the target, since every member has length at least that minimum. At this length choose an assignment by the fixed deterministic witness algorithm, with unused positions set to zero. Every operation depends only on the first feasible length and target. This gives arbitrary canonization in the signed-cut cases and completes all algorithmic rows.

## Cofacial gadgets for the hard masks

A test is written \(b(i,j,k)\) when the one table on ports \(i,j,k\) must output \(b\). External ports are the lowest numbered variables, starting at zero. All other variables are fresh and existentially quantified inside the gadget. Write \(C(p,q,n)=\neg(n\land(p\lor q))\).

| Mask | Pin zero | Pin one | Equality on two ports | Binary NAND condition | \(C\) | Three-bit OR condition |
| --- | --- | --- | --- | --- | --- | --- |
| 25 | 1(1,2,3) 1(2,0,1) | 1(1,2,3) 0(2,1,0) | 1(0,1,2) | 1(2,0,1) | 1(3,4,0) 1(4,2,1) | 0(3,0,4) 0(3,5,1) 0(5,2,4) |
| 26 | 1(1,2,3) 1(3,1,0) | 1(1,2,3) 0(1,0,3) | 1(2,3,0) 1(3,2,1) | 1(2,0,1) | 1(3,0,4) 1(3,1,2) | 1(0,3,4) 0(5,1,4) 0(3,2,5) |
| 30 | 1(1,2,3) 0(2,1,4) 1(4,3,0) | 1(1,2,3) 0(2,1,4) 0(3,0,4) | 1(2,3,0) 1(3,2,1) | 1(2,0,1) | 0(3,0,4) 1(4,1,2) | 0(3,4,0) 1(1,2,4) |
| 45 | 1(1,2,3) 1(3,1,0) | 1(1,2,3) 0(3,1,0) | 1(2,3,0) 1(2,3,1) | 1(2,0,1) | 1(3,4,0) 1(4,1,2) | 1(3,4,0) 1(1,5,4) 0(2,5,3) |
| 62 | 1(1,2,3) 0(0,3,2) | 0(1,2,3) 1(0,3,2) | 0(2,0,1) | 1(2,0,1) | 1(3,4,0) 1(3,5,1) 0(2,5,4) | 0(3,4,0) 1(1,3,2) |

Each table row is a finite certificate: for each boundary assignment, enumerate its internal bits and evaluate the displayed tests by the mask rule. The resulting masks in the six columns are \(1,2,9,7,31,254\), respectively. Each test has distinct bits, internal positions occur at most twice, and every external bit occurs once. For planarity suppress the degree-two variable vertices and view a shared bit as an edge between tests. Apart from the unary pins of mask 30, each of these graphs is a tree or a single cycle with pendant edges, possibly a two-edge cycle with parallel edges. Every boundary port can be placed on the external face. For the two mask-30 pins the test graph is a triangle with a doubled edge and only one external port, which can also be placed on the external face. With at most three external ports, rotation and reflection give any prescribed cyclic port order.

One more gadget prints a data bit on its sole external position. Every nonconstant table has a pair of adjacent input rows with different values. Pin the two fixed coordinates by the pin gadgets and leave the remaining coordinate as the port. The observed last test is then either the port value or its complement. All its other test targets are fixed.

## A fixed uniform planar verifier without a copying test

Fix a polynomial-time verifier for SAT on an \(n\)-bit formula and \(n\) certificate bits. It has a logspace-uniform polynomial-size NAND circuit obtained, for example, by making a time-by-tape array of local bounded-alphabet machine updates with polynomially many times and tape positions. Inputs, gates and wire endpoints are enumerated by counters. Its accepting output is pinned to one.

We first produce a planar logical CNF, with no limit yet on the occurrence count of a logical variable. A NAND relation on \(a,b,z\) is the conjunction
\[
 (\neg a\lor\neg b\lor\neg z)\land(a\lor z)\land(b\lor z).
\]
It fits in a disk on the three boundary ports: the ternary clause is a central star and the binary clauses are placed near the two boundary sides meeting \(z\). Unit clauses implement constants and acceptance. An XOR disk on \(a,b,z\) follows by the four NAND gate relations
\[
 h=\operatorname{NAND}(a,b),\quad u=\operatorname{NAND}(a,h),\quad
 v=\operatorname{NAND}(b,h),\quad z=\operatorname{NAND}(u,v).
\]
Use the alternating variable–gate boundary cycle \(a,G_1,b,G_3,v,G_4,u,G_2,a\), put \(h\) inside with incidences to \(G_1,G_2,G_3\), and attach \(z\) outside at \(G_4\). The standard four-port crossover then uses the three XOR disks \(d=a\oplus b,\ a'=d\oplus b,\ b'=d\oplus a\). In the cyclic order \(a,b,a',b'\), put the disks at sectors \(a,b\), \(b,a'\), and \(b',a\), connecting to \(d\) radially. This forces the two opposite wire values to agree, and always extends any values on the original wires.

For a deterministic uniform layout, arrange the original gate and junction disks along one edge of a rectangle, reserving different horizontal coordinates for all ports. For each wire use a distinct height, joining its two port coordinates by a horizontal segment at that height and two vertical segments. Pairwise coordinate comparisons enumerate crossings and their orders in logarithmic space; no crossing involves more than one vertical and one horizontal segment. Replace each crossing by the disk just described and each gate by its planar clause encoding. Add two unary programming occurrences at each input formula variable, one for each sign, in an incident sector. The construction and its cyclic orders are independent of the formula and polynomial in \(n\).

At a logical variable with \(d\) occurrences, make distinct copies \(x_1,\ldots,x_d\) in their cyclic occurrence order. Add cyclic implications \(\neg x_i\lor x_{i+1}\), with indices modulo \(d\). If \(d=1\), omit the redundant implication. If \(d=2\), draw both implications along the two sides of the ring. These constrain the copies all equal. The ring fits within the original junction disk and each copy has at most three occurrences. Thus no sign distribution or copying relation of arity three is needed in the physical tests.

Now give each logical occurrence a separate demand bit. A clause requires at least one of its demand bits to be true. Use the OR gadgets, pinning extra ports to zero for smaller clauses, or a pin for a unit clause. The two programming occurrences use the single-port readouts to require demands \(\phi_i\) and \(1-\phi_i\) on the positive and negative occurrences of the \(i\)-th formula variable. At a logical variable, forbid simultaneous demand on its positive and negative ports. When there is one of each sign, use the binary NAND condition. When one sign has two occurrences and the other has one, use \(C\), ordering the two repeated signs first. When all signs coincide there is no restriction. All these disks are cofacial and preserve the embedding. Every raw bit now belongs to at most two tests: one inside each of the two disks joined by a demand wire, or at most two inside a gadget. A dangling port in a wholly unrestricted variable disk simply has one occurrence.

A satisfying logical assignment can set all demand bits to the values of their signed literals, and all physical tests then have the intended targets. Conversely, a demand solution determines a consistent logical assignment by setting any variable with a positive demand to true and any variable with a negative demand to false, choosing arbitrary values if neither sign is demanded. No conflicts occur and each logical clause has some true literal. The program requirements force the original formula bits. Consequently the fixed target for this uniform planar verifier is attainable exactly when the encoded formula is satisfiable. This argument applies to all five masks using the same logical layout.

For masks 25 and 62, use the single-test binary equality displayed in the table. For mask 26, project the target-one relation onto its first and third positions by leaving the middle bit free. Its only projected pairs are \(10\) and \(01\). A chain of an even number of such disequality steps therefore implements a wire. For any of these three masks, replace each original bit used twice by a sufficiently long chain of the single-test wire steps. Each step has just one pendant bit, so the change subdivides the incidence connection and attaches leaves, preserving cycle rank, planarity and the read-two bound. Every cycle traverses a whole replacement chain. The general classification uses the given planar verifier for masks 30 and 45, without imposing the additional girth bound.

## Explicit lengths and extraction

For complete generality the construction below only needs a polynomial-size verifier. Let \(k_n=\lceil\log_2(n+2)\rceil\) and \(c(n,d)=2J(n,d)+1\) for Cantor pairing \(J\). Let \(b\) be a sufficiently large fixed integer and for \(n\) beyond a fixed cutoff and \(b+1\le d\le n\) define short and long lengths and their odd common output length by
\[
 S(n,d)=1+2^{bk_n+1}c(n,d),\quad
 L(n,d)=2^{dk_n+1}c(n,d),\quad
 Q(n,d)=1+2^{(b-1)k_n+1}c(n,d).
\]
The pair \((n,d)\) is determined within each category by the odd part of the length, subtracting one for the odd categories. It is recognized by bounded counters and verification of the exponent. Different designated pairs have different output lengths; parity distinguishes short and long physical lengths. The short verifier fits in the prescribed number of tests, with padding by disjoint triples. Its raw positions fit since \(S-1\ge4(Q-1)\) and \(Q\) is large. At length \(L\), use \(Q\) disjoint copies of the table. Each desired bit has a known fixed input triple by nonconstancy, so every output vector has an explicit long representative. At undesignated length \(\ell\) use \(2\lfloor\ell/6\rfloor\) disjoint tests, whose even output length prevents these lengths from interacting with a designated fiber. This defines one fixed family.

For the cycle-rank bound, all short verifier graphs have polynomial size in \(n\) independently of padding, so \(b\) can be chosen to make their cycle rank at most \(S^\epsilon\). At admissible masks with a single-test wire, choose \(H=(n+2)^a\) in the stretch construction. The verifier size then grows by at most the factor \(O(H)\), but the cycle rank does not increase. If the initial size is \(O((n+2)^c)\), choose \(b=a+c+3\) and \(a>(b+2)(1-\epsilon)\). For all \(d\le n\), \(S=O((n+2)^{b+2})\) with one uniform constant, while every cycle in the stretched short layout traverses a whole chain of length at least \(2(H+1)\). This gives the girth bound beyond a fixed cutoff. Long and undesignated graphs are forests.

Any algorithm running in polynomial time on explicit inputs writes each output member of length at most \(A(S+1)^t\) on a short representative, for fixed \(A,t\). Choose a constant \(d>(b+2)t+b+1\). For sufficiently large \(n\) this pair is admissible and \(L>A(S+1)^t\), since \(S=O(n^{b+2})\) and \(L=\Omega(n^d)\). Given a formula, write the known long representative of the relevant target. If the formula is satisfiable, some short representative exists; all valid list members on that short input must be short. Pairwise intersection forces a short output on the long input too. If the formula is unsatisfiable no short list member is valid. The query uses polynomial time for fixed \(d\), deciding SAT; finite exceptional sizes are handled by fixed exhaustive search. Singleton lists give the same implication for explicit canonization.

Conversely under \(P=NP\) the question of whether a prefix extends to a representative at a specified length at most the given input length is decidable in polynomial time. Scan lengths then recover bits lexicographically by prefix queries. This gives the stated equivalences.
