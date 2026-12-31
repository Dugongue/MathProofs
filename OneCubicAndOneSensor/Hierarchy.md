# One heat profile for the full derivative hierarchy of a three-dimensional fluid

Consider a finite-energy Leray–Hopf solution of unforced incompressible Navier–Stokes on $\mathbb R^3$ at viscosity one. Write $H_t=e^{t\Delta}$ and $|D|=(-\Delta)^{1/2}$. The approximation below measures every derivative against its own size. This distinction matters when the energy is concentrated in widely separated frequency bands.

## 1. Results

**Theorem 1.** A single real solenoidal $g\in L^2$ with bounded Fourier support gives, simultaneously for every real $s\ge0$ and integer $k\ge0$,

$$
\begin{aligned}
\||D|^s\partial_t^k(u(t)-H_tg)\|_2
   &\le o(t^{-1/4})\,\||D|^{s+2k}H_tg\|_2,\\
(-1)^k\frac{d^k}{dt^k}\||D|^s u(t)\|_2^2
   &=2^k\||D|^{s+k}H_tg\|_2^2(1+o(t^{-1/4})).
\end{aligned}
\tag{1}
$$

For an eventually zero solution use $g=0$. The estimates hold on the regular tail and make no assumption about earlier regularity. Moreover, there is an absolute $c>0$ such that in the whole range

$$
s+2k\le c\,\frac{\log t}{\log\log t}
\tag{2}
$$

both relative errors are $O_u(t^{-1/8})$ uniformly for large $t$. In particular every nonzero tail has a growing number of strictly alternating energy derivatives. Theorem 4 constructs an arbitrarily small regular solution with no common starting time for all the signs. The two by two energy moment matrix is eventually positive definite on every nonzero tail, yet the three by three matrix can fail positivity arbitrarily late.

**Theorem 2.** Conversely any prescribed nonzero real solenoidal $g\in L^2$ can serve in (1) and (2) for a global regular solution with arbitrarily small $H^4$ datum. The prescribed profile need not have bounded Fourier support. If its spectrum reaches zero, the datum can instead approximate any fixed global regular $H^4$ datum arbitrarily closely in $H^4$ while agreeing with it exactly on any prescribed bounded region.

**Theorem 3.** Let $F$ be a nonzero completely monotone function on $(0,\infty)$, so $(-1)^j F^{(j)}\ge0$ for all integers $j\ge0$. Write $F(t)=\int e^{-t\lambda}\,d\mu(\lambda)$ for its Bernstein representation. A global regular solution exists with

$$
(-1)^k\frac{d^k}{dt^k}\||D|^s u(t)\|_2^2
=(1+o(t^{-1/4}))\,2^{-s}
\int_{[0,\infty)} \lambda^{s+k}e^{-t\lambda}\,d\mu(\lambda)
\tag{3}
$$

for all $s,k$ above if and only if $F$ is not asymptotic to $C e^{-bt}$ for any $C>0$, $b\ge0$. Again the error is $O(t^{-1/8})$ uniformly in (2). Every Leray–Hopf solution not eventually zero admits such an $F$. Thus the entire hierarchy of fractional Sobolev energies and all their derivatives has a simultaneous classification, even for a proposed law with singular spectral measure.

The predecessor [*A relative heat profile for every finite-energy Navier–Stokes flow in three dimensions*](../EverywhereLocal/Heat.md), hereafter RH, treats velocity and gradient. Its §7 already shows the power $1/4$ is optimal in the family, even for velocity alone. Its tree argument keeps the slowest input rate. In high derivatives this can place many powers of frequency on a very small input. We give a different analytic change of data. At an interaction of two frequencies with effective sizes $r\ge q$, the smaller child receives weight proportional to $q/r$. The loss in converting the resulting quadratic average to a geometric one is bounded by the entropy of the leaf weights. This keeps the dependence on derivative order polynomial in the tree size, which is essential to use one profile at every order.

## 2. Constructing the analytic change of data

Write $\mathcal D=-\mathbb P\operatorname{div}$, with $\mathbb P$ the Leray projection, so that $\partial_t u=\Delta u+\mathcal D(u\otimes u)$. Use a unitary Fourier transform with forward phase $e^{-ix\cdot\xi}$, and write $S_t$ for the regular solution map. For $h\in H^1_\sigma$, the subscript indicating solenoidality, put

$$
A(h)=\int_{\mathbb R^3}|\widehat h(\eta)|\,|\eta|^{-1}d\eta
\le C\|h\|_2^{1/2}\|\nabla h\|_2^{1/2}.
\tag{4}
$$

Split at radius $R$ and apply Cauchy–Schwarz with weights $|\eta|^{-1}$ inside and $|\eta|^{-2}$ outside. Optimization gives (4).

