# Transitive components of permutation-invariant polynomial algebras

Let \(H\) be an infinite-dimensional complex Hilbert space. For a bounded \(T\in B(H)\), write \(T_i\) for its action in factor \(i\) of \(H^{\otimes r}\). Suppose that the coordinate polynomial algebra \(\mathbb C[T_1,\ldots,T_r]\) is transitive, meaning that the joint orbit of each nonzero vector under this algebra is dense. The tensor tower of [Claude's invariant-subspace construction and its tensor extension](https://github.com/Dugongue/MathProofs/tree/main/HilbertGrochowCrossovers) supplies a quasinilpotent \(T\) for which this holds simultaneously for every finite \(r\).

**Theorem.** Fix \(G\le S_r\) acting by permutation of the tensor factors, and let \(\mathcal A_G=\{f(T_1,\ldots,T_r): f\in\mathbb C[z_1,\ldots,z_r]^G\}\). The space \(H^{\otimes r}\) contains a dense algebraic direct sum of \(|G|\) nonzero closed \(\mathcal A_G\)-invariant subspaces, each of which is transitive for the restricted algebra. The subspaces are pairwise quasisimilar as \(\mathcal A_G\)-modules, meaning that there are injective bounded intertwiners of dense range in both directions.

For an irreducible representation \(\pi\) of \(G\) of dimension \(d_\pi\), each of its multiplicity-space copies contains a dense algebraic direct sum of \(d_\pi\) of these subspaces. In particular, the restriction of \(\mathcal A_G\) to a multiplicity-space copy is transitive exactly when \(d_\pi=1\). The multiplicity-space copies are the ranges of the diagonal minimal orthogonal projections from the \(\pi\)-block of \(\mathbb C[G]\).

For \(G=S_r\), the algebra \(\mathcal A_G\) is the linear span of the operators \(p(T)^{\otimes r}\) with \(p\) a one-variable polynomial. Thus transitivity in the Schur multiplicity spaces holds exactly for the symmetric and exterior powers, corresponding to the trivial and sign characters. For \(r=1\) those characters agree. Each higher-dimensional Specht type has the stated invariant decomposition.

## The crossed product and its rational matrix units

Put \(P=\mathbb C[z_1,\ldots,z_r]\), \(S=P^G\), \(K=\operatorname{Frac}S\), and \(L=\operatorname{Frac}P\). Use the crossed product \(R=P\rtimes G\), with multiplication \((f g)(h u)=f\,g(h)\,(gu)\) for \(f,h\in P\), \(g,u\in G\). It acts on \(H^{\otimes r}\) by evaluation at the coordinate operators and by the tensor permutations. The covariance relation holds because permuting factors permutes the coordinate operators in the same way.

This representation is faithful. First \(T\) has no eigenvector. If \(Tx=\alpha x\) for \(x\ne0\), then \((\mathbb Cx)\otimes H^{\otimes(r-1)}\) is a proper nonzero common invariant subspace for the coordinate operators. Thus \(T-\alpha I\) is injective for every \(\alpha\in\mathbb C\). Factoring a nonzero one-variable polynomial over \(\mathbb C\) shows that its evaluation at \(T\) is injective. In particular the vectors \(x,Tx,T^2x,\ldots\) are linearly independent for each \(x\ne0\).

For a finite crossed-product element \(\sum_{g\in G} f_g g\), take \(D\) at least the degree of every \(f_g\) in each variable. Apply the element to \(\bigotimes_{i=0}^{r-1} T^{i(D+1)}x\). In each fixed tensor factor, the degrees generated from the different initial factors lie in disjoint intervals of length \(D+1\). Distinct permutations place the intervals in different positions, and within a single permutation the distinct monomials give distinct tuples of degrees. All these simple tensors are linearly independent, since they are part of a tensor power of a finite linearly independent list. Thus a nonzero crossed-product element acts nontrivially.

The ring \(S\) is central in \(R\). Each \(z_i\) is integral over \(S\), by the monic polynomial \(\prod_{g\in G}(X-g(z_i))\). Hence \(P\), and then \(R\), is finite as an \(S\)-module. Every nonzero polynomial \(a\in P\) becomes invertible after inverting the nonzero elements of \(S\), because the product of its translates is a nonzero member of \(S\) divisible by \(a\). This also proves \(K=L^G\) by clearing the denominator of a \(G\)-fixed fraction with such a product. Therefore \(K\otimes_S R=L\rtimes G\).

Artin's fixed-field theorem gives that \(L/K\) is Galois with group \(G\) and degree \(|G|\). The action of \(L\rtimes G\) on \(L\) by multiplication and field automorphisms identifies it with \(\operatorname{End}_K(L)\). Indeed the distinct field automorphisms are linearly independent over \(L\), and both algebras have \(K\)-dimension \(|G|^2\). After extending scalars to an algebraic closure of \(K\), the \(K\)-space \(L\) splits into one coordinate for each embedding \(L\hookrightarrow\overline K\). The group permutes those coordinates regularly. Thus each diagonal minimal projection in the \(\pi\)-block of \(\mathbb C[G]\) has rank \(d_\pi\) on \(L\). These are classical Galois and group-algebra facts. [Stacks Project, finite groups of automorphisms](https://stacks.math.columbia.edu/tag/09I3) · [Etingof et al., *Introduction to Representation Theory*](https://math.mit.edu/~etingof/reprbook.pdf)

The ranges of the diagonal minimal projections for all blocks sum directly to \(L\), because the projections are algebraically orthogonal and sum to 1. Choose a basis for each range in this direct sum. In the resulting basis of \(L\), take the full family of matrix units \(e_{ij}\), with diagonal units refining each chosen group projection. The common-denominator property gives \(s\in S\setminus\{0\}\) such that every \(B_{ij}=s e_{ij}\) belongs to \(R\), now viewed as a bounded operator through the faithful representation. Accordingly
\[
B_{ij}B_{kl}=\delta_{jk}s(T_1,\ldots,T_r)B_{il},
\qquad
\sum_{i=1}^{|G|}B_{ii}=s(T_1,\ldots,T_r).
\]
For any chosen diagonal minimal group projection \(p\), summing only its \(d_\pi\) diagonal units gives \(s(T_1,\ldots,T_r)p\). All \(B_{ij}\) commute with \(\mathcal A_G\).

## Closed transitive components

Every nonzero \(a\in P\) evaluates to an injective operator of dense range. Faithfulness gives that the operator is nonzero. Its kernel and closed range are common invariant subspaces for the coordinate polynomial algebra because that algebra is commutative. Transitivity leaves only the zero kernel and full closed range.

Let \(M_i=\overline{\operatorname{ran}B_{ii}}\), a nonzero closed invariant subspace. The matrix-unit identity implies that \(B_{ii}\) acts on \(M_i\) as \(s(T)\), and \(B_{jj}\) annihilates \(M_i\) for \(j\ne i\), where \(s(T)\) abbreviates coordinate evaluation. If \(\sum_i \xi_i=0\) with \(\xi_i\in M_i\), applying \(B_{jj}\) gives \(s(T)\xi_j=0\). Thus the sum is algebraically direct. It is dense because it contains \(\operatorname{ran}s(T)\). Within a specified group projection \(p\), the same argument gives a dense sum in \(pH^{\otimes r}\). Indeed \(s(T)\) commutes with \(p\), so its restriction to the range of \(p\) has dense range there.

For transitivity on \(M_i\), write \(B=B_{ii}\). For \(q\in P\), the rank-one matrix corner \(e_{ii}q e_{ii}\) in \(\operatorname{End}_K(L)\) is a scalar multiple of \(e_{ii}\), so \(BqB=b_q B\) for a scalar \(b_q\in K\). The scalar map \(q\mapsto b_q\) is \(S\)-linear. Since \(P\) is finite as an \(S\)-module, one fixed nonzero \(D\in S\) clears the denominators for the whole map. In particular \(D B q B=c_q B\) with \(c_q\in S\) for every \(q\in P\).

Suppose \(\xi,\eta\in M_i\) are nonzero and \(\langle a(T)\xi,\eta\rangle=0\) for every \(a\in S\). Because \(B\xi=s(T)\xi\), the right side of the last identity has zero pairing with \((\xi,\eta)\). Thus
\[
\langle q(T)B\xi,\,B^*D(T)^*\eta\rangle=0
\quad\text{for all }q\in P .
\]
Here \(B\xi\ne0\) since \(s(T)\) is injective. Also \(B^*D(T)^*\eta\ne0\) because \(D(T)B=BD(T)\) has dense range in \(M_i\), and \(\eta\) is a nonzero vector there. Both assertions contradict coordinate transitivity. This proves transitivity of each component.

Finally, \(B_{ij}\) maps into \(M_i\), because \(s(T)B_{ij}=B_{ii}B_{ij}\) has range in \(M_i\) and \(B_{ij}s(T)\) has dense range in \(\overline{\operatorname{ran}B_{ij}}\). On \(M_j\), the identity \(B_{ji}B_{ij}=s(T)B_{jj}\) gives injectivity. The range of \(B_{ij}|_{M_j}\) contains the range of \(B_{ij}B_{ji}=s(T)B_{ii}\), which is dense in \(M_i\). Interchanging \(i\) and \(j\) gives the reverse bounded intertwiner. This proves quasisimilarity. Each \(M_i\) is infinite-dimensional, since the restriction of the nonzero algebra element \(\prod_j T_j\) has no eigenvector. Indeed for every scalar \(\alpha\) the nonzero coordinate polynomial \(\prod_j z_j-\alpha\) evaluates to an injective operator. ∎

For the symmetric-group conclusion, characteristic-zero polarization writes each symmetrized tensor product of univariate monomials as a linear combination of powers of a single polynomial. These span all symmetric coordinate polynomials. This identifies the diagonal polynomial family with the invariant algebra for purposes of closed invariant subspaces.

## Comparison with finite tensor invariants

The multiplicity-space decomposition uses the Schur–Weyl description of permutation types, as in the tensor-invariant setting of the [Grochow portfolio's entry 10](https://github.com/Dugongue/MathProofs/blob/main/Top30InformalProofs/10/orthogonal-invariants.md). Its operator-algebra step uses the rational crossed product to obtain bounded maps after clearing denominators. The dense sum can be compared with the finite-stage full Schur compressions in the companion proof. Those compressions implement independent finite matrix actions, whereas the closed invariant decomposition here concerns the infinite diagonal polynomial algebra. The statement is a written proof.
