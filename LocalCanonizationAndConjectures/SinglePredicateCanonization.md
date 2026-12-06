# Canonization with one ternary truth table on high-girth graphs

For a function \(F\) on all finite binary strings, the fiber of \(x\) consists of the strings \(z\) with \(F(z)=F(x)\). A canonizer returns a member of each input's fiber and returns the same member on all inputs in that fiber. Output length below refers to the length of the string that the canonizer represents explicitly.

A local invariant of length \(\ell\) has one output bit per specified predicate on the \(\ell\) input positions. Its incidence graph has input positions on one side and predicates on the other, with an edge for every dependence. Its cycle rank is \(e-v+c\) for \(e\) edges, \(v\) vertices, and \(c\) connected components. A forest has infinite girth. Logspace uniformity means that a transducer outputs the predicate scopes when given \(1^\ell\).

## Theorem 1. Hardness with one predicate and controlled incidence graphs

Fix \(0<\epsilon<1\) and an unbounded nondecreasing unary logspace-computable integer function \(g\) with \(1\le g(n)\le n\) for \(n\ge1\). There is a single logspace-uniform invariant \(F\) with all the following properties.

1. Every output predicate is the same not-all-equal truth table on exactly three distinct input bits. Each input bit occurs in at most two predicates. In particular, the invariant is unchanged by complementing every input bit, and its coordinate polynomials over \(\mathbb F_2\) have degree two.
2. At every input length \(\ell\), the incidence graph has girth at least \(\ell^{1-\epsilon}\) and cycle rank at most \(\ell^\epsilon\).
3. Every input in a fiber of a nonempty \(x\) has length at most \((|x|+2)^{g(|x|)+1}\).
4. The following statements are equivalent: \(P=NP\), polynomial-time canonization for this \(F\), and polynomial-time output of nonempty explicit lists of fiber members with pairwise intersection inside each fiber.
5. This same \(F\) has a polynomial-time succinct canonizer. Its output specifies a single representative's length and gives polynomial-time random access to its bits.

For the degree claim, the NAE truth table is \(a+b+c+ab+ac+bc\) over \(\mathbb F_2\). Thus the same construction is a family of explicit quadratic maps.

### 1. Compiling the short-input predicates

Use a fixed binary encoding of 3-CNF with a separate sign field for each literal and a convention that unit and binary clauses are allowed. There is a fixed polynomial-time verifier taking a formula string \(\phi\) of length \(n\) and \(n\) certificate bits. It rejects malformed encodings. A certificate uses at most one bit per distinct input variable. For instance, the verifier can sort the distinct identifiers in the formula, index certificate coordinates accordingly, and evaluate each clause. Compile the verifier into a logspace-uniform, bounded fan-in Boolean circuit on the \(2n\) input and certificate bits. One construction lays out the padded computation of the fixed machine by time, tape position and constant-size local update gate. A transducer using counters enumerates this layout and its predecessor gates. Then impose each gate and acceptance by a bounded collection of clauses of width at most three. These clauses, and the wires representing the \(n\) formula bits, are independent of the values of the formula bits. Repeat a literal to make each clause a list of three literals.

Use one extra phase variable \(p\). A logical wire with raw value \(z\) represents \(z\oplus p\). A negated wire uses an extra logical variable \(\bar z\) with the constraint \(\operatorname{NAE}(z,z,\bar z)=1\), so \(\bar z=1-z\). A clause on raw literal values \(a,b,c\) is \(\operatorname{NAE}_4(a,b,c,p)=1\), where \(\operatorname{NAE}_4\) holds unless all four bits agree. Indeed, a literal is true exactly when its raw value differs from \(p\). Replace this four-bit test by
\[
\operatorname{NAE}(a,b,w)=1,\qquad
\operatorname{NAE}(\bar w,c,p)=1,\qquad
\operatorname{NAE}(w,w,\bar w)=1.
\]
If \(a=b\), the first constraint requires \(w=1-a\). If \(c=p\), the second requires \(w=c\). If one of the pairs is unequal it gives no restriction on \(w\). Consequently a choice exists exactly when the four original bits are not all equal. Place the \(n\) output tests \(\operatorname{NAE}(z_i,p,p)\) for the formula bit wires first. Their targets are the bits of \(\phi\), since each test evaluates to \(z_i\oplus p\).

