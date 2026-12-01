# Symmetric rank-two completion with a unimodular anchor

An input is a partial symmetric integer matrix, with arbitrary specified upper-triangular entries and any subset of diagonal entries. One prescribed principal \(2\times2\) block \(Q\) is symmetric and unimodular. The question asks whether the remaining entries admit an integer symmetric completion of rank two over \(\mathbb Q\).

**Theorem.** This decision problem is NP-complete even when the anchor \(Q\) varies as part of the input. Hardness already holds with \(Q=I_2\), all observations binary and the completion required to be positive semidefinite. In particular the standard anchored positive semidefinite model has polynomial-time decidability at dimension one, NP-completeness at dimension two, and computably enumerable completeness starting at dimension three. The NP result permits arbitrary missing or prescribed diagonals outside the anchor.

The model with \(Q=I_2\) asks for exact integer Gram embeddings of a similarity data set. Previous rank-constrained positive semidefinite completion hardness is over real matrices. Here both the existence and complexity classification concern integral completions with this identity anchor. [E.-Nagy, Laurent and Varvitsiotis, rank-constrained positive semidefinite completion](https://arxiv.org/abs/1203.6602)

## 1. The anchor and the twisted edge equations

Put the prescribed block first. Block elimination shows that

\[
\operatorname{rank}\begin{pmatrix}Q&B\\B^{\mathsf T}&C\end{pmatrix}
=2+\operatorname{rank}(C-B^{\mathsf T}Q^{-1}B).
\]

Since \(Q^{-1}\) is integral, rank two is equivalent to giving one vector \(v_i\in\mathbb Z^2\) per index, whose scores are \(v_i^{\mathsf T} Q v_j\). The columns of \(Q^{-1}B\) give the vectors for the unanchored indices in one direction. Any set of such scores gives an integer completion of rank at most two in the other, and the anchor forces equality. For \(Q=I_2\) these are Gram scores, so rank two already implies positive semidefiniteness.

Set a vertex to zero if all its incident scores, including its diagonal score if prescribed, are zero. Any remaining vector has a nonzero content dividing all its incident scores. Guess the positive contents and divide them out of the vectors and scores, rejecting if a score is not divisible by both contents' product. The content of a diagonal score is divided out twice. Every retained vector is now primitive and therefore equals \(g_i e_1\) for some \(g_i\in\mathrm{SL}_2(\mathbb Z)\).

Write

\[
J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad D=JQ.
\]

The identity \(\det(u,Dv)=u^{\mathsf T}Qv\) turns each score into a determinant. Also \(D\) has trace zero, \(\det D=\det Q\), and \(D^2=-\det(Q)I\). Choose a fixed diagonal \(E=\mathrm{diag}(1,\det Q)\), which fixes \(e_1\) and has the same determinant as \(D\). The primitive score for an edge \(i\to j\) is now the lower-left entry of the determinant-one relative matrix

\[
X_e=g_i^{-1}Dg_jE.
\]

Use the integer double-coset classification of this relative matrix. If its required lower-left entry is \(b\ne 0\), choose a first coordinate representative \(a\bmod |b|\) coprime to \(b\) and a matrix \(A_e\) of determinant one with first column \((a,b)^{\mathsf T}\). If it is zero, choose \(A_e=I\) or \(-I\). With \(T=\begin{pmatrix}1&1\\0&1\end{pmatrix}\), the required relative matrix is exactly an expression \(X_e=T^{p_e} A_e T^{q_e}\) for integer exponents. Left shears perform the first-coordinate congruence shift and right shears vary the second column without changing the first. The content and representative guesses have polynomial bit length. The matrices \(A_e\) can be encoded by polynomial-size straight-line words using Euclidean row reduction and repeated squaring. [Diekert and Elder, Proposition 15.6](https://arxiv.org/pdf/1701.03297)

Write \(Y_e=X_eE^{-1}\). A forward edge gives \(g_j=D^{-1}g_iY_e\), and a reverse edge gives \(g_i=Dg_jY_e^{-1}\). For each connected component, choose a rooted spanning tree of its off-diagonal edges. Along its tree paths define the integer \(k_i\) by adding \(-1\) in the forward direction and \(+1\) in the reverse direction, and let \(P_i\) be the ordered product of the corresponding \(Y_e\) or \(Y_e^{-1}\). Then

\[
g_i=D^{k_i}g_\circ P_i,
\]

where \(g_\circ\in\mathrm{SL}_2(\mathbb Z)\) is the root lift. These expressions have determinant one because each tree step has the same determinant contribution on the left and right. For a non-tree edge \(e:i\to j\), the remaining condition is

\[
W_e=P_jY_e^{-1}P_i^{-1}=g_\circ^{-1}D^{k_i-k_j-1}g_\circ.
\]

A prescribed diagonal at a retained vertex is a loop \(i\to i\). The same formula applies with exponent \(-1\), so the algorithm includes diagonal constraints.

## 2. Conjugacy tests for the remaining root lift

First consider \(\det Q=-1\), when \(D^2=I\). Even exponents impose \(W_e=I\). If there are odd exponents, all corresponding \(W_e\) must equal one word \(W\). Each such word has determinant \(-1\), since the parity of the number of transfers in it equals the parity of \(k_i-k_j-1\). The root condition is that \(W\) be conjugate to \(D\) by a determinant-one integer matrix. It is equivalent to

\[
W^2=I,\qquad (W\equiv I\pmod 2)\ \Longleftrightarrow\ (D\equiv I\pmod 2).
\]

Indeed, an integer involution of determinant \(-1\) has primitive eigenvectors \(u,v\) for eigenvalues \(1,-1\). Their span \(L\) contains \(2\mathbb Z^2\), since \((I+W)x\) and \((I-W)x\) are integral eigenvectors whose sum is \(2x\). The quotient by \(L\) is cyclic because \(u\) is primitive. Thus the index of \(L\) is one or two. In index one, the eigenvectors form a basis and the involution is conjugate to \(\mathrm{diag}(1,-1)\). In index two, \(u\equiv v\pmod2\) because the two primitive reductions are dependent. The vectors \((u+v)/2,(u-v)/2\) form a unimodular basis and the involution swaps them. These two classes have reductions respectively equal and unequal to the identity modulo two. In each class, the basis can be taken with determinant one by composing with a commuting determinant-minus-one symmetry of the representative. This proves the equivalence.

Now let \(\det Q=1\), when \(D^2=-I\) and \(D^4=I\). Exponents congruent to zero or two impose \(W_e=I\) or \(-I\), respectively. If there are odd exponents, choose one of the corresponding words or its inverse as \(W\), so that all other odd conditions are \(W_e=W\) or \(W^{-1}\) as appropriate. The conjugacy condition is

\[
W^2=-I,\qquad W\bmod4\text{ is conjugate to }D\bmod4\text{ by an element of }\mathrm{SL}_2(\mathbb Z/4).
\]

Both \(W\) and \(D\) with square \(-I\) are \(\mathrm{GL}_2(\mathbb Z)\)-conjugate to \(J\). To see this, let multiplication by \(i\) act on \(\mathbb Z^2\) by the given matrix. The result is a finitely generated torsion-free module of rank one over the Gaussian integers. Torsion-freeness follows from \((aI+bW)(aI-bW)=(a^2+b^2)I\). The Gaussian integers are a PID, so a module generator gives a pair of integral basis vectors in which multiplication by \(i\) is \(J\). If an integral conjugator between \(W\) and \(D\) has determinant \(-1\) and there is a determinant-one conjugator modulo four, their quotient modulo four is an element of determinant \(-1\) centralizing \(D\) modulo four. Conjugate to \(J\) in \(\mathrm{GL}_2(\mathbb Z/4)\). Its centralizer there consists of the invertible matrices of the form \(\begin{pmatrix}a&-b\\b&a\end{pmatrix}\), with determinant \(a^2+b^2\), which cannot be \(-1\pmod 4\). The determinant-minus-one case is therefore excluded. Conversely, a determinant-one integer conjugator reduces to the required modular conjugator.

If a component has no odd conditions, there is no residual root restriction because the even powers of \(D\) in the loop equations are central. Different components can choose their root lifts independently.

## 3. Complexity and threshold

Guess all edge exponent residues modulo four. Evaluate the constant-size modular conditions above and restrict every variable to its guessed residue by substitution \(p=4p'+r\). All remaining conditions are a finite system of equations of compressed exponent words in the fixed group \(\mathrm{GL}_2(\mathbb Z)\). Their repeated variables are the remaining exponents and signed exponents can again be replaced by consistent differences of nonnegative ones. To enforce a finite list of identities \(U_s=1\), place their words between positive separator powers in \(\mathrm{GL}_2(\mathbb Z)*\langle z\rangle\), using \(zU_1zU_2\cdots zU_m z^{-m}=1\). Any remaining nonidentity syllables lie in the matrix group and cannot cancel across a positive power of \(z\). This group is fixed and virtually free, as \(\mathrm{GL}_2(\mathbb Z)\) is a finite extension of the virtually free \(\mathrm{SL}_2(\mathbb Z)\). The compressed exponent-equation theorem therefore gives NP membership. Conversely, its satisfying exponent assignment determines the tree products, and the conjugacy tests supply the root lifts. Their first columns lift each normalized score, completing the reduction. [Lohrey and Zetzsche, Section 3 and Theorem 18](https://arxiv.org/pdf/1509.05957) · [Diekert and Elder, Section 15](https://arxiv.org/pdf/1701.03297)

For hardness take ordinary width-two integer completion on a binary partial matrix. Make independent row and column vertices, prescribe the original entries as cross scores, and leave the same-side scores free. Add a prescribed identity anchor disjoint from these observations. Dot-product factors give Gram factors of the new instance, and the anchor chart recovers dot-product factors from any feasible symmetric rank-two completion. The earlier graph-coloring reduction provides NP-hardness for the binary rectangular source. The same construction at width three with anchor \(I_3\) gives computably enumerable completeness by Shitov's theorem and the integer arithmetic undecidability theorem. Enlarging the fixed identity anchor and taking a prescribed block diagonal with zero cross entries propagates the hardness to higher budgets. [Shitov, Theorem 7](https://arxiv.org/pdf/1611.01559)

For a prescribed identity anchor of dimension one, the factors are integers \(x_i\) with observed products \(x_i x_j\), including squares at prescribed diagonals. For anchor \((-1)\), negate the scores to reach this model. Set every factor not forced nonzero to zero, and reject any observed zero with two forced nonzero endpoints. In each remaining nonzero component, propagate along a spanning tree with root \(t\), giving \(x_i=t^{s_i}\alpha_i\) with \(s_i\in\{1,-1\}\) and fixed rational \(\alpha_i\). An edge with opposite exponents tests equality of a given rational product. An edge with equal exponents fixes one value of \(t^2\), so check consistency, integral square roots, and integrality of all factors. If every edge has opposite exponents, take the least common multiple of the positive-exponent denominators. A solution exists exactly when it divides all the negative-exponent coefficients as integers, as the root itself is an observed component variable with multiplier one. Rational coefficients along a spanning tree have polynomial bit lengths, so this is a polynomial-time test.

**Verification and scope.** The compressed group reduction and the conjugacy arguments are written proofs. `check_symmetric.py` verifies 160 twisted tree systems including 857 diagonal loops, and 120 conjugates in each of the four modular classes. `AlgebraAudit.lean` checks the determinant and order identities over commutative rings with `propext` and `Quot.sound`. The PSD statement uses the integral identity-anchor model. The NP upper bound requires a unimodular anchor. Publication priority for this integral anchored classification remains provisional.
