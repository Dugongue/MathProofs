# A Gaussian reduction for the Alpöge–Claude prime statistic

Write $\gamma_E$ for Euler's constant and put
$$
G(x)=\sum_{r\le x}\Lambda(r)(x/r-1)-x\log x+(1+\gamma_E)x,\qquad
\Theta=\sup_{\zeta(\rho)=0,\ 0<\Re\rho<1}\Re\rho .
$$

**Theorem 1 (unconditional).** For each fixed $0<a<1$, $\eta>0$, and either choice of sign,
$$
\#\{n\in\mathbb N:X^a\le n\le X,\ \pm G(n)\ge n^{\Theta-\eta}\}
=X^{1-o(1)}\qquad(X\to\infty).
$$
Thus one can test only integers and lose a power-saving exceptional set in the one-sided interval criterion. No assumption that a zero attains $\Theta$ is needed.

**Theorem 2 (conditional arithmetic reduction).** In hypothesis (H12) of [the original-proof guide, version 2, §III.11.7, pp. 212–214](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=213), retain the constants, data and clauses (a)–(e), but require them only at the integers in $[X^a,X]$ outside at most $O_\epsilon(X^{1-\sigma})$ exceptions, for arbitrarily large $X$. Here $a\in(0,1)$ and $\sigma>0$ may depend on $\epsilon$. This suffices for the Riemann hypothesis. The original interval uses $a=2/3$.

The guide is *The Alpöge–Claude proof of the Riemann hypothesis explained for the Riemann zeta function*, by Claude Fable 5.2, Codex Astra 6.2 and Gemini Carbon at the behest of Michael O. Rubinstein, revised 9 December 2026. It explicitly treats (H12) as an assumption. Theorem 2 does not certify that arithmetic construction.

## Isolating one frequency

We use the classical absolutely convergent explicit formula [guide, (I.4), p. 5](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=6). With distinct nontrivial zeros $\rho=\beta+i\gamma$ of multiplicity $m_\rho$, set
$$
H(u)=\sum_\rho c_\rho e^{(\rho-\Theta)u},\qquad
c_\rho=\frac{m_\rho}{\rho(1-\rho)}.
$$
Then $\sum |c_\rho|<\infty$ by the zero-counting estimate, $H$ is real, and
$$
H(u)=e^{-\Theta u}G(e^u)+O(e^{-\Theta u})\quad(u\ge0).
$$
In particular $H$ is bounded on the positive half-line and $|H(u)|\ll e^{-\Theta u}$ on the negative one.

Let $U$ be Gaussian with mean $T$ and variance $T$, and consider $\mathbb E[H(U)e^{-i\tau U}]$. The preceding majorants justify termwise integration. The term at $\rho$ becomes
$$
c_\rho\exp\bigl(T(z+z^2/2)\bigr),\qquad
z=\rho-\Theta-i\tau .
$$
Its exponential rate in modulus is
$$
b_\rho(\tau)=-d+d^2/2-(\gamma-\tau)^2/2,\qquad d=\Theta-\beta\in[0,1).
$$
At $\tau=0$ all rates are bounded above by a fixed negative number, since zeta has no real nontrivial zero and its zeros are discrete. Thus $\mathbb E H(U)=O(e^{-cT})$ for some $c>0$.

For every $\lambda>0$ choose a zero with $d<\lambda/2$ and take $\tau$ sufficiently close to its ordinate. The maximum rate is greater than $-\lambda$. We can make its maximizer unique. Indeed distinct rates as functions of $\tau$ coincide at most once, since $-d+d^2/2$ is strictly decreasing on $[0,1)$, and there are countably many pairs. Only finitely many rates exceed any fixed threshold at fixed $\tau$. Thus the maximum is attained with a positive gap. Absolute summability gives
$$
\mathbb E|H(U)|\ \ge\ |\mathbb E[H(U)e^{-i\tau U}]|\gg_\lambda e^{-\lambda T}
$$
for all sufficiently large $T$. Combining with the estimate at zero frequency gives this lower bound for each of $\mathbb E[(\pm H(U))_+]$ when $\lambda<c$.

Fix $0<r<1/2$. Restrict the expectation to $|U-T|\le rT$. The loss from $U\ge0$ is $O(e^{-r^2 T/2})$ by the Gaussian tail bound. The negative half-line and the explicit-formula error together cost $O(\mathbb E e^{-\Theta U})=O(e^{(-\Theta+\Theta^2/2)T})$. Hence for all sufficiently small fixed $\lambda>0$,
$$
\Pr\left(|U-T|\le rT,\ \pm e^{-\Theta U}G(e^U)\ge e^{-2\lambda T}\right)
\gg_\lambda e^{-\lambda T}.
$$
Here we used boundedness of the normalized statistic and discarded values below the threshold.

Take $T=\log X/(1+r)$ with $(1-r)/(1+r)>a$. Every integer $n=\lfloor e^U\rfloor$ in this window has probability at most $O(e^{-(1-r)T})$ by the length of its logarithmic interval. On $[n,n+1]$ the oscillation of $G$ is $O(1+\log^2(n+1))$, by differentiating the ramp sum between successive integers and using $\Lambda(j)\le\log j$. Consequently the displayed event forces $\pm G(n)\ge n^{\Theta-\eta}$ for large $T$ if $2\lambda<(1-r)\min(\eta,\Theta)$. It gives at least a constant times $X^{(1-r-\lambda)/(1+r)}$ distinct integers. Letting $r$ and then the admissible $\lambda$ be arbitrarily small proves Theorem 1.

