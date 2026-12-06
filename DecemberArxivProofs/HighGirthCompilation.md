# Sparse, high-girth 2-CNFs and 2-DNFs require large deterministic decomposable circuits

December 5, 2026

## Theorems

For a graph \(G\), write \(I_G(z)=\sum_{S\text{ independent}}\prod_{v\in S}z_v\) for its vertex-weighted independent-set polynomial.

**Theorem 1.** For every finite simple graph \(H\) and integer \(g\ge 1\), there is an explicit simple bipartite graph \(G\) of maximum degree three, girth at least \(g\), and \(O(g(|V(H)|+|E(H)|))\) vertices such that \(I_G\) specializes to \((-1)^{|E(H)|}I_H\) by a substitution of variables and constants \(1,-1\). The identity holds over every commutative ring. If needed, one additional isolated vertex of activity \(-2\) absorbs the global sign inside the projection.

**Theorem 2.** Fix \(0<\delta<1\). There are explicit families of monotone 2-CNFs and monotone 2-DNFs on \(N\) variables, each occurring at most three times. Each clause or term has two distinct variables. The clause or term graph is bipartite and has girth at least \(N^\delta\). Every deterministic decomposable Boolean circuit (d-D) for either family, with unary NOT allowed at arbitrary gates, has size at least
\[
\exp\!\left(\Omega_\delta\!\left(\frac{(\log N)^2}{(\log\log N)^2}\right)\right).
\]
This bound uses the November 24 permanent lower bound as an external theorem. Anthropic's November 23 result independently supplies \(\exp(\Omega_\delta((\log N)^{4/3}))\). [OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf) · [Anthropic, *VP ≠ VNP over every field*, Theorem 1.1](https://hexagonmath.org/2611.00954)

**Corollary.** The weighted acceptance sum of any finite Boolean verifier circuit with literal weights is a projection of the ordinary independent-set polynomial of an explicit simple bipartite graph of maximum degree three and any prescribed girth \(g\). A bounded-fan-in verifier gives \(O(g)\) vertices per input and gate. For each fixed \(0<\delta<1\), the construction gives VNP-complete independent-set polynomial families over every field on graphs of maximum degree three, bipartite support, and girth at least \(N^\delta\).

## Signed path construction

Let state 0 mean unselected and state 1 selected. The hard-core edge constraint and the activity matrix of a vertex of weight \(-1\) are
\[
A=\begin{pmatrix}1&1\\1&0\end{pmatrix},
\qquad D=\operatorname{diag}(1,-1).
\]
The transfer matrix of a path sums over its internal states with its endpoint states fixed and their activities excluded. Concatenation at an activity-one vertex multiplies transfer matrices. A three-edge path whose two internal activities are \(-1\) gives
\[
B=ADADA=\begin{pmatrix}-1&0\\0&1\end{pmatrix}.
\]
Adding a fourth edge with activity \(-1\) at the old endpoint gives \(BDA=-A\). Joining two three-edge paths at an activity-one vertex gives \(B^2=I\), the equality constraint. These identities persist in characteristic two, where \(-1=1\).

For each vertex \(v\) of degree \(d>0\), make a chain of \(d\) copies, one for each incidence. For degree zero make one copy. Join consecutive copies by equality paths, and join the appropriate pair of copies for each old edge by an exclusion path with transfer \(-A\). Use distinct internal vertices for all paths. With \(r\ge 0\), use equality paths of length \(6r+6\) and exclusion paths of length \(6r+4\), by preceding the basic paths with \(r\) six-edge equality paths. Give one copy of \(v\) its old activity \(z_v\) and all other copies activity one.

Every copy meets at most one exclusion path and two equality paths. Each internal vertex has degree two. All paths have even length, so the copies can all be on the same side of a bipartition. Any cycle contains an entire path, since its internal vertices have degree two. The girth is therefore at least \(6r+4\), taking the girth of an acyclic graph to be infinite. There are at most \(|V(H)|+2|E(H)|\) copies and at most \(3|E(H)|\) paths. Taking \(r=\lceil g/6\rceil\) gives the size and girth bounds.

