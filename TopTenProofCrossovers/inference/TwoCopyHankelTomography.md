# Two-copy tomography of a conditioned quantum memory

A stationary quantum process can have an exponentially large short marginal even when its predictive memory is small. The theorem below learns a compact predictor without reconstructing that marginal entry by entry. It finds unknown, quantitatively independent histories and futures from two-copy measurements, then uses their finite interfaces to predict arbitrary future block marginals in trace norm.

**Theorem.** Let the observed sites have dimension \(k\), and suppose a stationary process has a realization on a unital finite-dimensional algebra \(\mathcal B\subseteq M_D(\mathbb C)\), with a state \(\sigma\) and a unital completely positive transfer
\[
\mathcal E:M_k(\mathbb C)\otimes\mathcal B\longrightarrow\mathcal B.
\]
Write \(r=\dim_{\mathbb C}\mathcal B\). For the \(k^2\)-letter alphabet of matrix units, let \(f(w)\) be the expectation of the associated local matrix-unit product, and let \(H_\star=(f(uv))\) have words of length at most \(N\) on both axes. Assume that some \(r\)-by-\(r\) submatrix of \(H_\star\) has least singular value at least a known \(\kappa>0\). The indices of this submatrix are unknown. Given independent copies of the \(2N+1\) output marginal, there is an algorithm that, with probability at least \(1-\delta\), returns \(r\) and a bond-\(r\) matrix product operator \(\widehat\rho_t\) with
\[
\|\widehat\rho_t-\rho_t\|_1\le\varepsilon\qquad(1\le t\le T).
\]
The number of marginal copies and the classical computation are polynomial in \(D,k,N,\kappa^{-1},T,\varepsilon^{-1},\log(1/\delta)\). Each measurement jointly accesses at most two copies. Measurements for finding the interfaces are built from disjoint two-site contractions and SWAPs. The output is a compact linear realization, which need not itself be a positive normalized state. Hermitianizing it preserves the error bound and uses bond dimension at most \(2r\).

