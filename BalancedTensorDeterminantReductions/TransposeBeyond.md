# Prescribed determinant transport through a nonreduced regular centralizer

Let \(k=\mathbb F_q\), and consider an injective matrix slice space \(A:k^m\to M_n(k)\). The two matrix modes have size \(n\). Assume an invertible slice line is marked, or that a polynomial-time equivariant procedure produces a polynomial-size list of invertible slice lines, at least one of which meets the following hypotheses. Normalize with a nonzero matrix \(A_0\) on the selected line and write \(X_A=A(k^m)A_0^{-1}\). The trace pairing on \(X_A\) is nondegenerate, and
\[
J_A=\sum_i X_iY_i
\]
is cyclic, where \(Y_i\) is trace dual to \(X_i\). Cyclic means its minimum polynomial has degree \(n\). It places no squarefreeness condition on that polynomial.

**Theorem.** In fixed characteristic, raw inputs in this class admit deterministic polynomial-bit-time decision of all three prescribed determinants, against arbitrary targets of matching format. There is no TI oracle call. Over growing characteristic the same holds if the split residue coordinates of \(k[J_A]\) can be computed or are supplied. The target line must correspond to the source line for a marked problem. For an unmarked problem, the equivariant list lets the algorithm try all its target candidates. Below is an explicit balanced family with all three pair adjoints scalar and highly non-squarefree cyclic trace operators. That family is verified with its invertible line marked.

