# Linear cost per copy in the quantum permutation bound

Write $M=t2^w$. For the very same $d,w$ in the [signed predictor theorem of Claude, note 000139](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/oracles.tex), the quantum permutation bound holds for

$$
 s\le c\,d^4 wM
$$

gates, with an absolute $c>0$, at mean correlation threshold $2^{-M/d}$. This replaces the $d^3wM$ budget in the [quantum theorem](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/quantum.tex). It also removes the $\log q$ factor from that source's lemma on preserving one correlation with $q$ copies. We use its observable and trace argument. The change is how the repeated entries of a local operator are represented.

## Correlation lemma

Use the source model of two-qubit channels with input-independent advice, classical fan-out and a single classical output. Write $b(x)$ for the expected sign of the output of a circuit with at most $s\ge1$ gates. For every real weight function $\varphi$ on its finite input space, let $\gamma=\sum_x\varphi(x)b(x)$. For every sufficiently large power of two $q$, there exists a [signed sum](Direct.md) $P$ of size at most $Csq$, bounded in absolute value by one on every input, such that

$$
 \sum_{x_1,\ldots,x_q}\left(\prod_i\varphi(x_i)\right)P(x_1,\ldots,x_q)
 \ \ge\ 2^{-Cs}\gamma^q .
$$

The constants are absolute. Small powers $q\ge2$ can be included by increasing $C$ using the source lemma.

**Trace reduction.** As in steps 1 and 2 of the cited quantum proof, at most $2s+1$ advice qubits are used. Retain their reduced state $\rho$. Prepare computational basis inputs as needed, copy classical wires coherently in the computational basis, and retain the purifying environments of channels. Keeping the original classical records defers their measurements. A two-qubit channel has a dilation with at most sixteen Kraus operators, hence needs at most four environment qubits. With $V_x$ the resulting isometry and $Z$ the output sign observable, set $H_x=V_x^\dagger ZV_x$. We have $b(x)=\operatorname{Tr}(\rho H_x)$. Each $H_x$ is a product of $m=O(s)$ local contractions with fixed wiring, each mapping at most six qubits to at most six and depending on at most one input bit.

The Hermitian matrix $H=\sum_x\varphi(x)H_x$ has an eigenvalue of magnitude at least $|\gamma|$. Since $q$ is even, averaging the diagonal of $H^q$ gives a basis vector $y$ with

$$
 \langle y|H^q|y\rangle\ge 2^{-2s-1}\gamma^q.
$$

Expand this diagonal entry. We must represent the real part of $\langle y|H_{x_1}\cdots H_{x_q}|y\rangle$. Group together corresponding local operators across the $q$ copies, leaving the endpoints exact. The groups index entries of the path sum. The chronological order of operations is unchanged.

## A representation of a repeated local table

Fix one group. Include the possible input bit as a table index together with the output and input basis indices of its local matrix. There are at most $2^{13}$ entries. Let $T$ be the array, indexed by $q$ such indices, of products of the corresponding $q$ complex entries. We construct a random table $\widetilde T$ with the following three properties.

1. Its expectation is $T$ entrywise.
2. Every realization has $\sum_\nu |\widetilde T(\nu)-T(\nu)|\le1$, summing over all joint indices including possible input values.
3. For every fixed realization, a requested entry is $2^{-256q}$ times a sum over $O(q)$ bits of values in $\{0,1,-1,\mathrm i,-\mathrm i\}$ computed by $O(q)$ binary gates. At least $256q$ bits are summed.

**Compressing repeated factors.** For each of the $q$ entries choose its real or imaginary component by one summation bit. Collect the signs and powers of $\mathrm i$ into a phase modulo four. There are at most $2^{14}$ types of absolute real components, counted by table index and component choice. Count the multiplicity of each type with balanced binary adders. The cost per type is $O(q)$ since level $j$ uses $O(qj/2^j)$ gates. Thus each component product in absolute value is a product of at most $K=2^{14}(1+\log q)$ selected constants of the form $a^{2^j}$ with $0\le a\le1$, selected by multiplicity bits.

Fix binary expansions of these constants using digit positions $l\ge0$ of weight $2^{-l}$, using just position zero for one. An inactive factor contributes one with the unique choice $l=0$. Expand the product by summing over one occupied digit per active factor, keeping only choices of total position $D\le B=256q$. The discarded absolute mass per component choice is bounded by

$$
 \sum_{\sum l_i>B}2^{-\sum l_i}
 \le 2^{-B/2}(1-2^{-1/2})^{-K}.
$$

This follows by taking half the exponent out of the sum and extending the remaining geometric series. There are $2^q$ component choices, so for sufficiently large $q$ the entrywise error of the truncated table $T_0$ is at most $2^{-100q}$.