Use ordered full binary trees. A leaf of frequency $\eta_i$ contributes $e^{-t\rho_i^2}\widehat h(\eta_i)$, where $\rho_i=|\eta_i|$, and has label $\rho_i$. A vertex of $n_v$ leaves has output frequency $\xi_v$ equal to the sum of its leaf frequencies. Keep all leaf frequencies fixed during the recursion. At an internal vertex let $r\ge q$ be the two child labels, ordering ties arbitrarily. This ordering is for the estimates and the time rule only. Keep the given order for the tensor product of the children and apply the Fourier multiplier of $\mathcal D$ to it, including the normalization of convolution. Call this integrand $G(\tau)$. Write $\lambda=|\xi_v|^2$ and set

$$
\delta=\frac{q}{8r},\qquad
\theta=(1-\delta)r^2+\delta q^2.
$$

Zero leaf frequencies are a null set. The output and its label $a_v$ are

$$
V_v(t)=
\begin{cases}
-\int_t^\infty e^{\lambda(\tau-t)}G(\tau)\,d\tau & \lambda<\theta,\\
\int_0^t e^{-\lambda(t-\tau)}G(\tau)\,d\tau & \lambda\ge\theta ,
\end{cases}
\qquad
a_v^2=
\begin{cases}
\theta &\lambda<2r^2,\\
r^2 &\lambda\ge2r^2.
\end{cases}
\tag{5}
$$

In particular $q\le a_v\le r$, $a_v\ge\sqrt{7/8}\,r$ and

$$
|\xi_v|\le n_v a_v.
\tag{6}
$$

Indeed for $\lambda<2r^2$ use $n_v\ge2$. In the other case sum the two child bounds.

### The integral estimate

Suppose the child envelopes are $B_1 e^{-tr^2}$ and $B_2 e^{-tq^2}$. Then

$$
|V_v(t)|\le \frac{C}{q} B_1 B_2 e^{-ta_v^2-tD_v},
\qquad
D_v=
\begin{cases}
\tfrac12\min(\lambda-\theta,r^2+q^2-\theta)& \theta\le\lambda<2r^2,\\
q^2/2 & \text{otherwise}.
\end{cases}
\tag{7}
$$

The key denominator is $r^2+q^2-\theta=q^2+\delta(r^2-q^2)\ge rq/8$. For the backward integral the actual denominator is even larger and the output decays at rate $r^2+q^2$. In the middle range, remove $e^{-\theta t}$ and split the remaining two scalar rates in half. One pair of halves gives $e^{-tD_v}$ and the other pair integrates to at most $16/(rq)$. In both ranges the multiplier costs at most $C r$. In the last range, after removing $e^{-tr^2}$ the remaining rates are $\lambda-r^2\ge\lambda/2$ and $q^2$. Splitting in half gives the asserted extra decay and an integral bounded by $4/\lambda$ before the multiplier $C\sqrt\lambda$.

Let $a$ be the root label, $D$ its extra rate, $n$ the leaf count and $\xi$ the output. Use the extra rate only at the root. Since $1/q\le C a_v/(rq)$, all internal labels cancel in the product of the bounds. Thus for $n\ge2$ the root contribution before integration is bounded by

$$
C^n a\,e^{-t(a^2+D)}
\prod_{i=1}^n\frac{|\widehat h(\eta_i)|}{\rho_i}.
\tag{8}
$$

### Convergence

Integrate over $\sum\eta_i=\xi$ by convolution and sum over ordered trees, including the single leaf. Denote the result by $U(h,t)$. In norm $\dot H^s$ for $s=0,1,4$, one may use $a\le\max\rho_i$ and $|\xi|\le n\max\rho_i$ in (8). Put the largest leaf in Fourier $L^2$ after canceling its denominator and place all others in Fourier $L^1$. Young's inequality gives a bound $C^n n^{s+1}\|h\|_{\dot H^s} A(h)^{n-1}$. It also bounds the envelope with absolute values taken before integration and supremum over time. There are at most $4^{n-1}$ ordered trees. This proves convergence and continuity by domination for small $H^1$ data, and also convergence in $H^4$ for small $H^4$ data. The bounds for separate input fields follow by the same sum over choices of largest leaf. The resulting map is analytic near zero.

Both lines of (5) satisfy the forward integral identity with their actual value at zero. Using that identity at the root removes all frequency-dependent decisions there. Summing its forward terms pairs every two ordered child trees exactly once. This gives the ordinary mild equation with datum

$$
\mathcal W(h)=U(h,0)=h+O(\|h\|_{H^1}^2).
$$

