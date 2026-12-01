# Determinant signs from the radical of the ordered endomorphism algebra

**Theorem.** Let \(A,B\) be raw three-tensors over \(\mathbb F_3\). Regard each as a pencil \(M:U\to\operatorname{Hom}(X,Y)\) in its given bases. Compute the ordered endomorphism algebra
\[
E=\{(a,b):M(u)a=bM(u)\text{ for all }u\in U\},\qquad J=\operatorname{rad} E .
\]
Suppose on the source that \(J^2=0\) and \(d=\dim J\) is odd. For a vertex \(V=X\) or \(Y\) put \(W=JV,\ Q=V/W,\ m=\dim Q\). Call a vertex eligible if \(m\) is even and evaluation \(J\otimes Q\to W\) is bijective. For each eligible vertex independently, a deterministic polynomial-time computation gives the exact determinant of its vertex map in **every** ordinary transporter, when any exist. If both vertices are eligible and the label dimension is odd, a single ordinary TI decision query and these two computed values give the **full determinant coset** and decide special-linear TI. Only the source needs the promise. The target and all its bases may be arbitrary.

## Deriving the observable and its offset

The diagonal composition probe is the map \(E\to\operatorname{Hom}_k(E,E/J)\) sending \(a\) to \(b\mapsto ba+J\). Its kernel is \(J\), by evaluating at \(1\) and using the ideal property. A transporter \((f,g,h)\) obeys \(M_B(fu)g=hM_A(u)\). Conjugation by \((g,h)\) gives an algebra isomorphism \(E_A\to E_B\) since \(f\) is surjective. It transports their radicals by the **same** linear isomorphism \(S:J_A\to J_B\) at both vertices. This identifies the exact Step 4 space used here and its action on the original tensor.

For \(V=X\) take \(v=g\), and for \(V=Y\) take \(v=h\). The map \(v\) preserves the two-step filtration \(W\subset V\) across the pair. Write \(P:Q_A\to Q_B\) for its induced map. Multiplying by \(J\) kills \(W\). Evaluation therefore descends to \(J\otimes Q\) and is surjective by definition of \(W\). When bijective, it identifies the action on \(W\) with \(S\otimes P\).

Here is a formula in the original input bases. On each tensor \(T\), choose a basis \(z_1,\ldots,z_d\) of \(J_T\) and lifts \(v_1,\ldots,v_m\) of any basis of \(Q_T\). Let \(c_T(V)\) be the determinant of the matrix of the following ordered columns in the given basis of \(V_T\):
\[
(z_i v_j)_{i=1,\ldots,d;\ j=1,\ldots,m},\quad v_1,\ldots,v_m
\]
with \(j\) varying fastest. These are a basis by the evaluation isomorphism. In these adapted bases the transporter is block upper triangular, with diagonal blocks \(S\otimes P\) and \(P\). Consequently
\[
 \det v = \frac{c_B(V)}{c_A(V)}\,(\det S)^m(\det P)^{d+1}.
\]
Both exponents are even. Every nonzero scalar over the ternary field squares to one, so **\(\det v=c_B(V)/c_A(V)\)**. The same block calculation for a change of radical or quotient basis proves that \(c_T(V)\) itself is choice-independent over this field. Changing only the lifts adds combinations of the first columns to the last. Over any odd finite field the same argument computes the square class of each vertex determinant. In larger odd fields a square class can contain several determinants.