## Exactly when the loss in the exponent disappears

The following are equivalent.

1. Some zero has real part $\Theta$.
2. There are $b\in(0,1)$ and $\kappa>0$ such that for every sufficiently large $X$ and each sign there are at least $\kappa X$ integers in $[bX,X]$ with $\pm G(n)\ge\kappa n^\Theta$.

If the supremum is unattained, dominated convergence in the absolutely summable series shows $H(u)\to0$ as $u\to\infty$, excluding the second assertion.

Conversely let $\rho_0=\Theta+i\gamma_0$ be a rightmost zero. Use the same Gaussian calculation with mean $T$ and **fixed** variance $V$. As $T\to\infty$ all terms with $\beta<\Theta$ contribute $o(1)$ in total, by domination by $e^{V/2}|c_\rho|$. On the remaining terms the modulus factor is $\exp(-V(\gamma-\tau)^2/2)$. Choose $V$ large enough that the sum of their moduli at zero frequency is less than $|c_{\rho_0}|/8$, and the same holds at $\tau=\gamma_0$ after deleting $\rho_0$. Thus both signed parts have expectation bounded below by a positive constant. The explicit-formula error and negative half-line contribute $o(1)$ as before. Choose fixed $R$ large enough that the bounded normalized statistic outside $[T-R,T+R]$ on the positive half-line contributes less than half that lower bound. Each sign then exceeds a fixed positive threshold with probability bounded below inside this interval. Set $T=\log X-R$. Each integer there has probability $O_{V,R}(1/X)$, and the same rounding argument proves the assertion with $b=e^{-2R}/2$ and sufficiently small $\kappa$.

## From the arithmetic data to the one-sided bound

We detail which single-scale results enter, since using different pairs of primes for different estimates would invalidate the argument. Fix a good integer $x$ and use the data furnished there, in the guide's notation. In this section $n$ denotes the number of columns. Let
$$
B=|T|mb\delta/2,\qquad
D=\frac{1}{nB}\sum_{u\in H,\ t\in T,\ 1\le j\le m}(P_{u,t,j}-M_{u,t,j}).
$$
Here $P$ is the weighted prime-power sum and $M$ its arithmetic main term from Definition M1. Clauses (c),(d) supply (H0)–(H11) for the entire translate family. [Corollary M9 and (III.364)–(III.365)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=215) give
$$
D\le x^{(C_{\rm abs}+e_L+6)\epsilon}
(x/m+xm/k+m+k/n^2)
\le4x^{1/2+(C_{\rm abs}+e_L+7)\epsilon}.
$$
Indeed (e) bounds $x/m$ and $k/n^2$ by $x^{1/2+\epsilon}$, and (H0)(b) bounds $m$ by $x^{1/2+\epsilon/2}$ and $xm/k$ by one.

For the same primes $q,d$, put $\chi_q,\chi_d$ equal to the quadratic characters and $\nu=\chi_q\chi_d$. For primitive nonprincipal $\chi$ put
$$
G_\chi(y)=\sum_{r\le y}\Lambda(r)\chi(r)(y/r-1)+yL'(1,\chi)/L(1,\chi),\qquad G_1=G.
$$
Clause (b) with $Y\le x\le Y^J$ gives $|G_\chi(x)|\le x^{1/2+\epsilon/2}$ and $|L'(1,\chi)/L(1,\chi)|\le4\log x$ for the three twists. It also supplies the real-zero exclusion needed in Theorem III.2.1. Indeed $4n$ is a power of two divisible by eight and prime to $qd$, so real primitive factors at two have conductor $1,4,8$. Moreover $\log(4nqd)\le2x^{\epsilon/5}(\log x)^2$ for large $x$ by (a),(b) and $n\le2x^{2+8\epsilon}$. Thus (III.367) bounds all primitive twists of conductor dividing $4nqd$ by $y\exp(-x^{\epsilon/8})$ at $y\ge\exp(x^{\epsilon/3})/3$.

For clarity the table calculation [§II.5, (II.24)–(II.36)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=38) now gives
$$
D=G(x)+G_{\chi_q}(x)-G_{\chi_d}(x)-G_\nu(x)+O_\epsilon(1+\log x).
$$
Each cell contributes its weight times its centered remainder at scale $a_t/w$. On nondistinguished cells (e) puts that scale in the preceding large range. The Fourier coefficient absolute sum is two, so their total normalized cost is at most $8n(x+1)\delta^{-1}\exp(-x^{\epsilon/8})=o(1)$ by $\delta^{-1}\le x^\epsilon$. On distinguished cells replacing $w$ by $b$ costs $O(1/x)$ by §II.5.4 since $0\le w-b\le b/(nx^2)$. Each column occurs $|T_2|$ times over the translates, leaving $(1+\chi_q)(1-\chi_d)$ after normalization. Centering is linear, and moving $a_t/b$ by at most one to $x$ costs $O(1+\log x)$ by the three logarithmic derivative bounds and Chebyshev's estimate.

Combining gives $G(x)\le x^{1/2+(C_{\rm abs}+e_L+8)\epsilon}$ for every sufficiently large good integer. All thresholds are uniform in $x$ for fixed $\epsilon$ by the retained quantifiers of (H12). If $\Theta>1/2$, choose $\epsilon,\eta>0$ so that this exponent is below $\Theta-\eta$. The positive sign of Theorem 1 then requires $X^{1-o(1)}$ exceptional integers, contradicting the assumed power saving. The functional equation gives the conclusion.

