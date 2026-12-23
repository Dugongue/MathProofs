# Singular scale profiles for odd-order Sidon sets

Let $b=2h+1$ with $h\ge1$. A set $A$ of positive integers is $B_b$ if every sum of $b$ elements determines its unordered multiset of summands, with repetitions allowed. Write $A(x)=|A\cap[1,x]|$. We prove a scale concentration theorem and a sufficient condition for zero lower growth. For $b=3$ this addresses the possibility of oscillation in [Erdős problem 41](https://www.erdosproblems.com/41). The unrestricted lower-limit question remains open here.

## Statement

At dyadic scale $j\ge1$ put

$$
\mu_j=2^{-j/b}\sum_{a\in A,\ a\le2^j}\delta_{a/2^j},\qquad \nu_j=\mu_j^{*h}.
$$

The star means additive convolution. On $[0,h]$ let $\mathcal D_m$ consist of the $h2^m$ intervals of length $2^{-m}$, closed on the right, including zero in the first bin. For any finite measure $\nu$ there put

$$
L_m(\nu,K)=\sum_{I\in\mathcal D_m}\min\{\nu(I),K2^{-m}\}.
$$

**Theorem.** For every fixed $K,\delta>0$,

$$
\lim_{m\to\infty}d^*\{j:L_m(\nu_j,K)\ge\delta\}=0,
$$

where $d^*$ is upper Banach density in the integer **scale index**. In particular, given $\epsilon>0$, for sufficiently fine fixed resolution, outside a set of scales of upper Banach density less than $\epsilon$, fewer than $\epsilon 2^m$ bins carry all but $\epsilon$ of the total mass of $\nu_j$. Indeed choose $K$ greater than a uniform mass bound divided by $\epsilon$ and use the bins exceeding $K2^{-m}$.

**Sufficient condition.** Suppose for some $C,\eta>0$ and arbitrarily large $m$, a set of scales of upper Banach density at least $\eta$ has the following property. At least a fraction $\eta$ of the ordered $h$-tuples from the prefix have their rescaled sum in bins holding at most $C2^{-m}A(2^j)^h$ such tuples each. Then

$$
\liminf_{x\to\infty}A(x)x^{-1/b}=0.
$$

Otherwise $\|\nu_j\|$ is bounded below for large $j$, and $K=C\sup_j\|\nu_j\|$ contradicts the theorem. In particular for $b=3$ this applies when a fixed fraction of the individual points remains diffuse at the indicated scales, without requiring convergence of the normalized count.

## Limits of scale distributions

An interval of length $H$ contains $O_b((1+H)^{1/b})$ elements of $A$ by counting all unordered $b$-sums inside it. Thus the measures $\mu_j$ have bounded mass and every limit as $j\to\infty$ is atomless, by the corresponding interval bound after rescaling.

Take any weak limit $P$ of empirical distributions of the $\mu_j$ on consecutive intervals of indices of lengths tending to infinity. Such subsequential limits exist by compactness on the bounded space of measures on $[0,1]$. They are supported on limiting profiles, and hence on atomless measures. Define $T\mu(E)=2^{1/b}\mu(E/2)$ for $E\subseteq[0,1]$. Since $T\mu_j=\mu_{j-1}$ and the map is continuous at measures with no atom at $1/2$, shifting the averaging interval by one gives invariance of $P$.

Fix $s\ge1$, put $J=(2^{-s},1]$, $Z=[0,2^{-s-1}]$ and write $\sigma=(\mu|_J)^{*h}$. For $\ell\ge1$ let

$$
F_\ell(\mu)=2^\ell\iiint\mathbf{1}_{\{|x-y+z|\le2^{-\ell}\}}\,
d\sigma(x)d\sigma(y)d(\mu|_Z)(z).
$$

For fixed $\ell$ this is bounded on the profile space and continuous at atomless measures. The boundary hyperplanes have product measure zero by fixing all but one coordinate.

## A packing inequality across scales

For fixed $L$, the sum $\sum_{\ell=1}^L F_\ell(\mu_{n+\ell})$ is $2^{-n}$ times the number of ordered tuples satisfying

$$
|a_1+\cdots+a_h-b_1-\cdots-b_h+c|\le2^n,
$$

with the $a_i,b_i$ in $2^{n+\ell}J$ and $c$ in $2^{n+\ell}Z$, all from $A$, counted over these windows. The normalizing factor follows from $2h+1=b$. Tuples having any $a_i=b_j$ contribute $O_{b,L}(2^{-n/b})$ after normalization, by losing a free choice of one entry. Also $c$ cannot equal a negative summand.

For the rest a signed integer value determines the positive and negative multisets separately. Indeed equating two values gives equality of two $b$-sums, so the signed multiplicity functions coincide. Their positive and negative parts recover the multisets because there is no cancellation. The smallest positive summand identifies $c$. There are at most $(h!)^2$ orderings and at most $s$ choices of window, since any one fixed large entry belongs to at most $s$ intervals $2^{n+\ell}J$. There are only $2^{n+1}+1$ possible signed integers. Average over the intervals defining $P$, shifting indices by each fixed $\ell$. The result is

$$
\sum_{\ell=1}^{L}\int F_\ell\,dP\le 2s(h!)^2.
$$

Thus almost surely $\sum_{\ell\ge1}F_\ell(\mu)<\infty$, simultaneously for all integer $s$.

## Singularity and the critical exponent

Almost every profile with $\mu(J)>0$ has $\mu([0,t])>0$ for every $t>0$. Indeed Poincaré recurrence gives arbitrarily large $r$ with $(T^r\mu)(J)>0$. If $\sigma$ had any nonzero absolutely continuous part, it would dominate $f\,dx$ for some bounded nonnegative nonzero $f$ of compact support. The continuous autocorrelation $\int f(x)f(x+t)\,dx$ is positive near zero. Integrating over the interval of radius $2^{-\ell}$ centered at $-z$ for sufficiently small $z\ge0$ gives

$$
F_\ell(\mu)\ge c_0\mu([0,t_0])>0
$$

for fixed $c_0,t_0>0$ and all sufficiently large $\ell$, a contradiction. Hence $\sigma$ is singular almost surely. Taking the increasing union over $s$ and using atomlessness at zero proves that $\mu^{*h}$ is singular almost surely.

There is also a restriction in the opposite direction. If $A(x)\ge c x^{1/b}$ eventually for some $c>0$, every limiting profile satisfies $\mu([0,t])\ge c t^{1/b}$ for $0<t\le1$ by weak convergence on closed intervals. Restrict $z$ to $[0,2^{-\ell-1}]$ and $|x-y|$ to at most $2^{-\ell-1}$ in the definition of $F_\ell$, for $\ell\ge s$. Summability gives

$$
\sum_{\ell\ge s}2^{\ell(1-1/b)}
(\sigma\otimes\sigma)\{|x-y|\le 2^{-\ell-1}\}<\infty.
$$

By summing the geometric weights for each distance this is finiteness of the energy with kernel $|x-y|^{-(1-1/b)}$ on every such truncated convolution, almost surely. In particular the $B_3$ case forces singular profiles with finite $2/3$-energy away from zero.

## Uniformity over intervals of scales

For a singular measure $\nu$, the dyadic differentiation theorem and dominated convergence give $L_m(\nu,K)\to0$. Indeed it is the integral of the dyadic average density clipped at $K$. Clipped mass decreases under refinement. If the theorem failed, there would be resolutions $m_i\to\infty$ and intervals of scales of lengths tending to infinity on which a fixed positive proportion had clipped mass at least $\delta$. Pass to an empirical limit $P$. At each fixed coarser resolution the expected clipped mass is bounded below by that proportion times $\delta$, by continuity at atomless profiles and monotonicity. This contradicts almost-sure singularity and dominated convergence.

## Context

For the regular-growth obstruction in order three see [Helm (1996)](https://doi.org/10.1006/jnth.1996.0069). For examples with a positive upper limit and zero lower limit see [Wang and Yang](https://arxiv.org/abs/2611.01871). The argument above controls distributions of scales, so it permits exceptional sparse scales.