Each use in any of these tests gets a separate raw port, including repeated occurrences within a test. For a logical variable with \(h\ge3\) ports, tie them together using a tree with \(h\) leaves and internal degree three. Assign the ports to its leaf edges and put a fresh bit on each internal edge. The predicate at an internal node is NAE on its three incident edge bits with target zero, so all its incident bits must be equal. One can choose the internal nodes to form a path, which gives an explicit wiring order. For \(h=2\), use one NAE predicate with target zero on the two ports and a fresh auxiliary bit. For \(h=1\), no tying predicate is needed. Every port then occurs at most twice, and every other bit occurs at most twice. Each predicate still uses three distinct raw positions. If the ternary tests meet their stated targets, the ports of each logical wire agree. Conversely, choosing a logical value on each wire extends to all tied ports by copying that value. This proves that the target vector is attained precisely when \(\phi\) is satisfiable.

Before further transformations, the number of predicates and incidence edges is at most \(K(n+2)^c\) for fixed integers \(c,K\ge1\). To increase girth, let \(H=(n+2)^a\), where \(a\) will be a fixed positive integer. Replace each raw bit used by two predicates by a chain of \(H+1\) distinct bits from one occurrence to the other. Between consecutive bits place one new NAE predicate with target zero. Its third bit is fresh and occurs only there. This stretches an incidence path of length two to a path of length \(2(H+1)\), with one pendant leaf at each added predicate. Its target holds precisely when all variables on the chain are equal, and it preserves the two-read bound. Every cycle must traverse entire stretched paths. No raw bit of the original graph occurs twice at a single predicate. The girth is thus at least \(2(H+1)\), and the cycle rank stays at most \(K(n+2)^c\). The new number of predicates is at most \(K'(n+2)^{a+c}\), for an absolute constant \(K'\) independent of \(a\). The initial scopes, port assignments and stretched paths can be enumerated by counters in logspace in the physical input length. One way to number ports is the order of their predicate occurrences, then count the uses of each logical variable by rescanning this list. The first \(n\) predicates remain the tests for the claimed formula bits.

### 2. Physical and output lengths

Write \(k_n=\lceil\log_2(n+2)\rceil\). Let \(J\) be Cantor pairing on nonnegative integers and set \(c_{n,d}=2J(n,d)+1\). Choose a fixed integer \(b\) so that \(b-a-c\ge2\), \(b\ge2\), and for all large \(n\) the number of short-input predicates is at most \(Q(n,d)\) defined below. We can take \(b=a+c+2\). Choose \(a\) sufficiently large so that
\[
  a>(b+2)(1-\epsilon),\qquad b\epsilon>c.
\]
Use the following designated lengths for \(n\) above a fixed cutoff and integers \(b+1\le d\le g(n)\):
\[
 S(n,d)=1+2^{bk_n+1}c_{n,d},\quad
 L(n,d)=2^{dk_n+1}c_{n,d},\quad
 Q(n,d)=1+2^{(b-1)k_n+1}c_{n,d}.
\]
\(S\) is odd, \(L\) even, and \(Q\) odd. Within each of the three categories the lengths uniquely identify \((n,d)\): extract the odd part after subtracting 1 in the odd cases, invert \(J\), and check the factor of two and parameters. The categories for physical lengths \(S\) and \(L\) are distinguished by parity. A unary logspace transducer checks the exponent by comparing a valuation with \((bk_n+1)\) or \((dk_n+1)\); it does not need to construct an integer larger than its input size to reject a false candidate length.

At \(S(n,d)\), put the short-input predicates above and then pad them with fresh disjoint triples until there are exactly \(Q(n,d)\) tests. Each additional target in the SAT reduction is zero. All active input variables can be allocated in at most \(3Q(n,d)\) positions, since there are only that many predicate occurrences. Because \(k_n\ge2\), we have \(S(n,d)-1\ge4(Q(n,d)-1)\). Thus \(S\ge3Q\) whenever \(Q\ge3\), as here. At \(L(n,d)\), use \(Q(n,d)\) disjoint consecutive triples, reading the first \(3Q(n,d)\) positions. Since \(L>S\), these positions fit. Every output vector \(Y\) of length \(Q(n,d)\) is produced at the long length by the explicit word \(R_L(Y)\) obtained by writing each triple as \((Y_i,0,0)\) and completing with zeros.

