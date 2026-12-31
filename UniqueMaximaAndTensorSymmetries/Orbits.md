# Certifying a batch by one Frobenius orbit count

Let $H_i$ be the ordinary stabilizer schemes of a polynomial list of dense three-tensors over $k=\mathbb F_q$. Put $\Gamma_i=\pi_0((H_i)_{\bar k})$ and let $F$ act by Frobenius. The sets of components can be exponentially large. Write $d_i=\dim H_i$, $h_{ij}=|H_i(\mathbb F_{q^j})|$ and $c_{ij}=|\Gamma_i^{F^j}|$.

**Theorem.** Assume the [full-order source record](../TensorUniqueMaxima/FullOrder.md) over all finite fields. Suppose every Frobenius orbit on every $\Gamma_i$ has length at most a polynomial bound $P\ge1$. Given the two aggregate integers
$$
               D=\sum_i d_i,\qquad
               A=\sum_i|\Gamma_i/\langle F\rangle|,
$$
all base orders $h_{i1}$ are recoverable together in promise $\mathsf{FUP}$. In fact one obtains every cycle count on every $\Gamma_i$. No individual dimension, orbit count, period or fixed-component count has to be given. The statement also applies when the two aggregates themselves have unique polynomial transcripts.

The two inputs describe geometry over the algebraic closure and the orbits of components, including all nontrivial cycles. For smooth groups the first is computed by tangent-space linear algebra. For the second no unrestricted algorithm is claimed. We give a separate short-cycle statistic at the end that needs no period promise.

## 1. An exact average using small positive weights

We construct a polynomial bound $B$ and positive rational weights $w_j$ for $1\le j\le B$ satisfying
$$
              \sum_{j\le B,\,a\mid j}w_j=B/a
                   \qquad(1\le a\le P).
$$

Choose $P+1$ distinct primes greater than $P$, each polynomially bounded in $P$, and take $B$ to be $P$ times the largest. Trial division and the elementary prime counting bounds suffice. Start with weight one at every index. For each $a\le P$ the desired increment on multiples of $a$ is $\epsilon_a=B/a-\lfloor B/a\rfloor$. Put
$$
                      b_j=\sum_{v\le P/j}\mu(v)\epsilon_{jv}
                       \qquad (1\le j\le P).
$$
By divisor inversion $\sum_{a\mid j,\,j\le P} b_j=\epsilon_a$ and $|b_j|\le P$. For a given $j\le P$, add $b_j/(P+1)$ to the weights at the $P+1$ indices $j\pi$ for the chosen primes $\pi$. These indices are pairwise distinct over all $(j,\pi)$ by unique factorization. For divisors up to $P$ their divisibility pattern is that of $j$. The resulting weights are all at least $1/(P+1)$, with the desired sums including $a=1$. Their rational bit lengths are polynomial. Thus $\lambda_j=w_j/B$ form a probability distribution, $\lambda_j\ge\eta=1/(B(P+1))$.

For any prime $\ell>P$, each cycle of length $a\le P$ contributes $a$ fixed components when $a\mid j$ and zero otherwise to $c_{i,\ell j}$. Consequently
$$
                     \sum_{i,j}\lambda_j c_{i,\ell j}=A.           \tag{1}
$$
The averaging requires no common splitting degree.

## 2. Forcing every record simultaneously

Let $n_i$ be the sum of the three slot dimensions, $a_i$ the sum of their squares, and $M_i=3^{a_i}$. We use the [connected order bounds](../PrimeFieldsAndTensorStabilizerOrders/Polynomial.md). For $Q=q^v$,
$$
               c_{iv}\le M_i,\qquad
       \left|h_{iv}/Q^{d_i}-c_{iv}\right|\le M_i 2^{n_i}/Q.
