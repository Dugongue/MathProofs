# Fourth-moment transition for determinant-weighted permanents

Let \(X\) be an \(n\times n\) complex matrix with unit columns, distributed with density proportional to \(|\det X|^{2t}\) relative to independent uniform spherical columns. The parameter \(t\) is any nonnegative real number. Denote the expectation by \(\mathbb E_t\) and set
\[
K_n(t)=\frac{\mathbb E_t|\operatorname{per}X|^4}{(\mathbb E_t|\operatorname{per}X|^2)^2}.
\]

**Theorem.** If \(n\to\infty\) and \(t_n\to\infty\) at any rate, then
\[
K_n(t_n)\sim \frac{2(n+t_n)}{t_n}\exp\!\left(-\frac{n}{n+t_n}\right).
\tag{1}
\]
If \(t_n\to t\ge0\), then
\[
\frac{K_n(t_n)}{n}\longrightarrow
e^{-1}\int_0^1\frac{x(1-x^2/4)^t}{\sqrt{1-x^2}}\,dx.
\tag{2}
\]
In particular the ratio stays bounded along a sequence of tilts exactly when the tilts are bounded below by a positive multiple of \(n\) eventually. For fixed \(a>0\), \(t_n/n\to a\) gives \(2(1+a)e^{-1/(1+a)}/a\). When \(t_n/n\to\infty\) the limit is \(2\). For each \(\delta>0\) and \(0<\theta<1\), there is a constant \(c_{\delta,\theta}>0\) such that for all \(n\ge2\) and \(t\ge\delta n\),
\[
\mathbb P_t\bigl(|\operatorname{per}X|\ge\sqrt{\theta\,\mathbb E_t|\operatorname{per}X|^2}\bigr)\ge c_{\delta,\theta}.
\tag{3}
\]
This is a fixed-scale lower-tail statement from Paley–Zygmund.

## Exact moment formulas

For \(x>0\) use \((x)_k=x(x+1)\cdots(x+k-1)\) and \((x)_0=1\). Let \(C_m=4^{-m}\binom{2m}{m}\), and for \(0\le J\le n\) with \(J\equiv n\pmod2\), define
\[
 B_{n,J}=\frac{2J+1}{n+J+1}\frac{C_{(n-J)/2}}{C_{(n+J)/2}},
 \qquad
 A_{n,J}(t)=\frac{(n+t)_{n+J}(n+t-1)_{n-J}}{(n+t)_n^2}.
\]
For \(n\ge2\) these give
\[
 \mathbb E_t|\operatorname{per}X|^2=
 \frac{(n+t)_n}{\binom{2n-1}{n}(n+t)^n},
 \qquad
 K_n(t)=\left(\frac{n+t}{n+t+1}\right)^n
 \sum_{J\equiv n\ (2)} B_{n,J}\frac{A_{n,J}(t)}{A_{n,J}(0)}.
 \tag{4}
\]

To derive them, let \(Z\) have density proportional to \(e^{-\operatorname{tr}Z^*Z}|\det Z|^{2t}\) on all complex \(n\times n\) matrices. Write its \(j\)th column as \(r_jX_j\). In polar coordinates the column-length squares \(r_j^2\) are independent \(\operatorname{Gamma}(n+t,1)\) and independent of \(X\). Homogeneity therefore gives
\[
\mathbb E|\operatorname{per}Z|^{2k}=(n+t)_k^n\mathbb E_t|\operatorname{per}X|^{2k}.
\tag{5}
\]
This is the column radial separation used by Sadahiro. The following calculation resolves the permanent's covariance into its irreducible components before applying that separation. [Sadahiro](https://hexagonmath.org/2612.00544v1)

