# Exact fiber counts for planar one-row NAE

Let \(T(a,b,c)=(a\lor b\lor c)\land\neg(b\land c)\), the ternary table obtained by changing the \(011\) row of NAE to zero. A fixed logspace-uniform family \(F\) prints copies of \(T\) on specified triples of distinct input positions. For an actual input \(x\), define
\[
 C_F(x)=|\{z\in\{0,1\}^{|x|}:F(z)=F(x)\}|.
\]
Counting is at the input's own length. Ordinary canonization of \(F\) allows all lengths in a fiber.

**Theorem.** For every fixed \(0<\epsilon<1\), there is one such \(F\) with planar incidence graphs, input read at most two, girth at least \(\ell^{1-\epsilon}\), and cycle rank at most \(\ell^\epsilon\) at every input length \(\ell\), such that:

1. One call to \(C_F\), together with polynomial-time encoding and decoding, recovers the exact number of satisfying assignments of a 3-CNF. In particular \(C_F\) is \(\#\mathsf P\)-complete under deterministic polynomial-time metric reductions. The query supplies an actual word in the fiber being counted.
2. Polynomial-time explicit canonization for the same \(F\) is equivalent to \(P=NP\), including when replaced by a polynomial-time algorithm giving nonempty explicit representative lists with pairwise intersection on each fiber.
3. For the same \(F\), a polynomial-time sampler within total variation \(1/10\) of the uniform distribution on the same-length fiber exists exactly when \(NP=RP\). The same equivalence holds for an FPRAS for \(C_F\).

## Planar gates with unique extension

All constraints below specify a fixed target on a \(T\) test. All raw positions are distinct within a test. Temporarily drawing a variable junction at several positions is implemented by the equality tree described below.

**Copies and constants.** The target-zero condition is \(a\le b=c\). The three tests
\[
 T(u_0,u_1,x_0)=T(u_1,u_2,x_1)=T(u_2,u_0,x_2)=0
\]
force every bit displayed to a common value. They form a planar triangle of tests, with the three connecting bits \(u_i\) on its sides and three external ports \(x_i\) on the outer face. Given equal external bits their extension is unique. Binary equality uses this gadget with the third port free, which is then forced. To pin one port \(a\) to one, use \(T(a,b,c)=1\) and binary equality of \(b,c\). This uniquely forces \(a=1,b=c=0\). Draw the two test connections to the equality disk as parallel arcs, with the port \(a\) exposed. A zero pin uses \(T(a,b,c)=1\) and pins both \(a,b\) to one with disjoint copies of the one pin, forcing \(c=0\). A negation uses \(T(0,b,c)=1\) with the first bit uniquely pinned, since \(T(0,b,c)=b\oplus c\). A readout uses \(T(x,0,0)\) with two independent unique zero pins, so the printed bit is exactly \(x\).

**Exactly one.** Enforce \(T(a,b,c)=1\), \(T(1,a,b)=1\), and \(T(1,a,c)=1\), with the first slots of the last two tests uniquely pinned. The central test requires at least one selected bit and forbids \(b=c=1\). The two side tests forbid \(a=b=1\) and \(a=c=1\), respectively. This is exactly the relation \(E(a,b,c)\) that one of the bits equals one, and its extensions for legal ports are unique. Draw the center as a star on the three boundary terminals and each side test along the corresponding boundary arc, with its pin gadget in the adjacent disk. A plane equality tree at each terminal distributes a value to all occurrences. For a junction of degree at least three, use the three-way equality gadgets at the trivalent internal nodes of a plane tree with leaves in the specified cyclic order. The resulting planar arrangement reads each raw position at most twice, and its extra values are uniquely determined by the junction value. A degree-two junction just connects its two ports.

**AND.** Introduce one-hot variables \(p_{00},p_{01},p_{10},p_{11}\) and a bit \(q\). Use
\[
 E(p_{00},p_{01},q),\qquad E(p_{10},p_{11},\neg q),\qquad
 E(p_{10},p_{11},\neg a),\qquad E(p_{01},p_{11},\neg b).
\]
The first two relations choose exactly one of the four \(p\)'s. The next two say that its first and second indices are \(a,b\). Make \(p_{11}\) the output \(z=ab\), so the extension for each legal triple \((a,b,z)\) is unique. For the embedding, label the four \(E\) disks \(G_0,G_1,G_a,G_b\) in the order displayed. The cycle
\[
 G_0,\ p_{01},\ G_b,\ p_{11},\ G_1,\ q,\ G_0
\]
shares its edge \(p_{11}G_1\) with the cycle \(p_{11},G_a,p_{10},G_1,p_{11}\). Draw the interiors on the two sides of this shared edge. Attach \(p_{00}\) as a leaf, put the negations along their indicated connections, and attach \(z\) to the exterior sector at \(p_{11}\). This exposes \(a,b,z\) on one face. Rotation and reflection of the disk give any desired cyclic order of the three ports.

NAND follows by complementing the AND output. XOR follows from four NAND gates \(h=\neg(ab)\), \(u=\neg(ah)\), \(v=\neg(bh)\), \(z=\neg(uv)\). With disks \(G_1,G_2,G_3,G_4\) in that order, draw the perimeter \(a,G_1,b,G_3,v,G_4,u,G_2,a\). Attach \(h\) from inside to the first three gates and \(z\) outside to the fourth. All three external ports are cofacial and all internal values are unique. An arbitrary crossing with boundary terminals \(a,b,a',b'\) in cyclic order is planarized with three XOR gates \(d=a\oplus b\), \(a'=d\oplus b\), \(b'=d\oplus a\). Put the gates in the boundary sectors \((a,b),(b,a'),(b',a)\), respectively, and connect each to the central bit \(d\). This enforces equality of the opposite terminals and gives one extension for each legal terminal assignment.

## One uniform planar verifier

Use a fixed polynomial-time verifier for 3-CNF. The formula has length \(n\). In the \(n\)-bit certificate word \(w\), use one bit per distinct variable in numeric order and require all remaining positions to be zero. Invalid formulas have no accepting certificate. Include one bit \(h\) selecting a branch and one extra input bit \(\beta\). Accept exactly when
\[
 (h=1 \text{ and } w\text{ satisfies the formula})
 \quad\text{or}\quad
 (h=0,\ \beta=1,\ w=0^n).
\]
For fixed \(\phi,\beta\), there are \(\#\mathrm{SAT}(\phi)+\beta\) accepting pairs \((h,w)\).

Produce a logspace-uniform bounded-fan-in circuit for this verifier using its time-by-tape computation, then express its gates by NAND. Route the wires from distinct ports placed along one boundary of a rectangle, sending each wire vertically to a height exclusive to that wire and then horizontally toward its other port. Intersections are distinct transverse crossings between horizontal and vertical wire segments. Counters suffice to list the crossing order on every wire. Insert the crossover gadget, use the gate disks and equality trees above, and attach a readout to each instance bit and \(\beta\); pin acceptance to one. The planar template has polynomial size in \(n\). Its read-two incidence graph is logspace-uniform, using the fixed port drawings and the arithmetic crossing order. Its target consists of the readout values and the fixed targets in the verifier. Every accepting pair has exactly one assignment to all positions used in this template, and there are no other assignments attaining that target.

## Raising the girth without losing counts

Choose a fixed sufficiently large integer \(a\) and let \(H=(n+2)^a\), with \(H\ge n+2\). For every raw bit used at two tests, stretch the connecting incidence path by inserting \(H\) constraints of the form \(T(t,b,c)=0\) in a chain, with the consecutive chain bits as \(b,c\) and a fresh pendant bit \(t\). This enforces the previous equality of bit values, with exactly one extension per link for chain value zero and exactly two per link for value one. Reserve a marked connecting bit for the branch bit \(h\), using an additional equality copy with an exposed port if needed. Use the ordinary length \(H\) on every unmarked connecting bit. If there are \(p\) unmarked connections, stretch the marked one by \(H(p+2)\) links instead. The template still has \(O(H(p+1))\) additional tests. The marked contribution is \(B^{(p+2)h}\), where \(B=2^H\).

The graph remains planar and read-two. Each previous incidence path between tests has length two and becomes a path of length at least \(2(H+1)\) with pendant edges. Every cycle traverses an entire stretched path. The cycle rank is unchanged.

Put \(B=2^H\). An assignment accepted by the un-stretched template has \(B^j\) extensions, where \(j\) is the number of stretched bits set to one in that assignment. The count in the stretched template is therefore an integer
\[
 \sum_j c_j B^j,\qquad
 c_j\ge0,\qquad
 \sum_j c_j=\#\mathrm{SAT}(\phi)+\beta\le2^n+1<B .
\]
It follows that the digits in base \(B\) are precisely the \(c_j\). The largest possible \(j\) is polynomial in \(n\). This turns the state-dependent multiplicity of stretching into an exact count decoder.

## Physical lengths, counting, and canonization

Let \(c_0\) bound the polynomial growth exponent of the size and cycle rank of the template before stretching. Choose \(b=a+c_0+3\) with \(a>(b+2)(1-\epsilon)\) and \(b\epsilon>c_0\). Let \(k_n=\lceil\log_2(n+2)\rceil\) and \(u(n,d)=2J(n,d)+1\), where \(J\) is the Cantor pairing function. For \(n\) beyond a fixed cutoff and \(b+1\le d\le n\) use the short length \(S\), long length \(L\), and output length \(Q\):
\[
 S=1+2^{bk_n+1}u(n,d),\qquad L=2^{dk_n+1}u(n,d),\qquad
 Q=1+2^{(b-1)k_n+1}u(n,d).
\]
The odd part after subtracting one in the odd categories identifies \((n,d)\). A unary logspace generator recovers the pair using counters and verifies the exponent. At \(S\) place the stretched verifier and pad with fresh disjoint triples to get \(Q\) tests. All positions fit since the number of active positions is at most \(3Q\le S\) beyond the cutoff. At \(L\) use \(Q\) disjoint triples. At undesignated \(\ell\), use \(2\lfloor\ell/6\rfloor\) disjoint triples, giving even output length and therefore disjoint fibers. At the short length \(S=O((n+2)^{b+2})\), uniformly in \(d\), so the selected exponents give the required girth and cycle-rank bounds. The long and undesignated incidence graphs are forests.

For the exact count query use a fixed admissible \(d\) and \(\beta=1\). Construct a word \(x\) of length \(S\) by choosing the known bypass \(h=0,w=0^n\), extending it uniquely before stretching and setting every free pendant \(t\) of a stretched link to zero. Set the padding triples and unused positions to zero. This is an actual input having the intended target. Each padding test has target zero, and \(T\) has three zero rows. Each truly unused position contributes a factor two. Divide \(C_F(x)\) by \(3^P 2^D\), where \(P,D\) are the known numbers of padding tests and unused positions. Sum the base-\(B\) digits and subtract one. This recovers the exact witness count. All input lengths and count bit lengths for fixed \(d\) are polynomial. Counting the same-length fiber is in \(\#\mathsf P\) by guessing \(|x|\) bits and comparing the two invariant values. The reduction from an arbitrary polynomial-time Boolean witness predicate to 3-CNF preserves its witness count: simulate its circuit, introduce a variable for each gate, impose precisely its truth table by one clause for each forbidden local row, and require its output one. Include a tautological clause for any original witness bit with no occurrences. Every accepting witness extends to one formula assignment. Finite excluded lengths can be counted directly.

For canonization use \(\beta=0\). At length \(L\) any target is attainable by the triples \((Y_i,0,0)\) since \(T(Y_i,0,0)=Y_i\). The same fiber has a short member exactly when the formula is satisfiable. If a polynomial-time list algorithm writes at most \(A(s+1)^t\) bits on length \(s\), choose the fixed parameter \(d>(b+2)t+b+1\). For large \(n\), \(L>A(S+1)^t\), so a list at a short member consists of short words. Pairwise intersection forces a short member into the output list on the known long word precisely for satisfiable input. The query length \(L\) remains polynomial for fixed \(d\). This gives \(P=NP\). Conversely \(P=NP\) lets us test prefix feasibility at all lengths up to the input length and recover the shortlex representative by successive prefix trials. This proves both equivalences for the same \(F\).
 
## Approximation and almost-uniform sampling

On the explicitly constructed same-length query with \(\beta=1\), the bypass is the only accepting pair when the formula is unsatisfiable. Its number \(C_0\) of full extensions is exactly computable from that known un-stretched assignment, its weight, and the padding factors. It has weight at most \(B^p\) before the common padding factors, since \(h=0\). Each real accepting pair has \(h=1\) and weight at least \(B^{p+2}\). Thus in the satisfiable case the exact count is at least \((1+B^2)C_0\), and a uniformly random member has \(h=1\) with probability at least \(B^2/(1+B^2)\).

A sampler within total variation \(1/10\) therefore produces a real-branch word with constant probability on yes instances. Check its length, invariant, and the designated branch-bit position before accepting. This gives one-sided error, since no valid word with \(h=1\) exists on no instances. An FPRAS with relative error \(1/4\) also distinguishes \(C_0\) from \((1+B^2)C_0\) with bounded error. Amplify and use this decision procedure on successive 3-CNF formulas obtained by pinning prefixes of an assignment. With high probability all the polynomially many adaptive decisions are correct. Direct verification of the recovered assignment makes false acceptance impossible. Thus either primitive implies \(NP=RP\).

Conversely, for any given \(x\), the relation \(z\in\{0,1\}^{|x|}\) and \(F(z)=F(x)\) is polynomial-time decidable and polynomially balanced. The approximate counting and almost-uniform generation theorems of Jerrum, Valiant and Vazirani apply with an NP oracle, including to the usual prefix relation. Under \(NP=RP\), simulate each oracle query with failure probability smaller than a fixed small constant divided by the polynomial query bound, using independent amplification. A union bound on the first wrong answer covers adaptive calls. Choosing a strong enough bound and amplifying the underlying procedures yields an FPRAS and a sampler of total variation at most \(1/10\). Any purported sample outside the fiber can be replaced by \(x\), which cannot increase the distance to uniform. [Jerrum, Valiant and Vazirani, Random generation of combinatorial structures from a uniform distribution, Theorems 3.4 and 3.5](https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/RandomizedAlgs/JerrumValiantVaziraniTCS1986.pdf)

## A parity-preserving planar variant with all positions used

There is also a fixed logspace-uniform planar read-two \(T\)-family in which testing the parity of the same-length fiber of a supplied word is \(\oplus\mathsf P\)-complete. It can meet the same girth and cycle-rank bounds at designated lengths. For this result the family uses just one designated physical length per source length, and does not need a separate long representative.

Use the same uniquely extended planar gate templates, with an accepting verifier that has exactly \(2+\#\mathrm{SAT}(\phi)\) accepting witness words. In the bypass branches, a two-bit selector takes either of two specified values and requires an all-zero certificate. A third selector value uses the real verifier with its padding bits set to zero; the remaining selector value rejects. Thus a known bypass gives a valid query word, while even bypass multiplicity preserves the requested parity.

For each equality link in a stretch chain, add a second target-zero \(T\) test to its pendant bit \(t\), putting \(t\) in the second position. Both other bits of this extra test are fresh and are used nowhere else. If \(t=0\), its extra test has one extension; if \(t=1\), it has two. Thus for a common chain value zero the link contributes one, and for common value one the link contributes \(1+2=3\). These two counts are odd. The second test only attaches a tree to the chain and the read bound is preserved. Therefore stretching preserves parity on the active template.

At each designated length use every input position. Let \(A(n)\) be the number of active bits of the stretched template, computable in unary logspace by counting the uniform layout. For a suitable fixed large \(b,c\), set the physical length \(S(n)=3(n+c)^b+(A(n)\bmod3)\), larger than \(A(n)\). The powers separate all designated lengths, and the layout can be recovered by counter search and checking the final residue. Partition the \(S(n)-A(n)\) surplus positions into disjoint triples; each one contributes a factor three at target zero. No unused position introduces an even factor. At undesignated lengths any fixed list of disjoint triples is sufficient, since this count is same-length. With \(H=(n+2)^a\), choose \(b=a+c_0+3\) and then sufficiently large \(a,c\) to ensure the same girth and cycle-rank bounds as above. Finitely many small designated layouts that fail these bounds may be handled by the reduction's finite input exceptions. The query is computed using a known bypass, setting all stretch pendants to zero and filling the unique required values of their child tests. Membership in \(\oplus\mathsf P\) comes from guessing a word of the given length and accepting if its invariant matches, and hardness follows from parity 3-SAT. [Valiant and Vazirani, NP is as easy as detecting unique solutions](https://ics.uci.edu/~vazirani/ValVaz.pdf)
