# Exponential suppression of twisted immanants on the positive semidefinite cone

## 1. The alternating group correction

Let $\lambda=\lambda'$ be a self-conjugate partition of $n\ge3$. Write $f^\lambda$ for its symmetric group degree, $k=\lambda_1$ for its first row length and $d$ for its number of diagonal cells. The diagonal hooks have distinct odd lengths
$$
 h_j=2(\lambda_j-j)+1,\qquad h_1=2k-1,\qquad
 \sum_j h_j=n,\qquad z=\prod_j h_j.
$$
Write $\chi^\lambda|_{A_n}=\chi^++\chi^-$ for its two alternating group constituents, each of degree $f^\lambda/2$. Put $a_\sigma=\prod_i a_{i,\sigma(i)}$ and define the normalized twisted immanant
$$
 T_\lambda(A)=\frac1{f^\lambda}\sum_{\sigma\in A_n}
                  (\chi^+(\sigma)-\chi^-(\sigma))a_\sigma .
$$
The normalized generalized matrix functions of the two constituents are exactly
$$
         \operatorname{Imm}_\lambda(A)/f^\lambda \ \pm\ T_\lambda(A),
$$
since the self-conjugate symmetric group character vanishes on odd permutations.

**Theorem 1.** For all sufficiently large $n$, uniformly over self-conjugate $\lambda$ and complex Hermitian positive semidefinite $A$ of order $n$,
$$
 |T_\lambda(A)|\le e^{-0.07n}
         \left(\operatorname{per}(A)-\prod_i a_{ii}\right).       \tag{1}
$$
In particular, an ordinary immanant gap larger than this error absorbs both split corrections. The estimate allows complex phases and singular matrices.

