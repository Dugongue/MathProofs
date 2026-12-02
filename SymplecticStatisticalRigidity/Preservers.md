# The smallest symplectic eigenvalue as a finite and quantitative rigidity test

Let $J=\left(\begin{smallmatrix}0&I_n\\-I_n&0\end{smallmatrix}\right)$. For an invertible real $S$, let $K=S^{-1}JS^{-T}$. All norms below are Euclidean operator norms unless a Frobenius norm is indicated. Dinov's capacity statistic is $\pi\nu_{\min}(\Sigma)$ for the covariance ellipsoid with positive definite shape matrix $\Sigma$. [Dinov, Problems 4.8 and 4.11](https://arxiv.org/html/2607.07851v1#S4.SS4)

## Reciprocal minimum and two-plane degeneration

For a real skew matrix $L$ and a positive definite precision matrix $P$, put
$$
 F_L(P)=\|P^{1/2}LP^{1/2}\|.
$$
The positive symplectic eigenvalues are the singular values of $\Sigma^{1/2}J\Sigma^{1/2}$ with their mandatory repetitions by two removed. The inverse of this matrix is $-\Sigma^{-1/2}J\Sigma^{-1/2}$. Consequently
$$
 \nu_{\min}(\Sigma)^{-1}=F_J(\Sigma^{-1}),
 \qquad
 \nu_{\min}(S\Sigma S^T)^{-1}=F_K(\Sigma^{-1}).
$$
For the second identity, the transformed precision is $S^{-T}\Sigma^{-1}S^{-1}$. Write $\Sigma^{-1/2}S^{-1}=O(S^{-T}\Sigma^{-1}S^{-1})^{1/2}$ by polar decomposition, with real orthogonal $O$. Multiplication of $J$ between that factorization and its transpose gives exactly the asserted orthogonal similarity inside the norm.

The function $F_L$ extends continuously to positive semidefinite $P$. If $E$ has orthonormal basis $u,v$ and $\Pi_E$ is its orthogonal projection, then
$$
 F_L(\Pi_E)=|u^TLv|.
