# Integer tiling obstructions as a loop-surgery calculation

Let \(f\in\mathbb Z[x^{\pm1},y^{\pm1}]\) be a finitely supported convolution kernel. Assume \(f(\zeta,\eta)\ne0\) whenever both arguments are roots of unity. Fix \(N\ge1\) and an \(N\)-periodic integer target \(g\) on \(\mathbb Z^2\), with period \(N\) in both coordinates. Write \(q=N^2\) and let \(A\) be the \(q\times q\) matrix of convolution by \(f\) on the finite torus.

**Theorem.** The equation \(f*a=g\) has a bounded integer solution exactly when \(A^{-1}g\) is integral. The least positive multiplier \(h\) for which \(hg\) has a bounded integer solution is the order of \([g]\in\operatorname{coker} A\). This obstruction group can be realized as \(H_1(W;\mathbb Z)\) of a closed four-manifold obtained by framed loop surgery. For its coordinate puncture, the dimension of the unlifted empty-link evaluation over \(\mathbb C\) equals the number of obstruction classes. With the chosen surgery presentation their dual characters give an exact test for the vanishing of \([g]\).

**Proof.** Greenfeld and Tao's planar integer tiling theorem gives a periodic integer solution whenever a bounded integer solution exists. Take a common multiple \(L\) of its two periods and \(N\). Fourier diagonalization on the \(L\)-torus shows that convolution by \(f\) is invertible over \(\mathbb C\), since every character is a pair of roots of unity. Translating the solution by \(N\) in either direction and subtracting gives a vector in the kernel. Thus the solution already has period \(N\). The reverse implication follows by periodically extending \(A^{-1}g\). Applying the equivalence to \(hg\) proves the order formula. [Greenfeld and Tao, Theorem 1.8](https://arxiv.org/abs/2505.06757)

Start with the connected sum of \(q\) copies of \(S^1\times S^3\). Represent the columns of \(A\) by oriented loops in its free fundamental group using any words with the prescribed exponent sums. General position in dimension four makes these finitely many loops embedded and pairwise disjoint. Their oriented normal bundles over a circle are trivial, so choose framings and do loop surgery. Abelianization kills precisely the columns and gives \(H_1(W;\mathbb Z)=\operatorname{coker}A\). Fourier diagonalization gives
\[
 |\det A|=\left|\prod_{\zeta^N=\eta^N=1}f(\zeta,\eta)\right|.
\]
The determinant surgery theorem of the companion manuscript identifies this number with \(\dim_{\mathbb C}H^*K_{W^\circ}(e)\) and puts the cohomology in bidegree \((0,0)\). [Gluing, sweep operators and skein width in dimension four, surgery theorem](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Gluing-sweep-operators-and-skein-width-in-dimension-four-December-4-2026/paper.pdf)

In the presentation by the dotted meridians the row relations give \(B=\operatorname{coker}A^{\mathsf T}\). For \(y\in B\), set \(\chi_y([g])=\exp(2\pi i\,y^{\mathsf T}A^{-1}g)\). Changing either integer representative changes the exponent before multiplication by \(2\pi i\) by an integer. If every character is 1, testing the standard basis forces \(A^{-1}g\) to be integral. The converse follows directly. The same argument in the other variable proves perfection. Character orthogonality now gives the exact indicator
\[
 {\bf1}_{\text{bounded integer solution}}=|B|^{-1}\sum_{y\in B}\chi_y([g]).
\]
These characters are calculated from the surgery presentation; the proof requires no extra measurement operation in the topological theory. ∎

For \(f=2-x\), the \(N\) horizontal rows give cyclic groups of order \(2^N-1\): in each row the relations successively identify generators with powers of 2 times a first generator, and periodicity imposes \((2^N-1)e=0\). Thus the dimension is \((2^N-1)^N\). At \(N=2\) it is 9 and a target supported at one site first becomes solvable after multiplication by 3. The torsion-zero hypothesis is substantive. For \(f=1+x\) and the constant target 1 there is an alternating integer solution of period 2, although the period-one matrix \([2]\) gives a nonzero obstruction.
