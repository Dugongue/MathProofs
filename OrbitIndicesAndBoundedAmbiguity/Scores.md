# Adaptive queries with predicted numbers of positive answers

Write $M$ for the following class. A polynomial-time verifier returns either invalid or an integer in a known polynomial range. On a negative input there are no valid words. On a positive input a unique word has the highest score. All words have a fixed polynomial length with canonical padding. Let $M_{\rm tot}$ instead require a unique optimum on every input and read a polynomial-time decision bit from it.

## Weighted batches

Consider a deterministic polynomial-time computation using a language $A\in M$. At a batch of $m$ queries, before seeing the answers, the machine specifies strictly positive rational probabilities $p_0,\dots,p_m$ summing to one. These may depend on the entire earlier history. Require polynomial-time generation and polynomial bit length. Suppose on every input the product of the probabilities assigned to the **actual numbers** of affirmative answers is at least $1/B$ for a known polynomial-time computable polynomially bounded integer $B\ge1$. Impose no such lower bound on hypothetical transcripts. Use fixed polynomial clocks on every history.

**Theorem.** The decision can be made with $B-1$ parallel queries or $\lceil\log_2 B\rceil$ adaptive queries to a possibly different language in $M$. Conversely $B-1$ parallel queries meet the hypothesis by uniform weights. If $A\in M\cap\mathrm{coAM}$ the new language may also be chosen in this intersection.

**Proof.** Guess an entire answer transcript, providing a valid $A$-word for each claimed yes. Simulate the computation and starting from $[0,1)$ split the current interval at each step in the ordered proportions $p_0,\dots,p_m$. Retain the subinterval indexed by the claimed count. Discard malformed histories and intervals of final width less than $1/B$. Exact rational endpoints have polynomial bit length by multiplying the denominators of the polynomially many displayed probabilities.

The true answer transcript survives. At the first discrepancy a competitor can only omit true yes answers, so its count is strictly smaller. The competitor's right endpoint is at most the true left endpoint. Therefore

$$
 k=\lceil B\cdot\text{left endpoint}\rceil
$$

lies between $0$ and $B-1$ and is strictly greatest on the true transcript, since each retained interval has width at least $1/B$. There can be many words encoding the true transcript. Break ties by the sum of scores of the affirmative witnesses, using a sufficiently large polynomial radix for the first coordinate. For the correct transcript every affirmative position has a unique best witness. Thus the overall score has a unique maximum.

Let $b$ be a transcript's output bit and $b_0$ the output on the all-negative simulation, with an arbitrary default if that simulation is malformed. Positivity ensures $k=0$ only for all-negative answers. Define

$$
 h=k+\mathbf1\{(k\bmod 2)\ne (b\oplus b_0\oplus1)\}.
$$

Then $1\le h\le B$, including when $k=0$. Its parity determines $b$. An increase of at least one in $k$ cannot decrease $h$. All words of the true transcript have the same $h$, so the unique score maximum attains the largest $h$ even when a lesser score ties its $h$-value. The threshold question $h\ge j$ is in $M$: restrict admissibility to this predicate and keep the original score. Whenever the test succeeds the global winner is still present. Querying thresholds $2,\ldots,B$ in parallel or searching the $B$ possible values proves the bounds. This includes $B=1$.

If $A$ is also in coAM, each threshold is a deterministic polynomial-time computation with oracle $A$, by reading the real transcript. Both labels of each query admit public-coin verification since $A\in\mathrm{NP}\cap\mathrm{coAM}$. To certify a computation, Arthur supplies random tapes for all slots and Merlin returns an entire transcript with the associated verification messages. Amplify soundness below the reciprocal of ten times the total number of possible query strings, labels and slots combined. This costs polynomial time since query lengths are polynomial. A union bound then handles a false answer selected after the randomness is seen. Amplified completeness on the true transcript follows by a union bound over actual slots. This works for either output bit, proving the refinement. $\square$

Examples include variable widths with $\prod_i(m_i+1)\le B$ on the actual path. Polynomially many batches with at most a fixed number of incorrectly predicted counts also suffice. With at most $s\ge1$ nonempty batches of width at most $w$, assign probability $1-1/(2s)$ to each prediction, distributing the remainder uniformly across alternatives. With at most $c$ errors the probability product is at least $(2sw)^{-c}/2$. Empty batches have weight one.

## Equivalent descriptions and a tournament distinction

For polynomially bounded $2^k$, the class of decisions by $k$ adaptive $M$ queries equals that by $2^k-1$ parallel $M$ queries. The reverse simulation unfolds the full answer tree. Constantly many adaptive rounds of polynomial width have the same decision power as one polynomial batch. All these statements concern a class of oracles, not the preservation of one fixed oracle.

Allowing arbitrary polynomial bounds, the parallel class is $M_{\rm tot}$. The forward direction uses the transcript optimum just constructed. Conversely combine score $s$ and output bit $b$ as $2s+b$, and ask all thresholds. Each has the original unique optimum whenever nonempty. Moreover $M_{\rm tot}\subseteq\mathrm{SPP}$. With $c_i$ valid words at score $i$ and $a_i$ such words outputting one, the signed sum

$$
 \sum_i a_i\prod_{j>i}(1-c_j)
$$

equals the answer bit. All factors and the sum have polynomial signed witness representations. A verifier can also guess the winning word with the desired bit and ask one $M$ question about a strictly higher word, accepting only on a negative answer. This works for either polarity. It does not eliminate the query.

Equivalently one may ask whether a single circuit with a polynomial **numerical** score range has one top candidate or between two and a known polynomial number of them. From $M_{\rm tot}$ duplicate exactly the valid candidates carrying bit zero and give invalid encodings strictly lower scores. Conversely guess a nonempty sorted list of at most $c$ distinct candidates sharing score $s$, with score $(c+1)s+\text{length}$, where $c$ is the multiplicity bound. The unique best list is the full top set. Its length determines the answer. For language reductions the multiplicity promise must hold on every image. This extra numerical restriction matters because general one-voter comparison already captures $\mathrm P^{\mathrm{NP}}$ by [Gilboa, Goldberg, Koutsoupias and Nisan, Theorem 4.2 and Section 6](https://arxiv.org/pdf/2510.19084#page=9).

For GI, the [canonical table](Index.md) of any subgroup of the source automorphism group is verifiable directly. On an isomorphic pair also require a map $f$ to the target that is least in $fU$, using the same greedy coset algorithm. A negative pair has no such witness. Scoring by $\lfloor\log_2|U|\rfloor$ gives a unique best word on every affirmative pair. Thus the theorem applies to GI. Application to an arbitrary tensor language via this particular argument would require an $M$ theorem for it. EP and SPP by themselves are not used as a substitute.

For earlier bounded query techniques see [Buss and Hay](https://www.cs.toronto.edu/tss/files/papers/1-s2.0-089054019190075D-main.pdf).
