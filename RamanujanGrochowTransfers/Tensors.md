# Ramanujan–Petersson height bounds for tensor transporters

Axiom's November 30 announcement links to a new Lean proof of the classical holomorphic Ramanujan–Petersson theorem. Pages 5–7 of the report compare arithmetic power sums and geometric Frobenius traces, then use Weil II and noncancellation to bound the Satake roots. The consequences below use those bounds uniformly over number-field embeddings. [Axiom technical report](https://github.com/AxiomMath/RamanujanPetersson/blob/main/TechnicalReport.pdf) · [Chen–Grochow–Qiao–Tang–Zhang](https://arxiv.org/abs/2306.03135)

## Arithmetic input

Choose finitely many normalized holomorphic newforms of weights \(k_j\ge2\) and good primes \(p_j\nmid N_j\). Let \(K\subset\mathbb C\) be a number field containing the selected Hecke coefficients and any Satake roots used, namely roots of \(Z^2-a_{f_j}(p_j)Z+\chi_j(p_j)p_j^{k_j-1}\). Write \(D=[K : \mathbb Q]\) and \(B=\max(2,\max_j 2p_j^{(k_j-1)/2})\). All these numbers are algebraic integers. Conjugation of normalized newforms preserves their weights and conjugates their characters. Thus Ramanujan–Petersson bounds the coefficients by \(B\) in every embedding, and gives the roots magnitude \(p_j^{(k_j-1)/2}\) in every embedding. [Deligne, *Weil I*, Theorem 8.2](https://www.numdam.org/item/PMIHES_1974__43__273_0/)

For integer polynomials in these generators of total degree at most \(h\) and coefficient \(\ell_1\)-norm at most \(C\), the evaluated entries are integral and bounded by \(H=\max(1,CB^h)\) in every embedding. Both statements below also work with any supplied all-embedding bound \(H\ge1\) of this kind.

## 1. One small finite field preserves every framed transporter

Fix a finite system of tensors with named vector-space modes and covariant or contravariant occurrences of those modes. Each mode at each endpoint has a marked split algebra, given in a basis with \(e_i e_j=\mathbf 1_{i=j}e_i\). Express all further marks and tensor coordinates in those bases. Let \(s\) count the coordinates of the two systems together, allowing repetitions. Assume these entries are integral with all-embedding bound \(H\). Optional determinant constraints ask for determinant one in the specified bases on any chosen modes.

**Theorem.** Apart from \(2\) and denominators of the presented number-field model, at most \(\binom{s}{2}\lfloor D\log_2(2H)\rfloor\) rational primes can fail to preserve the full marked transporter set under reduction at any prime above them. A single residue field usable for the whole system can be found deterministically in time polynomial in the explicit arithmetic input and \(s,D,\log H\). The same tuples of transporters work over the selected residue field, with the same determinant-one tests.

**Proof.** Write \(K=\mathbb Q(\theta)\) with \(\theta\) integral and give the coordinates in \(\mathbb Z[\theta,1/M]\) for a common positive integer \(M\). One can present the selected Hecke generators in that ring and evaluate the defining integer polynomials after reduction. If distinct coordinate values \(u,v\) collide at a prime above \(\ell\nmid M\), then \(\ell\mid N_{K/\mathbb Q}(u-v)\). A ring homomorphism killing \(u-v\) kills the constant coefficient of its monic integral minimal polynomial. This norm is a nonzero integer of absolute value at most \((2H)^D\), so has at most \(\lfloor D\log_2(2H)\rfloor\) distinct prime factors. The union bound over pairs gives the budget and allows ramification.

Choose more distinct odd primes avoiding \(M\) than this budget by using a sieve. The number of excluded prime factors of \(M\) is at most \(\log_2 M\), and the \(j\)-th prime is \(O(j\log(2j))\). For each prime \(\ell\), take any irreducible factor \(g\) of the defining polynomial of \(\theta\) modulo \(\ell\), and evaluate the coordinates in \(\mathbb F_\ell[X]/(g)\). Berlekamp factorization by enumeration of base-field elements has cost polynomial in \(\ell\) and the degree, and \(\ell\) has polynomial numerical size. Count the distinct residue values. Reduction can only merge equalities, and at least one candidate preserves all distinctions. Thus every prime maximizing the count also preserves all distinctions.

An isomorphism of the marked split algebras permutes primitive idempotents, so is a permutation matrix in the given frames over both fields. All further conditions ask that permutations carry source to target coordinate arrays. Contravariant modes work because the inverse transpose of a permutation matrix is itself. All coordinate comparisons are preserved in the selected reduction. Each determinant is the permutation sign and is preserved as a sign in odd characteristic. This gives a bijection of witnesses and equality of counts on the marked system. For the unsigned decision test, the split multiplication mark and the tensor system can be encoded by the existing tensor-system compiler. [Chen–Grochow–Qiao–Tang–Zhang, Part III §4](https://arxiv.org/html/2306.03135v2#S4)

One issues a single isomorphism query after choosing the field. The complexity depends on \(\log H\), including the numerical weights and expression degrees in its bound. The marked split frames are part of the hypotheses.

## 2. A polynomial-precision gap for Hecke-marked unitary transport

Give each named mode at both endpoints an orthonormal basis and a list of diagonal marked endomorphisms. Assume the joint labels of the basis lines are pairwise distinct at each endpoint in each mode. A line's label is the vector of all diagonal entries on that line. These and the further tensor coordinates are bounded algebraic integers as above. Tensor modes may occur covariantly or contravariantly. Optional constraints prescribe determinant one.

Let \(N\) be the sum of mode dimensions, \(r\ge1\) bound all tensor arities, and \(M_0\ge1\) bound the number of tensor coordinates at either endpoint. A tuple of unitary matrices has error at most \(\varepsilon\) when the root-sum-square Frobenius error over all marked intertwining equations is at most \(\varepsilon\), each tensor discrepancy has Frobenius norm at most \(\varepsilon\), and each requested determinant is within \(\varepsilon\) of \(1\).

After matching lines by joint labels and when supports match, a nonzero aligned coordinate gives a phase equation \(z^{a_i}=b_i\) for \(z\in U(1)^N\), with integer incidence row \(a_i\) and right side \(b_i\) equal to target coordinate divided by source. Repetitions and duals contribute signed exponents. A determinant row has right side the sign of the label permutation, and exponent one on all its mode's lines. Assume that when labels and supports match, the resulting integer matrix \(A\) is totally unimodular. Write
\[
\eta=(2H)^{-(D-1)},\quad L=N+1,\quad
\kappa=1+\sqrt2\,\eta^{-1}\max(rH\sqrt{M_0},N).
\]

**Theorem.** A candidate with error strictly below
\[
\min\left\{\frac{\eta}{2},\
\frac{1}{\kappa}\min\left(
 H^{1-D},
 \frac{(2H^2)^{-(D^2-1)}}{2H},
 \frac{(2H^L)^{-D}}{L H^{D-1}}
 \right)\right\}
\]
forces an exact marked unitary transporter with the requested determinants. The logarithm of the reciprocal threshold is polynomial in \(N,D,\log H,\log(rM_0)\). Correcting phases can be chosen in \(K\).

### Project onto the matched lines

A nonzero difference of two marked entries has integral norm and all conjugates at most \(2H\), so its magnitude is at least \(\eta\). An entry of a marked defect \(D'_aU-UD_a\) is the difference of the two \(a\)-th label components times that entry of \(U\). The off-label entries of each \(U\) thus have total Frobenius mass at most \(\varepsilon/\eta<1\). A line with no match would contribute a whole unit-norm column or row to this mass. The labels give a unique bijection.

Replace each matched entry by its unit phase and discard the others, obtaining a monomial unitary \(\widetilde U\). The matched entries are nonzero. Column normalization and \((1-t)^2\le1-t^2\) for \(0\le t\le1\) give \(\|U-\widetilde U\|_F\le\sqrt2\varepsilon/\eta\). Replacing unitary factors in turn changes each tensor by at most \(rH\sqrt{M_0}\sqrt2\varepsilon/\eta\) in Frobenius norm, also on dual modes. Replacing determinant columns in turn and applying Hadamard's inequality gives a change at most the mode dimension times \(\|U-\widetilde U\|_{\rm op}\). Each aligned coordinate and determinant error is therefore at most \(E=\kappa\varepsilon\).

### Recover the exact phase system

A nonzero coefficient has magnitude at least \(H^{1-D}\) by its norm, so support must match. For matched nonzero \(x,y\), the algebraic integer \(x\overline x-y\overline y\) lies in \(K\overline K\), whose degree is at most \(D^2\), and has all conjugates at most \(2H^2\). If nonzero, its magnitude is at least \((2H^2)^{-(D^2-1)}\). Dividing by \(|x|+|y|\le2H\) shows that the threshold forces \(|x|=|y|\). Thus every right side \(b_i\) is on the unit circle. The projected phases satisfy \(|z^{a_i}-b_i|\le EH^{D-1}\) by division by the source coefficient. The same bound holds on determinant rows.

Take a maximal-size nonsingular minor with pivot rows \(I\) and pivot columns \(J\). Its determinant is \(\pm1\). By Cramer's rule on \(J\), every nonpivot row is a combination of the pivot rows with coefficients in \(\{0,\pm1\}\). The corresponding integer relation \(w\) satisfies \(wA=0\) and \(\|w\|_1\le L\). Multiplication of unit-circle factors costs at most the sum of input errors, so signed powers give
\[
\big|\prod_i b_i^{w_i}-1\big|\le LEH^{D-1}.
\]
Clear denominators to express the left side as \(|P-Q|/|Q|\), where \(P,Q\) are products of at most \(L\) bounded algebraic integers. If the ratio were nonzero, the norm of \(P-Q\), its conjugate bound \(2H^L\), and \(|Q|\le H^L\) would give a lower bound \((2H^L)^{-D}\). The threshold excludes this, so all the relations hold exactly. Set the nonpivot variables to \(1\) and solve the pivot equations with the integer inverse of the pivot minor. These phases lie in \(K\cap U(1)\) and the proved relations imply all the equations. In rank zero, each relation concerns a single row and setting all phases to \(1\) suffices.

This applies to bipartite matrices and three-way supports contained in \(\{(i,j,h(i))\}\) for any function \(h\) from first-mode to third-mode labels, with covariant slots and no determinant rows. In the three-way case, negate the second-mode columns. In any square minor, from each selected third-mode column subtract the selected first-mode columns belonging to its \(h\)-fiber. Each row now has at most one \(+1\) and at most one \(-1\). A row with at most one nonzero entry permits induction by expansion. If every row has two entries, the row sums vanish and the minor is singular. This proves total unimodularity. Determinants can be imposed when the augmented matrix remains totally unimodular.

The theorem gives a sufficient precision and exact repair for this class of tensor systems. Finding a near transporter is a separate computational problem. [Random tensor isomorphism under orthogonal and unitary actions](https://arxiv.org/abs/2603.27128)

## Verification and scope

Both proofs are informal. They use the all-embedding height bounds from the new proof, which also follow from Deligne's original theorem.
