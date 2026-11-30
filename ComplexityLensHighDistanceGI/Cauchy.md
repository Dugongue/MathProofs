# Polynomial padding to glue distance \(N^{1-\varepsilon}\)

For a finite simple graph \(G\) with binary adjacency \(A\), its graph glue is \(L_A=\{(x,Ax):x\in\mathbb F_2^{V(G)}\}\). For \(N>0\), define
\[
d_{\rm gl}(G)=\min_{x\ne0}|\operatorname{supp}x\cup\operatorname{supp}Ax|.
\]
The number \(d_{\rm gl}(G)-1\) is the local minimum degree of the graph. The usual expression in terms of the union of a center set and its odd neighborhood is exactly this definition. [Javelle–Mhalla–Perdrix](https://arxiv.org/abs/1204.4564)

**Theorem.** For every fixed \(0<\varepsilon<1\), there is a deterministic polynomial-time mapping \(G\mapsto P(G)\) from nonempty graphs to \(N\)-vertex graphs with \(d_{\rm gl}(P(G))\ge N^{1-\varepsilon}\). For two graphs of equal order, \(P(G)\) and \(P(H)\) are isomorphic exactly when \(G\) and \(H\) are. The original graph is recoverable up to isomorphism by a polynomial-time canonical partition of the padded graph, and every isomorphism of the padded graphs induces an isomorphism of the original graphs. The extension multiplicity is the same for every original isomorphism. The reductions transfer canonical forms and exact counts with polynomial overhead.

## A binary pad that tolerates uniform shifts

Take \(m\ge3\) and \(b=\lceil\log_2(2m)\rceil\). Choose disjoint lists \(\alpha_1,\ldots,\alpha_m\) and \(\beta_1,\ldots,\beta_m\) in \(\mathbb F_{2^b}\). Form the Cauchy matrix
\[
M_{ij}=(\alpha_i-\beta_j)^{-1}
\]
over this field. A deterministic implementation can enumerate monic polynomials of degree \(b\) over \(\mathbb F_2\) and test irreducibility by division by every monic polynomial of positive degree at most \(b/2\). This costs \(2^{O(b)}=\operatorname{poly}(m)\), and field operations and both lists are then computable with the selected basis. Cauchy matrices are classical systematic encoders for generalized Reed–Solomon codes. The following root-bound argument also treats a constant shift. [Roth–Seroussi](https://doi.org/10.1109/TIT.1985.1057113)

Let \(u\in\mathbb F_{2^b}^m\) be nonzero and let \(J\) be the set of its \(t\) nonzero symbols. For any \(c\in\mathbb F_{2^b}\), the entries of \(Mu+c\mathbf 1\) are the values at the \(\alpha_i\) of
\[
c+\sum_{j\in J}\frac{u_j}{z-\beta_j}.
\]
After multiplying by \(\prod_{j\in J}(z-\beta_j)\), the numerator has degree at most \(t\). It is nonzero, since its value at any \(\beta_j\) with \(j\in J\) is \(u_j\prod_{\ell\in J\setminus\{j\}}(\beta_j-\beta_\ell)\ne0\). Therefore at most \(t\) output symbols vanish. The same statement applies to \(M^{\mathsf T}\), by exchanging the two disjoint lists and using characteristic two.

Let \(T\) be the binary matrix of \(M\) after expanding each field symbol in the same \(\mathbb F_2\)-basis. Thus \(T\) has order \(mb\). Its ordinary transpose \(T^{\mathsf T}\) is precisely the binary matrix of \(M^{\mathsf T}\) expanded in the trace-dual basis. Indeed, the binary dot product between the coordinate vectors in these two bases equals the field trace pairing, and a scalar multiplication is self-adjoint for the trace pairing. The pairing is nondegenerate because the trace polynomial \(X+X^2+\cdots+X^{2^{b-1}}\) has degree less than \(2^b\) and is nonzero, so for each \(x\ne0\) there is a \(y\) with \(\operatorname{Tr}(xy)\ne0\). Consequently, in either binary matrix, uniform all-one bits on each output symbol correspond to one common field element. Binary weight is at least the number of nonzero symbols, so for \(D\in\{T,T^{\mathsf T}\}\), nonzero \(w\in\mathbb F_2^{mb}\), and \(\gamma\in\mathbb F_2\) we have
\[
 \operatorname{wt}(w)+\operatorname{wt}(Dw+\gamma\mathbf 1)\ \ge\ m.
\]

Build a bipartite graph on \(p=2mb\) vertices with adjacency \(B_0=\begin{pmatrix}0&T\\T^{\mathsf T}&0\end{pmatrix}\). Given a nonzero binary \(x\) on these vertices, take a side on which \(x\) is nonzero. The preceding weight bound on its input and the opposite-side output implies
\[
|\operatorname{supp}x\cup\operatorname{supp}(B_0x+\gamma\mathbf 1)|\ge m.
\]
The two counted supports lie on different sides, so they are disjoint. Add the edges of a spanning path whose order visits the entire first side and then the entire second side. Write \(B\) for the resulting graph and also for its adjacency. The added-edge matrix has row and column weight at most two, so \((B+B_0)x\) has weight at most \(2\operatorname{wt}(x)\). When \(\operatorname{wt}(x)\ge m/3\) the input support itself contributes at least \(m/3\). Otherwise changing at most \(2\operatorname{wt}(x)\) output bits preserves at least \(m/3\) touched sites. Thus
\[
|\operatorname{supp}x\cup\operatorname{supp}(Bx+\gamma\mathbf 1)|\ge m/3
\qquad(x\ne0,\ \gamma\in\mathbb F_2).
\]
The spanning path makes \(B\) connected. The complement induces a clique minus a path's edges on each side, which is connected since each side has order \(mb\ge5\) and minimum degree at least \(mb-3\). Every \(b\times b\) cross block of \(T\) is the binary matrix of multiplication by a nonzero field element, hence invertible and not the all-ones matrix for \(b\ge2\). There were at least \(m^2\) missing cross edges, and the path adds at most one cross edge. The complement is connected as well.

## Padding and exact decoding

Take \(n=|V(G)|\). Replace every vertex of \(G\) by a copy of \(B\), and put all edges between two blocks exactly when the original two vertices are adjacent. This is the lexicographic product \(G[B]\). For any nonzero glue input pick a block whose input \(x_v\) is nonzero. The output on this block is \(Bx_v+\gamma\mathbf 1\) because each other block contributes uniformly to it. Hence every nonzero glue word has support at least \(m/3\).

A module is a vertex set \(S\) for which each outside vertex is adjacent to all of \(S\) or to none of \(S\). Every block of \(G[B]\) is a module. Suppose a module \(S\) meets two blocks, takes a nonempty proper subset of one block \(C\), and contains \(y\) in another block. Every \(z\in C\setminus S\) has the same adjacency bit to \(y\), given by the corresponding base edge. Since \(z\) is outside the module, its adjacency to every vertex of \(C\cap S\) must be this same bit. Thus the nontrivial cut \(C\cap S,C\setminus S\) is either empty in \(B\) or empty in its complement, contradicting their connectivity. Every module meeting multiple blocks is therefore a union of entire blocks. It follows that the modules of size \(p\) are precisely the individual blocks. In particular, their definition is intrinsic to the output graph once \(p\) is known. [Habib–Paul, modular decomposition](https://arxiv.org/abs/0912.1457)

For an explicit polynomial decoder, start with a pair of vertices and repeatedly add any outside vertex having both an edge and a nonedge to the current set. Every module containing the seed pair must contain each vertex added, and the terminal set is a module by definition. Thus the terminal set is the smallest module containing the pair. It has size at most \(p\) for a pair in one block and at least \(2p\) for a pair in distinct blocks. This computes their partition by scanning pairs, and its quotient is precisely \(G\). Since the output order \(N(n)=2n\,m(n)\,b(n)\) can be chosen strictly increasing, the reduction also permits recovery of the intended \(n\) and \(p\) from the output order by scanning \(n\le N\).

Every original isomorphism lifts using an independent isomorphism of the identical pad graphs at each vertex. Conversely every padded isomorphism induces an original one because it must map modules of size \(p\) to modules of size \(p\), and all interblock adjacencies are encoded by the quotient. For equal base order \(n\),
\[
|\operatorname{Iso}(G[B],H[B])|
 =|\operatorname{Iso}(G,H)|\,|\operatorname{Aut}(B)|^n.
\]
A padded search oracle can therefore recover a source witness by restriction to the quotient. For exact counts, a second oracle call on the padding of the edgeless \(n\)-vertex graph against itself determines the multiplicative factor after division by \(n!\). To compute a canonical form of \(G\) using a canonical form of \(G[B]\), apply the intrinsic partition to that canonical padded form and order the blocks by their smallest canonical site label. The induced labeled quotient is a canonical form and is a relabeling of \(G\).

## Growth exponent and consequence

For fixed \(\varepsilon\), choose an integer \(C>(1-\varepsilon)/\varepsilon\) and set \(m=M\max(2,n)^C\) with constant integer \(M\). This is nondecreasing in \(n\), and the output order \(N=2nmb\) is strictly increasing. For \(n\ge2\) one has \(b\le(\log_2 M+C+2)\log_2 n\). Consequently the ratio of \(m/3\) to \(N^{1-\varepsilon}\) is at least
\[
 \frac{M^\varepsilon}{3\cdot2^{1-\varepsilon}(\log_2 M+C+2)^{1-\varepsilon}}
 \frac{n^{C\varepsilon-(1-\varepsilon)}}{(\log_2 n)^{1-\varepsilon}}.
\]
The factor depending on \(n\) has positive infimum because it is positive and tends to infinity. The first factor tends to infinity with \(M\). For \(n=1\) the ratio also tends to infinity with \(M\), so a single fixed \(M\) suffices. The output order is \(O(n^{C+1}\log n)\) for \(n\ge2\). Equal-order comparisons use the same pad by construction, while different-order or empty comparisons are decidable directly.

Thus GI on graphs satisfying the distance promise is polynomial-time equivalent to ordinary GI, as a promise problem. The forward reduction works for every fixed power below one and does not need an oracle to recognize the promise. It follows that any collection of polynomial-time Lens tests guaranteed to cover this entire distance regime would give a polynomial-time algorithm for unrestricted GI. The result supplies no such collection. The argument uses standard Cauchy encoding and graph substitution, with the transpose-and-constant robustness supplying the guarantee needed for this graph-glue reduction. No novelty priority for the distance threshold is asserted. This is an informal proof.