Summing internal path states first, the equality transfers retain precisely the assignments constant along each copy chain. The exclusion transfers retain precisely the old independent sets and contribute a factor \(-1\) per old edge. The activities of the remaining independent set \(S\) multiply to \(\prod_{v\in S}z_v\). This proves Theorem 1. If the number of old edges is odd, the isolated-vertex specialization \(1+(-2)=-1\) removes the global sign, since disjoint union multiplies independent-set polynomials.


## A quadratic-size graph for the permanent

Start with \(K_{n,n}\) with edge weights \(X_{ij}\). Replace each original vertex by a path with \(2n-1\) vertices. Its \(n\) odd-position vertices are terminals, one for each original incidence. Each old edge connects its two terminals and carries weight \(X_{ij}\). Internal edges have weight one. Call the resulting simple subcubic graph \(P_n\).

A perfect matching uses exactly one external edge at each terminal path. Its \(n-1\) even-position vertices have only internal neighbors and must match \(n-1\) different odd-position vertices. The one remaining odd-position vertex matches externally. Conversely, removing the chosen terminal leaves two even-length paths, each uniquely matched. Hence the weighted perfect matchings of \(P_n\) sum to \(\operatorname{perm}_n(X)\), with coefficient one per permutation. Both the vertices and edges of \(P_n\) number \(\Theta(n^2)\).

Construct \(H_n\) with an edge vertex for each edge of \(P_n\) and a monitor for each vertex of \(P_n\). Connect two edge vertices if their edges share an endpoint. Connect each monitor to the edge vertices incident at its corresponding endpoint. The monitors are pairwise nonadjacent and have weight \(-1\). Each edge vertex inherits its edge activity. A possible selection of edge vertices forms a matching. For each covered endpoint its monitor is barred from selection, contributing 1. For each uncovered endpoint its monitor contributes \(1-1=0\) by summing its two states. Thus \(I_{H_n}\) under this specialization is exactly \(\operatorname{perm}_n(X)\). Each edge vertex of \(H_n\) has degree at most six, and each monitor has degree at most three. The graph has \(\Theta(n^2)\) vertices and edges and no isolated vertices.

Apply Theorem 1's construction to \(H_n\) and retain its known global sign. For an integer \(k>2\delta/(1-\delta)\), take \(r=n^k\). There are \(\Theta(n^2)\) exclusion paths and \(O(n^2)\) equality paths. The new graph has \(N=\Theta(n^{k+2})\) vertices, no isolates, and girth at least \(6r+4\), which is at least \(N^\delta\) for sufficiently large \(n\). In particular \(\log n=\Theta_\delta(\log N)\).

## Arithmetic simulation of d-D

Let \(V_h\) be the syntactic variable scope of a gate \(h\), and let \(W_h\) be its weighted model sum over that scope. For each variable \(i\) give its two states weights \(w_i(0),w_i(1)\). Put \(T(U)=\prod_{i\in U}(w_i(0)+w_i(1))\). A constant gate contributes its value, and a variable gate contributes \(w_i(1)\). An AND gate multiplies because its two input scopes are disjoint. At a NOT gate with child \(a\), use \(T(V_a)-W_a\). A deterministic OR gate with children \(a,b\) gives
\[
W_a\,T(V_b\setminus V_a)+W_b\,T(V_a\setminus V_b).
\]
The extra factors account for assignments to variables absent from each child. Determinism makes the two expanded sets of models disjoint. At the output, multiply by the missing-variable factor if needed. There are \(O(N(s+1))\) arithmetic gates for a Boolean circuit with \(s\) gates and \(N\) variables. The construction uses addition, subtraction and multiplication and applies to signed activities over any commutative ring.

