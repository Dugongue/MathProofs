# Adaptive proof queries with spread-out accepting paths collapse to AM

A polynomial-time randomized verifier reads a single fixed proof table adaptively. We give a sufficient condition for its language to be in AM. It concerns just **one successful strategy on yes inputs**. No distributional assumption is made on cheating strategies or on no inputs. There can be polynomially many adaptive probes and arbitrarily many polynomial-length feedback bits. One consequence is an upper bound for weak randomized reductions to total NP search.

[The free-game theorem of Aaronson, Impagliazzo and Moshkovitz](https://arxiv.org/abs/1401.6848) treats independent questions to separate provers. The method here uses a hidden random sample from an unlabelled pool, followed by a counting test on the entire adaptive decision process. It does not require drawing a conditional question given a history, or computing the probability of a single probe. Even the reference sampler may be a nonuniform circuit supplied by the prover.

## 1. Statement

All polynomial bounds are fixed as part of a protocol. At input $x$ of length $n$, the verifier uses $p$ random bits, makes $k\ge1$ adaptive probes to a fixed function $f$ and accepts or rejects. Use fixed-width padded questions and answers, padding the number of probes as needed. Allow a polynomial-time local legality predicate on question-answer pairs with at least one legal answer at every question. The table must be legal everywhere. Independent tables can be combined by tagging.

For fixed $f$ let $Q^f(r)$ denote the vector of the $k$ questions asked on tape $r$. The accepting question measure is the subprobability measure
$$
 \mu_f(q)=2^{-p}|\{r:Q^f(r)=q,\ V^f(x;r)=1\}|.
$$
For a subprobability measure $\mu$ on vectors, let $\mu_S$ denote its marginal on positions in $S\subseteq[k]$. Say $\mu$ satisfies the projection bound for reference law $\nu$ and parameter $D\ge1$ if for every nonempty $S$
$$
 C_S(\mu,\nu)=\sum_z\frac{\mu_S(z)^2}{\prod_{i\in S}\nu(z_i)}\le D^{|S|}.          \tag{1}
$$
Here $0/0=0$ and a positive numerator over zero is infinite.

**Theorem 1.** The following class of languages equals AM.

* On each yes input there are a legal $f$, a submeasure $\mu\le\mu_f$ of mass at least $1/2$, and a polynomial-size Boolean sampling circuit for $\nu$ using uniform random bits such that (1) holds for a polynomial bound $D$.
* On each no input every legal $f$ has acceptance at most $1/3$.

The yes parameters need not be efficiently found. The submeasure need not be given to anyone. The sampling circuit may depend on $x$ and the successful table. For $k=1$, a public-coin AM challenge and the response function of an honest Merlin give the reverse inclusion directly with $D=1$.

One may instead specify separate reference circuits for each position, with denominator $\prod_{i\in S}\nu_i(z_i)$. To recover (1), sample a position with probability at least $1/(2k)$ each and run its circuit. This replaces $D$ by $2kD$.

## 2. A hidden sample of table entries

Fix a reference sampler and an integer $b$ bounding the bit length of a question-answer pair. Draw $m$ independent questions with law $\nu$. Show a prover their sorted multiset only. Obtain one legal answer per distinct question. In the original hidden order write $Z_i=(X_i,Y_i)$ for the question and the reported answer.

**Lemma.** For any $\ell\ge1$ and $\epsilon>0$, polynomial $m$ in $\ell,b,1/\epsilon$ suffices to ensure that the first $\ell$ pairs are within $\epsilon$ in total variation of the following experiment. Sample a fixed legal function $F$ from a distribution depending on the prover, independently draw $\ell$ fresh questions from $\nu$, and use $F$ throughout.

**Proof.** The pairs are exchangeable. Put $W_h=(Z_1,\ldots,Z_h)$ and $a_h=H(Z_{h+1}\mid W_h)$ in bits. The $a_h$ decrease weakly by exchangeability and conditioning. For $m\ge L+\ell$, telescoping gives an $h<L$ such that $a_h-a_{h+\ell-1}\le(\ell-1)b/L$. Write $W=W_h$. Conditional on $W$, the expected relative entropy of the next $\ell$ pairs from the product of their conditional marginals is at most $\ell(\ell-1)b/L$ by the entropy chain rule. Moreover
$$
 (m-h)I(W;X_{h+1})\le I(W;X_{h+1},\ldots,X_m)\le hb
$$
since the questions are independent before conditioning and the future is exchangeable given $W$.

Use as comparison law, given $W$, independent pairs drawn by first sampling the question from $\nu$ and then its answer according to the conditional law given $W$ and that question. Use arbitrary legal values at null events. The expected relative entropy to this comparison law is the preceding relative entropy plus $\ell I(W;X_{h+1})$, by factoring the likelihood ratio. By Pinsker's inequality the total variation distance, including $W$, is at most
$$
 \sqrt{\ell(\ell-1)b/L+\ell Lb/(m-L)}.
$$
Take $L\ge 2\ell^2 b/\epsilon^2$ and $m\ge L+\ell+2\ell Lb/\epsilon^2$. Copy the first answer on each question to its later occurrences. This leaves the actual law unchanged. The comparison now uses one independent draw per distinct question conditional on $W$, exactly as if the entire legal function were sampled first. Drop $W$ and use exchangeability to return to the first $\ell$ entries. This proves the lemma.


## 3. A score for adaptive transcripts

Fix a legal $f$ and sample an array $X_{ij}$ of independent $\nu$-questions, $1\le i\le k$, $1\le j\le R$. Its empirical distribution at row $i$ is $\widehat\nu_i$. Define the nonnegative score
$$
 Z=\sum_q \mu_f(q)\prod_{i=1}^k
                 \frac{\widehat\nu_i(q_i)}{\nu(q_i)} .                    \tag{2}
$$
Use ratio zero for unsupported questions. Only $f$ on the array matters. A tape that contributes a nonzero term follows its actual adaptive path, and all the answers along it are available. In particular this is a function of the labelled array even if the labels came from a prover seeing a much larger pool. For a fixed table independent of the samples, $\mathbb E Z\le\|\mu_f\|_1$, with equality when the whole law is supported.

For completeness replace $\mu_f$ by the submeasure $\mu$ in (2), obtaining $Z_0\le Z$. Its mean is $w=\|\mu\|_1\ge1/2$. At supported $a,b$ the expected product of empirical ratios in a single row is
$$
 1-\frac1R+\frac{\mathbf1_{a=b}}{R\nu(a)}.
$$
Expand the product of these expectations across the independent rows in the second moment. Marking rows in $S$ where the indicator term was used gives
$$
 \mathbb E Z_0^2=
 (1-1/R)^k w^2+
 \sum_{\varnothing\ne S\subseteq[k]}
 R^{-|S|}(1-1/R)^{k-|S|} C_S(\mu,\nu).
$$
Consequently $\mathrm{Var}(Z_0)\le (1+D/R)^k-1$. Take $R\ge 2^{25}kD$, rounded up polynomially. Then the variance is at most $2^{-24}$.

Use $d=256$ independent arrays and let $P$ be the product of their scores for the same table. Take $\gamma=(5/12)^d$.

* On yes inputs using the witnessing sampler and fixed table, $P\ge\gamma$ except with probability at most $144d\cdot2^{-24}<1/100$, by Chebyshev and the union bound.
* On no inputs using any fixed sampler and any distribution on fixed legal tables independent of the arrays, $\mathbb E P\le (1/3)^d$ by conditioning on the table. Thus $\Pr[P\ge 2^{-36}\gamma]\le 2^{36}(4/5)^d<1/100$.

In the no case apply the hidden sample lemma with $\ell=dkR$ and $\epsilon=1/100$. The second probability bound becomes at most $2/100$ for answers supplied by an arbitrary prover on the sorted pool of $m$ questions. Invalid answers can be replaced for the analysis by arbitrary legal answers since the actual protocol rejects such tables. The transfer is for a **bounded event**. Transferring the expectation of (2) by total variation would be unjustified.

## 4. Testing the score with secret sampler coins

Merlin first specifies the reference sampling circuit within the prescribed size and seed bounds. Arthur generates the pool with independent seeds and obtains the table as in Section 2. After that commitment, Arthur reveals the selected arrays in their ordered positions but keeps the seeds secret.

Suppose the circuit has $s$ seed bits, and write $t(q)$ for the number of seeds producing $q$. Let $T$ be the product of $t(q)$ over the $\ell$ selected occurrences, counting repetitions. Arthur holds a uniform member of the Cartesian product of these seed sets, even conditional on the entire public transcript so far. Indeed conditional on the ordered questions the seeds are independent and uniform in their respective fibres, and the transcript has used only the questions. This remains true if Merlin's private randomness so far is included.

There is a polynomial-time checkable set of cardinality $N$ satisfying
$$
 P=\frac{2^{sd k}N}{2^{pd}R^{kd}T}.                                    \tag{3}
$$
An element gives, for each array, a verifier tape and one selected column per row. Check that the simulated verifier, following the recorded table, asks exactly the selected question at each step and accepts. For every **unselected** cell in these arrays also provide one seed producing its question. The selected cells need no seed. Use fixed-width encodings with unique padding. The extra choices multiply each contribution by the product of all unselected fibre sizes. Dividing by $T$ leaves the required reciprocal factors in (2). Counting accepting tapes and column choices proves (3). In particular the verifier has no need to evaluate any sampler probability.

Here are details of the counting protocol, using the lower-set method of Goldwasser and Sipser and the secret-member upper-set method of [Aiello and Håstad](https://johanhastad.se/szkin2rounds.pdf). All integer lengths are polynomially bounded.

Merlin claims positive integers $N',T'$ satisfying (3) with the claimed score at least $\gamma$. Reject if this fails or if the claims exceed their obvious encoding bounds. Use independent random binary affine hashes for the following two tests. Distinct inputs have independent uniform images. Send both challenges simultaneously.

1. For the upper test take a hash of the seed tuples to a range of size the least power of two at least $256T'$. Send the hash and the image of Arthur's hidden tuple. Require Merlin to return the exact tuple. If $T'=T$, the collision probability with another member is at most $1/256$. If $T>2^{18}T'$, the recovery probability is at most the range size divided by $T$, at most $1/512$. For each fixed hash and independent side information there is at most one correct guess per image.
2. For the lower test multiply the checkable set by $2^{18}$ dummy choices. Hash the enlarged universe to the largest power-of-two range of size at most $2^{18}N'/256$. Require an enlarged member hashing to zero. For $N'=N$ the expected number of hits is at least $256$, and the variance is at most the mean by pairwise independence. Thus the failure probability is at most $1/256$. For $N<2^{-18}N'$ the expected number of hits is at most $1/512$, bounding success by the same amount.


The upper-test hash image uses no data from the independent lower test. The lower test asks only for existence of a hit, so even additional information about the secret tuple does not affect its soundness bound. The protocol completes in constantly many messages. For $P\ge\gamma$ honest claims succeed with probability at least $1-2/256$. For $P<2^{-36}\gamma$ at least one of the two bad inequalities is necessary for claims reaching $\gamma$. Conditional on the transcript and claims, the corresponding test succeeds with probability at most $1/512$. Combining with Section 3 gives completeness above $2/3$ and soundness below $1/3$. The private-coin conversion of Goldwasser and Sipser, *Private Coins versus Public Coins in Interactive Proof Systems* (STOC 1986), and the [Babai–Moran constant-round collapse](https://doi.org/10.1016/0022-0000(88)90028-1) put this protocol in AM. This proves Theorem 1.

## 5. Consequences

**Theorem 2 (weak adaptive TFNP reductions).** Suppose a randomized polynomial-time decision procedure queries a total polynomially balanced polynomial-time checkable relation. For each input it gives the correct bit with probability at least $2/3$ against **every fixed choice function**, chosen before the random tape. Assume that for each input there is at least one legal function for which the measure of question vectors on correct tapes has a submeasure of mass $1/2$ satisfying (1) with some polynomial-size reference sampler and polynomial $D$. Then the language is in $\mathrm{AM}\cap\mathrm{coAM}$.

Indeed use the procedure as the verifier accepting on output one, then on output zero. The hypothesis gives the required yes conditions for the two applications, and correctness for all fixed functions gives the two no conditions. Consequently NP-hardness under such reductions would give $\mathrm{coNP}\subseteq\mathrm{AM}$ and collapse the polynomial hierarchy to level two by [Boppana, Håstad and Zachos](https://doi.org/10.1016/0020-0190(87)90232-8). For the broader randomized reduction setting compare [Mahmoody and Xiao](https://eccc.weizmann.ac.il/report/2009/139/). We do not assume that an adversary knowing the random tape must return answers giving a correct decision.

**Sufficient local condition.** For the witnessing table suppose at each step, conditional on the preceding questions and answers, the next question law is pointwise dominated by $D$ times a position-specific reference law. This is imposed only at positive-probability histories. Averaging over any omitted earlier positions preserves the domination. By the chain rule the full tape distribution projected to any $S$ of question positions is bounded by $D^{|S|}$ times the corresponding reference product. The same bound holds for any submeasure and implies (1), with the separate-law convention of Section 1. No ability to sample conditional histories efficiently is needed. Polynomially many adaptive steps are permitted even though the product of single-step overheads can be exponential.

**An adaptive example beyond local domination.** Take $k=n\ge2$ and $n$-bit questions. Ask $n-1$ independent uniform questions $x_i$. For the last question take the bitwise exclusive-or of the vectors
$$
 x_i\oplus e_i(f(x_i)),\qquad 1\le i<n,
$$
where each $e_i$ maps answers to a fixed list of at most $n$ possible $n$-bit masks and can be evaluated efficiently. Test any polynomial-time predicate of the transcript and private coins. For every fixed table the transformed vectors are independent, each with maximum point probability at most $n/2^n$. Any proper projection which includes the last question omits at least one of these independent contributions. Thus its density relative to the uniform product is at most $n$. Other proper projections have density one. The full law has density at most $2^n$, since the last question is deterministic. Condition (1) holds with $D=n$. Therefore this format gives exactly AM, the reverse inclusion by using only the first question for the ordinary challenge, with polynomial padding of the dimension when necessary.

Even in the zero-mask subcase, the law of the entire vector has total correlation $n$ and cannot be covered up to constant missing mass by a polynomial multiple of a polynomial mixture of products. Indeed split the vector into two nonempty groups and take each group's exclusive-or. The result is the uniform diagonal on $2^n$ points. A mixture of $r$ products remains a mixture of $r$ products after this map. If its diagonal entries are $b_j=\sum_h w_h p_{hj}q_{hj}$, then
$$
 \sum_j\min(2^{-n},D'b_j)
 \le \sqrt{D'/2^n}\sum_j\sqrt{b_j}
 \le \sqrt{D'r/2^n}
$$
by subadditivity of square root and Cauchy–Schwarz. This tends to zero for polynomial $D',r$. Domination up to missing mass would survive the map, proving the assertion. Thus a full-vector density condition would lose examples even when all proper projections are independent.

These are unconditional statements for the specified verifier and reduction models. They do not decide the question for unrestricted adaptive randomized TFNP reductions. No claim of priority is made.

## 6. Independence short of the full list

Here is a further consequence that only needs efficient marginal sampling. Consider polynomially many simultaneous classical provers with $k$ questions and fixed separate answer functions. Suppose on yes inputs all $h$-coordinate projections of the question vector have product law, where $1\le h\le k$. Suppose also that each nonzero marginal atom has probability at least $2^{-b}$ and
$$
 b(1-h/k)=O(\log(n+2)).
$$
Then this class with the usual $2/3$ versus $1/3$ gap equals AM. The same holds for a single common function. Indeed the verifier itself samples the marginals efficiently. On any $j>h$ positions the joint point mass is at most the product on a chosen $h$ of them, hence at most $2^{b(j-h)}$ times the full $j$-fold product. Since $(j-h)/j\le1-h/k$, condition (1) follows with a polynomial parameter. For $j\le h$ the domination factor is one. Restricting to successful tapes only decreases the point masses. In particular one may drop full independence entirely on no instances. For the converse one challenge suffices, or pad the challenge list with independent unused questions.

The projection bound, rather than any test for independence by Arthur, is what enters the analysis. No claim of separation from prior models as language classes is needed.
