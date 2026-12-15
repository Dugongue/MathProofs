# Recovering a coordinate matrix space in unknown bases

Let $U=F^n$, $V=F^m$ with $n,m>0$. Identify $u\otimes v$ with $uv^{\mathsf T}$. Given matrices $S_1,\ldots,S_d$, put $W=\langle S_1,\ldots,S_d\rangle$. Call $W$ **coordinate** if in some bases $a_i,b_j$ it is the span of $a_i b_j^{\mathsf T}$ for the edges $(i,j)$ of a bipartite graph. The two vertex sets are distinguished. Every vertex counts, including isolated vertices.

**Theorem.** Over any field the graph of a coordinate space is unique up to independent permutations of its sides. Over a fixed finite field there is a deterministic polynomial-time algorithm deciding whether a space is coordinate and producing bases and the graph in every positive case. For a varying explicit finite field the algorithm has an expected polynomial-time version, including the dependence on $\log |F|$. The input matrices need not be independent.

The key step is to recover classes of vertices with equal neighborhoods. A basis *within* such a class can be arbitrary. This avoids finding individual matrix units inside a general simple algebra.

## One side at a time

Compute the left idealizer
$$
A=\{X\in M_n(F):XW\subseteq W\}.
$$
This is a unital algebra given by linear equations. For each basis matrix $S$ of $W$ and each $Z$ from a basis of the annihilator under the entrywise pairing, impose $\langle Z,XS\rangle=0$. Compute the other idealizer by applying the same procedure to the transposed space. Under $W\mapsto LWR^{\mathsf T}$ the two idealizers change by conjugation by $L$ and $R$, respectively.

For the proof, work in hidden coordinate bases. Write $N(i)$ for the neighbors of row $i$. The unit $E_{ki}$ lies in $A$ precisely when $N(i)\subseteq N(k)$. Moreover these units span $A$, since multiplying a single edge matrix by $X$ detects each forbidden entry separately. Partition rows into classes $C$ of equal neighborhoods. Order them by a linear extension of increasing inclusion. The algebra is block lower triangular with full diagonal blocks. Every off-diagonal block from $C$ to $D$ is full if $N(C)\subsetneq N(D)$ and zero otherwise.

Use the trace radical
$$
J=\{X\in A \mid \operatorname{tr}(XY)=0\ \text{for all }Y\in A\}.
$$
Cyclicity of trace makes $J$ a two-sided ideal on every input. In the coordinate case it consists exactly of the strictly lower blocks. Indeed, only diagonal blocks contribute to the trace, and pairing against transposed matrix units detects every entry of each diagonal block, even when the characteristic divides its size. Consequently
$$
A/J\simeq\prod_C M_{|C|}(F),\qquad Z(A/J)\simeq\prod_C F.
$$
No general identification of trace and Jacobson radicals is required.

Compute the quotient by elimination on the trace Gram matrix of a basis of $A$. Independent columns select representatives of a quotient basis. Pairings with these representatives give injective linear coordinates on the quotient. An element $x$ is central modulo $J$ exactly when $\operatorname{tr}(x[y,z])=0$ for all quotient basis representatives $y,z$, by cyclicity and the definition of $J$. This gives linear equations for the center.

## Splitting and lifting

On the center, simultaneously split multiplication by its basis elements into common eigenspaces over $F$. In a product of copies of $F$ this produces exactly the coordinate lines, since the basis separates every pair of factors. Normalize a generator $y$ of each line by computing $y^2=c y$ and replacing $y$ by $y/c$. The resulting idempotent $e_C$ has value one at $C$ and zero elsewhere. If a required split or normalization fails, reject. For example, a center of dimension zero or greater than $n$ is impossible here.

For **any** representative $T_C\in A$ of $e_C$, take
$$
H_C=\ker((T_C-I)^n).
$$
The representatives need neither commute nor be idempotent. To see why this works, let $P_C$ be the sum of the original coordinate blocks whose neighborhoods contain $N(C)$, and $P_C^+$ the sum over strict containments. Both are invariant under $A$. On $U/P_C$ the operator $T_C$ is strictly block triangular, hence nilpotent. Thus $H_C\subseteq P_C$. The same nilpotence holds on $P_C^+$, so $H_C\cap P_C^+=0$. Finally $T_C$ has characteristic polynomial $t^{n-|C|}(t-1)^{|C|}$ by its diagonal blocks. The relatively prime factors give $\dim H_C=|C|$ by primary decomposition, also when one exponent is zero. Hence $H_C$ projects isomorphically onto $P_C/P_C^+$.

