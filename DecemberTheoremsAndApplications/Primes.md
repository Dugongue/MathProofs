# Consequences of the extended Riemann hypothesis

[OpenAI, Theorem 1.1 and Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf) supply the inputs below. These informal implications take the preprint as given. They do not certify the underlying proofs or establish priority. Some bounds have since been improved.

## The rational field

1. [Dudek, Grenié and Molteni, Theorem 1.1](https://arxiv.org/pdf/1503.05403). For $x\ge2$, put $c=1/2+2/\log x$. There is a prime within $c\sqrt x\log x$ of $x$, and at least $\sqrt x$ primes within $(c+1)\sqrt x\log x$.
2. [Carneiro, Milinovich and Soundararajan, Theorem 5](https://arxiv.org/pdf/1708.04122). For $x\ge4$ the interval $[x,x+(22/25)\sqrt x\log x]$ contains a prime. Letting $x$ decrease to a prime $p>3$ bounds the following gap by $(22/25)\sqrt p\log p$.
3. [Visser](https://arxiv.org/pdf/2610.27830). A prime lies in $[x,x+x^{21/40}]$ for $x\ge3.5\cdot10^{90}$.
4. [Languasco and Zaccagnini](https://arxiv.org/pdf/1406.3441). For large integers $N$, the interval $[N,N+C(\log N)^4]$ contains $p+q^2+r^2$ for primes $p,q,r$ and effective absolute $C$.
5. [Bui and Heath-Brown](https://arxiv.org/pdf/1302.5018). At least $19/27$ of the nontrivial zeros of zeta are simple in the lower limiting proportion.
6. [Carneiro, Chandee and Milinovich](https://arxiv.org/pdf/1309.1526). For the standard argument function $S(t)=\arg\zeta(1/2+it)/\pi$, one has $|S(t)|\le(1/4+o(1))\log t/\log\log t$.
7. [Soundararajan](https://arxiv.org/pdf/math/0612106). For fixed $k>0$ and every $\epsilon>0$, the integral of $|\zeta(1/2+it)|^{2k}$ from 0 to $T$ is $O_{k,\epsilon}(T(\log T)^{k^2+\epsilon})$.
8. [Harper](https://arxiv.org/pdf/1305.4618). The $\epsilon$ loss can be removed on $[T,2T]$ for all fixed real $k\ge0$. A dyadic sum gives the corresponding bound from 0.
9. [Milinovich, Theorem 1.1](https://arxiv.org/pdf/1106.1154). For consecutive zero ordinates $\gamma,\gamma^+$ take the maximum of $|\zeta(1/2+it)|^{2k}$ between them. Its average over $0<\gamma\le T$ is $(\log T)^{k^2+o(1)}$ for every positive integer $k$.
10. [Kirila, Theorem 1.1 and (1.2)](https://arxiv.org/pdf/1804.08826). For real $k>0$ the average of $|\zeta'(\rho)|^{2k}$ over zeros with $0<\Im\rho\le T$, counted with multiplicity, is $O_k((\log T)^{k(k+2)})$. For positive integer $k$ there is a matching lower bound up to a constant.

## Dirichlet characters

Finite-order Hecke characters include primitive Dirichlet characters. Extra Euler factors for imprimitive characters have zeros only on the boundary.

11. [Dudek, Grenié and Molteni, Theorem 1.1, Table 1](https://arxiv.org/pdf/1606.08616). Fix $q\ge3$ and a reduced class $a$. For $x\ge(23\varphi(q)\log q)^2$, a prime in this class lies within $\varphi(q)\sqrt x(\tfrac12\log x+\log q+12)$ of $x$. With 46 replacing 23 and $3/2$ replacing $1/2$, there are at least $\sqrt x$ such primes.
12. [Dudek and Lee, Corollary 1.3](https://arxiv.org/pdf/2612.01218). Every reduced class modulo $q\ge3$ occurs among primes strictly between $n^3$ and $(n+1)^3$ for every integer $n$ beyond their explicit threshold. Entry 11 already implies eventual existence by centering at the midpoint since $O_q(n^{3/2}\log n)=o(n^2)$.
13. [McGown, Treviño and Trudgian](https://arxiv.org/pdf/1508.05182). The least positive primitive root modulo a prime $p>409$ is less than $\sqrt p-2$. The least **prime** primitive root satisfies the same inequality for $p>2791$.
14. [Halupczok and Suger, Theorem 1](https://arxiv.org/pdf/1111.3305). The sum of $\mu(n)$ over $n\le x$ in any reduced progression modulo $q\le\log x$ is $O_\epsilon(\sqrt x\exp((\log x)^{3/5}(\log\log x)^{16/5+\epsilon}))$ for every $\epsilon>0$. The paper allows a larger range.

## Arbitrary number fields

Write $n=[K: \mathbb Q]$, $\Delta=|\mathrm{disc}(K)|$ and $\kappa$ for the residue of its zeta function at one.

15. [Grenié and Molteni, Theorem 1.1 and following example](https://arxiv.org/pdf/1407.1375). For $T\ge10.5$, with $Q=\log\Delta+n(\log T+20)+11$, the count of nontrivial zeros in $[T-1/2,T+1/2]$ by ordinate is at most $Q/4+(1.4n+2.2)Q^{3/4}-4n$.
16. [Belabas and Friedman, Theorem 1](https://arxiv.org/pdf/1305.0035). For $n>1$, splitting data up to $X$ yield an approximation to $\log\kappa$ with error $O_K(1/(\sqrt X\log X))$ and an explicit bound from $X=69$ onward.
17. [Garcia, Grenié, Lee and Molteni, Theorem 1](https://arxiv.org/pdf/2610.14257). For fixed $n>1$ and growing $\Delta$, one has $1/\log\log\Delta\ll_n\kappa\ll_n(\log\log\Delta)^{n-1}$ with explicit constants without Artin holomorphy.
18. [Grenié and Molteni, Theorem 1.1](https://arxiv.org/pdf/1709.07609). For a Galois extension $L/K$ with group $G$ and conjugacy class $C$, take their Chebotarev sum $\psi_C(x)$, retaining their conventions for ramification and prime powers. For $x\ge1$,
$$
\left|\frac{|G|}{|C|}\psi_C(x)-x\right|
\le\sqrt x\left[\left(\frac{\log x}{2\pi}+2\right)\log|\mathrm{disc}(L)|+
\left(\frac{\log^2x}{8\pi}+2\right)[L: \mathbb Q]\right].
$$

The last result covers nonabelian Galois extensions. Separately, the manuscript locates possible poles of Artin functions in the strip on the critical line. It does not exclude such poles there. Results assuming Artin holomorphy, the Riemann hypothesis for arbitrary elliptic curve $L$-functions, or statistical independence of zero ordinates need a further argument.
