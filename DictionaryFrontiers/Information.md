# Randomness observed through a channel

A dictionary chooses one deterministic procedure from a finite seed $X$. The input may depend on a noisy observation $Y$ of the seed. We determine exactly which families of observations permit a polynomial reliability target with some constant deadline. For independent deletions on the seed, the answer involves an exponent computable from finite subsequence counts.

Use $CN$ cells of $w=2\lceil\log N\rceil$ bits, starting empty, with at most $2N$ legal membership operations and at most $N$ keys at once. Logs are binary. A trace fails if an answer is wrong, the dictionary reports failure or any operation exceeds the probe deadline. All probability bounds concern the whole trace. Nonuniform computation and initialization are free. All persistent information is charged, and there is no private randomness after the seed has been supplied. The seed alphabet $\mathcal X$ has size at most $N^b$ for a fixed $b$.

## A. A criterion valid simultaneously for all observation channels

For a finite signal let

$$
 V_j(X\mid Y)=\sum_y \max_{|A|\le j}\Pr(X\in A,Y=y).
$$

This is the optimal probability of listing the actual seed in $j$ guesses after seeing the signal. Let $D$ denote the largest failure probability over policies choosing a legal trace after seeing $Y$.

**Theorem A.** For each fixed deadline $d\ge1$ and space constant, every dictionary satisfies, for all sufficiently large $N$,

$$
 D\ \ge\ V_{\lfloor c_d N^{\gamma_d}\rfloor}(X\mid Y),
 \qquad \gamma_d=20/160^{2^d},
$$

with $c_d>0$. Conversely for every $\eta>0$ there is a dictionary with constant deadline and linear space satisfying

$$
 D\ \le\ V_{\lceil N^\eta\rceil}(X\mid Y)
$$

simultaneously for all joint laws on the given seed alphabet and any finite observation alphabet. The observation channel can be chosen after the dictionary is fixed.

**Proof.** For each observation choose a best list. [simultaneous witness lemma](Dynamic.md) with $a=d+1$ and $\beta=\lfloor N^{\gamma_d}\rfloor$ gives one common trace defeating all procedures on that list, since at most $N$ insertions within deadline change at most $dN$ cells. Average over observations.

For the converse put $j=\lceil N^\eta\rceil$ and fix $0<\xi<\min(1,\eta)$. Independently for every seed label sample one deterministic procedure by fixing the streams of the dictionary in [small-error construction](Dynamic.md). Its failure probability on a fixed trace is at most $p=N^{-N^{1-\xi}}$. There are $M=2^{O(N\log N)}$ possible traces. The probability that some trace defeats at least $j$ distinct labels is at most

$$
 M\binom{|\mathcal X|}{j} p^j
 \le M (N^b p)^j<1
$$

eventually, with the binomial coefficient zero if the list is longer than the alphabet. Fix a successful assignment. Dispatch by seed and operation counter, increasing the deadline and storage by constants as in [seed dispatch argument](Dynamic.md). Each trace now has a bad set of fewer than $j$ labels. Its conditional mass is bounded by the best list mass, proving the assertion. $\square$

Consequently, for any prescribed family of channels and seed laws, a target $\delta_N$ is attainable eventually with **some** constant deadline exactly when for some fixed $\eta>0$ all of them satisfy $V_{\lceil N^\eta\rceil}\le\delta_N$ eventually. For necessity take $\eta<\gamma_d$. Correct membership answers alone allow adaptive choice of the next operation without changing the proof. Run the policy against truthful answers to obtain its reference trace, which agrees up to and including the first failing operation.

## B. A bounded conversation about the seed

**Theorem B.** If the input selector may learn any $t$ binary answers about the seed, even interleaved with operations, the worst risk for a uniform $r$-bit seed lies between

$$
 \min(1,2^{t-r}\lfloor c_d N^{\gamma_d}\rfloor)
 \quad\text{and}\quad
 \min(1,2^{t-r}\lceil N^\eta\rceil)
$$

in the respective senses of Theorem A. Thus at $t=\lfloor u\log N\rfloor$, $u\ge0$, and failure target $N^{-c}$, $c>0$, the infimum seed coefficient $r/\log N$ over constant deadlines is $u+c$. No fixed deadline attains it.

**Proof.** For the lower bound reveal the first $\min(t,r)$ bits immediately. For the upper bound fix the selector's independent coins. Pad every possible conversation to $t$ bits. Each transcript determines a reference trace by feeding truthful membership answers. Complete impossible branches legally or stop at their last legal prefix. Every first failure belongs to one of the reference traces' bad sets. Their union contains at most $2^t\lceil N^\eta\rceil$ labels. No other feedback, such as timing outside the conversation, is assumed. The same argument bounds risk by $2^t\lceil N^\eta\rceil$ times the largest seed atom for an arbitrary seed law. $\square$

## C. Unmarked deletions of random bits

Let $0<p<1$. Independently retain each bit of a uniform $r$-bit seed with probability $p$. Before choosing the input the selector sees the surviving subsequence in order, without its positions. Write $E(x,y)$ for the number of embeddings of $y$ as a subsequence of $x$. Define