Compute \(E\) by Gaussian elimination and its multiplication table by composition. Compute its radical by the deterministic finite-algebra radical algorithm, check \(J^2=0\) by multiplication of basis elements, and form \(W\) by column reduction. Evaluation is bijective exactly when \(\dim W=dm\). Thus all the tests, bases and offsets are available in deterministic polynomial time in the dense input size. Bijectivity, dimensions and parities transfer under ordinary isomorphism. One can first reject on a negative ordinary decision. Classical nilpotent-centralizer determinant calculations concern a fixed operator. The pair offset here allows a change of the entire radical basis, an unknown quotient map, and independent input bases. [Friedl and Rónyai](https://www.cs.uoregon.edu/Reports/TR-1985-003.pdf) and [Britnell and Wildon](https://arxiv.org/abs/1001.0811)

For two eligible vertices, write \(a=c_B(X)/c_A(X)\), \(b=c_B(Y)/c_A(Y)\). Their dimensions \((d+1)m\) are even. If \(\dim U\) is odd then \((-I_U,-I_X,I_Y)\) is a stabilizer by bilinearity, with determinant triple \((-1,+1,+1)\). Composing any one transporter with it flips just the label sign. The exact profile after an ordinary YES is
\[
\{(+1,a,b),(-1,a,b)\}.
\]
In particular the signed answer is YES exactly when \(a=b=+1\). There is no witness-search step.

## An unbounded family outside the small-neutral-complement bound

Fix any positive odd \(d\), take \(r=4s+2\) with \(s\ge 0\), and put \(D=k\oplus L\), where \(\dim L=d\) and all products inside \(L\) are zero. Let \(X=Y=D^r\) as base-field spaces, let \(H\) be the strictly upper triangular \(r\)-by-\(r\) matrices over \(k\), and take as label space the following space of matrices acting by evaluation:
\[
 U=\operatorname{Mat}_r(k)\ \oplus\ (L\otimes H)\ \subseteq \operatorname{Mat}_r(D).
\]
All three dimensions grow with \(r\). This is a single indecomposable ordered representation. Indeed the identity slice forces an ordered endomorphism to have identical vertex maps. Commuting with the constant matrix units makes this map the same \(k\)-linear operator \(C:D\to D\) on each coordinate. Commuting with \(\ell E_{12}\) makes \(C\) commute with multiplication by each \(\ell\in L\). Since \(D\) is the regular module over itself, \(C(x)=xC(1)\). Thus \(E=D\), a local algebra, and \(J=L\). At either vertex \(W=L^r,\ Q=k^r\) and evaluation is the usual isomorphism \(L\otimes k^r\cong L^r\). Both vertices are eligible. The label dimension \(r^2+d\,r(r-1)/2\) is odd. The three-mode centroid is only \(k\): an ordered scalar from \(D\) extends to the label mode precisely when multiplication by it preserves \(U\). Multiplying the identity slice by a nonzero radical scalar produces a nonzero radical diagonal outside \(L\otimes H\). Faithfulness of the label embedding gives uniqueness of the label action.

The polynomial guarantee from a small neutral coordinate complement does not cover this sequence, even after choosing different working bases. Each vertex stabilizer preserves the intrinsic subspace \(W=L^r\). The label stabilizer preserves the intrinsic subspace of slices with image in \(W_Y\), precisely \(L\otimes H\), since a nonzero constant matrix acts nontrivially on the quotient. If a mode of dimension \(n\) preserves a subspace of dimension \(e\) and contains a coordinate \(\mathrm{SL}(n-c,k)\) acting on a complement of size \(n-c\), then \(c\ge\min(e,n-e)\) whenever \(n-c\ge2\). Otherwise the natural \((n-c)\)-space meets the invariant subspace in a nonzero proper invariant subspace, contradicting irreducibility of the natural special-linear representation. The lower bound is \(r\) at the vertices and \(\min(r^2,d\,r(r-1)/2)\) on the label mode. For fixed \(d\) these exceed the earlier \(O(\sqrt{\log N})\) cutoff as \(r\) grows, where \(N\) is the dense input size. An actual failed elementary shear is available in a label basis containing \(I\) and \(\ell E_{12}\), with \(0\ne\ell\in L\). Replacing the latter by \(\ell E_{12}+I\) changes its rank from one to full.

**Independence test.** Apply an arbitrary reflection on \(X\) alone, on \(Y\) alone, or on both, and include the original tensor as the fourth target. All four are ordinarily isomorphic to the source. At every label parameter the Step 4 anchored ranks agree across these four targets, since the reflection is an ordered matrix-mode isomorphism there. The two computed offsets, however, take all four possible pairs of signs. Exactly the unreflected pair admits a determinant-one transporter. This proves independence of the two equations relative to ordinary equivalence and the previous rank measurements; it also gives a strict two-bit improvement from the unrestricted root-sign upper bound. It makes no priority assertion about other methods for special families.

## Verification and remaining scope

The radical, determinant, complexity and family arguments are written proofs. The Lean theorem checks the final implication from two fixed signs and a realizable label flip to signed feasibility. The finite-field control reconstructs the radical and both calibrated signs from raw, mixed-basis tensors and checks them against independently chosen transporter determinants. The selected tensors illustrate the proof. General Step 6 would require a strict improvement on every unresolved input. In particular a scalar ordered endomorphism algebra has zero radical and supplies no instance of this test.
