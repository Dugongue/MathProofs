# Popular differences and all low-dimensional factors

Let $S\subseteq\{0,\ldots,d\}^n$ be nonempty, $s=|S|$. For $0<c\le1$ define

$$
 H_c=\{v\in\mathbb Z^n: |S\cap(S+v)|\ge cs\}.
$$

**Theorem.** For every positive integer $A$ there is a computable even $k=k(d,A)$ such that

$$
 |H_c|^A\le s\,c^{-k}. \tag{1}
$$

Consequently, for the rationals or a fixed prime field one can deterministically extract **all** irreducible factors of affine support dimension at most $r$ with their multiplicities, in $f_K(d,r)\ell^C$ bit operations for sparse input length $\ell$ and absolute $C$. There is no assumption on the affine dimension of the input or the number of other factors.

## A finite-alphabet convolution inequality

Take $d\ge1$, $M=2d+1$ and $p=k/(k-A)$ with even $k$ sufficiently large. Here $p$ is a real exponent. On the integer alphabet $[-d,d]$, for any complex $f$ we claim

$$
 \left\|\sum_j f_j e^{2\pi i j x}\right\|_{L^k([0,1])}
 \le \|f\|_{\ell^p}. \tag{2}
$$

For even $k$ one can replace coefficients by absolute values by expanding the integral. Normalize their sum to one, put $a=1-\max_j f_j$ and take $a>0$. A second entry has mass at least $a/M$. Comparing these two entries in the squared modulus gives

$$
 |\widehat f(x)|^2\le1-4a M^{-2}\sin^2(\pi h x)
$$

for a nonzero integer $h$. The integral of $|\widehat f|^k$ is at most $C_M/\sqrt{ka}$ by the Gaussian integral and $\sin(\pi x)\ge2x$ on $[0,1/2]$, using periodicity. It is also at most $1-c_M\min(ka,1)$ by restricting to the half of the period where the squared sine is at least $1/2$. One can take $C_M=2M$ and $c_M=1/(4M^2)$.

* If $a\ge k^{-1/2}$ the first estimate is at most $M^{-A}$ for sufficiently large $k$, while $\|f\|_p^k\ge M^{-A}$ by Hölder.
* If $k^{-2}\le a< k^{-1/2}$, Jensen gives $\|f\|_p^k\ge\exp(-A\mathcal H(f))$, with entropy in natural units. Splitting off the largest atom gives $\mathcal H(f)\le a\log(eM/a)$. Here $Aa\log(eMk^2)\le c_M\min(ka,1)$ once $k$ is large, by considering $ka\le1$ and $ka>1$ separately. The second integral estimate suffices.
* If $a<k^{-2}$ put $b=1-a$. After removing the largest frequency by modulation, every integral term with precisely one other frequency vanishes. Thus the integral is at most $b^k+2k^2a^2$, by summing the binomial tail from order two. Convexity gives
$$
 \|f\|_p^k\ge (b^p+M^{1-p}a^p)^{k/p}
 \ge b^k+(k-A)b^{k-p}M^{1-p}a^p.
$$
For $p\le5/4$ the added term dominates $2k^2a^2$ for sufficiently large $k$, since $ka^{2-p}\le k^{-1/2}$ and $b^{k-p}\ge1-1/k$.

All choices depend only on $A,M$ and can be made by increasing $k$ until the stated numerical inequalities hold. The single-atom case is equality.

Inequality (2) tensorizes with constant one. Apply it in one coordinate, take the remaining $L^k$ norm and use Minkowski to bound the mixed norm by the $\ell^p$ norm of the remaining $L^k$ norms, since $p\le k$. Induction proves the assertion on $[-d,d]^n$. Fourier inversion applied to the indicator of $H_c$ now bounds the number of ordered $k$-tuples in $H_c$ with any specified sum by $|H_c|^{k-A}$.

## Walks and extraction

On $S$ join two points if their difference is in $H_c$, including loops. Its symmetric zero-one matrix has average row sum at least $c|H_c|$. The number of walks of length $k$ is at least $s(c|H_c|)^k$ by Jensen applied to the spectral measure of the normalized constant vector and the convex even power. Given both endpoints, the ordered steps have a prescribed sum, giving at most $s^2 |H_c|^{k-A}$ walks in all. Comparison proves (1).

Now take a factor of dimension $j\le r$ with difference span $V$. The cosets of $V$ meeting $S$ have at most $(d+1)^j$ points each, by an injective coordinate projection on $V$. As in [the slice proof](Slices.md), each such group has dimension $j$. Across these groups at most $(2d+1)^j$ different internal differences are possible by the same projection. For any proper subspace of $V$, each group contributes a pair with difference outside it. Some such difference therefore occurs at least $cs$ times, where

$$
 c=((d+1)(2d+1))^{-r}.
$$

Thus $H_c\cap V$ spans $V$. Enumerate the popular differences by pair counts, then every span of at most $r$ such vectors. For $r\ge1$, (1) with $A=r$ bounds the number of tuples by $(r+1)s c^{-k}$ since zero is included. This is the step that keeps the input exponent independent of $r$.

For each candidate span take any occupied coset and factor its group after removing its largest monomial. It has at most $(d+1)^r$ terms. Every nonvariable prime with the given span must occur. Use [Ye's algorithms](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper), then interpolate, normalize, remove duplicate associates and verify multiplicities against the original input as in [Slices, §§2–3](Slices.md). The bounds in those steps use only the small group's size and $d$ outside the polynomial input cost. Retain exactly the verified primes of dimension at most $r$. Variable factors have dimension zero and are read directly. The residual quotient circuit can be recovered by the same truncated inverse. In particular this gives complete factorization whenever all but at most one prime occurrence, counted with multiplicity, have dimension at most $r$.

For comparison, [Shao and Sun, Higher additive energies on discrete cubes](https://arxiv.org/abs/2610.07490) study sharp exponents with the energy order fixed and alphabet size growing. The elementary estimate here takes the alphabet as fixed and increases the order to obtain an arbitrary prescribed saving for the walk argument.
