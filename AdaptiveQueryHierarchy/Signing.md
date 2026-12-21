# A fixed polynomial-space language forcing live data across time cuts

Fix $d\ge1$, put $s=n^d$ and $\lambda=\lceil\log_2(n+2)\rceil$. Consider deterministic multitape machines with read-only input and advice of at most $s$ bits and initially blank work tapes. Transition steps inspect the scanned work symbols and may write even when the new symbol is unchanged. A no-write instruction is allowed. Pad a run after stopping by idle transitions without reads or writes.

For any fixed positive integer $k$ use the next power of two at least $n^k$ as horizon. Recursively halve the time interval down to length at most $L=\max(1,\lfloor s^2/\lambda^4\rfloor)$. At each internal interval count the distinct work cells written in its first half, nonblank at the midpoint and read in the second half before the next write to that cell. Include reads in a transition that subsequently overwrites. Let $W$ be the largest root-to-leaf sum of these counts.

**Theorem.** There is one language in deterministic space $O(s)$ such that for every fixed machine and $k$, at all sufficiently large lengths, for every advice string, the following holds. On the $m>0$ inputs answering within the horizon with $W\le s/((k+1)\lambda)$, the absolute advantage over a fair guess is at most

$$
 C(s/m)^{1/4}
$$

for an absolute constant $C$. Abstentions are allowed. In particular an exact polynomial-time solver must have a midpoint carrying $\Omega_k(s/\lambda^2)$ distinct such cells on all but $O(s)$ inputs at each sufficiently large length. The space exponent does not vary with the solver's time exponent.

The assertion is about data transfers made by the actual algorithm. Merely allocating or writing a long tape does not suffice. On the other hand, a machine could intentionally shuttle irrelevant data. There is no upper bound here guaranteeing a low-transfer implementation for arbitrary polynomial-time algorithms.

## 1. Replaying a segment without knowing which writes survive

A segment receives initial control and head positions, read-only data and a sparse table of nonblank incoming values. It also receives a time threshold $h$. At the first inspection of a cell not written earlier **within this segment** return a request for its incoming value if the inspection time is at least $h$. At earlier times take the value from the table or blank by default. Order individual tape inspections within a step, using this finer order for thresholds. If the segment completes, return final control and positions and, for one specified cell, whether it was written within the segment and if so its last written value. For the root take the threshold past the end.

The invariant is that all first inspections of incoming values before the threshold are correctly supplied. One can include entries for cells never so inspected. To implement the interface recursively, first run the left child with the parent's table and threshold. Propagate any request immediately. On completion keep its final control and positions.

Start the right child at its earliest threshold. Whenever it requests a value, rerun the left child with the same initial conditions to determine its last write to that address. If written, supply the result. If unwritten and the request is at or beyond the parent threshold, return that request to the parent. Otherwise supply the parent's incoming value. Advance the right threshold just past this inspection and restart the right child with corrected incoming information. On completion combine last-write answers preferring the right child. This terminates by induction since every restart increases the threshold. Every consumed value agrees with the original execution by chronological induction. A requested read has no earlier write in the requesting interval. A read propagated by both children therefore needs the incoming value of the whole interval. No speculative suffix with incorrect incoming data has to be completed.

Right restarts use the parent table by reference, adding records only for resolved nonblank writes from the left. A resolved blank write can invalidate a nonblank inherited entry. Give each stored record a bitmap with one bit per recursion depth. When resolving a blank write mark the currently visible inherited record if any at the depth corresponding to this split. A mark hides the value, yielding blank rather than exposing a still older record. Use the innermost matching record, including its applicable blank marks. Apply a split's records and marks only when descending into its right child, ignoring them when rerunning its left. Clear them upon leaving the split. Thus an address with no inherited value requires no new storage for a blank write. Earlier right inspections remain correct since only a first incoming inspection triggers a correction.

The live records, including temporarily suspended right tables while rerunning left children, are charged to splits on one path. At a split no cell is requested twice, so its nonblank records cost at most the corresponding crossing count. For fixed machine and $k$, each record with bitmap uses $O_k(\lambda)$ bits and ordinary recursion overhead uses $O_k(\lambda^2)$ bits.

## 2. Space for leaves and uniformity

At a leaf collect the current sparse table by scanning the active records. Sort it by tape and address. A single simulation suffices, using one written flag per visited work cell to recognize requests. For a fixed machine and $k$, the table can be initialized in $O(s\lambda^2)$ time on multiple tapes by merge sorting and filtering to the accessible tape ranges. Lay out just the ranges of radius $L$ around the current heads with blank defaults, using binary offsets. Copy input and advice with suitable head positions or use the same range convention. Maintaining binary positions costs at most $O_k(\lambda)$ per move. Thus for large $n$ the leaf computation takes $O(s^2/\lambda)$ time.

