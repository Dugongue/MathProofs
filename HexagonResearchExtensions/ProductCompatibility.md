# Exact compatibility tradeoffs under synchronized product measurements

Three-fold unbiased measurements have an exact common generalized visibility. We determine the entire three-coordinate visibility region, allowing a different noise fraction at each setting, and determine it also for synchronized products of such triples. In a synchronized product, the setting is shared across the factors and the outcome records all their outcomes. The formula applies to arbitrary finite-dimensional factors, with possibly different outcome counts and ranks. It requires no symmetry assumption on the triples. [Designolle–Farkas, §IV and Appendix E](https://arxiv.org/html/2609.20728v1) · [Ganz, Theorem 1.2 and §3](https://hexagonmath.org/pdf/2612.00398v1)

## The theorem

For \(t\geq1\) and each factor \(l=1,\ldots,t\), let \(P^{(l)}\) consist of three projective measurements, each with \(n_l\geq 2\) outcomes on a nonzero finite-dimensional complex Hilbert space. For every selection \(X_1,X_2,X_3\), one projection from each setting, assume
\[
X_iX_jX_i=\frac{X_i}{n_l},\qquad
X_i(X_jX_k+X_kX_j)X_i=\frac{2X_i}{n_l^2}
\]
for distinct indices as appropriate. Write \(Q\) for the three product measurements, with
\[
Q_{a|i}=\bigotimes_{l=1}^tP^{(l)}_{a_l|i}.
\]
A vector \(\eta\in[0,1]^3\) is feasible when there is a parent \(G_s\succeq0\) indexed by full outcome selections \(s=(s_1,s_2,s_3)\), with \(\sum_sG_s=I\) and \(\sum_{s:s_i=a}G_s\succeq\eta_iQ_{a|i}\) for every \(i,a\).

Define
\[
r=\prod_{l=1}^t n_l^{-1/2},\qquad
\theta_l=\arccos(n_l^{-1/2}),\qquad
q=\max_{\epsilon\in\{-1,1\}^t}\cos\!\left(\sum_l\epsilon_l\theta_l\right).
\]
For \(w\geq0\) let \(L(w)\) be the largest root of
\[
z^3-\Bigl(\sum_i w_i\Bigr)z^2
+(1-r^2)\Bigl(\sum_{i<j}w_iw_j\Bigr)z
-(1-3r^2+2r^3q) w_1w_2w_3=0.
\]
Then \(\eta\) is feasible exactly when \(w\cdot\eta\leq L(w)\) for every \(w\geq0\). In particular the optimal common visibility is
\[
\frac{1+2r\cos\!\bigl(\tfrac13\arccos q\bigr)}{3}.
\]
If all factors have four outcomes, then \(q=1\) for even \(t\) and \(q=1/2\) for odd \(t\). The common visibility is respectively
\[
\frac{1+2^{1-t}}3,\qquad
\frac{1+2^{1-t}\cos(\pi/9)}3.
\]
The formula depends on the factor outcome counts alone, including when the factors are inequivalent and when their product is no longer three-fold unbiased.

### Selected Gram matrices

Suppress the factor index. Write \(A=X_1,B=X_2,C=X_3\), put \(n=n_l\), and fix an isometry \(V\) onto the range of \(A\) for each first-setting outcome. Every outcome has the same positive rank. Indeed the relation in both orders for two projections shows that \(\sqrt n\) times the matrix of inner products between isometric frames is unitary, so ranks match across settings. The frames
\[
W_1=V,\qquad W_2=\sqrt n\,BV,\qquad W_3=\sqrt n\,CV
\]
are isometries onto the three selected subspaces. The inner products with \(W_1\) are \(n^{-1/2}I\) and
\[
W_2^*W_3=n^{-1/2}J,\qquad J=n^{3/2}V^*BCV.
\]
The pairwise relations imply that \(J\) is unitary. The triple relation gives \(J+J^*=2n^{-1/2} I\). Consequently \(S=(J-J^*)/(2\mathrm i\sin\theta_l)\) is a self-adjoint involution and \(J=\cos\theta_l I+\mathrm i\sin\theta_l S\). For fixed \(A,B\), the sum of \(S\) over all \(C\) is zero, since summing \(J\) gives \(n^{3/2}V^*BV=\sqrt nI\). Hence each of the two signs of \(S\) occurs for at least one selection.

For the product, use \(W_i=\bigotimes_l W_i^{(l)}\). The weighted sum \(H_s=\sum_i w_iQ_{s_i|i}\) is \(F_sF_s^*\) with \(F_s=(\sqrt{w_i}\,W_i)_{i=1}^3\). Its nonzero eigenvalues are those of \(F_s^*F_s\). At positive weights the top eigenvalue of each nonzero Gram block is positive because its trace is \(\sum_iw_i\). Decompose the latter using the tensor products of the two sign eigenspaces of each factor. On the sign pattern \(\epsilon\) it is the scalar matrix
\[
K_\epsilon(w)=
\begin{pmatrix}
w_1&r\sqrt{w_1w_2}&r\sqrt{w_1w_3}\\
r\sqrt{w_1w_2}&w_2&r\sqrt{w_2w_3}\,u_\epsilon\\
r\sqrt{w_1w_3}&r\sqrt{w_2w_3}\,\overline{u_\epsilon}&w_3
\end{pmatrix},
\qquad u_\epsilon=\exp\!\left(\mathrm i\sum_l\epsilon_l\theta_l\right),
\]
tensored with the identity on that sign space. For positive weights its characteristic polynomial is the polynomial in the theorem with \(q\) replaced by \(\operatorname{Re}u_\epsilon\). Its largest root increases with \(\operatorname{Re}u_\epsilon\): increasing that parameter makes the new polynomial strictly negative at the old largest root, and it tends to \(+\infty\) to the right. Each sign pattern occurs for some combined selection because the individual signs can be realized separately. Thus \(\max_s\lambda_{\max}(H_s)=L(w)\) for positive weights and, by continuity, for nonnegative weights.

Any parent at visibility \(\eta\) obeys \(w\cdot\eta\leq L(w)\). Multiply each marginal inequality by \(w_iQ_{a|i}\) inside a trace and sum over \(i,a\). The lower side is \(w\cdot\eta\) times the dimension and the upper side is \(\sum_s\operatorname{Tr}(H_sG_s)\leq L(w)\operatorname{Tr}I\).

### Moments of the triangle phase

For each factor the full sums of \(W_i W_j^*\) and \(W_i S W_j^*\) over outcomes are scalar. When one outcome is held fixed, the corresponding sums belong to the span of \(I\) and the held projection, with coefficients independent of the outcome label. These statements allow the parent construction even if the largest eigenvalue is absent at some outcome selections.

Here are the reductions proving the moment statements. Set \(P_1=A,P_2=B,P_3=C\), \(d_1=1,d_2=d_3=\sqrt{n}\). Then \(W_iW_j^*=d_id_jP_iAP_j\). The diagonal expressions reduce to scalar multiples of a single projection, those with indices \(12,13\) and their adjoints to two distinct projections, and the \(23\) term and its adjoint to ordered products of \(A,B,C\) each used once. Completeness of each setting therefore gives the first moment statements.

For the second statements, \(W_iSW_j^*\) is \(d_id_jn^{3/2}/(2\mathrm i\sin\theta_l)\) times \(T_{ij}=P_iA[B,C]AP_j\), where \([B,C]=BC-CB\). The diagonal terms are
\[
T_{11}=A[B,C]A,\quad T_{22}=B[C,A]B/n,\quad T_{33}=C[A,B]C/n.
\]
Each of their full sums or sums holding one outcome fixed vanishes: at least one of the projections in the commutator is being summed and becomes the identity. The off-diagonal terms are
\[
T_{12}=\frac{2}{n^2}AB-\frac{2}{n}ACB,\quad
T_{13}=\frac{2}{n}ABC-\frac{2}{n^2}AC,\quad
T_{23}=\frac{2}{n^2}(BC-BAC),
\]
with \(T_{ji}=-T_{ij}^*\). For example \(ACBAB=ACB/n\) while \(ABCA+ACBA=2A/n^2\), giving the \(12\) expression. The \(13\) expression follows by interchanging \(B,C\) and negating. For \(23\), \(BABCAC=BC/n^2\) and \(B(ABCA+ACBA)C=2BAC/n^2\). Every off-diagonal monomial now uses each setting at most once, so summing a setting deletes its projection if present and multiplies by \(n\) otherwise. The moment identities follow.

### A parent attaining every support value

Fix \(w>0\) and, for each \(\epsilon\) reaching \(q\), choose one unit \(L(w)\)-eigenvector \(v^\epsilon\) of \(K_\epsilon(w)\). Let \(\Pi_s^\epsilon=\bigotimes_l(I+\epsilon_lS_l)/2\) and put
\[
U_s^\epsilon=L(w)^{-1/2}\sum_i\sqrt{w_i}\,v_i^\epsilon W_i\Pi_s^\epsilon,\qquad
E_s=\sum_{\epsilon:\operatorname{Re}u_\epsilon=q}U_s^\epsilon (U_s^\epsilon)^*.
\]
The Gram equations show that \(U_s^\epsilon\) is isometric on the range of \(\Pi_s^\epsilon\) and vanishes on its complement. Its image lies in the \(L(w)\)-eigenspace of \(H_s\). At least one \(E_s\) is nonzero. Each \(E_s\) is a linear combination, with coefficients independent of \(s\), of tensor products of single-factor terms \(W_i(I+\epsilon_l S_l)W_j^*/2\). Their full sums are scalar by the moment identities, so \(\sum_sE_s=\alpha I\) for some \(\alpha>0\). Hence \(G_s=E_s/\alpha\) is a parent.

Holding product outcome \(a=(a_l)_l\) fixed in setting \(i\), its marginal lies in the tensor product of the factor spans \(\operatorname{span}(I,P^{(l)}_{a_l|i})\). It therefore commutes with \(Q_{a|i}\) and acts on its range as one scalar \(\eta_i\). The scalar is independent of \(a\) by the single-factor identities. Positivity on the complementary subspace gives \(M_{a|i}\succeq\eta_iQ_{a|i}\). The trace bound now has equality in both steps, so \(w\cdot\eta=L(w)\).

The feasible region is compact, convex and coordinatewise downward closed by the definition through parents. Its support function agrees with \(L\) for every strictly positive \(w\), then for all \(w\geq0\) by continuity. A separating linear functional for a point of \([0,1]^3\) outside the region can be replaced by its coordinatewise positive part, since the region is downward closed and contains zero. Thus the inequalities give the whole region. The support formula is symmetric in the settings, so the region is permutation invariant. Averaging over permutations any point maximizing the all-ones functional gives a feasible constant vector with value \(L(1,1,1)/3\). Substituting \(z=1+2r x\) in its polynomial gives \(4x^3-3x=q\) and the stated largest root. For four-outcome factors, \(\theta_l=\pi/3\). Even \(t\) allows the signed sum zero, and odd \(t\) allows \(\pi/3\) and only odd multiples of it.

The uniform single-factor case is the theorem of Designolle–Farkas. Their spectral-parent argument is the starting point for the tensor product construction above. The new assertions are the full setting-dependent support formula and the exact synchronized-product rule. Even the product of two four-outcome factors has \(q=1\), so the selected-sum law for a three-fold unbiased triple of sixteen outcomes would give a different value. The proof above is a finite-dimensional operator argument. [Designolle–Farkas, Theorems 8 and 9](https://arxiv.org/html/2609.20728v1)
