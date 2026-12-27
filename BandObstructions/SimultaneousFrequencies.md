# Simultaneous quadratic approximation with a linear target

The simultaneous approximation problem $(Q_r)$ in [1, §7] asks for a common denominator $e\le E$ with $\|\theta_i e^2\|\le\kappa e$ for several arbitrary real frequencies. The target gets smaller when the denominator does. We give a sufficient condition uniform in the frequencies. This also rules out a family of colourings that test several frequencies of an integer band. We do not assert an optimal range of dimensions.

Write $\|x\|$ for distance to the integers and $\mathrm e(x)=\exp(2\pi i x)$. Define

$$
A_0=1,\qquad A_r=1000r A_{r-1}.
$$

**Theorem 1.** Let $r,E$ be positive integers, $\kappa>0$, and $0<\delta=\kappa E\le1/4$. For any real $\theta_1,\ldots,\theta_r$, if

$$
E\ge (100r/\delta)^{A_r},
$$

then some integer $1\le e\le E$ satisfies $\max_i\|\theta_i e^2\|\le\kappa e$.

## Extracting a relation

We first record an inverse estimate. Suppose $0<\rho\le1$, $E\ge10^6\rho^{-10}$ and an interval $I$ of at most $E$ consecutive integers satisfies

$$
\left|\sum_{n\in I}\mathrm e(\alpha n^2)\right|\ge\rho E.
$$

Then some integer $1\le d\le16\rho^{-2}$ has $\|2d\alpha\|\le 10^6\rho^{-8}/E^2$. Indeed, squaring, grouping pairs by difference and summing geometric series gives

$$
\rho^2 E^2\le E+2\sum_{j=1}^{E-1}\min(E,1/\|2j\alpha\|).
$$

At least $\rho^2 E/8$ indices satisfy $\|2j\alpha\|\le B/E$ with $B=8\rho^{-2}$, since otherwise the right side is at most $E+\rho^2E^2/2$. Two such indices have positive difference $d\le16\rho^{-2}$ by the average gap. Write $\tau=\|2d\alpha\|\le2B/E$. If $\tau=0$ we are done.

Some residue class modulo $d$ contains at least $\rho^4 E/128$ good indices. In that class the phases lift to an arithmetic progression of step $\pm\tau$ and total span at most $2B$. At most $2B+3$ integer neighborhoods of radius $B/E$ can be met, each in at most $1+2B/(\tau E)$ terms. Therefore

$$
\rho^4 E/128\le(2B+3)(1+2B/(\tau E)).
$$

The assumed lower bound on $E$ gives the claimed bound on $\tau$.

Put $L=100r/\delta$ and $P=L^{100r}$. If there is no solution to Theorem 1 on $I=(E/2,E]\cap\mathbb Z$, we claim that some nonzero vector $\ell\in\mathbb Z^r$ satisfies

$$
\max_i|\ell_i|\le P,\qquad
\|\ell\cdot\theta\|\le P/E^2.
$$

For $a=\delta/2$ use the triangular function $f(x)=(1-\|x\|/a)_+$. Its Fourier coefficients are $a$ at zero and $a(\sin(\pi ma)/(\pi ma))^2$ at $m\ne0$, by convolution of two intervals. They are nonnegative, sum to one and have sum at most $2/(aH)$ over $|m|>H$. The product $\prod_i f(\theta_i n^2)$ vanishes throughout $I$. Expand and sum there. The constant term contributes $a^r|I|$, whereas frequencies with some $|m_i|>H=\lceil 8r/a^{r+1}\rceil$ contribute in absolute value at most $a^r|I|/4$. Thus for some nonzero $m$ with all $|m_i|\le H$ the quadratic sum for $\alpha=m\cdot\theta$ has modulus at least $\rho E$, where $\rho=a^r/4$. The inverse estimate applies since $E\ge L^{A_r}$, and $\ell=2dm$ works since $32\rho^{-2}H$ and $10^6\rho^{-8}$ are both at most $P$.

## Removing a frequency

We prove Theorem 1 by induction, taking $e=1$ for an empty list. If there is no solution in the upper half, take the preceding relation and permute and negate as necessary so $m=\ell_r=\max_i|\ell_i|>0$. Set

$$
E'=\left\lfloor\frac{\delta E}{2P^2}\right\rfloor,\qquad
\kappa'=\frac{\kappa}{2r},\qquad \delta'=\kappa'E'.
$$

We have $E'\ge \delta E/(4P^2)\ge E/L^{205r}$ and $\delta^2/(8rP^2)\le\delta'\le1/4$. In particular $100r/\delta'\le L^{205r}$ and $A_r-205r\ge205r A_{r-1}$. Thus induction supplies $1\le u\le E'$ with

$$
\|m\theta_i u^2\|\le\kappa'u \qquad(1\le i<r).
$$

Take $e=mu$, so $e\le E$. For $i<r$ the bound after multiplication by $m$ is at most $\kappa e/(2r)$. For the last frequency use the identity

$$
\theta_r e^2=mu^2(\ell\cdot\theta)-\sum_{i<r}\ell_i(m\theta_i u^2).
$$

Its distance to an integer is at most $mu^2P/E^2+(r-1)m\kappa'u\le\kappa e$, since $uP/E^2\le\kappa/2$. The error from the approximate relation stays within budget even when $u$ is very small. This proves the theorem.

## Multiple frequencies of a band

We use the aligned family in [1]. For integers $q\ge2$, $D\ge1$ and $\lambda\ge1$, take $n$ modulo $q^D$, with coordinates $x_i=n/q^i\bmod1$ and $y_i=\lambda x_i\bmod1$ for $1\le i\le D$. The full label records the intervals of the $x_i$ on the uniform mesh of width $1/(\lambda k^2)$ and the intervals of the $y_i$ on a second mesh. The key records the second box and the integer band

