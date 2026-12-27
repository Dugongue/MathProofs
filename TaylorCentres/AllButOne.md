# Absolute Taylor convergence at every centre except one

For $w\in\mathbb D$ write $\phi_w(z)=(z-w)/(1-\overline w z)$ and let $\|g\|_A$ be the sum of the absolute values of the Taylor coefficients of $g$, possibly infinite. Set

$$
W_f=\{w\in\mathbb D : \|f\circ\phi_w\|_A<\infty\}.
$$

**Theorem.** There is an $f$ analytic in the unit disc and continuous on its closure for which $W_f=\mathbb D\setminus\{0\}$. In particular density, uncountability and positive area each fail to force $W_f=\mathbb D$. This resolves the first part of Hayman–Lingham Problem 5.21. No univalence hypothesis is used here.

The wave packet and projection strategy was proposed in *Solved conjectures*, issue 3349. We implement it with a finite digit construction. Each target projection collapses one digit of a frequency index. The collapsing digit can vary with the projection. We then average over finitely many boundary points, using disjoint frequencies before the change of centre.

## Boundary coordinates

Write $\phi_w(e^{it})=e^{i\psi_w(t)}$ with a smooth increasing lift. The boundary derivative at the preimage of $x$ is

$$
V_w(x)=\psi_w'(\psi_w^{-1}(x))=\frac{|1+\overline w e^{ix}|^2}{1-|w|^2},
\qquad
\tau_w(x)=V'_w(x)/V_w(x),
$$

as follows by differentiating the inverse automorphism $\phi_{-w}$. On a fixed compact annulus $K=\{w:a\le |w|\le b\}$ with $0<a<b<1$, these functions and their first two derivatives are bounded and $V_w$ is bounded below by a positive constant. Moreover

$$
|\tau_w(x)|\ge \frac{2a}{(1+b)^2}|\sin(x-\arg w)|.
$$

All circle norms below use normalized angular measure. For a smooth boundary function we also write $\|\cdot\|_A$ for the absolute sum over integer Fourier frequencies, which agrees with the Taylor norm on analytic polynomials and their compositions with $\phi_w$.

## A finite projection construction

Fix $0<\eta<1$ and $T\ge1$. For any integer $M\ge2$ choose a finite $1/M$-net $t_1,\ldots,t_s$ in $\{\eta\le |t|\le T\}$ with its points in that set. Put $N=M^s$. For $0\le j<N$ write

$$
j/N=\sum_{\ell=1}^s d_\ell M^{-\ell},\qquad
c_j=-\sum_{\ell=1}^s (d_\ell/t_\ell)M^{-\ell},
\quad 0\le d_\ell<M.
$$

In particular $|c_j|\le1/\eta$. For each $\eta\le|t|\le T$, the set of $j/N+t c_j$ can be covered by $M^{\ell-1}$ intervals of length at most $C_{\eta,T}M^{-\ell}$ for some $\ell\le s$. Indeed take $|t-t_\ell|\le1/M$ and fix the digits before $\ell$. The $\ell$th summand has absolute value at most $M^{-\ell}/\eta$ and all later ones together at most $(1+T/\eta)M^{-\ell}$. In particular the total interval length is at most $C_{\eta,T}/M$, and the number of intervals is at most $N/M$.

## The packets

For an integer $L$ put

$$
B_L(t)=\frac1{L^2}\left|\sum_{h=0}^{L-1}e^{iht}\right|^2 .
$$

It has nonnegative Fourier coefficients supported on $|k|<L$, with sum one and maximum $1/L$. For $|t|\le\pi$ its absolute value is at most $\min(1,\pi^2/(L^2t^2))$ by the geometric series. Thus

$$
\|B_L\|_2\le L^{-1/2},\quad
\|B'_L\|_2\le L^{1/2},\quad
\||t|B_L(t)\|_2\ll L^{-3/2}.
$$

The first two bounds are Parseval estimates and the last follows by splitting at $1/L$.

Fix a base point $x$ on the circle. With the preceding $N,c_j$ define

$$
k_j=L^2+4Lj,\qquad x_j=x+(4N/L)c_j,\qquad
P_j(e^{it})=e^{ik_jt}B_L(t-x_j),\qquad P=\sum_{0\le j<N}P_j.
$$

Take $L$ arbitrarily large after all the other parameters have been chosen. These are analytic polynomials with pairwise disjoint frequency intervals for the $P_j$, all above any prescribed cutoff. Thus $\|P\|_A=N$ and $\|P\|_2\le\sqrt{N/L}$.

For $G_j=P_j\circ\phi_w$ the central frequency is $\omega_j=k_j V_w(x_j)$. Uniformly on $K$,

