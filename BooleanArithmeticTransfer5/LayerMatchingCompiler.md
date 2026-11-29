# Layer-matching circuits versus chronological walk states

Let a directed host have \(m\ge2\) cyclically ordered layers, each of size \(t\ge1\), with arcs only from a layer to its next layer. Give every permitted arc its own indeterminate. A supported cycle cover is a tuple of perfect matchings \(\pi_i\) between consecutive layers. Number the vertices within every layer by \([t]\), so each \(\pi_i\) becomes a permutation. The cover is Hamiltonian exactly when \(\pi_m\cdots\pi_1\) is one cycle on \([t]\). Every cycle of that composition accounts for a cycle of the original cover by following successive circuits through the layers.

**Theorem.** Given the layer decomposition, one can construct a division-free arithmetic circuit of size \(O(m8^t)\) for the full Hamiltonian-cycle polynomial over any field. In particular, \(t=O(\log n)\), where \(n=mt\), gives a polynomial-size uniform circuit. Under \(P=NP\) a decomposition satisfying a specified logarithmic cap can also be found in polynomial time when it exists.

## Exterior-power transfer and exact acceptance

For a permutation \(\pi\), write \(P_\pi e_j=e_{\pi(j)}\) for its matrix acting on column vectors. Let \(\Lambda(P_\pi)\) be the direct sum of all exterior powers, with basis indexed by subsets \(I\subseteq[t]\) in increasing order. Matrix multiplication respects composition.

For layer \(i\), let \(A_i(u,v)\) be its arc-weight matrix, with rows at source vertices, columns at target vertices and zeros for absent arcs. Define the transfer matrix

\[
T_i=\sum_{\pi_i}\Big(\prod_{u\in[t]} A_i(u,\pi_i(u))\Big)\Lambda(P_{\pi_i}).
\]

No permutation enumeration is needed. For equal-sized subsets \(I,J\), the entry at target basis row \(J\) and source basis column \(I\) is

\[
(T_i)_{J,I}
=\det A_i[I,J]\cdot\operatorname{per} A_i[I^c,J^c].
\]

Indeed the exterior entry vanishes unless \(\pi_i(I)=J\). In that case it is the sign of the restriction between the increasing lists \(I,J\), irrespective of the separately chosen complement matching. Summing the two independent matchings proves the product. Entries between different sizes vanish.

Fix a vertex index \(s\in[t]\) and apply the linear functional

\[
\Phi(M)=\sum_{I\subseteq[t]\setminus\{s\}}(-1)^{|I|}M_{I,I}.
\]

