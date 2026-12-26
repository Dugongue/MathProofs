# A collapse to AM for correlated questions and a common answer table

## Results

Consider polynomially many classical provers, one simultaneous round of questions and replies, polynomial communication, and a polynomial-time verifier who may keep private coins. Each prover sees just its own question. The responses may be optimized jointly in advance but the provers do not communicate and have no entanglement. We also allow designated groups of provers to be required to use **the same function** on overlapping question spaces. Encode a question as its group name and local question. If a question repeats, the response must agree. A local predicate on a question and reply may restrict the permitted replies, provided it is polynomial-time decidable and has at least one legal reply at every question. An unused restriction can simply permit every reply. For a fixed input the value is the maximum acceptance probability over all permitted functions. There is no efficiency restriction on those functions.

**Theorem 1.** The language class with completeness $2/3$ and soundness $1/3$ in this model is exactly AM if on every input the total correlation of the verifier's questions is $O(\log(n+2))$ bits. Here $n$ is input length and for questions $Q_1,\ldots,Q_k$ the total correlation is
$$
 \sum_{i=1}^k H(Q_i)-H(Q_1,\ldots,Q_k).
$$
This allows polynomially many questions. It covers both the ordinary separate-prover convention and the single common function convention.

The same collapse holds under the following alternative hypothesis. There is a polynomial-size array of efficiently samplable laws $\nu_{ci}$ on questions, with $1\le c\le r$ and $1\le i\le k$, such that the actual question law $\mu$ satisfies, for some probability vector $\pi$ and polynomial bound $D$,
$$
 \rho=\sum_{c=1}^r\pi_c\bigotimes_{i=1}^k\nu_{ci},
 \qquad \sum_q(\mu(q)-D\rho(q))_+\le 1/32.                 \tag{1}
$$
The array and its samplers must be uniform given the input. The verifier need not calculate the weights or the likelihood ratios, nor find a mixture component explaining an observed question vector. Condition (1) includes efficiently specified polynomial mixtures of product laws, even when their total correlation is large.

**Theorem 2.** Let a randomized polynomial-time decision reduction make nonadaptive queries to a total polynomially balanced relation with polynomial-time verification (TFNP). Require success at least $2/3$ for **every fixed choice function**, which may depend on the input but must be fixed before the random tape. Under either hypothesis of Theorem 1 the language belongs to $\mathrm{AM}\cap\mathrm{coAM}$. In particular NP-hardness under such reductions would collapse PH to its second level.

There is also an adaptive conclusion. Suppose the verifier's query generation, including its stopping rule, sees at most $O(\log(n+2))$ bits of feedback from preceding replies. It may use the full replies for the final decision. Suppose the joint law on any preselected feedback path is pointwise dominated by a polynomial times a product of efficiently samplable distributions, uniformly in that path. Then the same conclusion holds. The precise feedback model appears below.

### Context

