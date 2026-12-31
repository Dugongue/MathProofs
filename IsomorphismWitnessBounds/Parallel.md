# Two parallel checks for an adaptive computation

Let $\mathcal O$ consist of the graph and tensor comparisons and exact stabilizer orders of [Isolation](Isolation.md). This chapter uses [the divisor records](Orders.md), in particular their cited small-prime subgroup coding input. We do not need the count of records here.

**Theorem 1.** There is one fixed total language $D\in\mathsf{NP}\cap\mathsf{coAM}$ with the following property. Every polynomial-time nondeterministic computation making polynomially many **adaptive** requests to $\mathcal O$ has a polynomial-time nondeterministic simulation making just **two parallel questions** to $D$ after its guesses. It accepts only for the answer pair $(1,0)$. There is a bijection of accepting computations preserving outputs and all original choices. In particular,

$$
\begin{aligned}
\mathsf{FP}^{\mathcal O}&\subseteq\mathsf{FUP}^{D[2]}_{\parallel,\mathrm{total}},\\
\mathsf{UP}^{\mathcal O}&\subseteq\mathsf{UP}^{D[2]}_{\parallel},\\
\mathsf{FewP}^{\mathcal O}&\subseteq\mathsf{FewP}^{D[2]}_{\parallel}.
\end{aligned}
$$

The last simulation preserves the precise ambiguity bound. Both decisions for any language in $\mathsf P^{\mathcal O}$ use the first simulation with an output test. In particular one final accepting query to a fixed difference of two nested $\mathsf{NP}\cap\mathsf{coAM}$ languages suffices. For graph queries alone [Queries, Theorem 1](Queries.md) gives one final **negative** answer to a language also in $\mathsf{coNISZK}$.

**Proof.** Use order requests for points in the original actions and in two-copy actions with exchange. For comparison of $x,y$, ask for the orders $a,b$ at the two points and the order $w$ at the pair. Read the answer from $w=2ab$ versus $w=ab$. In particular, a positive comparison does not require the simulator to choose a transporter.

For a list of such points and proposed orders $m_i$ write $h_i$ for the true orders. Consider the nested predicates
$$
U=[\forall i\quad h_i\ge m_i],\qquad
V=U\ \wedge\ [\exists i\quad h_i>m_i].
$$
Use a tag bit to choose the predicate defining $D$. Reject malformed lists deterministically. For either predicate, a positive answer has polynomial certificates. Supply for each point a verified divisor $M_i\mid h_i$ and test the corresponding inequalities on the $M_i$. Soundness follows by monotonicity and completeness by taking full records.

For $\mathsf{coAM}$, the exact orders can be proved simultaneously in a public-coin protocol. In fact, a valid divisor record and an orbit lower-bound test suffice. For point $i$ the orbit has size $K_i=|G_i|/M_i$ for a correct record, and at most $K_i/2$ for any proper one. The affine hash test in [Queries, Theorem 6](Queries.md) separates these alternatives by a constant gap. If a list and all records use at most $p$ bits under fixed padding, repeat independently to error below $2^{-2p-5}$ per test. Reveal all coins together, using prefixes for the requested dimensions. A union bound over all potential record lists prevents any false full claim except with bounded error. Correct records for the true orders pass simultaneously with high probability. Check the negated predicate on the certified values. This gives $\mathsf{coAM}$, and in fact proves the same two-sided interactive bound for any polynomial-time predicate on the orders.

Simulate the original choices and guess exactly the padded order strings, **without** guessing any divisor records. Compute later requests from these answers. On a putative accepting computation send the resulting list to the two predicates in parallel. The answer $(1,0)$ is equivalent to $h_i=m_i$ at every position, including for an empty list. Induction on the request number forces each true query and answer. Thus every accepting path has one extension and no spurious path survives. Unambiguity is asserted relative to the actual oracle answers. The questions can depend on the original and simulated guesses. $\square$

## Deterministic parallel computation

**Theorem 2.** For any fixed number of rounds of parallel requests to $\mathcal O$, the full transcript and deterministic output can be computed by a deterministic polynomial-time procedure with one parallel round to a fixed language in $\mathsf{NP}\cap\mathsf{coAM}$. A single exact stabilizer order with ambient order $N$ needs only $O(1+\log N)$ such parallel questions. These questions are fixed before any answers or guesses.

