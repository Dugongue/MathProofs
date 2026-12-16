# One relative threshold for integral asymptotic tensor rank

Fix rational constants $1<c<C$. We show that, in unbounded dimensions, distinguishing integral asymptotic rank at most $c$ times the largest flattening rank from at least $C$ times that rank is equivalent to computing integral asymptotic rank to arbitrary precision. The comparison tensors have an entry one. The reduction preserves binary entries when the input is binary. Only genuine grouped powers, direct sums and diagonal tensors occur.

## 1. An exact identity

Let $T$ be a nonzero integral three-way tensor. Write $R_{\mathbb Z}$ for the least number of simple terms with integer factors, $T^{[n]}$ for the grouped power and

$$
x(T)=\widetilde R_{\mathbb Z}(T)=\lim_{n\to\infty}R_{\mathbb Z}(T^{[n]})^{1/n},
\qquad f(T)=\max_i\operatorname{rank}_{\mathbb Q}\operatorname{Flat}_i(T).
$$

Submultiplicativity gives the limit as an infimum. We have $f(T)\le x(T)$ by flattening each power. A direct sum uses disjoint coordinates in every mode. Write $I_s$ for the diagonal tensor with $s$ ones. For integers $b,k,s\ge1$, put

$$
A=(I_b\otimes T^{[k]})\oplus I_s .
$$

Then, abbreviating $x=x(T)$ and $f=f(T)$,

$$
x(A)=bx^k+s,\qquad f(A)=bf^k+s. \qquad (1)
$$

The second identity holds mode by mode before taking the maximum. For context, the spectral formula over a commutative ring including $\mathbb Z$ is given in [K. Sheshadri, *Coefficient-space computation and arithmetic tensor complexity*, Theorems 2.4 and 2.6](https://arxiv.org/pdf/2612.00999#page=15), using the Strassen preorder on positive tensors. In that setting normalized spectral characters take the value $b\varphi(T)^k+s$ on $A$ and the maximum gives (1). We give an elementary proof covering arbitrary nonzero integral $T$, including when $T$ itself need not dominate the unit.

**Replication lemma.** For every nonzero integral tensor $B$ and integer $m\ge1$,

$$
R_{\mathbb Z}(I_m\otimes B)\ge m\,x(B).
$$

Indeed, write $r=R_{\mathbb Z}(I_m\otimes B)$, so $r\ge m$ by flattening. If $a_n=R_{\mathbb Z}(B^{[n]})$, tensoring its decomposition with $B$ gives $a_n$ copies of $B$ to evaluate by restriction. Group them into batches of $m$, adding zero outputs to the last batch if necessary. Thus $a_{n+1}\le r\lceil a_n/m\rceil\le (r/m)a_n+r$. Iteration gives $a_n\le(a_1+nr)(r/m)^{n-1}$, proving the claim.

In $A^{[n]}$ the words using the first summand $j$ times form a direct sum of $\binom nj b^j s^{n-j}$ copies of $T^{[kj]}$. Keeping those blocks alone and applying the replication lemma bounds the rank below by $\binom nj (bx^k)^j s^{n-j}$. At $j=0$ use the scalar unit. The largest such term is at least $(bx^k+s)^n/(n+1)$. For the upper bound, given $\epsilon>0$ there is a constant $K_\epsilon\ge1$ with $R_{\mathbb Z}(T^{[kj]})\le K_\epsilon(x+\epsilon)^{kj}$ for all $j\ge0$. Summing the costs of all blocks gives $K_\epsilon(b(x+\epsilon)^k+s)^n$. Take roots and then let $\epsilon$ decrease to zero. This proves (1) without assuming additivity of finite tensor rank.

## 2. Calibration and the gap

For any rational $q>f$, choose $k$ such that $(q/f)^k>c$. Write the positive rational

$$
\frac{s}{b}=\frac{q^k-cf^k}{c-1}
$$

in lowest terms. By (1),

$$
\frac{x(A)}{f(A)}-1=(c-1)\frac{x^k-f^k}{q^k-f^k}. \qquad (2)
$$

Thus the three comparisons of $x$ with $q$, including equality, are exactly the corresponding comparisons of $x(A)$ with $c f(A)$. This is a single computable transformation for all $q>f$. It makes no claim about the exact test $x=f$.

For rational $t>q$, choose $k$ also satisfying

$$
(t/q)^k\ge \frac{C-1}{c-1}.
$$

If $x\le q$ then $x(A)\le c f(A)$. If $x\ge t$ then the quotient on the right of (2) after the factor $c-1$ is at least $(t/q)^k$, by cross multiplication, hence $x(A)\ge C f(A)$. An explicit sufficient choice is

$$
k=1+\left\lfloor\max\left\{
\frac{\log c}{\log(q/f)},
\frac{\log((C-1)/(c-1))}{\log(t/q)}
\right\}\right\rfloor .
$$

One may simply search by rational comparison to avoid rounding. For $q=u/v$ and $c=h/l$ in positive integers, unreduced values $b=(h-l)v^k$ and $s=l u^k-h(fv)^k$ suffice. If $T$ has dimensions $d_i$, those of $A$ are $bd_i^k+s$. In particular this is a computability reduction. Explicit dense output can be very large. If all the input flattenings have full row rank over $\mathbb Q$, so do the output flattenings.

## 3. Uniform computation

The following are equivalent for arbitrary nonzero integral three-way tensors. They are also equivalent with all inputs and queries restricted to binary tensors.

1. There is an algorithm approximating $x(T)$ within any prescribed positive rational error.
2. There is a decision procedure on the promise $x(A)\le c f(A)$ or $x(A)\ge C f(A)$, even if it is required only for $A$ containing an entry one.
3. There is a procedure on tensors containing an entry one that halts whenever $x(A)\ge C f(A)$ and never halts when $x(A)\le c f(A)$.

Approximation to error $(C-c)f(A)/4$ solves the promise, and a promise decision gives the one-sided procedure. To prove the converse, enclose $x$ in $[f,U]$, with $U$ the number of nonzero entries of $T$. Stop if the interval is already sufficiently short. Otherwise let $q<t$ be its internal trisection points and build $A$ as in Section 2. Dovetail the one-sided procedure on $A$ with a search for an integer $n\ge1$ and an explicit integral decomposition of $T^{[n]}$ of length strictly below $t^n$. This search succeeds exactly when $x<t$, by the infimum formula. If it succeeds, keep the lower two thirds. If the one-sided procedure halts, then $x>q$, so keep the upper two thirds. At least one search terminates since $x\ge t$ guarantees the second type of certificate. Both conclusions are safe on the gap. The interval contracts by a factor $2/3$ at each step.

For example, a decision procedure only for ratios at most two versus at least three would suffice for arbitrary numerical precision. A consequence is uniform computation of the integral bilinear matrix multiplication exponent, since it equals $\log_2 x(M_2)$ for the binary tensor $M_2$ of two-by-two matrix multiplication. Indeed $M_2^{[n]}$ represents side $2^n$, and padding to the next power of two changes size by less than a factor of two. This implication gives neither such a procedure nor an exponent lower bound. If $x(T)=f(T)$ for every input, all these promises have only the low case.

[Overview and companion proofs](README.md)
