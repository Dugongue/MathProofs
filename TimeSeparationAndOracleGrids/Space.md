# One polynomial-space language against many weighted tests

For each integer $d\ge 1$ and fixed integer $r\ge2$ there is a language decidable in deterministic space $O(n^d)$ with the following property. Give a deterministic multitape predictor $n^d$ arbitrary advice bits at length $n$. Let it either guess the language bit or abstain in worst-case time

$$
o(n^{2d}/\log^2 n).
$$

At every sufficiently large length, for every advice string, its absolute advantage over a fair guess on the $m>0$ inputs on which it predicts is at most

$$
 C_r(n^d/m)^{(r-1)/(2r)}.
$$

The predictor may itself decide which inputs to keep. The same language works for every predictor within this budget. We give a weighted form and a lower bound on the number of regions needed to dispatch separate rules.

We use the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf) and [Williams's square-root space simulation](https://arxiv.org/abs/2502.17779). Williams already obtained nearly quadratic worst-case time lower bounds for linear space. Here we seek simultaneous control of correlations on variable supports with advice and abstention.

## 1. Weighted statement

Let $s=s(n)\ge n$ be an integer computable in space $O(s)$. A fixed deterministic procedure computes any entry of an integer matrix having $2^n$ columns and $2^s$ rows in space $O(s)$ from $1^n$, the column and row. Entries have $O(s)$ bits. Let $a=(r-1)/(2r)$ and $K=4r$. There is a sign per column computable in space $O(s)$ such that simultaneously for every nonzero row $v$,

$$
 \frac{|\langle v,h\rangle|}{\|v\|_1}
 \le K\left(\frac{s}{m(v)}\right)^a,\qquad
 m(v)=\frac{\|v\|_1^2}{\|v\|_2^2}.
 \tag{1}
$$

Here $h$ is the sign vector and $m(v)$ is the effective support. Fewer rows may be padded with zeros. A constant factor increase in $s$ allows $2^{O(s)}$ rows.

## 2. Proof

Put $N=2^n$ and $L=(4r+6)s$. Choose independent uniform elements $u,b$ in $\mathbb F_{2^L}$ and assign

$$
 h_i=(-1)^{b\cdot u^i},\qquad 0\le i<N,
$$

with binary dot product on coefficient vectors and $u^0=1$. For every nonempty subset of indices the expected product of signs is at most $\epsilon=2^{-(4r+5)s}$ in absolute value. Averaging over $b$ gives zero unless the sum of the corresponding powers vanishes. This is a nonzero polynomial of degree below $N$, so the exceptional fraction is at most $N/2^L\le\epsilon$.

Scale a nonzero row to $w=v/\|v\|_1$. For any integer $j>0$,

$$
 \mathbb E|\langle w,h\rangle|^{2j}\le (2j/m(v))^j+\epsilon.
$$

Terms having only even multiplicities admit a pairing. Each pairing contributes at most $\|w\|_2^{2j}$ in absolute sum and there are at most $(2j)^j$ pairings. For the rest cancel even powers and use the bias estimate. The total absolute coefficient sum is one.

Set $R=m(v)/s$. For $R\le2$ inequality (1) is automatic. Otherwise put $j=\lceil 4rs/\log_2 R\rceil$. Since $2<R\le 2^n$,

$$
2j\le (8r+2)s,\qquad 4rs\le j\log_2 R\le (4r+1)s.
$$

By the moment bound, the probability of violating (1) is at most

$$
\left(\frac{2j}{K^2s}\right)^j R^{-j/r}
+\epsilon R^{2aj}\le 2^{-4s}+2^{-4s}.
$$

Indeed $2a-1=-1/r$ and $2a<1$. Summing over all rows gives strictly less than one. Varying the moment order with the support permits the same seed length at every density.

Search for the first good pair. Field arithmetic uses $O(L)$ bits. A monic irreducible polynomial of degree $L$ exists by the finite field theorem and can be found by trying monic candidates and divisors of degree at most $L/2$. Binary powering suffices for $u^i$. For each seed and row accumulate the signed sum and both norm sums in $O(s)$ bits. Raise (1) to power $2r$ and clear denominators to compare integers using only fixed powers. The search need not evaluate logarithms. Recompute the same seed to answer any requested column.

## 3. All fast predictors

Use (1) with $s=4n^d$. Each row encodes a machine description of at most $n^d$ bits and an advice word of at most $n^d$ bits by self-delimiting lengths and padding, for all large $n$. Invalid rows are zero. Simulate a fixed universal multitape machine for

$$
 T=\left\lfloor n^{2d}/\lceil\log_2(n+2)\rceil\right\rfloor
$$

steps on the description, advice and column. Return zero for timeout or abstention and the predicted sign otherwise. Choose a universal interpreter of two-tape machines. For each fixed simulated machine the overhead per step is constant depending on its description. Keep the transition table on a separate tape and scan it per step, encoding each simulated tape symbol in its own fixed-width block. Initialization takes linear time for fixed description.

The row procedure, including the cutoff, takes $O(T)$ time uniformly over descriptions. Use a binary countdown with amortized constant decrement cost and terminate the interpreter even during initialization. Pad the interpreter input to a fixed total length $B=8n^d$ and reject malformed padded inputs in $O(B\log B)$ time. The uniform time bound is $O(B^2/\log B)$. The theorem of Williams therefore implements this fixed procedure in $O(\sqrt{T\log T})=O(n^d)$ space. Apply it to the two Boolean output bits separately.

By [Hennie and Stearns](https://www.khoury.northeastern.edu/~viola/classes/papers/HennieStearns66.pdf), every fixed multitape predictor with the stated time bound has a two-tape implementation using $o(T)$ time, allowing $O(n^d)$ input preparation before conversion. Thus its predictions are included for all sufficiently large $n$ and every advice word. For rows with entries in $\{0,1,-1\}$ the effective support equals the number of predictions. Absolute advantage is half the normalized absolute correlation. This proves the opening claim with $C_r=K4^a/2$.

## 4. Pricing a partition

Suppose $M$ disjoint supports partition the $N=2^n$ inputs and one ternary prediction row covers each part, with zero outside that part. The list may be chosen afresh at each length. Each row must belong to the common matrix. No constraint on computing the list is needed. Summing (1) and using concavity gives overall absolute advantage at most

$$
 \frac{K s^a}{2N}\sum_{i=1}^M m_i^{1-a}
 \le\frac K2(sM/N)^a.
$$

Thus constant advantage requires $\Omega_r(N/s)$ parts for any fixed positive advantage. In the predictor model this order suffices even for exact answers. Partition lexicographically into blocks of $n^d/2$ consecutive indices rounded down to a power of two. Give a single fixed program the block prefix and the correct table for that block, using at most $n^d$ bits in total for large $n$ when $d\ge2$. The program checks the prefix and scans the table in $O(n^d\log n)$ time. For $d=1$ a prefix may use nearly the whole advice, so this matching upper bound is asserted only for $d\ge2$. The lower bound charges the description of each *masked* prediction. A free dispatcher choosing between two constants can encode the entire answer.

## 5. Advice is sharp in order at the same time budget

The constructed language belongs to $\mathrm P/\mathrm{poly}$ for every $d$. Advise the selected pair, the field polynomial and the coefficients needed to evaluate a power of $u$ modulo that polynomial. The description length is $O_r(n^d)$ and even naive binary powering takes polynomial time. For $d\ge2$, the **same** $o(n^{2d}/\log^2 n)$ prediction budget suffices with that advice length. Thus changing only the constant multiplying $n^d$ advice bits separates two regimes unconditionally.

Here are details of the time bound. Multiply two polynomials of length $L$ over $\mathbb F_2$ using the three-block evaluation and interpolation method over $\mathbb F_8$. Each multiplication of length $l$ splits the arguments into three blocks of length $\lceil l/3\rceil$, regarding the block shifter as an indeterminate. Evaluate the two quadratic polynomials at five distinct field elements. Multiply the five resulting pairs recursively and interpolate degree at most four, then shift blocks back and add overlaps. This uses fixed linear transformations on coefficient streams. A fixed number of tapes suffices by storing pending sibling inputs and results as a stack of delimited strings, scanning and copying each node's $O(l)$ symbols a bounded number of times plus counters. Even allowing $O(l\log(l+2))$ overhead per node, padding the initial length to a power of three gives $O(L^\alpha)$ time where $\alpha=\log_3 5<3/2$ by summing the recursion.

For the monic modulus $P$ of degree $L$, advise the inverse of $X^LP(X^{-1})$ modulo $X^L$. Its constant term is one. Given a product $B$ of degree below $2L$, write $B=PQ+D$ with $\deg D<L$. In $X^{2L-1}B(X^{-1})$ the remainder contributes only powers at least $L$. Multiply by the advised inverse and truncate modulo $X^L$ to get $X^{L-1}Q(X^{-1})$. Reverse, multiply back and subtract to recover $D$. Thus a field multiplication costs $O(L^\alpha)$. Computing $u^i$ and the sign from the advised data takes $O(nL^\alpha)$ time, including scanning the tapes between multiplications. Since $L=\Theta_r(n^d)$ and $1+d\alpha<2d$ for $d\ge2$, the assertion follows.

The threshold in the exponent remains a family of results with quantifiers $\forall d\,\exists H_d$. The space exponent depends on the time bound to be defeated. No single member is proved to exclude all polynomial-time algorithms. In particular the proof does not separate P from PSPACE.