To obtain a single row evaluator independent of $k$ and the machine, use a fixed interpreter. Encode a program and $k$ in at most $\lfloor\sqrt{\lambda}\rfloor$ bits for all sufficiently large lengths, with $k\le\lambda$. Reserve a fixed multiple of $s$ bits for the recursion and abort with abstention on overflow. The most literal encoding with $k\lambda$-bit times and masks may impose a constant depending on $k$ on the admissible width. We therefore use the threshold

$$
 W\le \left\lfloor\frac{s}{(k+1)\lambda}\right\rfloor
$$

and use at most $\lambda$ bits per tape identifier and symbol by simple explicit machine coding. Count records directly and stop on exceeding this threshold. At fixed machine and $k$ the remaining overhead for control, heads and recursion fits for all sufficiently large $n$. In addition compute the exact width on each completed segment, returning zero for leaves and otherwise the count at that split plus the larger of the two completed child widths. Use the completed left replay and the final complete right replay. The local count is the number of nonblank writes supplied by the left at first inspections in the right, regardless of inherited values. These integer summaries cost only another logarithmic field per frame. Reject the root as an abstention if this computed width exceeds the threshold, even when simultaneous storage stayed below it. Failed partial replays never add more records at a split than in the actual computation.

For uniform leaf processing use a universal two-tape interpreter with a separate transition-table tape. Convert the fixed-machine leaf algorithm to two tapes by the [Hennie–Stearns simulation](https://www.khoury.northeastern.edu/~viola/classes/papers/HennieStearns66.pdf). This incurs one logarithm, so the time for each fixed description is still $O(s^2/\lambda)$, with constants possibly depending on that description. To absorb all constants, before conversion use the more precise bound
$O_{M,k}(s\lambda^2+L\lambda)$.

Compile each fixed program into the two-tape description, allowing a bounded compilation attempt within $s$ work bits and $s$ steps at each length. Any fixed compilation eventually fits. A fixed interpreter can simulate each compiled machine with constant slowdown depending on its description by scanning its finite program per step and using fixed-width tape symbols. Pad the leaf description, including sparse table and read-only data, to a fixed multiple of $s$ bits. Apply a uniform cutoff of order $s^2/\lambda$ even to malformed descriptions by an amortized constant-time countdown. For each fixed description the converted time is $o(s^2/\lambda)$ and thus eventually fits. By [Williams's square-root simulation](https://arxiv.org/abs/2502.17779), each requested output bit of this fixed clocked computation can be obtained in $O(s)$ space. Recompute output bits separately. Malformed outputs or timeouts abort the prediction. Require requests inside the interval and at or after the threshold so malformed outputs cannot loop.

## 3. One language for all exponents

Encode each predictor, $k$, and advice in a row of $4s$ bits. Use zero for abstention and the two signs otherwise. The preceding evaluator computes entries in space $O(s)$ and eventually reproduces exactly the restricted predictor for each fixed description.

Let $S=4s$, $N=2^n$ and $D=16S$. Choose two independent uniform elements $u,b$ in the field of $2^D$ elements. Use signs $h_i=(-1)^{b\cdot u^i}$ for $0\le i<N$, with binary dot product in a polynomial basis and zeroth power one. The mean of every nonempty product on distinct coordinates has magnitude at most $2^{-15S}$ by averaging over $b$ and counting polynomial roots in $u$. See [Alon, Goldreich, Håstad and Peralta](https://johanhastad.se/almostindep.pdf).

For a row answering on $m>0$ inputs let $Z$ be its signed correlation sum divided by $m$. The moment $\mathbb E Z^{2j}$ is at most $(2j/m)^j+2^{-15S}$ by counting all pairings of the even-multiplicity terms and using the bias bound on the rest. For $R=m/S>2$ use $j=\lceil 6S/\log_2 R\rceil$. Then $2j\le14S$ and $6S\le j\log_2 R\le7S$. The probability that $|Z|>8R^{-1/4}$ is at most
$$
 (2j/(64S))^jR^{-j/2}+2^{-15S}R^{j/2}<2^{-S}.
$$
Smaller ratios give the bound trivially. Hence one pair works simultaneously for all rows. Search the first such pair, enumerating rows and columns and testing integer fourth powers in $O(s)$ space. An irreducible modulus can be found by trial division within that space. Output the selected sign at the requested column. This proves the theorem since prediction advantage equals $|Z|/2$.

