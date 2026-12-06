# Recovering integer factors from general linear group counts

**Theorem.** Integer factoring is deterministic polynomial-time Turing reducible to exact counting of ordinary strict isomorphisms of a diagram consisting of a single free module over $\mathbb Z/N$. The queries ask for $|\mathrm{GL}_j(\mathbb Z/N)|$ for $j=O((\log N)^2)$, with no arrows and no determinant constraints. More generally, for any finite commutative ring of known order, these counts recover the multiset of sizes of its residue fields and the order of its Jacobson radical. With [the prime-primary counting algorithm](PrimaryRings.md), factoring and arbitrary finite commutative ring strict determinant counting are deterministic polynomial-time Turing equivalent in the explicit additive-presentation model.

Let $R$ be finite commutative, $|R|=N$, with residue field sizes $q_1,\ldots,q_r$, repeated according to factors. The case $N=1$ is immediate. Reduction from $\mathrm{GL}_j(R)$ to $\mathrm{GL}_j(R/\operatorname{rad}R)$ is onto with kernel $1+M_j(\operatorname{rad}R)$. The finite-field order gives
$$
 G_j=|\mathrm{GL}_j(R)|=N^{j^2}
       \prod_{i=1}^r\prod_{b=1}^j(1-q_i^{-b}),\qquad
 U_j=\frac{G_j}{N^{2j-1}G_{j-1}}=\prod_{i=1}^r(1-q_i^{-j}),
$$
where $G_0=1$. These formulas use only the semisimple quotient and the radical order. Each $q_i$ divides $N$, each is at least two, and $r\le\log_2N$.

Write $S_a=\sum_i q_i^{-a}$ and $f(m)=-\log U_m$. The convergent logarithmic series gives $f(m)=\sum_{k\ge1}S_{mk}/k$. Möbius inversion yields
$$
 S_a=\sum_{k\ge1}\frac{\mu(k)}{k}f(ak).
$$
Indeed the coefficient of $S_{a\ell}$ in the double sum is $\ell^{-1}\sum_{k\mid\ell}\mu(k)$. Absolute convergence follows from $f(m)\le2r\,2^{-m}$. This step separates individual field sizes from the products through which they appear in the oracle outputs.

Let $L=\lceil\log_2(N+1)\rceil$ and query $G_j$ through $M=L^2+3L+10$. For $1\le a\le L$, truncate the inverted sum at $ak\le M$ and compute the needed logarithms to absolute error $2^{-B}$ with $B=M+2L+10$. The tail is at most $2r\,2^{-M}$ and the accumulated evaluation error at most $M2^{-B}$. Thus after multiplying the answer by $N^a$ the absolute error is less than $1/4$. The nearest integer is exactly
$$
 T_a=N^aS_a=\sum_i (N/q_i)^a.
$$
All these steps can use just rational arithmetic and certified rounding. Multiply the positive rational $U_m$ by an appropriate power of two to put it in $[1/2,1]$ and evaluate $-\log u=\sum_{j\ge1}(1-u)^j/j$ with its geometric tail bound on that interval. Use the same expansion for $\log 2$ and budget the precision for the shift, which has at most $O(L)$ magnitude. Each $G_j$ has at most $O(j^2 L)$ bits, and a polynomial number of terms in the Taylor series suffices at the stated precision.

The $T_a$ are the first $L$ power sums of the $r$ positive integers $N/q_i$ padded with $L-r$ zeros. Newton's identities recover their integer monic polynomial, of degree $L$ and polynomial coefficient bit length. Factor it into integer linear factors by deterministic polynomial-time real root isolation with square-free decomposition; isolating each distinct root to interval width less than one identifies the integer, and the square-free decomposition gives its multiplicity. Ignore the zero roots and read off the $q_i$. Then $|\operatorname{rad}(R)|=N/\prod_i q_i$. When $R=\mathbb Z/N$ the $q_i$ are exactly the distinct prime factors of $N$, and trial division by these known primes recovers their exponents. Thus the oracle lower bound is deterministic and uses only polynomial-bit exact counts. [Sagraloff and Mehlhorn, computing real roots of real polynomials](https://arxiv.org/abs/1308.4088)

This proof uses several ranks of free-module counts. It does not rely on a deterministic factorization reduction from the single rank-one value $|\mathrm{GL}_1(\mathbb Z/N)|=\varphi(N)$.

## Determinant-one queries and general finite associative rings

The lower bound still holds if the oracle only returns determinant-one counts. The determinant is onto for each positive rank by diagonal matrices, so the ratio of two consecutive determinant-one counts gives $U_j$ for every $j\ge2$ after the same normalization. In the reconstruction use only $U_{2a k}$, obtaining the power sums of $(N/q_i)^2$ instead of $N/q_i$. Double the query limit and logarithm precision if needed to keep the rounding proof unchanged. Isolate the integer square roots of the recovered positive root values before dividing $N$.

The same lower bound gives a deterministic reduction from factoring to computing the order of the unit group of an arbitrary finite associative unital ring, since $\mathrm{GL}_j(\mathbb Z/N)$ is the unit group of the explicitly presented matrix ring. Conversely with an integer factoring oracle split any explicit finite associative ring by the primary idempotents of its central characteristic subring. In each $p$-primary part, reduce by $pR$, a nilpotent ideal. Over $\mathbb F_p$ compute the radical using left regular multiplication and the usual radical algorithm. Count the semisimple factors by the unsplit-center algorithm on the regular module, and multiply their general-linear group orders by the radical cardinality. This proves deterministic polynomial-time Turing equivalence for this unit-order problem. Hofmann's Proposition 6.1 gives the probabilistic equivalence, including the case of cyclic rings, where rank one gives only $\varphi(N)$. The present deterministic reduction allows matrix-ring queries. [Hofmann, Proposition 6.1](https://arxiv.org/pdf/2506.00266#page=10)