**Proof.** For a single order use the sorted prime factorization $N=\prod_\ell\ell^{a_\ell}$. Index the pairs $(\ell,j)$ for $1\le j\le a_\ell$ in order. There are at most $\lfloor\log_2 N\rfloor$ positions. At each possible position ask if the pair is present and $\ell^j\mid h$. The existential proof supplies the unique checked factorization of $N$ and a divisor record with $\ell^j\mid M$. Full records give completeness. For the negative answer, the public-coin protocol also permits Merlin to supply that same verified factorization. No wrong factorization passes.

The deterministic reader needs the identities of the primes. Alongside the divisibility questions request the entire unique factorization bit by bit. It has length $O(1+\log N)$ in a fixed padded self-delimiting encoding, for instance by listing the primes with repetitions and doubling the bit cost for delimiters. Each bit and its negation have unique certificates via the same sorted factorization, so these questions are even in $\mathsf{UP}\cap\mathsf{coUP}$. This proves the first construction, including $N=1$. No deterministic factorization step is assumed.

For a fixed number $r$ of adaptive rounds one can instead use scores. Expand all comparisons into the three order requests within their own round. Guess each round's answers with divisor records, and let the round score be the sum of the integer parts of the binary logarithms of the proposed orders. Impose polynomial clocks and size bounds and use a common polynomial upper bound $B$ for a round. Encode the vector of scores as an integer $S$ in base $B+1$ with earlier rounds more significant. At the first erroneous round the true questions are still in force and some proposed order has lost a factor of at least two, so the score drops. Thus every maximum transcript has all the true answers. The certificates for one such transcript can be numerous.

For each desired bit $b$ of the transcript or output, ask all thresholds on $2S+b$. These are polynomially many since $r$ is fixed. A passing transcript with records proves a positive answer. For the complement, use the public-coin proof of correctness on the guessed adaptive transcript, and test failure at that true transcript. The same union bound works over all padded transcripts and records, with verifier randomness for each orbit test padded to the maximum needed size. Thus each question is in $\mathsf{NP}\cap\mathsf{coAM}$. The parity of the largest passed threshold is the desired bit. Use a single tagged language for a fixed machine with fixed polynomial clocks, rejecting incorrectly formatted queries directly. $\square$

## Checking supplied records noninteractively

**Theorem 3.** On lists of points accompanied by records, the total language $E$ saying that **all records are valid and some record is proper** belongs to $\mathsf{NP}\cap\mathsf{coNISZK}$. Thus a single noninteractive test checks an entire proposed adaptive computation once the records have been supplied. Their multiplicity is exactly the product in [Orders](Orders.md) on a true transcript with the stated independent record convention.

**Proof.** After deterministic validation, propriety has a witness consisting of a larger verified divisor for some point. For the noninteractive complement use the high-entropy side of [Entropy Approximation of Goldreich, Sahai and Vadhan](https://people.seas.harvard.edu/~salil/research/niszk-abs.html). Invalid lists are immediate positives for the complement. For valid lists put $B=\prod_i |G_i|/M_i$ and $a=\prod_i h_i/M_i$. An independent uniform orbit sample for each point gives a uniform tuple on $B/a$ values. Twelve independent copies have entropy $12\log_2 B$ bits at fullness and at most $12\log_2 B-12$ bits otherwise.

To realize the circuit with fair bits, sample permutations by bounded rejection on mixed-radix indices and matrices by rejection of singular matrices with independent uniform entries. The nonsingular fraction is $\prod_{j=1}^d(1-q^{-j})\ge1/4$ by isolating the first factor and using $1-\sum_{j\ge2}2^{-j}$ for the rest. Field entries use rejection on binary indices. For special-linear matrices divide the first column by the determinant, which gives equal preimage counts. Exchange uses an additional fair bit. Capping each rejection loop and returning a fixed value on timeout gives a coupling failing with probability $\delta$ exponentially small in the chosen polynomial cap, by a union bound. If the total output length is $l$, the entropy change is at most $1+\delta l$ by conditioning on the coupling error bit in both directions. Choose caps to make this less than two. The integer threshold $\lfloor\log_2(B^{12})\rfloor-5$ leaves more than a unit gap on either side. The case $B=1$ is direct. This proves the claim. $\square$

The two questions of Theorem 1 remove the multiplicity of all records at once. The one question of Theorem 3 retains that multiplicity. Neither conclusion assumes canonical generating tables for arbitrary matrix groups.
