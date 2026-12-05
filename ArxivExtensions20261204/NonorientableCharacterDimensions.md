# Higher-rank character dimensions with nonorientable boundary

Let \(M\) be a compact connected 3-manifold with nonempty boundary \(S_1\sqcup\cdots\sqcup S_b\). Let \(k\) be an algebraically closed field, take \(n\ge 2\), and assume \(\operatorname{char} k\) does not divide \(n\). Write \(G=\mathrm{SL}_n(k)\), \(D=n^2-1\), and \(R(B)=\operatorname{Hom}(\pi_1 B,G)\) with its reduced variety structure. Choose basepoints and paths to the boundary components to define restriction maps. Let
\[
 Z\ \subseteq\ \prod_{i=1}^b R(S_i)
\]
be a closed subvariety preserved by simultaneous conjugation. Write \(R_Z(M)\) for the inverse image of \(Z\) and \(X_Z(M)=R_Z(M)//G\). The orientations of \(M\) define a character \(\pi_1M\to\{1,-1\}\). Its kernel is all of \(\pi_1 M\) when \(M\) is orientable.

**Theorem.** Suppose \(\rho\in R_Z(M)\) is irreducible and the orientation-twisted adjoint representation has zero invariants, \(H^0(M;\operatorname{Ad}\rho\otimes o_M)=0\). Here \(o_M\) is the orientation line over \(k\). This holds if \(\rho\) restricts irreducibly to the orientation kernel. It also holds for every irreducible \(\rho\) in odd rank. Let \(\delta\) be the minimum dimension of an irreducible component of \(Z\) containing the boundary tuple of \(\rho\). Then every irreducible component of \(X_Z(M)\) through \([\rho]\) has dimension at least
\[
 \boxed{\ \delta+D\bigl(\chi(M)-b\bigr)\ }.
\]
In the unconstrained case one may take \(\delta\) to be the sum of the analogous component dimensions of the \(R(S_i)\).

**Mixed torus and Klein bottle boundary.** Suppose the boundary consists of \(s\) tori and \(q\) Klein bottles, and each torus image contains a regular semisimple element. On each Klein bottle choose \(u,v\) with \(uvu^{-1}=v^{-1}\) and require \(\rho(v)\) to be regular semisimple. Here regular semisimple means that the \(n\) eigenvalues are pairwise distinct. Every component of \(X(M)\) through \([\rho]\) then has dimension at least
\[
 s(n-1)+q\lfloor n/2\rfloor .
\]
In rank two each of the Klein-bottle hypotheses of Choi–Porti–Yoon's Theorem 4.4 implies regular semisimplicity of \(\rho(v)\), so their dimension bound in characteristic zero follows. The arbitrary closed boundary condition also allows one to impose peripheral equations and retain an explicit lower bound when a constrained representation exists. Falbel and Guilloux previously gave higher-rank unconstrained bounds for regular torus boundary. The Klein-bottle local calculation, arbitrary boundary conditions, and orientation-twisted argument extend these settings. [Choi–Porti–Yoon, Theorem 4.4](https://arxiv.org/abs/2602.00976) · [Falbel–Guilloux, Theorem 5](https://arxiv.org/abs/1510.00567)

The orientation-kernel sufficiency follows from Schur's lemma and the nonzero value of \(n\) in \(k\). For the odd-rank assertion, if the orientation line is trivial over \(k\), the same argument applies to the full group. Otherwise a nonzero twisted invariant is a nonzero intertwiner from \(\rho\) to its sign twist. Both representations are irreducible, so the intertwiner must be invertible. Their determinants on an orientation-reversing loop are respectively \(1\) and \((-1)^n\). In odd rank these are different, ruling out the intertwiner.

## Drilling with enough arcs

For each \(S_i\), choose a finite set of elements generating \(\pi_1 M\), using the chosen boundary basepoint. Realize these elements as loops each consisting of one properly embedded arc in \(M\) with endpoints on \(S_i\), together with paths on \(S_i\) back to the basepoint. This is possible by taking interior representatives with endpoints in small boundary disks, then using general position of one-dimensional arcs in dimension three to make all interiors and endpoints disjoint. Let \(\ell_i\) be the number of arcs and \(\ell=\sum_i\ell_i\). Delete the interiors of pairwise disjoint tubular neighborhoods of these arcs to obtain \(M'\).

Each new boundary component \(S_i'\) is obtained by removing two disks per arc from \(S_i\) and attaching an annulus between the paired circles. In particular \(\chi(S_i')=\chi(S_i)-2\ell_i\). The complement \(M'\) is connected: paths can first be taken in the complement of the core arcs by general position and then displaced radially to the complement of their neighborhoods. It follows from \(\chi(\partial N)=2\chi(N)\) for compact 3-manifolds \(N\) that \(\chi(M')=\chi(M)-\ell\).

