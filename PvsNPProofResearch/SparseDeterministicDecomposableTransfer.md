# From Boolean model enumerators to sparse deterministic decomposable circuits

## The transfer theorem

For a Boolean circuit \(C\) on the primary inputs \(x_1,\ldots,x_m\), define its accepting-assignment polynomial over a field \(F\) by
\[
E_C(z)=\sum_{a\in\{0,1\}^m:C(a)=1}\prod_{i:a_i=1}z_i.
\]
Take \(|C|\) to count inputs and gates, with fan-in at most two. Fix an integer \(h\geq 0\). A uniform construction produces a bipartite simple graph \(Q\) of maximum degree three, of size polynomial in \(|C|+h\), whose finite girth is at least \(3(6h+2)\). For
\[
R_Q(X)=\bigvee_{vw\in E(Q)}(X_v\land X_w),
\]
a deterministic decomposable circuit of size \(S\) for \(R_Q\) yields an arithmetic circuit over \(F\) of size \((S+1)\operatorname{poly}(|C|+h)\) for \(E_C\). The construction works over every field and permits unrestricted Boolean negation gates in the input representation. Each term of \(R_Q\) has width two, and each variable occurs in at most three terms.

Here a Boolean circuit is decomposable if the child scopes of each AND are disjoint, and deterministic if the children of each OR have disjoint sets of satisfying assignments when placed on their combined variable scope. Through linear-size preprocessing one can take binary AND and OR gates. A scope is the set of variables syntactically present below the gate.

### From circuits to a graph with a prescribed independence cardinality

Make a row for each gate of \(C\). Its entries are the satisfying truth tuples for that gate on its distinct incident wires, including the output wire. For example, a two-input AND has four entries. Add a row pinning the output wire to one. For every primary input add a unary row with its two possible assignments, including for any unused inputs. Build a graph \(G\) with one vertex per row entry. Within every row join all pairs of vertices. Between rows join pairs whose assignments disagree on at least one common wire. Let \(K\) be the number of rows. Give an entry weight \(w_v=z_i\) if it selects \(x_i=1\) in the unary row for input \(i\), and \(w_v=1\) otherwise.

An independent set of size \(K\) selects exactly one entry in every row. Its entries agree on overlaps, and therefore specify a single complete assignment to the circuit wires. Conversely every consistent assignment satisfying all rows selects an independent set of size \(K\). For each assignment to the primary inputs, the values of all gate outputs are uniquely determined by topological evaluation. The output row then accepts precisely the accepting primary assignments. We obtain
\[
E_C(z)=\sum_{\substack{I\subseteq V(G)\\I\text{ independent}\\|I|=K}}\prod_{v\in I}w_v.
\]

### Degree reduction by saturated even cycles

Replace each vertex \(v\) of \(G\) by a fresh even cycle of length \(2d_v\), where \(d_v=\max(2,\deg_G(v))\). Designate one parity class as its ports. Assign each edge at \(v\) a separate port and join the corresponding ports of the two endpoint cycles. Call the resulting graph \(H\). It is simple and has maximum degree three. Mark one port of each cycle. Put weight \(tuw_v\) on the marked port of the cycle for \(v\), and \(t\) on every other vertex. Write \(D=\sum_v d_v\).

An independent set in an even cycle of length \(2d_v\) contains at most \(d_v\) vertices. Equality demands that there be exactly one unselected vertex between each two consecutive selected vertices, so the equality cases are the two alternating sets. Consequently any independent set of \(H\) of total size \(D\) has one of the two alternating states at each cycle. Put \(v\in I\) when the port state is selected. The external edges then enforce precisely the independence of \(I\) in \(G\). This yields a bijection in which the contribution is \(t^D u^{|I|}\prod_{v\in I}w_v\). Extracting \([t^D u^K]\) from the weighted independence polynomial of \(H\) gives \(E_C\).

### Bipartiteness and prescribed girth

Replace every edge of \(H\) by an internally disjoint path of length \(6h+2\). The old vertices lie on one side of a bipartition, because every replacement path has even length. The new degree is at most three. Any cycle in the new graph traverses full replacement paths and contracts to a cycle of \(H\). Its length is at least \(3(6h+2)\).