Pick any basis of each $H_C$. Concatenating in the hidden class order gives a block triangular matrix with invertible diagonal blocks, supported on inclusions of neighborhoods. It belongs to $A$ and takes $W$ onto itself by injectivity and dimension. The actual algorithm can concatenate in any order, which merely permutes rows. Repeat for the right side. The two transformations act independently, so together they retain the graph up to permutations. The class of isolated vertices has empty neighborhood and needs no exception.

This also proves uniqueness. The primitive central idempotents in a product of fields are intrinsic. Fix one computation of representatives and bases. Relative to **each** possible hidden coordinate presentation the preceding argument recovers its graph up to permutations. The computed graph is therefore isomorphic to every such graph.

## Checking the answer and lifting the slice coordinates

In arbitrary inputs reject if the proposed column matrices $L,R$ fail to be square and invertible. Form $M_\ell=L^{-1}S_\ell R^{-\mathsf T}$. Let $E$ be the union of their supports. Accept exactly when $|E|=\dim W$. The transformed span is contained in the coordinate space on $E$, and this dimension test proves equality. Thus recognition remains sound even on inputs where the quotient algebra has a different structure.

The coefficient array $B_{\ell,e}=M_\ell(e)$ has full column rank. For the original tensor $\sum_\ell S_\ell\otimes f_\ell$ in the supplied slice basis, the vectors $\sum_\ell B_{\ell,e}f_\ell$ give independent third-mode factors indexed by edges. Complete them to a basis by elimination. Unused basis vectors account for all slice dependencies. Hence the ordinary three-mode isomorphism problem on coordinate spaces of matching formats reduces to isomorphism of the recovered bipartite graphs. A graph isomorphism permutes the two vertex bases and the edge factors, and the unused third-mode bases can be matched arbitrarily. Conversely the third mode preserves the slice span and the first two modes send one span to the other, so uniqueness forces graph isomorphism.

## Cost and extension

All spaces manipulated have dimensions polynomial in the dense input size. For fixed $q=|F|$, splitting each multiplication operator on each current common eigenspace uses $q$ kernel computations. For varying $q$, on a current block first test $D^q=D$ by repeated squaring for the restricted multiplication operator $D$. Failure permits rejection. Success implies diagonalizability with all eigenvalues in $F$ since $t^q-t$ has simple roots. A scalar restriction needs no split. Otherwise for a block of dimension $h$, choose a uniform polynomial $g$ of degree less than $h$. At two distinct eigenvalues the values of $g$ are independent uniform elements by interpolation. In odd characteristic split by the three values of $g(D)^{(q-1)/2}$. In characteristic two with $q=2^s$ use the two values of $\sum_{i=0}^{s-1}g(D)^{2^i}$. This trace polynomial takes values in the prime field by squaring and is a nonzero linear map over that field since its degree is less than $q$. In either case a fixed pair separates with probability at least one half. Repeat on nonscalar restrictions until all are scalar, then move to the next operator. There are at most $\dim Z(A/J)-1$ successful proper splits overall. This proves the expected bound with standard finite-field arithmetic and uniform sampling.

The identical argument works for a subspace of a product of several tensor factors spanned in unknown bases by a subset of the elementary tensors. For a single factor its neighborhoods are now tuples of the other indices. The idealizer calculation and the lifting proof use only inclusion of these sets. Acting successively on all factors and checking the final support size recovers a multipartite hypergraph, unique up to permutations in each part. This extension assumes dense input.

## Reproducible finite checks

`coordinate.py` implements the deterministic version for prime fields, enumerating field elements. It uses zero-based indices and returns the bases, ordered edges and coefficient array, or `None` if recognition fails. The program `test_hidden.py` compares all 2,825 subspaces of binary two-by-three matrices with direct enumeration of all 64 supports and all $6\cdot168$ pairs of bases. Exactly 586 spaces pass. It checks recovered graphs up to permutations and reconstructs the matrices. A further 200 examples mix the slices and include dependencies over the prime fields of orders 2, 3, 5 and 7.
