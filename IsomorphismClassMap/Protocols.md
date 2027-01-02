# Exact simulation, orbit distributions and lowness

Consider graph isomorphism, dense tensor isomorphism over an explicitly presented finite field and its special-linear version. A field is given by a binary prime and a dense irreducible defining polynomial. Tensor dimensions, slot lists and arrays are explicit, with positive dimensions. The field may vary between comparisons. The [Complexity Zoo entries on tensor isomorphism](https://complexityzoo.net/Complexity_Zoo%3AT) and [statistical zero knowledge](https://complexityzoo.net/Complexity_Zoo%3AS) give orientation. We distinguish an individual language from the class of algorithms with oracle access to it.

**Results.**

* The three comparisons, and any monotone span program on a polynomial list of them, have a pair of efficient samplers with exactly equal laws on positives and disjoint supports on negatives, conditional on a common validity test. With ordinary fair coins the samplers can instead have exact equality versus distance at least $1-2^{-s}$ in time polynomial in the input size and $s$.
* Positives have a perfect zero-knowledge proof against arbitrary polynomial-time verifiers with a strict polynomial-time simulator and no simulation failure. Negatives have perfect simulation against arbitrary polynomial-time verifiers in expected polynomial time. In particular both sides belong to $\mathsf{SZK}$. The positive language lies in $\mathsf{NP}\cap\mathsf{coAM}$ and in the second level of the low hierarchy.
* Even arbitrary polynomially adaptive deterministic computations using the comparisons and exact factored stabilizer orders have both output predicates in $\mathsf{AM}\cap\mathsf{coAM}$. They are low for $\mathsf{AM}$, $\Sigma_2^p$ and $\mathsf{ZPP}^{\mathsf{NP}}$. This last assertion does not require a zero-knowledge simulation of the adaptive transcript.

All zero-knowledge statements here concern classical stand-alone interaction, with auxiliary input to the verifier, an unrestricted honest prover and statistical soundness against unbounded provers. We give the proofs to specify exactly where the time bound on the simulator changes. They use the ideas of [Goldreich, Micali and Wigderson, Protocols 2 and 3](https://doi.org/10.1145/116825.116852) and [Goldreich and Teichner on super-perfect simulation](https://eccc.weizmann.ac.il/report/2014/097/).

## 1. Exact distributions with a common validity flag

Use a pair of deterministic polynomial-time maps $F_b(r)$, $b\in\{0,1\}$, on uniform $m$-bit strings $r$. A polynomial-time predicate $V(r)$, independent of $b$, is true with probability at least $3/4$. Write $D_b$ for the law of $F_b(r)$ given validity. Require

$$
D_0=D_1\quad\text{on positives},\qquad
\operatorname{supp}D_0\cap\operatorname{supp}D_1=\varnothing
\quad\text{on negatives}.
$$

With $s+1$ independent attempts and a common special output upon total failure, the unconditional laws are exactly equal or have total variation distance at least $1-2^{-s}$. This is a direct distributional reduction to Statistical Difference with the far case representing the complement. It also gives the $\mathsf{SZK}$ conclusion by [Sahai and Vadhan](https://web.cs.ucla.edu/~sahai/work/web/2003%20Publications/J.ACM2003.pdf). A common valid output with its two openings is an NP witness for the positive case. No assumption of exact uniform sampling on an arbitrary finite set with a fixed number of fair bits is needed.

For a finite group action take $F_b(r)=g(r)X_b$, where the valid coins give exactly uniform $g$. Uniformity on the orbit follows because all fibers have stabilizer size. Use the symmetric group acting on graphs and products of general linear groups acting on tensors. To require determinant one in a factor, append a coordinate initially and finally one and multiply it by the determinant of the acting matrix. This permits the same ambient sampling for both tensor problems. Simultaneous arrays, dual slots and prescribed products of determinant powers also work, using one extra coordinate with the prescribed endpoint for each character equation.

One samples permutations by factorial ranks. Sample finite field elements by uniform ranks below the field order and matrices by independent entries followed by an invertibility test. For a uniformly random square matrix the probability of invertibility is at least $\prod_{j\ge1}(1-2^{-j})>0$. In each rank choice use rejection with a polynomial cap, padding with unused coins. For a matrix trial require successful entry samples and invertibility. Its conditional law is uniform on invertible matrices. Cap independent trials at each stage so that the sum of all failure probabilities is at most $1/4$. All tests are independent of the chosen endpoint. Malformed and incompatible comparisons can use deterministic equal or distinct constants as appropriate.

## 2. Linear combinations of positive comparisons

Let $a_1,\ldots,a_k,t$ be vectors in one explicit finite-dimensional space over a finite field, possibly unrelated to any comparison field. Each column $a_i$ has an associated comparison, with repetitions allowed. Accept precisely when $t$ belongs to the span of the columns with positive comparisons. This is the column convention for a monotone span program.

For secret bit $b$ choose a uniform solution of

$$
\sum_{i=1}^k u_i a_i=b t.
$$

If $t$ is outside the span of all columns, return the constant negative construction. Otherwise use a fixed solution for $t$ and independent uniform coordinates in a basis of the kernel, with the same validity test for both bits. For each bit of the fixed-length field encoding of each $u_i$, use that bit as the selector of a fresh sample from the associated comparison pair. Output just the ordered sample strings. Require all random choices valid. Independent retries with fresh blocks of random bits and a common success flag make the combined validity probability at least $3/4$ while preserving the exact conditional laws.

If the span test passes, translation by a solution for $t$ supported on positive columns bijects the two solution sets. The negative columns keep their selectors and positive columns have identical laws. If the two output supports meet, the selectors on every negative column must coincide bit by bit. Subtracting the two solutions gives a representation of $t$ on positive columns. This proves the dichotomy, even for binary-encoded characteristic. The same proof works for any input pairs satisfying §1.

For example, take columns of an oriented incidence matrix labeled by comparisons and target the difference of two unit vectors. The test asks whether two specified vertices are connected by edges with positive comparisons. A path gives a telescoping sum and a component indicator separates the target in the disconnected case. This illustrates that the comparisons can be combined before running the interactive proof.

## 3. Positive proofs with strict perfect simulation

In one round the prover has eight independent attempts. In each it draws $r$ and a fair bit, using the first valid $r$ with bit zero. If none succeeds it sends a stop flag and the round fails. Otherwise it sends $y=F_0(r)$. The verifier challenges by a fair bit $c$ and the prover opens $y$ by sending a uniformly chosen valid preimage under $F_c$. The verifier checks the opening. With equal laws, completeness is at least $1-(5/8)^8$. With disjoint supports, any first message can answer at most one challenge, so soundness is at most $1/2$. Two independent sequential rounds, requiring both successes, suffice for the usual constants.

Fix the deviating verifier's random tape and the history. Interpret malformed challenges by a fixed bit rule and allow the verifier to halt, recording no answer in that case. For a halt use a fixed fictitious challenge internally. In each of eight simulation attempts draw $r$ and a fair guess $c$. On validity, run the verifier from the fixed history on $F_c(r)$ and use the attempt only if its challenge equals $c$. On a positive input the proposed message has the same conditional law for either guess. Hence success has probability $\Pr[V]/2$ independently of that message. Given success and the message, the preimage is uniform among valid openings for the actual challenge. On exhaustion run the verifier on the real stop flag from the same history. Thus the flag is part of the proof system, and every simulator output has exactly the real distribution. Each round uses a bounded number of attempts. Histories compose by conditional equality, giving strict polynomial time with no failure symbol.

## 4. Negative proofs with expected perfect simulation

For an honest verifier alone the negative proof is short. Choose a bit $b$ uniformly and send a sample $y$ from $D_b$. Ask the prover for $b$. On disjoint supports its reply is determined, so the honest verifier can simulate it perfectly. On equal laws even an unbounded prover can only guess. Use capped trials with an automatic pass on sampling failure and repeat twice, making the failure probability per trial at most $1/100$.

An arbitrary verifier could instead ask the prover to classify a chosen string. The following modification deals with this by proving the origin of the sample before the prover classifies it. The proof works for the whole dichotomy in §1.

**An opening test.** To commit to a bit $a$, send a fresh sample from $D_a$. An opening presents the bit and valid coins realizing the sample. On disjoint inputs the bit is uniquely determined by a valid opening. On equal inputs the commitment hides the bit exactly.

For fixed $y$, consider a Boolean circuit for the relation on $(b,r)$ that $V(r)=1$ and $F_b(r)=y$. Use NAND gates, constant pins and a required output bit. View the circuit as local tables of valid wire values. A gate has four ordered rows before shuffling, one for each input pair, and a pin has one. Use one variable per wire, including input bits. For each copy of the opening test, the verifier holding a satisfying assignment does the following.

1. Choose a fresh independent mask bit per variable. Add the mask modulo two to every occurrence of that variable in every table. Shuffle the rows of each table independently and uniformly. Commit separately to every entry bit of the shuffled masked tables.
2. For challenge zero reveal the masks, row permutations and all openings. The check is that these are exactly the masked shuffled tables.
3. For challenge one give the masked assignment and one row index per table, opening only those rows. The check is that each opened row agrees with that common masked assignment on its variables.

Under disjointness, valid replies to both challenges on the same commitments give a satisfying assignment by removing the masks from the second reply. The first reply fixes the tables and unique bit openings ensure agreement. This works even with repeated occurrences of the same wire.

Under equality, conditional on successful sampling, the first messages are independent of the entire assignment and of the masks and shuffles. Moreover for a fixed challenge the joint distribution of the first messages and reply is independent of the assignment. For zero the assignment is never used. For one, the masked assignment is uniform, and the selected row positions are independently uniform because of the shuffles. The opened bits are determined by this masked assignment. Their coins have the law of fresh valid coins for these bits, and the remaining commitments have the common law. This describes the joint law even when the challenge is chosen as a function of all first messages, by restricting the fixed-challenge joint laws to the corresponding events.

**Protocol.** The verifier samples $(b,r)$ with a fair bit and valid coins and sends $y=F_b(r)$ with the first messages of $t=m+2$ independent copies of this test. The prover sends a uniform $t$-bit challenge. The verifier gives the corresponding replies. The prover checks all replies, stopping on invalidity, and otherwise returns the unique origin bit of $y$ if one exists, or zero if there is none. The verifier requires the correct bit. Use bounded rejection for every sampling step, treating any sampling failure as an automatic pass with an explicit stop signal. Draw all needed samples before the first message. The failure probability is independent of the assignment because validity is selector-independent, and can be made at most $1/100$. Malformed prover challenges are rejected.

On disjoint inputs this has perfect completeness. With equal laws, conditioned on no sampling failure, $y$ is independent of $b$ and the joint reply law just proved holds for all copies together. Thus a cheating prover guesses $b$ with probability at most $1/2$. Two sequential rounds suffice.

**Simulator.** Fix the verifier tape and history and process one round. Simulate a uniform challenge and check the replies. For invalid replies reproduce the prescribed stop. For valid replies try up to $2^t$ further independent challenges from the same state, seeking another valid vector different from the first. At a differing coordinate the two valid replies recover an assignment and hence the correct origin bit. If no second vector is found, enumerate the at most $2^{m+1}$ pairs $(b,r)$ and apply the real prover's rule, including its default. Retain only the initial interaction in the simulated view.

For fixed first messages let $k$ of the $2^t$ challenge vectors receive valid replies. When $k=0$ there is no extra work. When $k=1$, the expensive branch occurs with probability $2^{-t}$ and costs at most a polynomial times $2^t$. When $k\ge2$ the expected number of additional trials averaged over the initial challenge is at most

$$
\frac{k}{2^t}\frac{2^t}{k-1}\le2.
$$

The contribution of the exhaustive fallback is at most a polynomial times $k\exp(-(k-1))$. Both estimates are uniform in the history. This proves expected polynomial time and exact simulation. The time bound differs from §3. For a bounded-time approximation, truncate the additional challenges after a polynomial number $L$ of trials. For $k\ge1$ the probability of needing the fallback is then at most $2^{-t}+1/L$. This elementary truncation alone gives inverse-polynomial accuracy. For the usual negligible statistical error one can instead use the statistical zero-knowledge theorem cited in §1.

## 5. Adaptive decisions and exact factored orders

Here we prove a different statement, allowing arbitrary polynomially many adaptive comparisons and requests for the orders of their homogeneous stabilizers, even with factorizations. In a determinant-constrained comparison use the stabilizer of the source with its appended coordinates from §1. For a single monotone span query one can simply evaluate the underlying comparisons followed by linear algebra.

Use the swapped orbit rectangle of [Entropy](../IsomorphismAndRestrictedCounts/Entropy.md) with an additional order test. For ambient group $G$ of known order $N$ and endpoints $X,Y$, let $H_X,H_Y$ denote the two stabilizers. For each, guess a list of generators of a subgroup $U\le H_X$, respectively $W\le H_Y$, checking each generator directly. A full list needs at most $\lceil\log_2 N\rceil$ generators since each strict enlargement at least doubles the order. Guess their orders $u,w$, checking divisibility into $N$. Verify these **generated** group orders by [Babai's bounded-round group order theorem](https://doi.org/10.1137/0405008). The theorem supplies an AM test because permutations and finite-field matrices have unique encodings with polynomial-time operations. Verify any supplied prime factorizations by primality, ordering and multiplication.

For a declared positive comparison require a valid transporter. Put $\delta=1$ for a declared negative and zero otherwise. Consider the set $S$ of ordered pairs

$$
(gX,g'Y),\qquad g,g'\in G,
$$

also allowing the reversed order when $\delta=1$. Membership has polynomial witnesses. Assuming the generated subgroup orders are correct, put $T=2^\delta N^2/(uw)$. Then

$$
|S|=\frac{T}{[H_X:U][H_Y:W]d},
$$

where $d=2$ for an incorrect negative answer and $d=1$ otherwise. Indeed the two orbit rectangles produced by reversal are equal or disjoint. For an order-only query one can use the positive comparison of the source with itself. Thus the size is $T$ for correct full data and at most $T/2$ for any remaining error.

For clarity, a direct public-coin size test works on this gap. For $T=1$ nonemptiness already forces equality. Otherwise hash fixed-length encodings of $S^8$ by a uniformly random affine binary map to $\lceil\log_2 T^8\rceil-2$ bits. Ask for one tuple hashing to zero with its membership witnesses. In the full case the expected number $\mu$ of hits lies between two and four, and pairwise independence gives second moment at most $\mu+\mu^2$. Cauchy–Schwarz gives hit probability at least $2/3$. In the small case the expectation is at most $4/2^8$, bounding the hit probability from above.

For either prescribed final output bit, Merlin supplies a complete consistent deterministic transcript with the data above. All query sizes and record lengths have polynomial upper bounds fixed before receiving the transcript. Arthur sends the public random strings for all tests at once, using padded independent blocks and parallel majority amplification. Merlin can choose the transcript after seeing those strings. To justify this order of moves, let $B$ bound the bit length of the padded transcript including all guesses except the AM replies. For any fixed incorrect transcript at least one deterministic check fails or one AM claim is false. Make its probability of admitting passing replies at most $2^{-B-4}$. A union bound over all transcripts proves soundness. For a correct output fix one truthful full transcript in advance and make the sum of its test errors at most $1/4$. Correctness of each order and comparison enforces the actual adaptive path inductively. We have proved membership of both output predicates in $\mathsf{AM}$.

## 6. Low hierarchy consequences

The same lowness statements apply to each adaptive output predicate. By [Arvind and Köbler, Theorem 2 and the discussion preceding it](https://eccc.weizmann.ac.il/report/1999/033/download/), $\mathsf{AM}\cap\mathsf{coAM}$ is low for $\mathsf{ZPP}^{\mathsf{NP}}$, and also low for $\mathsf{AM}$ and $\Sigma_2^p$. In particular the first lowness assertion uses the nested oracle convention

$$
\mathsf{ZPP}^{\mathsf{NP}^L}=\mathsf{ZPP}^{\mathsf{NP}}.
$$

For an individual comparison or the positive span test, membership in NP from §1 therefore puts the language in $\mathsf{Low}_2^p=\{L\in\mathsf{NP}:(\Sigma_2^p)^L=\Sigma_2^p\}$, extending the familiar [low-hierarchy placement of graph isomorphism](https://doi.org/10.1016/0022-0000%2888%2990010-4). The adaptive predicates retain the lowness equalities. Their membership in NP does not follow from these arguments. Likewise the existential entropy certificates and the AM verification of full orders here do not put a full adaptive transcript in zero knowledge.