All undesignated input lengths \(\ell\) use \(Q_0(\ell)=2\lfloor\ell/6\rfloor\) disjoint consecutive triples, and ignore all other positions. Their output lengths are even. This is also possible at \(\ell=0\), with an empty list of predicates. The fibers of these lengths cannot meet a designated one. Any two lengths giving a common even output length differ by at most five. There is a representative at every undesignated length with that output count, by the same triples \((Y_i,0,0)\).

If \(d\le n\), then \(S\le C_b(n+2)^{b+2}\) for a constant \(C_b\) independent of \(n,d\). Since \(a>(b+2)(1-\epsilon)\), the short graph has girth at least \(S^{1-\epsilon}\) beyond a fixed cutoff in \(n\). Likewise \(K(n+2)^c\le S^\epsilon\) because \(S\ge(n+2)^b\) and \(b\epsilon>c\). Hardwire the cutoff in the length schedule. All long and undesignated graphs are forests, so the two graph bounds hold at every physical length, even where \(L\) is much larger than \(S\).

In the designated fibers, their only possible lengths are \(S\) and \(L\). The inequalities \(S<L\) and
\[
 L\le \big(2^{bk_n+1}c_{n,d}\big)^{d/b}< S^{d/b}
\]
follow from \(d>b\), \(c_{n,d}\ge1\), and the exponents in the construction. The stretch claim follows from \(n\le S\), \(d\le g(n)\), and monotonicity of \(g\). At an undesignated nonzero length \(\ell\), every member of the same fiber has length at most \(\ell+5\le(\ell+2)^2\).

### 3. Exact extraction of SAT

For a formula string \(\phi\) of length \(n\), let \(Y(\phi)\) be the target vector at the short length. Its first \(n\) positions are the bits of \(\phi\). All other positions are constants set by the verifier construction and by the tying, stretching and padding steps. The long word \(R_L(Y(\phi))\) is computable in polynomial time in \(n\) for fixed \(d\), and can even be produced by a projection in which each output bit is an input bit of \(\phi\) or a constant. The short compiler proves
\[
 \phi\in\mathrm{SAT}
 \quad\Longleftrightarrow\quad
 \exists z\in\{0,1\}^{S(n,d)}\quad F(z)=F(R_L(Y(\phi))).
\]

If the proposed algorithm outputs an explicit list in polynomial time, each list member on length \(s\) has length at most \(A(s+1)^t\) for fixed \(A,t\). Choose a fixed integer \(d>(b+2)t+b+1\). All sufficiently large \(n\) satisfy \(d\le g(n)\) and \(L>A(S+1)^t\). This last inequality uses \(L=\Omega(n^d)\) and \(S=O(n^{b+2})\). For a yes instance, every output element of any call on a short representative must be short. Intersection with that list forces a short element in the output on the long word. For a no instance, there is no short element in the fiber, so none can be returned. Thus one call on the long word decides SAT for all sufficiently large input lengths. The finitely many remaining lengths have a fixed exhaustive algorithm. Canonizers are the singleton-list case. In that case the least significant bit of the representative's length is exactly the SAT decision bit, since \(S\) is odd and \(L\) is even.

Conversely, under \(P=NP\), start from a given word \(x\) and ask whether a member of the fiber has any chosen length \(j\le |x|\) and specified prefix. This predicate is in NP, since one can check the prefix and evaluate \(F\) explicitly in polynomial time. Search lengths and then greedily choose prefix bits to obtain the shortlex least fiber member. This proves assertion 4.

### 4. Succinct representatives

