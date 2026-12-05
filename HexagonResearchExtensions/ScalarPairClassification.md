# Three-fold unbiased measurements containing a scalar Hadamard pair

A projective measurement is a finite orthogonal resolution of the identity. Three such measurements, each with \(n\) outcomes, are three-fold unbiased when any three selected projections \(X_i\), one per setting, obey
\[
X_iX_jX_i=X_i/n,\qquad
X_i(X_jX_k+X_kX_j)X_i=2X_i/n^2
\]
for distinct indices as appropriate. The pair relations imply that all projections have one common positive rank \(m\).

Say a pair is scalar if, after choosing orthonormal frames in its outcome subspaces, its overlap matrix is \(n^{-1/2}(h_{ab}I_m)_{a,b}\), for a complex Hadamard matrix \(h\). This property includes a pair obtained by taking two mutually unbiased bases and adjoining the same auxiliary space. We classify four-outcome rank-two triples with such a pair, and characterize all completions of real scalar pairs in every rank. Ganz asks for a classification of the rank-two four-outcome triples in Remark 7.2. [Ganz, §7](https://hexagonmath.org/pdf/2612.00398v1#page=14) · [Designolle–Farkas, Theorem 7](https://arxiv.org/html/2609.20728v1)

## 1. Exact completion criterion and rank spectrum

Let \(h\) be a real Hadamard matrix of order \(n\). On \(\mathbb C^n\otimes\mathbb C^m\), fix the coordinate outcome subspaces for setting 1 and the column spaces of \(n^{-1/2}(h_{ab}I_m)\) for setting 2. All choices of setting 3 completing them are given by the column spaces of \(C=n^{-1/2}(U_{ac})\), where:

- \(C\) is a unitary block matrix and all \(U_{ac}\) are unitary.
- The first block in every column is \(U_{0c}=I_m\). The remaining \(n-1\) blocks in that column are pairwise anticommuting skew-adjoint unitaries.

In particular a completion exists if and only if \(m\) is a positive multiple of \(2^{\lfloor(n-1)/2\rfloor}\). The necessity of this divisibility applies to arbitrary completions, including ones whose column representations of the Clifford algebra differ.

### Proof of the criterion

Any third setting has a unitary matrix of orthonormal frames, with \(n^{-1/2}\) times unitary blocks by the pair condition with the coordinate setting. Change each column frame on the right to make the first block \(I_m\). For projections \(X_i=V_iV_i^*\) with pairwise unbiased frames set \(A_{ij}=\sqrt n\,V_i^*V_j\). Each \(A_{ij}\) is unitary. The last three-fold relation is equivalent to
\[
J+J^*=\frac{2}{\sqrt n}I_m,\qquad J=A_{12}A_{23}A_{31},
\]
since compressing at the first frame gives \(n^{-3/2}(J+J^*)\), and cycling the indices gives unitary conjugates of \(J\).

For the selected outcomes \(a,b,c\), direct multiplication gives
\[
\sqrt n\,J=h_{ab}\sum_e h_{eb}U_{ec}U_{ac}^*.
\]
The diagonal piece of \(\sqrt n(J+J^*)\) is \(2I_m\), so the other pieces must sum to zero for every \(b\). Multiply by \(h_{ab}\) and invert the real Hadamard transform in \(b\). The result for each \(e\ne a\) is
\[
U_{ec}U_{ac}^*+U_{ac}U_{ec}^*=0.
\]
Taking \(a=0\) gives skew-adjointness. For \(a,e\ne 0\) this is anticommutation.

Conversely these relations make the off-diagonal terms in
\[
\left(\sum_e h_{eb}U_{ec}\right)\left(\sum_e h_{eb}U_{ec}\right)^*
\]
cancel, and the diagonal pieces sum to \(nI_m\). This gives the pair relation between settings 2 and 3, including in the opposite order because the normalized overlap blocks are square. The triangle relation follows from the displayed formula for \(J\). Column orthogonality and completeness of setting 3 follow from the assumed unitarity of \(C\).

For rank divisibility, fix a column with anticommuting skew-adjoint generators \(E_1,\ldots,E_{n-1}\). If \(k=\lfloor(n-1)/2\rfloor\), the matrices \(\mathrm i E_{2j-1}E_{2j}\), \(j=1,\ldots,k\), are commuting self-adjoint involutions. Conjugation by \(E_{2j-1}\) flips the eigenvalue at \(j\) and preserves the others. All \(2^k\) joint eigenspaces therefore have the same dimension. For existence, one has \(2k+1\) anticommuting Hermitian involutions on \(k\) qubits: the \(2k\) strings \(Z^{\otimes(j-1)}\otimes X\otimes I^{\otimes(k-j)}\) and \(Z^{\otimes(j-1)}\otimes Y\otimes I^{\otimes(k-j)}\), together with \(Z^{\otimes k}\). Multiply by \(\mathrm i\) and take the required number of these generators and copies. If \(E_0=I_m\), then \(U_{ac}=h_{ac}h_{0c}E_a\) satisfies the column criterion and unitarity. This recovers the known Hadamard–Clifford construction and proves its rank bound is optimal within the scalar real pair setting. [Designolle–Farkas, Theorem 7](https://arxiv.org/html/2609.20728v1#Thmtheorem7)

## 2. Every completable scalar pair with four outcomes is real

Every complex Hadamard matrix of order four is equivalent by diagonal phases and permutations to
\[
h(z)=\begin{pmatrix}
1&1&1&1\\
1&z&-1&-z\\
1&-1&1&-1\\
1&-z&-1&z
\end{pmatrix},\qquad |z|=1.
\]
The moves amount to frame changes and outcome relabelings. We show that if the corresponding scalar pair admits a three-fold unbiased completion in any rank then \(z\in\{1,-1\}\). [Tadej–Życzkowski, §5.4](https://arxiv.org/abs/quant-ph/0512154)

Fix a column of the third setting and normalize its blocks to \(U_0=I,U_1,U_2,U_3\). Write \(R(M)=M+M^*\). The triangle condition at \(a,b\), after removing the diagonal term, says
\[
\sum_{e\ne a} R\big(h_{ab}\overline{h_{eb}}\,U_eU_a^*\big)=0.
\]
At \(a=0\), the \(b=0,2\) equations give \(R(U_2)=0\) and \(R(U_1+U_3)=0\). The \(b=1\) equation then gives \(R(\bar z(U_1-U_3))=0\). Write \(X=(U_1+U_3)/2\), \(Y=(U_1-U_3)/2\). At \(a=2\), the \(e=0\) term vanishes since \(U_2\) is skew-adjoint and the row \(h_{2b}\) is real. The \(b=0,1\) equations now show that \(XU_2^*\) and \(\bar z YU_2^*\) are also skew-adjoint. Since \(X,\bar zY,U_2\) are skew-adjoint, this implies that \(X\) and \(Y\) anticommute with \(U_2\). Thus so do \(U_1\) and \(U_1^*\).

At \(a=1\), the equations \(b=0,2\) give \(R(U_3U_1^*)=0\) and \(R((I+U_2)U_1^*)=0\). Anticommutation rewrites the second expression as \((U_1+U_1^*)(I-U_2)\). The skew-adjoint unitary \(U_2\) has eigenvalues in \(\{\mathrm i,-\mathrm i\}\), so \(I-U_2\) is invertible. It follows that \(U_1\) is skew-adjoint, and so are \(U_3=2X-U_1\) and \(Y\). If \(z\) is nonreal, \(R(\bar z Y)=(\bar z-z)Y=0\) forces \(Y=0\), so \(U_3U_1^*=I\), contrary to \(R(U_3U_1^*)=0\). The two real matrices \(h(1),h(-1)\) differ by permutations.

## 3. The rank-two moduli space with a fixed labelled scalar pair

Fix the labels of the real coordinate–Walsh pair, and distinguish settings 1 and 2. The complete space of third measurements modulo simultaneous unitary conjugation preserving this labelled pair is two copies of \(\mathrm{SO}(3)/D_2\), where \(D_2\) is the subgroup of diagonal sign matrices of determinant \(+1\). The two copies record the orientation of the first Clifford frame. Each resulting triple is irreducible. Forgetting labels and the distinguished pair identifies points by a finite relation, so there is a three-parameter set of inequivalent dimension-eight minimizers. By Section 2, this covers all rank-two four-outcome completions with a scalar pair, after choosing that pair and the labels.

### Proof of the parametrization

Write \(\sigma=(\sigma_x,\sigma_y,\sigma_z)\) for the Pauli matrices and \(E(u)=\mathrm i\,u\cdot\sigma\) for \(u\in\mathbb R^3\). For each column \(c\), the three skew-adjoint anticommuting unitaries are traceless. Each one is similar to its negative by conjugation with either of the other two. Thus they are \(E(u_{1c}),E(u_{2c}),E(u_{3c})\), for an ordered orthonormal frame with matrix \(O_c\in O(3)\). This equivalence follows from the Pauli multiplication formula
\[
E(u)^*E(v)=(u\cdot v)I+\mathrm i(u\times v)\cdot\sigma.
\]

The third setting has orthogonal columns if and only if, for \(c\ne d\),
\[
1+\sum_{a=1}^3 u_{ac}\cdot u_{ad}=0,\qquad
\sum_{a=1}^3 u_{ac}\times u_{ad}=0.
\]
The first condition is \(\operatorname{tr}(O_c^TO_d)=-1\). The second says \(O_dO_c^T=\sum_a u_{ad}u_{ac}^T\) is symmetric, since its skew part corresponds to the displayed cross-product sum. Equivalently \(O_c^TO_d\) is symmetric. A symmetric orthogonal \(3\times 3\) matrix of trace \(-1\) is a half-turn, with two negative eigenvalues and one positive eigenvalue. Consequently all \(O_c\) have a common orientation.

Choose \(O_0\) of that orientation. For \(c=1,2,3\), write \(O_c=O_0(2e_ce_c^T-I)\) for an unoriented axis line \(\mathbb R e_c\). The trace condition for distinct \(c,d>0\) gives \(4(e_c\cdot e_d)^2-1=-1\), so the three lines are mutually orthogonal. Conversely, these rotations from any three ordered orthogonal lines have symmetric relative products of trace \(-1\). This gives a unitary \(C\), and the completion criterion proves three-fold unbiasedness for every such choice.

A unitary preserving the labelled coordinate outcomes is block diagonal with blocks \(D_a\). Preserving each labelled Walsh column forces \(D_a\) to be independent of \(a\), since that column has the form \(2^{-1}(h_{ab}I)_a\) and every \(h_{ab}\) is nonzero. Its action on the normalized third-setting blocks is therefore simultaneous conjugation by one \(D\in U(2)\). Pauli conjugation induces the full group \(SO(3)\) on the real vectors \(u_{ac}\); rotations of angle \(\phi\) about unit \(u\) follow by conjugating with \(\exp(\pm\phi E(u)/2)\). Fixing \(O_0\) to a representative of its orientation removes this freedom. The remaining data are exactly the ordered orthogonal axis lines, represented by a matrix of determinant \(+1\) modulo sign choices by \(D_2\).

The same labelled-coordinate and Walsh argument applied to a common reducing projection forces it to have form \(I_4\otimes D\). Commuting with the third-setting projection of any column forces \(D\) to commute with that column's normalized blocks, using \(U_{0c}=I\). The three orthogonal Pauli directions span the traceless matrices, so \(D\) is scalar. This proves irreducibility. For equivalence with labels forgotten there are only finitely many possible reassignments of settings and outcomes. For any such reassignment mapping one scalar pair to another, one intertwiner is sufficient to fix the induced class of the relabelled normalized triple, since two intertwiners differ by a unitary preserving the labelled pair. Hence each unlabelled class identifies only finitely many points of the parametrization.

By Ganz's equality theorem, every triple in the parametrization minimizes the generalized visibility. The same theorem implies that every dimension-eight minimizer is a rank-two three-fold unbiased projective triple, so this parametrization is a classification of its scalar-pair subset. Ganz's one-parameter examples are in this subset because their first and third settings form a real scalar pair after multiplying each coordinate block by \(E_a^*\). No hyperplane or measure assumption is needed for the classification inside the subset. [Ganz, Theorem 1.4 and Proposition 7.1](https://hexagonmath.org/pdf/2612.00398v1)

The classification, exact rank divisibility and exclusion of nonreal scalar pairs are written proofs. The prior Hadamard–Clifford construction and the characterization of minimizers are used at their stated scopes.
