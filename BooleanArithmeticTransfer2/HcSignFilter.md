# Sign filters for the Hamiltonian-cycle polynomial

Let \(G\) be a directed \(n\)-vertex host and let \(X\) have independent variables on its permitted arcs and zeros elsewhere. Work over a field of characteristic different from two in which \(n\) is nonzero. A closed directed walk of length \(n\) has a vector \(b\in\mathbb F_2^n\) of vertex visit parities, counting the tail at each step. Write \(\mathbf 1\) for the all-one vector. Define the parity defect set
\[
E_G=\{b+\mathbf 1:b \text{ is the visit parity vector of a non-Hamiltonian closed walk of length } n\}.
\]
No element of \(E_G\) is zero. If each of the \(n\) visit counts is odd, their sum \(n\) forces every count to be one.

## A sufficient compiler

Suppose \(H\le\mathbb F_2^n\) has dimension \(r\) and \(H^\perp\cap E_G=\varnothing\). For \(h\in H\), put \(D_h=\operatorname{diag}((-1)^{h_1},\ldots,(-1)^{h_n})\). Then
\[
\operatorname{HC}_G(X)=
\frac{1}{n\,2^r}\sum_{h\in H}(-1)^{h\cdot\mathbf 1}
               \operatorname{tr}\big((D_h X)^n\big).
\tag{1}
\]
For each walk the signed average of its factor equals the average of \((-1)^{h\cdot(b+\mathbf 1)}\). This is one when the defect is orthogonal to \(H\) and zero otherwise, by pairing \(h\) with \(h+h_0\) for any \(h_0\) with nonzero pairing. Exactly the Hamiltonian walks survive. Each Hamiltonian monomial is counted in \(n\) cyclic starting positions. Matrix multiplication and repeated squaring therefore give a division-free circuit of size \(O(2^r n^3\log(n+1))\), with the inverse of \(n\,2^r\) used as a field constant.

For \(r=O(\log n)\), \(P=NP\) suffices to find the required \(H\) when it exists. A proposed basis is invalid exactly when a polynomial-length closed walk of length \(n\) has a nonzero defect orthogonal to all basis vectors. A witness to invalidity can be checked by inspecting the arcs and visit parities. Existence of a valid basis with a prescribed prefix is a \(\Sigma_2^P\) predicate. Under \(P=NP\) it is in P, and prefix search finds the basis. A small defect set gives an existential example of a small filter. For independent uniform proposed check vectors, a fixed nonzero defect passes all \(r\) checks with probability \(2^{-r}\). The union bound gives a filter if \(2^r>|E_G|\), with any redundant checks deleted.

Some hosts admit one check even when the defect set is exponentially large. Use the directed cycle \(0\to1\to\cdots\to n-1\to0\) and add all backward arcs and self-loops inside the linear interval from \(1\) to \(n-1\). The only arcs entering and leaving \(0\) are the original cycle arcs. A length-\(n\) closed walk visiting \(0\) has to traverse a full segment between two consecutive visits to \(0\). That segment needs at least \(n\) steps, because internal forward progress is at most one at a time. Equality forces the original Hamiltonian cycle. Hence the single check at vertex \(0\) rejects every nonzero defect. For \(n=3q\), \(q\ge2\), choose the internal cycle on vertices \(1,\ldots,2q\), using its backward closing arc. Choose \(q\) of those vertices at which to use one self-loop. The resulting closed length-\(n\) walks exhibit \(\binom{2q}{q}\) distinct defects, all removed by that same check.

## Exact size of the sign dictionary on the complete host

Consider the complete directed host with loops and \(n\ge4\). In this paragraph a sign term is the signed trace
\[
(-1)^{h\cdot\mathbf 1}\operatorname{tr}\big((D_h X)^n\big)
\]
for a fixed \(h\). The parity defects lie in the even-weight subspace. Every vector of that subspace occurs, including zero. To realize one, prescribe odd visit counts on its complementary vertex set and even counts on the defect's vertices. Start with one visit to each prescribed odd vertex and add the remaining even number of visits to one such vertex if there are at least two of them. If there is only one odd vertex, give it one visit and give a second vertex the remaining even count. If there are no odd vertices, give two vertices counts \(2\) and \(n-2\). In all cases with at least two visited vertices use a directed cycle on them and add the specified loops in a single run at each vertex. The corresponding edge multiset admits one cyclic traversal up to rotation, so its trace coefficient is \(n\), nonzero in the field. For defect zero this is a Hamiltonian monomial.

The sign terms are indexed up to adding the all-one vector to \(h\). This change multiplies the trace and the outside sign by the same factor \((-1)^n\), leaving the term unchanged. The character group of the resulting quotient of \(\mathbb F_2^n\) is the even-weight subspace. Comparing the particular monomial for each defect proves that a coefficient vector for an exact representation of \(\operatorname{HC}_G\) has a prescribed Fourier transform. It is \(1/n\) at the zero defect and zero at all nonzero defects. Fourier inversion over the field is valid because \(2^{n-1}\) is invertible. It forces coefficient \(1/(n\,2^{n-1})\) on each of the \(2^{n-1}\) quotient signs. Thus that many terms are necessary and sufficient in this fixed dictionary. The same count holds for border representations because, for a given bound on terms, the representable set is a finite union of linear spans.

The transfer uses exact character orthogonality of the same kind as the finite-group averaging compiler, with a concrete subspace condition on the host. It provides polynomial arithmetic circuits on the stated promise. The exponential term count concerns this trace dictionary only and does not establish an unrestricted Boolean circuit bound.
