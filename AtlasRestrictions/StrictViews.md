# A terminal signed-measure criterion for strict perfect simulation

ProofAtlas 449 asks about equality of statistical and perfect zero knowledge. Its [source](https://arxiv.org/abs/2403.11941) cites an oracle separation. [Rotem, Theorem 1.1](https://opencryptology.org/2026/3600.pdf) gives equality with expected-time simulation and leaves strict polynomial time open. We work under his strict convention allowing failure. This sufficient condition uses his parity and challenge methods but needs only a terminal score in place of an online correction sampler.

## Hypotheses

Consider an instance-dependent bit commitment with strict polynomial-time senders $P_b$, polynomial-time receiver and opening test. Use sender tapes as openings with a replay check. Require negligible honest opening error on yes instances and negligible probability of a transcript admitting both openings against the honest receiver on no instances, even for unbounded senders. Assume a fixed polynomial alternating schedule with padding. For a full history $h$ let $p_b(h)$ be the probability of reproducing its sender messages when fed the prescribed receiver messages.

**Criterion.** Suppose a strict polynomial-time proposal sender $R$ produces a terminal signed statistic $W$ in $[-1,1]$, dyadic with polynomial bit length. It can depend on its whole tape and exchange. For every yes instance and every terminal history assume

$$
p_0(h)-p_1(h)=2\rho\,\mathbb E_R[1_h W],
\qquad 0<\rho\le 1-1/q(n),
$$

where $1_h$ denotes reproduction under replay, $\rho$ is an efficiently given dyadic of polynomial bit length and $q$ is polynomial. There is no score condition on no instances. Then the problem admits a strict perfect zero-knowledge proof.

For example it suffices that the terminal density $(p_0-p_1)/(2\rho r)$ on the support of proposal weight $r$ has an efficient unbiased estimator bounded by one in absolute value using dyadic scores, and the difference vanishes elsewhere. No efficient conditional expectations at intermediate histories are required.

## Joint correction

Take polynomial $k$ with $d=\rho^k\le 2^{-n-4}$. Run $k$ parallel commitments to uniform shares of parity $b$. Let $A_b(H)$ be their joint weight on a complete history $H=(h_i)$. Write $B(H)$ for the independent parallel proposal weight, and $D(H)$ for its weight scored by $\prod_i W_i$. By expanding the parity sums and using independence under replay,

$$
A_0(H)-A_1(H)=2^{1-k}\prod_i (p_0(h_i)-p_1(h_i))=2dD(H),\qquad |D(H)|\le B(H).
$$

This holds for receivers coupling all coordinates. For every deterministic full receiver tree the sum of $D$ on its leaves vanishes since both $A_b$ sum to one.

Set $\gamma=2^{-n-3}$ and $a=1-\gamma$. For the branch to be opened as $b$ assign good mass $a A_b(H)$ retaining its ordinary tape law, and bad mass

$$
\gamma B(H)-(-1)^b a d D(H).
$$

The latter is nonnegative. In either branch the total is the same causal strategy $M=a(A_0+A_1)/2+\gamma B$. Thus an unbounded prover can play $M$ throughout the commitment. On receiving the challenge it samples the indicated good and bad masses conditional on the realized history, sending the ordinary opening on good and an explicit rejection symbol on bad. These conditional laws depend only on history and bit. Finite counting and rational sampling suffice. The verifier checks parity and all openings.

Against the honest receiver the bad mass averages to $\gamma$ for each bit. Ordinary errors cost at most $k$ times the base error by the marginal laws with independent honest receivers. On no instances opposite openings imply a double opening in some coordinate. Simulating the other independent receivers gives probability at most $k$ times the base binding error $\beta$. A fresh uniform challenge gives soundness at most $(1+k\beta)/2$. Sequential repetition gives exponentially small soundness with negligible completeness error.

## Sampling after the challenge

Fix the verifier tape and entry state. Guess a fair challenge $b$. With equal probabilities take either path.

* Run the ordinary parity sender for $b$. Retain with probability $a$ and use its ordinary opening.
* Run the proposal tuple. Retain with probability $\gamma-(-1)^b a d\prod_i W_i$ and use the rejection symbol.

These probabilities lie in $[0,1]$. Require the actual challenge to agree with the guess. For early termination pad with fixed legal messages, use a default challenge and project away padding. Malformed messages likewise stop the real exchange by a fixed public rule. On every fixed verifier tape each retained history with opening has exactly one quarter of its real probability. Indeed the two fair choices cost the factor four and the retained weights are precisely the specified good and bad masses. This works even for a challenge depending arbitrarily on the commitment.

Restore the entry state on a failed trial. For $m$ repetitions use $4(m+1)$ trials per repetition, reporting failure on exhaustion. The per-trial success probability $1/4$ is independent of the state and verifier tape, so overall success has probability at least $1-m(3/4)^{4(m+1)}>1/2$ and conditioning on it preserves the exact joint view. Pad terminated repetitions too. Every trial has a strict polynomial bound on all inputs. This proves the criterion.

## What is missing

The naive proposal chooses a random bit and runs its sender with score equal to the sign $(-1)^b$. This gives $\rho=1$ and the argument gains nothing. The auxiliary sender of Rotem's Lemma 4.3 would give slack by choosing its two branches uniformly, but allows expensive enumeration. Here the simulator never samples online from the normalized positive and negative corrections. No general construction of the required efficient proposal for all of statistical zero knowledge is established.