Given \(Y=F(x)\), choose the long length encoded by the odd output length, if it is odd. Its lookup uses the decoding above. For an even output length \(q\), choose the first undesignated length in \(\{3q,3q+1,\ldots,3q+5\}\). This set contains one such length because it contains \(x\)'s length. The entire construction needs only binary arithmetic polynomial in \(|x|\). The binary representation of \(L\) uses \(O(n\log(n+2))\) bits since \(d\le n\). Return this selected length and \(Y\), with the convention that its expanded representative begins with the triples \((Y_i,0,0)\) and ends with zero padding. This fixed representation depends only on \(Y\). Any requested bit can be computed directly by division of its position by three and comparison with the recorded length. The representative itself may be longer than any fixed polynomial in \(|x|\).

## Theorem 2. Oracle, nonuniform and randomized formulations

For the same \(F\) of Theorem 1, the following hold.

- For every language \(A\), a deterministic polynomial-time explicit canonizer with oracle \(A\) exists if and only if \(\mathrm{SAT}\in P^A\).
- Nonuniform polynomial-size Boolean circuits for explicit canonization exist if and only if \(NP\subseteq P/\mathrm{poly}\). Treat their output as a polynomial number of data bits with a binary length field.
- An always-correct Las Vegas canonizer with expected polynomial running time exists if and only if \(NP=ZPP\).

For the oracle statement, the clock-and-parity extraction still applies to oracle machines, whose clock includes writing the explicit result. Conversely each NP prefix-existence query reduces uniformly to SAT independently of \(A\).

For the nonuniform statement, a polynomial number of output positions imposes the same bound on the lengths of all explicitly represented strings. The choice of \(d\) is independent of input values and can be fixed for the circuit family, and the map from \(\phi\) to its long word is a projection. Hence one output bit of the canonizer, restricted by the projection, gives polynomial-size SAT circuits. Conversely, assuming \(NP\subseteq P/\mathrm{poly}\), there are polynomial-size circuits for the NP prefix-existence query. At input length \(m\), a polynomial-size circuit can unroll length search and greedy prefix search with a fixed polynomial number of queries, using circuits for all relevant query lengths up to the polynomial query bound. The composition is a polynomial-size canonizer.

For the Las Vegas statement, assume the successful outputs of the Las Vegas machine on any fiber always equal one fixed representative. On a short input, the expected running time is at least the length of that representative since every successful computation must explicitly write it. Thus the same clock inequality holds and extracting on the long word gives a zero-error expected polynomial-time SAT algorithm. Conversely, when \(NP=ZPP\), solve each prefix-existence query by a zero-error expected polynomial-time algorithm. Conditional on the prior history, each query has length bounded by a fixed polynomial and its solver may use fresh coins, so the expectation for the sum of the polynomial number of queries is polynomial.

## Theorem 3. Circuit and streaming lower bounds

For each prime \(p\), there is no nonuniform polynomial-size constant-depth Boolean circuit family with unbounded fan-in AND, OR, and \(\mathrm{MOD}_p\) gates and negation that explicitly canonizes \(F\). More generally, it cannot produce the true length parity of a fixed canonizer with polynomial representative lengths.

Fix a distinct prime \(q\). At each input dimension \(m\), encode the predicate \(\sum_{i=1}^m a_i=0\bmod q\) by a fixed bounded fan-in circuit on free primary variables \(u_i\), using a counter modulo \(q\) with a constant number of state bits. Impose the gate equations and accepting output by a fixed 3-CNF template, and pin the \(u_i\) to \(a_i\) by unit clauses. For each \(m\), the string length \(n\) of the resulting formula is fixed independently of \(a\), polynomial in \(m\), and grows at least linearly in \(m\). Choose the sign-bit convention in the encoding so that each pin sign is just \(a_i\). The resulting \(\phi(a)\) is a projection. The composition from \(a\) to \(R_L(Y(\phi(a)))\) is likewise a projection, to a string whose length is polynomial in \(m\) for the fixed \(d\) chosen from the representative-length bound. On these inputs the least significant bit of the canonical representative's length equals \(\mathrm{MOD}_q(a)\), by Theorem 1. Restricting the candidate circuits by these projections therefore yields polynomial-size circuits of the same constant depth for \(\mathrm{MOD}_q\), contrary to the Razborov–Smolensky lower bound. [Smolensky, Algebraic methods in the theory of lower bounds for Boolean circuit complexity](https://people.cs.umass.edu/~immerman/cs601/Smolensky.pdf)