On \(\Lambda(P_\pi)\) this is the determinant of the principal submatrix of \(I-P_\pi\) obtained by deleting \(s\), by expanding in principal minors. If \(\pi\) has another cycle besides its cycle through \(s\), that cycle contributes a singular block with zero column sums. If \(\pi\) is one cycle, deleting \(s\) leaves a directed path. Its adjacency matrix in path order is strictly triangular, so the same determinant equals one. This is the elementary permutation case of the rooted matrix-tree cofactor. The test works in every characteristic and uses no scalar division. [Bodlaender–Cygan–Kratsch–Nederlof, determinant and rank methods for connectivity](https://arxiv.org/abs/1211.1505)

Expanding the transfer product gives each supported matching tuple exactly once, with matrix \(\Lambda(P_{\pi_m\cdots\pi_1})\) times its arc monomial. Hence

\[
\operatorname{HC}_G=\Phi(T_m\cdots T_1).
\]

To construct each \(T_i\), compute all matched-size submatrix determinants and permanents by expansion on the first row of each submatrix, sharing the smaller submatrix gates. There are \(\sum_j\binom tj^2\le4^t\) pairs of equally sized index sets and each entry takes at most \(O(t)\) gates. The transfer product is block diagonal by the exterior degree. Naive multiplication costs \(O(\sum_j\binom tj^3)\le O(8^t)\) gates per layer. As \(t4^t\le8^t\), the total is \(O(m8^t)\).

The layer promise is directly checkable. Given an upper bound on \(t\), guess and check the cyclic layer labels of the vertices, common positive size, and next-layer condition on every arc. Under \(P=NP\), recover the labels by prefix search. This search checks the graph structure, and the local minor formula constructs the transfers.

## Exact validation for more general block-ordered realizations

Partition the arcs into ordered blocks \(E_1,\ldots,E_\ell\). In block \(i\), let the alphabet be an explicit list \(\mathcal A_i\) of subsets of \(E_i\). A certificate gives an initial vector \(\lambda\), a final vector \(\rho\), and a scalar matrix \(M_i(S)\) for each symbol \(S\in\mathcal A_i\). Require both of the following:

- Every Hamiltonian cycle has its block projections in the alphabets.
- For every symbol tuple \((S_1,\ldots,S_\ell)\), the scalar \(\lambda M_1(S_1)\cdots M_\ell(S_\ell)\rho\) equals the \(0\)-\(1\) Hamiltonicity indicator of the union of those arcs.

Then replacing every \(M_i(S)\) by \(M_i(S)\prod_{e\in S}X_e\) and summing matrices within each block yields an exact division-free circuit by matrix products. Distinct tuples give distinct monomials because the edge blocks are disjoint. This allows cancellation between paths inside a realization while fixing the coefficient of every represented edge set.

For polynomial-size explicit data and coefficients in a prime field or in binary rationals, validity is in coNP. A missing cycle or an incorrect symbol tuple is a short counterexample. In the rational case clear denominators separately at each layer by multiplying by the product of the displayed denominators, and apply the same procedure to the initial and final vectors. The scaled scalar product is an integer of polynomial bit length: each product uses one entry from each layer and there are at most exponentially many summands with a polynomial-bit count. Thus exact comparison takes polynomial bit time. Under \(P=NP\), a polynomial-size bounded-bit certificate on specified alphabets can be recovered via \(\Sigma_2^P\) prefix search. The cyclic-layer construction uses implicitly described matching alphabets and computes their matrices by the submatrix identity above.

## An exponential chronological gap at width two

Use \(t=2\) and put all four arcs between any pair of successive layers. Write their vertices as \(a_i,b_i\). Each local matching is straight or crossed. The whole cover is Hamiltonian exactly when the number of crossed matchings is odd. Its polynomial therefore has a two-state multiplication and addition recurrence that tracks the parity of the chosen matches, with \(O(m)\) gates.

Now read the arcs in chronological order around a walk rooted at \(a_1\). At the cut after \(m\) arcs, take as prefixes all \(2^{m-1}\) first laps that choose one vertex in each of layers \(2,\ldots,m\) and finish at \(b_1\). For each prefix choose as suffix its complementary second lap, starting at \(b_1\) and ending at \(a_1\). The matrix whose entries test Hamiltonicity of the concatenated words is the identity on these pairs. Matched words visit all vertices once, and a mismatched word repeats one of the internal layer vertices.

At a chronological cut an exact weighted linear realization factors its word coefficient matrix through the states at that cut. Its width is therefore at least \(2^{m-1}\) over every field. A nondeterministic recognizer for the exact word language has the same bound. The prefixes reaching one state and the accepting suffixes from it define a rectangle, and a rectangle contained in an identity matrix covers at most one diagonal entry. This also bounds deterministic continuation states and unambiguous word recognizers. The bound applies to the ordered word language. The layer compiler groups arc choices by matching blocks and computes the commutative edge polynomial. [Nisan, coefficient matrices for noncommutative branching programs](https://doi.org/10.1145/103418.103462)

The same hosts need at least \(m\) fixed exact-once markers. Start with a cycle that uses \(a_i\) on the first lap and \(b_i\) on the second. For each \(i\), replacing the second occurrence in layer \(i\) by \(a_i\) remains a length-\(2m\) closed walk. It repeats \(a_i\) and skips \(b_i\), with all other visit counts unchanged. A fixed marker set must meet every disjoint pair \(\{a_i,b_i\}\).

## A gap from a single separating edge-label group

For an additional family, put two full \(t\)-by-\(t\) links in the cyclic layer host and make every other link the identity matching only. Each cycle cover is now equivalent to two arbitrary permutations \(\sigma,\tau\), and is Hamiltonian exactly when \(\tau\sigma\) is a full cycle. For a separating additive edge labeling in any finite abelian group, the label sums of the \(t!\) first-link matchings must be pairwise distinct. If \(\sigma\ne\sigma'\), put \(d=\sigma^{-1}\sigma'\) and choose \(u\) moved by \(d\). For \(t\ge2\) some full cycle \(c\) sends \(d(u)\) to \(u\). With \(\tau=c\sigma^{-1}\), the first composition is \(c\) and the second is \(cd\), which fixes \(u\). Equal first-link sums would therefore make a Hamiltonian and a non-Hamiltonian cover collide in the group.

Take \(m=2^t\), so the layer circuit is polynomial in \(n=t2^t\). The required size \(t!\) of a single separating group is superpolynomial in \(n\), since \(\log(t!)\) grows as \(t\log t\). Thus the exterior transfer supplies a polynomial circuit even where the explicit separating-group promise fails.

The cofactor and rank principles have established uses in connectivity algorithms. The written result here uses the determinant-permanent factorization of each weighted exterior block and gives explicit separations for the chronological and single-group interfaces. The logarithmic layer-width promise determines the scope of the compiler. No bound on that width is asserted for arbitrary Hamiltonian hosts.