The earlier squarefree trace case already runs through an étale centralizer. The project also treated nonreduced commutative centralizers after supplying a paired anchor tuple, and solved principal-unit equations by lattice normal forms. Here the cyclic operator is derived covariantly after marking just one invertible line. No second slice or paired tuple is required. The subgroup calculation below gives an alternate principal-unit proof and a count. [Earlier trace method](https://github.com/Dugongue/MathProofs/blob/35f602069fddca016f0c685c1dfc8ad25d8b7b3e/DeterminantCosetsByCastling/PROOF.md)

## 1. Reduction to one equation in three commutative algebras

Use the covariance convention
\[
B(y)=P\,A(R^{\mathsf T}y)\,Q^{\mathsf T}.
\]
If \(A_0=A(\xi_A)\) and \(B_0=B(\xi_B)\), a line-preserving transporter has \(R^{\mathsf T}\xi_B=t\,\xi_A\), \(t\in k^\times\). Therefore
\[
 P X_A P^{-1}=X_B,\qquad Q^{\mathsf T}=t^{-1}A_0^{-1}P^{-1}B_0 .
\]
Conversely a conjugating matrix \(P\) and \(t\in k^\times\) determine \(Q,R\) by these formulas and injectivity of the slice maps. In the original bases induced by the two label coordinate systems on \(X_A,X_B\), let \(K\) be the matrix of conjugation by \(P\). The label determinant is \(t^m/\det K\).

The trace-dual sum is invariant under basis change and covariant under conjugacy. After checking similarity, choose a known alignment \(P_0\) of the trace operators. Pull back \(X_B\) by \(P_0\), retaining the pulled-back target slice basis. The residual \(P\) now has the form \(P=P_0u\) with \(u\in E^\times\), where \(E=k[J_A]\). The natural module for \(E\) is its regular module by cyclicity. The pairing on \(E=k[s]/(f)\) that takes \(a,b\) to the coefficient of \(s^{n-1}\) in \(ab\) is nondegenerate even when \(f\) has repeated factors. For a nonzero polynomial representative of degree \(j<n\), multiply it by \(s^{n-1-j}\) to see this. It identifies \(E^*\) with \(E\) as an \(E\)-module. Consequently \(\operatorname{End}_k(E)\) is the regular module for
\[
B_{\rm alg}=E\otimes_k E
\]
under \((a\otimes b):X\mapsto aXb\). Conjugation by \(u\) is multiplication by \(u\otimes u^{-1}\). This argument uses the coefficient pairing, since the usual trace on a nonreduced algebra can be degenerate.

Writing \(Y\) for the aligned target slice space, compute by linear equations
\[
C=\{c\in B_{\rm alg}:cX_A\subseteq X_A\},
\qquad H=\{b\in B_{\rm alg}:bX_A\subseteq Y\}.
\]
The first is a unital commutative algebra. The second is a \(C\)-module by multiplication. If it contains a unit \(b\) of \(B_{\rm alg}\), then \(bX_A=Y\) because the dimensions agree, and \(H=bC\). Conversely test by constructive module isomorphism whether \(H\) is isomorphic to the regular \(C\)-module. If so, choose the image \(b_*\) of its unit. If \(b_*\notin B_{\rm alg}^\times\), reject, since every other generator differs by a \(C\)-unit, also a \(B_{\rm alg}\)-unit. If it is a unit, the exact remaining matrix-space condition is
\[
u\otimes u^{-1}c^{-1}=b_*,
\qquad u\in E^\times,\quad c\in C^\times .
\tag{1}
\]
No ordinary TI decision is needed to compute \(b_*\). [Brooksbank–Luks, constructive module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf)

The determinant calibration is exact in the original coordinates. One has \(\det P=\det(P_0)\det(u|_E)\). The determinant of \(Q\) follows from the two chosen anchors, \((\det P)^{-1}\) and \(t^{-n}\). The determinant of \(K\) is \(\det(b_*:X_A\to Y)\det(c|_{X_A})\) in the two known slice bases. Thus (1), these determinant characters, and the single additional variable \(t\) give the prescribed-determinant problem.

## 2. Removing the principal units in polynomial time

For any finite commutative \(k\)-algebra \(D\) in the proof, write \(I_D\) for its radical and \(D_0\) for the canonical copy of its reduced quotient given by the image of a sufficiently high \(q\)-power map. If \(q^v\ge\dim_k D\), then \(a\mapsto a^{q^v}\) kills the radical and induces an automorphism on the reduced quotient. Hence its kernel is \(I_D\) and its image is \(D_0\). These are linear maps, obtained by powering the basis entries. The decomposition
\[
D^\times=D_0^\times\times(1+I_D)
\]
is canonical and a unital algebra map preserves both groups. The first has order prime to \(p=\operatorname{char}k\), while the second is a \(p\)-group. Any determinant character to \(k^\times\) is trivial on the second. In particular (1) separates into its residue equation, with all three determinant requirements, and the independent principal-unit equation. To separate \(b_*\), compute its image modulo \(I_{B_{\rm alg}}\), lift uniquely to \(B_{{\rm alg},0}\), and divide.

The principal equation is membership in the image of the homomorphism from \((1+I_E)\times(1+I_C)\) to \(1+I_{B_{\rm alg}}\) in (1). Products commute. Fresh lifts \(1+a\) of prime-field bases of all \(I_D^j/I_D^{j+1}\) generate \(1+I_D\), by successive reduction in the filtration. Thus its image subgroup is given by polynomially many explicit generators.

Here is an exact polynomial membership algorithm for that subgroup. Filter \(1+I_{B_{\rm alg}}\) by \(F_j=1+I_{B_{\rm alg}}^j\), so \(F_j/F_{j+1}\) is the prime-field vector space \(I_{B_{\rm alg}}^j/I_{B_{\rm alg}}^{j+1}\). Maintain a list of lifted vectors with independent images at each level. For each pending subgroup generator, use Gaussian elimination to cancel its image by known lifted vectors and move to a deeper level. If its image is independent, store it and queue its \(p\)-th power, which is in the next level or deeper. The number of stored vectors across levels is at most \(\dim_{\mathbb F_p}I_{B_{\rm alg}}\), hence so is the number of additions to the original queue. All exponentiations use binary powering. At termination every original generator is a product of stored elements, and each stored element's \(p\)-th power is a product of stored elements of strictly deeper levels. By commutativity every expression can be collected into exponents in \(\{0,\ldots,p-1\}\), carrying to deeper levels. The independence at each level proves that a target unit lies in the subgroup precisely when greedy elimination ends at one. This also shows that the subgroup order is \(p\) to the number of stored vectors. No field-root extraction or multiplicative discrete logarithm occurs in this step.

## 3. Residues and determinants

Each residue algebra is étale. In fixed characteristic one can deterministically split explicit finite commutative algebras into fields in polynomial bit time. In their Frobenius-fixed subalgebra, factor the squarefree minimal polynomial of a nonscalar element and use its CRT idempotents, repeating until every remaining fixed subalgebra is a line. Deterministic factoring over finite fields of fixed characteristic suffices, including extension fields whose absolute degree grows. Any required generator of a degree-\(d\) extension can be found by summing a degree-\(\ell^a\) element in each prime-power subfield for \(\ell^a\parallel d\). For each such element, take a vector in that Frobenius-fixed subfield outside its largest proper subfield, using linear algebra. The sum avoids all maximal proper subfields of the full extension. [Fixed-characteristic finite-field factorization](https://www.shoup.net/papers/detirred.pdf)

In a residue-field factor of \(B_{\rm alg}\), each embedding \(E\to B_{\rm alg}\) or \(C\to B_{\rm alg}\) uses one factor of its source. Thus (1) becomes a multiplicative monomial system between specified field factors. The restrictions of the determinants on \(E\) and on \(X_A\) are products of field norms to the appropriate multiplicities. These multiplicities are the dimensions of the residue-idempotent images divided by the field degrees, since the residue coefficient algebra acts semisimply on each mode. The label scalar \(t\) is one more variable in \(k^\times\). All three determinant constraints join the same system.

For clarity, the finite-field arithmetic needed here uses no assumption concerning complexity classes. If all extension degrees are at most \(D\), decompose their cyclic unit orders into the primary parts for primes at most \(D\) and the parts of \(\Phi_d(q)\) coprime to those small primes, for \(d\le D\). A prime greater than \(D\) occurs only in the part indexed by the multiplicative order of \(q\) modulo that prime. Its exponent is unchanged upon passing to any field degree at most \(D\) divisible by that order, because the residual geometric sum is nonzero modulo the prime. Therefore each large-prime group is common to the relevant fields, through their copy of \(\mathbb F_{q^d}\). Extract that subfield as a Frobenius kernel; the copies can be aligned by factoring the minimum polynomial of an explicit generator in each subfield. An embedding then induces a known Frobenius power, and a norm is a known power after this identification. Within each small primary group build a generator by successively factoring \(x^\ell-z\) and compute the needed base-\(\ell\) logarithm digits by trying the at most \(D\) possible digits. The small primary groups and large-prime groups are pairwise coprime. Smith normal form decides each monomial system over its cyclic coordinate groups. For a diagonal condition \(x^a=b\) in a common group of order \(M\), use \(b^{M/\gcd(M,a)}=1\). This requires no generator or discrete logarithm on the large-prime group. The field-factor steps are deterministic at fixed characteristic, so the full algorithm has the stated bound.

For growing characteristic with known split coordinates of \(E_0\), all residue fields in the system are \(k\). The two sets of coordinates on \(E_0\) give the product coordinates on \(B_{{\rm alg},0}=E_0\otimes E_0\). Compute the coordinates of \(C_0\) by grouping those of \(B_{{\rm alg},0}\) on which all the \(C_0\)-basis vectors have the same values. These are its primitive factors because a unital subalgebra of \(k^r\) is exactly the algebra of functions constant on that partition. Rows of (1) and the determinant constraints are now one monomial system over \(k^\times\), and integer Smith form and powering decide it without factoring. When \(E_0=k\), this case requires no supplied coordinates.

One can also count the transporters. For each chosen line pair, the principal-unit solution fiber, if nonempty, has size equal to the size of the product domain divided by the subgroup order computed in Section 2. The finite residue monomial system has a solution set that is one coset of a kernel. Its size is obtained from the same Smith form, including the differing moduli on small primary field groups. Choices of \(u,c,t\) satisfying the equations correspond bijectively to transporters: \(u\) determines \(P\), equation (1) determines \(c\), and \(t\) determines \(Q,R\). In the unmarked problem a fixed source line is used and target lines are tried without repetition, so their counts add.

## 4. Balanced scalar-adjoint examples

Over any odd field, take \(n\ge4\) with the characteristic not dividing \(n\). In the two matrix modes use matrix units \(E_{ij}\). The \(n\) normalized slices are \(I\) and
\[
 B_i=E_{i,i+1}+E_{i+1,i}
   +[i\le n-2]\,E_{i,i+2}
   +[i=2]\,E_{1,3},
 \qquad 1\le i<n .
\]
Mark the line of \(I\). The trace Gram matrix in this displayed basis is diagonal with entries \(n,2,\ldots,2\). Indeed the extra entries are strictly upper second-diagonal entries and there are no matching lower second-diagonal entries in any slice. Hence \(J=n^{-1}I+\tfrac12\sum_i B_i^2\). The diagonal is \(n^{-1}+\tfrac12\) at both ends and \(n^{-1}+1\) at the interior positions. All the first upper-diagonal entries are \(1/2\). For positions \(j,j+1\) with \(j\ge2\) they come from \(E_{i+1,i}E_{i,i+2}\) with \(i=j-1\), and the first comes from \(E_{1,3}E_{3,2}\) in \(B_2^2\). All other off-diagonal entries are zero. Thus \(J\) is cyclic: the successive powers of \(J\) applied to the final basis vector give successively new leading coordinates moving one position left. Its characteristic polynomial has the two distinct eigenvalues just displayed, with multiplicities \(2\) and \(n-2\). Its minimum polynomial is exactly that characteristic polynomial. The split residue data in Section 3 can be computed directly from the two stated eigenvalues by the ordinary CRT for \(k[J]\), even if the characteristic grows.

All three pair adjoints are scalar. For the two matrix modes the identity slice turns a strict adjoint into a matrix commuting with the whole slice space. It commutes with the cyclic \(J\), hence is upper triangular. The \((i+1,i)\) entry of its commutator with \(B_i\) forces equality of its adjacent diagonal entries. Subtract the common scalar. If a surviving entry \(D_{ij}\ne0\) has least upper-diagonal height \(j-i\), evaluate the commutator with \(B_{j-1}\) at \((i,j-1)\). The unique contribution at that lower height comes from multiplying \(D_{ij}\) by the lower entry \(E_{j,j-1}\). This contradicts commutation.

The other two pair adjoints are the left and right idealizers of the slice space, with the label map determined by injectivity. For a left idealizer matrix \(D=aI+\sum_i c_i B_i\), membership in the slice space follows by applying \(D\) to the identity slice. The forbidden second lower diagonal of \(DB_i\) gives \(c_{i+1}=0\) for each \(1\le i\le n-2\). Now \(B_1B_2\) has a nonzero \((1,4)\) entry outside the entire slice support, so \(c_1=0\). On the right, the second lower diagonal gives \(c_1,\ldots,c_{n-2}=0\). The product \(B_{n-2}B_{n-1}\) is strictly upper triangular and nonzero, while any strictly upper triangular combination in the slice space is zero since the lower entries identify all coefficients. This forces \(c_{n-1}=0\). The slice map is injective and the identity yields conciseness in both matrix modes.

For even \(n\), this family also gives ordinary-YES and SL-NO pairs within the marked problem. Both primary block lengths \(2,n-2\) of \(J\) are even. The determinant of any unit in \(k[J]\) is therefore a square, by restricting to the two residue fields and using the radical filtration. Every marked stabilizer has its first matrix-mode map in \(k[J]^\times\) because it preserves the normalized space and its trace operator. Twist the tensor by a diagonal map of nonsquare determinant on that mode and transport the marked line. The resulting pair is ordinarily equivalent by construction. Any marked transporter differs by a marked stabilizer and its first matrix-mode determinant is still a nonsquare. Hence no marked SL transporter exists. For example the twist determinant can be \(-1\) over \(\mathbb F_3\) and \(n\) can be any even integer not divisible by three.
These examples separate the repeated-root theorem from the earlier squarefree-trace promise on a balanced scalar-adjoint family. They use a marked anchor, so the example does not assume that a compatible line can always be found in raw tensors. A polynomial equivariant list of candidate anchors is a separate sufficient condition. [An earlier construction of such lists](https://github.com/Dugongue/MathProofs/blob/35f602069fddca016f0c685c1dfc8ad25d8b7b3e/SLRawRankOneAnchors/Proof.md)

The proof is written mathematics. Exact arithmetic controls checked the Gram and cyclic upper-bidiagonal formulas and the endpoint idealizer exclusions at 71 dimension and prime pairs over the first four odd primes.

## 5. One ordinary instance from a self-adjoint normalized slice space

There is a different reduction that does not require any trace operator to be cyclic. In characteristic two, take balanced formats \(n\times n\times n\) with \(q-1\mid n\). Supply a pair of invertible slice lines and require the label map to carry the chosen target line to the chosen source line in dual coordinates. An intrinsic line found at both endpoints is another way to supply them. Require that the normalized source slice space \(X_A\) have a nondegenerate trace pairing and that the space of solutions of
\[
X^{\mathsf T}H=HX\qquad(X\in X_A)
\tag{2}
\]
be one-dimensional and spanned by a nonsingular matrix. These conditions can be tested by linear algebra. Then comparison with all three prescribed determinants is reducible to one same-field ordinary TI instance. Any target failing the corresponding invariant tests can be rejected.

Choose generators \(H_A,H_B\) of the two lines and let \(G_A,G_B\) be the trace Gram matrices in the two normalized slice bases induced by the raw label coordinates. Use the notation \(P,Q,R\) of Section 1. If a line-preserving ordinary transporter exists, then \(P^{\mathsf T}H_B P=s H_A\) for some nonzero scalar \(s\) by (2), and its conjugation map \(K:X_A\to X_B\) satisfies \(K^{\mathsf T}G_BK=G_A\). Since \(s^n=t^n=1\), its three determinants satisfy
\[
(\det P)^2=\det H_A/\det H_B,\qquad
\det P\det Q=\det B_0/\det A_0,\qquad
(\det R)^2=\det G_B/\det G_A.
\tag{3}
\]
Squaring is injective in characteristic two. Thus these three checks on the prescribed triple succeed exactly when every ordinary line-preserving transporter has that triple, if any such transporter exists. The choice of line representatives and form generators does not change the tests, because the resulting scalings occur to the \(n\)-th power.

If one of (3) fails, return a fixed no instance. Otherwise retain the original tensor, a separate label-dual sort, the evaluation pairing linking the label-dual and label sorts, the inclusion of the one-dimensional marked-line sort in the label-dual sort, and multiplication on the scalar sort. The scalar multiplication fixes the scalar map. The evaluation pairing forces the label-dual map to be the contragredient of the label map. The inclusion imposes the paired lines and leaves their relative nonzero scale free. A single fixed-signature system therefore imposes ordinary line-preserving TI exactly. The fixed-component same-field tensor-system compiler gives one ordinary three-tensor query of polynomial size. The test applies to raw inputs with the paired anchors and does not assert that a compatible line can be extracted on arbitrary inputs. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4)

For explicit growing characteristic-two examples, take \(n\ge5\) divisible by \(q-1\). Use the normalized slices \(I,E_{11},\ldots,E_{n-2,n-2}, E_{n-1,n-1}+B\), where \(B\) is symmetric and couples each of the first \(n-2\) coordinates to the last two along a nonzero vector, with at least three distinct lines among these vectors. For example use \((1,0),(0,1),(1,1)\) on the first three such coordinates and repeat the first afterward. There are no other entries in \(B\). The trace pairing of symmetric matrices in characteristic two is the dot product of their diagonal vectors, and the displayed diagonals form a basis. The first \(n-2\) projectors force every commuting matrix to have scalar entries on their lines and an independent last \(2\times2\) block. Commuting with the last slice makes that block have at least three distinct eigenlines. It is therefore scalar, and all the first \(n-2\) entries equal that scalar. Since every slice is self-adjoint for \(H=I\), the common commutant being scalar gives exactly the line of solutions to (2). The left and right idealizers are scalar as well: an idealizer element is itself in \(X_A\) by applying it to \(I\), and its product with every slice is self-adjoint, forcing commutation. Thus all three pair adjoints are scalar.

An odd-characteristic version is also available when (2) is spanned by a nonsingular **alternating** \(H\), \(q-1\mid n/2\), and a known line-preserving source automorphism has determinant triple \((1,1,-1)\) in \((P,Q,R)\) coordinates. Then the Pfaffian identity gives
\[
\det P=\operatorname{Pf}(H_A)/\operatorname{Pf}(H_B),
\]
since \(s^{n/2}=1\). The other two equations of (3) still hold. The source automorphism changes exactly the remaining label sign, so these tests and the same one ordinary query are sufficient. They need no information about the cyclicity of \(J\). The source automorphism can be a supplied, efficiently verified witness.

For an explicit odd-characteristic balanced family take \(n=2r\), \(r\ge5\) a multiple of \(q-1\), and \(H=\left(\begin{smallmatrix}0&I_r\\-I_r&0\end{smallmatrix}\right)\). Use all \(r\) slices \(\operatorname{diag}(E_{ii},E_{ii})\), all \(r-1\) slices \(\operatorname{diag}(U_i,U_i)\) with \(U_i=E_{i,i+1}+E_{i+1,i}\), and the final off-diagonal block slice
\[
Z=\begin{pmatrix}0&B\\C&0\end{pmatrix},\qquad
B=(E_{13}-E_{31})+(E_{15}-E_{51}),\qquad
C=(E_{24}-E_{42})+(E_{15}-E_{51}).
\]
Mark the line of \(I\), which is the sum of the first \(r\) slices. All slices are \(H\)-self-adjoint. The trace Gram is diagonal, with entries \(2\) on the first set, \(4\) on the second set and \(-4\) on \(Z\), since the only shared position pair in \(B,C\) is \(1,5\). The first set of slices identifies the \(r\) two-dimensional subspaces indexed by \(i\), and the second set forces every commuting matrix to have the same \(2\times2\) block on them. Commutation with \(Z\) forces this block to commute with both off-diagonal matrix units, from its \((1,3)\) and \((2,4)\) inter-subspace blocks. Hence it is scalar, and the same self-adjoint argument as in characteristic two gives scalar pair adjoints. Conjugation by \(\operatorname{diag}(I_r,-I_r)\) fixes the anchor and all slices except for changing the sign of \(Z\). In the tensor action it uses that matrix on both matrix modes and the single sign change on the label of \(Z\). The two matrix determinants are \((-1)^r=1\) because \(r\) is a multiple of the even number \(q-1\). The label determinant is \(-1\), proving the required witness.

The even trace form was checked exactly at eight growing dimensions. The odd self-adjoint identities, trace forms, and matrix and label signs were checked at 18 odd characteristic and even block-size pairs. Independently, 19,800 brute-force principal-unit membership tests over 144 generated subgroups agreed with the sift in Section 2.
