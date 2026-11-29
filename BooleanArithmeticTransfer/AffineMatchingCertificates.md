# Affine certificates for exact permanent aggregation

Let \(G\) be a balanced bipartite graph with \(m\) edges. Let \(F_G\colon\mathbb F_2^m\to\{0,1\}\) be its perfect-matching indicator on edge incidence vectors. Fix a prime \(p\), a polynomial \(k\), and a nonnegative integer \(\lambda\).

**Theorem.** Assume \(P=NP\).

1. Given \(A\in\mathbb F_3^{n\times n}\) with support graph \(G\), suppose \(F_G\) agrees pointwise modulo \(3\) with a linear combination of at most \(k(m)\) affine-subspace indicators on \(\mathbb F_2^m\). A deterministic polynomial-time algorithm computes \(\operatorname{per}(A)\) in \(\mathbb F_3\).
2. Suppose \(F_G\) agrees pointwise modulo \(p\) with a linear combination of at most \(k(m)\) affine-subspace indicators, each contained in the perfect-matching set. For each subspace \(B\), let \(G_B\) consist of the edges that occur in \(B\), let \(s_B\) be its number of cycle components, and let \(a_B=\dim B\). If \(\min(a_B,s_B-a_B)\le\lambda\log_2(m+2)\) for every subspace in the combination, a deterministic polynomial-time algorithm constructs a division-free arithmetic circuit over \(\mathbb F_p\) for the full symbolic matching polynomial of \(G\).

## Finding the certificates

The guessed coefficients, affine shifts and basis matrices have polynomial bit length. For a given incidence string one can check membership in the perfect-matching set and in each affine subspace. The existence of a string refuting coefficient agreement is in \(NP\). For part 2 the existence of a string in a guessed piece that fails the matching test also is in \(NP\). Compute the rank of the guessed affine presentation and recover \(G_B\) from the coordinate projections of its shift and basis. Once containment has been checked, the structural argument below shows that \(G_B\) consists of isolated edges and cycles. The bound on dimension or codimension can be tested by comparing \(2^{\min(a_B,s_B-a_B)}\) with \((m+2)^\lambda\).

The existence of a valid certificate with any prescribed binary prefix is in \(\Sigma_2^P\). Under \(P=NP\) these queries are in \(P\). Fix the certificate's bits successively. Coefficients of zero allow padding short presentations to a fixed polynomial length. Ignore zero-coefficient pieces when testing containment in the matching set and the structural conditions in Part 2.

## Evaluating the numeric certificate

Over \(\mathbb F_3\) every nonzero matrix entry equals \(+1\) or \(-1\). Mark the negative entries by \(u\in\mathbb F_2^m\). The weight of any incidence string \(z\) is \((-1)^{u\cdot z}\), so an affine term \(b+L\) contributes

\[
\sum_{z\in b+L}(-1)^{u\cdot z}=
\begin{cases}
(-1)^{u\cdot b}2^{\dim L},&u\cdot L=0,\\
0,&u\cdot L\ne0.
\end{cases}
\]

For the second line, translation by an element of \(L\) of odd sign pairs each term with its additive inverse. Gaussian elimination gives the dimension of \(L\) and tests the linear functional on a basis. Multiply each resulting sum by its certificate coefficient and add in \(\mathbb F_3\).

One sufficient instance of the numeric hypothesis is a cover of the matching set by \(k_0(m)\) affine pieces with overlap bounded by a fixed constant \(d\). Intersections of affine sets are affine or empty. At a point belonging to \(j\le d\) pieces, inclusion-exclusion truncated after order \(d\) has coefficient \(1\) if \(j>0\), and coefficient \(0\) otherwise. This gives a linear certificate of polynomial size from which the algorithm can recover a valid certificate.

## Compiling the symbolic certificate

At each vertex the coordinate projection of \(B\) consists of one-hot vectors and is affine. Three distinct one-hot vectors would yield a three-hot vector by summing them over \(\mathbb F_2\), since an affine subspace is closed under triple sums. Therefore at most two edges incident to a vertex occur in \(B\). A vertex with just one possible edge forces that edge in every matching in \(B\), and its other endpoint then has degree one. The remaining components are even cycles. Each perfect matching of \(G_B\) chooses one of two alternations independently on every cycle and uses all the forced edges.

Choose one edge from each cycle. Its incidence coordinate defines one bit of \(z\in\mathbb F_2^{s_B}\). All the other edge coordinates equal one of these bits, its translate by one, or a constant. Thus the full matching set of \(G_B\) is affinely isomorphic to \(\mathbb F_2^{s_B}\). Under this isomorphism, \(B\) becomes an affine system \(Hz=b\) of rank \(t=s_B-a_B\), which can be computed by Gaussian elimination.

- If \(a_B\le\lambda\log_2(m+2)\), enumerate the at most \(2^{a_B}\) affine points and add their matching monomials.
- If \(t\le\lambda\log_2(m+2)\), let \(A_i,B_i\) be the two alternating monomials on cycle \(i\), and let \(h_i\) be column \(i\) of \(H\). Maintain a circuit value \(D_i(y)\) for every syndrome \(y\in\mathbb F_2^t\), starting with \(D_0(0)=1\) and all other entries zero. The two possible choices on the next cycle give
  \[
  D_{i+1}(y)=A_{i+1}D_i(y)+B_{i+1}D_i(y+h_{i+1}).
  \]
  Multiply \(D_{s_B}(b)\) by the monomial of the forced edges.

Both constructions have polynomial size, use no division, and have output degree \(n\). Distinct matchings have distinct squarefree monomials. Therefore equality of incidence coefficients modulo \(p\) gives the symbolic polynomial identity, and summing the piece circuits with the certificate coefficients completes the construction.

## A family satisfying the hypothesis

Keep only edges that occur in some perfect matching, using one forced-edge matching test per edge. Let \(S\) comprise the rows of the resulting graph with degree greater than two. If the product of their degrees is polynomial in \(m\), enumerate choices of one incident edge for each row in \(S\), rejecting choices that use a column twice. In each branch delete its matched endpoints, keep only residual allowed edges, and discard the branch if it has no perfect matching.

In every surviving branch each component is balanced. A degree-one vertex is incident to a forced isolated edge because every retained edge occurs in a matching. In each other component the left degrees are at most two, the right degrees are at least two, and the two sides have the same size. Summing degrees shows all degrees equal two, so the component is an even cycle. Reinsert the forced edges. The branch matchings therefore form a full affine matching cube, and distinct branches are disjoint. This family includes graphs with exponentially many perfect matchings, such as a disjoint union of even cycles. Its particular certificate is found directly in polynomial time.

The theorem gives a sufficient condition at the level of matching incidence, and the symbolic conclusion follows by explicit circuit construction. This is a written proof.
