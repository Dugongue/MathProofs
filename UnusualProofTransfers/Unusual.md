# Active modal tomography from loaded resonance spectra

Consider \(n\) accessible displacement coordinates of a linear spring network with known unit masses. Its real symmetric stiffness matrix \(K\) is unknown. An elastic load of shape \(v\in\mathbb R^n\) adds the energy \((v^{\mathsf T}x)^2/2\), so it changes stiffness by \(vv^{\mathsf T}\). In addition to these rank-one loads, the protocols below use known separate ground springs, giving a single fixed diagonal modification in every experiment. The data are the complete modal spectra under each load. Displacements, mode shapes and response amplitudes are unobserved.

For scalar positive springs and groundings, the recovered \(K\) gives the edge weight \(-K_{ij}\) and the grounding \(\sum_j K_{ij}\). No network topology is assumed. Known unequal positive masses can be handled by normalizing with the known diagonal mass matrix and implementing the corresponding load shapes in the original coordinates.

The measurement model differs from classical inverse problems for Jacobi spring chains and from network inverse problems based on boundary displacement-to-force maps at fixed frequency. We use a standard spectral perturbation identity, and add deterministic diagonal tagging, a shared reference load, and uniformly conditioned reconstruction. [Jacobi spring-mass inverse problems](https://www.sciencedirect.com/science/article/pii/S0024379596003163) · [Draper et al., matrix-valued inverse problems on networks, §6](https://www.math.utah.edu/~fguevara/pubs/Draper_2019_MVN.pdf)

## 1. Stiffness from \(n+2\) real resonance spectra

**Theorem 1.** Suppose \(K\) is real symmetric with a known bound \(M\ge\|K\|_{\mathrm{op}}\). In the undamped model, the \(n+2\) full squared-frequency spectra of one diagonally tagged system and \(n+1\) fixed rank-one elastic loads determine \(K\) exactly. All loads can be chosen nonnegative, with rational shape when the bound is rational. The protocol is deterministic and works for every \(K\), including repeated original frequencies and disconnected networks.

There are absolute \(c,C>0\) such that if each squared frequency is read to absolute error at most \(\epsilon\le c n^{-5/2}\), the same data give
\[
\|\widehat K-K\|_{\mathrm{op}}
\le C(1+\Lambda)n^{7/2}\epsilon,
\]
where \(\Lambda=Ln+M\) and \(L=64n(M+1)\) is the known diagonal tag spacing. Reconstruction takes a polynomial number of arithmetic operations.

### Mode localization and phase recovery

Add the fixed diagonal \(D=L\operatorname{diag}(1,\ldots,n)\). Write \(A=K+D\). Its ordered eigenvalues \(\lambda_i\) satisfy \(|\lambda_i-Li|\le M\) by the symmetric eigenvalue perturbation bound. In particular they are distinct with gap at least \(g=L-2M\ge32n\).

For a unit real eigenvector \(u\) at the \(i\)-th eigenvalue, let \(J\) contain the coordinates other than \(i\). On this complement, \(D_{JJ}-\lambda_i I\) has inverse norm at most \(1/(L-M)\). Perturbing by \(K_{JJ}\) leaves inverse norm at most \(1/(L-2M)\), by the Neumann series. The eigenvector equation therefore gives
\[
\|u_J\|\le \frac{M}{L-2M}|u_i|\le \frac{|u_i|}{16\sqrt n}.
\]
Orient \(u_i>0\), and choose \(w=\mathbf 1/n\). Since \(\|w_J\|\le1/\sqrt n\) and \(|u_i|\ge1/2\), this gives \(s=w^{\mathsf T}u\ge1/(4n)\). With \(h=1/(16n)\), each \((w+h e_j)^{\mathsf T}u=s+h u_j\) is also positive and at least \(3/(16n)\).

Measure the spectrum of \(A\) itself, the spectrum under the reference load \(w\), and the \(n\) spectra under loads \(w+h e_j\), each applied separately to the same \(A\). Let \(P(t)=\det(tI-A)\) and \(P_v(t)=\det(tI-A-vv^{\mathsf T})\). The determinant lemma gives
\[
\frac{P_v(t)}{P(t)}
=1-\sum_k\frac{(v^{\mathsf T}u_k)^2}{t-\lambda_k}.
\]
Thus the squared projection \(r_k(v)=(v^{\mathsf T}u_k)^2\) is recovered as \(-P_v(\lambda_k)/P'(\lambda_k)\), regardless of eigenvalue overlaps between the two spectra. By the signs just proved,
\[
(u_k)_j=\frac{\sqrt{r_k(w+h e_j)}-\sqrt{r_k(w)}}h .
\]
This uses the positive real square root. It determines each eigenvector in the correct physical coordinates. Recover \(K=\sum_k\lambda_k u_k u_k^{\mathsf T}-D\).

### Stable residue evaluation

Let \(\mu_j\) denote the ordered eigenvalues with any one load \(v\). Because \(\|v\|\le2\), one has \(|\mu_j-\lambda_j|\le4\). The residue uses the following product, which avoids any large Vandermonde solve:
\[
r_k(v)=(\mu_k-\lambda_k)
      \prod_{j\ne k}\left(1-\frac{\mu_j-\lambda_j}{\lambda_k-\lambda_j}\right).
\tag{1}
\]
Every exact factor is within \(4/g\) of 1. Substituting noisy eigenvalues into the formula changes the leading difference by at most \(2\epsilon\), and changes each factor by at most \(C\epsilon/g\) for \(\epsilon\le1\), by the quotient rule with denominator at least \(g-2\). Each noisy factor has modulus at most \(1+6/(g-2)\). Telescoping the products bounds their difference by \(C n\epsilon/g\), since the partial products are bounded by an absolute constant. Consequently every reconstructed residue has absolute error at most \(C\epsilon\).

For the loads used, the true square roots are at least \(3/(16n)\). Replace negative noisy residues by zero when taking square roots. The square-root error is at most \(C n\epsilon\), by rationalizing the difference and using the lower bound for the true square root. Dividing by \(h\) gives coordinate error \(C n^2\epsilon\). Each estimated eigenvector has Euclidean error at most \(C n^{5/2}\epsilon\). For sufficiently small \(c\), normalize each such vector, and the error of its rank-one orthogonal projector is at most \(C n^{5/2}\epsilon\). Combining the \(n\) spectral terms and subtracting the exact \(D\) proves the operator-norm estimate.

## 2. Stiffness and damping from \(n+2\) complex resonance spectra

**Theorem 2.** Suppose the same system has an unknown real symmetric viscous damping matrix \(C\), and \(M\ge\max(\|C\|_{\mathrm{op}},\|K\|_{\mathrm{op}})\) is known. Its tagged characteristic pencil is \(Q(z)=z^2I+zC+K+D\). The \(n+2\) complete complex pole spectra under deterministic nonnegative elastic loads determine both \(C\) and \(K\) exactly. No original simplicity, proportional damping, or topology is required. The method also has polynomial error amplification. For the tags below let \(\Lambda=Ln+R\). If every pole is read with complex absolute error at most \(\epsilon\le c/(n^6\Lambda^5)\), the reconstructed real matrices satisfy
\[
\|\widehat C-C\|_{\mathrm{op}}+\|\widehat K-K\|_{\mathrm{op}}
\le C_0 n^6\Lambda^5\epsilon
\]
for absolute constants \(c,C_0>0\).

The spectrum here consists of all \(2n\) roots of the determinant of the pencil in each experiment, including decay rates. The loads change only stiffness. Arbitrary real symmetric matrices are covered algebraically, while the mechanical interpretation uses passive spring and damping matrices.

### Isolating \(2n\) modes with stiffness tags

Choose \(R=8(M+5)\), \(L=64nR\), \(\omega_i=Li\), and \(D=\operatorname{diag}(\omega_i^2)\). The reference pencil \(Q_0(z)=z^2I+D\) has poles at the \(2n\) prescribed centers \(\pm \mathrm{i}\omega_i\). On a circle of radius \(r=R/2\) about any one center, \(z\) is at distance at least \(r\) from every center. For each pair \(\pm\mathrm{i}\omega_j\), at least one distance is at least \(|z|\), by averaging their squares. Thus
\[
\min_j|z^2+\omega_j^2|\ge r|z|.
\]
For the baseline and for each load with \(\|v\|\le2\),
\[
\|Q_0(z)^{-1}(zC+K+vv^{\mathsf T})\|
\le \frac{|z|M+M+4}{r|z|}<\frac12.
\]
Here \(|z|\ge L-r\ge1\), and the chosen \(r\) gives the strict bound. The homotopy multiplying the perturbation by a parameter in \([0,1]\) stays nonsingular on each circle. By the argument principle, every disk contains one zero of \(\det(Q(z)+vv^{\mathsf T})\) counted with multiplicity. Since the determinant is monic of degree \(2n\), there are no further zeros. The same applies to the unperturbed tagged pencil. In particular all the poles are simple, and for any load they can be matched to the baseline by the known disks.

At a baseline pole \(z_k\) in the \(i\)-th positive or negative disk, restrict the equation \(Q(z_k)u=0\) to coordinates \(J\) other than \(i\). For the diagonal complement all distances to its centers are at least \(L-r\), so its inverse norm is at most \(1/((L-r)|z_k|)\). Including \(C_{JJ}\) and \(K_{JJ}\) gives inverse norm at most \(2/((L-r)|z_k|)\), by the same Neumann estimate. Since \(\|z_k C_{Ji}+K_{Ji}\|\le2M|z_k|\), it follows that
\[
\|u_J\|\le \frac{4M}{L-r}|u_i|\le\frac{|u_i|}{16\sqrt n}.
\tag{2}
\]
This applies to complex vectors, so one can normalize \(u_i=1\). Hence \(\|u\|\le2\) and \(|w^{\mathsf T}u|\ge1/(2n)\), with \(w=\mathbf 1/n\) as in Theorem 1.

### Recovering the matrix residues and the pencil

At each simple zero \(z_k\), the pencil has rank \(n-1\), since a lower rank would give zero adjugate and a zero first derivative of its determinant. The inverse has a simple pole with a symmetric rank-one residue \(B_k\) proportional to \(u u^{\mathsf T}\), using transpose and no conjugation. In fact
\[
B_k=\frac{u u^{\mathsf T}}{u^{\mathsf T}Q'(z_k)u}.
\tag{3}
\]
To see this, write \(B_k\) as a nonzero scalar times \(u u^{\mathsf T}\) from the adjugate. Compare constant terms in \(Q(z)Q(z)^{-1}=I\) near \(z_k\) and left-multiply by \(u^{\mathsf T}\). This determines the scalar and proves the denominator is nonzero.

Let \(P_0(z)=\det Q(z)\) and \(P_v(z)=\det(Q(z)+vv^{\mathsf T})\), both recoverable as monic polynomials from their roots. The determinant lemma gives \(P_v/P_0=1+v^{\mathsf T}Q^{-1}v\). From the two spectra, the residue \(r_k(v)=v^{\mathsf T}B_kv=P_v(z_k)/P_0'(z_k)\) is therefore known. Use the same \(n+1\) loads \(w,w+h e_j\) as before, where \(h=1/(16n)\). The reference residue \(r_k(w)\) is nonzero by (2) and (3). Define \(c=u/(w^{\mathsf T}u)\). Since \(|c_j|\le 4n\) for every \(j\),
\[
\frac{r_k(w+h e_j)}{r_k(w)}=(1+h c_j)^2,\qquad |h c_j|\le1/4.
\]
The square root with positive real part recovers \(1+h c_j\) uniquely. The \(n\) resulting entries determine \(B_k=r_k(w)c c^{\mathsf T}\).

The full inverse pencil is \(\sum_k B_k/(z-z_k)\), since it is proper and the poles are simple. Its expansion at infinity also equals
\[
Q(z)^{-1}
=z^{-2}I-z^{-3}C+z^{-4}(C^2-K-D)+O(z^{-5}).
\]
Comparing coefficients gives \(C=-\sum_k z_k^2 B_k\) and \(K=C^2-D-\sum_k z_k^3 B_k\). This returns every damping and stiffness entry.

### Polynomial stability with complex pole errors

The disks give a fixed labeling, with distance between baseline poles in different disks at least \(g=L-R\). For any load the displacement of a pole from its matched baseline pole is at most \(R\). The complex residue formula is the same product as (1), with opposite overall sign and \(2n\) poles. Each exact factor is within \(R/g\) of 1. Each noisy factor has modulus at most \(1+(R+2)/(g-2)\) for \(\epsilon\le1\), and its change is at most \(C\epsilon/g\) since \(R\le g\). As \(g\ge32nR\), partial products are bounded. Telescoping, and using the leading difference bounded by \(R\), again gives residue error at most \(C\epsilon\).

With the normalization \(u_i=1\), (2) gives \(\|u\|\le2\), and (3) gives \(|r_k(w)|\ge1/(48n^2\Lambda)\) because \(|u^{\mathsf T}Q'(z_k)u|\le12\Lambda\). Also \(\|B_k\|\le2\): integrate \(Q^{-1}\) on the enclosing circle, where \(\|Q^{-1}(z)\|\le2/(r|z|)\). In particular \(|r_k(w)|\le2\).

Each exact square-root argument above is in the disk \(|z-1|\le9/16\). A perturbation of size \(C\epsilon\) in both residues changes their ratio by at most \(C n^2\Lambda\epsilon\), keeping it in \(|z-1|\le3/4\) for the stated precision. On this disk the chosen square root is Lipschitz with an absolute constant. After dividing by \(h\), the estimated \(c\) has Euclidean error at most \(C n^{7/2}\Lambda\epsilon\) and norm at most \(C n\). The formula \(B_k=r_k(w)cc^{\mathsf T}\) then gives error \(C n^{9/2}\Lambda\epsilon\) in each residue matrix. Replacing \(z_k,B_k\) by their estimates in the sums of degrees two and three above introduces errors at most \(C n^{11/2}\Lambda^3\epsilon\) and \(C n^{11/2}\Lambda^4\epsilon\), respectively. The first is at most 1 for the stated precision. Thus the quadratic step \(\widehat C^2-C^2\) costs at most \((2M+1)\|\widehat C-C\|\). Taking real parts if necessary and combining these bounds gives the displayed conservative polynomial estimate.

## 3. Removing the reference experiment

**Corollary.** Both reconstructions can use just \(n+1\) complete spectra, including the tagged baseline. Keep the \(n\) loads \(v_j=w+h e_j\) and omit the separate load \(w\). The previous orders of the stability estimates still hold, up to absolute constants.

Let \(V\) have rows \(v_j^{\mathsf T}\). Then \(V=hI+\mathbf1\mathbf1^{\mathsf T}/n\) and \(\|V^{-1}\|_{\mathrm{op}}\le 1/h\). In the real case the positive square root of each residue is \(v_j^{\mathsf T}u\). Apply \(V^{-1}\) to the vector of square roots to recover \(u\). The per-entry square-root error is \(O(n\epsilon)\), so multiplying by \(V^{-1}\) gives the previous \(O(n^{5/2}\epsilon)\) Euclidean error.

In the damped case normalize \(u_i=1\) as before and take \(v_1\) as the reference among the measured loads. Then \(|v_1^{\mathsf T}u|\ge 7/(8n)\) by (2) and \(h=1/(16n)\). Also \(|u_j-u_1|\le17/16\) for all \(j\). Hence
\[
\frac{r_k(v_j)}{r_k(v_1)}
=\left(1+\frac{h(u_j-u_1)}{v_1^{\mathsf T}u}\right)^2,
\qquad
\left|\frac{h(u_j-u_1)}{v_1^{\mathsf T}u}\right|\le\frac{17}{224}.
\]
The principal square roots form the vector \(Vu/(v_1^{\mathsf T}u)\). Apply \(V^{-1}\) to obtain \(c=u/(v_1^{\mathsf T}u)\) and set \(B_k=r_k(v_1)cc^{\mathsf T}\). The lower bound on the reference amplitude gives the same \(O(n^2\Lambda\epsilon)\) error per square root as before. The norm of \(V^{-1}\) is \(O(n)\), hence the recovered \(c\) again has error \(O(n^{7/2}\Lambda\epsilon)\). The reconstructed residues then give the stiffness and damping bounds by the same estimates on their weighted sums.

## Probe count with one fixed tagging

The linear dependence on \(n\) cannot be removed by using only a fixed diagonal tagging and rank-one spectra. Suppose a tagged real symmetric matrix has simple spectrum, as here, and \(m\le n-2\) rank-one probe shapes have been used. Any orthogonal transformation fixing the span of all probe shapes fixes their load matrices under conjugation. Its orthogonal complement has dimension at least two, and a nontrivial sufficiently small plane rotation there cannot commute with a simple-spectrum symmetric matrix. Conjugate the tagged matrix by such a rotation, and subtract the same fixed diagonal tagging. This produces a different network with identical spectra in every experiment. If the original matrix lies in the interior of the complete positive-spring, positive-grounding family with slack in its norm bound, small rotations preserve these conditions. For an adaptive deterministic protocol, the indistinguishable transcript also forces the same sequence of probes. Thus at least \(n-1\) rank-one probes are needed on this open subclass under the fixed-tagging model. The reduced protocols above use \(n\).

These are informal proofs for an idealized measurement model with coordinate access and complete spectra. Each rank-one experiment requires a coordinated elastic load across the coordinates. The perturbation identity is classical. The controlled diagonals and common positive load are what make the inverse witness explicit and polynomially stable without knowledge of a graph or a genericity assumption. [Leite and Tomei, The geometry of spectral interlacing](https://www.sciencedirect.com/science/article/abs/pii/S0022247X22006199)
