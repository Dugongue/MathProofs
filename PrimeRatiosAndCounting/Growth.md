# Growth of distinct words via maximum cycle means

Let $A$ be a finite nondeterministic automaton with an explicit table and no silent moves. Put $c_m=|L(A)\cap\Sigma^m|$ and $\lambda=\limsup_{m\to\infty}c_m^{1/m}$. Each word counts once regardless of its number of accepting paths.

**Theorem.** There is a randomized approximation algorithm for $\lambda$ with relative error $1/k$ and failure probability at most $2^{-s}$, in time polynomial in the table size and the unary parameters $k\ge2,s\ge1$. At growth rate zero it returns zero deterministically. The result extends to sums of nonnegative rational matrix weights over distinct accepted words.

This answers the approximation alternative of [MathOverflow 199797](https://mathoverflow.net/questions/199797) in the model of the [Left to Solve statement](https://lefttosolve.com/p/mo-199797). Its reductions by bigdegenenergy and EliasCombarro include work on slow growth and finite languages. Our proof uses the fixed-length counting theorem of [Arenas, Croquevielle, Jayaram and Riveros](https://arxiv.org/abs/1906.09226). The estimate below converts a constant factor for short blocks into arbitrarily high relative precision for the rate.

## A finite bound at every length

Retain only states reachable from a start and able to reach a final state. If there is no directed cycle the language is finite. Otherwise let $n$ be the remaining number of states. Fix any block length $L\ge1$. Define $B_{ij}$ as the number of distinct length-$L$ words labelling at least one path from $i$ to $j$. In the graph of positive entries let $M$ be the maximum over simple directed cycles of the geometric mean of their edge weights. There is a cycle by sampling a repeated original cycle every $L$ letters. Then

$$
 M\le\lambda^L\le nM.
$$

For the lower bound take a maximizing cycle of length $d$ and repeat it $t$ times. Choose one word independently on each edge. Fixed block boundaries make the resulting $M^{dt}$ strings distinct. Add fixed paths at both ends to obtain accepted words of length $Ldt+O(1)$. Taking roots along this subsequence proves the lower bound even for a periodic language.

For the upper bound split length $Lt+r$, $0\le r<L$, into $t$ full blocks and a suffix. There are at most $n^{t+1}$ boundary state sequences. For each, multiply the corresponding entries and allow up to $|\Sigma|^r$ suffixes. Removing simple cycles leaves fewer than $n$ edges, so the product is at most $M^t(\max B_{ij})^n$ since $M\ge1$. The factor after $M^t$ is fixed as $t$ grows. Taking roots proves the bound.

## Computing the approximation

Set $L=8k\lceil\log_2(2n)\rceil$. Determine the support of $B$ exactly by length-$L$ reachability. For each positive entry run the cited counting scheme with the corresponding single start and end, relative error $1/2$, and amplify by independent medians to failure probability at most $2^{-s}/n^2$. This takes $O(s+\log(2n))$ repetitions per entry by the binomial tail bound. Clamp estimates to $[1,|\Sigma|^L]$. With probability at least $1-2^{-s}$, simultaneously

$$
 B_{ij}/2\le\widehat B_{ij}\le2B_{ij}.
$$

The estimated maximum cycle mean $\widehat M$ is then between $M/2$ and $2M$. Thus $z=\widehat M^{1/L}$ differs from $\lambda$ by a factor at most $(2n)^{1/L}\le e^{1/(8k)}\le1+1/(4k)$ in either direction.

For each start and each $d=1,\ldots,n$ use dynamic programming to maximize the product of estimated entries along length-$d$ walks back to that start. A state update maximizes the previous product times the last edge over all predecessors. Take the maximum $1/(Ld)$ power of these closed-walk products. This gives $z$ because every closed walk decomposes into simple cycles. Compare candidates by cross powers of degrees at most $n$. All products and powers have polynomial bit size. Use bisection on $[1,|\Sigma|]$ with exact rational power comparisons, outputting a dyadic within $1/(4k)$ of $z$. As $\lambda\ge1$, the combined error is at most $\lambda/k$.

Use the bit-model counting scheme with constant success above one half. An expected polynomial time bound also suffices by truncating each trial at a large fixed multiple of its expectation bound, using Markov's inequality before amplification. Outputs have polynomial bit length under the time cap. Pad the independent random bits to a single polynomial in the encoded instance length with nonnegative integer coefficients, ignoring unused bits. Unary dimensions, explicit tables and unary parameters give a unique prefix parse. Malformed inputs or insufficient tapes can return zero. Write the dyadic exponent in unary followed by a zero and the numerator in little-endian binary. Simulate a deterministic tape computation on the instance and random bits with two finite-alphabet stacks per tape, storing the two sides of the head and keeping its current symbol in finite control. Initialization and final output reversal cost at most polynomial time. Thus counting the successful padded random strings gives the required success inequality.

## Matrix weights

Assign to each letter a nonnegative rational square matrix $T_a$ of common size and take nonnegative rational vectors $u,v$. Replace $c_m$ by

$$
 \sum_{a_1\cdots a_m\in L(A)\cap\Sigma^m}u^\top T_{a_1}\cdots T_{a_m}v.
$$

Clear all matrix denominators with a common integer $D$ of bit length at most the sum of input denominator lengths plus one. This multiplies the rate by $D$. Replacing positive endpoint weights by one changes each sum by at most fixed multiplicative factors and preserves zeros.

Decorate each letter by the source and target indices of a positive entry in its scaled matrix and by an integer tag from zero through that entry minus one. Enforce successive index matching and the endpoint supports. The number of decorated words accepted after projection to $A$ equals the scaled sum with normalized endpoints. Different index paths are intentionally distinct, while different paths of $A$ for a fixed decorated word still count once.

Use fixed-width binary fields for letters, indices and tags, of total width $b\ge1$ per decorated letter. A polynomial-size automaton checks the fields by retaining the letter and indices and comparing the tag bit by bit with the corresponding bound. Take its product with the simulation of $A$, moving $A$ on completion of each block. This avoids enumerating the potentially exponential tag alphabet. The binary language has rate $\mu$ satisfying $\mu^b=D\lambda_{\rm weighted}$, since only multiples of $b$ can be accepted. Use parameter $8bk$ in the preceding algorithm and return its estimate raised to $b$ divided by $D$. The upper factor is at most $e^{1/(8k)}$ and the lower factor at least $1-1/(8k)$ by Bernoulli's inequality. Round within $1/(4kD)$ if needed, using that a positive scaled rate is at least one and preserving zero. All bit lengths remain polynomial.
