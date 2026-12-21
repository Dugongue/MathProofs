# Polynomial size is sometimes necessary for a returned auxiliary

The [polynomial upper bound](PolynomialAuxiliary.md) for tensor powers has a converse at the level of growth type. For each integer $d\ge3$ there are fixed finite probability lists $p,q$ with first unequal information moment of order $d$ such that for every $K>0$,

$$
 1-B_{n,N}\le K n^{2-d}
 \quad\Longrightarrow\quad
 N\ge c_{p,q,K}\,n^{(d-2)/2}
$$

for all sufficiently large $n$. Thus a polynomial size can attain the optimal limiting constant, while no subpolynomial size can attain even the optimal power of the loss for these examples. We do not identify the least polynomial exponent.

The mechanism is a difference of information values modulo a fixed period. One law occupies one residue, while the other becomes spread over small arcs. The same auxiliary must appear on both sides.

## Prescribing moments and residues together

Take $k>d-2$ and a list of $d+k+2$ distinct entries proportional to consecutive powers of $1/2$. Normalize it as $p$, so all information values agree modulo $a=\log 2$. Vary the last $k+1$ entries freely near their initial values. Use the first $d+1$ entries to prescribe the moments of orders zero through $d$, where the zeroth moment is total mass. The Jacobian in these entries is invertible. Its rows evaluate the monic polynomials $1$ and $X^j-jX^{j-1}$ at the distinct information values. By the inverse function theorem we can keep every moment below $d$ fixed, change the $d$th by a fixed small nonzero amount, and still vary the last $k+1$ entries in an open box. All entries stay positive.

Write $q$ for the resulting list and $Y_i=-\log q_i$. With $i_0,\ldots,i_k$ the free indices, the ratios of differences

$$
 \theta_j=(Y_{i_j}-Y_{i_0})/a,\qquad 1\le j\le k,
$$

vary over an open box by fixing the reference entry. Choose $s$ with $1/k<s<1/(d-2)$. A point in this box satisfies for every positive integer $m$

$$
 \max_j\operatorname{dist}(m\theta_j,\mathbb Z)\ge c m^{-s}
$$

with some $c>0$. Indeed in any bounded box the volume where all distances are below $m^{-s}$ is $O(m^{-ks})$ by partition into cubes of side $1/m$. The sum converges, so almost every point belongs to only finitely many such sets by the union bound on tails. Exclude exact simultaneous equalities on a null set, and decrease $c$ for the finitely many exceptions.

## A uniform bound on small arcs

Put $\rho=(d-2)/2$. On the circle $\mathbb R/\mathbb Z$ use the law of $Y/a$, where $Y$ has values $Y_i$ with weights $q_i$. At nonzero integer frequency $m$ its Fourier coefficient $b_m$ satisfies

$$
 |b_m|\le \exp(-c'|m|^{-2s}).
$$

Indeed $1-|b_m|^2$ is a sum of $q_iq_j(1-\cos(2\pi m(Y_i-Y_j)/a))$. Retain a pair containing the reference and an index attaining the distance bound, and use the quadratic lower bound for $1-\cos$ on a centered period.

Fix $D>0$ and let $M=\lceil D n^\rho\rceil$. Under any auxiliary list $z$, let $\mu$ be the circle law of the information divided by $a$ of $q^{\otimes n}\otimes z$, sampled with its own probabilities. Each Fourier coefficient for $1\le |m|\le M$ is bounded by $|b_m|^n\le e^{-c_D n^{1-2s\rho}}$, by independence. The exponent of $n$ is positive. Every arc of radius $1/(2M)$ has mass at most $C_0/M$ with an absolute $C_0$ for all sufficiently large $n$ depending on $D$. Indeed integrate the translated kernel

$$
 M^{-1}\left|\sum_{j=0}^{M-1}e^{2\pi ijx}\right|^2
$$

centered at its midpoint. The integral is at most $1+2M e^{-c_D n^{1-2s\rho}}$, while on that arc the kernel is at least $4M/\pi^2$ by the sine formula.

## Returning to sorted products

Let $A_i,B_i$ be the sorted products formed with $p,q$ respectively and the same $z$, with zero padding. The positive $A_i$ have at most $N$ residues of their scaled information, since the $p$ contribution is constant modulo one. If $N\le M/(2C_0)$ then at least half the total $B$ mass lies outside the arcs of radius $1/(2M)$ around all those residues. For every corresponding index with $A_i>0$ this gives $|\log(A_i/B_i)|\ge a/(2M)$. Hence

$$
 (\sqrt{A_i}-\sqrt{B_i})^2\ge B_i(1-e^{-a/(4M)})^2 ,
$$

also true if $A_i=0$.

Summing and dividing by two gives loss at least $(1-e^{-a/(4M)})^2/4$, asymptotic to $a^2 n^{-2\rho}/(64D^2)$. Choose $D>0$ small enough that this constant exceeds $K$. Then the desired loss forces $N>M/(2C_0)$, as asserted. $\square$
