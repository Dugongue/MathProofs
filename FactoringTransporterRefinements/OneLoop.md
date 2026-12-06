# One determinant-one loop count on bounded-support moduli

**Theorem.** Fix a prime-support bound $k$ and a constant $C>0$. Set $L=\lceil\log_2(N+1)\rceil$ and $T=2+\lceil C\log_2(L+1)\rceil$. Suppose $N$ has at most $k$ distinct odd prime factors and each satisfies
$$
 \tau_p=\max(v_2(p-1),v_2(p+1))\le T .
$$
There is a deterministic polynomial-time factoring reduction using **one exact determinant-one automorphism count of one free module with one loop over a cyclic ring**. No lower bound on the size of a prime factor relative to $N$ is needed. Remove the power of two directly and use the odd residual modulus, still denoted $N$, for the cyclic ring.

## The one-loop construction and its count

Take powers of two $m_1<\cdots<m_s$, with $s=2k$, to be chosen below. Put $b_j=T+\log_2 m_j$, $D_j=2^{b_j-1}$, and
$$
 R=\mathbb Z/N,\qquad A_j=R[X]/(X^{D_j}+1),\qquad
 M=R\oplus\bigoplus_{j=1}^s A_j.
$$
The loop acts by zero on the first free line and by multiplication by $X$ on each $A_j$. For odd $N$ the annihilating polynomials $X$ and $X^{D_j}+1$ are pairwise comaximal: a higher-power polynomial reduces to the unit two modulo a lower-power polynomial. Thus strict automorphisms preserve each summand and on $A_j$ are precisely multiplications by units. For each choice of the latter units, the scalar on the free line is uniquely its correcting inverse determinant. The single prescribed determinant-one count is therefore exactly $\prod_j |A_j^\times|$.

Over $\mathbb F_p$ the roots of $X^{D_j}+1$ are primitive $2^{b_j}$-th roots, with Frobenius orbit size $\operatorname{ord}_{2^{b_j}}(p)=2^{b_j-\tau_p}$ when $b_j>T$. The order formula follows from the elementary valuation formula for $p^{2^a}-1$ obtained by repeated squaring. Hence there are $s_p=2^{\tau_p-1}$ residue fields, each of size $p^{2^{b_j-\tau_p}}$. Define $K=2^{T-1}$ and $y_p=p^{-2^{T-\tau_p}}$. The normalized answer is
$$
 W=\frac{\prod_j |A_j^\times|}{N^{\sum D_j}}
   =\prod_{j=1}^s V_{m_j},\qquad
 V_m=\prod_{p\mid N}(1-y_p^m)^{s_p}.
$$
The product of the denominators at a given prime divides $p^{K m}$ because $2^{T-\tau_p}s_p=K$. In particular $N^{K m}V_m$ is an integer, including for non-squarefree $N$.

## Unpacking exact rational values

Choose $m_{j+1}$ to be the first power of two greater than $2K Lm_j+4+\lceil\log_2(8 k^2 K)\rceil$. Use $m_1\ge2$ and choose it large enough for the separation bound below. At stage $j$ divide $W$ by the recovered earlier $V$ values. The residual product differs from $V_{m_j}$ by at most $2 k^2K\,3^{-m_{j+1}}$, since every $y_p\le1/3$, and the error is zero at the last stage. After multiplication by $N^{K m_j}$ this is less than $1/2$. Nearest-integer rounding therefore recovers $V_{m_j}$ exactly. The degrees and count bit lengths stay polynomial for fixed $k,C$ since $K$ is polynomially bounded in $L$ and the number of stages is fixed.

## Recovering the weighted prime support

For the distinct exponents $m_j$ let $g_j(t)=-\log(1-t^{m_j})$. They form an extended complete Chebyshev system on $(0,1/3]$ when $m_1$ is sufficiently large as follows. Scale row $u$ of each initial Wronskian by $t^u$ and column $j$ by $t^{-m_j}$. The leading matrix is $( (m_j)_u)$ with determinant a nonzero integer Vandermonde. The entrywise error from the remaining log-series terms is at most
$$
 D_s \bigl(\max_j m_j\bigr)^s\,3^{-m_1},
$$
for a constant $D_s$ depending only on $s$: bound the differentiated tail by the convergent series $\sum_{\ell\ge2}\ell^s 3^{-(\ell-2)}$ times its first small factor. Cofactors of the leading integer matrix are polynomially bounded in $\max_j m_j$ for fixed $s$. Hence the initial Wronskians are nonzero once the product of this error bound and the inverse bound is less than one. Find such an $m_1$ by doubling, starting at the next power of two above $L$. The recursive $m_j$ are polynomial in $m_1,L$ for fixed $k,C$, and the condition holds at $m_1=O_{k,C}(L)$ by exponential decay. This is an effective polynomial construction. [Wronskian criterion](https://mat.uab.cat/dpt/Publ/prep/p13_15.pdf)

The logs of the recovered $V$ values are the integrals of $g_j$ against the measure $\sum_p s_p\delta_{y_p}$. Two possible measures have at most $2k$ distinct nodes in their signed difference. The initial square evaluation matrix at those nodes is nonsingular by the zero bound of the Chebyshev system. Thus the weighted support is unique. Enumerate the at most $k$ exponents $\tau_p$ from $2,\ldots,T$ and solve the product equations for ordered $y_p$ in $(0,1/3]$ by fixed-dimensional exact real algebraic methods. This takes polynomial time because the polynomial degrees and coefficient bit lengths are polynomial and the number of variables is fixed. For each supported node, its weight gives $\tau_p$, and binary search on the grid $y=1/a^{2^{T-\tau_p}}$ gives its prime. Verify primes and the claimed factorization by primality testing and division. This is a deterministic one-query reduction on the stated promise, also covering mixtures of residue classes modulo eight.
