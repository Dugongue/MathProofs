# A Gaussian heat equation for the motion of high Dirichlet derivatives

## 1. The limit and its universality

Choose integers $M\to\infty$, let $l=\log M$, and take orders $k=k(M)$ satisfying
$$
          \frac{k}{(\log M)^A}\longrightarrow\infty
                   \quad\text{for every fixed }A>0,\qquad
          V=\frac{M l}{\sqrt k}\longrightarrow\infty .      \tag{1}
$$
The ordinate $t$ is uniform in any interval of length $T$ with $\log T/\log M\to\infty$. There is no restriction on its starting point. Use the same $t$ for all functions and orders below.

Take a vector $c(n)\in\mathbb C^d$ of bounded periodic coefficients with common period $q$, normalized by
$$
                  q^{-1}\sum_{n=1}^q c(n)c(n)^*=I_d.
$$
Put $F_\kappa(s)=\sum_{n\ge2}c(n)(\log n)^\kappa n^{-s}$ for $\Re s>1$, using real logarithms for the powers. At positive integer $\kappa$ these are the derivatives of the corresponding Dirichlet series times $(-1)^\kappa$. Define
$$
 s=\frac{\lambda k}{l}+\frac{\sqrt{2k}}l z+it,\qquad
 X_M(\lambda,z)=
        \frac{M^{s-it}}{\pi^{1/4}\sqrt V\,l^{\lambda k}}
                        F_{\lambda k}(s).
                                                        \tag{2}
$$
For complex $\lambda$ with $\Re\lambda>0$, $z\in\mathbb C$, these expressions are defined on every fixed compact set for sufficiently large $M$.

**Heat equation limit.** In the topology of local uniform convergence, $X_M$ converges in distribution to a vector of independent centered circular Gaussian analytic functions
$$
 X(\lambda,z)=\pi^{-1/4}
       \int_{\mathbb R} e^{-\lambda u^2/2-\sqrt2 uz}\,dW(u),
 \qquad
                 \partial_\lambda X=-\tfrac14\partial_z^2X.
                                                        \tag{3}
$$
Each coordinate uses independent complex white noise with Lebesgue control measure. Equivalently the covariance of one coordinate is
$$
 \mathbb E X(\lambda,z)\overline{X(\mu,w)}
     =\left(\frac{2}{\lambda+\bar\mu}\right)^{1/2}
               \exp\left(\frac{(z+\bar w)^2}{\lambda+\bar\mu}\right),
                                                        \tag{4}
$$
with the positive branch for positive real arguments and zero unconjugated covariance.

At each fixed positive real $\lambda$ the zeros therefore converge locally in distribution, with multiplicity, to those of the planar Gaussian analytic function
$$
                    G(z/\sqrt\lambda),\qquad
 G(v)=\sum_{m\ge0}\frac{g_m}{\sqrt{m!}}\,v^m
$$
with independent standard circular complex Gaussian $g_m$. This follows since $X(\lambda,z)$ has the same law as $\lambda^{-1/4}e^{z^2/(2\lambda)}G(z/\sqrt\lambda)$. For example, the zeros of high derivatives of $\zeta$ and of Euler's $\eta$ have independent limits under the **same** random ordinate. Take $c(n)=(1,(-1)^{n-1})^t$. Normalized distinct Dirichlet characters modulo a common modulus give another independent family.

**Simultaneous universality.** Fix distinct positive real $\lambda_1,\ldots,\lambda_m$, arbitrary entire vector functions $f_1,\ldots,f_m$, and $R,\epsilon>0$. Then
$$
 \liminf_{M\to\infty}\Pr\left\{
     \max_{1\le j\le m}\sup_{|z|\le R}
             \big\|X_M(\lambda_j,z)-f_j(z)\big\|<\epsilon
                                     \right\}>0.          \tag{5}
$$
The same holds with $\lambda_j$ replaced in (2) by $\lfloor k\lambda_j\rfloor/k$. In particular arbitrary finite local zero configurations with multiplicities, specified up to disjoint small disks and with no other zeros in a fixed larger disk, occur simultaneously at these integer derivative orders on a positive lower proportion of ordinates. No nonvanishing condition is imposed on the targets.

**Motion.** For any compact interval of positive real $\lambda$ and bounded closed disk in $z$, with probability tending to one every zero in this cylinder is simple as a function of $z$ and has a local analytic path in $\lambda$. Along all these paths
$$
         \frac{ds}{d(\lambda k)}
              =\frac1l\left(1+O_{\Pr}(k^{-1/2})\right)    \tag{6}
$$
uniformly. The notation means that the supremum of the absolute scaled errors is bounded in probability. In particular all the indicated zeros move strictly to the right with probability tending to one. The assertions are local and do not constrain zeros after they leave the chosen window.