For the 2-CNF \(\bigwedge_{uv\in E(G)}(x_u\vee x_v)\), zero entries form an independent set. Set \(w_v(0)=z_v\) and \(w_v(1)=1\). For the 2-DNF \(\bigvee_{uv\in E(G)}(y_u\wedge y_v)\), add a NOT at its output, then set \(w_v(0)=1\) and \(w_v(1)=z_v\). Both arithmetic outputs are \(I_G(z)\). After specializing the activities and correcting the sign the arithmetic circuit computes \(\operatorname{perm}_n\) using \(O(N(s+1))\) gates. The cited November 24 theorem lower bounds that circuit over \(\mathbf Q\) by \(\exp(c(\log n)^2/(\log\log n)^2)\) for some \(c>0\). Dividing by the \(O(N)\) overhead and subtracting one preserves the claimed order of the exponent because \(\log N=\Theta_\delta(\log n)\). This proves Theorem 2. The same argument with the November 23 theorem yields the stated weaker rate.


## Weighted Boolean verifiers

Encode each bounded-fan-in gate relation by its constant-size truth-table CNF on its inputs and output, and add a unit clause selecting the verifier's accepting state. Each input has a unique extension to gate values. Give auxiliary variables weight 1 in both states.

For each variable, build two opposite-literal vertices with the corresponding literal activities. Connect the pair and add a \(-1\) monitor adjacent to both. For each clause, add a \(-1\) monitor adjacent to all literals that satisfy the clause. All monitors are pairwise nonadjacent. At most one literal in each pair can be selected. Summing each monitor contributes zero if no adjacent literal was selected and contributes one otherwise. The pair monitors enforce at least one literal per pair, and the clause monitors enforce satisfaction. The resulting ordinary independent-set polynomial specializes to the full weighted acceptance sum. The source graph has linear size in the bounded-fan-in circuit, measured with all input variables. Apply Theorem 1.

For completeness over any field, take the verifier for a single directed Hamiltonian cycle. It checks that each vertex has one incoming and one outgoing selected edge and every vertex is reachable from vertex 1. This predicate has polynomial-size Boolean circuits. Give the selected state of edge \(ij\) weight \(X_{ij}\) and its unselected state weight 1. The weighted acceptance polynomial is the directed Hamiltonian-cycle polynomial, which is VNP-complete under p-projections in every characteristic. Choose \(r\) a sufficiently large fixed power of the size of the source graph to obtain girth at least \(N^\delta\) and polynomial overhead. Membership in VNP follows directly by summing the product of independent-set constraints and selected vertex activities over the Boolean states. [Bürgisser, *Completeness and Reduction in Algebraic Complexity Theory*](https://link.springer.com/book/10.1007/978-3-662-04179-6)

## Prior work and verification

Van Bremen and Pote's December 4 arXiv listing applies a permanent lower bound using extremal-weight models of a width-\(n\) formula. Here the signed paths preserve the full weighted sum and give width two, three occurrences, bipartite clause graphs, and polynomially growing girth. Briquel and Koiran used signed incidence-graph cancellation to establish VNP-completeness for unrestricted bipartite vertex-cover polynomials. Earlier lower bounds for bounded-width formulas in DNNF and structured models concern circuits with different restrictions. Goel's December 4 listing identifies the stronger November 24 permanent bound and applies it over the rationals. [Van Bremen–Pote, arXiv:2612.05167](https://arxiv.org/html/2612.05167v1#S2) · [Briquel–Koiran, *A dichotomy theorem for polynomial evaluation*, §3](https://perso.ens-lyon.fr/pascal.koiran/Publis/mfcs09.dichotomy_theorem.pdf) · [Bova–Capelli–Mengel–Slivovsky, *Expander CNFs have exponential DNNF size*](https://www.lix.polytechnique.fr/~mengel/papers/cnf-to-dnnf-lower-bound.pdf) · [Goel, arXiv:2612.04427, Corollary 1](https://arxiv.org/html/2612.04427v1#S1)

The graph construction, polynomial identities and d-D simulation have written proofs. Lean checks the universal path transfer calculations and monitor cancellation in the accompanying source, with only standard logical axioms. The full graph and arithmetic-circuit claims have written verification.

