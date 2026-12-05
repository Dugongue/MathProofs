# No-input two-qubit anticorrelations determine the pure strategy

Let \(P=(p_{ij})\) be a square probability matrix with all row and column sums positive and \(p_{ii}=0\). A two-qubit realization uses one shared two-qubit density matrix \(\rho\) and fixed local POVMs \(A,B\), with \(p_{ij}=\operatorname{tr}(\rho(A_i\otimes B_j))\). Local private randomness is included in the POVMs. The model uses no additional shared random variable.

**Theorem.** The following matrix test characterizes two-qubit realizability. Seek a positive vector \(w\) for which \(H=P\operatorname{diag}(w)^{-1}\) is symmetric and \(\mathbf 1^TH\mathbf 1=1\). Put
\[
 t=H\mathbf1,\qquad G=tt^T-H .
\]
A realization exists exactly when such \(w\) exists and \(G\succeq0\) has rank at most \(3\). For a realizable \(P\), the normalized \(w\) is unique and \(2\le\operatorname{rank}P=1+\operatorname{rank}G\le4\). In rank at least \(3\), every realization has a pure, full-Schmidt-rank state, and the state and both labelled POVMs are jointly determined up to local unitaries and simultaneous entrywise complex conjugation. The squared Schmidt coefficients are
\[
 \frac{1+\sqrt{w^TGw}}2,\qquad \frac{1-\sqrt{w^TGw}}2 .
\]
The remaining rank \(2\) case is precisely the positive-marginal class described below with two mutually exclusive labels before local splitting. In that case the same data determine the pure realization but may admit mixed states. Projective simulability of either local POVM in any realization can be decided by an antipodal balance test given below.