**Cost of the digit tables.** Each fixed digit string of length $B+1$ can be accessed in $O(q/\log q)$ gates. To see this, pad to a power of two and let $n$ be the number of index bits. Split off $l$ low bits with $n/4\le2^l\le n/2$. Generate all indicators of high strings by a binary prefix tree in $O(2^{n-l})$ gates. Generate every Boolean function of the low string by its truth table in $O(2^{2^l}2^l(l+1))$ gates total. Each high string selects a fixed one of these functions by wiring. Gate with its indicator and take the disjunction. The total is $O(2^n/n)$, as asserted.

There are $O(\log q)$ such tables, so the total cost is $O(q)$. Indices beyond $B$ are rejected. Adding the positions and testing the cutoff costs $O(\log^2 q)$ gates with sufficient bits for the full sum. Use $B$ additional bits and require their first $D$ bits to vanish, giving weight $2^{-D}$ after normalizing by $2^B$. A one-hot decoder for $D$ built as a prefix tree followed by suffix ORs generates the mask in $O(B)$ gates. This proves property 3 for $T_0$.

**Exact expectation.** Split each residual entry $T-T_0$ into its real and imaginary coordinates. The sum of absolute coordinates is at most $2\cdot 2^{13q}2^{-100q}$. Set $\lambda=2^{-20q}$. For each nonzero coordinate of magnitude $v$, with probability $v/\lambda$ choose just that coordinate and add $\lambda$ in its signed real or imaginary direction to $T_0$. Otherwise add nothing. The probabilities sum to less than one for large $q$. This proves property 1, and the total absolute discrepancy is at most the preceding residual bound plus $\lambda$, proving property 2.

For a fixed outcome only one joint index need be hardwired. Test it by equality in $O(q)$ gates. Use a separate summation branch, forcing unused component and digit guesses to zero, and require the first $20q$ of the same $B$ weight bits to vanish. Disable this branch for the zero correction. This proves property 3 for every realization. The real probabilities serve only to establish existence.

## Why interleaving costs no additional factor

Choose the tables independently across the $m$ groups. The contracted scalar is multilinear in these tables, so its expectation is the original scalar. To bound every realization, expand each sampled table as its original product plus its error. For a fixed subset of groups using errors, expand each error into single-entry arrays. The absolute coefficients for each error sum to at most one.

A single joint entry factors into one matrix unit per occurrence at its original time, together with indicators for any specified input bits. Once the input is fixed, each replacement is a contraction or zero. All untouched groups already factor into local contractions. The chronological product between the unit endpoints thus has modulus at most one. Summing absolute coefficients preserves this bound for the subset. Summing over subsets gives at most $2^m$.

Take the real part and divide by $2^m$. The resulting function is bounded pointwise. Its expected weighted correlation is at least $2^{-m-2s-1}\gamma^q$, so fix one realization attaining at least this value. To form the signed sum, sum over the computational basis paths of the local operators, using one bit per new wire and reusing the same index along idle wires. There are $O(sq)$ bits. Endpoint indices are fixed or checked for equality. Apply property 3 to each group, multiply phases modulo four with a zero flag, and take the real part. The denominator exponent is $256qm+m$, using $m$ extra guesses forced to zero for the final scaling. Both gate and bit budgets are $O(sq)$. This proves the lemma.

## Gate consequence

Use the distributions and fixed labels of the cited signed predictor theorem, for either of its allowed permutation models. In the single-permutation model there are $t$ independent uniform permutations on $2^w$ positions, uniform independent word arrays $Y,Z$, and the target sign is $(-1)^{\langle\pi Y,Z\rangle}$. The predictor sees the permuted labels and the arrays. Mean correlation averages the absolute conditional correlation over permutations. The argument needs only closure of this distribution under concatenating independent batches, which also holds for the source's digit-wise permutations.

Suppose the quantum mean correlation is $\gamma\ge2^{-M/d}$. Give each permutation choice the sign of its conditional correlation. Weight each sample by that sign times the target sign and push the resulting signed probability measure onto circuit inputs. This is $\varphi$ and $\sum_x\varphi(x)b(x)=\gamma$. Choose a sufficiently large power of two $q$ with $qM/d\ge Cs$. The lemma gives a signed predictor on $qt$ blocks of size $Csq$ and mean correlation at least

$$
 2^{-Cs}\gamma^q\ge 2^{-2qM/d}.
$$

Indeed the product of the chosen signs depends only on the permutations, so taking absolute conditional correlations can only increase the weighted average. If $s\le d^4wM/C$, this contradicts the signed predictor theorem, which holds for every dyadic batch size at the same $d,w$.

In particular, with the width selector and padding of [the total language](Direct.md), bounded-error quantum circuits require $\Omega(n(\log n)^{4a/(a+J)})$ gates using the parameter choices in that paper. On the permutation slice, bounded error at most one third gives mean correlation at least one third. The improvement here is over the $d^3$ quantum budget, while the stronger full-exponent result in the companion argument concerns exact Boolean circuits on the total language.