For streaming, consider a deterministic machine that reads the input in \(\pi(\ell)\) or fewer left-to-right passes, stores \(s(\ell)\) bits of mutable state, and writes an explicit canonizer output to a write-only stream. Assume its output length is bounded by some fixed polynomial on every input. Then on infinitely many input lengths \(\ell\),
\[
 \pi(\ell)(s(\ell)+1)\ge
   \Omega\left(\frac{\ell^{1/(d+2)}}{\log(\ell+2)}\right)
\]
for one fixed integer \(d\) determined by that polynomial.

Encode set disjointness on two \(m\)-bit words by the fixed CNF \(\bigwedge_{i=1}^m(\neg u_i\lor\neg v_i)\) followed by unit clauses pinning all \(u_i\), then by unit clauses pinning all \(v_i\). Use ordinary binary variable identifiers, so the formula length \(n\) is \(O(m\log(m+2))\) and fixed by \(m\). In the long input created by the projection, all data depending on the first word precede all data depending on the second since the formula bits come first. Split this input between Alice and Bob at that boundary. On each pass Alice simulates her prefix, passes the machine state and one bit recording parity of the output so far to Bob, and Bob simulates the suffix. If another pass is needed he passes the state and parity back. A constant number of control bits per message suffice to signal early halting. The full input boundary and pass number are public. This deterministic protocol uses at most \(O(\pi(\ell)(s(\ell)+1))\) bits and computes set disjointness by the parity extraction. Its communication is at least \(m\): the \(2^m\) yes inputs \((S,[m]\setminus S)\) have pairwise different transcripts, since any deterministic transcript defines a rectangle and for two distinct \(S,T\) at least one cross pair is a no input. Finally \(\ell=L(n,d)\le C_d(n+2)^{d+2}\), so \(m=\Omega(\ell^{1/(d+2)}/\log(\ell+2))\) along these lengths.

The circuit and pass bounds concern explicit representatives and the stated computational models. The proof of either bound excludes a class of canonizers without requiring a uniform Boolean satisfiability lower bound.

## Theorem 4. An algorithm in terms of incidence cycle rank

For any logspace-uniform local invariant of bounded predicate arity, let \(k(m)\) be the maximum incidence cycle rank over candidate lengths \(0,\ldots,m\). There is a deterministic shortlex canonizer running in \(2^{k(m)}\operatorname{poly}(m)\) time on length \(m\).

Evaluate \(F(x)\) and consider candidate lengths up to \(m\) with matching output length. Work in a fixed candidate incidence graph. A spanning forest omits exactly \(k\) incidence edges, where \(k\le k(m)\). Record the input-variable endpoint of each omitted edge. Guess values for those at most \(k\) variables and substitute them into all predicates. After removing the assigned vertices, the remaining incidence graph is a subgraph of the forest. Root each component. At a variable vertex, for each bit, check all its child messages for that bit. At a predicate vertex, for each bit of its parent, check the constant number of local rows meeting its output target and compatible with all children. At a root, check that some compatible choice exists. This decides feasibility in polynomial time for each guessed assignment. Additional pins on input bits do not add graph edges, so prefix queries use the same bound. Choose the least feasible length and then recover its least word by testing the prefixes. This proves the claim.

In particular, \(k(m)=O(\log(m+2))\) suffices for a polynomial-time canonizer. Theorem 1 gives exact equivalence to \(P=NP\) even under both the stated almost-linear girth and an arbitrarily small fixed positive power bound on the cycle rank.

## Verification scope

The proofs above use an explicit simulation and incidence-graph arguments. The Boolean NAE identities and the short-output length implication have separate Lean proofs. These formal components do not formalize the full complexity claims. The ordinary complexity of Boolean constraint satisfiability and that of general complete invariants provide related settings. [Schaefer, The complexity of satisfiability problems](https://doi.org/10.1145/800133.804350) [Fortnow and Grochow, Complexity Classes of Equivalence Problems Revisited](https://arxiv.org/abs/0907.4775)