For a partition \(\lambda\) of length at most \(n\), let \(S_\lambda\) denote the polynomial representation of \(\mathrm{GL}_n\) on a unitary Schur space of dimension \(d_\lambda=s_\lambda(1^n)\), with the invariant inner product chosen so that \(S_\lambda(Z)^*=S_\lambda(Z^*)\). The ensemble \(Z\) is biunitarily invariant. Conditional on the squared singular values \(x_1,\ldots,x_n\), one may use independent Haar unitary factors on the left and right. Two applications of Schur orthogonality show that the covariance of a matrix coefficient \(\langle v,S_\lambda(Z)w\rangle\) has second moment
\[
 \|v\|^2\|w\|^2\,\frac{\mathbb E\,s_\lambda(x)}{d_\lambda^2}.
\]
Coefficients on inequivalent Schur spaces are orthogonal. The complex square singular-value Jacobian gives density proportional to \(\Delta(x)^2\prod_j x_j^t e^{-x_j}\), with \(\Delta\) the Vandermonde determinant. For the Schur average, use the bialternant formula \(s_\lambda(x)=\det (x_j^{\lambda_i+n-i})/\det(x_j^{n-i})\) and integrate the product of determinants by expanding their permutations. The resulting ratio is the determinant of \(\Gamma(t+\lambda_i+2n-i-j+1)\) divided by its value at \(\lambda=0\). Factor \(\Gamma(t+\lambda_i+n-i+1)\) from row \(i\). The remaining entries are monic rising factorials of degrees \(n-j\) in \(t+\lambda_i+n-i+1\), so the ratio of remaining determinants is the Weyl dimension \(d_\lambda\). Thus
\[
 \mathbb E\,s_\lambda(x)=d_\lambda\prod_{i=1}^n(n+t-i+1)_{\lambda_i}.
 \tag{6}
\]

The row-multilinear permutation sum has the symmetric-power coefficient realization \(\operatorname{per}Z=\langle v,\operatorname{Sym}^n(Z)v\rangle\), where \(v\) is the unit symmetrization of \(e_1\otimes\cdots\otimes e_n\). Indeed its \(n!\) summands are indexed by the relative permutation between the input and output copies of that vector. Equation (6) for \(\lambda=(n)\) gives the second moment.

For the fourth moment, the coefficient of \(\operatorname{per}^2\) is the coefficient of \(v\otimes v\) in \(\operatorname{Sym}^n(\mathbb C^n)^{\otimes 2}\). The squared projection length onto the Schur space \(\lambda=(n+J,n-J)\) is
\[
 w_{n,J}=\frac{(2J+1)n!}{(n-J)!!(n+J+1)!!}
 \quad (0\le J\le n,\ J\equiv n\pmod2),
 \tag{7}
\]
and vanishes for other indices. Here \(0!!=1\).

To verify this projection formula, realize the tensor product as bidegree \((n,n)\) in \(\operatorname{Sym}^{2n}(\mathbb C^n\otimes\mathbb C^2)\) with its unitary normalization. The vector \(v\otimes v\) corresponds to the unit monomial \(\prod_{i=1}^n x_i y_i\). A real rotation through \(\theta/2\) of each pair \((x_i,y_i)\) has diagonal coefficient \((\cos\theta)^n\) on that monomial. The Cauchy decomposition pairs the Schur space \(S_{(n+J,n-J)}\mathbb C^n\) with \(S_{(n+J,n-J)}\mathbb C^2\), whose restriction to \(\mathrm{SU}(2)\) is \(\operatorname{Sym}^{2J}(\mathbb C^2)\). Bidegree \((n,n)\) selects its one-dimensional zero weight. The diagonal rotation coefficient on that line is \(P_J(\cos\theta)\), as is seen by expanding the rotated \(x^Jy^J\). Here \(P_J\) is the Legendre polynomial. Consequently \(x^n=\sum_J w_{n,J}P_J(x)\). Orthogonality and Rodrigues' formula give \(w_{n,J}=(2J+1)\int_{-1}^{1}x^nP_J(x)\,dx/2\). Integrating by parts \(J\) times and using the beta integral gives (7).

Equation (6) now gives \(\sum_J w_{n,J}^2(n+t)_{n+J}(n+t-1)_{n-J}/d_{(n+J,n-J)}\) for the fourth moment of the Gaussian model. The Weyl dimension formula gives
\[
 d_{(n+J,n-J)}
 =\frac{(2J+1)(2n+J-1)!(2n-J-2)!}
 {(n+J+1)!(n-J)!(n-1)!(n-2)!}.
\]
Consequently \(w_{n,J}^2\binom{2n-1}{n}^2 A_{n,J}(0)/d_{(n+J,n-J)}=B_{n,J}\) by substituting the double factorials. Dividing by the second moment squared and using (5) proves (4).

## The asymptotic transition

The ratios in (4) have a useful positive product expression. Put \(R_J(t)=A_{n,J}(t)/A_{n,J}(0)\). The gamma recurrence gives
\[
 \begin{aligned}
 R_0(t)&=\frac{(n+t-1)(2n-1)}{(2n+t-1)(n-1)},\\
 \log(R_J(t)/R_0(t))
 &=-\sum_{i=0}^{J-1}\int_{2n}^{2n+t}
       \frac{2(i+1)}{(x+i)(x-i-2)}\,dx.
 \end{aligned}
 \tag{8}
\]
Here \(R_0\) is defined by the same \(A_{n,0}\) even when \(J=0\) has the wrong parity for the sum. This follows by differentiating \(\log((x+i)/(x-i-2))\). The integrand is finite because \(x\ge2n\) and \(i\le n-1\).

