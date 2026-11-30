# Exact marked unitary transport and the complexity of orbit distance

The Ramanujan–Petersson transfer gives a height-controlled separation of Hecke labels and a reduction from marked unitary transport to phase constraints. Two questions remain after that reduction. Can exact transport and its full witness space be computed without a bounded alphabet? Can the same reduction preserve the complexity of optimizing a nonzero orbit distance? The results below give an exact polynomial-time algorithm and a separation from orbit-distance approximation. [Axiom technical report, pp. 5–7](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf) · [Previous phase and height bounds](https://github.com/Dugongue/MathProofs/tree/main/RamanujanGrochowTransfers)

## 1. Polynomial-time exact transport with an arbitrary algebraic alphabet

**Theorem.** Give the endpoint systems over an explicit number field \(K\) with a selected complex embedding. In each named mode give a tuple of matching types of marked endomorphisms and an orthogonal basis of common eigenvectors at each endpoint. Assume every line's joint eigenvalue tuple is distinct within its mode. The bases can be unnormalized. Tensor slots may be covariant, contravariant or repeated. The input gives every slot explicitly and gives either dense tensor coordinates or coordinates in the supplied eigenbases. Prescribed determinants may be any elements of \(K\) of complex modulus one.

In deterministic polynomial bit time one can decide exact marked unitary transport, test the prescribed determinants simultaneously, and output a symbolic algebraic transporter on a yes instance. One can also output a bijective description of all witnesses, their real dimension and the exact number of their connected components. When the witness space is finite, the component count is the exact witness count. For commuting normal marks with split joint simple spectra over \(K\), eigenbases can also be recovered in polynomial time from dense input.

**Reducing the equations.** Match the labels exactly in \(K\). If the labels fail to match, an intertwiner is impossible. Let \(B,C\) be the matched basis matrices in a mode, with source and target column squared norms \(g_j,g'_j\). Every intertwiner is \(C\operatorname{diag}(z_j)B^{-1}\). It is unitary precisely when \(z_j=s_jw_j\), where \(s_j=\sqrt{g_j/g'_j}>0\) and \(|w_j|=1\). This follows by expanding the squared norms in the two orthogonal bases. Let \(N\) be the total number of lines, summed over modes.

