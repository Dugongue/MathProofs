# From vanishing distortion to exact recovery with tensor lattice side information

Let $L$ have rank $n$ and log normalized Harder–Narasimhan block covolumes of mean $\mu$ and positive standard deviation $\sigma$, counted with rank multiplicity. Use the Hilbert tensor lattice $D=L^{\otimes m}$, of rank $N=n^m$. Write $a_i$ for its log normalized block covolumes, again with rank multiplicity. Fix $z\in\mathbb R$ and set

$$
a=m\mu+\sigma\sqrt m\,z,\qquad t=e^a,\qquad g_i=a_i-a .
$$

The encoder sees a standard Gaussian source $X$ in dimension $N$. The decoder observes its class

$$
Y=\frac{X}{\sqrt{2\pi}\,t}\pmod{D^*}
$$

in addition to a finite message from the encoder. Use natural logarithms. This exact observation leaves countably many possible sources.

## 1. Statement

Fix $0<w\le\infty$, $d>0$ and any real $R$. Define

$$
b=\sigma\sqrt m\,w,\qquad
B_m=\frac1N\sum_i\min\{(g_i)_+,b\},\qquad
\beta=1-\Phi(z),\qquad \gamma=1-\Phi(z+w),
$$

where $\Phi$ is the standard Gaussian distribution function. When $w=\infty$ take $b=\infty$ and $\gamma=0$. Let $p_m$ be the optimal success probability over measurable codes with at most $\lfloor\exp(N(B_m+R))\rfloor$ messages, where success means

$$
\|X-\widehat X\|^2\le Nd e^{-2b}.
$$

Thus at $w=\infty$ success requires **exact equality of real vectors**. The message budget is positive for all sufficiently large $m$, as $B_m$ diverges. Put

$$
R_*=\tfrac12\big[\beta-\gamma(1+\log(d/\gamma))\big],
\qquad A=\exp(2(R-R_*)/\beta),\qquad J(u)=(u-1-\log u)/2,
$$

with the term involving $\gamma$ interpreted as zero at $\gamma=0$.

**Theorem.** The limits at the scale of ambient dimension are

$$
\begin{aligned}
\lim_{m\to\infty}-N^{-1}\log p_m
&=\begin{cases}\beta J(A)&A<1,\\0&A\ge1,\end{cases}\\
\lim_{m\to\infty}-N^{-1}\log(1-p_m)
&=\begin{cases}0&A\le1,\\\beta J(A)&A>1.\end{cases}
\end{aligned}
$$

In particular the lossless threshold is $N^{-1}\sum_i(g_i)_++\beta/2$ up to $o(1)$ nats per coordinate. At the opposite endpoint $w=0$, interpreting $B_m=0$ and taking $R>0$, the same formulas recover [the fixed-distortion coding theorem](TensorCoding.md). Between the two endpoints the threshold depends on **two** distinct Gaussian tails, at the observation scale and at the target precision.

For clarity, for a standard normal random variable $G$ the leading rate satisfies

$$
\frac{B_m}{\sigma\sqrt m}\longrightarrow
\mathbb E\min\{(G-z)_+,w\}>0
$$

by the tensor filtration theorem, the central limit theorem and uniform integrability from the bounded second moments of standardized sums. The exact finite sum $B_m$ in the theorem retains the order-one correction to this leading term.

## 2. Counting compatible vectors uniformly over observations

