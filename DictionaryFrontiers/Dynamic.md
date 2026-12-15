# The common dictionary argument

This note supplies the dictionary results used in the other proofs. All logarithms are binary. The model has $CN$ cells of $w=2\lceil\log N\rceil$ bits for fixed integral $C\ge1$. Computation and initialization are free. All persistent information is charged except where we explicitly use the advice permitted in a quoted game theorem. A probe reads or writes one cell. A lookup can reorganize memory.

## Continuations and lists

We use [Yingchareonthawornchai and Zuzic, Theorem 5.1](https://arxiv.org/pdf/2612.15100v1#page=17). Here is the specialization needed. Put

$$
A_d=160^{2^d}/40,\quad \gamma_d=1/(2A_d),\quad
\beta=\lfloor N^{\gamma_d}\rfloor,\quad T=\beta/21^d
$$

for fixed integer $d\ge1$. Begin with a set $X_0$ and permit up to $n$ new keys in disjoint batches, where $N/\beta\le n\le N-|X_0|$. At every batch boundary, including the initial one, the player assigns memory from which all membership questions must be answered by fixed read-only trees of depth at most $d$. Charge each transition at least the number of memory cells differing between endpoints. Some history has an incorrect answer at a boundary or total charge exceeding $Tn$.

Indeed in that theorem take $s=\rho=\Lambda=1$, advice size zero, $N'=n$ and the full universe. Exact answers accept at most $N$ words. The size assumptions follow from $\beta^{2A_d}\le N\le 2^w/N$ and eventually $\beta\ge\max(\beta_0,w,C,21^d)$.

**Changes bound.** From any fixed deterministic configuration after a prior history, there is an extension by at most $n$ fresh insertions with more than $Tn$ total insertion changes, or one with at most $n$ fresh insertions and a single concluding lookup that errs or exceeds $d$ probes. Count changes by comparing cell contents immediately before and after each insertion.

To see this, simulate each batch in increasing order. If there is no witnessing lookup, at every boundary simulate tests as read-only trees by remembering writes and earlier reads locally, truncating after depth $d$. Each tree agrees at every reachable boundary. Changes summed across insertions dominate endpoint distance. The game theorem proves the claim.

**Simultaneous witness lemma.** Let $a\ge1$. For any list of at most $k=\lfloor T/(2a)\rfloor$ deterministic procedures there is one common fixed input with at most $N$ distinct insertions and $k$ lookups on which each procedure errs, exceeds the lookup deadline $d$, or incurs more than $aN$ insertion changes. Reported failures count as errors.

For large $N$ use $n=\lfloor N/k\rfloor\ge N/(2k)\ge N/\beta$. Visit each listed procedure once. Simulate it from the start through all operations chosen so far. Skip it if already defeated. Otherwise append the changes-bound witness from this current configuration with the current logical set $X_0$. The remaining capacity covers $n$ and $Tn\ge aN$. The witnesses persist when further operations are appended. This constructs the input before the actual run. When $a=d+1$, meeting deadline $d$ on every operation would preclude that many changes. The list size is at least $\lfloor c_d N^{\gamma_d}\rfloor$ for some $c_d>0$.

**Amortized bound.** We also use [Theorem 1.1 of the same paper](https://arxiv.org/abs/2612.15100v1). Any correct deterministic structure in this model needs $\Omega(N\log\log\log N)$ probes on some input of length at most $2N$, with distinct insertions and no deletions. A reduction using $O(1)$ operations and $O(1)$ auxiliary probes per dictionary operation inherits this bound. A constant factor change in word size costs a constant factor in simulation.

## Small-error construction and seed dispatch

For every fixed $0<\xi<1$ there is a randomized linear-space structure with a constant deadline whose failure probability on each fixed legal input of at most $2N$ dictionary operations is at most $N^{-N^{1-\xi}}$ for large $N$. This follows from [Kuszmaul, Theorem 2](https://arxiv.org/pdf/2209.06038#page=8) with exponent loss $\xi/2$ and a union bound over the operations. We treat a reported failure, wrong answer or deadline violation as failure. The construction allows a set of at most $N$ keys at any time.

For sampling deterministic procedures, fix initialization coins and an independent fresh stream for each operation position. The fresh streams have exactly the law of sequential fresh independent draws. Once fixed, each operation is a nonuniform tree selected by a clock. On a deadline violation one may stop with a failure flag. A polynomial-size list of such procedures is implemented by storing the selected index and clock in $O(1)$ words, initializing to that procedure's fixed state and dispatching after reading these words. The resulting deadline increases by a constant. The descriptions of the trees are part of free nonuniform computation. Only the selected memory is stored. This construction uses no new coins during the run.

## A sparse graph with one path per key

Split each key into two indices in $[2^{\lceil\log N\rceil}]$. Use one outward tree at each left root and one inward tree at each right root. Each has a queue initially containing its root. To insert $(i,j)$ pop the oldest available leaf at each endpoint. Give it children $v,w$, then give $w$ two children and enqueue both of them. Reserve $v$ for this occurrence. Join the two reserved leaves by a path of length two through a fresh vertex directed left to right. Each update adds nine vertices and ten arcs. Queue pointers and the next free slot cost $O(1)$ probes per insertion in $O(N)$ words.

The $t$th pop at a root occurs at depth $2\lfloor\log t\rfloor$ by breadth-first order. Every root-to-root path crosses once, has even length and exists precisely for an inserted key. It is unique by distinct insertions. Total degrees are at most three. Use a fixed topological order by putting the left slots in creation order, crossing slots in the middle, and right slots in reverse creation order. Unused slots are isolated.

For an adjacency matrix $P$ in this order, $(I-P)^{-1}$ is the finite sum of path matrices $P^j$ starting at $j=0$. Thus adding $e_t e_s^{\mathsf T}$ to $I-P$ for the two queried roots gives determinant $1+x$, where $x$ is the membership bit. The determinant formula follows by factoring out $I-P$ and expanding the rank-one update. This proves the dynamic version of the [special-linear tests](Algebra.md) over $\mathbb C$. Pad with isolated slots to meet a dimension congruence. Both $1$ and $2$ are nonzero, and only $1$ passes any test in the table. One proposed coefficient change of the matrix affects a bounded number of form coefficients. Its supplied ordinary map is updated in one entry. The same lower bound therefore applies even when that map is maintained with charged access.

For sensitivity tests the proposals are hypothetical and the test itself is one operation. If the test takes at most $d$ probes with the dictionary word size, the changes bound with $n=N$ gives $\Omega_d(N^{1+\gamma_d})$ changes over $O(N)$ elementary updates. The auxiliary bookkeeping costs only $O(N)$ changes. The same applies to the [border-rank test](LinearSections.md) when each graph edit is supplied as a single update of a bounded group of coefficients. If edits are presented one entry at a time, the promise about slice structure need only hold at completed updates. No query is made on a partially changed group.
