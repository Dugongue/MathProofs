# A weighted Fourier obstruction for partial-swap corrections

This note asks how much compression is compatible with a small sum of correction costs in the planar crossing-wire construction of [Labib and Russo, §3](https://arxiv.org/pdf/2612.22763). The estimate below is elementary and independent of the planar comparison theorem. Its application concerns one proof strategy. It gives no upper bound on stabilizer rank. No claim of priority is made.

## 1. Weighted uncertainty on a binary cube

Let $G=\mathbb F_2^k$. Write $\chi_a(d)=(-1)^{a\cdot d}$ and $\widehat f(a)=2^{-k}\sum_{d\in G}f(d)\chi_a(d)$. Let $f:G\to\mathbb C$ satisfy $f(0)=1$ and let $s$ be the size of its Fourier support. Given $0\le t_i\le1$, set $w(d)=\prod_{i:d_i=1}t_i$, with $w(0)=1$.

**Proposition 1.** The following two bounds hold.

$$
 s\sum_{d\in G}|f(d)|w(d)\ \ge\ \prod_i(1+t_i),
 \qquad
 s\sum_{d:f(d)\ne0}w(d)\ \ge\ \prod_i(1+t_i).
$$

**Proof.** Form a random coordinate subspace $H$ by independently retaining coordinate $i$ with probability $t_i$ and setting all omitted coordinates to zero. Then $\Pr(d\in H)=w(d)$ and $\mathbb E|H|=\prod_i(1+t_i)$.

For each realization, $f|_H$ has at most $s$ Fourier coefficients different from zero, since restricting a character gives another character. Each coefficient has modulus at most $|H|^{-1}\sum_{d\in H}|f(d)|$. Their sum is $f(0)=1$, so the first claimed inequality follows on taking expectations.

For the second, put $m=|\operatorname{supp} f\cap H|$ and $B=\sum_{d\in H}|f(d)|^2>0$. Cauchy–Schwarz bounds each squared Fourier coefficient on $H$ by $mB/|H|^2$. Parseval gives $B/|H|\le smB/|H|^2$, hence $sm\ge |H|$. Take expectations again. $\square$

The second estimate matters for spectral prices because rescaling a nonzero summand by an arbitrarily small coefficient still costs the full price. The first estimate alone would not control large coefficients.

**Matrix variant.** Suppose $f$ takes values in complex $m\times m$ matrices, $f(0)=I_m$, and $s_*=\sum_a\operatorname{rank}\widehat f(a)$, with Fourier transform applied entrywise. Then

$$
 s_*\sum_d \|f(d)\|_{\rm op}\,w(d)\ \ge\ m\prod_i(1+t_i).
$$

Indeed restriction groups Fourier coefficients by addition, so the sum of their ranks does not increase. Each restricted coefficient has operator norm at most $|H|^{-1}\sum_{d\in H}\|f(d)\|_{\rm op}$. Sum the inequalities $|\operatorname{tr} A|\le \operatorname{rank}(A)\|A\|_{\rm op}$ over the restricted coefficients and use $\operatorname{tr} f(0)=m$. Expectation proves the formula.

## 2. A sharp asymptotic threshold

For constant $t_i=t\in(0,1]$, put

$$
 C(t)=1-\log_2(1+t),\qquad
 r(f)=k-\log_2 s,\qquad
 E_t(f)=\sum_{d\ne0:f(d)\ne0} t^{\operatorname{wt}(d)}.
$$

Here $\operatorname{wt}$ counts ones. Proposition 1 gives

$$
 E_t(f)\ge 2^{r(f)-kC(t)}-1.
$$

Thus a correction sum bounded by $2^{o(k)}$ forces $\limsup r(f)/k\le C(t)$. In fact if $r(f)\ge kC(t)+1$, then $E_t(f)\ge1$ already at finite length.

For the converse take $0\le \rho<C(t)$, $r=\lfloor\rho k\rfloor$, and a uniformly random binary linear map $A : \mathbb F_2^r\to G$. For each nonzero $v$, $Av$ is uniform. Consequently

$$
 \mathbb E\sum_{v\ne0}t^{\operatorname{wt}(Av)}
 =(2^r-1)((1+t)/2)^k \le 2^{-k(C(t)-\rho)}.
$$

A realization at or below its mean is injective because a nonzero kernel element would contribute one. For $D=\operatorname{im} A$, choose $f=1_D\chi_a$ with arbitrary $a$. Character orthogonality gives Fourier support $a+D^\perp$ of size $2^{k-r}$. Thus $r(f)=r$ and $E_t(f)$ tends to zero exponentially. This direction is an instance of the random-code argument in [Labib and Russo](https://arxiv.org/pdf/2612.22763). Together the two directions identify the supremal rate for vanishing correction sum, even allowing arbitrary complex masks. At $t=1$ the zero rate is attained by the indicator of the origin.

## 3. How this constrains the geometric argument

Let $S_d$ swap the two qubits in pair $i$ whenever $d_i=1$, and form $P_f=\sum_d f(d)S_d$. These commuting involutions have a common eigenbasis consisting of products of Bell states. On the sector with joint signs $(-1)^{a_i}$, the eigenvalue is $2^k\widehat f(a)$. Hence $s$ counts surviving sign patterns. Since $S_0=I$, rearranging gives

$$
 I=P_f-\sum_{d\ne0}f(d)S_d .
$$

In a planar layout where swapping a pair saves $\Delta>0$ in logarithmic cost and the outer width is $W$, the normalized termwise spectral sum for the second term is precisely $E_t(f)$ with $t=2^{-\Delta/W}$. For example, [Labib's earlier rectangle, Figure 1](https://hexagonmath.org/pdf/2612.01650v1) gives $\Delta=4/5,\ W=14/5$, hence $t=2^{-2/7}$. The threshold applies to the sum of the separate costs. It does not exclude cancellation after grouping summands, or remove the additional geometric comparison losses in the later paper.

The dimension of the surviving subspace is

$$
 \operatorname{rank} P_f
 =\sum_{a : \widehat f(a)\ne0}3^{k-\operatorname{wt}(a)},
$$

because the symmetric and antisymmetric spaces of a qubit pair have dimensions three and one. In particular, Fourier support and matrix rank cannot be interchanged in the general bound. For one pair, $I+S_1$ and $I-S_1$ each retain one sign pattern, yet their ranks are three and one.

For a signed subspace mask $f=1_D\chi_a$ with $\dim D=r$, the nonzero eigenvalues all equal $2^r$. Since $\operatorname{tr}S_d=4^k2^{-\operatorname{wt}(d)}$, taking traces proves

$$
 \left|\frac{\operatorname{rank}P_f}{2^{2k-r}}-1\right|
 \le E_{1/2}(f)\le E_t(f)\quad(t\ge1/2).
$$

Thus in this regime, when the correction sum tends to zero, the compression in bits of the actual sector dimension is $r+o(1)$. For these scaled projectors the threshold also controls dimension savings. Proving an analogous conclusion for arbitrary masks would require a separate argument.
