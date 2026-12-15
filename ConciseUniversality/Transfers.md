# Dynamic lower bounds and disclosure of a seed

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

## The dictionary lemma for disclosure

Let a seed $X$ with at most $N^B$ labels, for fixed $B$, select a deterministic procedure. For a finite observation $Y$ put

$$
V_j(X\mid Y)=\sum_y\max_{|S|\le j}\Pr(X\in S,Y=y).
$$

After seeing $Y$ the selector chooses a legal input of at most $2N$ operations, keeping at most $N$ keys at once. It may interleave at most $t$ adaptive binary questions about $X$. Its only other observations before failure are the truthful dictionary answers. Let $D_t$ be the supremum probability of any failure over these policies.

**Lemma.** For every fixed deadline $d$ and space constant, for all large $N$,

$$
D_t\ge V_{2^t\lfloor c_d N^{\gamma_d}\rfloor}(X\mid Y).
$$

For every $\eta>0$ one linear-space dictionary with a constant deadline satisfies

$$
D_t\le V_{2^t\lceil N^\eta\rceil}(X\mid Y)
$$

simultaneously for all joint laws on the given seed alphabet and all finite observations and question budgets.

**Proof.** Given the observation, split a maximizing list in the lower bound into at most $2^t$ groups of size at most $\lfloor c_d N^{\gamma_d}\rfloor$. Ask for the bits of the correct group index, with a default outside the list. Use the simultaneous witness with $a=d+1$ for that group. Success on the common input would allow at most $dN$ insertion changes.

For the upper bound sample one deterministic procedure independently for each label by the construction above with $0<\xi<\min(1,\eta)$. On a particular fixed input the probability of defeating at least $j=\lceil N^\eta\rceil$ labels is at most

$$
(N^B N^{-N^{1-\xi}})^j.
$$

There are $2^{O(N\log N)}$ possible inputs, so the union bound tends to zero. Fix such a collection and dispatch by label. For fixed selector coins and fixed observation, each padded transcript of the questions determines one input on supplying truthful answers. Stop before any illegal operation on an impossible branch. Until and including the first failure the actual input follows one of these at most $2^t$ inputs. The union of their bad labels has size at most $2^t j$. Average its mass over observations and coins. $\square$

This gives the two list sizes used in the [feedback theorem](Feedback.md).

## A sparse graph with one path per key

Split each key into two indices in $[2^{\lceil\log N\rceil}]$. Use one outward tree at each left root and one inward tree at each right root. Each has a queue initially containing its root. To insert $(i,j)$ pop the oldest available leaf at each endpoint. Give it children $v,w$, then give $w$ two children and enqueue both of them. Reserve $v$ for this occurrence. Join the two reserved leaves by a path of length two through a fresh vertex directed left to right. Each update adds nine vertices and ten arcs. Queue pointers and the next free slot cost $O(1)$ probes per insertion in $O(N)$ words.

The $t$th pop at a root occurs at depth $2\lfloor\log t\rfloor$ by breadth-first order. Every root-to-root path crosses once, has even length and exists precisely for an inserted key. It is unique by distinct insertions. Total degrees are at most three. Use a fixed topological order by putting the left slots in creation order, crossing slots in the middle, and right slots in reverse creation order. Unused slots are isolated.

## Dynamic threshold and orbit tests

**Theorem.** In linear storage a correct deterministic data structure requires $\Omega(N\log\log\log N)$ probes over some $O(N)$ updates and tests for each of the following problems of dimension $\Theta(N)$.

1. On the [concise binary family](Concise.md), test minimum border rank or minimum border cactus rank over an algebraically closed field. The only one-copy answers are $q$ and $q+1$. One can also test the principal component of the commuting tuple, or in characteristic zero the variety of reductions with the plane presented by its given basis.
2. On the [two-orbit family](SingleOrbit.md) over the complex numbers, test membership in the specified special-linear orbit or its closure for the cubic, alternating form or bracket. The reference is fixed throughout the operation sequence.

Inputs are given by entries. An elementary update changes a bounded group of entries, or one entry at a time with the structural promises required only at completed groups. The same tests at any positive grouped power of the tensors are allowed with the base tensor as input and the corresponding powered threshold or reference. This representation matters for the space and update bounds.

**Proof.** Adjoin a source and terminal to the graph. For a lookup add an arc from the source to the selected left root and from the selected right root to the terminal, test, then undo. The signed recurrence with these binary arcs has terminal value equal to the membership bit. There is at most one path and its length is even. Hence the first test accepts precisely in the absence case. Every changed edge affects a bounded number of entries by the construction. For the second test use the same network and the terminal as the only output. The row $p$ in the pencil construction is just the membership bit, and each edge changes one entry of $M$ and a bounded number of form or bracket coefficients. Both networks use a fixed number of preallocated slots linear in $N$. The auxiliary queues need only constant overhead per insertion. The amortized bound now applies. $\square$

**Sensitivity version.** Allow one test operation to specify the two temporary arcs by index, without changing the underlying network. If the test takes at most $d$ probes with the dictionary word size, the changes bound with $n=N$ forces $\Omega_d(N^{1+\gamma_d})$ changes over $O(N)$ elementary permanent updates. Only $O(N)$ of these can come from queue bookkeeping. This concerns worst-case test time and total cell changes, with no assumption on update time.

## Dynamic capacity with fixed independence number

Fix any nonintegral rational $r$ covered by the [partition theorem](Rational.md). On graphs of order $\Theta(N)$, testing whether Shannon capacity is at least $r$ has the same deterministic amortized lower bound under single-edge edits. At tests only two entire sequences $(\alpha_j)_{j\ge1}$ occur, and the first term is identical even during the edits. The graphs can have diameter two throughout.

**Proof.** Work in the complement, whose edges distinguish symbols. Let $H_0$ be the complement of the lower-capacity graph and $H_1=H_0+uv$ the complement of the higher-capacity one. Both $u,v$ are in the edited component of type $D$. Choose adjacent vertices $a,b$ in the complementary copy of $P$ by taking two labels from the same class. Both are adjacent to $u,v$. Give both templates an isolated vertex in this distinguishing graph. It can never distinguish symbols and hence changes no code size.

Start with $H_0$ and independent classes of new left and right vertices indexed as in the sparse graph. Insert one cross edge for each inserted key. For a lookup activate just the two selected vertices by giving them the neighbors of $u,v$, respectively, in the old template $H_0$. Test, then undo. Map the active vertices to $u,v$, inactive left vertices to $b$ and inactive right vertices to $a$, fixing the template. This is a graph homomorphism to $H_0$ on absence and to $H_1$ on presence. Conversely $H_0$ is always included, and on presence $H_1$ maps back using the two active vertices in place of $u,v$.

A homomorphism of distinguishing graphs preserves distinguishability coordinatewise, so the two directions give equality of every code size at the test. At intermediate steps the graph lies between a copy of $H_0$ and a graph mapping to $H_1$, which suffices for equality of the first code size. In the maintained complement the isolated template vertex is universal, and a missing edge always remains. Each lookup changes only a constant number of edges for fixed $r$. This completes the reduction. The sensitivity version follows as above if a test specifies the two activations hypothetically. $\square$