For absolute convergence of the forward terms separately, integrate their child envelopes without time weights, using the root factor $C/|\xi|$ from the ordinary heat integral. The estimate
$\||\xi|^{-1}(A*B)\|_2\lesssim\|A\|_2\||\xi|^{1/2}B\|_2$
follows from $\dot H^{1/2}\hookrightarrow L^3$ and $L^{6/5}\hookrightarrow\dot H^{-1}$ applied to the inverse transforms. With one output derivative use $L^6\cdot L^3\subset L^2$. This justifies pairing and rearrangement in $H^1$. Reality and solenoidality are preserved. The inverse function theorem yields the local analytic inverse $\mathcal V$ on $H^1_\sigma$ and on $H^4_\sigma$. Local uniqueness identifies this evolution with the usual strong flow, as in RH §2. Smoothness for positive time follows also from (6) and (8) by absorbing fixed powers of $|\xi|$ into the exponential at a polynomial cost in $n$.

## 3. Entropy and frequency separation

At every branch put probability $p=q/(4r)$ on the smaller child and $1-p$ on the larger, irrespective of the choice of integral. Denote the resulting probabilities of reaching vertices by $P_v$ and of reaching leaves by $w_i$. The extra factor two over $\delta$ builds in a margin. We have

$$
a\le n\prod_i\rho_i^{w_i},\qquad
a^2=\sum_i w_i\rho_i^2+\Gamma,\qquad
\Gamma\ge\sum_{v\ {\rm internal}} P_v\,\frac{q_v}{8r_v}(r_v^2-q_v^2).
\tag{9}
$$

Here $r_v,q_v$ are the two child labels at $v$. The second statement follows by telescoping the discrepancy at each vertex. For the first, the excess of $\log a_v$ over the weighted mean of the two child logarithms is at most

$$
p\log(r/q)\le -p\log p-(1-p)\log(1-p).
$$

After multiplication by $P_v$ the sum on the right is exactly $-\sum_i w_i\log w_i\le\log n$, by expanding each leaf probability as a product. This proves (9).

Put $m=\min_i\rho_i^2$, $M=\max_i\rho_i^2$ and $\lambda=|\xi|^2$. For an absolute $0<c_0<1$ the following dichotomy holds.

* Outside the range $M\le2m$, $m/2\le\lambda\le4m$ we have $\Gamma+D\ge c_0^n m$.
* Inside that range $\Gamma+D\ge c_0^n|\lambda-\rho_i^2|$ for every $i$.

Indeed, if a branch has $q/r\le1/2$, take a shallowest such branch. Its probability is at least $8^{-n}$ and its summand in (9) is at least a constant times $8^{-n}m$. Otherwise every branch probability is at least $8^{-n}$ and every $q/(8r)$ is at least $1/16$. The sum of the squared child differences $r_v^2-q_v^2$ bounds $M-m$ up to a factor two by following the paths from the root to the extreme leaves. In the comparable range $M\le2m$, the first kind of branch cannot occur. There $\lambda<m/2$ or $\lambda>4m$ gives $D\ge m/2$. For $\lambda$ between these endpoints, either $D\ge m/2$ or the middle case of (7) bounds $D$ below by a constant times $|\lambda-\theta|$, since $r^2+q^2-\theta\ge m$. Now $\theta\in[m,M]$. This proves the claims after decreasing $c_0$.

Write $M_s(t)=\||D|^s H_t h\|_2$, and set

$$
A_i(\eta)=|\eta|^s e^{-t|\eta|^2}|\widehat h(\eta)|,\qquad
B(\eta)=|\widehat h(\eta)|/|\eta|.
$$

From (6), (8), (9) and weighted arithmetic-geometric means, the absolute integrand with the output factor $|\xi|^s$ is bounded by

$$
C^n n^{2s+1} e^{-t(\Gamma+D)}
\sum_i A_i(\eta_i)\prod_{j\ne i} B(\eta_j).
\tag{10}
$$

Indeed $|\xi|^s a\le n^s a^{s+1}$ and the weighted geometric mean of $\rho_i^{s+1}e^{-t\rho_i^2}$ is at most the sum of these quantities. The probabilities depend on the frequencies, so we discard them only after this pointwise step.

## 4. The same-time relative estimate at arbitrary order

For a single tree we claim the $\dot H^s$ bound

$$
C_1^n n^{2s+4}t^{-1/4} M_s(t)\|h\|_2 A(h)^{n-2}
\tag{11}
$$

with $C_1$ independent of $s\ge0$. For each fixed tree and fixed $s$ the factor $t^{-1/4}$ may be replaced by $o(t^{-1/4})$ as $t\to\infty$ for fixed nonzero $h$. The constants exponential in the leaf count below are always independent of $s$.

**Outside the comparable range.** Put $\gamma=c_0^n$ and choose a leaf $j$ attaining the minimum. If $j\ne i$ absorb the exponential in (10) into that leaf. Its Fourier $L^1$ norm is bounded by

