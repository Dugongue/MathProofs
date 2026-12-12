# An NP-complete question about loss of radical degree at a moving cyclotomic level

**Conditional written theorem.** Assume only rational abc in the form stated in [OpenAI's abc manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf). The argument for this family does not require the general truncated Vojta inequality. We use the elementary Kummer and binary support arguments of [weighted thresholds](../WeightedCodesForCyclotomicRadicalDegreeLoss/).

An input consists of a binary $k\times s$ matrix $A$ whose first $s\ge1$ rows are the identity, and integers $1\le b\le s$ and $0\le d\le k$. The numbers to be tested are represented by this matrix, with the fixed rule
$$
a_j(t)=\prod_{i=1}^k (2^t+2i-1)^{A_{ij}}.
$$
For a positive integer $t$, say there is a loss if some positive integer $m$ with $m^2\le 2^{(2d+1)t}$ satisfies
$$
[\mathbb Q(\mu_m,a_1(t)^{1/m},\ldots,a_s(t)^{1/m}):\mathbb Q(\mu_m)]\le m^s/2^b.
$$

The following languages coincide and are NP-complete under deterministic polynomial-time many-one reductions.

* There is a loss for infinitely many $t$.
* There is a loss for every sufficiently large $t$.

This holds already for $b=1$. The quantifiers over $t,m$ are part of the property being decided. Neither integer is part of the finite input. The polynomial-time verifier needs only binary linear algebra.

## Why rational abc suffices

For fixed $i$ put $u_i=2i-1$ and $z_i=2^t+u_i$. Apply abc to the coprime triple with summands $2^t$ and $u_i$. For each $\epsilon>0$,
$$
\log z_i\le (1+\epsilon)(\log(2u_i)+\log\operatorname{rad}(z_i))+O_\epsilon(1).
$$
Since $\log z_i=t\log 2+O_i(1)$, the log radical is $t\log 2+o(t)$. The sum of log primes with order at least two is at most $\log z_i-\log\operatorname{rad}(z_i)=o(t)$. A prime dividing two factors divides the nonzero fixed difference of their offsets. Thus for each factor the primes dividing it exactly once and dividing none of the others have log product $t\log 2+o(t)$. All these statements concern a fixed input as $t$ grows.

Let $D_b$ be the minimum support size of a $b$-dimensional subspace of the binary column code of $A$. We claim the least exponent producing the degree inequality, ignoring the bound on $m$, has base-two logarithm $D_b t+o(t)$. Here are the steps to isolate the dependence on abc.

1. At the exclusive primes of the identity rows a product with exponent vector $e$ has valuations $e_j$. If the product is an $m$th power in the cyclotomic field, [abelian descent](../SimultaneousRadicalDegreesOverMaximalAbelianExtensions/) forces each $e_j$ divisible by $m/\gcd(m,2)$. Hence a loss requires even $m$. By Kummer theory the loss factor is the size of the binary kernel consisting of $x$ for which the square root of $\prod a_j(t)^{x_j}$ lies in the cyclotomic field.
2. For any $b$ independent such vectors, every exclusive prime of every row in the union of the supports of their images under $A$ ramifies in one of these square-root fields. All these primes divide $m$. The preceding estimate gives the lower bound.
3. For a subspace realizing $D_b$, take eight times the product of the $z_i$ on its support as $m$. The cyclotomic field then contains all the corresponding square roots by quadratic Gauss sums, as in the weighted threshold proof. All products for that subspace differ from products of the indicated factors by rational squares. This gives the upper bound.

Since $D_b$ is integral, the gap of one half in the input threshold makes both languages exactly the test $D_b\le d$. A certificate is a list of $b$ independent binary vectors of length $s$ whose images have union of supports of size at most $d$. Rank, matrix products and support size are computable in polynomial time. For hardness use [Vardy's minimum distance theorem](https://doi.org/10.1109/18.641542). By elimination and coordinate permutation a binary linear code given by a generator matrix of positive rank can be placed in the stated systematic column form in polynomial time, preserving minimum distance. Zero-rank or out-of-range trivial instances can be handled directly. Take $b=1$. This proves both assertions.

The argument also gives the exponential rate of the number of witnessing exponents when $D_b\le d$. It is $d+1/2-D_b$ in base two per unit $t$. Indeed all multiples of the constructed exponent still work. Conversely for each qualifying subspace every witness is a multiple of the product of the exclusive primes on its support, and there are only finitely many subspaces for the fixed input. The matching bounds follow by counting multiples.
