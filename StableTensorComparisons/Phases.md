# Weighted cancellation and a free family with identical cut spectra

Work over the complex numbers with labeled legs and products grouped by leg. Degeneration means inclusion in the Zariski closure of the independent local GL orbit. A catalyst is any common nonzero tensor of the same order and arbitrary finite dimensions.

**Theorem.** There is a continuum of four-party unit-norm tensors of local dimension four such that at each length all products of generators have identical singular spectra across every cut, flat on their nonzero parts. Two products of equal length admit a degeneration in either direction after adjoining any common catalyst exactly when their multisets of generators coincide. In particular they generate a free commutative monoid up to local equivalence, since dimensions distinguish lengths.

## Weighted tests

Write $G=\mathbb C^\times/\mu_\infty$, quotienting by all roots of unity. For a relation $R$ on $k$ finite sorts with nonzero weights $w_e$ put

$$
D(R,w)=\sum_{e\in R}w_e\bigotimes_{i=1}^k(e_{e_i}\otimes e_{e_i}).
$$

Assume the unduplicated weighted array has full individual flattening ranks. Equivalently the image on each pair by contraction of other legs is the whole diagonal span. This persists under products.

For any finite test relation $H$ on the same number of sorts choose integer exponents $m_e$ summing to zero at every vertex (label in one sort). Form the multiset in $G$

$$
M_H(R,w)=\left[\prod_{e\in H}w_{f(e)}^{m_e}\bmod\mu_\infty\ \middle|\ f:H\to R\right]
$$

over all sort-preserving homomorphisms. Products of weighted arrays give multiplicative convolution.

**Lemma.** Equivalence after adjoining any common catalyst implies equality of these multisets, even if equivalence occurs only at equal positive powers.

Restrict each leg to its intrinsic support. For a pair image $U\subset A\otimes B$ consider the algebra of pairs $(P,Q)$ satisfying $(P\otimes1)u=(1\otimes Q)u$ for all $u\in U$, with opposite multiplication in the second position. Its primitive central idempotents give matched decompositions of both legs. Indeed the center is finite-dimensional commutative, both projections are faithful by full supports, and matching idempotents act identically on $U$. Local transformations conjugate the algebra.

Record as a relation $S$ the tuples of blocks with nonzero catalyst projection, retaining each tensor $C_s$ in its ambient block spaces. For the diagonal span of size $n$ tensored with $U$ the algebra is a product of $n$ copies of the algebra for $U$. Test on a single diagonal copy. Off-diagonal entries vanish because the two sides land in disjoint mismatch positions and supports are full. Since paired images tensor, the product has intrinsic relation $R\times S$ with tensors $w_e C_s$. Equivalence transports this data by block permutations and invertible maps on each block leg.

Fix a projected nonzero tensor $D=C_{s_0}$. On any such data consider homomorphisms from $H$ to the block relation. Keep a test if its vertex spaces can be identified with the corresponding spaces of $D$ by invertible maps taking each tuple tensor to $a_eD$. Use one pair of maps per test vertex shared over all its incident tuples. Distinct test vertices with the same image may use different maps. Record $\prod_e a_e^{m_e}$ in $G$.

This value is intrinsic. Two choices differ by an element of the algebraic group of vertex maps preserving the line of $D$ on every tuple. The resulting scalar character with exponents $m_e$ has zero differential. Apply a functional taking $D$ to one to each infinitesimal equation. The derivative of the tuple scalar becomes a sum of vertex contributions, which cancel by the exponent conditions. In characteristic zero such a character is trivial on the identity component, hence has finite image. This explains the torsion quotient.

The product's recorded multiset is the convolution of $M_H(R,w)$ with the catalyst's recorded multiset. The latter is nonempty by mapping each sort constantly to its block in $s_0$. It cancels since a finitely generated subgroup of $G$ is free abelian, so convolution on the elements involved is multiplication in a Laurent polynomial domain. Equal positive powers of nonnegative multisets have unique roots by factoring the difference of powers in that domain. This proves the lemma.

**Reconstruction.** In fact catalytic equivalence forces a sortwise isomorphism matching weights in $G$ up to vertex factors. For each test take a basis of its lattice of balanced exponents. The joint multiset of corresponding values follows from all integer combinations. On the finite union of candidate vectors some combination separates distinct vectors, as each collision condition is a proper rational subspace in free abelian coordinates. Recover injective tests by inclusion-exclusion on same-sort collisions. For quotient tests add exponents on merged tuples, retaining balance. Testing each source gives injections both ways, hence isomorphisms, and matching the identity test gives one isomorphism matching all basis values simultaneously. The weight discrepancy kills the integer kernel of the vertex-by-tuple incidence matrix, so factors through its image lattice. Extend to the vertex lattice by Smith normal form and divisibility of $G$. The extension gives the vertex factors. No converse concerning torsion is claimed.

## Four parties

Use the classical complex Hadamard family

$$
H(z)=\begin{pmatrix}
1&1&1&1\\
1&-1&z&-z\\
1&1&-1&-1\\
1&-1&-z&z
\end{pmatrix},\qquad |z|=1.
$$

Take $T_z=D(H(z))/4$ on the full two-sort relation. The rows are orthogonal of norm two. A cut separating the two intact pairs has four equal singular values. Splitting both gives a permuted diagonal matrix with sixteen equal singular values. Splitting one isolates one leg up to complement and gives four equal singular values. Products multiply the spectra. In particular all tensors are balanced.

Choose continuum many phases independent in $G$, by exponentiating $2\pi i$ times the elements other than one of a rational basis of the reals containing one. Use a two-by-two rectangle test with alternating signs, the classical cross-ratio invariant. Every ratio in $G$ is a power of $z$ with exponent zero or plus or minus one, since the variable entries form a rectangle. Both signs occur. The largest exponent on each generator in the convolution is exactly its multiplicity. Thus cancellation recovers the full multiset.

Finally the product of a duplicated invertible entrywise nonzero square matrix with a fixed catalyst has orbit dimension independent of the matrix at fixed size. For concise catalyst legs an infinitesimal stabilizer preserves each paired image infinitesimally. The mismatch argument forces block diagonality by matrix label. At each entry divide by its nonzero weight to obtain $A_x+B_y=0$, where the terms are the actions of the two corresponding pairs of generators on the catalyst. This system is independent of the matrix. For unused dimensions columns on unused spaces are free and components from used to unused spaces vanish by concision. Stabilizers have Lie algebra dimension in characteristic zero and strict orbit boundaries have smaller orbit dimension. Products here are invertible entrywise nonzero Kronecker matrices, proving the theorem.

## A fixed Latin support

The same free-family conclusion holds on six legs of size three. Use $z=x+y$ over $\mathbb Z/3$, placing a variable phase only at the origin and dividing the duplicated tensor by three. The test on this same relation has exponent one on $y=x$, minus one on $y=x+1$, zero elsewhere. All label sums vanish. The identity contributes exponent one on the phase and the maximum is a fixed positive integer, so the same maximum argument recovers multiplicities. Spectra are phase-independent: after fixing labels split across a cut, the side seeing at least two distinct sorts determines a tuple, and the rows on the opposite side have disjoint supports of uniform size by the Latin property. For products the stabilizer equations become $A_x+B_y+C_{x+y}=0$ on the product group. Averaging over either input forces all three lists constant, independently of phases. Thus the same dimension argument applies.

For the classical matrices and equivalence invariants see Tadej and Życzkowski, [A concise guide to complex Hadamard matrices](https://arxiv.org/abs/quant-ph/0512154). The additional step is recovery through arbitrary tensor catalysts.