$$
\int e^{-\gamma t|\eta|^2} B(\eta)\,d\eta
\le C(\gamma t)^{-1/4}\|h\|_2.
$$

This follows by Cauchy–Schwarz in dimension three and is little-oh at fixed $n$ by first restricting $\widehat h$ to a small ball and then using exponential decay on its complement. Put $A_i$ in $L^2$ and the remaining leaves in $L^1$.

If $j=i$, choose any other leaf $l$. Transfer its denominator to $i$ using $1/\rho_l\le1/\rho_i$. Now $|\widehat h(\eta_l)|$ is in $L^2$ and $A_i(\eta_i)e^{-\gamma t\rho_i^2}/\rho_i$ costs $C(\gamma t)^{-1/4} M_s(t)$ in $L^1$. For little-oh, on $\rho_l\le\epsilon$ use the small $L^2$ norm of $\widehat h$ there. On $\rho_l>\epsilon$ keep the denominator at $l$ instead, at cost $\epsilon^{-1}$. The $L^1$ norm of $A_i e^{-\gamma t\rho_i^2}$ is at most $C(\gamma t)^{-3/4}M_s(t)$. This handles both cases by Young's convolution inequality.

**Inside the comparable range.** For $t\lambda<1$ all leaves have $\rho_j^2\le4/t$. Choose any leaf other than $i$ and use the $L^1$ norm of $B$ on this ball, at most $Ct^{-1/4}$ times the $L^2$ norm of $\widehat h$ there. Otherwise take shells

$$
k\le t\lambda<k+1,\quad k\ge1,\qquad
j\le t\rho_i^2<j+1,\quad j\ge0 .
$$

On them $e^{-t(\Gamma+D)}\le e^\gamma e^{-\gamma|k-j|}$. Denote the $L^2$ norm of $A_i$ on its shell by $a_j$. Choose another leaf $l$. Since $\rho_l^2\ge\lambda/4$, the $L^2$ cost of $B$ there is at most $2\sqrt{t/k}\,\|h\|_2$. The other $n-2$ leaves cost $A(h)$ each in $L^1$. The convolution is now bounded pointwise by the two $L^2$ norms times the $L^1$ norms. Multiplying by the square root of the output shell volume, at most $Ct^{-3/4} k^{1/4}$, gives a bound apart from the prefactor and sum in (10) of

$$
Ct^{-1/4} k^{-1/4}\|h\|_2 A(h)^{n-2}
\sum_{j\ge0}e^{-\gamma|k-j|}a_j .
$$

Square-sum over $k$ by discrete Young's inequality. The kernel costs only $O(\gamma^{-1})$, and $\sum_j a_j^2=M_s(t)^2$. On shells $k\ge K$ we gain $K^{-1/4}$, while for $k<K$ the second leaf is confined to $\rho_l^2\le4K/t$ and supplies a vanishing $L^2$ norm. This proves the fixed-tree improvement and (11).

Taking the initial ball small enough, the tree count and the exponential constants can be absorbed by a geometric factor. For every $s\ge0$ we obtain

$$
\||D|^s(U(h,t)-H_t h)\|_2
\le C\|h\|_2\, t^{-1/4}
\exp(C(s+1)\log(s+2))\,M_s(t).
\tag{12}
$$

Indeed $\sum_{n\ge2}2^{-n} n^{2s+4}$ has the indicated growth by reserving half the geometric factor and maximizing the remainder. Dominated convergence gives little-oh for fixed $s$.

## 5. Time derivatives and energy derivatives

Write $u=U(h,t)$ for now. We have $A(u)=o(t^{-1/4})$ by (4), (12) at orders zero and one, and $\||D|H_t h\|_2\le Ct^{-1/2}\|h\|_2$ with $\|H_t h\|_2\to0$.

Repeated differentiation by the equation gives the bounds, for $k\ge1$,

$$
\begin{aligned}
\||D|^s(\partial_t^k u-\Delta^k u)\|_2
&\le C_{s,k}\||D|^{s+2k}u\|_2\sum_{p=3}^{k+2} A(u)^{p-2},\\
\left|\frac{d^k}{dt^k}\||D|^s u\|_2^2-
(-2)^k\||D|^{s+k}u\|_2^2\right|
&\le C_{s,k}\||D|^{s+k}u\|_2^2\sum_{p=3}^{k+2} A(u)^{p-2},
\end{aligned}
\tag{13}
$$

where $C_{s,k}\le\exp(C(s+k+1)\log(s+k+2))$.