We recall the inputs from [the tensor theta estimate](TensorTheta.md), based on the [Chen–Yuan tensor filtration theorem](https://arxiv.org/abs/2611.28474), the [Letwin–Reis–Rothvoss logarithmic Sobolev bound](https://arxiv.org/abs/2610.29238) and their [stable covering result](https://hexagonmath.org/2612.01564v1). The empirical law of the $a_i$ is the $m$-fold convolution of the law for $L$. In particular every unit interval contains $O_L(N/\sqrt m)$ scales and the rank fractions above $a$ and $a+b$ tend to $\beta$ and $\gamma$, using Berry–Esseen.

Use any consecutive segment of the filtration of $D$, taken as a primitive subquotient $E$ with the orthogonal metric. Let $c$ be a real number and let $l_c$ count the indices in this segment with $g_i\ge c$. For fixed $h>0$, or $h$ in a fixed compact subinterval of $(0,\infty)$, we have

$$
\log\Theta_{te^c E^*}(h)
=\sum_{i\text{ in segment}}(g_i-c)_++l_c\log h+o(N).
\tag{1}
$$

Indeed the log block scales of the lattice on the left are $c-g_i$ by the reversed dual filtration. The local theta estimate gives $\sum_i(g_i-c+\log h)_+$ with error $O(N/\sqrt m)$ by summation over unit intervals. Replacing the threshold $c-\log h$ by $c$ in the set contributing the linear terms costs $O(N/\sqrt m)$ as well.

For any translate of $\sqrt{2\pi}\,tE^*$ the number of points in a ball of radius $\sqrt{Nu}\,e^{-c}$, with arbitrary center, is bounded by

$$
\exp(Nu/(2h^2))\,\Theta_{te^c E^*}(h).
\tag{2}
$$

This follows by majorizing the indicator by a Gaussian and maximizing the translated Gaussian sum at zero by Poisson summation. Throughout the proof $(1)$ and $(2)$ are used with fixed positive $u$ or values in a compact positive range.

Let $U$ comprise the initial blocks with $g_i<0$, and let $S=D/U$, of rank $k$. Write $X=X_1+V$ for the associated orthogonal decomposition. Given $X_1$, the observation is equivalent to $V$ modulo $\sqrt{2\pi}\,tS^*$ in source units. Projection of the original observation determines $X_1$ modulo $\sqrt{2\pi}\,tU^*$. These follow from primitive lattice duality. In particular $X_1$ in a fixed ball of radius $C\sqrt N$ can be recovered exactly with $o(N)$ extra nats. Indeed (1) for $U$ with $c=0$ is $o(N)$ for each fixed $h$. Use (2) and then send $h$ to infinity after taking the upper limit of normalized log counts. The encoder can enumerate compatible points and send an index. All such indices can be defined measurably by using half-open fundamental parallelepipeds and a fixed enumeration of the lattice.

## 3. Converse

Put $C_m=\sum_i(g_i)_+$ and $C'_m=\sum_i(g_i-b)_+$, with $C'_m=0$ for $b=\infty$. Thus $NB_m=C_m-C'_m$. Give the decoder $X_1$ for free and fix its value. The Gaussian $V$ is independent of this value. For $b<\infty$ let $l$ be the rank of the blocks with $g_i\ge b$. By (1) and (2) for $S$, $c=b$, $u=d$ and $h=\sqrt{Nd/l}$, a single reproduction value can succeed on at most

$$
\exp\!\left(C'_m+\tfrac l2(1+\log(Nd/l))+o(N)\right)
$$

points in any observation fiber. For $b=\infty$ use the bound one, with $l=0$ and the whole term involving $l$ interpreted as zero.

The fundamental volume of $\sqrt{2\pi}\,tS^*$ is $(2\pi)^{k/2}e^{-C_m}$. On $\|V\|^2\ge k\alpha$, with $\alpha>0$, the Gaussian density is at most $(2\pi)^{-k/2}e^{-k\alpha/2}$. Integrate over a fundamental domain, summing the density on each translate and using the count per message just obtained. After averaging over $X_1$ this gives

$$
\Pr(\text{success},\ \|V\|^2\ge k\alpha)
\le\exp\!\left(NR+\tfrac l2(1+\log(Nd/l))-k\alpha/2+o(N)\right).
\tag{3}
$$

The limiting log bound per $k$ equals

$$
\tfrac12(1-\alpha+\log A)=-J(\alpha)+\tfrac12\log(A/\alpha).
$$

The squared norm of a standard $k$-dimensional Gaussian divided by $k$ has upper- and lower-tail exponents $J(\alpha)$ on their respective sides of one. This follows by the Gaussian moment generating function and tilting the variance to just beyond the threshold. For $A<1$ take $\alpha=A$ in (3) and add the lower-tail probability. For $A\ge1$ take any $\alpha>A$. The right side of (3) is exponentially smaller than the upper tail, so the failure exponent per $N$ is at most $\beta J(\alpha)$. Let $\alpha\downarrow A$.

## 4. Covering a typical ball at the target resolution

We construct codes succeeding throughout

$$
\|X_1\|\le C\sqrt N,\qquad \|V\|^2\le k\alpha
\tag{4}
$$

for each fixed $0<\alpha<A$ and fixed $C$. Section 2 handles $X_1$. At $w=\infty$ transmit the index of $V$ in the compatible list in (4). Applying (1) and (2) with $E=S,c=0,u=k\alpha/N,h=\sqrt\alpha$ bounds its log size by

$$
C_m+\tfrac k2(1+\log\alpha)+o(N),
$$

which fits the budget with strict slack since $\alpha<A$.

Now take finite $w>0$. Split the quotient $S$ into its initial member $E$ with $0\le g_i<b$ and remaining quotient with $g_i\ge b$. Write $V=V_0+V_1$ in these orthogonal coordinates of ranks $p=k-l$ and $l$. Both rank fractions have positive limits. Given $X_1$ the observation determines $V_0$ modulo $\sqrt{2\pi}\,t E^*$.

Partition the range $0\le\|V_0\|^2/N\le k\alpha/N$ into a fixed number of equal intervals $[u_-,u_+]$ of length at most a small constant $\tau$. Use a fixed rule on overlaps. Send the interval and an exact index for $V_0$ inside its compatible ball of squared radius $Nu_+$. By (1) and (2) at $h=\sqrt{Nu_+/p}$ the log count is at most

$$
\sum_{0\le g_i<b}g_i+\frac p2(1+\log(Nu_+/p))+o(N).
\tag{5}
$$

For $V_1$ cover the whole ball of radius $Q=\sqrt{k\alpha-Nu_-}$ in dimension $l$ by balls of radius $\delta=\sqrt{Nd}\,e^{-b}$. The log number needed is at most

$$
l\log(Q/\delta)+o(N).
\tag{6}
$$

Indeed take a Euclidean $\delta/N$-net of the large ball of size $J_0\le(1+2NQ/\delta)^l$. A uniform random center in the ball of radius $Q+\delta$ covers each fixed net point with radius $(1-1/N)\delta$ with probability $p_0=((1-1/N)\delta/(Q+\delta))^l$. Taking $\lceil(1+\log J_0)/p_0\rceil$ independent centers leaves positive probability of covering the net, hence of covering the large ball with radius $\delta$. Since $Q/\sqrt N$ is bounded away from zero in each fixed interval, $\delta/Q\to0$ and $\log(1+\log J_0)=o(N)$, proving (6).

Add (5) and (6). The first sum in (5) plus $lb$ is $NB_m$. By concavity of the logarithm,

$$
p\log(Nu_+/p)+l\log((k\alpha-Nu_-)/l)
\le k\log(\alpha+N\tau/k).
$$

Hence the total log count including the first component and all interval labels is bounded by

$$
NB_m+\frac k2\big(1+\log(\alpha+N\tau/k)\big)
-\frac l2(1+\log(Nd/l))+o(N).
$$

For $\tau$ sufficiently small this is less than $N(B_m+R)$ by a positive multiple of $N$, since $\alpha<A$. A single overflow symbol fits as well. Thus (4) is covered at the required rate.

For $A\le1$ take $\alpha\uparrow A$ and use independence of the components in (4), with $C$ large. For $A>1$ take $1<\alpha<A$ and choose $C$ large enough that the overflow probability of $X_1$ has exponent greater than $\beta J(\alpha)$ per $N$. Let $\alpha\uparrow A$. Combining these bounds with Section 3 proves the theorem, including the boundary case.

## 5. The lossless entropy check

The posterior entropy in the lossless case is the expected discrete entropy of the conditional distribution on each countable fiber. Let $p_t$ denote the density of $Y$ relative to Haar probability. The posterior mass at the realized source is

$$
\frac{t^N e^{-\|X\|^2/2}}{(\det D)\,p_t(Y)}.
$$

Its expected negative logarithm divided by $N$ is $1/2+m\mu-a+N^{-1}\int p_t\log p_t$. By the [flat torus entropy estimate](TensorModulo.md), the last term equals $N^{-1}\sum_i(-g_i)_+-(1-\beta)/2+O_L(m^{-1/2})$. Since $\sum_i g_i=N(m\mu-a)$ this is precisely $C_m/N+\beta/2+O_L(m^{-1/2})$ for the normalized posterior entropy. Thus the exact-recovery threshold agrees with the entropy calculation.