We use [Minoru Itoh, *Twisted immanant and matrices with anticommuting entries*, Theorem 1.2 and Section 3](https://arxiv.org/pdf/1504.04689), for the character formula and the connection with odd traces. In the proof below the exterior norm estimate, a spectral shift and an optimized Gaussian covariance are used together. All logarithms are natural.

Let $\tau$ have cycles on consecutive intervals of lengths $h_1,\ldots,h_d$ in that order. Define
$$
 p_h(B)=\sum_{\pi\in S_n}\operatorname{sgn}(\pi)
                 \prod_{i=1}^n b_{\pi(i),\pi(\tau(i))}.
$$
The character difference vanishes off this cycle type and has value $\xi\sqrt z\operatorname{sgn}(\pi)$ at $\pi\tau\pi^{-1}$, for a fixed phase $|\xi|=1$. The centralizer of $\tau$ has order $z$ and consists of even permutations, since the cycles have distinct odd lengths. Thus
$$
                     |T_\lambda(A)|=\frac{|p_h(A)|}{\sqrt z f^\lambda}.
                                                                  \tag{2}
$$

## 2. A spectral estimate with a rank constraint

For any complex square matrix $B$ of order $n$,
$$
                      |p_h(B)|\le n^d\|B\|^n,                    \tag{3}
$$
where the norm is the Euclidean operator norm. If $B$ is normal, order the eigenvalue moduli as $s_1\ge\cdots\ge s_n$. We claim the stronger estimate
$$
                  |p_h(B)|\le n^d s_1^{n-k}\prod_{j=1}^k s_j .    \tag{4}
$$

Give the exterior algebra on $e_1,\ldots,e_n$ the Hilbert norm with ordered monomials orthonormal. Let $E=\operatorname{diag}(e_1,\ldots,e_n)$, acting by left exterior multiplication. Expanding in the exterior algebra gives
$$
       \prod_{j=1}^d \operatorname{tr}((EB)^{h_j})
                =p_h(B)\,e_1\wedge\cdots\wedge e_n.             \tag{5}
$$
Indeed the labels occurring in each trace appear in cyclic order, and any repeated label annihilates the monomial. As a block operator $E$ has norm one, and the trace over the $n$ matrix indices is a sum of $n$ diagonal compressions. Hence the product in (5) has operator norm at most $n^d\|B\|^n$. Apply it to the unit of the exterior algebra to obtain (3).

Next, $p_h(B)=0$ if $\operatorname{rank}(B)=m<k$. For $m>0$ factor $B=XY$ through dimension $m$. The first trace in (5) equals $\operatorname{tr}((YEX)^{2k-1})$ by moving the scalar matrix $Y$ across the trace. The entries of $R=YEX$ are odd. Graded cyclicity gives $\operatorname{tr}(R^{2j})=0$ for every $j\ge1$, by moving one odd factor past $2j-1$ odd factors. The entries of $R^2$ belong to the commutative even subalgebra. Newton's identities and Cayley–Hamilton therefore give $(R^2)^m=0$. Since $2m<2k-1$, the first trace vanishes. Rank zero is immediate.

Fix a unitary $U$ and consider the homogeneous polynomial
$$
                 F(w)=p_h(U\operatorname{diag}(w)U^*).
$$
Every monomial occurring in $F$ involves at least $k$ distinct variables. Indeed restriction to any smaller coordinate subspace gives the zero polynomial by the rank observation. Suppose first all $s_j$ are positive, and take phases $\eta_j$ so that $B=U\operatorname{diag}(\eta_j s_j)U^*$. Write $L=s_1^{n-k}\prod_{j\le k}s_j$. On the closed right half-plane the entire function
$$
               L^{-t}F\big((\eta_j s_j^t)_j\big)
$$
is bounded, since each monomial has modulus at most one after division by $L^t$, apart from its coefficient. Its modulus on the imaginary axis is at most $n^d$ by (3). The same bound holds throughout. For instance divide by $1+\varepsilon t$, apply the maximum principle on arbitrarily large right half-disks, and let $\varepsilon$ decrease to zero. Evaluation at $t=1$ proves (4). Zero eigenvalues follow by continuity.

## 3. Choosing a Gaussian covariance

It suffices to treat correlation matrices. A zero diagonal entry forces a zero row, while positive diagonal scaling multiplies both sides of (1) by the same factor. Write $a_{ij}=v_i^*v_j$ for unit vectors in $\mathbb C^n$. There exist positive weights $t_i$ and a positive definite Hermitian matrix $C$ such that
$$
 \sum_i\frac{v_iv_i^*}{t_i}=I-C^{-1},\qquad
 \prod_i t_i\ \le\ \frac{e^{(1+\gamma)n}}{\det C}\operatorname{per}(A),
                                                               \tag{6}
$$
where $\gamma$ is Euler's constant.

To see this, maximize
$$
       \sum_i\log(v_i^*Cv_i)+\log\det C-\operatorname{tr}(C-I)
$$
over positive definite $C$. The objective tends to minus infinity if the largest eigenvalue tends to infinity, since the positive logarithms grow at most logarithmically. On norm-bounded sets it tends to minus infinity as the smallest eigenvalue tends to zero. Thus the maximum exists in the interior. Set $t_i=v_i^*Cv_i$ there. Differentiation gives the first identity in (6), and tracing its product with $C$ gives $\operatorname{tr}(C-I)=n$.

Let $\mu$ be standard circular complex Gaussian measure on $\mathbb C^n$ and $\nu$ its centered counterpart with covariance $C$. The Gaussian moment identity gives $\operatorname{per}(A)=\mathbb E_\mu\prod_i|v_i^*g|^2$, by taking the coefficient of $\prod s_i u_i$ in
$$
 \mathbb E_\mu e^{\sum_i(s_i v_i^*g+u_i g^*v_i)}
                     =e^{\sum_{i,j}s_i a_{ij}u_j}.
$$
Under $\nu$, $|v_i^*g|^2/t_i$ is a mean-one exponential random variable. Jensen's inequality after changing measure gives
$$
 \begin{aligned}
 \log\operatorname{per}(A)
 &\ge\sum_i(\log t_i-\gamma)+\mathbb E_\nu\log(d\mu/d\nu)\\
 &=\sum_i\log t_i-\gamma n+\log\det C-\operatorname{tr}(C-I).
 \end{aligned}
$$
Here the logarithmic moment is $\int_0^\infty e^{-s}\log s\,ds=-\gamma$. This follows, for instance, by replacing $e^{-s}$ with $(1-s/m)_+^m$, integrating to obtain $m(\log m-\sum_{j=1}^{m+1}1/j)/(m+1)$, and using dominated convergence. This proves (6).

Let $B=(a_{ij}/\sqrt{t_it_j})$. Its eigenvalues $\mu_j$ are those of $I-C^{-1}$, by reversing the two factors of the Gram matrix. In particular
$$
  0\le\mu_j<1,\qquad \prod_j(1-\mu_j)^{-1}=\det C,\qquad
             p_h(A)=\left(\prod_i t_i\right)p_h(B).               \tag{7}
$$

## 4. A shift that cancels the determinant cost

Put $q=3-2\sqrt2$. Then $0<q<1/2$ and $(1-q)^2=4q$. For every $0\le u<1$,
$$
                 |u-q|\le 1-q,\qquad |u-q|(1-u)\le q.           \tag{8}
$$
For $u\le q$ the second inequality is immediate. For $u\ge q$ the maximum of $(u-q)(1-u)$ is $(1-q)^2/4$.

Apply (4) to $B-qI$. For the $k$ largest shifted moduli use the second bound in (8) and enlarge the product of reciprocal factors to all indices. For the remaining exponent use the first bound. This yields
$$
             |p_h(B-qI)|\le n^d(1-q)^{n-k}q^k\det C .             \tag{9}
$$
If $h_d>1$, no diagonal entry is used and $p_h(B)=p_h(B-qI)$. When $h_d=1$ the singleton cycle is last, so grouping according to its label gives
$$
 p_h(B)=p_h(B-qI)+q\sum_{i=1}^n(-1)^{n-i}
                    p_{h^-}(B_{\widehat i}-q I_{n-1}),
$$
where $h^-$ omits the singleton and the hat denotes a principal deletion. The largest hook is unchanged. By interlacing, each eigenvalue of the compression $B_{\widehat i}$ lies in $[0,1)$ and is at most the corresponding eigenvalue of $B$ in decreasing order. Thus the reciprocal product costs at most $\det C$ again. The total extra bound is at most $q/(1-q)$ times the right hand side of (9), using $n(n-1)^{d-1}\le n^d$.

Combining (6) through (9) gives an estimate valid at every order under consideration,
$$
 |p_h(A)|\le 2 n^d e^{(1+\gamma)n}(1-q)^{n-k}q^k\operatorname{per}(A).
                                                                  \tag{10}
$$

## 5. Degree bounds uniform in the diagram

The factor $n^d$ is subexponential since $d^2\le n$. We show, uniformly over the diagrams,
$$
  \limsup_{n\to\infty}\ \max_{\lambda=\lambda'\vdash n}
   \left(\frac{2n^d e^{(1+\gamma)n}(1-q)^{n-k}q^k}
                 {f^\lambda}\right)^{1/n}
  \le \frac{e^{1+\gamma}}2\sqrt{q(1-q)}< e^{-0.07}.              \tag{11}
$$

Pass along any sequence to a subsequence where $d^2/n$ converges. If the limit is positive, fill the upper left $d$ by $d$ square first and extend its standard tableaux in a fixed admissible order. By the hook length formula,
$$
                f^\lambda\ge\frac{(d^2)!}{(2d)^{d^2}} .
$$
This is superexponential in $n$, so the ratio in (11) has $n$th root tending to zero.

Suppose $d^2=o(n)$. Let $L_i=\lambda_i-d$ for $i\le d$, so $2\sum L_i=n-d^2$. Each hook inside the square has length at most $2k$. In the extension of row $i$ to the right, each hook has at most $d-1$ cells below it. Hence the product of these hook lengths is at most $(L_i+d)!/d!$. The lower extension obeys the transposed bound. The hook length formula gives
$$
 \frac{n!}{f^\lambda}\le (2k)^{d^2}
           \prod_{i=1}^d (L_i!)^2\binom{L_i+d}{d}^{\!2}.
$$
Using $\binom{a}{d}\le(ea/d)^d$ and the arithmetic-geometric mean inequality, the product of squared binomials is at most
$$
      \left(\frac{e(n+d^2)}{2d^2}\right)^{2d^2}=\exp(o(n)).
$$
By the elementary factorial estimate $\log(m!)=m\log m-m+O(\log(m+2))$ and $L_i\le k$, the product of squared factorials is at most $(k/e)^{n-d^2}\exp(O(d\log(n+2)))$. Collecting bounds, including $(2e)^{d^2}=\exp(o(n))$, gives
$$
                         f^\lambda\ge(n/k)^n e^{-o(n)} .
$$
Thus with $t=k/n\le (n+1)/(2n)$ the $n$th root in (11) is at most
$$
                 e^{1+\gamma+o(1)}\,t(1-q)^{1-t}q^t .
$$
The function $t(1-q)^{1-t}q^t$ increases on $(0,1/2]$ since $(1-q)/q<5<e^2$. Continuity at $1/2$ proves the first inequality of (11). Taking maximizing diagrams along a subsequence attaining the limsup justifies uniformity.

For the strict numerical inequality, $\sqrt{q(1-q)}<19/50$ follows by squaring and $\sqrt2<99/70$. Also $\log 2>0.6931$ by the first four terms of $2\sum_{j\ge0}3^{-(2j+1)}/(2j+1)$. We have $\gamma<0.58$ since $H_m-\log m-1/(2m)+1/(12m^2)$, with $H_m$ the harmonic sum, decreases to $\gamma$ and its value at $4$ is below $0.58$. Indeed the difference of consecutive terms, extended to positive real $m$ by using $H_m-H_{m+1}=-1/(m+1)$, tends to zero and has derivative $-1/(6m^3(m+1)^3)$. Finally
$$
 \log(100/19)=2\log2+\log(25/19)>2(0.6931)+6/22>1.65.
$$
This proves (11).

## 6. Uniformity up to the diagonal

For a correlation matrix put $b=\max_{i\ne j}|a_{ij}|$. The block permanent inequality gives $\operatorname{per}(A)\ge1+b^2$ by taking a pair attaining $b$ and all remaining singleton blocks. For this special case one can also use the Gaussian identity in Section 3. Adding a factor $|v^*g|^2$ to the squared modulus of any holomorphic polynomial increases its expectation for unit $v$. Rotate $v$ to the first coordinate and use orthogonality of Gaussian monomials, whose squared norms acquire factors $\alpha_1+1$ for first-coordinate degree $\alpha_1$.

If $b\ge1/n$, then $\operatorname{per}(A)\le(1+n^2)(\operatorname{per}(A)-1)$ and the polynomial factor is absorbed by the strict inequality in (11), using (2) and (10). If $b<1/n$, shift by the identity instead and apply (3) to $A-I$ and its principal deletions. Their norms are at most $nb$, so the same singleton decomposition gives
$$
 |p_h(A)|\le 2n^d(nb)^{n-1}
        \le 2n^{d+2} b^2\le 2n^{d+2}(\operatorname{per}(A)-1).
$$
The degree estimates above give $\liminf_n\min_{\lambda=\lambda'\vdash n}(f^\lambda)^{1/n}\ge2$. Thus (2) again implies (1) for sufficiently large $n$. This finishes the proof.