For the first line, each nonlinear term with $m$ inputs, $2\le m\le k+1$, has total degree $s+2k-(m-1)$ in frequencies. Each linear replacement costs two derivatives, and a quadratic replacement adds one input and costs one derivative. Every intermediate frequency is a sum of input frequencies. With $R$ the largest input magnitude, bound each multiplier by its degree power of $mR$, up to a fixed factor per step from the projections and normalization. Assign $R^{s+2k}$ to one largest input and one reciprocal frequency to each other input, an upper bound since their magnitudes are at most $R$. Young's inequality gives the estimate with $p=m+1$.

For the second line start from the two factors of the energy. Purely linear replacements give the displayed leading term. In each remaining term the $p$ frequencies sum to zero, and the total degree is $2(s+k)-(p-2)$. The second largest magnitude is at least $R/(p-1)$. Thus one can assign $s+k$ derivatives to each of the two largest inputs and an inverse frequency to each remaining one, at an additional cost $(p-1)^{s+k}$. Use $L^2$ on the largest two and Fourier $L^1$ on the rest. At each step there are at most $2(k+2)$ choices of input and replacement. The multiplier bounds, these choices and the choices of largest frequencies together give the asserted growth. The estimates apply to the smooth positive-time flow by Sobolev approximation. In particular we have avoided comparing products of heat norms at different orders with the square of the middle norm, which can be arbitrarily smaller.

Combining (12) and (13) proves (1) for $u=U(h,t)$, $g=h$. In (2) choose the absolute constant $c$ small enough that the exponential factors in (12) and (13) at all needed orders are bounded by $t^{1/8}$ for large $t$. Each estimate then has relative error $O_u(t^{-1/8})$, and the successive relative comparisons multiply. This proves the uniform statement.

## 6. Restart, prescription and the scalar classification

For the restart we use the classical energy inequality and weak–strong uniqueness in the form detailed in RH §4. Arbitrarily late admissible times have arbitrarily small gradient norm, hence small $\dot H^{1/2}$ norm by bounded energy. The forward heat contraction there gives a strong restart agreeing with the weak solution, tending to zero in $H^1$ and every higher Sobolev norm. Thus at some time $T$ we may use the new chart with $h=\mathcal V(u(T))$. If $h=0$ the tail is zero. Otherwise choose $0<d<b<B$ with positive Fourier mass of $h$ on $d\le|\xi|^2\le b$. Take

$$
\widehat g(\xi)=\mathbf1_{|\xi|^2\le B}e^{T|\xi|^2}\widehat h(\xi).
$$

In the comparison at time $t$ this removes just the heat tail above $B$ at elapsed time $t-T$. The retained norm at order $p$ is at least $c_h d^{p/2}e^{-b(t-T)}$. For $0\le p\le\log t$ the discarded norm is at most $\|h\|_2 B^{p/2} e^{-B(t-T)}$ for large $t$, by monotonicity above $B$. This proves (1) and (2), decreasing $c$ to allow the fixed time translation.

Conversely, cut a prescribed $g$ off just above the bottom of its spectrum in squared frequency. Spheres have zero volume, so the retained field $h$ is arbitrarily small in $H^4$. Take datum $\mathcal W(h)$. The same comparison removes the discarded tail in every needed norm.

For the local conclusion of Theorem 2 use the following details. Fix a global regular $H^4$ datum $f_*$ and take $T$ late enough that $\Phi(f)=S_T f$ maps a neighborhood into the small $H^4$ chart. Write $P_a$ for projection to $|\xi|^2<a$. On this neighborhood

$$
\operatorname{Lip}_{H^4}(P_a\mathcal V\Phi-P_a)\longrightarrow0
\quad(a\downarrow0).
$$

Indeed use (8) with $a$ there bounded by the maximum leaf frequency. Put the largest leaf in $L^2$ and put one other leaf restricted to $|\eta|<\epsilon$ in Fourier $L^1$ with its denominator, gaining $C\sqrt\epsilon$ in operator norm from $H^4$. On the complementary region place that other leaf in Fourier $L^2$ at cost $\epsilon^{-1}$, obtaining a pointwise bound and gaining $O(a^{3/4})$ on the output ball. The remaining leaves use (4). This proves the vanishing Lipschitz estimate for $P_a(\mathcal W-I)$ by multilinearity and summation, and hence for $P_a(\mathcal V-I)$ by composition. For $P_a(\Phi-I)$ the free term costs $Ta$ and the finite-time nonlinear term costs $O_T(a^{5/4})$ by the bounded Fourier convolution of two $L^2$ factors and the multiplier $C|\xi|$. Smooth dependence through $T$ supplies the same bounds on differences.

For $q=P_a q$ let

$$
Eq=\operatorname{curl}\left[\chi(x)\left(\int_0^1 r q(rx)\,dr\right)\times x\right],
$$

