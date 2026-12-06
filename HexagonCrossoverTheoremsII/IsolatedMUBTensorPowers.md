# Exact compatibility and collision minima for synchronized powers of dimension-six product MUBs

The isolated complex dimension-six triple in Erlwein's December 4 preprint is strongly unextendible at one copy. Every synchronized tensor power with at least two copies has exactly uniform outcomes on an entire orthonormal basis. Its generalized compatibility threshold has an exact formula for every copy count, and white noise gives a strictly smaller on-target weight at every count. The selected-sum bound comes from the incompatibility framework of Designolle, Skrzypczyk, Fröwis and Brunner. The mixed qubit–qutrit phase classes and the equality obstruction below yield the all-count formula and strict comparison for this particular triple. [Erlwein](https://hexagonmath.org/2612.00433v1) · [McNulty and Weigert](https://arxiv.org/abs/1203.6887) · [Designolle et al.](https://arxiv.org/abs/1805.09609)

## Statement

Write \(\omega=e^{2\pi i/3}\). Let the three bases of \(\mathbb C^2\otimes\mathbb C^3\) be the coordinate basis, the product Fourier basis, and the basis with columns
\[
\frac{1}{\sqrt6}\left(i^a(-1)^{pa}\omega^{r^2+\ell r}\right)_{a\in\mathbb F_2,\ r\in\mathbb F_3},\qquad p\in\mathbb F_2,\quad \ell\in\mathbb F_3.
\]
These are the isolated triple up to the choice of basis representatives. Use a common setting at all \(n\) sites and record the full outcome. Let \(P_{u|j}\) be the resulting three rank-one measurements on dimension \(D=6^n\), where \(j=0,1,2\). A parent is a positive operator valued measure \((G_s)\) on tuples \(s=(s_0,s_1,s_2)\) with marginals \(M_{u|j}=\sum_{s:s_j=u}G_s\).

Let \(\eta_{\mathrm g}\) be the largest \(\eta\in[0,1]\) such that some parent has \(M_{u|j}\succeq \eta P_{u|j}\), and let \(\eta_{\mathrm w}\) be the largest \(\eta\) with a parent for \(M_{u|j}=\eta P_{u|j}+(1-\eta)I/D\). Define
\[
\beta_n=\begin{cases}
\pi/12&n\text{ odd},\\
\pi/6&n=2,\\
0&n\ge4\text{ even}.
\end{cases}
\]
Then
\[
\eta_{\mathrm g}=\frac{1+2D^{-1/2}\cos(\beta_n/3)}3,
\qquad
\eta_{\mathrm w}<\frac{D\eta_{\mathrm g}-1}{D-1}
\quad(n\ge1).
\]
In addition, the three named synchronized bases embed in a set of \(2^n+1\) mutually unbiased bases. For \(n\ge2\) it follows that the minimum, over pure states \(\psi\), of the averaged collision probability \(\frac13\sum_{j,u}|\langle u|_j\psi\rangle|^4\) is exactly \(6^{-n}\). Each ray of any of the new bases attains that minimum.

## Phase classes and generalized compatibility

The local qubit and qutrit Weyl shifts and clocks permute the outcomes within each of the three settings. At each site they can bring any selected coordinate outcome and selected Fourier outcome to zero simultaneously, since shifts alter coordinate labels, and clocks alter Fourier labels. With this normalization in all sites the three selected vectors have coordinates
\[
v_0=|0,0\rangle,
\quad v_1(w)=D^{-1/2},\quad v_2(w)=D^{-1/2}z_{p,\ell}(w),
\]
where \(w=(a,r)\in\mathbb F_2^n\times\mathbb F_3^n\) and
\[
z_{p,\ell}(a,r)=i^{\sum a_j}(-1)^{p\cdot a}\omega^{\sum r_j^2+\ell\cdot r}.
\]
The normalized qubit sum is \((1+i(-1)^{p_j})/\sqrt2=e^{i(-1)^{p_j}\pi/4}\). Completing the square over \(\mathbb F_3\) gives \(\sum_x\omega^{x^2+\ell_jx}=i\sqrt3\,\omega^{-\ell_j^2}\). Thus \(\langle v_1,v_2\rangle=\rho e^{i\phi}\), with \(\rho=D^{-1/2}\), where the principal angle \(\phi\) is a sum of \(n\) steps from \(\{1,3,9,19\}\) in units \(\pi/12\), modulo 24. Every step independently occurs. For odd \(n\) the sum is odd so the angular distance from zero is at least \(\pi/12\). This is attained at \(n=1\) by \(1\) and at \(n=3\) by \(1+3+19=23\). Two steps never sum to zero modulo 24 and \(1+1=2\). Four steps sum to 24 by \(1+1+3+19\), and six steps by five copies of 1 and one copy of 19. Concatenating zero-sum blocks of lengths four and six supplies every even length at least four, and appending such blocks preserves the odd-length witnesses. This proves \(\min|\phi|=\beta_n\).