Suppose \(t_n\to\infty\). Put \(\tau=n t_n/(2n+t_n)\) and \(h=n/\sqrt{\tau}\). Then \(\tau\to\infty\), \(\tau\le n\), and \(h\to\infty\). Since \((x+i)(x-i-2)=x^2-2x-i(i+2)\le x^2\), (8) implies
\[
 R_J(t_n)/R_0(t_n)\le \exp\bigl(-J(J+1)/(2h^2)\bigr).
\tag{9}
\]
On bounded sets of \(J/h\) the denominators in (8) are \(x^2(1+o(1))\) uniformly for all \(x\ge2n\), since \(J/n=O(\tau^{-1/2})\). Hence \(R_J/R_0=\exp(- (J/h)^2/2+o(1))\) on those sets.

Stirling's estimate yields \(C_m\asymp (m+1)^{-1/2}\), and \(C_{(n-J)/2}/C_{(n+J)/2}=1+o(1)\) uniformly for \(J/h\) bounded. On the same sets \(B_{n,J}=(2J+1)(1+o(1))/n\). Also \(B_{n,J}\le C(J+1)/n\) for \(J\le n/2\), and \(\sum_{J>n/2} B_{n,J}=O(n)\) by \(B_{n,J}\le C\sqrt{n/(n-J+1)}\). Equation (9) makes the \(J>n/2\) contribution \(O(ne^{-\tau/8})=o(h^2/n)\). For \(Mh<J\le n/2\), (9) and the bound by \(C(J+1)/n\) bound the sum divided by \(h^2/n\) by a constant times a Gaussian-tail integral tending to zero as \(M\to\infty\). For \(J/h\) bounded we have a Riemann sum with mesh \(2/h\) due to the parity condition. In total,
\[
 \sum_{J\equiv n\ (2)} B_{n,J} R_J(t_n)/R_0(t_n)
 \ \sim\ \frac{h^2}{n}\int_0^\infty y e^{-y^2/2}\,dy
 =\frac{2n+t_n}{t_n}.
\]
The factor \(R_0(t_n)\sim 2(n+t_n)/(2n+t_n)\) and the radial factor in (4) is asymptotic to \(e^{-n/(n+t_n)}\), both uniformly for nonnegative \(t_n\) as \(n\to\infty\). This proves (1).

For bounded tilts \(t_n\to t\), (8), now with mesh \(1/n\) in \(i\), gives \(R_J(t_n)\to(1-x^2/4)^t\) when \(J/n\to x\), uniformly over \(0\le x\le1\). In detail \(R_0\to1\) and the sum of integrands converges after scaling \(i/n\) to the integral of \(2u/(4-u^2)\) from \(0\) to \(x\). For \(J/n\to x<1\), the central binomial factors give \(B_{n,J}\to 2x/\sqrt{1-x^2}\). The bound \(B_{n,J}\le C\sqrt{n/(n-J+1)}\) gives an \(O(\sqrt{\eta}+1/\sqrt n)\) tail for the ratio in (2) over \(J/n\ge1-\eta\). Equation (4) and the Riemann sum on the parity grid give (2).

The boundedness criterion follows by taking subsequences. If a sequence has tilts with \(t_n/n\to0\) on a subsequence, it has a further subsequence where the tilt diverges or converges to a finite limit. Equations (1) and (2) each force divergence of the fourth-moment ratio on that further subsequence. For \(t_n\ge\delta n\) the right-hand side of (1) is uniformly bounded. The finitely many small dimensions have bounded ratios on \(t\ge0\) by the rational formula (4) and the existence of its finite limit at infinity. Paley–Zygmund then gives (3).

## Haar blocks at every mode count

Let \(Y\) be the upper \(n\times n\) block of Haar \(U(N)\) with \(N\ge n\), and let \(K^H_{n,N}\) be its normalized permanent fourth moment. If \(N/n^2\to0\), then
\[
 K^H_{n,N}\sim\frac{(N+n)^2}{2nN}.
\tag{10}
\]
If \(N/n^2\to\beta\in(0,\infty]\), then
\[
 \frac{K^H_{n,N}}n\longrightarrow
 \int_0^1\frac{x e^{-x^2/\beta}}{\sqrt{1-x^2}}\,dx,
\tag{11}
\]
where the exponential equals one at \(\beta=\infty\). Thus the normalized fourth moment remains bounded precisely when \(N=O(n)\), and it tends to \(2\) for the full Haar matrix \(N=n\). In the linear-mode regime Paley–Zygmund gives a uniform fixed-scale probability bound for a single collision-free output of ordinary boson sampling.

