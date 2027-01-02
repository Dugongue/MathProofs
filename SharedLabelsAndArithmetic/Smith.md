# One aggregate adelic measurement determines the Smith form

Let $A$ be an integer matrix of known rational rank $q\ge1$ with positive nonzero Smith factors $d_1\mid\cdots\mid d_q$. At scale $s>0$ write

$$
 g_p=\sum_{i=1}^q p^{-s v_p(d_i)},\qquad
 L_s(A)=\sum_p\log(q/g_p)
$$

with natural logarithms. These are the [local matrix measurements and their total loss](https://arithmetictensorgeometry.org/wiki/local-measurement). Consider the coefficient of the first-order loss after padding by identity blocks,

$$
 D_s(A)=\lim_{m\to\infty}m L_s(A\oplus I_m)=\sum_p(q-g_p).
$$

Indeed padding adds $m$ unit Smith factors and only finitely many primes contribute. The formula follows by differentiating the logarithm at one. We take the exact scalar as data, with neither the individual prime contributions nor the exceptional primes supplied.

**Theorem.** At a reduced rational scale $s=a/b>0$ this one scalar determines the entire Smith list on rank $q$ matrices if and only if

$$
 q\le 2^a.
$$

Thus arbitrarily small positive rational scales work for any bounded rank if their reduced numerators are large enough. The result is about exact algebraic values. It gives no assertion of numerical stability. The [single-prime integer-scale digit argument](../ArithmeticTensorEngine/Diagonal.md) is a precedent. The issue here is separating all primes in a single sum, including at rational scales.

## Proof

Let $c_{p,h}$ count the exponents equal to $h$ at $p$ and put $B_p=p^a$. Split

$$
 g_p=\sum_{r=0}^{b-1}p^{-ar/b}u_{p,r},
 \qquad
 u_{p,r}=\sum_{\ell\ge0}c_{p,b\ell+r} B_p^{-\ell}.
$$

The numbers $1$ and $p^{-ar/b}$ for primes $p$ and $0<r<b$ are linearly independent over $\mathbb Q$ in every finite subfamily. Indeed all are real radicals of rationals and ratios of distinct members are irrational by prime valuations and coprimality of $a,b$. Apply [Carr and O'Sullivan, Theorem 1.1](https://arxiv.org/abs/math/0703522).

Hence $D_s$ determines all $u_{p,r}$ for $r>0$, including which ones vanish, by uniqueness of the finite expansion. This is a uniqueness argument and requires no prior bound on the exceptional primes. The rational coefficient remaining is

$$
 R=\sum_p(q-u_{p,0}).
$$

In $\mathbb Q/\mathbb Z$ the $p$-primary component of $-R$ is the class of $\sum_{\ell\ge1} c_{p,b\ell}B_p^{-\ell}$. This follows by decomposing a rational modulo integers according to the prime powers of its denominator.

Suppose $q\le2^a$. For odd $p$ we have $q<B_p$. The last sum is at most $q/B_p<1$, so its exact value is the representative in $[0,1)$. Its terminating base-$B_p$ digits recover the positive exponents divisible by $b$. The known coefficients for $r>0$ likewise have unambiguous terminating digits, now including the units position. Subtract all these counts from $q$ to get $c_{p,0}$. This recovers every odd-prime list.

Subtract their contributions, leaving $q-g_2$ exactly. In particular the dyadic coefficient for $r=0$ is now known as a rational number, including its integral part. If all digits are below $B_2$ we are done. If any digit equals $B_2$, the total count forces $q=B_2$ and every entry lies at that single depth and residue. The ordinary terminating expansion after carrying has total digit sum one, whereas a representation with all digits below $B_2$ would have total digit sum $q$ across the residue classes. These alternatives cannot coincide. The lone power and its residue recover the original depth uniquely, even when carrying passes the units position.

Sort each prime's exponent list increasingly. The divisibility chain forces this simultaneous order, so the products of the corresponding prime powers give the Smith factors.

Finally put $B=2^a$. In rank $B+1$ compare the diagonal lists

$$
 (2^b,\ldots,2^b),\qquad (1,2^{2b},\ldots,2^{2b}).
$$

Both give $g_2=(B+1)/B=1+B/B^2$, and agree at every odd prime. Adding unit factors extends the collision to every higher rank. Even the full family of separate measurements at that scale fails there.

The first variation matters. At $q=2$ and $s=1$, the lists $(3,6)$ and $(4,4)$ give the same unpadded $\exp(-L_1)$, namely $(3/4)(1/3)=1/4$. The theorem separates them.

## A sharp simultaneous encoding

For an ordered family of integer matrices $A_i$ of known positive ranks $q_i$, take a block sum containing $w_i=\prod_{j<i}(q_j+1)$ copies of $A_i$. Its rank is $Q=\prod_i(q_i+1)-1$. Choose $2^a\ge Q$. The scalar of the sum gives the exponent counts at each prime and depth. Each count is $\sum_i w_i c_{i,p,h}$ since local elementary divisors concatenate under direct sum. The digits in these mixed bases recover the counts for every matrix, hence all their Smith lists.

Among encodings by fixed positive integer block multiplicities this rank is minimal, even if all scales are available. For each $i$ use $h_i$ twos and $q_i-h_i$ ones, independently for $0\le h_i\le q_i$. A block sum of rank $Q'$ can show only $Q'+1$ different total counts of twos, yet must distinguish $\prod_i(q_i+1)$ inputs.

This applies to all flattenings of an integral tensor or all boundary matrices of a finite complex of free abelian groups, omitting known zero maps. In the latter case the chain ranks and boundary ranks give the free homology ranks. The torsion of $H_i$ equals that of the cokernel of the next boundary, since the quotient of that cokernel by $H_i$ is the free image of the current boundary. Hence one exact coefficient and the ranks recover all graded integral homology groups up to isomorphism.