The other two off-diagonal overlaps in the Gram matrix of \(v_0,v_1,v_2\) are \(\rho\). The Gram matrix is conjugate by a diagonal unitary to a cyclic three-vertex matrix with edge phase \(\phi/3\). Its eigenvalues are \(1+2\rho\cos((\phi+2\pi k)/3)\), \(k=0,1,2\). Therefore \(S_s=\sum_jP_{s_j|j}\) has maximal possible largest eigenvalue \(L=1+2\rho\cos(\beta_n/3)\). At each maximizing selection this eigenvalue is simple. The normalized top eigenvector is
\[
\psi_s=\frac{v_0+e^{i\phi/3}v_1+e^{-i\phi/3}v_2}{\sqrt{3L}}.
\]
Indeed the coefficient vector in the numerator is a Gram eigenvector of squared norm 3. It follows that \(\langle\psi_s,P_{s_j|j}\psi_s\rangle=L/3\) in each setting.

For any parent, \(\sum_s\operatorname{Tr}(S_sG_s)\le DL\). The marginal domination inequality gives the opposite bound \(3D\eta\) for a proposed generalized visibility \(\eta\). To attain equality, fix a maximizing selection \(s\) and twirl \(|\psi_s\rangle\langle\psi_s|\) over the local projective Weyl group \(\Gamma\) on all \(2n\) prime-dimensional factors. Assign \(D/|\Gamma|\) times each conjugated projector to its corresponding tuple \(g s\), summing any repeated tuple. The Weyl twirl is scalar because the Weyl operators span all matrices and the twirl commutes with them, so the parent sums to \(I\). In each setting the diagonal Weyl subgroup fixes every outcome and acts with distinct characters on its eigenbasis, so the marginals are diagonal. Transitivity makes the number of group elements mapping the chosen outcome to any specified outcome equal to \(|\Gamma|/D\), and each contributes on-target overlap \(L/3\). Every marginal consequently dominates \((L/3)P_{u|j}\). This proves the sharp value of \(\eta_{\mathrm g}\).

## Why the white-noise bound is strict

The same trace gives the weak bound \(\eta_{\mathrm w}\le(DL/3-1)/(D-1)\). If a white parent attained that bound, equality in \(\sum_s\operatorname{Tr}(S_sG_s)\le DL\) would force every nonzero \(G_s\) to be a multiple of \(|\psi_s\rangle\langle\psi_s|\) at a maximizing selection. In fact each nonnegative deficit \(\operatorname{Tr}((LI-S_s)G_s)\) must vanish, which places the support in the kernel. Normalize each selection as above by Weyl operations. Coordinate outcomes are translated by these operations, so \(w\) records the same displacement from the selected coordinate outcome before and after normalization. For a nonzero displacement the squared coordinate amplitude of the normalized seed is
\[
\frac{2}{3LD}\bigl(1+C_s(w)\bigr),\qquad C_s(w)=\operatorname{Re}\bigl(e^{-2i\phi/3}z_{p,\ell}(w)\bigr).
\]
Take the expectation with weights \(\operatorname{Tr}(G_s)/D\). White noise requires \(\mathbb E C_s(w)=c\) independent of nonzero \(w\). To see this, sum the diagonal marginal at the displacement \(w\) over all selected coordinate outcomes and divide by \(D\). The result must be \((1-\eta_{\mathrm w})/D\) for every nonzero \(w\).

