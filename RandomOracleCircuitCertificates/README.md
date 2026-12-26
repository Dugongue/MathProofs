# Certifying high circuit size relative to a random oracle

**Theorem 1.** With probability one over a fair Boolean oracle $O$, the minimum circuit size problem $\mathrm{MCSP}^O$ belongs to $\mathrm{NP}^O$ but has no complement protocol in $\mathrm{QIP}^O/\mathrm{poly}$, even with classical advice chosen after seeing the entire oracle. In particular

$$
 \mathrm{MCSP}^O\notin\mathrm{coAM}^O.
$$

The separation holds at all sufficiently large truth-table dimensions for each fixed verifier, even for a gap between circuits of size $O(\log^2 N)$ and circuits of size $\Omega(N/\log N)$, where $N$ is the truth-table length. One can also take both thresholds of order $N/\log N$ and obtain an exponential query lower bound in that scale.

The verifier has ordinary coherent bit queries to $O$. The prover is unrestricted. The proof permits any finite number of rounds and even multiple entangled provers under the same query model for the verifier. The advice is a fixed classical string for an input length and oracle, independent of the particular input. There is no initial private correlation of the verifier and provers. All conclusions are relativized.

We use the circuit convention of [Ilango, Section 2](https://eccc.weizmann.ac.il/report/2023/165/download/#page=16), charging wires entering oracle gates. The [random-oracle SAT reduction](https://doi.org/10.1137/24M1652568) does not by itself supply hardness for fully relativized SAT. Our proof instead compares uniform truth tables to rows already in the oracle. For background on the distinction between ordinary and random-oracle interactive proofs see [Chang et al.](https://userpages.cs.umbc.edu/chang/papers/roh/).

## A conditional sampling bound

Consider $L$ independent uniform $N$-bit rows $X_1,\ldots,X_L$ in disjoint blocks of oracle addresses. All other oracle bits are independent of these rows. Let $v(O,x)\in[0,1]$ be the supremal acceptance probability of an interactive verifier on a table $x$, with at most $q$ oracle queries. Fix the verifier and any advice. Define its advantage in the direction of certifying high complexity by

$$
 A(O)=\mathbb E_{x\ {\rm uniform}}v(O,x)
       -L^{-1}\sum_{j=1}^L v(O,X_j).
$$

The first expectation uses a fresh table independent of the oracle. For any event $G$ of probability $2^{-h}>0$ and integer $1\le m\le L$,

$$
 \mathbb E[A(O)\mid G]\ \le\
 \sqrt{(\ln 2)h/(2m)}+
 \begin{cases}
 qm/L & \text{classical queries},\\
 2q\sqrt{m/L}& \text{quantum queries}.
 \end{cases}                                                    \tag{1}
$$

It suffices to take events depending on finitely many bits, as all machines considered at a given length have finite query registers. Finite additional bits can be included as needed.

**Proof.** Work under the conditional oracle law given $G$. Choose a uniform subset $S$ of $m$ row indices independently. Write $W$ for all relevant bits outside the rows of $S$. For fixed $S$, conditioning the originally uniform bits on $G$ loses exactly $h$ bits of joint entropy. Since the entropy of $W$ is at most its length, subadditivity gives

$$
 \sum_{j\in S}(N-H(X_j\mid W,G))\le h .
$$

Here entropy refers to the conditional law on the event. Choose $J$ uniformly in $S$. By Pinsker's inequality and concavity, the average total variation distance of the conditional law of $X_J$ given $S,J,W,G$ from uniform is at most $\sqrt{(\ln2)h/(2m)}$.

Sample $O$ from the conditional law and a fresh independent uniform $x$. Keeping $S,J,W$ fixed, couple $x$ maximally to a new value $X'_J$ of the indicated conditional law, and complete the remaining rows of $S$ from their joint conditional law given this value and the exterior. Call the resulting oracle $O'$. Thus $O'$ has law $O\mid G$ even given $S,J$, differs from $O$ only on $S$, and $x=X'_J$ except with the bounded probability. We have not assumed that the rows remain independent given $G$. Resampling only one row would be problematic, since even one global parity constraint can determine the first bit of a row given the others.


For each $O,x$ freeze an arbitrarily near-optimal prover strategy independently of $S,J$. Play this strategy on $O',x$. Even a strategy chosen with knowledge of $O$ can be used as fixed operations in the new game. For several provers keep all shared resources and local operations unchanged. No computability of optimal strategies is needed.

For a classical verifier the two plays can be coupled until the first query into $S$, with probability of such a query at most $qm/L$ on average by independence from the original run. For coherent queries let $w_t(S)$ be the probability mass on addresses in those rows just before query $t$ in the original run. Dilate operations to isometries, storing private measurement records and padding unused queries with a disabled control. At step $t$ the norm of the difference of the two oracle actions on the original state is at most $2\sqrt{w_t(S)}$. The triangle inequality bounds the difference in acceptance probabilities by $2\sum_t\sqrt{w_t(S)}$, since pure-state trace distance is bounded by Euclidean distance. Each original query has expected mass at most $m/L$ by independence. This is the usual [quantum query hybrid argument](https://arxiv.org/abs/quant-ph/9701001).

The new supremum dominates acceptance with the frozen strategy. Replacing $x$ by $X'_J$ costs at most the coupling error. Averaging, using concavity of square root and sending the strategy error to zero proves (1).

## Advice and exceptional probability

Let $u=\max(1,q)$ for classical queries and $u=\max(1,q)^2$ for quantum queries. For $0<\delta\le1$ set $m=\lfloor\delta^2 L/(64u)\rfloor$. If $m\ge1$ the query term in (1) is at most $\delta/4$. Applying (1) to $G=\{A(O)\ge\delta\}$ gives

$$
 \Pr[A(O)\ge\delta]\le 2^{-m\delta^2/2}.
$$

Indeed a positive probability requires the entropy term to be at least $3\delta/4$. A union bound over strings of length at most $a$ gives

$$
 2^{a+1-m\delta^2/2}.                                           \tag{2}
$$

Thus for constant advantage, success on a constant fraction of oracles forces $(a+1)u=\Omega(L)$, with constants depending on that fraction and the advantage. This concerns the difference of two **average** optimal acceptance probabilities. It requires no pointwise soundness and works for a menu of verifiers indexed by the advice.


## Application to circuit size

Take $N=2^n$. At oracle length $s+n$, index the rows by $s$ address bits and the columns by the $n$ argument bits. Thus $L=2^s$. Each row is the truth table of a circuit of size at most $s+n+2$ using one oracle gate with its prefix hardwired. Constants can be synthesized once. For any fixed oracle the number of functions of size at most $t$ is at most

$$
 2^{C(t+1)\log_2(n+t+2)}
$$

for an absolute constant $C$. Encode gates in topological order, marking negations on wires, encoding fan-ins by delimiters, and giving each source by its index. Zero-arity oracle values can be treated as constants. There are $O(t+1)$ wires and output choices to describe. Thus for sufficiently small fixed positive dyadic $c$, with $t=\lfloor cN/n\rfloor$, the fraction of tables computable at size at most $t$ is at most $2^{-N/2}$ for large $n$, uniformly in $O$.

Take either $s=n^2$ or $s=\lfloor t/2\rfloor$. In both cases the row size bound is below $t$ eventually. Give the same threshold parameters on every input at that dimension. If a verifier accepts tables of complexity greater than $t$ with value at least $2/3$ and accepts tables of complexity at most $s+n+2$ with value at most $1/3$, then

$$
 A(O)\ge (2/3)(1-2^{-N/2})-1/3\ge1/4.
$$

For exact MCSP simply ask about threshold $s+n+2$. The two required behaviors still hold. The low side is in relativized NP by guessing a circuit and evaluating it on the entire table, with polynomial time in table length. For the unrestricted threshold one can cap the size at the elementary sum-of-minterms bound.

With $\delta=1/4$ and polynomial $q,a$ in $N$, (2) is summable over $n$ in both cases. The first Borel–Cantelli lemma and a countable union over verifier descriptions and polynomial bounds prove Theorem 1. The conclusion still holds with $a,q\le 2^{s/4}$ even for quantum queries, for any fixed sequence of verifiers specified independently of the oracle. Almost surely each verifier in any prescribed countable family fails at every sufficiently large dimension, with the starting dimension allowed to depend on it. No independence between dimensions is required.

## Additional consequences

For polynomial advice and queries, almost surely the positive part of the best advantage tends to zero by applying (2) at all fixed positive rational thresholds. In the other direction a prover can certify the row case by sending its address for direct verification. A fresh table equals a row with probability at most $L/2^N$.

In particular, relative to almost every oracle, $\mathrm{NP}^O$ is not contained in $\mathrm{coQIP}^O/\mathrm{poly}$ and $\mathrm{coNP}^O$ is not contained in $\mathrm{QIP}^O/\mathrm{poly}$, witnessed by this explicit pair of complementary languages. This uses ordinary access to the Boolean oracle throughout. It implies no separation for ordinary unrelativized MCSP.



## Adaptive access to total search relations

**Theorem 2.** Almost surely the same circuit-size problems admit no polynomial-time randomized reduction, even with polynomial classical advice, to a $\mathrm{TFNP}^O$ choice function under the following convention. The algorithm can access $O$ directly and query a fixed valid choice function adaptively. On each input it must be correct with probability at least $2/3$ for **every** such function fixed before the random tape. The conclusion still holds for polynomial-time quantum reductions with coherent evaluation access to the function. No restriction on the joint distribution of the queries is imposed.

A search relation has polynomially bounded answers and a polynomial-time oracle predicate checking an answer. It need only be total at the actual oracle. Use padded encodings with a unique evaluation operation on each chosen answer, taking a fixed default on malformed queries. Advice may select a reduction but is fixed over the slice. Compare [Mahmoody and Xiao](https://eccc.weizmann.ac.il/report/2009/139/). Here we analyze one particular relativized problem.

**Proof.** Negate the output if necessary to accept high complexity. For a fixed slice and protocol require totality on all query strings up to its query bound. On this event let $v$ be the maximum acceptance over fixed legal tables of answers, and set $v=0$ off this event. Take $G$ to be the event of this finite totality and advantage at least $\delta$. The coupling in (1) guarantees totality on both sides. At $O,x$ freeze a maximizing table $f$. On $O'$ keep every answer still valid, replacing every invalid one by an arbitrary valid answer. This defines one new fixed table $f'$ simultaneously for all queries. The choice can depend on the comparison but never on a sampled run. A correct reduction has the required bounds on $v$ since every table on the finite domain can be extended when the relation is total.

If the predicate checks an answer with at most $b$ oracle queries, the address $y$ of a table lookup can have $f'(y)\ne f(y)$ only if checking $(y,f(y))$ in the old oracle touched $S$. For each fixed $O,x,y$ this has probability at most $bm/L$ over $S$. Consequently even for a quantum query in the old computation the **expected query mass** at changed addresses is at most $bm/L$, by summing against its original address probabilities. The superposition in this estimate is independent of $S$ given $O,x$. The two evaluation unitaries agree on all unchanged addresses. The same hybrid as before therefore gives (1) on this event with the query term replaced by

$$
 q\max(1,b)m/L \quad\text{or}\quad 2q\sqrt{\max(1,b)m/L}
$$

for classical or quantum reductions, respectively, counting direct and table queries together. In (2) multiply $u$ by $\max(1,b)$. Summability and countable union over clocked reductions and predicates still apply. A fixed finite list of relations can be combined by tagging. This proves the claim.

In particular, in this model almost surely there is a specific $\mathrm{NP}^O$ language outside the power of weak randomized adaptive reductions to total NP search relative to $O$. The quantifier over all legal choice functions is essential to the argument. The conclusion does not address an oracle that must select a prescribed canonical solution.
