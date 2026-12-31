# The white-noise threshold for all measurements to second order

**Scope and prior work.** This is a quantitative companion to the [higher-rank theorem](Ranks.md). For complex measurements in sufficiently large dimension, Xiapeng Huang, [The exact steering threshold of isotropic states in sufficiently large dimension](https://doi.org/10.5281/zenodo.25527029), proves the stronger exact all-POVM endpoint $(H_d-1)/(d-1)$. This implies the exact generalized visibility $H_d/d$ there by $E\le(\operatorname{tr}E)I$ and the basis upper bound. The argument below gives a separate proof with an explicit error estimate that also covers the real field.

For an effect $E$ on $\mathbb F^d$, where $\mathbb F=\mathbb R$ or $\mathbb C$, put
$$
 D_\eta(E)=\eta E+(1-\eta)\frac{\operatorname{tr}E}{d}I,\qquad 0\le\eta\le1.
$$
A POVM is a list of positive semidefinite effects summing to the identity. A family is compatible if it consists of marginals of one POVM on the product of the label sets. Let $s_d$ be the largest $\eta$ for which **every** finite family of finite POVMs becomes compatible on applying $D_\eta$. Both the number of settings and the outcome counts are unrestricted. The matrices and measurements are over the indicated field.

Write $g$ for a standard Gaussian over the field, with $\mathbb E gg^*=I$ and circular law in the complex case. Put
$$
 m_d=\mathbb E\max_{1\le j\le d}|g_j|^2,\qquad t=\log d.
$$

**Theorem.** For sufficiently large $d$, with an absolute constant $C$,
$$
 m_d-1-C\frac{\log t}{t}\ \le\ (d-1)s_d\ \le\ m_d-1. \tag{1}
$$
For the lower bound, the same rank-one Haar measurement works for every POVM, with a different classical response for each. The upper bound already holds using families of orthonormal bases. Thus, writing $\gamma$ for Euler's constant,
$$
\begin{aligned}
 d s_d^{\mathbb C}&=\log d+\gamma-1+O(\log\log d/\log d),\\
 d s_d^{\mathbb R}&=2\log d-\log\log d-\log\pi+2\gamma-1+o(1).
\end{aligned}
$$

In particular the all-POVM steering threshold for complex isotropic states differs from its projective counterpart by at most $O(\log\log d/(d\log d))$. This does not settle exact equality at each finite dimension.

The result concerns **prescribed** white noise. In a generalized visibility problem one only needs marginal domination. Here every marginal must be exactly the designated noisy effect. This requires handling indefinite test matrices and keeping track of the outcome that wins a Gaussian maximum, including its transverse second moments.

## 1. A support inequality with no sign restriction

Let $v_i$ be a finite list of unit columns and $c_i>0$ with
$$
 \sum_i c_i v_i v_i^*=I,\qquad \sum_i c_i=d,\qquad p_i=c_i/d .
$$
Spectral refinement followed by forgetting labels reduces the problem to such measurements, since $D_\eta$ is linear. Consider arbitrary self-adjoint tests $T_i$, centered by subtracting $\sum p_j T_j$ from all of them. Put
$$
 X_i=g^*T_i g,\quad b_i=\operatorname{tr} T_i,\quad
 a_i=v_i^*T_i v_i,\quad K_i=|b_i|+\|T_i\|_{\rm HS},\qquad
 B=\mathbb E\max_i X_i .
$$
We have $\sum p_i X_i=0$ and $\sum p_i b_i=0$. The inequality needed is
$$
 B\ge d\eta \sum_i p_i a_i . \tag{2}
$$
Indeed, the Gaussian POVM $gg^*d\Gamma(g)$, for Gaussian probability $\Gamma$, has postprocessings $\int f_i gg^*d\Gamma$, where $f_i\ge0$ sum to one. These tuples form a compact convex set by weak-star compactness and integrability of the entries. The support value is $B$ by pointwise maximization. The test on the required tuple gives the right side of (2). Centering does not change the difference since both tuples sum to $I$. Separation now gives exact membership. Average the responses over the independent radius with weight $\|g\|^2/d$ to get responses for the Haar POVM $d uu^*d\sigma(u)$ on unit vectors. Take products of the responses conditional on $u$ for joint measurements.

An important bound for paying approximation errors is
$$
 \sum_i p_i K_i\le C B . \tag{3}
$$
Indeed diagonalization writes $X_i-b_i$ as a sum of independent centered squared moduli with real coefficients. Its second moment is $\|T_i\|_{\rm HS}^2/\beta$ with $\beta=1$ over $\mathbb C$ and $\beta=1/2$ over $\mathbb R$. Expanding the fourth moment leaves only fourth powers and paired squares, so $\|X_i\|_4\le C K_i$ and $\|X_i\|_2\ge c K_i$. Interpolation gives $K_i\le C\mathbb E|X_i|$. Pointwise $\sum p_i |X_i|=2\sum p_i (X_i)_+\le 2\max X_i$, proving (3). Constants $C,c$ in estimates may change.

## 2. Selecting separated columns with prescribed probabilities

Write $r_{ij}=|v_i^*v_j|$. The identity $\sum_j c_j r_{ij}^2=1$ holds for every $i$. Equivalently, the sum of the two-column squared areas with weights $c_j$ is $d-1$. We need a random set with close pairs completely excluded and nearly equal relative inclusion probabilities.

Take
$$
 \delta=4000\log t/t,\qquad L=(1-\delta)^{-2},\quad n_0=d/L .
$$
Throughout, $d$ is sufficiently large. There is a random set $R$, possibly empty, independent of $g$, satisfying
$$
\begin{split}
 \Pr(i\in R)&=(c_i/L)(1+O(t^{-20})),\\
 R\ne\varnothing\quad&\Longrightarrow\quad
 \big||R|-n_0\big|\le 2d t^{-20},\quad
 r_{ij}\le1-\delta\quad(i\ne j\text{ in }R),\\
 &\hspace{55mm}\sum_{j\in R}r_{ij}^2\le t^{80}\quad(i\in R).
\end{split} \tag{4}
$$


For the construction let $N_i=\{j:r_{ij}>1-\delta\}$, including $i$, with weight $L_i=\sum_{N_i}c_j\le L$. Give each index an independent exponential clock of rate $c_i$. It enters a preliminary set $S$ if first in its neighbourhood and accepted by an independent coin of probability $L_i/L$. Then $\Pr(i\in S)=c_i/L$, and neighbours cannot both enter. For any two or three distinct indices the probability of simultaneous inclusion is at most $m!\prod(c_i/L)$, where $m$ is their count. Indeed for non-neighbours condition on their clock times $s_i$. Each external clock must exceed the maximum of the thresholds in which it occurs. On each given ordering of the $m$ clock times, integration in successive gaps gives the product of $c_i$ divided by the successive weights of unions of neighbourhoods of the still outstanding indices. Each such union contains the whole neighbourhood of the next index. Multiply by the coin probabilities and sum over orders. This proves the claim.

For fixed $i$ all indices $j$ whose neighbourhood intersects $N_i$ have total weight at most two. In fact the distance $\sqrt{1-r_{ij}^2}$ on rays is a scaled Hilbert–Schmidt distance of projections, so for these indices $1-r_{ij}^2\le 8\delta$ and the frame identity applies. Disjoint neighbourhoods give independent events. Thus the count in any subcollection has variance $O(d)$ by the pair bound. Conditional on $i\in S$, the count outside its intersecting neighbourhoods still has its original law, mean within two of $n_0$ and variance $O(d)$. The excluded part has conditional mean $O(1)$ by the pair bound. Chebyshev and Markov show that $||S|-n_0|>dt^{-20}$ has conditional probability $O(t^{40}/d)$.

Delete each $j\in S$ for which $\sum_{k\in S}r_{jk}^2>t^{80}$. Conditional on $i\in S$, the chance of deleting $i$ is $O(t^{-80})$ by the pair bound. Under the same conditioning the expected number deleted is $O(dt^{-80})$: the expected sum of $r_{jk}^2$ over $j,k\in S$ is $O(d)$ by the triple bound and $\sum_{j,k} c_jc_k r_{jk}^2=d$, using the pair bound for coincident indices or those involving $i$. If the original size test failed or more than $dt^{-20}$ indices were deleted, return the empty set. Otherwise return the survivors. Markov's inequality proves (4).


## 3. Comparison on disks and intervals

Fix any nonempty set as in (4), of size $n$. Define
$$
 Z_j=\beta |v_j^*g|^2,\quad G(x)=\Pr(Z_j\le x),\qquad
 W=[t-4\log t,t+30\log t] .
$$
The common density is $x^{\beta-1} e^{-x}/\Gamma(\beta)$ for $x>0$. For any subset $U$ of the fixed set and $x\in W$,
$$
 \left|\Pr(\max_{j\in U} Z_j\le x)-G(x)^{|U|}\right|=O(t^{-60}). \tag{5}
$$

Here are details. Interpolate the covariance of the scalar coordinates $v_j^*g$ from the identity to their Gram matrix along a line with parameter $s$. In real coordinates the derivative of a Gaussian density is one half the contraction of its spatial Hessian with the covariance derivative, by Fourier transform. Only mixed derivatives between distinct coordinates occur. Integrate over the product of intervals or complex disks of radius $\sqrt{x/\beta}$. Two applications of the divergence theorem put each term on two boundaries with normal factors bounded by one. After absolute values, removing the other constraints leaves a bivariate density at those boundaries. Its upper bound is
$$
 C (1-s^2r_{ij}^2)^{-\beta}\exp(-2x/(1+s r_{ij}))
$$
by diagonalizing the two-coordinate covariance. The product of boundary measures is $O(t)$, using counting measure for interval endpoints. Integrating in $s$ gives the bound
$$
 C t\sum_{i<j\in U}\frac{r_{ij}}{1-r_{ij}^2} e^{-2x/(1+r_{ij})}.
$$
Even for singular final covariance one can pass to the endpoint by continuity since individual boundaries have probability zero.

By (4) the sum of correlations over pairs is $O(d^{3/2}t^{40})$ by Cauchy–Schwarz. Terms with $r_{ij}\le1/10$ therefore have exponentially small total in $t$. At most $O(dt^{80})$ remaining pairs have to be counted, with denominators at least $\delta$ and $2x/(2-\delta)\ge t+1000\log t$. This proves (5).


## 4. Conditional quadratic tests at a winner

For each $i\in R$ fix $v_i^*g=z$ with $x=\beta |z|^2\in W$. Write $g=zv_i+h$ under this conditioning, with $h$ standard Gaussian on $v_i^\perp$. Let $A_z$ be the event that all the other scores are at most $x$. We claim
$$
 \mathbb E_h[X_i\,1_{A_z}]
 =\left(b_i+(x/\beta-1)a_i\right)G(x)^{n-1}
 +O(K_i t^{-30}). \tag{6}
$$

First, replace $z$ by a fresh independent standard coordinate $\zeta$ **only in the event**. This gives an event $A$ on the unconditioned Gaussian $g'=h+\zeta v_i$. Its symmetric difference from $A_z$ has probability $O(t^{-80})$. To see this, at most $t^{280}$ other indices have $r_{ij}>t^{-100}$ by (4). At each such index the conditional exceedance probability is at most
$$
 C\exp\left(-x\frac{1-r_{ij}}{1+r_{ij}}\right)
$$
since the conditional mean has modulus $r_{ij}|z|$ and the remaining Gaussian variance is $1-r_{ij}^2$. This is at most $Ct^{-1500}$ throughout the window. Unconditional exceedance costs $O(t^4/d)$ per index. At the other indices the two amplitudes differ by at most $C\sqrt t\,t^{-100}$ outside the event $|\zeta|>4\sqrt t$, of exponentially small probability. A change of status then requires the unconditioned modulus to lie within that distance of $\sqrt{x/\beta}$. Its density there is $O(\sqrt t\,t^4/d)$, so a union bound suffices. The conditional $L^2$ norm of $X_i$ is at most $CtK_i$ by expanding in $h$, hence this replacement costs $O(K_i t^{-39})$.

Separate $X_i$ into its conditional mean $b_i+(x/\beta-1)a_i$ and a centered polynomial $P$ of degrees one and two in $h$. The mean term now uses (5). For the remainder we show $\mathbb E[P 1_A]=O(K_i t^{-40})$.


Represent $g'$ by a standard real Gaussian $w$ in dimension $2\beta d$, using $g'=(w_1+\mathrm i w_2)/\sqrt2$ in the complex case with two real blocks. The scores for $g'$ are $\|\Pi_j w\|^2/2$ for orthogonal projections $\Pi_j$ of real rank $2\beta$ (onto the real form of each ray). Write
$$
 P=w^{\mathsf T}D w-\operatorname{tr}D+u^{\mathsf T}w .
$$
Here $D$ is symmetric, $\|D\|_{\rm HS}\le CK_i$ and $\|u\|\le C\sqrt t K_i$ by expanding $X_i$ with $h=(I-v_iv_i^*)g'$. Gaussian integration by parts gives
$$
 \mathbb E[P f(w)]=\mathbb E[(Dw+u)\cdot\nabla f(w)].
$$
Use a product of smooth cutoffs for the balls $\|\Pi_j w\|\le\sqrt{2x}$, $j\ne i$, with monotone transition of width tending to zero. Differentiate one factor at a time, bounding all others by one. Conditional on the projected vector of length $s$, the mean norm of $\Pi_j(Dw+u)$ is at most
$$
 (1+s)\|\Pi_j D\|_{\rm HS}+\|\Pi_j u\|,
$$
by independence of the perpendicular Gaussian. The density of the radius at the boundary is $O(\sqrt t\,t^4/d)$. Each radial transition has absolute derivative of integral one. Passing to the limit gives
$$
 |\mathbb E[P1_A]|
 \le C t^5 d^{-1}\sum_{j\in R}(\|\Pi_j D\|_{\rm HS}+\|\Pi_j u\|).
$$
The norm of $\sum\Pi_j$ is at most its Hilbert–Schmidt norm, $O(\sqrt d\,t^{40})$ by (4) and $\operatorname{tr}\Pi_j\Pi_l=2\beta r_{jl}^2$. Thus Cauchy–Schwarz bounds the sum by $O(d^{3/4}t^{41} K_i)$. This proves (6), including the claimed uniformity in the test matrix.


## 5. Recovery of white noise

Given a nonempty $R$, choose the index of the largest $Z_i$ in $R$ provided this maximum belongs to $W$. Ties have probability zero by the separation. Otherwise, or for an empty $R$, use the original probabilities $p_i$ independent of the scores, giving zero conditional mean test value on that fallback branch since $\sum p_i X_i=0$ pointwise.

By integrating (6) against the coordinate law, the contribution of each $i\in R$ on the winner branch is
$$
 \frac1n\left[b_i+(m_n-1)a_i+O(K_i t^{-20})\right]. \tag{7}
$$
Indeed $\Pr(Z_i\in W)\le Ct^4/d$ and $n$ is comparable to $d$. The measure $nG^{n-1}dG$ is the law of the maximum of $n$ independent scores. Its mass below $W$ is at most $\exp(-c t^{7/2})$, by integrating the density over one unit above the lower endpoint to bound the single-coordinate tail from below. Above the window, a union bound and the exponential tail show that even its first moment there is $O(t^{-29})$. Ties in the independent law are null.

Let $m=\lfloor n_0\rfloor$. For $n,m$ comparable to $d$ we have
$$
 |m_n-m_m|\le C t\, |n-m|/d
$$
by coupling through the larger sample. The maximum is independent of the location of its winning index by symmetry and has expectation $O(t)$ by a union bound. Thus replacing $n$ by $n_0$ in the denominator of (7) and $m_n$ by $m_m$ in the numerator costs $O(K_i t^{-19}/d)$ by (4). Averaging over inclusions, whose probabilities are $(c_i/L)(1+O(t^{-20}))$, now gives
$$
 B\ge (m_m-1)\sum_i p_i a_i-O(t^{-19})\sum_i p_i K_i .
$$
The trace terms cancel. By (3), (2) holds for $\eta=(m_m-1)/(d(1+C t^{-19}))$ with an absolute constant $C$.


We need the sharper estimate $m_d-m_m=O(\delta)$ since $m$ differs from $d$ by order $\delta d$. The density $G'$ dominates $1-G$ since the power in the gamma density is nonpositive. Therefore
$$
 m_d-m_m=\beta^{-1}\int_0^\infty(G^m-G^d)\,dx
 \le \beta^{-1}(d-m)\int_0^\infty G^m G'\,dx
 =\frac{d-m}{\beta(m+1)}.
$$
This proves the lower bound in (1).

## 6. Sharp comparison and consequences

Take orthonormal bases $P_{xi}$ of ray projections with probability weights $w_x$ on settings. For a joint POVM realizing the noisy effects,
$$
 1+(d-1)\eta
 =\sum_{x,i}w_x\operatorname{tr}(P_{xi} D_\eta(P_{xi}))
 \le d\max_{\|u\|=1}\sum_x w_x\max_i u^*P_{xi}u.
$$
Indeed each joint outcome selects one projection per setting, and joint effects have total trace $d$. The Haar average of the sum for a fixed $u$ is $m_d/d$ by independence of Gaussian direction and radius. Uniform continuity on the compact product of the group and sphere gives arbitrarily close finite quadratures uniformly in $u$. This proves the upper bound.

In the complex case $m_d=H_d$, the harmonic number, by integrating $1-(1-e^{-x})^d$. In the real case put $b=t-\tfrac12\log t-\tfrac12\log\pi$. Integration of $x^{-1/2}e^{-x}/\sqrt\pi$ gives $1-G(x)\sim x^{-1/2}e^{-x}/\sqrt\pi$, so the maximum of $d$ scores minus $b$ has limiting distribution $\exp(-e^{-s})$ at $s$. For $s\ge0$ its upper tail is at most $C e^{-s}$, and its lower tail at $-s$ at most $\exp(-c e^s)$ by $G'\ge 1-G$ on the positive half-line. Hence means converge to the Gumbel mean $\gamma$ (also obtained by centering the exponential maximum at $\log d$). This gives the expansions.


For the complex isotropic state
$$
 \rho_\eta=\eta|\Phi_d\rangle\langle\Phi_d|+(1-\eta)I/d^2,\quad
 \Phi_d=d^{-1/2}\sum_j e_j\otimes e_j ,
$$
Alice's effect $E$ induces the unnormalized state $D_\eta(E)^{\mathsf T}/d$ on Bob's side. A joint POVM gives a local hidden-state model by transposing and dividing its effects by $d$. Conversely integrate the products of the local response probabilities against the hidden-state measure, transpose and multiply by $d$, to obtain a joint POVM. This proves the threshold statement for finite experiments. The lower construction uses a common Haar ensemble, so also permits an arbitrary set of settings with finite outcomes.

For generalized noise, the same marginals dominate $(\eta+(1-\eta)/d)E$, since $\operatorname{tr}(E)I\ge E$. The basis test applies with left side $d$ times generalized visibility. Thus the same argument recovers the generalized harmonic estimate and gives its real analogue.

## Sources and scope

* H. M. Wiseman, S. J. Jones and A. C. Doherty, [Steering, Entanglement, Nonlocality, and the EPR Paradox](https://arxiv.org/abs/quant-ph/0612147), for the projective benchmark.
* M. Kotowski and M. Oszmaniec, [Pretty-good simulation of all quantum measurements by projective measurements](https://arxiv.org/abs/2501.09339), Proposition 5, for a general lower bound of order $(\log d)/d$.
* D. Goel, [Werner and Isotropic States Separate Quantum Steering from General-Measurement Bell Nonlocality in Every Dimension](https://hexagonmath.org/2612.01720v2), for the distinction between the two state families and between projective and unrestricted thresholds.
* [The harmonic asymptote for incompatibility of arbitrary quantum measurements](../VisibilityAndSubrank/Harmonic.md), for the Gaussian disk argument under generalized noise. The passage to signed tests here uses nearly prescribed inclusion probabilities and a conditional estimate for each winning index.
* The column selection and measurement questions were motivated by [An Ju, Section 2](https://hexagonmath.org/2612.13386v1) and [Y. Sultan Abylkairov, PC-91218](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558). The fixed-dimension certificate is not used in this proof.