Express the tensors in these bases. Reject a support mismatch. Each aligned nonzero tensor coordinate yields \(z^{a_i}=b_i\), where \(b_i\in K^\times\) is the target/source coefficient ratio and \(a_i\in\mathbb Z^{N}\) records the signed slot occurrences. For a specified determinant \(\delta\), the row \(a_i\) has ones on that mode and right side \(b_i=\delta\det B/\det C\). For all these rows, first test the squared-modulus equation
\[
|b_i|^2=\prod_j(g_j/g'_j)^{a_{ij}}.
\]
On success write \(\gamma_i=b_i/s^{a_i}\), a unit phase. The residual problem is \(w^{a_i}=\gamma_i\) for all \(i\).

**Exact arithmetic for the magnitude tests.** Write \(K=\mathbb Q(\theta)\), with \(\theta\) an algebraic integer and its chosen root isolated. Each comparison above can be cleared of denominators to test \(f(\theta,\overline\theta)=0\) for an integer bivariate polynomial \(f\) of polynomial degree and polynomial coefficient bit size. The field operations used to obtain tensor entries in the chosen bases are polynomial-time exact linear algebra and explicit contractions. The magnitude expressions use only powers whose absolute exponents are at most the number of explicitly listed slots or the total number of lines. Expansion in two variables therefore has polynomial size. If \(R\ge1\) bounds all complex roots of the minimal polynomial of \(\theta\), then every conjugate of \(f(\theta,\overline\theta)\) has magnitude at most \(C_f=\max(1,\|f\|_1 R^{\deg f})\). If this algebraic integer is nonzero, its field norm in \(K\overline K\) has magnitude at least one. The degree of that field is at most \([K : \mathbb Q]^2\). Consequently the magnitude is at least \(C_f^{1-[K : \mathbb Q]^2}\). Certified approximation below one quarter of the latter number distinguishes zero from nonzero in polynomial bit time. The polynomial can be evaluated by rational interval arithmetic after approximating the selected root to polynomial precision. [Pan, polynomial-time approximation of complex roots](https://doi.org/10.1006/jsco.2002.0531)

If commuting normal marked matrices are supplied with split simple joint labels, factor the characteristic polynomials over \(K\) and intersect their eigenspaces by linear algebra. The commuting normal matrices have orthogonal joint eigenspaces, and at most \(N\) nonzero joint spaces occur at any stage. This recovers the desired bases. [Lenstra, polynomial-time factoring over number fields](https://doi.org/10.1137/0214015)

**Solving and counting.** Let \(A\) be the integer matrix with rows \(a_i\), and compute \(UAV=S\), where \(U,V\) are unimodular and \(S\) has positive Smith entries \(d_1,\ldots,d_\rho\), with \(\rho=\operatorname{rank} A\). The transformed right side on row \(i\) is \(\Gamma_i=\prod_j\gamma_j^{U_{ij}}\). For each zero row \(i>\rho\), the normalization factors cancel as an identity because \(U_{i,*}A=0\). Thus the required test \(\Gamma_i=1\) is exactly
\[
\prod_j b_j^{U_{ij}}=1 .
\]
It stays within the original field \(K\), even when adjoining the separate frame lengths would raise the field degree exponentially. Ge's algorithm tests equality of algebraic power products in deterministic polynomial time with signed binary exponents. The Smith multipliers have polynomial bit size. [Ge, compressed equality of power products](https://doi.org/10.1109/SFCS.1993.366845) · [Kannan–Bachem, polynomial-time Smith form with multipliers](https://doi.org/10.1137/0208040)

All rows \(i\le\rho\) are solvable. In Smith coordinates \(t_i^{d_i}=\Gamma_i\). Pick one unit root \(\omega_i\) for each such row, retain its symbolic description, and let \(t_i=\omega_i\xi_i\) with \(\xi_i\in\mu_{d_i}\). Each remaining \(t_i\) is any element of \(U(1)\). The reverse monomial change is \(w_j=\prod_{i=1}^N t_i^{V_{ji}}\), and the mode matrices come from inserting \(z_j=s_jw_j\) in the matched bases. The changes are invertible, so this maps
\[
\mu_{d_1}\times\cdots\times\mu_{d_\rho}\times U(1)^{N-\rho}
\]
bijectively and homeomorphically onto the witness space. Its real dimension is \(N-\rho\), and its component count is \(\prod_{i=1}^\rho d_i\), with the empty product one. Each chosen root has a polynomial-sized exact description consisting of its binary degree, power-product right side, and a fixed root convention, for example the root whose argument lies in \([0,2\pi/d_i)\). The formulas also describe a deterministic witness by setting every \(\xi_i\) and free phase to one. A failed zero row is a succinct multiplicative identity that the original data would have to satisfy. This proves every claim, including the case with no constraints.

The bounded-alphabet result used a symbolically repaired witness after numerical premises. This result gives exact decision, symbolic construction and a witness parameterization directly from the marked input for arbitrary alphabets. For marks and tensor entries built from Hecke coefficients, the prior Ramanujan–Petersson height bound supplies explicit quantitative separation in the magnitude tests.

## 2. A tractable exact orbit problem with NP-hard orbit-distance approximation

**Theorem.** Consider one symmetric complex matrix acted on by shared-mode unitary congruence \(M\mapsto UMU^{\mathsf T}\), with a tuple of matching diagonal endomorphism marks acted on by conjugation. Exact transport for multiplicity-one joint marks is in deterministic polynomial time by Theorem 1. Estimating the minimum sum of squared Frobenius defects within additive error \(1\) is NP-hard on a rational family in which every tensor entry lies in \(\{0,1,-1,3\}\) and every mark entry is binary. This remains true if one imposes \(\det U=1\). For the variant imposing the mark equations exactly, the distance has an exact Max-Cut formula.

**Construction.** Start with a finite simple cubic graph \(G\) on \(n\) vertices with \(m\) edges. Adjoin an isolated index, making matrix dimension \(N=n+1\). Let \(E\) be the real symmetric adjacency matrix of this augmented graph. Use
\[
M_+=3I+E,\qquad M_-=3I-E
\]
and diagonal binary masks \(D_1,\ldots,D_s\) of the bits of the \(N\) index labels. Each pair of different indices differs in some bit. These identical source and target masks have multiplicity-one joint labels. Compare one copy of the two matrices and \(R\) copies of each matching mask, with \(R\) a positive integer to be fixed. Thus the soft-mark objective is
\[
F_R(U)=\|UM_+U^{\mathsf T}-M_-\|_F^2+
       R\sum_{j=1}^{s}\|UD_j-D_jU\|_F^2 .
\]
The latter defects equal the usual conjugation discrepancies because multiplication by \(U\) preserves Frobenius norm. All data use the displayed finite alphabets.

**Exact comparison when the marks agree.** An exactly mark-preserving \(U\) is diagonal with phases \(z_i\). Its matrix defect is
\[
9\sum_i|z_i^2-1|^2+2\sum_{ij\in E(G)}|z_i z_j+1|^2 .
\]
Choose a nearest sign \(s_i\in\{1,-1\}\) to \(z_i\), and put \(\eta_i=|z_i-s_i|\). Writing \(z_i=s_i e^{\mathrm i\theta_i}\) with \(|\theta_i|\le\pi/2\) gives \(|z_i^2-1|^2\ge2\eta_i^2\). If \(s_i s_j=-1\), the sign edge defect is zero. If \(s_i s_j=1\), the un-doubled edge defect improves over the sign defect by \(|e^{\mathrm i(\theta_i+\theta_j)}-1|^2\), at most \(2(\eta_i^2+\eta_j^2)\). Thus the total matrix defect is at least the value of that sign cut plus
\[
\bigl(18-4\max_v\deg(v)\bigr)\sum_i\eta_i^2\ \ge\ 6\sum_i\eta_i^2.
\]
A sign assignment has cost \(8\) per uncut edge and zero per cut edge. Hence the minimum subject to exact marks is \(L=8(m-\operatorname{MaxCut}(G))\). The isolated sign can always be chosen to give determinant one, so this minimum is identical for both unitary and special-unitary transport.

**Preserving the gap when the marks have a soft penalty.** Let \(\varepsilon=\|\operatorname{offdiag}(U)\|_F\), and form the diagonal unitary \(V\) with the phase of each \(U_{ii}\), choosing any phase for a zero diagonal entry. Unit row norms give
\[
\|U-V\|_F^2
 =\varepsilon^2+\sum_i(1-|U_{ii}|)^2
 \le 2\varepsilon^2 .
\]
Because every index pair is separated by a mask, the summed squared mask defect is at least \(\varepsilon^2\). Also \(\|M_+\|_{\rm op}\le 6\) from the maximum degree and \(\|M_+\|_F=\|M_-\|_F\le\sqrt{12N}\). Inserting and removing \(VM_+U^{\mathsf T}\) gives
\[
\|UM_+U^{\mathsf T}-VM_+V^{\mathsf T}\|_F
 \le 2\|M_+\|_{\rm op}\|U-V\|_F .
\]
The norm of each residual against \(M_-\) is at most \(2\|M_+\|_F\). Taking the difference of their squares and using the last inequality bounds the change in the matrix term by \(240\sqrt N\,\varepsilon\). The matrix term at the diagonal \(V\) is at least \(L\), whether or not \(V\) has determinant one. Therefore
\[
L-\frac{14400N}{R}
 \le \min_U F_R(U)\le L .
\]
The lower bound follows by completing the square in \(R\varepsilon^2-240\sqrt N\,\varepsilon\), and the upper bound uses an optimal sign cut. Such a sign witness can meet determinant one. This proves the estimate for both acting groups.

Take \(R=30000(N+1)\). The mask copies have polynomial total size and the displayed estimate differs from the exact integer \(L\) by less than \(1/2\). Any additive-error-one estimate therefore determines \(L\) by rounding to the nearest multiple of eight. This computes cubic Max-Cut and proves NP-hardness. Hardness also holds for the hard-mark objective, for which the minimum squared distance is exactly \(L\). [Alimonti–Kann, hardness of Max-Cut on cubic graphs](https://doi.org/10.1016/S0304-3975(98)00158-3)

The archive already contains orbit-distance hardness for unmarked three-way tensor inputs with simple marginal spectra. The present reduction uses one symmetric matrix, binary diagonal endomorphism marks, a fixed alphabet, and an exact distance formula for hard marks. The separation concerns exact equivalence and optimizing the distance to equivalence within the same marked class. The two proofs are informal. [Earlier unmarked tensor result](https://github.com/Dugongue/MathProofs/blob/main/GrochowCatalogueProofsIV/OrbitDistanceHardness.md)