where $\chi$ is smooth compactly supported and one on a ball containing the prescribed region. The curl before cutoff equals $q$ by integration of $\partial_r(r^2q(rx))$. Fourier Cauchy–Schwarz gives $\|Eq\|_{H^4}\lesssim_\chi a^{3/4}\|q\|_{H^4}$ for $a<1$. Solve

$$
P_a\mathcal V\Phi(f_*+(I-E)q)=P_a e^{-T\Delta}g .
$$

The inverse heat multiplier is only used on the low ball. Subtract the residual from $q$ and contract. The Lipschitz constant tends to zero by the preceding estimates, as does the residual at zero, so the ball of twice that residual suffices. This preserves the local datum and matches the entire low part of the heat profile. When its spectrum reaches zero, the remaining tail is exponentially negligible by the same comparison as before.

For Theorem 3, the pushforward of $|\widehat g|^2d\xi$ by $2|\xi|^2$ has a density by polar coordinates. Thus (1) gives (3), and absence of an atom at the spectral bottom excludes a pure exponential equivalent. Conversely by Bernstein's theorem (Schilling, Song and Vondraček, *Bernstein Functions*, 2nd ed., Theorem 1.4) use the representing measure $\mu$ and let $b$ be its spectral bottom. The excluded case is exactly an atom at $b$, by exponential tilting and dominated convergence. In its absence truncate at any $B>b$. For every $p\in[0,\log t]$ the cost in the moment with kernel $\lambda^p e^{-t\lambda}$ is exponentially small relative to that moment, by comparing with a positive mass in a compact subinterval of $(b,B)$ and using finiteness after tilting by one unit of time.

For $b<\lambda\le B$, choose measurably a dyadic $d\in(0,1]$ with $m=\mu([d,(b+\lambda)/2])>0$ by taking the first such $d=2^{-j}$, $j\ge0$. Spread the unit point at $\lambda$ uniformly to the right over length

$$
\delta=\min\{1,\lambda m \exp(-1/(\lambda-b)^2-(\log d)^2)\}.
$$

Integrating these probabilities against the truncated measure gives a density by Tonelli. The kernel changes by at most $(B+1)^p (t+p/\lambda)\delta e^{-t\lambda}$ per point. The full moment is at least $m d^p e^{-t(b+\lambda)/2}$. The relative cost per point is therefore at most

$$
C_B(t+p)(B+1)^p
\exp\big(p^2/4-1/(\lambda-b)^2-t(\lambda-b)/2\big),
$$

which decreases faster than every inverse power uniformly for $p\le\log t$. Integrate over the finite truncated measure. For the resulting density $f$ take $\widehat g(r\theta)=(4f(2r^2)/r)^{1/2}b_0(\theta)$ with $b_0$ a real even tangential field of unit $L^2$ norm on the sphere, for instance a normalized tangential projection of a constant vector. This realizes the required pushforward, so Theorem 2 completes the proof.

## 7. Sharp boundary for moment matrix positivity

**Every nonzero tail is eventually strictly log-convex in energy.** In particular the two by two matrix of $E,-E',E''$ is eventually positive definite. We prove a relative curvature formula that remains valid for fields arbitrarily close to a single spectral sphere.

Put $E=\|u\|_2^2$, $N^2=\|\nabla u\|_2^2/E$ and $Z=(-\Delta-N^2)u$. We claim

$$
\|u\cdot\nabla u\|_2
\le C N^{1/2}\|u\|_2\|Z\|_2 .
$$

Rescale space and amplitude so that $\|u\|_2=\|\nabla u\|_2=1$, hence $N=1$, and put $\mu=\|Z\|_2$. If $\mu\ge1$, then $\|u\|_4\le C$ and $\|\nabla u\|_4\le C(1+\mu)^{3/4}$ by Sobolev interpolation, proving the estimate. For $\mu<1$, outside $1/2<|\xi|<2$ the $H^2$ norm is $O(\mu)$ by the multiplier defining $Z$.

On the annulus use the three-dimensional Stein–Tomas sphere extension inequality $\|\mathcal F^{-1}(f\,d\sigma)\|_4\le C\|f\|_{L^2(d\sigma)}$ for unit sphere area $\sigma$. For completeness split the sphere into finitely many small caps. On each cap the sum of any two vectors has length at least one. The density of $\sigma*\sigma$ there is bounded, since it is $2\pi/|\xi|$ for $0<|\xi|<2$ by polar integration (the dot product of two independent uniform directions is uniform on $[-1,1]$). Cauchy–Schwarz in the convolution on the cap bounds the squared modulus of $f\sigma*f\sigma$ by a constant times $|f|^2\sigma*|f|^2\sigma$. Integrate and apply Plancherel to the square of the extension, then sum the cap bounds.