The primitive and periodic irreducible pure-input chains of the earlier exact quantum-memory theorem have the required minimal algebra as a direct sum of cyclic blocks. For them \(N=D^2-1\) is enough for the existence of a nonzero minor. The present theorem requires a quantitative lower bound on its smallest singular value. The comparison to sampled ODEs is in the finite interface: a set of exact samples can uniquely determine a full output without offering a stable recovery certificate. Here the same small history and future interfaces certify quantitative invertibility, and physical complete positivity gives stable prediction once those interfaces have been found. [Exact quantum-memory reconstruction](https://github.com/Dugongue/MathProofs/blob/4a0a0d03/InvariantConjectures/Quantum.md) · [Sampled ODE result](https://github.com/Dugongue/MathProofs/blob/4a0a0d03/MemoryInvariantTransfers/SampledODE.md)

## 1. A bounded measurement of Hankel mass

Set \(\mathcal E_a(X)=\mathcal E(E_a\otimes X)\) for a letter \(a\). Then
\[
f(w)=\sigma\mathcal E_w(I),\qquad H_\star=RC,\qquad
R_u(X)=\sigma\mathcal E_u(X),\quad C_v=\mathcal E_v(I).
\]
Here and below an empty word denotes an identity transfer. The submatrix assumption gives \(\operatorname{rank}(H_\star)=r\), since \(RC\) factors through \(\mathcal B\). The sum of the squared absolute entries of the length-\((\ell,m)\) block of \(H_\star\) is exactly
\[
\sum_{\substack{|u|=\ell\\|v|=m}} |f(uv)|^2=\operatorname{Tr}(\rho_{\ell+m}^2)\le1.
\]
The entries run through all matrix elements of the \(\ell+m\) marginal, in a possibly transposed ordering. In particular the full squared mass \(S=\|H_\star\|_F^2\) lies in \([1,(N+1)^2]\).

A row mass with a given length \(\ell\) and a specified initial word \(u_0\) is the sum of \(|f(uv)|^2\) over the compatible \(u\)'s and all \(v\)'s. It is a sum of \(N+1\) terms, one for each length of \(v\). Each term is one two-copy expectation. A fixed letter \((i,j)\) contributes \(E_{ij}\otimes E_{ji}\) at the matching sites of the two copies. A free letter contributes
\[
\sum_{i,j} E_{ij}\otimes E_{ji}=\mathrm{SWAP}.
\]
All these factors act on disjoint pairs and have operator norm at most one. The real part of their tensor product is a Hermitian observable of norm at most one, with expectation exactly the desired nonnegative term. The same identity gives column masses with a prescribed prefix of \(v\). No entry enumeration is needed.

Such expectations can be estimated by bounded-outcome measurements. For example, a local matrix-unit contraction has a unitary dilation with one ancillary two-level system, and a SWAP is unitary. Tensor their dilations and use a controlled test for the real part of the all-zero ancillary block. This implements a real expectation measurement with polynomial local gate count and no additional copies. The term for the empty word in both positions is known exactly.

## 2. Locating unknown conditioned interfaces

Let \(L=N+1\), \(J=\max\{L,k^2\}\), and replace \(\kappa\) by \(\min\{\kappa,1\}\) if needed. Sample a row by first choosing its length and then choosing its letters, with probabilities proportional to the estimated squared mass of each child in this tree. Truncate estimates below zero to zero. If all estimated child masses vanish, use any branch. Independently do the same for columns.

To justify this procedure, first consider a run in which every child-mass estimate is within \(\nu=\kappa^2/[4L(J+1)]\) of its true value. Along the path to any fixed row of a conditioned minor, every relevant child mass is at least \(\kappa^2\). Indeed that row's squared norm within the minor alone is at least \(\kappa^2\). If the true parent and selected child masses are \(w\) and \(w_c\), the conditional probability of taking the selected branch is at least
\[
\frac{w_c-\nu}{w+J\nu}
\ge \frac{w_c}{w}\left(1-\frac{(J+1)\nu}{\kappa^2}\right).
\]
There are at most \(L\) choices. The true ratios telescope, and the extra product is at least \(3/4\). In particular the probability of sampling this heavy row is at least \(\kappa^2/(2S)\ge\kappa^2/(2L^2)\). The same holds for the heavy columns.

For a formal noise argument, couple the implemented process to a process that clips each nonnegative estimated mass to the interval \([\max(0,w_c-\nu),w_c+\nu]\) around its true value. The clipped algorithm satisfies the conditional lower bound at every step and is used only in the proof. It agrees with the implemented algorithm whenever all estimates are accurate. Fresh copies and the bounded-outcome concentration bound give the required accuracy uniformly over the polynomial number of adaptively chosen estimates, by a conditional union bound.

Take
\[
M=\left\lceil 2L^2\kappa^{-2}\log(8D^2/\delta)\right\rceil
\]
samples of each axis. In the clipped process the chance that any row or column of one fixed conditioned minor is missing is at most \(\delta/4\), by the probability lower bound and a union bound over at most \(2D^2\) words. Allocate at most \(\delta/4\) to disagreements in the coupling. The sampled \(M\)-by-\(M\) rectangle \(H\) therefore contains the conditioned minor with the required probability. Duplicated words in the lists cause no problem. Coordinate restriction has norm one, so \(\sigma_r(H)\ge\kappa\), while \(\operatorname{rank}(H)=r\).

## 3. Polynomially stable realization from the rectangle

Let \(u_i,v_j\) be the sampled row and column lists. On this rectangle use
\[
H_a=(f(u_iav_j))_{i,j},\quad b=(f(u_i))_i,\quad c=(f(v_j))_j.
\]
All these entries use at most \(2N+1\) sites. Estimate each to complex absolute error at most \(h\), where \(Mh\le\kappa/8\). The spectral error of each matrix is at most \(Mh\). Counting singular values of \(\widehat H\) above \(\kappa/2\) gives \(r\). Take its top \(r\) left singular vectors as the columns of \(U\), and put
\[
H'=U^*H,\quad \widehat H'=U^*\widehat H,\quad
\widehat T_a=U^*\widehat H_a(\widehat H')^+,\quad
\widehat e=U^*\widehat b,\quad
\widehat\alpha=\widehat c(\widehat H')^+.
\]
The symbol \(+\) is the Moore–Penrose inverse. Both \(H'\) and \(\widehat H'\) have least nonzero singular value at least \(3\kappa/4\), by the original gap and the two perturbations. These computations are on the polynomial-size rectangle.

For analysis let \(R'=U^*R\), where \(R,C\) are restricted to the sampled lists. The map \(R'\) is an isomorphism from \(\mathcal B\) to \(\mathbb C^r\), since \(H'=R'C\) is onto and the dimensions are \(r\). Its inverse is \(C(H')^+\). In the operator norm on \(\mathcal B\) and Euclidean coordinate norm,
\[
\|R'\|\le\sqrt M,\qquad \|(R')^{-1}\|\le2\sqrt M/\kappa.
\]
Unital complete positivity gives \(\|R_u\|\le 1\), \(\|C_v\|\le1\) and \(\|\mathcal E_a\|\le1\). Thus the exact coordinate transfer \(T_a=R'\mathcal E_a(R')^{-1}\) has norm at most \(2M/\kappa\). Since \(U^*H_a=T_aH'\) and \(\widehat H'(\widehat H')^+=I\), we get
\[
\|\widehat T_a-T_a\|\le (2/\kappa)(1+2M/\kappa)Mh.
\]
Transporting back to the physical algebra gives error at most \(12M^3h/\kappa^3\) per letter. Similarly the physical end vector \((R')^{-1}\widehat e\) differs from \(I\) by at most \(2Mh/\kappa\). For the starting functional, writing \(\alpha=\sigma(R')^{-1}\) gives \(c=\alpha H'\) and
\[
\widehat\alpha-\alpha=(\widehat c-\alpha \widehat H')(\widehat H')^+.
\]
Using \(\|\alpha\|\le2\sqrt M/\kappa\) gives physical functional error \(\|\widehat\alpha R'-\sigma\|\le 6M^2h/\kappa^2\).

## 4. Trace-norm error at all requested horizons

Transport the estimated letters to \(\mathcal B\) and assemble the linear map \(\widehat{\mathcal E}:M_k\otimes\mathcal B\to\mathcal B\) by linearity in the matrix-unit blocks. The operator norm of its error is at most \(k^2\) times the maximum single-letter error: each block extracted from a norm-one input has norm at most one. A linear map into \(\mathcal B\subseteq M_D\) has completely bounded norm at most \(D\) times its operator norm. To see this, test an amplified output against unit vectors \(p,q\) in the auxiliary space tensored with \(\mathbb C^D\). Schmidt-decompose both vectors. Each has at most \(D\) terms whose Schmidt coefficients sum to at most \(\sqrt D\). Every corresponding compression of the input by two auxiliary unit vectors has norm at most the input norm. Summing the products of the two Schmidt coefficient lists proves the bound for every auxiliary dimension.

Set \(A=12Dk^2M^3/\kappa^3\) and \(z=Ah\). The transfer error in completely bounded norm, the end-vector error and the starting-functional error are all at most \(z\). The true map has completely bounded norm one. For any joint observable on \(t\) sites, feed it through the \(t\) successive amplified maps, with the end vector at the inner boundary and starting functional at the outer boundary. Telescoping, including the two boundaries, bounds the difference in expectation on every norm-one observable by \((1+z)^{t+2}-1\). This is at most \(\varepsilon\) for every \(t\le T\) if
\[
h\le \min\{\kappa/(8M),\ \varepsilon/[10A(T+1)]\},\qquad 0<\varepsilon\le1,\quad T\ge1 .
\]
Trace/operator norm duality proves the claimed trace-norm estimate. Its matrix product representation is the scalar \(\widehat\alpha\widehat T_{a_1}\cdots\widehat T_{a_t}\widehat e\) on each matrix-unit string. No physical memory coordinates or algebra multiplication had to be supplied to the algorithm.

To make the copy bound explicit, the algorithm requests at most \(B_0=2ML^2J+2(k^2+2)M^2\) bounded real expectations, counted before repeated measurements. The first term covers anchor selection, with at most \(L\) opposite-side lengths in each mass and at most \(L\) stages per sample. The second covers rectangle entries, shifts and boundary data. An expectation accuracy of order \(\min\{\nu/L,h\}\), with failure probability of order \(\delta/B_0\) per request, uses
\[
O\!\left(B_0\max\{(L/\nu)^2,h^{-2}\}\log(B_0/\delta)\right)
\]
copies, including a factor two for pair measurements. All operations have polynomial size in the stated parameters. Singular-value thresholds have an explicit margin, so numerical linear algebra can be carried out to sufficiently small polynomial precision. One may also perform the displayed arithmetic on the rational empirical expectations with exact finite-dimensional linear algebra and univariate root operations.

## Comparison and scope

Fanizza, Galke, Lumbreras, Rouzé and Winter already prove trace-norm error propagation from short-block tomography and establish polynomial copy bounds with suitable global single-copy measurements. Their LearnFCS procedure takes a short-block estimate and forms its full correlation matrix. The result here gives a polynomial-size alternative with two-copy local contractions under a different condition: an unknown coordinate minor is well conditioned. It avoids estimating or storing an exponentially sized marginal and does not require labels for the minor. The stable realization and completely bounded telescoping are adaptations of the existing spectral framework. The new ingredient is finding the unknown coordinate interfaces by bounded SWAP-mass estimation. The quantitative coordinate-minor condition is stronger than a lower bound on the smallest nonzero singular value of the full correlation matrix, and may fail for diffuse interfaces. [Fanizza et al., Algorithm 1, Remark 2.9 and Appendix C](https://arxiv.org/html/2312.07516v3)

This is a written proof. The accompanying finite checker verifies the two-copy mass identity, the heavy-branch perturbation inequality, and exact Hankel reconstruction on two stationary output examples. It does not estimate hardware noise or reconstruct physically normalized Kraus operators from noisy data. [Exact checker](verify_hankel.py)
