# Setting-dependent noise and stability for higher-order unbiased measurements

By a measurement we mean a finite projective measurement, with $n\ge2$ outcomes and Hilbert-space dimension $d>0$. Fix $k\ge2$ measurements. Write $P_{a|i}$ for the projector of outcome $a$ in setting $i$. For an outcome string $j$, abbreviate $P_i=P_{j_i|i}$. In a joint measurement $G_j$, setting $i$ has marginal $\sum_{j:j_i=a}G_j$.

The first result extends the fixed-tuple problem in [Designolle and Farkas, §IV and Appendix E](https://arxiv.org/html/2609.20728v1#S4) to independent noise levels in every setting. The unweighted spectral and generalized parent theorem was already in the MathProof notes. The second result allows nonzero errors in the algebraic unbiasedness identities and bounds their effect independently of the Hilbert-space dimension. The proofs below are mathematical arguments awaiting Lean formalization.

## 1. Full anisotropic compatibility regions

Let the tuple be an algebraic $k$-fold unbiased measurement in the sense of Designolle–Farkas. The projections have common positive rank $r=d/n$, and the algebraic relations hold on every subset of settings. For a generalized visibility vector $\eta\in[0,1]^k$, require $\sum_{j:j_i=a}G_j\succeq\eta_iP_{a|i}$. A uniform-noise visibility vector $t\in[0,1]^k$ instead requires equality of that marginal with $t_iP_{a|i}+(1-t_i)I/n$. Because all projections have rank $r$, the depolarizing and uniformly random noise models agree.

**Theorem 1.** For every $w\in[0,\infty)^k$ other than $0$, let $\lambda(w)$ be the largest root of
$$
D_{[k]}(z;w)=\sum_{T\subseteq[k]}(-1)^{|T|}\frac{(n)_{|T|}}{n^{|T|}}
z^{k-|T|}\prod_{i\in T}w_i,
$$
where $(n)_u=n(n-1)\cdots(n-u+1)$ and $(n)_0=1$. Then the full generalized region is
$$
\{\eta\in[0,1]^k \mid \sum_i w_i\eta_i\le\lambda(w)\text{ for every }w\ge0,\ w\ne0\}.
$$
The uniformly random and depolarizing region is
$$
\{t\in[0,1]^k \mid \sum_i w_i(1/n+(1-1/n)t_i)\le\lambda(w)
\text{ for every }w\ge0,\ w\ne0\}.
$$
In each positive support direction the weighted selected-sum top eigenspaces give an explicit joint measurement that attains the required support value. The statement includes zero coordinates of $w$.

### Weighted characteristic and resolvent identities

Choose isometries $V_i\colon \mathbb C^r\to\operatorname{ran}P_i$ and write $K_{il}=V_i^*V_l$. For any nonempty subset $J$ and $i\in J$, let $D_J$ be the polynomial in the theorem restricted to $J$, and let $D_\varnothing=1$. The defining unbiasedness identity compressed by $V_i$ gives
$$
C_{T,i}:=\sum_{(i_2,\ldots,i_{|T|})}K_{ii_2}\cdots K_{i_{|T|}i}
=c_{|T|}I_r,\qquad c_\ell=(\ell-1)!/n^{\ell-1}
$$
for every $T\subseteq J$ with $|T|\ge2$ and $i\in T$. The sum runs over all orders of $T\setminus\{i\}$.

For $S_J(w)=\sum_{i\in J}w_iP_i$, let $L_J=(\sqrt{w_i}V_i)_{i\in J}$ and $B_J=L_J^*L_J$. Its diagonal blocks are $w_iI_r$, and its off-diagonal blocks are $K^w_{il}=\sqrt{w_iw_l}K_{il}$. The sum of weighted simple cycles through $i$ and using $T$ is $c_{|T|}\prod_{v\in T}w_v I_r$. Grouping permutations by the cycle of $i$ gives
$$
D_J=(z-w_i)D_{J\setminus\{i\}}
-\sum_{\substack{T\subseteq J\\i\in T,\ |T|\ge2}}
c_{|T|}\left(\prod_{v\in T}w_v\right)D_{J\setminus T}.
\tag{1}
$$
To verify the polynomial, assign singleton weight $z-w_i$ and an oriented cycle on $\ell\ge2$ vertices weight $-n^{1-\ell}\prod_{v}w_v$. Expand the singleton terms. For a set $T$ of size $u$ of vertices not contributing $z$, the coefficient of $z^{|J|-u}\prod_{v\in T}w_v$ is $n^{-u}\sum_{\sigma\in\mathfrak S_u}(-n)^{\#\mathrm{cycles}(\sigma)}=(-1)^u(n)_u/n^u$. The permutation-cycle identity follows by inserting the final vertex into a previous cycle or making it a new singleton.

For $i,l\in J$, the block inverse identity is
$$
[(zI-B_J)^{-1}]_{il}
=\frac{1}{D_J(z)}\sum_{\gamma:i\to l\ \mathrm{simple}}D_{J\setminus\gamma}(z)K^w_\gamma.
\tag{2}
$$
A path has no repeated vertex, $J\setminus\gamma$ removes all its vertices, and its weight is the ordered product along its edges. The singleton path $i\to i$ has weight $I_r$. For induction on $|J|$, the diagonal block inverse is the Schur complement of $zI-B_{J\setminus\{i\}}$. Substitute its inverse from (2). Each path from $u$ to $v$ in $J\setminus\{i\}$ creates the simple rooted cycle $i,u,\ldots,v,i$ after multiplication by the two edges. For fixed support $T$, their total is $c_{|T|}\prod_{v\in T}w_v I_r$ times $D_{J\setminus T}/D_{J\setminus\{i\}}$. By (1), the Schur complement is $(D_J/D_{J\setminus\{i\}}) I_r$. For an off-diagonal block, the block inverse formula prepends $i$ to the smaller paths and multiplies by $D_{J\setminus\{i\}}/D_J$, proving (2). The same Schur complement determinant expansion gives $\det(zI-B_J)=D_J(z)^r$.

The nonzero spectra of $S_J(w)=L_JL_J^*$ and $B_J$ agree with multiplicity. In particular $\lambda(w)>0$ is the top eigenvalue of each $S_{[k]}(w)$, and the projection $\Pi_j$ onto its top eigenspace has the same rank $u$ for every string $j$. From (2) and the identity $(zI-LL^*)^{-1}=(I+L(zI-L^*L)^{-1}L^*)/z$, the ambient resolvent is
$$
(zI-S_J(w))^{-1}
=\frac{I}{z}+\frac{1}{zD_J(z)}
\sum_{\substack{(i_1,\ldots,i_\ell)\subseteq J\\\ell\ge1,\ \mathrm{distinct}}}
D_{J\setminus\{i_1,\ldots,i_\ell\}}(z)
\left(\prod_{s=1}^\ell w_{i_s}\right)P_{i_1}\cdots P_{i_\ell}.
\tag{3}
$$
All equalities are rational identities, so zero weights and repeated roots cause no problem. In particular the residue at the top root on the right is $\Pi_j$.

### An explicit parent and the support witnesses

Averaging the residue of (3) over all outcomes replaces each once-occurring unfixed projector by $I/n$. Thus $\mathbb E_j\Pi_j=(u/d)I$, where the scalar follows from the trace. With $j_i=a$ fixed, the same argument gives a combination of $I$ and $P_{a|i}$, with coefficients depending on $w,i$ and independent of $a$. It follows that
$$
G_j=\frac{d}{n^k u}\Pi_j,\qquad
\sum_{j:j_i=a}G_j
=\alpha_i P_{a|i}+\frac{1-\alpha_i}{n-1}(I-P_{a|i}).
\tag{4}
$$
Here normalization comes from the unconditional average. The sum of marginals over $a$ equals $I$, giving the displayed coefficient on $I-P_{a|i}$. In particular $0\le\alpha_i\le1$, and the support relation $S_j(w)\Pi_j=\lambda(w)\Pi_j$, summed and traced, gives $\sum_iw_i\alpha_i=\lambda(w)$.

For any parent at generalized visibilities $\eta$, trace after multiplying each marginal by $P_{a|i}$, then sum over outcomes and apply the setting weights. This gives
$$
d\sum_i w_i\eta_i\le\sum_j\mathrm{Tr}(S_j(w)G_j)\le d\lambda(w).
$$
Equation (4) attains equality. For a uniform-noise parent the same argument bounds $\sum_i w_i(1/n+(1-1/n)t_i)$.

To check that (4) actually gives nonnegative uniform-noise visibilities, set $w^0_i=0$ and $w^0_l=w_l$ for $l\ne i$. If $w_i>0$, test $S_j(w)$ against the normalized top eigenspace projection of $S_j(w^0)$, which may be taken to be $I/d$ when $w^0=0$. Its independence of $j_i$ implies, after averaging, $\lambda(w)\ge\lambda(w^0)+w_i/n$. Conversely test $S_j(w^0)$ against $\Pi_j/u$. Averaging and using (4) gives $\lambda(w^0)\ge\lambda(w)-w_i\alpha_i$. Therefore $\alpha_i\ge1/n$. When $w_i=0$, $\Pi_j$ is independent of $j_i$ and $\alpha_i=1/n$. Hence $t_i=(\alpha_i-1/n)/(1-1/n)$ lies in $[0,1]$ and (4) attains the uniform-noise support bound as well.

Both feasible regions are compact convex sets: keep the parent variables positive and normalized and then project the compact feasible set. Both contain zero and are downward closed in their nonnegative orthants. For generalized visibility this follows by relaxing inequalities. For uniform visibility independently rerandomize each reported outcome towards uniform distribution to reduce the corresponding coordinate. A compact convex downward subset of $[0,1]^k$ is determined there by its nonnegative support directions. Indeed any separating vector $v$ can be replaced by its positive part $v_+$: downward closure shows the support values agree, by zeroing the negative coordinates, while $v_+\cdot x\ge v\cdot x$ for nonnegative $x$. Applying this observation to the tight supports derived above proves both regions.

As a check, for $n=2$, $\lambda(w)=(\sum_i w_i+\|w\|_2)/2$. The regions become $\|(\eta-\tfrac12\mathbf 1)_+\|_2\le\tfrac12$ and $\|t\|_2\le1$, respectively, within the nonnegative cube. For general $n$, $D_J=z^{|J|-n}\prod_{i\in J}(1-(w_i/n)\partial_z)z^n$, where forced powers at zero are canceled if necessary. Equal weights recover all three unweighted thresholds.

## 2. Dimension-free stability under algebraic-unbiasedness errors

**Theorem 2.** Fix $k,n\ge2$. There are explicit constants $C_{k,n}$ and $\varepsilon_{k,n}>0$ so that a nonzero finite-dimensional $k$-tuple of $n$-outcome projective measurements satisfying the following inequalities for every selected outcome string and anchor $i$ has generalized, random, and depolarizing incompatibility thresholds within $C_{k,n}\varepsilon$ of their ideal algebraic values when $0\le\varepsilon\le\varepsilon_{k,n}$:
$$
\left\|\sum_{(i_2,\ldots,i_k)}P_iP_{i_2}\cdots P_{i_k}P_i-c_kP_i\right\|
\le c_k\varepsilon,\qquad c_s=(s-1)!/n^{s-1}.
\tag{5}
$$
The ideal generalized threshold is $\alpha=\lambda/k$, where $\lambda=\lambda_{k,n}$. The common random and depolarizing ideal threshold is $t_0=(\alpha-1/n)/(1-1/n)$. The proof gives an explicit corrected positive parent at white visibility at least $t_0-C_{k,n}\varepsilon$. The estimates are independent of $d$ and the outcome ranks. In addition, $\max_j\|S_j\|\le\lambda+C_{k,n}\varepsilon$.

### Shorter defects and an approximate path inverse

Uniformly average (5) over outcomes in the settings omitted from an $s$-subset $T$ containing $i$. Completeness erases every omitted projection with factor $1/n$. Each order of $T\setminus\{i\}$ is obtained from $(k-1)!/(s-1)!$ full orders. The resulting defect bound is exactly $c_s\varepsilon$. In particular, when $\varepsilon<1$, the two-setting inequalities make $P_l\colon \operatorname{ran}P_i\to\operatorname{ran}P_l$ injective, since $\|P_l v\|^2=\langle v,P_iP_lP_i v\rangle\ge(1-\varepsilon)\|v\|^2/n$. The reverse injection proves ranks agree across settings and outcomes, and some projector is nonzero because each measurement sums to $I$. Therefore all ranks equal a common positive $r$, and after choosing isometries the compressed cycle errors satisfy $\|C_{T,i}-c_{|T|}I_r\|\le c_{|T|}\varepsilon$.

Write $D_m(z)$ for $D_J(z;1)$ with $|J|=m$, set $B=(K_{il})_{i,l}$ with diagonal $I_r$, and put
$$
Q_{il}(z)=\sum_{\gamma:i\to l\ \mathrm{simple}}D_{k-|\gamma|}(z)K_\gamma.
$$
Then
$$
[(zI-B)Q(z)-D_k(z)I]_{il}
=\sum_{\gamma:i\to l\ \mathrm{simple}}\
\sum_{\substack{U\cap\gamma=\{i\}\\|U|\ge2}}
D_{k-|\gamma|-|U|+1}(z)(c_{|U|}I_r-C_{U,i})K_\gamma.
\tag{6}
$$
In this sum $U\subseteq[k]$. To see the grouping, expand $(z-1)Q_{il}-\sum_{h\ne i}K_{ih}Q_{hl}$. A path from $h$ to $l$ avoiding $i$ becomes a path from $i$ after prepending $i$. If it visits $i$, it instead gives a simple rooted cycle through $i$ followed by a simple tail starting at $i$, meeting the cycle only there. Group by the tail and the cycle vertex set. For a given tail, the scalar part cancels by (1) on the settings unused by the tail together with the root $i$. The singleton tail contributes the diagonal $D_k I$.

For explicit uniform bounds, fix $R=2k+1$ and set $M_D=\max_{0\le m\le k}\max_{|z|\le R}|D_m(z)|$, $c_*=\max_{2\le s\le k}c_s$, and $C_E=k2^k(\sum_{L=1}^k k^L)M_Dc_*$. All $K_{il}$ have operator norm at most one. Counting paths and sets in (6) and bounding the block operator norm by $k$ times its largest block norm gives $\|(zI-B)Q-D_k I\|\le C_E\varepsilon$ on $|z|\le R$.

Every selected sum has norm at most $k$, and all roots of $D_k$ are nonnegative with simple largest root $\lambda>0$. If the largest selected-sum eigenvalue $z$ is greater than $\lambda$, it is an eigenvalue of $B$. Left-compressing (6) to a unit eigenvector gives $|D_k(z)|\le C_E\varepsilon$. Factoring $D_k$ yields $D_k(z)\ge(z-\lambda)D_k'(\lambda)$ for $z>\lambda$. This proves the asserted spectral and hence generalized trace-witness upper estimates; white-noise thresholds obey the corresponding rescaled upper estimate.

### Constructing and correcting a positive parent

On $|z|=R$, the difference between $(zI-B)^{-1}$ and $Q(z)/D_k(z)$ has norm at most $C_E\varepsilon/[(R-k)m_D]$, where $m_D=\min_{|z|=R}|D_k(z)|>0$. Apply the ambient resolvent identity with $L=(V_i)_i$, using $\|L\|^2\le k$. This bounds the difference between $(zI-S_j)^{-1}$ and the formal right-hand side of (3) with all weights one by $kC_E\varepsilon/[R(R-k)m_D]$.

Take the real nonnegative polynomial
$$
f(z)=(z/\lambda)^{2(k+1)}
\prod_{\substack{\nu>0,\ D_k(\nu)=0\\\nu\ne\lambda}}
((z-\nu)/(\lambda-\nu))^2.
$$
It satisfies $f(\lambda)=1$, kills all other positive poles of the formal resolvent and also kills its possible pole at zero. Thus $F_j=f(S_j)\succeq0$ differs in norm by at most $\delta=C_F\varepsilon$ from the residue $E_j$ of the formal resolvent at $\lambda$, where $C_F=k C_E\max_{|z|=R}|f(z)|/[(R-k)m_D]$. This follows by integrating each resolvent against $f(z)\,dz/(2\pi i)$ around $|z|=R$.

The formal residue has exactly the ideal averages even if a genuinely unbiased tuple of the specified size and rank is unavailable. Here are the scalar calculations. Define $M(z)=\sum_{\ell=0}^k(k)_\ell D_{k-\ell}(z)/n^\ell$, and let $N(z)$ be $k!$ times the coefficient of $x^k$ in $e^{zx}(1-x/n)^{n-2}$. Here $(k)_\ell$ is the falling factorial. The exponential generating functions of $D_k,M,N$ are, respectively, $e^{zx}(1-x/n)^n,e^{zx}(1-x/n)^{n-1},e^{zx}(1-x/n)^{n-2}$. Multiplying and differentiating these formal power series gives
$$
nM=(n-k)D_k+zD_k',\qquad M'=n(M-D_k),\qquad
(n-1)(N-M)=zM'-kM.
\tag{7}
$$
Each path projection averaged over all outcomes becomes $I/n^\ell$, so the unconditional average of $E_j$ is $\bigl(M(\lambda)-D_k(\lambda)\bigr)/[\lambda D_k'(\lambda)]\,I=I/n$. With outcome $a$ in setting $i$ fixed, paths containing $i$ contribute to the coefficient of $P_{a|i}$, each other projector giving a factor $1/n$. There are $\ell(k-1)_{\ell-1}$ such paths of length $\ell$ in vertices. The coefficient numerator is thus $n(N-M)/k$, since $N-M=\sum_{\ell=0}^k\ell(k)_\ell D_{k-\ell}/n^\ell$. Equations (7) at $\lambda$ give the coefficient $(n\lambda/k-1)/(n-1)$. Together with the unconditional average, this proves
$$
\mathbb E[E_j\mid j_i=a]
=\alpha P_{a|i}+\frac{1-\alpha}{n-1}(I-P_{a|i})
=t_0 P_{a|i}+(1-t_0)I/n.
\tag{8}
$$
The ideal constants obey $1/n<\alpha<1$. The first inequality follows from the mean of the positive roots, which is $k/\min(k,n)$, and their distinctness. If $k<n$, this gives $\lambda>1>k/n$. For the second, the polynomial is generated by applying $1-n^{-1}\partial_z$ repeatedly to $z^n$, and its largest root increases under each application by strictly less than $1$ whenever the previous polynomial has at least two distinct roots. Indeed, for a monic degree-$n$ real-rooted polynomial with largest root $L$ and at least one smaller root, its logarithmic derivative at $L+1$ is $\sum_{\nu}1/(L+1-\nu)<n$. This derivative decreases strictly on $(L,\infty)$, and the new largest root solves the derivative equation with value $n$. The first polynomial has largest root $1$, so induction gives $\lambda<k$ for $k\ge2$.

Put $M_{\mathrm{op}}=n\mathbb E F_j$. Then $\|M_{\mathrm{op}}-I\|\le n\delta$, and when $n\delta\le1/2$,
$$
G_j=\frac1{n^{k-1}}M_{\mathrm{op}}^{-1/2}F_jM_{\mathrm{op}}^{-1/2}
$$
is a positive normalized parent. Its marginals differ from (8) in norm by at most $\delta'=(2+5n)\delta$. Indeed $\|M_{\mathrm{op}}^{-1/2}\|\le\sqrt2$, $\|M_{\mathrm{op}}^{-1/2}-I\|\le2n\delta$, and the ideal marginal has norm at most one.

Write the marginal errors as $e_{a|i}$, so $\sum_a e_{a|i}=0$. For $\delta'>0$ set $s=kn\delta'/(1+kn\delta')$, $X_{a|i}=-(1-s)e_{a|i}/s$, and form
$$
H_j=n^{-k}\bigl(I+n\sum_iX_{j_i|i}\bigr).
$$
These effects are positive because $n\sum_i\|X_{j_i|i}\|\le1$, and they sum to $I$. Their marginals are $I/n+X_{a|i}$. Hence $(1-s)G_j+sH_j$ has the exact white-noise marginals at visibility $(1-s)t_0$. If $\delta'=0$, use $G_j$ directly. This gives a lower estimate for both equal-rank random and depolarizing thresholds and, since the noisy marginals dominate $[1/n+(1-1/n)(1-s)t_0]P_{a|i}$, a generalized lower estimate as well.

For instance take $\varepsilon_{k,n}=\min\{1/2,1/(2nC_F)\}$ and $C_{k,n}=\max\{C_E/D_k'(\lambda),kn(2+5n)C_F\}$. The bounds above yield the theorem with these constants. The constants are conservative and require no dimension, rank, numerical SDP, or exact feasible comparison tuple.

## 3. Rank-resolved stability of every selected spectrum

Under the small-defect hypotheses of Theorem 2, there is a dimension-free constant $C'_{k,n}$ such that, separately for every outcome string, the spectrum of $S_j$ has precisely $r$ eigenvalues within $C'_{k,n}\varepsilon$ of each distinct positive ideal root of $\mu_{k,n}$. All remaining eigenvalues are exactly zero. In particular every selected sum has top eigenvalue within $C'_{k,n}\varepsilon$ of $\lambda_{k,n}$. The threshold on $\varepsilon$ may be decreased by a constant depending only on $k,n$.

To prove this stronger multiplicity statement, use $B,Q,D_k,C_E,R$ as in (6). If $v$ is a unit eigenvector of $B$ with eigenvalue $x$, multiplication on the left by $v^*$ gives $|D_k(x)|\le C_E\varepsilon$. Fix a positive ideal root $\nu$ and a radius $\rho>0$ small enough that the closed annulus $\rho/2\le|z-\nu|\le 3\rho/2$ lies in $|z|\le R$ and contains no ideal root. Choose such radii at every positive root with disjoint closed $3\rho/2$ disks avoiding zero. Let $m_\nu>0$ be the minimum of $|D_k|$ on that annulus. If $C_E\varepsilon<m_\nu$, the annulus contains no actual eigenvalue of $B$. Thus on its central circle $|z-\nu|=\rho$, the distance to the spectrum of $B$ is at least $\rho/2$, giving $\|(zI-B)^{-1}\|\le2/\rho$.

Equation (6) now bounds the difference of the actual resolvent and $Q(z)/D_k(z)$ by $2C_E\varepsilon/(\rho m_\nu)$ on that circle. Integrating and compressing to any diagonal block, the diagonal block of the actual cluster projection differs by at most $2C_E\varepsilon/m_\nu$ from the diagonal residue of $Q/D_k$. The latter is
$$
\frac{D_{k-1}(\nu)}{D_k'(\nu)} I_r=\frac1k I_r,
$$
using $D_k'=kD_{k-1}$, immediate from the generating function in (7). For $\varepsilon\le m_\nu/(4kC_E)$ the compressed actual cluster projection is positive definite on an $r$-dimensional coordinate block, so the cluster projection has rank at least $r$. There are $\min(k,n)$ distinct positive ideal roots, and $B=V^*V$ has rank at most $\min(k,n)r$. Since all the disks avoid zero and are disjoint, every cluster has exactly rank $r$ and there are no other positive actual eigenvalues. Finally set $g_\nu=\min_{|z-\nu|\le\rho}|D_k(z)/(z-\nu)|>0$. For each actual eigenvalue in the disk the earlier residual estimate shows $|x-\nu|\le C_E\varepsilon/g_\nu$. Taking the maximum of these constants and transferring nonzero eigenvalues from $B=V^*V$ to $S_j=VV^*$ proves the statement.

## Research route and verification scope

The principal routes considered were direct conditional word reduction, weighted Schur elimination, and a spectral perturbation estimate for the selected-sum polynomial alone. Direct reduction grows with the word degree and does not readily yield arbitrary setting weights. Weighted elimination proves the full exact resolvent, giving the first theorem. For the second, the polynomial residual identity (6) avoids perturbing the inverses on the real spectral interval. Its contour estimate yields a selectable positive parent as well as a spectral witness. Each conclusion is an end-to-end sufficient or exact statement with an elementary symbolic proof. These conclusions await Lean kernel checking.