[Aaronson, Impagliazzo and Moshkovitz](https://arxiv.org/abs/1401.6848) prove the collapse for free games with independent questions and separate provers. Our argument works directly with samples and conditional entropies. A separate step handles a common table. Splitting one function into unrelated provers would permit different answers to the same question in different roles. A one-prover simulation that reveals the entire actual query list may also allow answers to depend on the verifier's random choices. These issues matter for the weak choice-function convention. Compare [Mahmoody and Xiao](https://eccc.weizmann.ac.il/report/2009/139/revision/2/download/) on randomized TFNP reductions. We do not resolve unrestricted randomized TFNP hardness.

## A finite sampling lemma

Fix all data at one input with $k,r\ge1$. Consider $s=rk$ slots indexed by $(c,i)$, allowing repeated laws and overlapping supports. For each slot independently sample $m+R_{ci}$ questions of law $\nu_{ci}$, where the $R_{ci}$ are independent uniform integers from $0$ through $M-1$. Call this the background. Add the $k$ actual questions to the background. Show a prover the sorted multiset of questions without slot names, order, sample counts by slot or any other labels beyond the encoded questions. A table strategy supplies a legal answer for each distinct question present. Its answers may depend on the whole multiset. This is the only information the strategy receives about the sampling.

Write $B\ge1$ for a bound in bits on a row of $s$ question-answer pairs, one per slot, using fixed padding. For every $\epsilon>0$, parameters $m,M$ polynomial in $k,B,1/\epsilon$ suffice for the following conclusion. For **every** table strategy there is a distribution on fixed legal functions independent of the actual questions, such that for each $c$ the following two laws differ by at most $\epsilon$ in total variation:

* Insert independent questions of respective laws $\nu_{ci}$, $i=1,\ldots,k$, and use the strategy to obtain their answers.
* Draw the same question vector in law and answer by a single sampled function.

The distribution on functions is the same for every $c$. Only the questions and their $k$ answers are compared. It suffices to prove this for deterministic strategies by fixing private randomness.


### Step 1. Separate marked positions by conditioning

Run the strategy on the background **alone**. It may be extended arbitrarily on unseen multisets. Mark the first $m$ samples in every slot internally, forming rows $1,\ldots,m$. These marks are invisible. Let $Z_j$ be the full row of questions and the answers they receive. Let $X_j$ be just its questions. The $X_j$ are independent and the $Z_j$ are exchangeable because the prover sees only the sorted multiset.

For $0\le h<m$ put $H_h=(Z_1,\ldots,Z_h)$ and $a_h=H(Z_{h+1}\mid H_h)$. Here $H(\cdot)$ denotes entropy in bits. The sequence decreases weakly by conditioning and exchangeability and lies in $[0,B]$. Fix $L\ge1$ with $m\ge L+k$. The mean of $a_h-a_{h+k-1}$ over $0\le h<L$ is at most $(k-1)B/L$ by telescoping. Fix an index $h$ attaining at most this bound, and abbreviate $H_h$ by $W$.

By the entropy chain rule the expected relative entropy in bits of the next $k$ rows conditional on $W$ from the product of their conditional marginals is
$$
 \sum_{j=0}^{k-1}(a_h-a_{h+j})\le k(k-1)B/L .
$$
Thus their joint law including $W$ is within $\sqrt{k(k-1)B/L}$ in total variation of sampling $W$ and then independent rows from the common conditional marginal. We used Pinsker's inequality with its constant rounded up. Independently, since the future question rows are independent before conditioning and exchangeable with $W$ fixed,
$$
 (m-h) I(W;X_{h+1})
 \le I(W;X_{h+1},\ldots,X_m)\le hB .
$$
In particular for a marked future question $Q$ in any slot $u$, the distance between the law of $(W,Q)$ and the product $P_W\nu_u$ is at most
$$
 \delta=\sqrt{LB/(m-L)}.
$$

### Step 2. Get a common conditional answer law

Consider the following auxiliary experiment for **each individual question** $q$. Insert it into an ordinary independent background, then let the prover answer. Record the first $h$ background rows including their answers, and the answer $Y$ at $q$. Denote this joint law by $J_q(w,y)$. It makes no reference to a slot for $q$. Define $K_w(y\mid q)$ by conditioning $J_q$ on $w$, using an arbitrary legal answer when that conditioning event is null.

Fix a slot $u$. Let $P_u$ be the law of $(W,Q,Y)$ in the background-alone experiment, where $Q,Y$ come from slot $u$ in row $h+1$. Then
$$
 d_{\rm TV}\big(P_u,\ \nu_u(q)J_q(w,y)\big)\le 1/M .
$$
Indeed set aside the selected question in the original background. There remain $m-1+R_u$ samples in its slot, as opposed to $m+R_u$ in the inserted experiment. These two count laws have distance $1/M$. When the counts agree under a coupling, match all samples including the first $h$ rows and the designated question. The prover sees identical data and returns identical answers. This explains the extra randomized counts.

The $(w,q)$ marginal of $\nu_u J_q$ is within $\delta+1/M$ of $P_W\nu_u$. Extending both by the same conditional law $K$ and using the triangle inequality gives
$$
 d_{\rm TV}\big(P_u,\ P_W(w)\nu_u(q)K_w(y\mid q)\big)
 \le \delta+2/M.
$$
Crucially the kernel $K$ is common even when two slots have overlapping, unequal question laws.

### Step 3. Replace the entire probe list

Fix $c$. In the background-alone experiment mark the question and answer in slot $(c,i)$ of row $h+i$ for every $1\le i\le k$. Their joint law differs from the actual insertion experiment under component $c$ by at most $k/M$. This uses the count coupling of Step 2 in $k$ distinct slots. Under the background law, Step 1 allows the $k$ selected rows to be made conditionally independent given $W$. Project to the marked coordinates. By Step 2, replacing the conditional marginals one at a time costs at most $k(\delta+2/M)$ in total, since each term is averaged over the same $P_W$.

Finally, in both experiments copy the first answer to every later occurrence of the same question. This deterministic map leaves the actual strategy's answers unchanged and cannot increase distance. In the independent approximation it gives exactly the law obtained by first sampling $W$ and then independently for **each distinct possible question** sampling a value from $K_W$. These samples define a fixed legal function before the real probes are drawn. Only finitely many questions in the length bounds matter. The total error is at most
$$
 \sqrt{k(k-1)B/L} + k\sqrt{LB/(m-L)} + 3k/M .
$$
Choose $L\ge9k^2 B/\epsilon^2$, $m\ge L+k+9k^2 LB/\epsilon^2$ and a power of two $M\ge 9k/\epsilon$, rounding upward. This proves the lemma. All conditioning and sampling of the fixed function are for analysis only.


## Proof of the collapses

The private-coin verifier generates the actual questions by its original computation and adds the independent background. The prover supplies the sorted table. Verify every answer, reject malformed tables, and apply the original acceptance test to the indicated entries using the original private coins. The prover sees only the multiset. For upper bounds on acceptance, replace an invalid table by some legal one on that multiset. This cannot hurt the prover. Honest use of an optimal fixed function preserves the original acceptance probability exactly.

For each fixed table strategy take the rounding distribution of the lemma. Write $e(q)$ for the distance between the two laws of the vector of answers conditional on actual questions $q$, using independent background on one side and the rounded function on the other. Define these laws even for vectors of zero probability. They are independent of the verifier's hidden coins conditional on the vector, because no such coins are shown. The lemma gives $\mathbb E_\rho e\le\epsilon$ by averaging the individual component bounds. Hence
$$
 \mathbb E_\mu e\le D\epsilon+\sum_q(\mu(q)-D\rho(q))_+.
$$
The same bound controls the change in acceptance even if the test depends on all the original coins. Under (1) take $\epsilon\le 1/(32D)$. A mixture of fixed functions cannot beat the original optimum. Thus the new acceptance optimum exceeds the old one by at most $1/16$. More generally this works for an inverse-polynomial gap with the two errors taken sufficiently small compared to the gap.

For the total correlation hypothesis let $\rho$ be the product of the true marginals, each sampled by running a fresh verifier and retaining just one question. Then the total correlation equals the relative entropy $d=D_{\rm KL}(\mu\Vert\rho)$ in bits. Put $A=\{q\mid \mu(q)>D\rho(q)\}$. By passing to this binary event,
$$
 d\ge \mu(A)\log_2 D-1,
$$
since $\rho(A)\le1/D$ and binary entropy is at most one. Taking $\log_2 D\ge32(d+1)$ suffices for (1), using any fixed logarithmic upper bound for $d$ to set a polynomial $D$.

The result is a two-message private-coin proof with a constant gap. By Goldwasser and Sipser, *Private Coins versus Public Coins in Interactive Proof Systems* (STOC 1986), and [Babai and Moran](https://doi.org/10.1016/0022-0000(88)90028-1), this gives AM. Inverse-polynomial gaps also suffice by parallel repetition with a threshold. Indeed conditional on the whole list of first messages the verifier's remaining random choices in the repetitions are independent. Choosing an individually optimal reply in every coordinate maximizes the chance of exceeding the threshold, giving the usual independent-trial bound. The reverse inclusion uses the ordinary AM challenge with a single prover. This proves Theorem 1.

For Theorem 2 the choice function is precisely a common table, the legality check is the relation, and the tests for a claimed decision bit and its opposite are separate applications of the proof. The number of slots is fixed at each input, with padding counted in the hypothesis if needed. For any SAT reduction of this form the complement is in AM, so $\mathrm{coNP}\subseteq\mathrm{AM}$ and the collapse follows by [Boppana, Håstad and Zachos](https://doi.org/10.1016/0020-0190(87)90232-8).

### Limited feedback

Suppose all answer dependence of query generation can be supplied on a tape of $\ell=O(\log(n+2))$ bits. A deterministic procedure given the original random tape and the preceding replies computes the feedback bits as needed. Pad unused bits by zeros and the list of queries to its polynomial bound. For a guessed tape $b$ all questions can be generated before any reply. After receiving the replies check that the guessed bits, including padding, match the feedback. Assume the law for each fixed guess has the pointwise domination in Theorem 2 with a common polynomial bound.

Guess the tape uniformly. On a mismatch output a fresh fair bit. For any fixed choice function and every original random tape exactly one guess is consistent, by induction over the feedback positions. Thus the advantage over one half scales by $2^{-\ell}$ and is still inverse polynomial. The nonadaptive question law has pointwise domination by the equal mixture of the $2^\ell$ product laws, so the small-gap version above applies with zero excess term. This proves the adaptive assertion.

The arguments use no test of a distributional promise by the verifier. They require efficient sampling of the background laws. Arbitrary adaptive reductions or exponentially concentrated joint laws need not satisfy these hypotheses.
