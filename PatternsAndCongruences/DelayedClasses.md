# Natural density for delayed congruences with few compatible gcd values

Let $C_i$ be the class $b_i\bmod q_i$, for positive moduli with $q_i\to\infty$. At a positive integer $n$ use only classes with $q_i\le n$. Write $A$ for the integers hit by at least one such class. Regard each $C_i$ also as a clopen subset of the profinite integers $Z=\widehat{\mathbb Z}$ with Haar probability $\mu$. Put $U=\bigcup_i C_i$.

**Theorem.** Suppose there is a fixed $H$ such that for every $i$, the set

$$
\left\{\gcd(q_j,q_i) : j<i,\ C_j\cap C_i\ne\varnothing\right\}
$$

has at most $H$ elements. Then $A$ has natural density $\mu(U)$. In particular the survivors have both natural and logarithmic density $1-\mu(U)$.

The order can be chosen freely. The test for intersection is $b_j\equiv b_i\bmod\gcd(q_j,q_i)$. The hypothesis counts distinct values, with no restriction on their sizes, numbers of prime factors or multiplicities. Several classes per modulus are allowed. For example, take families $q_{r,p}=d_r p$ where the $d_r$ are pairwise coprime, each prime $p$ occurs just once and none divides any $d_r$. The only possible values for a given class are $1$ and $d_r$. The $d_r$ may have arbitrarily many distinct prime factors and each family may have divergent reciprocal sum. Indeed one can partition the primes into countably many sets of divergent reciprocal sum by distributing successive finite blocks of reciprocal mass at least one, reserving one set for the $d_r$.

This gives a sufficient condition for [Erdős problem 25](https://www.erdosproblems.com/25). The unrestricted one-class question remains outside its scope.

## Proof

Each finite initial union has its periodic density even with the delays. Hence the lower density is at least $\mu(U)$. If the upper density exceeds $\mu(U)$, there exist $\alpha>0$ and integers $X=X_l$ increasing to infinity such that at least $\alpha X$ elements of $A\cap[1,X]$ avoid the first $l$ **full** classes. Indeed, for each fixed $l$ their full union has density at most $\mu(U)$.

Assign each of these integers to a single witnessing index $i>l$. Denote the assigned sets by $S_i$ and put $c_i=|S_i|/X$. Consider the density

$$
f_X=\sum_i c_i q_i\,\mathbf 1_{C_i}
$$

on $Z$. This spreads each assigned mass uniformly over its full class.

### A uniform second moment

In any given class modulo $d$, there are at most $\lfloor X/d\rfloor$ integers in $[d,X]$. Thus $q_i c_i\le1$. For fixed $i$ and any one value $d$ in the hypothesis, all integers assigned to the corresponding earlier indices are at least $d$ and congruent to $b_i$ modulo $d$. Their sets are disjoint, so their total weight is at most $1/d$. The Chinese remainder theorem now gives

$$
\int f_X^2\,d\mu
=\sum_i q_i c_i^2+
2\sum_i c_i\sum_{\substack{j<i\\ C_i\cap C_j\ne\varnothing}}
c_j\gcd(q_i,q_j)
\le (1+2H)\sum_i c_i\le 1+2H.
$$

The same bound holds after restricting the sum defining $f_X$ to any subset of indices.

### Remembering the modulus

Let $T$ be the compact metrizable space of supernatural numbers, the product over primes of $\{0,1,2,\ldots,\infty\}$ with each factor the one-point compactification of the nonnegative integers. An ordinary positive integer is represented by its prime exponents. For fixed finite $m$, the map $D\mapsto\gcd(m,D)$ is locally constant. These maps give a countable clopen basis by taking finite intersections of their level sets.

On $Z\times T$ form two measures

$$
\nu_X=\frac1X\sum_i\sum_{n\in S_i}\delta_{(n,q_i)},
\qquad
\eta_X=\sum_i c_i(q_i\mathbf 1_{C_i}\mu)\otimes\delta_{q_i}.
$$

Pass to simultaneous weak limits $\nu,\eta$ along a subsequence. They have identical second marginals and mass at least $\alpha$. The first marginal of $\nu$ is dominated by $\mu$ by equidistribution of $[1,X]$ on every fixed residue partition. It is concentrated on $F=Z\setminus U$, since the samples eventually avoid each fixed clopen class.

For any basic clopen $V\subseteq T$, including $T$ itself, put $U_V=\bigcup_{q_i\in V}C_i$. Then

$$
\eta((Z\setminus U_V)\times V)=0.
$$

Indeed the measures $\eta_X(\,\cdot\,\times V)$ have uniformly bounded $L^2$ densities vanishing off $U_V$. Their weak limit has the same vanishing property by weak compactness in $L^2$ and identification against continuous test functions. In particular $\eta(F\times T)=0$.

### Why only ordinary moduli survive in the limit

For $\eta$-almost every $(y,D)$, every basic neighborhood of $D$ contains some $q_j$ with $y\in C_j$, by the preceding countable collection of assertions. Also take $(y,D)$ in the support of $\eta$. We claim that

$$
\left|\left\{\gcd(q_j,D) : y\in C_j\right\}\right|\le H.
$$

Otherwise choose $H+1$ witnessing indices. Intersect their classes to obtain a clopen neighborhood of $y$, and fix the corresponding $H+1$ gcd values in a clopen neighborhood of $D$. The resulting rectangle has positive limiting mass, hence positive $\eta_X$ mass for large $l$. Some contributing class $C_i$ therefore meets every witness class, has the prescribed gcd values, and has index $i>l$ larger than all the witnesses. This contradicts the hypothesis.

If $D$ were not an ordinary integer, it would have arbitrarily large finite divisors $m$. The neighborhood $m\mid D'$ of $D$ supplies a $q_j$ divisible by $m$ with $y\in C_j$. This contradicts the claim. Thus both measures are concentrated on ordinary second coordinates.

### Recovering the distribution on each finite fiber

For a function $h$ on $Z$ depending only on reduction modulo $m$, let $P_d h(z)$ denote its uniform average over the class of $z$ modulo $d$. For finite $d$, this equals $P_{\gcd(m,d)}h(z)$ by the Chinese remainder theorem. For any continuous $w$ on $T$ we have

$$
\int w(D)h(y)\,d\eta_X(y,D)
=\int w(D)P_{\gcd(m,D)}h(z)\,d\nu_X(z,D).
$$

Both integrands are continuous. The identity passes to the limits and then to $w=\mathbf 1_{\{d\}}$ for every ordinary $d$ by decreasing clopen neighborhoods. Hence on that fiber the first projection of $\eta$ is obtained from that of $\nu$ by spreading the mass of every residue modulo $d$ uniformly over the residue. This follows on every cylinder and therefore on all Borel sets.

Some ordinary $d$ and some class $R$ modulo $d$ have $\nu(R\times\{d\})>0$ by countability. Domination and concentration give $\mu(F\cap R)>0$. The uniform spreading formula then gives

$$
\eta(F\times\{d\})\ge d\,\mu(F\cap R)\nu(R\times\{d\})>0,
$$

contradicting $\eta(F\times T)=0$. This proves the theorem. Logarithmic density follows by partial summation.