$$
Indeed affine Bézout bounds components by the cubic equations in $a_i$ variables, and passing to the invertible open set cannot split an irreducible component. By [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) each fixed component contributes the connected reduced order. The split unipotent radical contributes its dimension power. The [Steinberg order formula](https://www.math.uni-bielefeld.de/~baumeist/sommerschule/michel2.pdf#page=4) for the reductive quotient gives after normalization a product of at most $n_i$ factors $1-\zeta Q^{-b}$ with $b\ge1$ and $|\zeta|=1$, since the rank is at most $n_i$. Expansion gives the displayed bound. Nilpotents do not affect rational points.

Choose a common prime $\ell>P$ with $q^\ell>32\eta^{-1}\sum_i M_i2^{n_i}$, also satisfying [single-extension descent, Theorem 1](../PrimeFieldsAndTensorStabilizerOrders/Base.md) for all formats. Explicitly for $q=p^f$ require $\ell>\max_i n_i+1$, $\ell\ne p$ and $\operatorname{ord}_\ell(p)>f\max_i a_i$. Primes excluded by the order condition divide a product of polynomial bit length. Hence the choice and all extensions have polynomial degrees. Use the [tower construction](../PrimeFieldsAndTensorStabilizerOrders/Polynomial.md) with unique arithmetic transcripts.

Guess one divisor record $m_{ij}\mid h_{i,\ell j}$ for each $i,j$. From $m_{i1}$ extract the largest integer $d'_i\ge0$ such that $q^{\ell d'_i}\le 2m_{i1}$. For the full order this equals $d_i$ by the displayed bounds and $c_{i,\ell}\ge1$. For any valid record it is at most $d_i$. Require $\sum_i d'_i=D$, which forces each dimension. Then require
$$
         \left|\sum_{i,j}\lambda_j
              \frac{m_{ij}}{q^{\ell j d'_i}}-A\right|<\eta/8 .       \tag{2}
$$
Full records pass with error below $\eta/32$ by (1). If any record is proper, its term before weighting drops by at least $(1-\eta/32)/2$ since the quotient is at least two. All other terms can only drop, so (2) fails. Exactly one tuple survives. These checks use rational arithmetic on polynomially many numbers of polynomial bit length.

Round each normalized full order to get $c_{i,\ell j}=c_{ij}$ for $j\le P$. Möbius inversion gives the number of cycles of length $a$ as $a^{-1}\sum_{j\mid a}\mu(a/j)c_{ij}$. Apply the cited exact descent to $h_{i,\ell}$ to get $h_{i1}$. This proves the theorem.

In particular take the batch of three ordinary sources $X,Y,X\oplus Y$ from [Orders, Section 3](Orders.md), adding the original unencoded source for the determinant step if needed. On any family with the period bound and the two aggregate statistics available unambiguously for this batch, ordinary comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$. With the successive character and comparison hypotheses there, both decisions have this placement, including the case of a failed determinant constraint.

## 3. A statistic without a period bound

For a fixed polynomial cutoff $P$ take $\eta=1/(4P^2)$ and choose $\ell$ as in Section 2 before requesting the statistic. Let $a_{ij}$ count length-$j$ cycles of **$F^\ell$** on $\Gamma_i$. Instead of $A$ use $A'=\sum_i\sum_{j=1}^{P}a_{ij}/j$. This convention matters since long cycles of $F$ could shorten under the power. Then
$$
           A'=\sum_i\sum_{j=1}^P \lambda'_j c_{i,\ell j},\qquad
           \lambda'_j=j^{-2}\sum_{v\le P/j}\frac{\mu(v)}{v^2}.
$$
This follows by the same inversion. The weights sum to one by the identity on one fixed point and exceed $1/(4P^2)$ since $\sum_{v\ge2}v^{-2}<3/4$. Use that lower bound for $\eta$ in the choice of $\ell$ and (2). This recovers all base orders as before, without any bound on long cycles. The conclusion about cycle counts now concerns the first $P$ lengths for $F^\ell$ only.
