# A sharper amortized trade-off from a short insertion phase

All logarithms are binary. We use Theorem 5.1 of S. Yingchareonthawornchai and G. Zuzic, [Constant-Time Dynamic Dictionaries Need Randomness, v1](https://arxiv.org/pdf/2612.15100v1), abbreviated YZ. The improvement concerns the conversion from their game to individual operations. The induction exponent is unchanged.

## 1. The input from YZ

There are $CN$ cells of $w$ bits for integral $C\ge1$. Keys are all $2^w$ words. Operations compute freely and may write, including lookups. Begin with arbitrary fixed memory for a given set $X_0$. Allow also $B$ bits of persistent information accessible and replaceable for free. In the standard model $B=0$. Write

$$
A_d=160^{2^d}/40,\qquad D=d+1,\qquad H=\min(N,2^w/N),\qquad T=\beta/21^d.
$$

Call the parameters admissible for integers $d\ge0$ and $\beta$ when

$$
\beta\ge\max(\beta_0,w,C,21^d),\qquad \beta^{2A_d}\le H,
\qquad B\le N/\beta^{A_d}.
$$

Here $\beta_0$ is the absolute constant of YZ.

**Game lemma (YZ, Theorem 5.1, specialized).** Let $N/\beta\le n\le N-|X_0|$ be integral. A player receives disjoint nonempty batches of fresh keys, at most $n$ keys altogether. At every boundary including the start it assigns a memory and advice. For every key and advice value there is a fixed read-only tree of depth at most $d$ that must answer membership from this memory. Each transition is charged at least the Hamming distance between the two memory vectors. Some history of at most $\beta^{A_d}$ batches has an incorrect boundary answer or accumulated charge greater than $Tn$.

Indeed take $s=\rho=\Lambda=1$, $U$ the entire universe and $N'=n$. Exact answers accept at most $N$ keys. This verifies both validity conditions and all three size hypotheses in YZ. Any assignment defined on the bounded histories may be extended arbitrarily beyond them.

## 2. A continuation with two independent budgets

**Theorem 1.** For admissible parameters, $n$ as above and any positive integer $Q$, some continuation with at most $n$ fresh insertions and at most $Q$ lookups witnesses an incorrect answer or at least

$$
\min\{Tn,DQ\}
$$

probes. One may pad to exactly $n$ insertions and $Q$ lookups. This applies after any fixed earlier history, including one containing lookups.

**Proof.** Suppose all such continuations are correct and cost strictly less than the minimum. Before the first batch, and after inserting each batch in increasing order, while some lookup would take more than $d$ probes, actually perform the least such lookup. The simulated state of the deterministic procedure determines these input choices offline. If a $Q$th such lookup is ever performed, these lookups alone cost at least $DQ$. Thus every cleaning finishes and leaves one spare query for testing any key.

Use the cleaned configurations as the player's states. At each such boundary every test query is correct and costs at most $d$. For each fixed advice and key, simulate the query while remembering writes and earlier reads, truncating on exceeding the depth limit. This gives a single read-only tree agreeing at all these boundaries, as in YZ Lemma 2.1. The initial cleaning is free to the player. Charge each subsequent transition the actual probes for its batch and cleaning. These charges dominate memory distance and sum to less than $Tn$, contradicting the game lemma. Padding preserves the error or cost already witnessed. $\square$

**Theorem 2 (asymmetric frontier).** Suppose an initially empty structure is correct and uses at most $P+uI+qJ$ probes on every sequence of length in $[N,2N]$ with $I\le N$ distinct insertions and $J$ lookups. For admissible parameters with $T\ge D$, set

$$
n=\lceil DN/T\rceil .
$$

Then

$$
u\ge\frac{(D-q)N-P}{n}.
$$

Indeed $N/\beta\le n\le N$. Apply Theorem 1 with $Q=N$ and pad to both exact counts. A guarantee restricted to this one pair of counts suffices.

For $P=0$, fixed $q\ge0$, $d=\lfloor q\rfloor$, $w=2\lceil\log N\rceil$ and fixed $C$, take $\beta=\lfloor N^{1/(2A_d)}\rfloor$. Since $D-q>0$ and $T=o(N)$, this gives

$$
u\ge (1-o(1))\frac{D-q}{D\,21^d}N^{1/(2A_d)} .
$$

The depth index here is $\lfloor q\rfloor$. The index in YZ Theorem 6.1(b) is $\lfloor 2q\rfloor+1$. Our constant deteriorates as $q$ approaches the next integer from below.

**Theorem 3 (leading coefficient).** Put $\Phi=\log_w H$. For fixed $C$ as $\Phi\to\infty$, some legal sequence starting empty has length $m=N+o(N)$ and costs at least

$$
m\big(\log\log\Phi-\log\log 160-o(1)\big)
$$

or witnesses an error. For quadratic universes this gives coefficient one on $\log\log\log N$.

**Proof.** Choose $\beta=w$ and $d=\lfloor\log\log\Phi-\log\log160\rfloor$. Eventually $d\ge0$ and $160^{2^d}\le\Phi$, so $2A_d\le\Phi$. Since $\Phi\le w$, we have $D^2 21^d/w=o(1)$, which verifies admissibility with $B=0$ and $T\ge D$. In fact up to $\lfloor\sqrt N\rfloor$ free bits are allowed since $\beta^{2A_d}\le N$. Use the exact counts of Theorem 2. On the hard sequence the probes per operation are at least

$$
\frac{DN}{N+\lceil DN/T\rceil}\ge D-D^2/T-D/N .
$$

Now $D>\log\log\Phi-\log\log160$. For $w=2\lceil\log N\rceil$, $\log\log\Phi=\log\log\log N+o(1)$. $\square$

YZ Theorem 6.3 gives the explicit rate $\tfrac12\log\log\Phi-\tfrac52$. The estimate above improves that coefficient asymptotically. The gap to the upper bound in their Section 7 remains.

## 3. Changes alone

**Lemma 4.** Under the game lemma's hypotheses, some continuation of at most $n$ fresh insertions either changes cells more than $Tn$ times in total, or admits a single final lookup that is wrong or uses more than $d$ probes. Count one change per cell whose contents differ across an insertion.

**Proof.** Assign actual states after sorted batches without cleaning. In the absence of a witnessing query the same tree simulation works at every boundary. Summed changes dominate the Hamming distance across each batch by the triangle inequality. The game lemma forces the stated cost. $\square$

For a one-sided filter replace $H$ by $\min(N,2^w/(\Lambda N))$ for $\Lambda\ge1$. Require that at each reached state the set of keys that would receive a positive answer contains the stored set and has size at most $\Lambda N$. Either the changes exceed $Tn$, a test exceeds depth $d$, or a state violates this requirement. This follows by using that $\Lambda$ in the YZ game. A marginal error probability for each key alone does not give this simultaneous condition.
