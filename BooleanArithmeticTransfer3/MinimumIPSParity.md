# Minimum unrestricted IPS refutations of binary parity contradictions

Work over 𝔽₂. An IPS refutation of f_1=⋯=f_m=0 is a division-free binary arithmetic circuit C(x,y) with formal identities C(x,0)=0 and C(x,f(x))=1. Measure size by the number of arithmetic gates, excluding input leaves. Boolean axioms may be present. The results below concern the minimum over all valid circuit layouts and degrees. [Grochow and Pitassi, definition of IPS](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf)

## 1. Exact optimization for affine equations

For an inconsistent system A x=b over 𝔽₂ put
$$
w(A,b)=\min\{\operatorname{wt}(\lambda):A^{\mathsf T}\lambda=0,\ b^{\mathsf T}\lambda=1\}.
$$
The minimum IPS gate count is exactly w(A,b)−1. The minimum depth, with input leaves at depth zero, is exactly ⌈log₂ w(A,b)⌉. Both are attained by the same linear certificate, using a balanced binary addition tree on the axiom placeholders selected by an optimal λ.

For the upper bound, an inconsistent system has such a λ by Gaussian elimination. The binary sum of its selected axiom placeholders has the two required formal identities. For the lower bound, take any refutation and retain the directed circuit feeding its output. If a set of referenced affine axioms had a common 𝔽₂-solution, evaluate x at that solution. Every referenced affine placeholder would evaluate to zero, and so would every Boolean placeholder. The first IPS identity would give output zero and the second output one. Thus the referenced affine rows form an inconsistent subsystem. Gaussian elimination on those rows gives a λ supported within them, so the circuit references at least w(A,b) distinct affine placeholders.

A connected single-output circuit with s binary internal gates can reference at most s+1 distinct leaves. In fact the live DAG has at most 2s incoming wires and at least s+r−1 wires if it has s gates and r leaves, by connectedness of its undirected graph. This reasoning also handles fan-out, shared repeated inputs and any unused placeholders. Likewise a binary circuit of depth d can reference at most 2^d distinct leaves, by expanding the output into a tree. These facts give the claimed lower bounds. Gaussian elimination extracts a contradiction using at most s+1 rows from any valid s-gate refutation by looking only at its live affine placeholder set.