Embed the vector \(v\) used above into \(\operatorname{Sym}^n(\mathbb C^N)\) using the first \(n\) coordinates. The two-copy projection formula (7) is unchanged because the rotation calculation uses exactly the \(n\) occupied modes. Haar orthogonality in dimension \(N\) gives the second moment \(1/\binom{N+n-1}{n}\) and the fourth moment \(\sum_J w_{n,J}^2/d_{(n+J,n-J)}(N)\). By the hook-content formula \(d_\lambda(N)=(N)_\lambda/\prod_{\square\in\lambda}h(\square)\) with \((N)_\lambda=\prod_i(N-i+1)_{\lambda_i}\). After dividing by the second moment squared, the hook factors give the same \(B_{n,J}\) as in (4). Hence
\[
 K^H_{n,N}=\sum_{J\equiv n\ (2)}\frac{B_{n,J}}{A_{n,J}(N-n)}.
 \tag{12}
\]
This formula is a two-copy specialization of Haar coefficient orthogonality as in Nezami, with the projection weights evaluated by (7). [Nezami](https://arxiv.org/abs/2104.06423)

Put \(x_0=N+n\). The recurrence used in (8) gives the exact ratio
\[
 \log\frac{A_{n,J}(N-n)}{A_{n,0}(N-n)}
 =\sum_{i=0}^{J-1}\log\frac{x_0+i}{x_0-i-2}.
 \tag{13}
\]
For a tail bound, each logarithm is \(\int_{-i-2}^{i} (x_0+u)^{-1}\,du\ge (2i+2)/(x_0+i)\ge (2i+2)/(2x_0)\). If \(N/n^2\to0\), put \(h=\sqrt{x_0}=o(n)\). The \(J>n/2\) tail is \(O(n\exp(-n^2/(8x_0)))=o(x_0/n)\), and the intermediate tail beyond \(Mh\) is controlled by the same Gaussian majorant argument used for (9). On \(J/h\) bounded, the logarithm in (13) is \((J/h)^2+o(1)\) uniformly, by integrating \(1/(x_0+u)=x_0^{-1}(1+o(1))\). The parity sum, divided by \(h^2/n\), tends to \(\int_0^\infty y e^{-y^2}dy=1/2\). Since \(A_{n,0}(N-n)^{-1}=(N+n-1)/(N-1)\), this proves (10).

If \(N/n^2\to\beta\in(0,\infty]\), the same estimate of the integrand is uniform for every \(J\le n\) since \(n/x_0\to0\). The logarithm in (13) converges to \((J/n)^2/\beta\) uniformly, and \(A_{n,0}(N-n)^{-1}\to1\). The bound on the \(J/n\) tail from (2) gives (11). The general sequence criterion follows from these formulas by subsequences. The full-Haar limit is the fourth-moment consequence of a Gaussian limit proposed from numerical evidence for the whole-unitary permanent. [Permanents of matrix ensembles](https://arxiv.org/abs/2602.10141)

## Prior work and scope

Mhiri, Thomas, Monbroussou, Chabaud, Holmes and Kashefi analyze the normalized collision probability averaged over all Fock outputs. Their linear-mode constant is \(N/n+1\) when \(N/n\) is fixed. Equations (10)–(12) concern the individual collision-free output, with constant \((N+n)^2/(2nN)\) in the same regime. These quantities differ because collision-free outcomes comprise an exponentially small fraction of all output configurations in that regime when \(N/n>1\) is fixed. The fixed-scale conclusion here is for that individual-output distribution over interferometers. [Mhiri et al., Theorem 2 and Appendix E](https://arxiv.org/html/2604.14323)

Sadahiro characterizes spaces of moment functions at prescribed multidegrees, with optimal reconstruction counts and common denominators. Nezami decomposes permanent moments for Gaussian matrices and Haar blocks into representation-theoretic data. The result here is the exact normalized fourth moment and its transition with the strength of determinant weighting, including finite nonzero limits at all positive proportional scalings and a uniform fixed-scale probability bound. The proof works with the permutation sum as a row-multilinear tensor and computes the two-copy projections explicitly. [Sadahiro](https://hexagonmath.org/2612.00544v1) · [Nezami](https://arxiv.org/abs/2104.06423)