Let \(s\) be a third auxiliary variable. Along every replacement path give the first \(6h\) internal vertices weight \(-1\) and the last internal vertex weight \(s-1\), in an arbitrary orientation. If an old vertex \(v\) had weight \(q_v\) in \(H\), set its new weight to \(q_vs^{\deg_H(v)}\). For the edge compatibility matrix \(A\) and weight matrix \(D(c)\), use
\[
A=\begin{pmatrix}1&1\\1&0\end{pmatrix},\qquad D(c)=\operatorname{diag}(1,c).
\]
For fixed endpoint bits, summing over the weighted independent choices of internal vertices on a path gives the corresponding entry of \((AD(-1))^{6h}A D(s-1)A\). Multiplying the matrices gives
\[
(AD(-1))^3=-I,\qquad
(AD(-1))^{6h}A D(s-1)A=\begin{pmatrix}s&1\\1&1\end{pmatrix}.
\]
Fix an arbitrary subset \(J\) of the old vertices. Summing over new vertices and including the old weights gives its contribution to the weighted independence polynomial of \(Q\) as
\[
\left(\prod_{v\in J}q_v\right)
s^{\sum_{v\in J}\deg_H(v)+|\{e\in E(H):e\cap J=\varnothing\}|}
=
\left(\prod_{v\in J}q_v\right)s^{L+|E(H[J])|},
\qquad L=|E(H)|.
\]
For the equality, the contribution to the exponent of each old edge is one if zero or one endpoints lie in \(J\), and two if both do. Thus \([s^L]\) on the weighted independence polynomial of \(Q\) gives exactly the weighted independence polynomial of \(H\). The identities are integral, so base change to any field is valid.

### Arithmetization and coefficient extraction

For a gate \(g\) of the deterministic decomposable circuit, let \(W_g\) be its weighted accepting-assignment polynomial on its scope \(V_g\). For any set \(U\) of variables let \(T(U)=\prod_{v\in U}(1+w_v')\), where \(w_v'\) is its chosen weight in \(Q\). The gate recurrences are
\[
W_{X_v}=w_v',\quad W_b=b,\quad
W_{a\land b}=W_a W_b,\quad W_{\lnot a}=T(V_a)-W_a,
\]
\[
W_{a\lor b}=W_aT(V_b\setminus V_a)+W_bT(V_a\setminus V_b).
\]
The product for AND uses decomposability. OR pads the child scopes before adding the disjoint satisfying sets. Negating the output and padding any ambient free variables gives the independence polynomial of \(Q\), since \(R_Q\) is true exactly when the chosen vertices contain some edge.

Perform the computation in the truncated polynomials in \(s,t,u\) over \(F[z]\), reducing modulo \(s^{L+1},t^{D+1},u^{K+1}\). Each entry can be represented by a coefficient array of size \((L+1)(D+1)(K+1)\). A ring addition or subtraction acts coefficientwise, and multiplication is a truncated convolution, so the number of arithmetic gates per original arithmetic operation is polynomial in \(|C|+h\). The coefficient \([s^Lt^Du^K]\) is unchanged by truncation and equals \(E_C\). There are no divisions. The Boolean scopes and graph weights are computed in polynomial time.

This proves the transfer theorem.

## Consequences

1. **Sparse compiled representations inherit enumerator lower bounds.** For any polynomial-size circuit family \(C_n\), take any polynomial-time computable \(h(n)\) polynomially bounded in \(n\). A polynomial-size deterministic decomposable circuit family for the resulting width-two, read-three monotone DNFs gives polynomial-size arithmetic circuits for the accepting-assignment polynomial family over every field. In particular, the reduction applies to the polynomial-size Boolean circuit that checks a directed edge-selection word forms a Hamiltonian cycle. The enumerator is the directed Hamiltonian cycle polynomial with a single multilinear monomial per directed cycle. Hence the all-field circuit bound in the cited formal Hamiltonian-cycle manuscript implies a superpolynomial lower bound for the corresponding explicit sparse DNFs, even at the desired stretched girth. The graph construction and transfer proof are independent of that manuscript.
2. **Universality of the coefficient reduction for Boolean checks.** Any Boolean acceptance check that runs in uniform polynomial time with a prescribed polynomial witness length yields, uniformly in the fixed input, such a sparse graph whose three exact coefficients recover its witness enumerator. The construction first gives the ordinary deterministic Boolean circuit for the check with the fixed input wired in, then applies the theorem. In particular, given an oracle for exact signed-weight independent-set enumeration on these bipartite graphs, polynomially many oracle evaluations suffice for the witness count over \(\mathbb{Q}\) by tensor-product polynomial interpolation. Set all \(z_i=1\) for the count. The three degrees are bounded by the graph size times an absolute constant, weights at integer interpolation points have polynomial bit length, and interpolation can be done in polynomial bit complexity. This provides an exact counting reduction with explicit signed weights and an explicit deterministic decoder.

## References and verification scope

- The recent determinism/decomposability paper compares ordinary DNFs with these circuits and uses an arithmetic lower bound for the permanent. Its explicit comparison uses width-\(n\) terms. The transfer above uses graph DNFs of width two and read at most three with parameterized girth. [DNFs and d-Ds are Superpolynomially Separated](https://arxiv.org/html/2612.05167v1).
- The Hamiltonian-cycle corollary uses the all-field arithmetic lower bound stated in the current linked manuscript. [Formal proofs of the separation of VP from VNP and the nonexistence of arithmetic natural proofs](https://github.com/anthropics/formal-math/blob/vp-vnp/vp-vnp/paper.pdf).
- Exact counting and deterministic decomposable compilation impose additional structure beyond Boolean SAT decision. The transfer theorem and its consequences leave ordinary \(P\) versus \(NP\) unresolved.