Put \(P=2^{n/2}\), \(Q=3^{n/2}\), \(A=\cos(\beta_n/3)\), and \(B=\cos(2\beta_n/3)\). The value \(C_s(0)\) is \(B\) and \(\sum_w C_s(w)=PQ A\) by the phase sum. The required constant is therefore
\[
c=\frac{PQ A-B}{P^2Q^2-1}>0.
\]
White noise would give the following two averages from summing only qubit displacements, and only qutrit displacements, respectively:
\[
S_2=B+(P^2-1)c,\qquad S_3=B+(Q^2-1)c.
\]
For \(\beta_n>0\) these satisfy \(S_3/S_2>Q/P\). Indeed
\[
PS_3-QS_2=(Q-P)((PQ+1)c-B)>0,
\]
because \((PQ+1)c-B=PQ(A-B)/(PQ-1)\) and \(A>B\).

For a seed write \(\phi=t\pi/12\). The phase of its qutrit sum is \(\theta_3=n\pi/2-2\pi\sum\ell_j^2/3\). The congruence modulo three in units \(\pi/12\) gives \(\sum\ell_j^2\equiv t\pmod3\), since the qubit phase is a multiple of three such units. Thus \(\theta_3\equiv n\pi/2-2\pi t/3\pmod{2\pi}\), and the qubit sum has phase \(\phi-\theta_3\). The actual two displacement sums of each seed are
\[
P\cos\left(n\pi/2-25\pi t/36\right),\qquad
Q\cos\left(n\pi/2-13\pi t/18\right).
\]
For odd \(n\), \(t=\pm1\). Both cosines acquire the same sign factor from \(n\) and \(t\), and their absolute values are \(\sin(55^\circ)\) and \(\sin(50^\circ)\), respectively. The actual averages therefore obey \(S_3=(Q/P)(\sin(50^\circ)/\sin(55^\circ))S_2\), which contradicts the required ratio. For \(n=2\), \(t=\pm2\), and the qutrit sum is \(3\cos(80^\circ)<\cos(20^\circ)=B\), whereas white noise requires \(S_3>B\). The strict comparison follows from \(3\sin(10^\circ)<\pi/6<\sqrt3/2<\cos(20^\circ)\). For every even \(n\ge4\), \(t=0\), and the qutrit sum is \((-1)^{n/2}Q\). The required sum \(1+(Q^2-1)/(PQ+1)\) is strictly between 1 and \(Q\). This excludes all cases. The feasible parent set with \(0\le\eta\le1\) is compact, so excluding equality makes the bound strict.

## Extension preserving the three bases

For \(p=2,3\) consider the field \(E=\mathbb F_{p^n}\). There is an \(\mathbb F_p\)-basis orthonormal for \((x,y)\mapsto\operatorname{Tr}_{E/\mathbb F_p}(cxy)\) for a suitable \(c\in E^\times\). For \(p=2\), take \(c=1\). This form is nonsingular and nonalternating, since the trace is onto and \(\operatorname{Tr}(x^2)=\operatorname{Tr}(x)^2\). Split off orthogonal unit vectors until the remaining summand is alternating, then split that summand into hyperbolic pairs. A unit vector \(e\) and one orthogonal hyperbolic pair \((u,v)\) can be converted to three orthogonal unit vectors \(e+u,e+v,e+u+v\). This gives the claimed basis, including when the alternating summand vanishes. For \(p=3\), changing \(c\) multiplies the determinant by the norm of the corresponding multiplier, which is onto \(\mathbb F_3^\times\). Choose the determinant square. Diagonalize the form, giving an even number of \(-1\) entries. Each pair of those becomes two unit entries by the change of basis \((e+f,e-f)\). This proves orthonormality in both cases.

