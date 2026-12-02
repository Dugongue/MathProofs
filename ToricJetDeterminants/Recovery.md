# Recovering prime-power ideals from full jet determinants

Let $F$ be a number field, put $O=\mathcal O_F$, and write $q_{\mathfrak p}=N\mathfrak p$. For $x\geq 1$, let $D_F(x)$ be the determinant ideal of the rank-$x$ toric jet image in the monomial moment coordinates, with $D_F(0)=O$. These are the invariant derivation jets on the split torus with character group $O^+$. The local Smith theorem in [Arithmetic.md](Arithmetic.md) gives
$$
v_{\mathfrak p}D_F(x)=
\sum_{j=0}^{x-1}\sum_{k\ge1}\left\lfloor j/q_{\mathfrak p}^{k}\right\rfloor
=\sum_{k,m\ge1}(x-mq_{\mathfrak p}^{k})_+ .
$$
For the second equality count, for each fixed $k,m$, the integers $j\in[0,x-1]$ satisfying $j\ge mq_{\mathfrak p}^k$. Here $u_+=\max(u,0)$.

## Exact recovery in the group of fractional ideals

For $n\geq1$ define
$$
B_F(n)=D_F(n+1)D_F(n-1)D_F(n)^{-2},
\quad
A_F(n)=\prod_{q_{\mathfrak p}^{k}=n,\ k\geq1}\mathfrak p.
$$
Then
$$
 B_F(n)=\prod_{d\mid n} A_F(d),
 \qquad
 A_F(n)=\prod_{d\mid n} B_F(d)^{\mu(n/d)} .
$$
In particular both products on the right define integral ideals. The centered second difference of the ramp $x\mapsto(x-t)_+$ is the indicator $n=t$. Applying it to each valuation proves the first equality. The second follows in the group of fractional ideals by expanding and using $\sum_{d\mid m}\mu(d)=1_{m=1}$. Thus the recovered ideals carry individual prime-ideal labels even if several primes have the same norm.

Writing $\Lambda_F(n)=\log N A_F(n)$, the rank-$x$ Hermite flag determinant $H_F(x)$ of [Analytic.md](Analytic.md) satisfies the ideal identity
$$
\det H_F(x)=\prod_{1\leq n<x} A_F(n)^{x-n}.
$$
This follows by comparing valuations with the flag formula. Consequently the same centered second difference on $\det H_F$ directly gives $A_F(n)$. For the entire sequence of ranks, the full and Hermite determinants determine each other. At a single rank their prime-power weights differ.

## Mellin transforms of the two profiles

Extend the log norm profiles to real $x\geq1$ by the ramp formulas. For $\Re s>1$,
$$
\begin{aligned}
\int_1^\infty \log N D_F(x)\, x^{-s-2}\,dx
 &=\frac{\zeta(s)(-\zeta_F'(s)/\zeta_F(s))}{s(s+1)},\\
\int_1^\infty \log N\det H_F(x)\, x^{-s-2}\,dx
 &=\frac{-\zeta_F'(s)/\zeta_F(s)}{s(s+1)} .
\end{aligned}
$$
Indeed, the integral of $(x-t)_+x^{-s-2}$ is $t^{-s}/(s(s+1))$. Absolute convergence follows from the Euler product for $\zeta_F$ and the absolutely convergent sum over $m$ in the full profile. The first transform is regular at any nontrivial zero shared by $\zeta_F$ and $\zeta$, since the logarithmic derivative has a simple pole there regardless of multiplicity. The Hermite transform retains every nontrivial zero as a pole. Exact recovery uses finite differences and Möbius inversion at all divisors of the desired threshold.

For $F=\mathbb Q$, the full transform simplifies to $-\zeta'(s)/(s(s+1))$. Equivalently, $D_{\mathbb Q}(x)=\prod_{j=0}^{x-1}(j!)$ as a positive generator. At integer $x$, Stirling's estimate and summation by integration give
$$
\log N D_{\mathbb Q}(x)=\tfrac12 x^2\log x-\tfrac34 x^2+O(x\log x).
$$
In fact $\log(j!)=j\log j-j+O(\log(2+j))$. The first sum differs from $\int_1^x t\log t\,dt$ by $O(x\log x)$, and $\sum_{j<x}j=x^2/2+O(x)$.

The finite-difference and Möbius-inversion steps over a commutative ring are the scope of the accompanying Lean source. The identification with number-field ideals and the Mellin computation above are mathematical proofs in prose.
