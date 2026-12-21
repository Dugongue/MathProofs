# One partition of lengths for all adaptive reductions

Let $H$ be any decidable language outside P. A single polynomial-time test on lengths can expose pieces of $H$ whose mutual simulation order is almost inclusion. The separation of incomparable pieces holds even for masks with no effectiveness hypothesis. For effective masks, intersections realize greatest lower bounds against arbitrary polynomial-time Turing reductions.

This is a delayed diagonalization result. The classical degree literature already gives extensive lattice embeddings, including [Sublattices of the polynomial time degrees](https://www.sciencedirect.com/science/article/pii/S0019995885800206). The point here is the common choice of intervals inside the **given** language, the simultaneous negative statement for all masks, and its use in classification. No priority claim is made.

## 1. Block theorem

An interval scheme consists of disjoint finite nonempty intervals of natural numbers $I_0,I_1,\ldots$ in increasing order. Lengths in gaps are discarded. For any mask $S\subseteq\mathbb N$ put

$$
 H_S=\{x\in H:|x|\in I_i\text{ for some }i\in S\}.
$$

Write $S\subseteq^* T$ when $S\setminus T$ is finite. Reductions below are deterministic polynomial-time oracle algorithms with adaptive queries. Clocks include the cost of writing each query.

**Theorem 1.** A decidable $H$ lies outside P if and only if there is an interval scheme with the following properties.

1. From $1^m$ one can compute in polynomial time the block or gap of every length through $m$. For every fixed primitive recursive mask, its bits on all blocks begun through $m$ can also be computed in polynomial time.
2. For arbitrary masks $S,T$, a reduction $H_S\le_T^p H_T$ implies $S\subseteq^* T$. More strongly, for each clocked machine, on **every sufficiently late** block in $S\setminus T$ it makes an error somewhere within that block, with threshold independent of the masks.
3. For primitive recursive masks the converse holds. Union and intersection realize join and meet in the ambient polynomial-time Turing degrees. In particular if $S\cap T$ is finite, every language reducible to both pieces is in P.

The top of this copy of the mask algebra is $H_{\mathbb N}$, possibly a proper restriction of $H$. No completeness of that top for the degree of $H$ is asserted.

## 2. Entire blocks that force queries

We prove a stronger local assertion. For each fixed deterministic polynomial-time oracle machine $M$, for every sufficiently late $I_i$, and **every language $Z$ empty throughout that block**, $M^Z$ fails to agree with $H$ throughout that block. Outside the block, $Z$ may contain arbitrary information about $H$, even information encoding answers on that very block.

Enumerate clocked oracle machines and primitive recursive mask definitions by finite syntax, with a default for malformed descriptions. At stage $i$, before choosing the next start $a_i$, compute the bits of the first $i+1$ masks at $i$. Also finish computing and recording $H$ on every string in the preceding block, if any. Wait past its endpoint. Announce a fresh start $a_i$ larger than the preceding endpoint.

For each of the first $i+1$ machines and each binary table on **all strings of length less than** $a_i$, run the following search. Supply the table on short queries and answer zero on all longer ones. Find a string $x$ of length at least $a_i$ on which the resulting algorithm errs for $H$. Each search terminates. Otherwise hardwire the finite table and the finitely many exceptional short lengths of $H$, obtaining a polynomial-time decision algorithm for $H$. The constants can be enormous and depend on the stage. This contradicts the premise.

End the block at $b_i$ at least as large as its start, all witness lengths and every query length on the recorded runs. For any $Z$ empty on this interval the correct short table was considered. On the corresponding witness all queries have the recorded answers by induction along the adaptive computation. This proves the local assertion. Applying it to $H_T$ and observing that $H_S$ agrees with $H$ on a selected block proves part 2.

## 3. No hidden speed assumption

Use an infinite producer with round counter $r$ starting at zero. Execute one instruction of a fixed multitape work program per round. An instruction may read the current round in binary into a fresh record or announce it as a boundary. These conventions are simulable for $m+1$ rounds in polynomial time in $m+1$, even scanning all accumulated records each step. Every other work operation, including arithmetic on enormous objects, is broken into ordinary machine steps.

Announce a start at the current round after preparation. Keep the interval active through the search. Compute the maximum required length and wait until the counter is at least that large before announcing the current round as the inclusive end. All other rounds are gap lengths. Each stage finishes by the preceding proof. Replaying through $m$ determines all lengths through $m$ even during an unfinished search. For a fixed mask of index $j$, its bits on blocks $i\ge j$ are ready at their starts. Hardwire finitely many earlier bits. Log all completed mask and truth-table records by ordinary writes. This proves part 1.

Through round $m$ all blocks begun except possibly the latest one have their entire $H$ tables available in the replay. The cost is polynomial in $m+1$ even though there is no comparable bound in earlier block lengths.

## 4. Exact simulation and shared information

For primitive recursive masks, almost inclusion allows hardwiring the finitely many exceptional blocks and making one query on the remaining selected lengths. Union realizes join by selecting the appropriate oracle on the input length.

Suppose $X$ reduces to both $H_S$ and $H_T$. Take a polynomial $p(n)\ge n+1$ bounding all query lengths of both machines. Replay the producer through $p(n)$ on input length $n$. On gaps answer zero. All blocks before the latest started block have their truth tables available, and their two mask bits are known. If there is no block, use the first machine. If the latest block belongs to both masks, simulate the first machine using the intersection oracle there. Otherwise choose a machine whose mask omits that block and answer zero on it. Every answer is correct for the chosen machine. This gives a polynomial-time reduction of $X$ to $H_{S\cap T}$, proving the meet assertion.

Conversely if $H\in\mathrm P$, part 1 implies $H_{\mathbb N}\in\mathrm P$, contradicting part 2 with the empty target mask. This proves the equivalence.

## 5. Realizing simultaneous logical specifications

Suppose $\Gamma$ is any satisfiable $\Sigma^0_2$ set of finite propositional formulas in countably many variables. There is a polynomial-time filter on formula and unary length giving a restriction $H[\alpha]$ of the same $H$ for each formula $\alpha$, such that

$$
 H[\alpha]\le_T^p H[\beta]\quad\Longleftrightarrow\quad
 \Gamma\models(\alpha\Rightarrow\beta). \tag{3}
$$

Conjunction and disjunction have their actual degree meet and join against all ambient languages. Negation supplies a complement relative to the degree of $H[\top]$. For each nonentailment the local query requirement of Section 2 holds on infinitely many blocks. The filter for a fixed presentation is uniform in the formula and uses no oracle for $H$. Its bounded replay can include earlier simulations of the fixed decider for $H$.

**Construction.** List all formulas as $\theta_j$ with primitive recursive encoding and decoding. Use a primitive recursive predicate $R$ with

$$
 \theta_j\in\Gamma\ \iff\ \exists w\,\forall t\, R(j,w,t).
$$

A potential column is a triple $(k,l,s)$ encoded bijectively by a natural number, where $l\le k$ is required for activation. Let $G_{k,s}$ consist of those $\theta_j$, $j\le k$, having some $w\le k$ passing all tests through $s$. Activate this column only if $s$ is the first stage when $G_{k,s}\cup\{\neg\theta_l\}$ has a satisfying assignment. Take the first such assignment in truth-table order and set all unmentioned variables to zero. Inactive columns supply no language bits, even for tautologies. All these operations are primitive recursive by bounded truth-table search.

For each fixed $k$ there are at most $k+1$ active columns. Each member of $\Gamma$ holds at every active column for sufficiently large $k$, since one true witness is then within the bound. By propositional compactness so does every consequence. Equivalently, if no finite subtheory forces a proposed consequence, take assignments refuting it while satisfying successively longer initial segments of the theory, and extract a pointwise convergent subsequence by diagonalizing on the variables. Its limit refutes the consequence.

If $\theta_l$ is not entailed, for every $k\ge l$ the finite approximations eventually discard all spurious formulas, since every one of their finitely many candidate witnesses then fails a test. Thus there is a column for this pair refuting $\theta_l$. This is why blank columns are allowed. We never need to decide when all spurious formulas have disappeared.

Identify columns with block numbers. The mask of $\alpha$ consists of active columns whose assignment satisfies $\alpha$. It is primitive recursive. The preceding paragraphs say exactly that almost inclusion is logical implication modulo $\Gamma$. Apply Theorem 1. For uniform evaluation, in the preparation for block $i$ also write the finite assignment and active bit of column $i$. This is one extra terminating job per block, with no change to the proof. On replay evaluate any input formula against that recorded assignment in polynomial time in the formula and unary length. The construction can even use the same intervals for all such theories by recording data for the first $i+1$ primitive recursive presentations at stage $i$ and using inactive columns before a presentation is included. This changes finitely many columns per presentation.

**Comparison.** [Ianovski, Miller, Ng and Nies, Theorem 4.10](https://www.cs.auckland.ac.nz/~nies/papersnew/Ianovski_et_al_complexity_equrels.pdf) already prove $\Sigma^0_2$ preorder completeness for polynomial reducibilities in superpolynomial time classes under their time-constructibility hypotheses. Indeed prescribing implications between variables for an arbitrary $\Sigma^0_2$ preorder in (3) gives exactly that preorder on variables. For a non-comparison $i\not\le j$ use the assignment true on the upper set of $i$. The present formulation allows simultaneous finite Boolean specifications inside restrictions of any one decidable hard language, with an explicit meet algorithm and the local necessity of queries.