$$
\|G_j\|_2\ll_K L^{-1/2},\qquad
\|(-i\partial_t-\omega_j)G_j\|_2\ll_K L^{1/2}.
$$

Indeed change variables by $\psi_w$ in the norm. Differentiating the carrier produces a difference bounded by $C_K k_j$ times the circle distance to $x_j$ in the new variable. Apply the third bound for $B_L$ and use $k_j\le2L^2$. Differentiating the envelope costs at most $C_K\|B'_L\|_2$. Also $\|\sum G_j\|_2\ll_K\sqrt{N/L}$ by change of variables and the original orthogonality.

For $R\ge1$, Cauchy–Schwarz and Parseval give

$$
\sum_{|h-\omega_j|>RL}|\widehat G_j(h)|
\ll_K L^{1/2}\left(\sum_{|h-\omega_j|>RL}|h-\omega_j|^{-2}\right)^{1/2}
\ll_K R^{-1/2}.
$$

Inside the interval of radius $L$ the absolute sum is $O_K(1)$ by the first norm bound. Hence $\|P\circ\phi_w\|_A\le C_K N$ without any restriction on $\tau_w(x)$.

## Compression away from a pair of radii

Assume $\eta\le|\tau_w(x)|\le T$. Taylor expansion gives

$$
\omega_j=L^2V_w(x)+4NLV_w(x)(j/N+\tau_w(x)c_j)+O_{K,\eta}(N^2).
$$

Take $L$ large enough that the error is at most $L$. The union $\mathcal U$ of the integer frequency intervals $|h-\omega_j|\le RL$ then has size at most

$$
C_{K,\eta,T}(1+R)NL/M .
$$

In fact the digit construction covers the scaled projection by intervals of total length $O_{K,\eta,T}(NL/M)$, and enlargement by $(1+R)L$ at either end costs only $O((1+R)L)$ per interval, with at most $N/M$ intervals. The integer rounding cost satisfies the same bound. On $\mathcal U$ apply Cauchy–Schwarz to the coefficients of the sum, and on its complement sum the individual tail bounds. We obtain

$$
\frac{\|P\circ\phi_w\|_A}{N}
\le C_{K,\eta,T}\sqrt{\frac{1+R}{M}}+C_K R^{-1/2}.
$$

Thus the ratio can be made arbitrarily small simultaneously for these $w$, by choosing first $R$, then $M$, then $L$ sufficiently large. The constants are independent of $x$.

## Assembly

For any fixed $K$ and $\epsilon>0$, choose equally spaced base points $x$ on the circle. By the sine bound the fraction of those with $|\tau_w(x)|<\eta$ is at most $C_K\eta+O(1/H)$ for every $w\in K$, where $H$ is the number of points. This follows by counting in two arcs about the zeros of the sine. Take $\eta$ sufficiently small and $H$ sufficiently large that this fraction times the unrestricted ratio bound is less than $\epsilon/2$. Choose $T$ to dominate all $|\tau_w(x)|$. Apply the preceding construction at all $H$ points with the same $R,M$ giving ratio below $\epsilon/2$ on the remaining points. Choose the $L$'s successively to make the polynomial frequency supports disjoint and above any prescribed cutoff. The average $Q$ of the $H$ normalized polynomials $P/N$ has

$$
\|Q\|_A=1,\qquad \sup_{w\in K}\|Q\circ\phi_w\|_A\le\epsilon .
$$

Take annuli $K_l=\{1/(l+2)\le|w|\le1-1/(l+2)\}$ for $l\ge1$. Make such polynomials $Q_l$ with $\epsilon=2^{-l}$ and mutually disjoint supports. Since disc automorphisms are onto, $\|Q_l\|_\infty\le 2^{-l}$ by evaluating the second bound at any $w\in K_l$. The sum $f=\sum_l Q_l$ therefore converges uniformly on the closed disc. Its coefficient sum is infinite by disjointness. For every nonzero $w$ all sufficiently late annuli contain $w$, so $\sum_l Q_l\circ\phi_w$ converges absolutely in the Taylor norm. This proves the theorem.

## Context

The source is W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory*, arXiv:1809.07200, Problem 5.21. The strategy of using projected wave packets to obtain the complement of a singleton was suggested in *Solved conjectures*, issue 3349, “Möbius changes of centre and absolutely convergent Taylor series”. For complementary results on divergence see S. Charpentier, N. Espoullier and R. Zarouf, *Generic divergence of Taylor coefficients under composition in weighted Beurling–Sobolev spaces*, arXiv:2611.38611.

This is a written proof without formal verification or a claim of priority.