The exact optimum has a coding interpretation. Given a binary parity-check matrix H and a feasible syndrome u, take as affine axioms
$$
H_j^{\mathsf T}x=0\quad\text{for each column }H_j,\qquad
u^{\mathsf T}x=1.
$$
Every binary contradiction must select the last row. The other selected columns sum to u. Thus the IPS gate optimum equals the syndrome distance min{wt(e): H e=u}, and any valid proof with s gates gives such an e of weight at most s. Conversely any such e gives a valid refutation of that many gates. A feasible e, such as the original received word when u is a nearest-codeword syndrome, supplies a short proof independently of the optimum. The reverse reduction follows from taking the coset of the homogeneous kernel of the system defining λ. [Berlekamp, McEliece and van Tilborg on decoding complexity](https://authors.library.caltech.edu/records/aw9vs-ann16)

## 2. A sharp arity boundary under a transparent inconsistency promise

**At most two variables per affine row.** View each row as an undirected edge labelled by its right-hand side. Represent each unary row by an edge to one new graph vertex and each constant row by a loop there. Parallel edges are permitted. A contradiction vector selects a subgraph of even degree at all variable vertices and therefore also at the extra vertex. It has odd sum of edge labels. Decomposing an even subgraph into cycles shows that it contains an odd-labelled cycle, and every such cycle gives a contradiction. Thus w(A,b) is the length of a shortest odd-labelled cycle.

This length and a minimum contradiction can be found in polynomial time. Form the double cover with vertices (v,p) for p∈𝔽₂, in which an edge of label b joins (u,p) to (v,p+b). Search for a shortest path from (v,0) to (v,1) over all v. Its projection is an odd-labelled closed walk. Keeping the edges of odd traversal multiplicity gives an odd-labelled even subgraph with at most that many edges, so the shortest such path has the same length as the minimum contradiction. This also treats loops and parallel edges. Together with Section 1 this gives polynomial-time exact proof optimization.

**Exactly three distinct variables per affine row.** The budget decision problem becomes NP-complete even when each variable occurs in at most three affine rows, any two rows share at most one variable, exactly one right-hand side is one, and a valid linear refutation is provided. The restrictions refer to the affine rows and exclude any automatically present Boolean axioms.

Here is an explicit reduction from restricted Exact Cover by Three Sets, where a universe of m=3q elements is given and every element belongs to exactly three candidate triples. [Gonzalez, Appendix A](https://sites.cs.ucsb.edu/~teo/papers/TCS-ktmm.pdf)

First define two homogeneous parity gadgets. For a connected simple graph on guard rows, give each edge a new internal variable and include it in both endpoint rows. Selecting a subset of the guard rows cancels every internal variable only if the selection is constant across the graph. Thus it uses either all guard rows or none.

- A distinguished pad in one row can be forced to zero using five guard rows. Use K₅ with edges 01, 02 and 34 removed and put the pad in row 0. This produces exactly three distinct variables in each row, and the sum of all five rows is the distinguished pad.
- Two distinguished pads can be forced equal using four guard rows. Use K₄ with edge 01 removed and put one pad in row 0 and the other in row 1. All rows are ternary and their sum is the sum of the two pads.

Give each element of the exact-cover universe five leaf ports. Four of them are the three occurrences in candidate triples and one fallback port. Arrange those four leaves in a full height-two binary tree. Join the root by one more edge to the fifth, target port. Each tree edge imposes equality between its endpoint variables by adding a fresh zero pad to that equality and using the five-row gadget. In a binary contradiction vector, selecting the equality row costs six rows including its guard, and omitting it costs zero rows.

For every candidate triple add one homogeneous equation which sums its three designated occurrence ports. For each element add a fallback equation summing its fallback port and two fresh pads with the four-row equal-pad gadget. Selecting that row costs five rows including the guard. Add a parity chain of m−1 equations to require that the sum of all m target ports be one. Specifically, with target ports t_1,…,t_m, introduce p_2,…,p_(m−1), require p_2+t_1+t_2=0 and p_j+p_(j−1)+t_j=0 for 3≤j≤m−1, and require p_(m−1)+t_m+a=1. Force the final fresh pad a to zero by its own five-row gadget. This is the sole inhomogeneous row.

Any binary contradiction selects the last chain row because it is inhomogeneous. The private p variables force selection of the entire chain and its terminal guard, for a total of m+4 rows. For a fixed element let k_i be the number of its selected external occurrence and fallback equations. The selected tree edges must have odd degree in the selected external ports and even degree in all other tree vertices. The selected target chain marks the target port, so k_i is odd. In a tree, each edge is selected exactly when the number of marked ports on one side is odd, by summing its vertex parities on that side. Thus exactly k_i+2 equality edges are chosen: the target edge, k_i individual occurrence or fallback edges, and precisely one of the two edges from the root to a child because k_i is odd.

Let T be the number of selected triples and F the number of selected fallbacks. Then Σ_i k_i=3T+F≥m. Because each equality costs six rows and each fallback costs five, the contradiction support is at least
$$
(m+4)+18m+T+5F=19m+4+T+5F.
$$
An exact cover attains 19m+4+q rows by using its q triples, no fallbacks, and exactly three equality edges per element. Conversely a contradiction using at most 19m+4+q rows has T+5F≤q. The inequalities
$$
3q\le 3T+F\le 3(T+5F)-14F\le 3q-14F
$$
force F=0 and T=q. Each k_i must then equal one, giving an exact cover. Section 1 therefore gives the exact decision threshold 19m+3+q for unrestricted IPS gates.

Using all fallback equations gives an explicit contradiction independently of the exact-cover answer. It selects no triple, three equality edges per element, and the same target chain and guards. It can be supplied as a linear proof with 24m+3 gates. Every tree variable has degree at most three in the equations, as ports occur once in the tree and once externally. Guard edge variables occur twice, pads occur in one guard and their main equation, and chain auxiliaries occur twice. The use of fresh variables in every guard and distinct occurrence ports in the triples makes any two affine rows share at most one variable. Every equation has exactly three distinct variables. Membership in NP follows by checking a guessed binary contradiction with no need for a PIT test. This proves the promised NP-completeness.

## 3. Constant-factor hardness for ordinary unsatisfiable 3-CNFs

For every fixed α≥1, polynomial-time construction of a valid IPS refutation within factor α of the minimum gate count for unsatisfiable 3-CNFs would imply P=NP. This remains true when a valid polynomial-size linear IPS refutation is included in the input. In this statement 3-CNF means clauses of width at most three.

Start with the nearest-codeword encoding from Section 1 and let d≥1 be the optimum syndrome weight. The case d=0 can be recognized and solved directly. Suppose x has ℓ variables. Give each affine equation its own ℓ-row prefix-sum chain, including rows for zero coefficients. With coefficients v_i and right-hand side b, the chain asserts p_1+v_1 x_1=0, then p_i+p_(i−1)+v_i x_i=0, and finally p_(ℓ−1)+v_ℓ x_ℓ=b. For ℓ=1 use the single original row. All chains have length ℓ and arity at most three. In any binary contradiction on a subset of these rows, the private auxiliary variables force every chain used to be used in full. Consequently the minimum contradiction support for the affine chains is exactly ℓ(d+1).

Translate each affine row into the clauses forbidding its invalid Boolean assignments. There are at most four clauses per row. The sum over 𝔽₂ of the standard clause-falsity polynomials for a row is its affine polynomial: both sides are multilinear and on the Boolean cube the sum is exactly the indicator that the row is violated. Thus the affine contradiction using ℓ(d+1) rows gives a valid linear IPS proof for the encoded CNF with at most 4ℓ(d+1)−1 gates. The known feasible syndrome vector used in the reduction gives a polynomial-size valid proof without computing d, so a starting proof can be supplied.

Given any valid s-gate refutation of that CNF, collect the affine chain rows from which its reachable clause placeholders came. If those rows had an 𝔽₂-solution, then the reachable clauses and every Boolean axiom would be satisfied, contradicting the two IPS identities. Thus Gaussian elimination extracts a contradiction supported in the collected rows. There are at most s+1 such rows by the circuit leaf bound. This yields a feasible syndrome error vector of weight at most (s+1)/ℓ−1. An α-approximate proof therefore gives an 8α-approximate nearest codeword, since d≥1. Binary nearest codeword is NP-hard to approximate within every constant factor. [Arora, Babai, Stern and Sweedyk](https://doi.org/10.1006/jcss.1997.1472)

## Scope and prior work

The fixed-field proof search implication has two directions. A deterministic polynomial-time exact minimizer on the promised affine families would decide an NP-complete problem. Under P=NP, the affine optimization problem is solvable by searching the NP witness λ, and the same assumption gives exact output-sensitive arbitrary IPS search by the separate finite-field PIT argument. The NP-hardness here is for exact or approximate *minimum proof size*. It does not imply nonautomatability in the sense of finding some proof in time polynomial in the optimum, as the reductions already supply a polynomial-size proof.

The coding duality uses classical nearest-codeword hardness. Earlier work gives proof-length approximation hardness for Frege, extended Frege, resolution and polynomial calculus, and automatability lower bounds for several algebraic proof systems. The circuit leaf argument here yields an exact affine IPS optimum without needing to check a purported proof circuit. The sparse promise and the XOR-to-CNF approximation transfer use that same argument for unrestricted IPS. Priority for the particular IPS formulations is provisional. [Alekhnovich, Buss, Moran and Pitassi](https://mathweb.ucsd.edu/~sbuss/ResearchWeb/kproveApprox/jslnearfinal.pdf) · [de Rezende, Göös, Nordström, Pitassi, Robere and Sokolov](https://doi.org/10.1145/3406325.3451080)