$$
 g_m=2^{-m}\sum_{|y|\le m}p^{|y|}(1-p)^{m-|y|}
                   \max_{x\in\{0,1\}^m} E(x,y),\qquad a_m=-\log g_m.
$$

The sum ranges over binary words, including the empty word. This is the probability of an optimal single guess, obtained by maximizing the joint probability separately at each output. We use the finite-window split method from deletion-channel capacity analysis with guessing probability as the objective.

**Theorem C.** The exponent $\lambda(p)=\lim_m a_m/m$ satisfies for every $m\ge1$

$$
0<-\log((1+p)/2)<\lambda(p)\le1,\qquad
 \frac{a_m}{m}\le\lambda(p)\le\frac{a_m+\log(m+1)}{m}.
$$

At failure target $N^{-c}$ the infimum seed coefficient is $c/\lambda(p)$. No fixed deadline attains this coefficient.

**Proof.** Revealing where the first block's survivors end makes two blocks independent guessing problems. Guessing this split uniformly instead costs at most a factor $\min(m,n)+1$ since the observed length is known. Consequently

$$
 g_mg_n/(\min(m,n)+1)\le g_{m+n}\le g_mg_n .
$$

Superadditivity of $a_m$ and $a_m\le m$ give the limit. With the retention mask revealed, optimal guessing succeeds with probability $((1+p)/2)^m$ by guessing all missing bits. Already at $m=3$ hiding the mask strictly reduces this probability. For output $01$, all three masks keeping two bits have positive probability, but no single input realizes $01$ on all three pairs of positions. Thus $\lambda(p)\ge a_3/3>-\log((1+p)/2)$. Iterating the other inequality on multiples of $m$ gives the upper estimate. The interval gives arbitrary precision from finite sums when $p$ is supplied to arbitrary precision.

Every list of size $j$ succeeds with probability at most $jg_r$. Thus $r=\lceil\alpha\log N\rceil$ suffices for any $\alpha>c/\lambda(p)$ by choosing $\eta<\alpha\lambda(p)-c$ in Theorem A.

Conversely a list of $2^s$ guesses for $s\le r$ can guess the split after $s$ input bits, decode the suffix by one optimal guess and include all possible prefixes. Its success probability is at least

$$
 g_{r-s}/(s+1)\ge 2^{-\lambda(p)(r-s)}/(s+1).
$$

Here $g_0=1$. At a fixed deadline take $s=\lfloor\log\lfloor c_d N^{\gamma_d}\rfloor\rfloor$. If $r<s$ the whole seed fits on the list. Otherwise the lower estimate forces

$$
 r\ge \big(c/\lambda(p)+\gamma_d\big)\log N-O_{p,d}(\log\log N).
$$

This proves the strict gap. $\square$

## D. Joint shares as a private source

Suppose $n$ participants receive finite shares of a uniform secret bit. In a perfect scheme, each authorized coalition recovers the bit exactly and every other coalition has identical observed distributions under both bits. Access rules are upward closed, with the empty coalition unauthorized and the full coalition authorized. We give the singleton case of the conditional support counting argument explicitly.

**Theorem D.** For all but a vanishing fraction of labelled access rules, every perfect scheme supplies enough randomness in the joint share tuple for the following task. The secret bit is public. The dictionary may use the tuple privately during initialization, with no other randomness. A selector receives up to $\lfloor u\log N\rfloor$ further binary answers as in Theorem B. For fixed $u\ge0$, $c,\varepsilon>0$ and $n=\lceil(c+u+\varepsilon)\log N\rceil$, failure at most $N^{-c}$ is achievable in linear space with a constant deadline. The tuple may be discarded after initialization.

**Proof.** Put $M=\binom n{\lfloor n/2\rfloor}$. There are at least $2^M-1$ rules by taking upward closures of nonempty subfamilies of the middle layer. Suppose some tuple $x$ has conditional mass at least $8n^2/M$ under one bit. Under the opposite bit, the random set of coordinates agreeing with $x$ is always unauthorized. Every unauthorized coalition lies in that random set with probability at least $8n^2/M$ by equality of projections. With $\lfloor M/(2n)\rfloor$ independent samples the probability of missing any unauthorized coalition is at most

$$
 2^n\exp\big(-8n^2\lfloor M/(2n)\rfloor/M\big)<1.
$$

Hence the entire unauthorized family is the downward closure of some list of these agreement sets. At most $2^{M/2}$ rules can be encoded this way. For every other rule, conditional on either bit the largest tuple atom is at most $8n^2/M$.

For each public bit partition the tuples among $2^n$ labels by repeatedly assigning the next atom to a least-loaded label. Just before a label receives its last atom its mass is at most $2^{-n}$. The resulting largest mass is at most $2^{-n}+8n^2/M=O(n^3 2^{-n})$. Theorem B with $\eta<\varepsilon$ now gives the target, uniformly in the public bit. The compression is allowed to depend on the share distribution. This argument uses joint access at initialization and makes no assumption on the lengths of individual shares. $\square$