In these coordinates, the multiplication operators \(M_a\) for \(a\in E\) are symmetric matrices because multiplication is self-adjoint for the trace pairing. Their graphs \(\{(u,M_a u):u\in\mathbb F_p^n\}\) are isotropic for the standard symplectic form. Distinct graphs intersect trivially because \(M_a-M_b\) is invertible when \(a\ne b\). Add the vertical subspace \(\{(0,v)\}\). Use the Weyl matrices labeled by each subspace to construct the corresponding joint eigenbasis. The Weyl matrices of each graph commute and span a diagonalizable algebra of dimension \(p^n\), yielding a full eigenbasis with one-dimensional eigenspaces. The two algebras of any distinct graph or vertical subspace are orthogonal after removing the scalar identity, since distinct Weyl operators are orthogonal in the trace inner product. The centered rank-one projections from their two eigenbases therefore have inner product zero, so the bases are mutually unbiased.

In each prime subsystem the vertical and zero-graph eigenbases are the synchronized coordinate and Fourier bases. For \(p=2\) the graph of \(I\) gives the synchronized Pauli \(Y\) basis. For \(p=3\) the graph of \(2I\) gives the synchronized chirp Fourier basis with vectors \(r\mapsto\omega^{r^2+\ell r}\), as seen by applying the shift–clock operator \(XZ^2\) in each coordinate. These graphs occur for the corresponding scalar elements of \(E\). After regrouping the prime factors, pair the \(2^n+1\) qubit bases injectively with qutrit bases, using the prescribed pairing on the three specified settings. The tensor products are mutually unbiased, since the squared overlaps multiply. For \(n\ge2\) the added bases give uniform probabilities in all three original settings. Cauchy–Schwarz gives collision at least \(1/D\) for each normalized outcome law, proving minimality. This retains the prescribed measurements within a standard prime-power construction. [Wootters and Fields](https://doi.org/10.1016/0003-4916(89)90322-9)

## The other product triple

The center of Erlwein's continuous family is the second product triple of McNulty and Weigert. Its first two settings are the same direct product bases. In the third, the two qubit \(Y\) outcomes select the two remaining qutrit Weyl bases, with graph slopes 1 and 2. For every even \(n\), its three synchronized bases lie in a set of at least \(3+\min(4,2^n-2)\) mutually unbiased bases. In particular the collision minimum of this triple is again \(6^{-n}\) for every even \(n\). [Erlwein, §3.1](https://hexagonmath.org/pdf/2612.00433v1#page=10) · [McNulty and Weigert, Theorem 3](https://arxiv.org/abs/1111.3632)

To construct the extension, let \(n=2k\). For \(a,b\in\{1,-1\}\subset \mathbb F_3\), use the four symmetric matrices \(N_{a,b}=\begin{pmatrix}a&b\\ b&-a\end{pmatrix}\). They are invertible since \(\det N_{a,b}=-a^2-b^2=1\) in \(\mathbb F_3\). The difference between any distinct pair is invertible by the same determinant calculation, since a sum of one or two nonzero squares in \(\mathbb F_3\) is nonzero. Also \(N_{a,b}-\operatorname{diag}(u,v)\) is invertible for every \(u,v\in\{1,-1\}\). Its determinant is \((a-u)(-a-v)-1\). The product is zero if \(u=a\) or \(v=-a\), and equals \(-4=2\) for the remaining choice. Hence the determinant is always nonzero.

For each of the four matrices take the direct sum of \(k\) copies to obtain a qutrit graph basis on all \(n\) sites. Each graph is transverse to the vertical and zero graphs, to each of the other three chosen graphs, and to every diagonal graph of slopes \(1,2\) independently chosen at each site. The trace-orthogonality argument above gives mutual unbiasedness for each corresponding pair of joint eigenbases. Pair up to four of these new qutrit bases with distinct qubit spread bases outside the three original qubit bases. Each product basis is unbiased to the first two original settings. In the third setting each individual vector is a qubit \(Y^{\otimes n}\) outcome times a qutrit outcome in one of the diagonal slope graphs. Both of these squared overlaps are uniform, making their product \(6^{-n}\). Mutual unbiasedness between the new bases follows from their transverse graphs. This gives at least five bases at \(n=2\) and at least seven at every even \(n\ge4\), while keeping the original three settings.