The probabilistic input concerns averages of deterministic Dirichlet sums over ordinates. For context, [Chatterjee and Soundararajan](https://arxiv.org/abs/1011.4917), [Soundararajan and Xu](https://arxiv.org/abs/2212.06098) and [Harper, Soundararajan and Xu](https://arxiv.org/abs/2606.29040) study short sums of random multiplicative functions. [Shirai](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/bessatsu/open/B34/pdf/B34_020.pdf) discusses functional limit theorems and zero processes. [Hall, Ho, Jalowy and Kabluchko](https://arxiv.org/abs/2304.06665) study heat evolution of Gaussian analytic functions. We give the arithmetic moment argument and the approximation argument below.

## 2. A short interval product estimate

Let $\mathcal I$ be the integers of $[M-H,M+H]$ with $1\le H\le M/2$. For fixed $p\ge1$, among the solutions to
$$
        n_1\cdots n_p=m_1\cdots m_p,\qquad n_i,m_i\in\mathcal I,
$$
those for which the two multisets differ number at most
$$
              O_p\left(H^p (H/M)^{1/8}
                                      (\log M)^{C_p}\right).  \tag{7}
$$

First consider the solutions with some $n_i=n$ absent from the entire right tuple. For fixed $n$ the condition $n\mid m_1\cdots m_p$ allows a decomposition $n=d_1\cdots d_p$ with $d_j\mid m_j$ by distributing prime powers. Each $d_j$ divides $m_j-n\ne0$, so each $m_j$ has at most $4H/d_j$ choices. Write $\tau_p(n)$ for the number of ordered positive factorizations into $p$ factors. Thus the number of possible right tuples is bounded by
$$
       \ll_p H^p M^{-1}\sum_{n\in\mathcal I}\tau_p(n)
           \ll_p H^p(H/M)^{1/2}(\log M)^{C_p}.
$$
Here and below use
$$
 \tau_p(n)^r\le\tau_{p^r}(n),\qquad
 \sum_{n\le 2M}\tau_d(n)\ll_d M(1+\log M)^{d-1}.
$$
The first inequality follows prime by prime by realizing $r$ prescribed lists of $p$ exponents of equal total as the one-dimensional margins of a nonnegative integral array with $p^r$ cells. Simply label that many units in each list and match labels across lists. The second follows by summing over the first $d-1$ factors. The displayed right-tuple bound uses Cauchy–Schwarz.

The number of left tuples for a fixed right tuple is at most $\tau_p(\prod m_j)\le\prod\tau_p(m_j)$ by distributing the exponents of each factor among the slots. Cauchy–Schwarz over the right tuples thus costs the square root of their count times $(\sum_{\mathcal I}\tau_p(m)^2)^{p/2}$. Hölder with exponent $4p$ bounds the last sum inside parentheses by $O_p(H(M/H)^{1/(4p)}(\log M)^{C_p})$. This gives (7) for the specified solutions. If the multisets differ only in multiplicities or have common entries, cancel matching pairs until the residual multisets are disjoint and nonempty. The same estimate with smaller $p$ then applies, with $O_p(H)$ choices per canceled pair. This proves (7).

## 3. The moving weights and the Gaussian law

In (2) put $u_n=\sqrt k\log(n/M)/l$. Apart from $n^{-it}$ and the coefficient vector, the new summand is
$$
     \frac{1}{\pi^{1/4}\sqrt V}
        \exp\left(\lambda k\left[\log(1+u_n/\sqrt k)-u_n/\sqrt k\right]
                                       -\sqrt2 u_nz\right). \tag{8}
$$
The bracket times $k$ tends to $-u^2/2$ locally uniformly. On compact parameter sets the absolute value in (8) is at most $C V^{-1/2} e^{-c|u_n|}$, with any desired fixed $c>0$ after increasing $C$. This follows from concavity using tangents at sufficiently large fixed positive and negative $u$. Since $u_n=(M/V)\log(n/M)$, integral comparison gives $\sum_{n\ge2}e^{-c|u_n|}\ll_c V$. Truncate to $|n-M|\le H=V(\log M)^2$. By (1), $H/M$ tends to zero faster than any inverse power of $\log M$. Outside this interval $|u_n|\gg(\log M)^2$, giving an error smaller than every inverse power of $M$ even in absolute sum.

For fixed products of $p$ summands and $q'$ conjugate summands, time averaging over the interval gives the exact product equality contribution with weight one. All other terms have averaging factor $O_{p,q'}(M^{p+q'}/T)$ since the two positive integer products differ by at least one. Their total is negligible for every fixed moment. If $p\ne q'$ the two products cannot agree for large $M$, since all indices are $(1+o(1))M$. The factor $M^{s-it}$ in (2) was chosen to leave the phases $n^{-it}$ intact.

For $p=q'$ the nonpermutation contribution is $o(1)$ by (7), since each product of weights is $O_p(V^{-p})$ and $H/V=(\log M)^2$. The permutation terms give exactly the Gaussian pairings up to an $o(1)$ error from repeated indices. Indeed each individual weight is $O(V^{-1/2})$ and the sum of its squared moduli is bounded, so fixing two paired indices equal costs $O(1/V)$. The pair sums converge by Riemann summation to (4) times $I_d$. On $|n-M|=O(V)$ one has $u_n=(n-M)/V+o(1)$ uniformly, each residue class contributes its fraction of the integral, and the exponential bound controls the tails. Completing the square evaluates the integral. The argument works for any fixed finite collection of points in $(\lambda,z)$ and any coordinates. Gaussian moments determine the law, proving convergence of the finite-dimensional distributions.

Second moments are uniformly bounded on compact subsets by the same estimates. The submean inequality on slightly larger polydisks yields a uniform bound for the expected square of the supremum on each compact set. Markov's inequality, compact exhaustion and Montel's theorem give tightness locally, interpreted on each relatively compact subdomain once (2) is defined there. The limit is the analytic field (3). For instance, expanding its kernel on an orthonormal basis of $L^2(\mathbb R)$ against independent standard complex Gaussians gives analytic partial sums, with tails tending to zero in mean square of local suprema by the same submean inequality and dominated convergence. Differentiating the kernel proves the heat equation. This proves the limit and, by continuity of zero divisors at nonzero analytic functions of one variable, the asserted zero law. The proof also works for bounded nonperiodic vectors if the measures
$$
        V^{-1}\sum_n c(n)c(n)^*\,\delta_{(n-M)/V}
$$
converge vaguely to $I_d\,du$.

## 4. Full support at different orders

We show that the order dependence in the heat equation is consistent with unconstrained simultaneous approximation at any finite list of distinct positive times. It suffices to consider one coordinate.

On the product of the spaces of entire functions at these times, the support contains all finite linear combinations of the vectors
$$
            \left(e^{-\lambda_j u^2/2-\sqrt2 uz}\right)_{j=1}^m,
                                   \qquad u\in\mathbb R. \tag{9}
$$
Indeed the support contains the integrals of the kernel against all $L^2$ functions. To verify this use the orthonormal expansion from §3. Any prescribed finite coefficient vector has positive probability of being approximated by the Gaussian coefficients, while independently the remaining tail is small on the chosen compact set with positive probability once the cutoff is large enough. Approximate the $L^2$ function by its projections. Averaging on shrinking intervals in $u$ now gives (9).

Suppose a continuous complex linear functional $(L_1,\ldots,L_m)$ annihilates (9), with $\lambda_1<\cdots<\lambda_m$. Each $E_j(u)=L_j(e^{-\sqrt2 uz})$ is entire of exponential type by continuity on compact sets. The identity
$$
               \sum_j e^{-\lambda_j u^2/2}E_j(u)=0
$$
extends to complex $u$. If $m>1$, in the sectors $\Re(u^2)\ge |u|^2/2$ it implies
$$
                 |E_1(u)|\le C e^{-c|u|^2+C|u|}
$$
for some $c>0$. Elsewhere the exponential type bound holds. The circular mean of $\log|E_1|$ therefore tends to $-\infty$, impossible by the submean inequality for a nonzero entire function after dividing out its possible zero at zero. Thus $E_1=0$. Iterating, with the one-term case immediate, gives $E_j=0$ for all $j$. Differentiating at zero shows each $L_j$ kills all polynomials and hence all entire functions. By Hahn–Banach, (9) has dense span.

Independence gives the vector assertion. The open-set inequality for convergence in distribution now proves (5). Evaluation at converging order parameters gives the rounded version by local uniform convergence. Taking polynomial targets and using Rouché on the small disks and the outer disk gives the configuration claim.

## 5. Simple paths at typical heights

Almost surely the field $X$ in one coordinate has no point where $X=\partial_z X=0$ on any compact real-time cylinder. Indeed for every such point the two kernels in (3) for these evaluations are linearly independent in $L^2$. The resulting four-dimensional real Gaussian densities are uniformly bounded on the cylinder by continuity and compactness. Cover it by $O(\delta^{-3})$ balls of radius $\delta$. On the event that the first real derivatives of both fields on a slightly larger cylinder are bounded by $K$, a common zero forces the four real evaluations at one center to have size $O(K\delta)$. The union bound costs $O(K^4\delta)$. Send $\delta\to0$ and then $K\to\infty$ using analyticity.

It follows that $\inf(|X|+|\partial_zX|)>0$ almost surely on this compact cylinder. By convergence of the fields and their derivatives, the corresponding infimum for $X_M$ is bounded away from zero in probability, and the supremum of $|\partial_\lambda X_M|$ is bounded in probability. Thus all its local zero velocities $dz/d\lambda=-\partial_\lambda X_M/\partial_z X_M$ are uniformly bounded in probability. Differentiating the coordinate transformation in (2) gives (6). $\square$