$$
b(n)=\left\lfloor\sum_i (q\widetilde y_i)^2\right\rfloor
$$

where tildes denote centered representatives. Fix the second box having the cells of zero in the first $D-1$ positions and a last interval $J\subset[1/8,3/8]$ of length $w$ satisfying $0<w\le 1/k^2$. In this box the bit assigned to a key is determined by membership of

$$
(\alpha_i b+\beta_i\bmod1)_{i=1}^r
$$

in a union of $M$ products of half-open arcs. No assumptions on other boxes or on the real coefficients are required.

**Theorem 2.** For integers $k\ge2$, $M,r\ge1$, put $T=16rMk$, $Q=q/\lambda$ and

$$
E=\lfloor Qw/(4T)\rfloor,\qquad \kappa=1/(10TQ).
$$

If $E\ge1$ and $E\ge(100r/(\kappa E))^{A_r}$, then some $k$-term arithmetic progression of distinct residues in the specified box has constant full label and constant bit. It has the aligned form $q^{D-1}e(t+j)$ for $0\le j<k$. In particular adding this bit modulo two to any colouring of the full labels leaves a monochromatic progression.

**Proof.** Apply Theorem 1 with $\theta_i=\alpha_i\lambda^2$ and note $\kappa E\le1/4$. Choose $T$ consecutive positive integers $s$ with $es/Q\in J$. This is possible since $Qw/e\ge4T$. At $n=q^{D-1}es$ the first $D-1$ coordinates in each family vanish. The last coordinates are $es/q$ and $es/Q$ with no wrap, so the residues are distinct and $b(n)=(\lambda es)^2$. The last $x$ coordinate crosses at most two mesh boundaries.

In coordinate $i$ the phase lifts to $\beta_i+\eta_i s^2$ with $|\eta_i|\le\kappa e$. This is monotone and has total variation at most $2\kappa eT(3Q/(8e))<1$. Each of the at most $2M$ arc endpoints can therefore account for at most one change between successive positions, with a constant phase giving no changes. The $T$ terms split into at most $3+2rM$ constant runs for both label and bit. Some run has at least $k$ terms, as required.

For example, suppose $w$ is bounded below by an inverse polynomial in $k$ and let $\log Q\asymp k^{1-a}\log k$ with fixed $0<a<1$. For $M\le k^{O(1)}$ the hypotheses hold whenever $1\le r\le c\log k/\log\log k$ for fixed $0<c<1-a$ and sufficiently large $k$. Indeed $\kappa E\ge w/(80T^2)$ for large $k$, while $A_r=1000^r r!\le k^{c+o(1)}$.

## A stronger range for fixed dimension

The bit conclusion also follows without the linear-target estimate, by adjusting the step a second time. This gives a better power in the number of boxes. By Maynard [2, Corollary 1.2] there is an absolute $c_2>0$ such that for fixed $r$ and $H\ge2$ one can choose a positive integer $h\le H$ satisfying

$$
\max_i\|\alpha_i\lambda^2 h^2\|\le C_r H^{-c_2/r}.
$$

Here $C_r$ depends only on $r$. Write $R=(100T)^r$. Suppose

$$
Qw\ge 8HRT,\qquad C_r H^{-c_2/r}\le 1/(100R^2T^2).
$$

Choose $s_0=\lceil Q\inf J/h\rceil+1$ and signed remainders $\eta_i$ of $\alpha_i\lambda^2 h^2$ modulo one. By simultaneous Dirichlet approximation there is an integer $1\le m\le R$ with $\|2\eta_i s_0m\|\le1/(100T)$ for all $i$, by pigeonholing $R+1$ multiples into $R$ cubes.

Round $s_0$ up to the next multiple $s_1$ of $m$, allowing equality. For $0\le j<T$ the integers $h(s_1+mj)$ all lie strictly inside $QJ$, by the first size condition. Use the corresponding residues $q^{D-1}h(s_1+mj)$. They are aligned with step parameter $hm$. On this interval each phase is represented modulo one by

$$
\beta_i+\eta_i s_1^2+\xi_i j+\eta_i m^2 j^2,\qquad
|\xi_i|=\|2\eta_i s_1m\|\le 1/(100T)+2R^2|\eta_i|\le 3/(100T),
$$

where $\xi_i$ is the signed remainder. Its range has length less than one, and it has at most two monotone pieces. Each endpoint causes at most two changes. Thus there are at most $3+4rM$ runs, still giving the desired $k$-term progression.

Taking $H=\lceil\max(2,(100 C_r R^2T^2)^{r/c_2})\rceil$, we see that $Qw\ge C'_r T^{C r^2}$ suffices with absolute $C$ and $C'_r$ depending only on $r$. Hence for every fixed $r$, when $k$ grows, $w$ is at least inverse polynomial in $k$, and $Q$ is superpolynomial in $k$, the conclusion holds up to $M\le Q^{c'/r^2}$ for an absolute $c'>0$. This is a sufficient condition and gives no bound on unrestricted van der Waerden numbers.

## References

1. ChaloupeMusic, *Beatty band rules leave a slow block constant*, contribution 23 to Rohan Arun's *van-der-waerden-refinement*, revision e3022395aa9cd607aa8325138dc3c9a0377a70d7, especially §§1, 3, 7. The underlying mesh and bands come from OpenAI, *Quantitative Superexponential Bounds for van der Waerden Numbers*.
2. J. Maynard, *Simultaneous small fractional parts of polynomials*, arXiv:2011.12275, Corollary 1.2.