Rout, Horodecki, and Bhattacharya use zero diagonal and full rank in their four-outcome nonprojectivity test. The criterion here applies to arbitrary numbers of outcomes and classifies the realizable probability matrices and their full strategies in rank at least three. [Source](https://arxiv.org/html/2611.33559v1#S3.SS2)

## 1. Rank-one effects and reduction to a pure source

Every effect \(A_i\) and \(B_i\) is nonzero by the positive marginals. If \(A_i\) were positive definite with smallest eigenvalue \(\alpha>0\), positivity would give
\[
 0=p_{ii}\ge\alpha\operatorname{tr}(\rho(I\otimes B_i))>0 .
\]
Thus all \(A_i\) have rank one, and the same holds for \(B_i\). Write their nonzero ranges as the rays of unit vectors \(a_i,b_i\). The support of \(\rho\) is orthogonal to every \(a_i\otimes b_i\), since a positive operator with zero quadratic form on a vector annihilates that vector.

Both sets of local ranges span \(\mathbb C^2\), by completeness. If \(\rho\) is mixed, the span of the products \(a_i\otimes b_i\) has dimension at most \(2\). Its dimension is at least \(2\), so choose independent products spanning it. Their respective factors must be independent on both sides. A common factor on either side would be shared by the whole span, violating local completeness. In the resulting product bases, a linear combination of the two products has diagonal coefficient matrix, hence is a product only if one coefficient is zero. The indices thus split into two nonempty classes \(I,J\), according to the two product rays.

The two local rays in each party's measurement are orthogonal, since a positive sum of two rank-one projectors along those rays is the identity. To see this, let the two scaled unit vectors be the columns of a matrix \(M\). The identity condition \(MM^*=I\) then makes \(M\) unitary. In the corresponding local orthonormal bases, choose label \(0\) for class \(I\) and \(1\) for class \(J\). Then \(\rho\) is supported in \(\operatorname{span}\{|01\rangle,|10\rangle\}\), and both POVMs are diagonal with classical splits inside each ray. More explicitly, for positive vectors of weights \(\alpha_I,\alpha_J,\beta_I,\beta_J\), each summing to one on its class, one has
\[
 P_{I,J}=p\,\alpha_I\beta_J^T,\qquad
 P_{J,I}=(1-p)\,\alpha_J\beta_I^T,\qquad
 P_{I,I}=P_{J,J}=0
 \tag{1}
\]
with \(0<p<1\). The block matrices have disjoint row and column supports and rank one, hence \(\operatorname{rank}P=2\). Replacing \(\rho\) by the pure state \(\sqrt p\,|01\rangle+\sqrt{1-p}\,|10\rangle\) preserves \(P\). Conversely all matrices of form (1) have such a pure realization, and all mixtures of the corresponding two basis vectors with these diagonal probabilities also realize \(P\). In particular every realizable \(P\) admits a pure realization, and every realization is pure when the rank is at least three.

A product state would give a product probability matrix with positive marginals and hence positive diagonal. Every pure realization therefore has Schmidt rank two.

## 2. Constructing the matrix test

Write a pure full-Schmidt-rank state as \((I\otimes L)|\Psi^-\rangle\), where \(L\) is invertible, \(\operatorname{tr}(L^*L)=2\), and \(|\Psi^-\rangle=(|01\rangle-|10\rangle)/\sqrt2\). Set \(C_i=L^*B_iL\). The singlet identity for \(2\times2\) matrices is
\[
 \langle\Psi^-|A\otimes C|\Psi^-\rangle
   =\tfrac12(\operatorname{tr}A\,\operatorname{tr}C-\operatorname{tr}(AC)).
\]
It follows by writing the singlet projection as \((I-\mathrm{Swap})/2\). For positive rank-one matrices the expression vanishes exactly when their ranges are the same, by equality in Cauchy–Schwarz. Thus the zero diagonal gives \(C_i=w_i A_i\) for some \(w_i>0\). Write \(A_i=t_i(I+n_i\cdot\sigma)\) with \(\|n_i\|=1\). The POVM condition says \(\sum_i t_i=1\) and \(\sum_i t_i n_i=0\). The singlet identity now yields
\[
 p_{ij}=w_j t_it_j(1-n_i\cdot n_j).
 \tag{2}
\]
In particular \(H_{ij}=t_it_j(1-n_i\cdot n_j)\), so \(H\mathbf1=t\), its entries sum to one, and \(G\) is the Gram matrix of the vectors \(t_i n_i\).

Conversely suppose the matrix test holds. Symmetry, nonnegativity and positive row sums give \(t_i>0\), \(\sum_i t_i=1\), \(G\mathbf1=0\), and \(G_{ii}=t_i^2\). Factor \(G\) as the Gram matrix of vectors \(x_i\in\mathbb R^3\). Their sum vanishes because its squared norm is \(\mathbf1^TG\mathbf1=0\). Define \(n_i=x_i/t_i\) and \(A_i=t_i(I+n_i\cdot\sigma)\). These effects are positive of rank one and sum to \(I\). Set
\[
 Z=\sum_i w_i A_i,\qquad L=\sqrt Z,\qquad B_i=L^{-1}w_i A_iL^{-1}.
\]
Here \(Z\succ0\) since all \(w_i>0\) and the \(A_i\) sum to \(I\). Also \(\operatorname{tr}Z=2\sum_i w_i t_i=2\), by \(\mathbf1^TP\mathbf1=1\). The \(B_i\) sum to \(I\), and the normalized state \((I\otimes L)|\Psi^-\rangle\) gives (2). This proves sufficiency.

From (2), \(H_{ij}>0\) precisely when \(n_i\ne n_j\). There are at least two different directions because \(\sum_i t_i n_i=0\) with all \(t_i>0\). Thus the support graph is complete multipartite and connected. The ratios \(w_i/w_j=P_{ji}/P_{ij}\) along edges determine \(w\) up to a scalar, and the normalization of \(H\) fixes it. We have \(H=tt^T-G\) and \(G\mathbf1=0\). A vector \(y\) satisfies \(Hy=0\) only if \(t^Ty=0\), by multiplication by \(\mathbf1^T\), and then \(Gy=0\). The converse holds, so \(\dim\ker H=\dim\ker G-1\). Multiplication by \(\operatorname{diag}(w)\) preserves rank. In rank \(2\), the \(n_i\) in the pure realization therefore lie on a line and have exactly the two antipodal directions. In (2) they produce (1), including when the realization starts pure.

## 3. Rigidity and testing projective simulability

The preceding derivation applies to every pure realization, and in rank at least \(3\) all realizations are pure. Any two Gram factorizations of the same \(G\) in \(\mathbb R^3\) differ by an orthogonal map (the isometry on the span extends to the ambient space). A proper rotation is implemented by unitary conjugation of qubit effects. Any other orthogonal map is a proper rotation composed with the Pauli-coordinate reflection realized by entrywise complex conjugation. Once the Alice effects have been aligned by these operations, \(Z=\sum_i w_i A_i\) is fixed. Every possible original \(L\) satisfies \(L^*L=Z\), so its polar decomposition is \(L=V\sqrt Z\), with \(V\) removable by a Bob-side unitary. The two-qubit singlet is preserved up to phase by the same unitary on both sides, and it is real in the chosen product basis. Thus these operations jointly align the state and both POVMs. The reduced Bob density matrix has the spectrum of \(Z/2\). The Pauli vector of \(Z\) is \(\sum_i w_i t_i n_i\), whose squared norm is \(w^TGw\). This proves the Schmidt formula. For a symmetric \(P\), the graph and normalization give \(w=\mathbf1\). Thus every pure realization uses a maximally entangled state. In particular the uniform tetrahedral or trine anticorrelation fixes the corresponding measurements as well as the singlet, under the stated two-qubit assumptions.

For a rank-one qubit POVM \(A_i=t_i(I+n_i\cdot\sigma)\), aggregate \(t_i\) over all labels with common direction \(u\). The POVM is projective-simulable exactly when this total equals the corresponding total for \(-u\), for every occupied direction. To prove necessity, resolve all simulation post-processing into convex combinations of deterministic maps. Every rank-one projective outcome contributing to a nonzero effect has its support contained in that effect's range, by positivity. A deterministic trivial measurement or a map merging both projectors into one label contributes a rank-two effect and so has zero weight. Every remaining branch uses an antipodal pair and contributes equally to the two aggregate weights. For sufficiency, for each unordered antipodal pair with common weight \(s\) choose its two-outcome PVM with probability \(2s\), and split each outcome among the labels on its ray with relative weights \(t_i/s\). The probabilities sum to one. This proves the test for Alice using the Gram factorization, and the test for Bob follows by applying the whole matrix construction to \(P^T\). In the rank \(2\) case (1), both sides are always projective-simulable. In rank at least \(3\) these conclusions depend only on the measured probability matrix.

## 4. Three outcomes determine any pure entangled two-qubit state

For \(0\le r<1\), let \(n_1,n_2,n_3\) be a planar trine of unit vectors, so that \(n_1+n_2+n_3=0\) and each distinct inner product is \(-1/2\). Take \(t_i=1/3\) and \(w=(1+2r,1-r,1-r)\). The probability matrix
\[
 p_{ii}=0,\qquad p_{ij}=w_j/6\quad(i\ne j)
\]
passes the matrix test with \(H_{ij}=1/6\) for \(i\ne j\) and \(H_{ii}=0\). Its rank is three. Its Pauli vector \(\sum_i w_i t_i n_i\) is exactly \(r n_1\). Thus every two-qubit realization has squared Schmidt coefficients \((1+r)/2,(1-r)/2\), and the theorem identifies the local measurements as well. This covers every pure entangled two-qubit state up to local unitaries. Both local measurements are beyond projective simulation, since their three distinct rank-one directions cannot be partitioned into antipodal pairs. Distinctness on Bob's side follows from conjugation by invertible \(L^{-1}\). Three outcomes on each side are minimal for entanglement certification among all no-input two-qubit probability matrices. If Alice has only two outcomes, share the separable state \(\sum_{i=0}^1 p_A(i)|ii\rangle\langle ii|\), measure the standard basis on Alice's side, and take a diagonal Bob POVM with entries \(p(j\mid i)\) in basis state \(i\). The construction also works with the parties reversed.