To restore \(M\), attach a 2-handle to each annulus along its meridian (the circle bounding the disk transverse to the arc). Attaching the handle to \(S'_i\) kills the meridian. The quotient of \(\pi_1 S_i'\) by these meridians is \(\pi_1 S_i*F_{\ell_i}\), and its image in \(\pi_1 M\) includes the chosen generators of \(\pi_1M\). One can see this description by compressing \(S_i'\) along the meridian disks: the compressed surface is \(S_i\), with one interval joining the capped disks for each compression. Collapsing paths on \(S_i\) identifies the intervals with a wedge of \(\ell_i\) circles. In particular \(\pi_1 M'\to\pi_1 M\) is surjective, and restricting a representation of \(\pi_1 M'\) yields one of \(\pi_1 M\) exactly when all these meridian words are trivial. The paths to the original boundary surfaces can be chosen to avoid the drilled neighborhoods and used for the induced restrictions.

The orientation character on \(S'_i\) is the restriction of the ambient character, since the boundary has a trivial normal line. Thus the orientation-twisted adjoint local system on \(S_i'\) is the pullback of the corresponding one on \(M\). Since the induced image of \(\pi_1 S_i'\) in \(\pi_1 M\) is all of \(\pi_1 M\), its twisted invariants vanish. One generally needs several arcs: an irreducible group of matrices need not be generated irreducibly by the boundary subgroup and a single matrix.

## Dimension of the drilled boundary and of the intersection

At \(\rho'_i\), the variety \(R(S'_i)\) is smooth of dimension \(D(1-\chi(S'_i))\). To see this, take a cell structure with one vertex, \(2-\chi(S'_i)\) edges and one face. The representation equations say that the surface relator map from \(G^{2-\chi(S'_i)}\) to \(G\) takes the identity value. Its differential at \(\rho'_i\), using right translation, is the cellular differential in degree 1 with coefficients in the adjoint local system. This follows by differentiating the product of the generators and their inverses along the attaching word. The cokernel is \(H^2(S'_i;\operatorname{Ad}\rho'_i)\). The trace pairing on \(\mathfrak{sl}_n(k)\) is invariant and nondegenerate because \(\operatorname{char} k\nmid n\). Surface duality identifies the dual of this cokernel with the invariants in the adjoint local system twisted by the orientation character. Those invariants vanish by the preceding paragraph, so the differential is surjective. The Jacobian criterion proves smoothness and gives the asserted dimension in every allowed characteristic.

The closed subvariety of \(\prod_i R(S'_i)\) imposed by the meridian equations, before boundary constraints, is naturally
\[
 \prod_i R(S_i)\times G^{\ell}.
\]
The quotient presentations \(\pi_1S_i'\twoheadrightarrow\pi_1S_i*F_{\ell_i}\) give closed embeddings on representation varieties, with inverse restriction to lifts of the generators. With the restrictions in \(Z\) the subvariety becomes \(Z\times G^\ell\). Via the restriction map
\[
 F:R(M')\longrightarrow \prod_i R(S'_i)
\]
its inverse image is \(R_Z(M)\). This identity holds on reduced varieties and follows directly from restoration of the 2-handles and the original boundary marking.

Every component of \(R(M')\) has dimension at least \(D(1-\chi(M)+\ell)\). Indeed, \(M'\) has a finite two-dimensional spine, obtained by collapsing its 3-simplices toward nonempty boundary along a spanning tree in the dual graph. Collapsing a maximal tree of the resulting one-skeleton gives a presentation with one vertex, \(g\) edges and \(r\) faces, with \(g-r=1-\chi(M')\). The corresponding \(r\) word equations in \(G^g\) locally give at most \(rD\) equations. The Krull height bound yields the dimension estimate for every component.

Restrict the target of \(F\) to a smooth open neighborhood \(V\) of \((\rho'_i)_i\). Its dimension is
\[
 \dim V=\sum_i D(1-\chi(S_i)+2\ell_i)
       =D(b-2\chi(M)+2\ell).
\]
For any component \(L\) of \(R_Z(M)\) through \(\rho\), take a component \(B\) of \(R(M')\) containing \(L\), and a component \(C\) of \(Z\times G^\ell\) containing \(F(L)\). The latter exists since the closure of \(F(L)\) is irreducible, and its dimension is at least \(\delta+\ell D\). On the nonempty open neighborhoods over \(V\), \(L\) is a component of \(B\cap F^{-1}(C)\): any larger component would contradict its maximality in \(R_Z(M)\). For a map \(F:B\to V\) with \(V\) smooth, every component of \(F^{-1}(C)\) has dimension at least \(\dim B+\dim C-\dim V\). This holds even when \(C\) is singular. The graph condition on \(B\times C\) is the inverse image of the diagonal of \(V\times V\), locally defined by \(\dim V\) equations. The height bound gives the estimate. Applying it here yields
\[
 \dim L\ \ge\ D(1-\chi(M)+\ell)+\delta+\ell D-D(b-2\chi(M)+2\ell)
           =\delta+D(1+\chi(M)-b).
\]

For completeness, the quotient subtracts \(D\) on each component at an irreducible representation. The group \(G\) is connected, so it preserves every component, whose image in the good quotient is closed. Every quotient component is the image of some representation component. A fiber containing an irreducible representation consists of a single conjugacy orbit. This can also be seen by taking \(n^2\) word matrices that form a basis of \(\mathrm{Mat}_n(k)\) for the irreducible tuple, by Burnside's theorem. The trace pairing of these words is nonsingular, so equality of all invariant word traces forces the corresponding words of the other tuple to form a basis, with the same multiplication table. The resulting matrix-algebra automorphism is inner, and its conjugating matrix can be rescaled to determinant 1. Thus any representation component mapping to a quotient component through \([\rho]\) contains \(\rho\) and a dense open set of irreducible representations. Schur's lemma gives orbit dimension \(D\) there. The fiber dimension theorem yields precisely the claimed quotient bound.

## The local contribution of a Klein bottle

For a torus, use \(U,V\) for the commuting matrices and take \(V\) regular semisimple. This is also sufficient when the given regular element is a word in two peripheral generators: diagonalizing that word diagonalizes both generators, and the pair is then modeled by a shared diagonal torus. Alternatively, when the word has exponents with common divisor \(e\), the primitive word with exponents divided by \(e\) is also regular semisimple since its \(e\)-th power is regular semisimple, so it can be made a generator. Locally one can order the eigenvalues of \(V\) after an étale cover. The eigenflags have dimension \(D-(n-1)\), the eigenvalues with determinant 1 have dimension \(n-1\), and \(U\) lies in their \((n-1)\)-dimensional diagonal centralizer. This gives smooth local dimension \(D+n-1\).

For a Klein bottle \(UVU^{-1}=V^{-1}\). At a pair with distinct eigenvalues of \(V\), the eigenlines are permuted by \(U\) with the unique involution matching each \(\lambda\) to its inverse. On an étale neighborhood with ordered eigenvalues the involution is locally constant: each possible permutation is a closed condition and the finitely many conditions are disjoint. A fixed eigenvalue is \(1\) or \(-1\). In even dimension no fixed eigenvalues occur, since two distinct fixed values have product \(-1\) in odd characteristic and there is at most one in characteristic two. In odd dimension the determinant condition forces the unique fixed eigenvalue to be \(1\). Thus there are exactly \(r=\lfloor n/2\rfloor\) reciprocal pairs. The space of ordered distinct eigenvalues has dimension \(r\), the eigenflags have dimension \(D-(n-1)\), and once those are fixed, \(U\) ranges over a coset of the diagonal determinant-one torus of dimension \(n-1\). These coordinates can be taken locally via eigenvectors, hence the local dimension is \(D+r\). A torus or Klein bottle has Euler characteristic zero, so \(\chi(M)=0\) and the main formula gives the mixed-boundary result.

As an example of a constraint with a rank-dependent cost, fix the square of \(U\) on one Klein-bottle component to an admissible scalar \(cI\). On the chart just described, \(U\) is monomial. Write \(c_j\) for the product of its two entries on the \(j\)-th swapped pair, and, in odd dimension, \(v_0\) for the entry on the fixed line. In even dimension the determinant fixes the product of the \(r\) values \(c_j\). Setting every \(c_j=c\) costs \(r-1\) dimensions when it is possible. In odd dimension the determinant gives \(v_0=(-1)^r/\prod_j c_j\). Prescribing all \(c_j=c\) costs \(r\) dimensions, and the additional requirement \(v_0^2=c\) is automatic whenever the constrained locus contains the initial representation. Thus the local contribution from this boundary becomes \(1\) in even dimension and \(0\) in odd dimension. The theorem still gives a lower bound for every component of the constrained character variety through such a point. This computes the cost of the central-square boundary relation without assuming smoothness of the 3-manifold representation variety itself.



## Sharpness on products with nonorientable surfaces

Let \(M=N_g\times[0,1]\), with \(N_g\) the closed nonorientable surface with \(g\ge 5\) crosscaps. The bound in the theorem is attained on components at orientation-kernel-irreducible representations in every allowed rank and characteristic. Such representations exist concretely. Present \(\pi_1N_g\) by orientation-reversing generators \(x_1,\ldots,x_g\) with relator \(\prod_j x_j^2\). Send \(x_1,x_2,x_3,x_4\) to \(A,A^{-1},B,B^{-1}\), and the rest to \(I\). Take \(A\) diagonal with distinct eigenvalues and determinant 1, and take \(B\) a rescaled permutation matrix for an \(n\)-cycle, also of determinant 1. The image of the orientation kernel contains \(A\) and \(B\), by considering \(x_1x_5\) and \(x_3x_5\). Its irreducibility follows because an \(A\)-invariant subspace is spanned by a subset of eigenvectors, and the transitive cycle can preserve only the full set and the empty set.

Near such a representation, the same surface Jacobian calculation gives dimension \(D(g-1)\) for \(R(N_g)\), hence dimension \(D(g-2)\) after conjugation. Both boundary components are copies of \(N_g\) with the same local dimension. The formula of the theorem gives \(2D(g-1)+D((2-g)-2)=D(g-2)\), exactly the actual dimension.