By dilation the inequality is uniform over radii in the annulus. Integrating in radius, each of the two $L^4$ norms of the field and its gradient on this frequency band is at most

$$
C\int_{1/2}^2\|\widehat u(r\,\cdot)\|_{L^2(S^2)}\,dr
\le C\big(\mu^2\|u\|_2^2+\|Z\|_2^2\big)^{1/2}
\left(\int_{1/2}^2\frac{dr}{\mu^2+(r^2-1)^2}\right)^{1/2}
\le C\sqrt\mu .
$$

Here $\mu>0$ since no nonzero $L^2$ transform is supported on a sphere. Hölder and rescaling prove the claim. Differentiating the energy identity yields

$$
(\log E)''=-2(N^2)'=
\frac4E\left(\|Z\|_2^2+\langle Z,u\cdot\nabla u\rangle\right)
=\frac{4\|Z\|_2^2}{E}(1+o(t^{-1/4})).
$$

Indeed $N^{1/2}\|u\|_2=\|u\|_2^{1/2}\|\nabla u\|_2^{1/2}=o(t^{-1/4})$ by (1). This proves strict log-convexity and strict eventual decrease of the Dirichlet quotient. The next matrix size behaves differently.

**Theorem 4.** There are arbitrarily small $H^4$ initial data for which the global regular energy $E(t)=\|u(t)\|_2^2$ is completely monotone on no tail. In fact with

$$
P(z)=(z-2)^2(z-6)^2
$$

there are arbitrarily late $T$ for which

$$
\left.P(-T\partial_t)E(t)\right|_{t=T}<0 .
\tag{14}
$$

Thus even a fixed-size moment matrix can fail positivity arbitrarily late. The polynomial is the square of a polynomial of degree two, so (14) violates positive semidefiniteness of the matrix $[(-1)^{i+j}E^{(i+j)}(T)]_{0\le i,j\le2}$ after diagonal rescaling. A completely monotone tail would satisfy the opposite inequality at every interior time by Bernstein's theorem applied after translation.

### A three-frequency interaction

Take $a=(1,0,0)$, $b=(1/2,\sqrt3/2,0)$, $c=a+b$, $e=(0,0,1)$ and $d=(1,-1/\sqrt3,0)$. At the three positive frequencies prescribe complex vectors $e,d,ie$ respectively and at their negatives the conjugates. Let $\phi$ be real, even, smooth, nonnegative, supported in the unit ball and positive near zero. Form a real solenoidal field $v_\delta$ by summing the six Fourier packets

$$
\delta^{-3/2}\phi((\xi-p)/\delta)\mathbb P(\xi)V_p
$$

around the indicated centers $p$ with vectors $V_p$. Every fixed Sobolev norm is uniformly bounded as $\delta\downarrow0$.

Use the tree expansion of Section 2 with a factor $\epsilon$ per internal vertex, so the nonlinear term has coefficient $\epsilon$. Its first two terms are $V(t)=H_t v_\delta$ and $\epsilon W(t)$, where $W$ is the single quadratic tree. On evaluating $P(-\partial_t)$ at time one the energy has expansion

$$
P(-\partial_t)\|V\|_2^2
+2\epsilon P(-\partial_t)\langle V,W\rangle
+O(\epsilon^2\delta^3).
\tag{15}
$$

The error is uniform in $\delta$. Indeed all input frequencies have bounded magnitude and degree $n$ outputs have magnitude at most $3n$ for small $\delta$. The estimates (8) and (4) give a convergent power series with uniform bounds in any fixed finite Sobolev order for small $\epsilon$. Time derivatives through order four follow by repeatedly using the equation, or by the multilinear expansions of (13) with the nonlinear coefficient included. More precisely $A(v_\delta)=O(\delta^{3/2})$ by the support volumes and distance from zero. Each degree $n$ tree has norm at most $C^n n^{K+1} A(v_\delta)^{n-1}$ in any fixed $H^K$ by (8), up to a constant depending on $K$. This bound still holds with an extra fixed polynomial in $n$ after up to four time derivatives. Indeed differentiating at a vertex either multiplies by its output squared frequency, bounded by $9n^2$, or replaces the integral by its integrand. The latter replaces a factor $C/q$ by at most $Cn$, at a cost $O(n)$ since all labels are at most three. Apply the product rule repeatedly, with at most $2n$ choices per derivative, dropping time exponentials on differentiated terms. Thus all terms of total nonlinear order at least two in the energy contribute $O(\epsilon^2\delta^3)$. The first term is $O(\delta^2)$ by the zero multiplicities at twice the two squared radii.

