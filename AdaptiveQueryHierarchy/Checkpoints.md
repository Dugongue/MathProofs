# Long intervals without succinct checkpoints

A time bound restricts how long a machine runs. A checkpoint condition instead restricts how long it can run **between** states admitting short, locally decodable descriptions. We obtain one fixed space exponent against every polynomial running time under the latter condition. No algorithm to find the descriptions is assumed.

## Statement

Fix $s=n^d$ with integer $d\ge1$ and let

$$
 L=\lfloor s^2/\lceil\log_2(s+2)\rceil\rfloor.
$$

Measure the trace of a fixed universal deterministic multitape machine with read-only program, input and advice tapes and a fixed number of binary work tapes with blanks. All programs have at most $s$ advice bits. Every polynomial-time algorithm has such a program with polynomial overhead.

Give a decoder the input, advice, machine description, time, control state, head positions and an additional string of at most $s$ bits. A checkpoint is a time at which some such string permits recovery of **each** work cell when given its tape number and address. Use one common string for all cells. The decoder program may itself be included in the string. Cap its work space at $s$ bits on a fixed universal machine with read-only arguments. Require a definite symbol on every address in the range reachable within the given horizon. Allow any decoder time within this space. Time zero with blank tapes is always a checkpoint.

**Theorem.** There is a language in deterministic space $O(s)$ such that for every fixed program, all sufficiently large $n$ and every advice of length at most $s$, the following holds. On inputs of length $n$ run until halt or $2^s$ steps. Retain the halting computations with gaps at most $L$ between consecutive checkpoints, counting the terminal time as an additional checkpoint without requiring a description of it. On the $m>0$ retained inputs the fraction correct differs from one half by at most

$$
 C(s/m)^{1/4}.
$$

Consequently every exact solver halting within this horizon, including any polynomial-time solver if one exists, has on all but $O(s)$ inputs a run of at least $L$ consecutive internal times admitting no checkpoint. The language is independent of the solver's time exponent. The result does not rule out solvers having such runs.

## Segment verification

Use [Williams's deterministic multitape simulation](https://arxiv.org/abs/2502.17779), which simulates time $T$ in space $O(\sqrt{T\log T})$. Starting at a verified checkpoint, one can inspect any specified cell, head position or control state at any offset $h\le L$ in $O(s)$ space.

On explicit initial data a fixed machine can simulate $h$ steps of the universal machine in time $O(L)$, including setup and extracting one answer. Only the radius-$L$ window around each head matters. Lay out windows as consecutive tracks with boundary markers. Mark a requested relative location and scan for it at the end. Head displacements are obtained by marking origins and counting a final distance in amortized linear time. Absolute positions, clocks and address comparisons can be handled by the outer space computation. A cell outside its window is unchanged. Use absorbing halting states. The explicit segment input has length $\Theta(L)$ with ordinary padding and a unary step count. Thus Williams's theorem for each Boolean output test gives $O(\sqrt{L\log L})=O(s)$ space. For displacements one may simply test equality with each proposed offset marked in the initial window.

There is no need to store the explicit input. Whenever the simulation reads it, compute that symbol from the checkpoint decoder or the read-only data, retaining the simulation state. Window offsets and absolute indices have $O(s)$ bits. Decoder validity and termination can be checked in $O(s)$ space by the configuration bound, rejecting any invalid proposed description. This argument uses the ordinary read-only input convention. If the simulation maintains work data derived from its input, that work space is already included in its bound.

Start with the blank configuration. Try increasing offsets through the smaller of $L$ and the remaining horizon. At each offset check for halt, then enumerate every candidate description and compare all its symbols to the actual segment result, over every tape address within the horizon. Compute the true metadata from the segment as well. When a match is found replace the previous checkpoint and resume from that offset. No old checkpoint need be retained after replacement, since decoding uses the original data and current metadata only. Abstain if the horizon is exhausted without halting or the search fails. All loops use counters of $O(s)$ bits. By induction the procedure outputs exactly the program's prediction on the stipulated domain and abstains elsewhere.

## One language against all such computations

At length $n$ enumerate programs of length at most $s$ and advice of length at most $s$. The procedure above yields fewer than $2^{4s}$ rows of predictions with zero for abstention. Compute a sign vector by the lemma below with space parameter $4s$ and $r=2$. On a nonempty row the effective support is precisely the number of predictions, and absolute advantage equals half the normalized absolute correlation. This proves the theorem.

For polynomial-time runs a list of at most $c_M s/\log(n+2)$ nonblank cells suffices by storing addresses and symbols, with $c_M>0$ sufficiently small depending on the polynomial clock. During the entire interval the instantaneous nonblank count must therefore be larger. In particular the sum of the nonblank counts over time is $\Omega_M(s^3/\log^2(n+2))$ on all but $O(s)$ inputs of an exact polynomial-time solver.

Unbounded computation time for the decoder is allowed within its space limit. Without that limit the input, program and time alone describe the configuration by replay. The proof therefore concerns bounded-space reconstruction, not ordinary description length.

## Signing lemma

For completeness here is the weighted calculation using the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf). In this lemma $s$ denotes the space parameter of the matrix.



Let $s=s(n)\ge n$ be an integer computable in space $O(s)$. A fixed deterministic procedure computes any entry of an integer matrix having $2^n$ columns and $2^s$ rows in space $O(s)$ from $1^n$, the column and row. Entries have $O(s)$ bits. Let $a=(r-1)/(2r)$ and $K=4r$. There is a sign per column computable in space $O(s)$ such that simultaneously for every nonzero row $v$,

$$
 \frac{|\langle v,h\rangle|}{\|v\|_1}
 \le K\left(\frac{s}{m(v)}\right)^a,\qquad
 m(v)=\frac{\|v\|_1^2}{\|v\|_2^2}.
 \tag{1}
$$

Here $h$ is the sign vector and $m(v)$ is the effective support. Fewer rows may be padded with zeros. A constant factor increase in $s$ allows $2^{O(s)}$ rows.

### Proof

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

