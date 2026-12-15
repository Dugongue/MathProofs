# How small can the failure probability be?

This note combines [the short continuation bounds](Frontier.md) with W. Kuszmaul, [A Hash Table Without Hash Functions, and How to Get the Most Out of Your Random Bits](https://arxiv.org/pdf/2209.06038), especially Theorem 2 and Lemmas 3 and 6. We use failure to include an incorrect answer, a reported failure or a violation of the specified cost limit. Inputs are fixed independently of the private coins.

## 1. A failure floor even with unlimited fresh randomness

**Theorem 16.** Let $w=2\lceil\log N\rceil$, let space be $CN$ words, and fix an integer lookup deadline $d\ge1$ and constant insertion budget $aN$ in total cell changes, $a\ge1$. Take

$$
\gamma_d=1/(2A_d),\qquad \beta=\lfloor N^{\gamma_d}\rfloor,\qquad
n=\left\lceil a\,21^d N/\beta\right\rceil,\qquad U=2^w .
$$

For all sufficiently large $N$, some fixed sequence of exactly $n$ fresh insertions and one lookup interleaved among them has failure probability at least

$$
\frac{1}{(n+1)U^{n+1}}=N^{-O_{a,d}(N^{1-\gamma_d})}.
$$

This holds with arbitrary randomized initialization and arbitrarily many fresh independent coins. All persistent private information is charged to the space bound.

**Proof.** Generate initialization randomness and independent infinite streams for the operation positions in advance. Each operation uses its own stream for fresh randomness. This has the same law as sequential independent draws, since unused fresh bits carry no observable state. Fix all streams. A free operation counter of $\lceil\log(2N+2)\rceil$ bits selects the stream. The resulting deterministic operation at a given time can be represented by a decision tree. For almost-sure termination, the finitely many legal short inputs terminate simultaneously outside a null set. On each fixed reachable input branch the finite computation between probes can then be compiled away, and unreachable branches can be completed arbitrarily.

The counter fits the game allowance since $N/\beta^{A_d}\ge\sqrt N$. We have $N/\beta\le n\le N$ eventually and $Tn\ge aN$. Lemma 4 forces a failure. Insert missing fresh keys after the witness and append a lookup if none was used. This gives the prescribed counts. There are at most $(n+1)U^{n+1}$ such inputs. The union of their failure events has probability one, proving the claim. $\square$

Under a constant per-operation deadline $d$ take $a=\max(1,d)$. An insertion cost above $aN$ forces an individual violation even though there are only $n$ insertions. Dividing by $n+1$ gives a lower bound of the same exponential order for some individual operation on a fixed input. A lookup-only deadline with no update constraint would not justify that conclusion.

**Corollary 17 (an amortized version).** For fixed $a\ge1$, let $d=\lfloor 2a\rfloor$ and $n=\lceil N/\lfloor N^{\gamma_d}\rfloor\rceil$. On some fixed input of exactly $n$ insertions and $n$ lookups the probability of error or more than $2an$ probes is at least $(2U)^{-2n}$.

Indeed apply Theorem 1 with $Q=n$. Eventually $T\ge d+1>2a$, and the same stream fixing and counting proof applies. Here the threshold scales with the actual short input length. A bound with an additive allowance of order $N$ would be different.

**Corollary 18 (a reliability dichotomy).** No fixed constant probe deadline in linear space achieves worst-input failure probability $N^{-N^{1-o(1)}}$ on all sequences of length at most $2N$. Yet for every fixed $0<\varepsilon<1$ there is a constant deadline and linear space with whole-sequence failure at most $N^{-N^{1-\varepsilon}}$ for sufficiently large $N$.

The first assertion follows from the fixed positive $\gamma_d$ of Theorem 16. For the second use the amplified rotated radix trie of Kuszmaul's Theorem 2 with a smaller fixed exponent loss, for example $\varepsilon/2$, then take a union bound over the operations. The word RAM upper bound transfers by charging a constant number of cell probes per instruction. Word lengths differing by a fixed factor are simulated by a constant number of cells. The deadline may depend on $\varepsilon$. Thus the supremum of the attainable powers of $N$ in $\log_N(1/\delta)$ is one, and a single constant deadline cannot approach it with vanishing exponent loss.

This argument uses a shorter witness than the linear-length counting argument behind Kuszmaul's Lemma 3. It does not determine the optimal exponent at a given deadline.

## 2. Compressing the seed by sampling entire procedures

**Lemma 19.** Suppose there are at most $M$ possible input traces and a distribution over deterministic procedures with failure probability at most $p$ on each trace. Let $0<ep<\delta<1$, where $e$ is the base of natural logarithms. A uniform multiset of $s$ procedures suffices for failure at most $\delta$ on every trace if

$$
s\delta\log(\delta/(ep))>\log M .
$$

**Proof.** Sample $s$ independent procedures. For any one trace, failure of at least $j=\lceil s\delta\rceil$ of them has probability at most

$$
\binom{s}{j}p^j\le (esp/j)^j\le (ep/\delta)^{s\delta}.
$$

The union bound leaves positive probability of success simultaneously on all traces. $\square$

**Theorem 20 (near the probability term in the seed length).** Fix $\eta>0$ and $c>0$. For $N^{-c}\le\delta\le1/2$ there is a nonuniform linear-space dictionary with constant probe deadlines, whole-sequence failure at most $\delta$ for each fixed trace of at most $2N$ operations, and at most

$$
\log(1/\delta)+\eta\log N+O_{\eta,c}(1)
$$

independent fair bits in total. The universe and word size are as in Theorem 16. The constants in the probe deadlines may depend on $\eta,c$.

**Proof.** Choose fixed $0<\xi<\min(\eta,1)$. By Corollary 18 a distribution of procedures has whole-trace failure $p\le N^{-N^{1-\xi}}$. The number of membership traces has $\log M=O(N\log N)$, whereas $\log(\delta/(ep))=\Omega(N^{1-\xi}\log N)$. Apply Lemma 19 with $s$ the next power of two above a sufficiently large constant times $N^\xi/\delta$.

For clarity about the model, fix the initialization and operation streams in each sampled procedure. Compile failure or an overrun into a terminal failure flag, so failed executions cannot require extra storage. A phase clock, random index and flag fit in $O_c(1)$ charged words. Select the index with $\log s$ bits during free preprocessing and initialize the memory to the corresponding fixed contents. Each operation reads the index and clock and dispatches to that procedure's fixed tree for the current position. Computation and the description of the trees are free in the nonuniform cell-probe model. The sampled list is never stored as a table in the charged data structure. This is an existence proof, with no efficient uniform construction asserted. $\square$

For comparison, [Theorem 5](Randomness.md) forces at least $\log(1/\delta)+\gamma_d\log N-O_{a,d}(1)$ bits for a fixed deadline and linear work cap, by taking the cap parameter slightly above the allowed work. Thus the additive logarithmic term has a positive coefficient for every fixed deadline, but its coefficient can be made arbitrarily small by allowing the deadline to depend on it. In particular for $\delta=N^{-c}$ the infimum asymptotic seed coefficient over constant deadlines is $c$, and no single fixed deadline attains it. This comparison counts all private initialization randomness and assumes the start before that randomness is known.