The second coefficient is **strictly negative** to order $\delta^{3/2}$. We verify its sign. Only the triad $a+b=c$ with its rearrangements and reflection contributes for small $\delta$. For each output $p$ formed by signed inputs $p_1,p_2$ in this triad, write $l=|p|^2$ and $\sigma=|p_1|^2+|p_2|^2$ at the centers. The three values of $l$ are $1,1,3$, and $l+\sigma=5$. For instance the threshold for output $a$ is slightly below $3$, and the backward rule applies there. Either rule gives exactly the same coefficient for the exponential of rate $l+\sigma$ after pairing with the linear output, namely $-1/(\sigma-l)$ times the spatial pairing. The other possible exponential has rate $2l$ and is annihilated at the centers by $P$. To see this, the forward integral before pairing is $(e^{-lt}-e^{-\sigma t})/(\sigma-l)$, and the backward integral is $-e^{-\sigma t}/(\sigma-l)$. None of the denominators vanish on the small contributing supports.

Ignoring the common positive Fourier constant, the spatial pairings at the positive centers, including both input orders, are

$$
\Re\left[\overline{V_p}\cdot(-i)\mathbb P(p)
\big(V_{p_1}(p\cdot V_{p_2})+V_{p_2}(p\cdot V_{p_1})\big)\right]
=1,\ 0,\ -1
$$

for $a,b,c$ respectively. Indeed the inputs for $a$ are $c,-b$ and those for $c$ are $a,b$. At $b$ both input polarizations are vertical. Reflection gives the same real values. Scaling the two independent packet variables by $\delta$ gives volume $\delta^6$ and amplitude $\delta^{-9/2}$. The common integral is $\int\phi(x)\phi(y)\phi(x+y)\,dx\,dy>0$. By dominated convergence the limit of the second coefficient in (15) divided by $\delta^{3/2}$ is a positive constant times

$$
-e^{-5}P(5)\left(\frac13+\frac{-1}{-1}\right)<0.
$$

The homogeneous exponential term tends to zero in this limit even if the choice of integral changes, since its coefficient is bounded and its polynomial factor tends to zero. Taking $\delta=\epsilon^3$ gives a negative term of order $\epsilon^{11/2}$, strictly larger in magnitude than the other terms.

### One solution with infinitely many failures

Choose $R_1$ sufficiently large and $R_{j+1}=R_j^{100}$. Put

$$
b_j=R_j^{-1/10},\qquad \epsilon_j=b_jR_j^{-1/2},\qquad
\delta_j=\epsilon_j^3,\qquad
h(x)=\sum_{j\ge1}b_j R_j^{-3/2}v_{\delta_j}(x/R_j).
$$

This is arbitrarily small in $H^4$ as $R_1$ increases. Use $u=U(h,\cdot)$ and rescale to $w_j(t,x)=b_j^{-1}R_j^{3/2}u(R_j^2t,R_jx)$. Its nonlinear coefficient is $\epsilon_j$. By homogeneity of all the decisions and integrals in (5), the trees using only leaves from packet family $j$ give exactly the evolution in (15) with parameters $\epsilon_j,\delta_j$.

We check that all other terms at time one are $o(\epsilon_j^6)$ in any one prescribed Sobolev order $K$, say $K=16$. The estimates here use the original Fourier variables. Multiplying (8) by $(1+R_j|\xi|)^K$ at time $R_j^2$ costs at most $C_K n^K$ while retaining half the exponential, by (6). The change of spatial variables with $L^2$ normalization then costs just $b_j^{-1}$. Terms with at least one leaf from later families cost at most

$$
C_K b_j^{-1}\sum_{i>j} b_i
$$

by multilinearity of the convergent envelope estimates, since each original input family has $H^1$ norm $O(b_i)$. This is $o(\epsilon_j^6)$.

For an earlier leaf, the root satisfies $a^2\ge (7/8)^n/(4R_{j-1}^2)$ by following that leaf through its ancestors. For $n\le\log R_j$ the retained exponential is bounded by $\exp(-c R_j^{3/2})$ for large $j$, using $R_{j-1}=R_j^{1/100}$. For $n>\log R_j$ use the geometric tail alone. By increasing $R_1$, the bound after summing trees of degree $n$ and before multiplying by $b_j^{-1}$ is at most $C_K n^K e^{-10n}$, by (4), (8) and the tree count. Both errors are $o(\epsilon_j^6)$ after rescaling.

The energy derivatives at time one through order four are locally Lipschitz functions of the state in $H^{16}$ on bounded sets uniformly for nonlinear coefficient at most one. This follows by the equation and Sobolev multiplication, losing at most two spatial derivatives at each step. Hence (15) retains its strict sign for $w_j$. Undoing the scaling multiplies the energy by a positive constant and replaces the operator by $P(-R_j^2\partial_t)$ at $T=R_j^2$. This proves (14).
