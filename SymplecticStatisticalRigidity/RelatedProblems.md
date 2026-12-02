# Two neighboring problems on covariance uncertainty

Write $u_j(\Sigma)=\sqrt{\det\Sigma_{jj}}$ for the area scale of the $j$-th canonical coordinate pair, and order the symplectic eigenvalues increasingly as $\nu_1\le\cdots\le\nu_n$.

## Problem 3.17 is a previously proved marginal theorem

Let $u_{(1)}\le\cdots\le u_{(n)}$ be the sorted proposed areas. The set in Dinov's Problem 3.17 consists exactly of the positive vectors satisfying
$$
 \sum_{j=1}^k u_{(j)}\ \ge\ \sum_{j=1}^k\nu_j\quad(1\le k\le n),\qquad
 u_{(n)}-\sum_{j<n}u_{(j)}\ \le\ \nu_n-\sum_{j<n}\nu_j .
$$
These are [Eisert–Tyc–Rudolph–Sanders, Theorem 1](https://arxiv.org/pdf/quant-ph/0703225#page=4), whose symplectic main diagonal entries are exactly the square roots of the determinants of the principal $2\times2$ mode blocks, as made explicit in their equation (41). Williamson's theorem identifies the positive matrices of the given spectrum with the single symplectic congruence orbit. Canonical block permutations let any permitted order be realized. In particular $u_j\ge\nu_1$ for every $j$. For the equipartitioned spectrum $(\nu,\ldots,\nu)$, the exact condition on $x_j=u_j-\nu$ is $x_j\ge0$ and $x_j\le\sum_{k\ne j}x_k$ for each $j$.

## Problem 3.19 has an incompatibility in dimension at least four

[Problem 3.19](https://arxiv.org/html/2607.07851v1#S3.SS4) asks for a Hamiltonian-invariant functional, equal to $\pi\nu_{\min}$ on Gaussians, with a universal comparison to $2\pi\min_j u_j$. For $n\ge2$, either direction of a proposed universal multiplicative comparison is impossible. In fact, for $X\sim N(0,I_{2n})$,
$$
 \inf_{\phi\in\operatorname{Ham}_c(\mathbb R^{2n})}
           \min_j u_j(\operatorname{Cov}\phi(X))=0.
$$
Here $\operatorname{Ham}_c$ allows time-dependent smooth compactly supported Hamiltonians.

Fix $R>1$ and $0<\delta<1$. Put $B=B_R(0)$ and choose a closed rectangle $D=[-\delta,\delta]^2\times[-L,L]^{2n-2}$ of volume $|B|$. This is possible since $n\ge2$. Put both compact sets in a bounded open rectangular box $U$ whose first two coordinates lie in $(-2R,2R)$. Apply [Katok's Basic Lemma in $U$, as used by Polterovich, §4.2 and footnote 6](https://ems.press/content/serial-article-files/31468#page=13). For every $\eta>0$ it gives a Hamiltonian diffeomorphism $\phi$ supported in $U$ with $|\phi(B)\mathbin{\triangle}D|\le\eta$. The compactly supported Hamiltonian on $U$ extends by zero to the ambient space.

Let $\pi_1$ be the first coordinate pair, and write $M=(2\pi)^{-n}$ for the supremum of the Gaussian density. The region $X\in B,\ \phi(X)\in D$ contributes at most $2\delta^2$ to $\mathbb E|\pi_1\phi(X)|^2$. The bad subset $X\in B,\ \phi(X)\notin D$ has Gaussian probability at most $M\eta$, by volume preservation. Its contribution is at most $8R^2 M\eta$, since $\phi(U)=U$. The subset $X\in U\setminus B$ contributes at most $8R^2\mathbb P(|X|>R)$. The remaining subset is fixed and contributes at most $\mathbb E[|X|^2\mathbf 1_{\{|X|>R\}}]$. Thus the second moment of this pair can be made arbitrarily small by taking $R$ large and then $\delta,\eta$ small. Its covariance trace is bounded by that second moment, and the square root of its determinant is at most half its trace. This proves the infimum.

Hamiltonian invariance would fix the proposed functional at $\pi$ throughout this orbit. Consequently $2\pi\min_j u_j\ge c\mathcal C$ for any fixed $c>0$ is impossible. The conclusion does not require continuity of $\mathcal C$ or any observation model.

For the reversed comparison $ \mathcal C\ge c\,2\pi\min_j u_j$, take $v=(1,\ldots,1)/\sqrt n$, $M_T=I+(T-1)vv^{\mathsf T}$ with $T>1$, and $S_T=\operatorname{diag}(M_T,M_T^{-1})$ in the ordering $(q,p)$. This is symplectic, so the Gaussian with covariance $S_TS_T^{\mathsf T}$ has every symplectic eigenvalue equal to one. Its within-pair area is the same for each pair and equals
$$
 \sqrt{\bigl[1+(T^2-1)/n\bigr]\bigl[1+(T^{-2}-1)/n\bigr]},
$$
which tends to infinity for $n\ge2$. The prescribed Gaussian normalization still gives $\mathcal C=\pi$.

The entropy-level-set candidate in Problem 3.19 does have a direct invariance property. Its proposed Gaussian normalization needs a factor. For a Gaussian on $\mathbb R^{2n}$, the density threshold $e^{-\mathsf S[\rho]}$ picks out $(z-\mu)^{\mathsf T}\Sigma^{-1}(z-\mu)\le2n$. A normalized symplectic capacity of this ellipsoid is $2n\pi\nu_{\min}$, by homogeneity and Williamson's theorem. Dividing by $2n$ gives the prescribed Gaussian normalization. The universal comparison remains impossible.
