# Hamiltonian-cycle circuits from products across matching blocks

Consider a directed bipartite host with two layers \(U,V\) of equal size \(r\ge1\), with arcs only between layers. Assign independent variables to the arcs. A cycle cover is a supported matching \(\sigma\colon U\to V\) together with a supported matching \(\tau\colon V\to U\). It is Hamiltonian exactly when \(\tau\sigma\) has a single cycle on \(U\). This is the alternating-layer version of the matching connectivity problem. [Cygan, Kratsch and Nederlof](https://arxiv.org/abs/1211.1506)

## A cycle count for independent blocks

Let \(p\) be a full cycle on \(U\), and let \(\mathcal B\) be a noncrossing partition in its cyclic order. Noncrossing means there are no four cyclically alternating elements from two different blocks. Let \(p_B\) be the full cycle obtained by reading the vertices of block \(B\) in their inherited circular order. If a permutation \(q\) preserves every block, write \(q_B\) for its restriction and \(c(\cdot)\) for the number of cycles, including fixed points. Then
\[
c(pq)=1+\sum_{B\in\mathcal B}\big(c(p_Bq_B)-1\big).
\tag{1}
\]
In particular \(pq\) is a full cycle exactly when every \(p_Bq_B\) is one.

To prove (1), cut the circular order at any point and choose a block of minimum span in the resulting linear order. It is an interval. In fact, if a vertex of another block lies strictly between consecutive entries of this block, every vertex of that other block lies in the same gap, or there would be a crossing. Such a block would have smaller span. If there is only one block, the formula is immediate. Otherwise let \(B\) be the indicated proper interval, with first vertex \(v\), last vertex \(w\), and following outside vertex \(z=p(w)\). Inside \(B\), the permutation \(pq\) agrees with \(p_Bq_B\) except that the arc \(q_B^{-1}(w)\to v\) is replaced by an exit to \(z\). The unique outside arc into \(B\) ends at \(v\). Cutting the local cycle through that arc gives a path from \(v\) to the exit. The other \(c(p_Bq_B)-1\) local cycles remain unchanged. Deleting the path and joining its outside predecessor directly to \(z\) yields the product of the contracted full cycle with the restriction of \(q\) to the remaining blocks. Consequently deleting the interval subtracts exactly \(c(p_Bq_B)-1\) cycles. Induct on the number of blocks. Interval decomposition of noncrossing partitions is classical. Here the permutations within each block are arbitrary and the quantity is the full cycle count of their product with \(p\). [Nica and Speicher, noncrossing partitions and interval factorization](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/JACO/Volume6_2/u73u3g107079q080.fulltext.pdf)

## Exact division-free compilation

Suppose the host is given with supported reference matchings \(\sigma_0,\tau_0\) such that \(p=\tau_0\sigma_0\) is a full cycle, and a partition \(\mathcal B\) of \(U\) noncrossing in the order of \(p\). Impose the following checkable block condition. First-layer arcs go from \(B\) to \(\sigma_0(B)\). Second-layer arcs go from \(\sigma_0(B)\) to \(p(B)\). These are rules about all retained arcs. One can discard edges that occur in no supported matching in their own layer by testing polynomially many bipartite matching instances.

Normalize \(\sigma=\sigma_0 d\) and \(\tau=\tau_0\sigma_0 e\sigma_0^{-1}\). Then \(d,e\) both preserve every block, and \(\tau\sigma=p e d\). Conversely the available local matchings may be chosen independently in every block within each layer, because their source and target sets partition each layer. For each \(B\), form the local polynomial
\[
Q_B=\sum_{(d_B,e_B)\text{ supported}\atop p_Be_Bd_B\text{ one cycle}}
       \left(\prod_{u\in B}x_{u,\sigma_0 d_B(u)}\right)
       \left(\prod_{u\in B}y_{\sigma_0(u),p e_B(u)}\right).
\tag{2}
\]
Each monomial uses one local matching from either direction. Equation (1) and independence give the exact formal identity
\[
\operatorname{HC}_G=\prod_{B\in\mathcal B} Q_B .
\tag{3}
\]
Every pair of full supported matchings gives a distinct monomial, and a valid pair appears exactly once. Computing (2) by enumerating the two permutations per block gives a division-free circuit of size \(O(1+\sum_B |B|(|B|!)^2)\), over any field. This is polynomial when the largest block has size \(O(\log r/\log\log r)\), treating bounded \(r\) separately. Given the promise that compatible reference matchings and a partition of the required size exist, \(P=NP\) suffices to find them. Validity of the two reference matchings, the full-cycle order, the block labels, and the arc conditions can all be checked in polynomial time, so the witness is recoverable by NP prefix search.

There is also a one-sided version. Suppose the first-layer arcs split into independent bounded blocks mapping to fixed matching target sets, and the second-layer matchings have an output-sensitive enumeration. For any second matching admitting a Hamiltonian completion, assume that some first completion \(\sigma_0\) orders the first-layer blocks noncrossingly in \(\tau\sigma_0\). Given \(\tau\) and such a completion, apply (1) with \(e=1\), form the first-layer product for that \(\tau\), and multiply by the monomial on the fixed second matching. Sum over the second matchings. Under \(P=NP\), a compatible first completion can be recovered by NP prefix search, and no term is needed when no completion exists. Thus this version can use a different noncrossing order for each of polynomially many second matchings.

## Linear formula and exact exponential dimension in the previous model

For \(m\ge2\), use \(r=3m\) indices in each layer. Let the reference cycle \(p\) follow \(a_i,b_i,c_i,a_{i+1}\) through each consecutive triple \(B_i=\{a_i,b_i,c_i\}\). Identify the two layers so the reference first matching is identity and the reference second matching is \(p\). Set \(s_i=(a_i\ c_i)\). In the first layer allow exactly the edges of the identity and the individual \(s_i\) matchings. In the second allow exactly the edges of the \(p\) matching and the individual \(p s_i\) matchings. Thus a supported first matching is \(s_S=\prod_{i\in S}s_i\) for an arbitrary subset \(S\), and a supported second matching is \(p s_T\) for an arbitrary \(T\). For a single triple, choosing the switch in exactly one layer splits off the two-cycle \(b_i\leftrightarrow c_i\), while matching switch choices restore \(p_{B_i}\). It follows that a full pair is Hamiltonian exactly when \(S=T\).

For block \(i\) let \(L_{i,u}\) and \(R_{i,u}\) be the two families of three-edge monomials on the local matchings in the first and second layer, respectively, where \(u\in\{0,1\}\) is the switch choice. The graph has \(2^m\) Hamiltonian monomials and the exact formula
\[
\operatorname{HC}_G=\prod_{i=1}^m (L_{i,0}R_{i,0}+L_{i,1}R_{i,1}),
\tag{4}
\]
with \(O(m)\) gates. The accompanying Lean file checks the weighted expansion of (4) and the rank calculation for the binary-choice equality matrix over arbitrary fields.

On this same host, the previous sum-of-determinant-filters model has minimum total coefficient-algebra dimension exactly \(2^m\). In that model a term is a determinant with entry \(x_e b_e\) over a finite-dimensional commutative algebra \(A\), followed by a linear functional. For a cover formed by matchings \(S,T\), divide its coefficient by the sign of the cover permutation. Its contribution from a term is a bilinear expression \(\lambda(U_S V_T)\) in the algebra, so the \((S,T)\) coefficient matrix has rank at most \(\dim A\). The target's sign-adjusted matrix is a fixed unit times the \(2^m\)-dimensional identity by (4). Rank subadditivity gives the stated lower bound, including for border representations of bounded total dimension. Equality is attainable by one filter over the group algebra of \((\mathbb Z/2)^m\). Put the \(i\)-th standard basis vector on a designated first-layer switch arc traversed only when \(i\in S\), and similarly on a designated second-layer switch arc for \(T\). The zero label sum occurs exactly when \(S=T\), and extraction from the determinant includes the fixed Hamiltonian sign. This algebra has dimension \(2^m\) in every characteristic.

The product formula gains size by combining local sums on disjoint edge sets before expanding coefficients. The family proves a separation between polynomial product size and exponential total algebra dimension for sums of the earlier determinant filters. It does not give a small block decomposition for an unrestricted host. The Boolean transfer to the full formal Hamiltonian-cycle family remains unresolved.
