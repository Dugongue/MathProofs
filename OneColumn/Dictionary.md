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

## Growing rational thresholds under a constant number of edits

**Theorem.** For all large $N$ there are $N^{\Omega(\log N)}$ distinct rational thresholds of a common reduced denominator at least $N^{\Omega(\log N)}$ with the following property. For each threshold $r$ a deterministic data structure in $O(N)$ words of $\Theta(\log N)$ bits requires $\Omega(N\log\log\log N)$ probes over some $O(N)$ operations to distinguish Shannon capacity $r$ from capacity at most $r-1/1000$ on graphs of order $\Theta(N)$. The operations are edge edits and tests. All graphs have diameter two and a common independence number, including during the edits. At the higher value the first $\Omega(\log N)$ independence numbers of strong powers agree even across the different thresholds.

The constants in the edit count and probe bound are independent of the thresholds. At each fixed threshold only two whole independence sequences occur at test times.

**Proof.** Take the order-$N$ family from [the common initial segment theorem](Capacities.md), before adding a universal vertex. Let $D_1$ be the complement of one of these graphs and $D_0$ the complement after the three indicated edits. Edges in these complements distinguish symbols in codes. In the distinguished component on 63 letters the graph of $D_1$ is the orthogonality graph $G$. Passing to $D_0$ removes the three edges $vu_i$ for $u_i=\mathbf1+e_i$, $1\le i\le3$, and $v=u_1+u_2+u_3$. Every letter of this component is adjacent to every outside letter.

Adjoin an isolated letter to both distinguishing templates, preserving all code sizes. Begin with $D_0$. Split a dictionary key into left and right indices, each from a set of size $2^{\lceil\log N\rceil}$. Add one left vertex per left index and three right vertices per right index. Initially these new vertices are independent and see exactly the old letters outside the distinguished component, except for the isolated letter. For each inserted key add the three cross edges from its left vertex to its three right vertices.

For a lookup activate the chosen left vertex and the three chosen right vertices. Give them the neighbors within the distinguished component of $v,u_1,u_2,u_3$, respectively, in $D_0$. Test and undo. This takes at most a constant number of edits because only internal neighborhoods on 63 letters change. The graph actually maintained is the complement, so these are ordinary edge edits with signs reversed.

Map activated vertices to the indicated letters. Map every inactive left vertex to $a=e_4+e_5$ and every inactive right vertex to $b=e_6+e_7$. Fix the template. In $D_0$ the letter $a$ sees all three $u_i$, $b$ sees $v$, and $a,b$ are adjacent, by orthogonality. Thus this is a homomorphism into $D_0$ if the selected key is absent and into $D_1$ if present. Conversely $D_0$ is always included. On presence $D_1$ maps back by replacing $v,u_1,u_2,u_3$ with the activated vertices. The $u_i$ are pairwise nonadjacent in the distinguishing graph, so no edges between right vertices are required.

Homomorphisms of distinguishing graphs carry codes injectively to codes by applying the map in every position. This proves equality of the full independence sequences in the two cases. During edits the graph contains $D_0$ and maps into $D_1$ by restricting the map after activation or after completing an insertion. Both templates have equal first code sizes, proving the claim even at intermediate times. The isolated letter gives a universal vertex in the maintained graph and there is always a missing edge. The amortized bound above finishes the proof, since the template is fixed before preprocessing and each key takes only constantly many operations. $\square$

If a single test may specify the four temporary activations by index and takes at most $d$ probes with the dictionary word size, the changes bound with $n=N$ forces $\Omega_d(N^{1+\gamma_d})$ cell changes over $O(N)$ permanent updates.