$$
Indeed the only possibly nonzero block is the $2\times2$ skew compression to $E$. Thus preservation of $\nu_{\min}$ on all positive definite inputs gives $|u^TKv|=|u^TJv|$ on every orthonormal pair. Because $J,K$ are skew, Gram–Schmidt extends equality to all pairs, including linearly dependent pairs. Factor the difference of the squared bilinear forms as a polynomial in the coordinates of the two vectors. An integral domain has no zero divisors, so one factor vanishes identically. Hence $K=J$ or $K=-J$. Conversely either sign preserves the entire symplectic spectrum by similarity of the defining skew pencils. This shows that the capacity statistic and the full symplectic spectrum give the same linear preserver group. The scale-covariant statement has $K=cJ$, $c\ne0$, and symplectic eigenvalue scale $|c|^{-1}$. [Williamson's normal form and capacity interpretation](https://arxiv.org/html/2607.07851v1#S3.SS4)

## Three positive definite probes, and it takes three with absolute volume normalization

Assume $n\ge2$ and $|\det S|=1$. Choose distinct $\alpha_i>1$, let
$$
 P=\operatorname{diag}(\alpha_1,\ldots,\alpha_n,\alpha_1^{-1},\ldots,\alpha_n^{-1}),
 \qquad R=OPO^T,
$$
and take $O$ to be a real orthogonal symplectic map whose first complex coordinate line has nonzero projection to every standard complex coordinate line. For example let $O$ be the realification of the unitary discrete Fourier transform. An entirely rational example takes $O=U\oplus U$ where $U=I-2ww^T/(w^Tw)$ and $w=(1,2,\ldots,2)^T$. Then testing only the three covariance matrices $I,P^{-1},R^{-1}$ suffices, and no two covariance matrices suffice.

Each of the three reference values in precision coordinates is $1$. In fact for $P$ the products of the paired square roots are one, and $O$ commutes with $J$. Because $|\det S|=1$, every one of $X^{1/2}KX^{1/2}$ for $X=I,P,R$ has determinant one. A real skew matrix of determinant one and norm one has every singular value equal to one. Hence matching all three observations gives
$$
 K^2=-I,\qquad KPK=-P^{-1},\qquad KRK=-R^{-1}.
$$
The first two identities give $KP=P^{-1}K$. Every eigenline of $P$ is carried into its unique reciprocal eigenline. Orthogonality of $K$ and skew symmetry give $K=\sigma_iJ$ on the $i$-th standard complex line, with $\sigma_i=\pm1$. The third identity likewise says that every rotated complex line is invariant under $K$. If the $O$-image of the first line contains a complex vector whose entries are all nonzero, invariance of that line under a diagonal complex operator with eigenvalues $\sigma_i i$ forces a common sign.

For the lower bound, let $P_1,P_2$ be any two positive definite precisions, possibly equal. Choose orthogonal $W$ diagonalizing $P_1^{-1/2}P_2P_1^{-1/2}$, and put
$$
 T=P_1^{-1/2}W D W^T P_1^{1/2},
$$
where $D$ is a freely chosen diagonal sign matrix. Then $T^TP_jT=P_j$ for $j=1,2$. Thus $P_j^{1/2}TP_j^{-1/2}$ is orthogonal, and $K=TJT^T$ has exactly the desired two test values. It is realized by $S=T^{-1}$ with $|\det S|=1$. In whitened coordinates put $L=W^TP_1^{1/2}JP_1^{1/2}W$. This invertible skew matrix in dimension at least four has at least two nonzero entries on distinct unordered index pairs. Under $L\mapsto DLD$, these pairs have distinct sign characters. Choosing signs that change exactly one of their two signs gives $DLD\ne\pm L$ and $K\ne\pm J$.

For positive determinant normalization $\det S=1$, the same lower bound holds for $n\ge3$. Restrict $D$ to even total sign: two distinct pair characters remain distinct because their symmetric difference cannot contain all $2n$ indices. In dimension four, two of the displayed probes already suffice for $\det S=1$: after $I,P^{-1}$, the Pfaffian ratio is the product of the two remaining signs and equals one. No single precision suffices there. Its whitened stabilizer contains all special orthogonal rotations, and the orbit of a nonzero skew matrix under these rotations contains more than its two possible global signs. Otherwise connectedness would force that skew matrix to commute with every rotation. Commuting with all diagonal even sign changes already forces each off-diagonal entry to vanish in dimension four. In dimension two, absolute volume normalization already implies $K=\pm J$.

## Finite probes without volume normalization

A finite family of $n+1$ precisions suffices for all invertible $S$ and $n\ge2$. Take the identity and the $n$ matrices
$$
 I+(b-1)\Pi_{E_i}\qquad(b>1)
$$
on spanning $J$-invariant two-planes $E_i$ with a connected nonorthogonality graph. For example take $E_1=\operatorname{span}(q_1,p_1)$ and $E_i=\operatorname{span}(q_1+q_i,p_1+p_i)$ for $i>1$.

The first test gives $\|K\|=1$. For a boost $X=I+(b-1)\Pi_E$, the reference value is $b$. If the value $b$ is attained by $X^{1/2}K X^{1/2}$ on a unit vector $x$, every inequality in
$$
 \|X^{1/2}K X^{1/2}x\|\le\sqrt b\,\|K X^{1/2}x\|
 \le\sqrt b\,\|X^{1/2}x\|\le b
$$
is an equality. Thus $x,Kx\in E$ and $\|Kx\|=1$. The positive semidefinite matrix $I-K^TK$ annihilates $x$, so $K^2x=-x$. The orthonormal pair $x,Kx$ spans $E$, giving $K=\sigma_E J$ there, for a sign $\sigma_E$. In particular $K^TK$ is the identity on every tested plane. If $x\in E_i$ and $y\in E_j$ have nonzero inner product, comparing $\langle Kx,Ky\rangle=\langle x,y\rangle$ with $\langle\sigma_iJx,\sigma_jJy\rangle$ forces their signs to agree. Connectivity and spanning give $K=\pm J$. In dimension two the identity test alone suffices.

## Sharp distortion under bounded precision condition number

For $n\ge2$ define
$$
 \beta(K)=\max_{\substack{\|u\|=\|v\|=1\\u\perp v,\ u^TJv=0}}|u^TKv|,
 \qquad
 D_K(\kappa)=\sup_{\substack{P\succ0\\\operatorname{cond}(P)\le\kappa}}
 \frac{F_K(P)}{F_J(P)},\qquad \kappa\ge1.
$$
Then
$$
 \beta(K)=\inf_{c\in\mathbb R}\|K-cJ\|,\qquad
 \beta(K)\sqrt{\kappa}\le D_K(\kappa)
 \le |c_*|+\beta(K)\sqrt{\kappa}
$$
for any minimizer $c_*$ in the distance formula. In particular $D_K(\kappa)/\sqrt{\kappa}\to\beta(K)$. Bounded one-sided distortion on the whole positive definite cone is already equivalent to conformal symplectic or antisymplectic linearity. Under absolute volume normalization, this gives $K=\pm J$.

For the distance formula, put $T=-JK$. Since $Ku\perp u$, optimizing over the allowable $v$ for each fixed unit $u$ gives
$$
 \beta(K)^2=\max_{\|u\|=1}\bigl(\|Tu\|^2-|\langle Tu,u\rangle|^2\bigr).
$$
In particular this is at most $\|T-cI\|^2$ for any real $c$. Let $c_*$ minimize $\|T-cI\|$. Consider the top right singular subspace of $T-c_*I$. Its unit vectors maximize $\|(T-c_*I)u\|^2$. The Rayleigh values $\langle Tu,u\rangle$ of those maximizers must straddle $c_*$, including the possibility of equality. If all were strictly larger, increasing $c_*$ slightly would strictly decrease the maximal squared norm. To see this, the derivative in $c$ is uniformly negative on a neighborhood of the compact set of maximizers, and the squared norm has a strictly positive gap below the maximum on its complement. The same argument decreases $c_*$ if all values are strictly smaller. The Rayleigh values on the top right singular subspace are an interval, because they are Rayleigh quotients of a real symmetric matrix on that subspace. Some maximizing unit $u$ therefore has $\langle Tu,u\rangle=c_*$, proving the reverse inequality.

For the lower distortion bound, use $P=I+(\kappa-1)\Pi_E$ for an isotropic two-plane $E$ attaining $\beta(K)$. The compression of $P^{1/2}K P^{1/2}$ to $E$ gives $\kappa\beta(K)$. Since $JE\perp E$, $J$ exchanges $E$ and $JE$ up to sign and preserves their orthogonal complement. This gives $F_J(P)=\sqrt{\kappa}$. For the upper bound, for any $P\succ0$,
$$
 \begin{aligned}
 F_K(P)&\le |c_*|F_J(P)+\beta(K)\lambda_{\max}(P),\\
 F_J(P)&\ge \sqrt{\lambda_{\max}(P)\lambda_{\min}(P)}.
 \end{aligned}
$$
The second line follows by evaluating on a unit top eigenvector of $P$ and using that $J$ is orthogonal. Dividing proves the upper bound. This also shows why exact invariance on the full cone is much stronger than small absolute errors of a few poorly conditioned covariance measurements.

## Explicit stability of the three-probe test

Assume again $|\det S|=1$. Use the Fourier choice of $O$ and let $g>0$ be the smallest nonzero difference between an eigenvalue of $P$ and the reciprocal of an eigenvalue of $P$. Suppose the three observed norms are at most $1+\varepsilon$. Set
$$
 \delta=\max\{(1+\varepsilon)^2-1,\ 1-(1+\varepsilon)^{-2(n-1)}\},
 \quad L=(1+\varepsilon)^{n-1},\quad
 E=\frac{2\sqrt{2n}\|P^{-1}\|L\delta}{g}.
$$
Write $\Delta=(3+2\varepsilon)E+\sqrt{2n}\delta$. Whenever
$$
 E+\Delta<2\sqrt{2(n-1)/n},
$$
one has $\min_{\sigma=\pm1}\|K-\sigma J\|_F\le\Delta$.

Every skew singular pair of $X^{1/2}K X^{1/2}$ for $X=I,P,R$ lies between $L^{-1}$ and $1+\varepsilon$, since the product of the $n$ pair representatives is one. Thus
$\|(X^{1/2}K X^{1/2})^2+I\|\le\delta$. In particular
$\|K^{-1}\|\le L$, $\|K+K^{-1}\|\le L\delta$, and
$$
 \|KX-X^{-1}K\|
 \le 2\|X^{-1}\|L\delta\qquad (X=P,R).
$$
This follows by writing the expression as $(KXK+X^{-1})K^{-1}-X^{-1}(K+K^{-1})$. In each corresponding eigenbasis the entries off the reciprocal pairs are therefore collectively bounded by $E$ in Frobenius norm, using the gap $g$.

Let $K_0$ denote the reciprocal-pair block projection of $K$ in the standard basis, and let $K_s$ replace each signed coefficient of $K_0$ by a sign of magnitude one. We have $\|K_0-K\|_F\le E$ and
$$
 \|K_0-K_s\|_F\le\|K_0^TK_0-I\|_F
 \le 2(1+\varepsilon)E+\sqrt{2n}\delta,
$$
because $\|K_0\|\le\|K\|$ and $||x|-1|\le|x^2-1|$ for real $x$. Thus $\|K_s-K\|_F\le\Delta$. If $m$ of its $n$ signs are positive, every complex diagonal entry of the Fourier-conjugated diagonal sign matrix is the common mean $2m/n-1$. Its off-diagonal Frobenius norm under realification is $2\sqrt{2m(n-m)/n}$. Accordingly a mixed $K_s$ has distance at least $2\sqrt{2(n-1)/n}$ to the rotated reciprocal-pair subspace, contradicting the bound $E+\Delta$. The stated stability follows. For example $\alpha_i=2+i/n$ gives $\|P^{-1}\|\le3$, $g\ge1/(9n)$, and an error bound of order $n^{5/2}\varepsilon$ for $n\varepsilon\le1$, with the sign conclusion under the stated smallness test.

If $\xi=\|K-\sigma J\|<1$, form $L=-\sigma KJ$ and let $H=L^{1/2}$ by the convergent binomial series around the identity. The identity $LJ=JL^T$ gives $HJ=JH^T$ and therefore $HJH^T=LJ=\sigma K$. It follows that $S_0=SH$ satisfies $S_0JS_0^T=\sigma J$. The same series bounds $\|S-S_0\|/\|S\|$ by $1-\sqrt{1-\xi}$. Thus the finite-probe estimate also yields a relative distance estimate to an actual symplectic or antisymplectic map.

The full-family ellipsoid capacity characterization is classical. Ekeland and Hofer's result is discussed by de Gosson, and Müller gives related approximate results for the full ellipsoid family. The results proved here give a dimension-uniform optimal finite probe count under absolute volume normalization and a sharp coefficient for worst-case distortion at large condition number. They are exact finite-dimensional written proofs. [de Gosson, Section 3.3](https://archive.intlpress.com/site/pub/files/_fulltext/journals/atmp/2020/0024/0004/ATMP-2020-0024-0004-a003.pdf#page=19) · [Müller, Section 6](https://arxiv.org/abs/1805.01390)
