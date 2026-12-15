# What imperfect survival feedback costs

When a symbol disappears, the sender may learn whether to repeat it. How much does uncertainty about that one event cost? We allow correlated deletions and arbitrary finite private feedback, including feedback that reveals information about future channel conditions through the hidden state.

For each input letter measure the smallest probability of incorrectly guessing survival from that letter and the current feedback alone. Let $\alpha$ be the largest of these errors. We prove that any $\alpha>0$ shifts the entire optimal list-decoding exponent by at least a constant times $\alpha$ in rate. For each fixed reliability target in the dictionary problem the resulting change in the optimal seed coefficient is of order $\alpha$, uniformly over the feedback alphabet and law. The loss of capacity has the larger order $\alpha\log(1/\alpha)$ near perfect feedback. Sections 7 and 8 locate the change between these two scales and give bounds uniform over reliability targets. All logarithms are binary.

## 1. The channel and the comparison

A stationary Markov chain $S_0,S_1,\ldots$ on finitely many states has transition matrix $K$ with strictly positive entries and stationary law $\pi$. At time $i$ the sender chooses a letter $x$ from an alphabet of size $q\ge2$, using the message and earlier private feedback. Conditional on $S_i=j$, the letter survives with probability $p_j$. Write $B_i$ for this survival bit. The receiver sees the surviving letters in order, without positions. The sender receives a finite symbol drawn from $G_j(f\mid x,B_i)$. All draws use fresh randomness. The hidden chain and survival process are autonomous and independent of the message. Assume

$$
p=\sum_j\pi_j p_j\in(0,1).
$$

Individual $p_j$ may equal zero or one. Write $E_G(r)$ for the optimal negative normalized log success probability in the limit, at net rate $r=\lim n^{-1}\log(M/J)$ for $M$ equiprobable messages and a receiver list of size at most $J$. We use [the finite policy channel theorem](Feedback.md), which proves existence, convexity and the strong converse for this model. In particular $E_G$ vanishes precisely on $r\le C_G$, where $C_G$ is the capacity with this feedback. A subscript $*$ denotes exact survival feedback.

Define

$$
w_j(1)=p_j,\quad w_j(0)=1-p_j,\qquad
 a_x(b,f)=\sum_j\pi_j w_j(b)G_j(f\mid x,b),
 \qquad
 \alpha=\max_x\sum_f\min\{a_x(0,f),a_x(1,f)\}.
$$

The maximum is essential. Ambiguity for just one letter will suffice.

Put

$$
D_\theta(i,j)=K_{ij}(1-p_j+p_j q^\theta),
 \qquad
 \psi(\theta)=\log\rho(D_\theta),
$$

where $\rho$ is the Perron root. For explicit constants let

$$
k=\min_{i,j}K_{ij},\quad l=\min_{i,j} K_{ij}/\pi_j,\quad
 u=\max_{i,j} K_{ij}/\pi_j,\quad
 \mu=\min(p,1-p).
$$

Set

$$
\epsilon=k^4 p\mu\,\alpha,\qquad
 \tau=k^4p^2(1-p)/q^4,\qquad
 \Delta=-\tfrac14\log(1-\tau\epsilon/q^2),\qquad
 H=(u/l)^2/\mu.
$$

**Theorem 1.** For every real $r$,

$$
E_*(r)=\max_{0\le\theta\le1}\{\theta r-\psi(\theta)\},
 \qquad E_G(r)\ge E_*(r+\Delta).
$$

If $H\alpha<1$, also

$$
E_G(r)\le E_*(r)-\log(1-H\alpha).
$$

Consequently perfect survival information is matched exactly when $\alpha=0$. Otherwise

$$
C_G\le p\log q-\Delta,\qquad E_G(r)>E_*(r)\quad(r>C_G).
$$

The model includes constant feedback, noisy survival reports and feedback that depends on the letter. The comparison does not give the receiver any feedback.

## 2. Exact survival feedback

Write $T_n=\sum_{i=1}^n B_i$. Conditional on the mask there are at most $q^{T_n}$ outputs, so every protocol has success at most

$$
\mathbb E\min(1,Jq^{T_n}/M).
$$

With exact feedback, label messages by distinct strings of $\lceil\log_q M\rceil$ letters. Repeat the next letter until it survives, padding at the end. The received prefix leaves at most $\max(1,q^{\lceil\log_q M\rceil-T_n})$ equiprobable candidates, attaining the bound within a factor $q$, with equality when $M$ is a power of $q$.

For $0\le\theta\le1$ use $\min(1,z)\le z^\theta$. The moment $\mathbb E q^{\theta T_n}$ equals $\pi^\top D_\theta^n\mathbf1$, with $\pi$ a column, so its normalized log tends to $\psi(\theta)$. This gives the lower bound on $E_*$. The function $\psi$ is convex by Hölder's inequality and differentiable by simplicity of the positive Perron root.

For the other direction fix a maximizing $\theta$ and a positive right eigenvector $v$ of $D_\theta$. From state $i$ draw state $j$ and survival bit $b$ with tilted probabilities

$$
K_{ij}w_j(b)q^{\theta b}\frac{v_j}{2^{\psi(\theta)}v_i}.
$$

Keep the same initial law. Under these transitions $T_n\log q/n$ converges in probability to $s=\psi'(\theta)$. Indeed the finite-state ergodic theorem gives the stationary mean of $b\log q$. The tilted stationary weights are the products of left and right Perron coordinates normalized to sum to one, and differentiation of the eigenvalue gives precisely that mean. In particular $\psi'(0)=p\log q$.

The original path likelihood divided by the tilted one is $2^{n\psi(\theta)} q^{-\theta T_n}v_{S_0}/v_{S_n}$. Restricting to paths with normalized survivor information within any fixed tolerance of $s$ and then shrinking the tolerance gives

$$
E_*(r)\le\theta s-\psi(\theta)+(r-s)_+.
$$

An interior maximizer has $r=s$, an endpoint at zero has $r\le s$, and an endpoint at one has $r\ge s$. In each case this is the claimed formula. In particular $C_*=p\log q$.

## 3. A loss on four consecutive uses

Choose a letter $a$ attaining $\alpha$ and a second letter $d\ne a$. On four consecutive uses condition on starting and ending hidden states $i,j$, on the number of survivors among the first three, and on survival of the fourth letter. These data are independent of the message. Suppose exactly two of the first three letters survive.

**Lemma.** For every fixed message, any past private history and any causal policy, the first two output letters fail to be $ad$ with conditional probability at least $\epsilon$.

**Proof.** Fix any independent policy coins. If the first letter is $a$, compare the masks $110$ and $011$ on the first three uses. With the same first feedback $f$ the second transmitted letter is the same in both cases. To produce $ad$ that letter must be $d$ in the first case and $a$ in the second. At least one case fails.

Conditional on the stated data, mask $110$ together with feedback $f$ has probability at least $k^4p(1-p)a_a(1,f)$. For mask $011$ the lower bound is $k^4p^2 a_a(0,f)$. Indeed, sum over the three internal states, bounding the four transition factors below by $k^4$ and inserting their three stationary weights, each at most one, to obtain the displayed products. The fourth survival factor at state $j$ cancels in conditioning, and the remaining normalizing probability is at most one. We need only condition on data of positive probability. Summing the smaller bound over $f$ gives at least $\epsilon$.

If the first letter differs from $a$, the entire mask $110$ fails. Its conditional probability is at least $k^4p^2(1-p)\ge\epsilon$ since $\alpha\le\mu$. The Markov property makes the argument valid after any earlier history given the starting state. $\square$

Now partition $n=4m$ uses into blocks. Reveal to the receiver all boundary states, all first-three counts and all fourth survival bits. Conditional on these metadata the block paths are independent bridges. Encoding can still depend on all earlier feedback. For any fixed split output sequence and message, multiply the successive conditional block probabilities, averaging over the earlier private histories. In a block with first-three count two and output beginning with $ad$, each such factor is at most $1-\epsilon$. All other factors are at most one. Thus summing the largest message likelihood for each output, and using a list of size $J$, bounds conditional success by

$$
\min\{1,(J/M)q^{T_n}(1-\epsilon/q^2)^Z\},
$$

where $Z$ counts blocks with first-three count two. Indeed a fraction $q^{-2}$ of potential words in each such block have the penalized prefix, regardless of the fourth survival bit. This estimate holds for adaptive encoding because the loss is uniform in the past.

## 4. A uniform shift of the exponent

Put $z=1-\epsilon/q^2$. For $0\le\theta\le1$ form the four-step matrix

$$
A_\theta(i,j)=\mathbb E_i\!\left[
 q^{\theta T_4} z^{\theta\mathbf1_{\{T_3=2\}}}
 \mathbf1_{\{S_4=j\}}\right].
$$

Without the factor involving $z$ this is $D_\theta^4$. In each entry the fraction of the unpenalized weight coming from $T_3=2$ is at least $\tau$. The single mask $110$ on the first three uses contributes at least $k^4p^2(1-p)$ after summing over the fourth bit, and the whole entry is at most $q^4$. Entrywise,

$$
A_\theta\le (1-\tau+\tau z^\theta)D_\theta^4
 \le (1-\tau+\tau z)^\theta D_\theta^4
 =2^{-4\theta\Delta}D_\theta^4,
$$

by concavity of the power $\theta$. Raising the conditional success bound to the fractional-power estimate of Section 2 and averaging gives success at most

$$
(J/M)^\theta\pi^\top A_\theta^m\mathbf1
 \le (J/M)^\theta 2^{-n\theta\Delta}\pi^\top D_\theta^n\mathbf1 .
$$

Taking exponents along these lengths suffices by existence of the limit. Maximizing over $\theta$ proves the shift. When $\alpha>0$ this implies strict separation at $r\ge C_*$ by strict increase of $E_*$ above its threshold. Between $C_G$ and $C_*$ the strong converse from the companion supplies strictness.

## 5. How close a nearly exact report comes

For each letter, guess the survival bit from its feedback by choosing the larger of $a_x(0,f)$ and $a_x(1,f)$. Simulate any exact-feedback encoder using these guesses. Fix the message and a full survival mask of positive probability. Conditional on having guessed correctly up to time $i-1$, the letter at time $i$ is the one prescribed by the exact encoder.

To bound the next error, condition also on all hidden states except $S_i$. Given the mask and these other states, previous correct guesses impose no further restriction on $S_i$. Its weights for value $j$ are proportional to

$$
K_{S_{i-1},j} w_j(B_i) K_{j,S_{i+1}},
$$

omitting the final factor for $i=n$. Bounding the transitions above and below by $u$ and $l$ times their stationary destination probabilities shows that the normalized weight is at most

$$
(u/l)^2\frac{\pi_j w_j(B_i)}{\sum_s\pi_s w_s(B_i)} .
$$

Averaging the feedback error against these weights gives at most $H\alpha$. Hence, conditional on any mask and message, all guesses are correct with probability at least $(1-H\alpha)^n$ when this base is positive. On that event the encoder produces the exact-feedback output, proving the reverse exponent bound. For $\alpha=0$ every survival bit is recovered exactly.

## 6. Consequences for dictionaries

Take the [coded observation model](Feedback.md) with $b\log N$ channel uses and $v\log N$ additional binary questions, rounded down, where $b>0$ and $v\ge0$. At target whole-input failure $N^{-c}$, $c>0$, write $z_G$ for the positive-level root $E_G(z_G)=c/b$. The infimum number of seed bits per $\log N$ over constant deadlines is $a_G=v+bz_G$. Define $z_*,a_*$ analogously. Then

$$
a_*-a_G\ge b\Delta .
$$

Indeed $E_G(z_*-\Delta)\ge E_*(z_*)$, giving $z_G\le z_*-\Delta$. This holds at every positive reliability exponent, with no lower cutoff on $c$.

For fixed channel dynamics, $q,b,c$ and varying feedback laws,

$$
a_*-a_G=\Theta(\alpha)\qquad(\alpha\downarrow0).
$$

The lower bound follows from the explicit $\Delta$. For the upper bound set $d=-\log(1-H\alpha)$, taking $\alpha$ small enough that $d<c/(2b)$. Then $E_*(z_G)\ge c/b-d>c/(2b)$. By convexity the secant slope of $E_*$ from $z_G$ to $z_*$ is at least $(c/(2b))/(z_*-p\log q)$ whenever the roots differ. Thus $a_*-a_G\le 2b^2d(z_*-p\log q)/c$.

For example, if each survival report is independently erased with probability $\delta$, then $\alpha=\delta\min(p,1-p)$. The strict seed saving from this uncertainty is of order $\delta$ even when the hidden state creates bursts of deletions.

## 7. The sharp order of the capacity loss

Write $h_2$ for binary entropy and let $e=H\alpha$. For $0<e<1/2$ put

$$
L=2h_2(e)+e\log q,\qquad
 \beta=\frac{h_2(\epsilon)}{1-\epsilon}.
$$

**Theorem 2.** Uniformly in the feedback law, for every rate $r$,

$$
E_G(r)\le E_*(r+L).
$$

Moreover

$$
-\frac{\tau}{4}\log\left(1-\frac{1-2^{-\beta}}{q^2}\right)
 \le C_*-C_G\le L.
$$

In particular, for fixed dynamics and alphabet, the capacity loss is of order $\alpha\log(1/\alpha)$ as $\alpha$ tends to zero. The rate shift also bounds the seed saving by $bL$ simultaneously at all positive reliability targets.

### Recovering the transmitted prefix

Independently assign each message a uniform random word of length $n$ on the input alphabet. Start with its first letter and advance one position after each guessed survival, using the rule in Section 5. Even after past mistakes, conditional on the codebook, message, entire survival mask and any past feedback history of positive conditional probability, the next guess errs with probability at most $e$. Indeed the history fixes the next letter. Conditional on the other states as in Section 5, its past feedback factors involve only earlier states and cancel out of the conditional weights for $S_i$.

Fix $e<\delta<1/2$. For every codebook, message and mask the probability of at most $n\delta$ errors is at least $1-e/\delta$ by Markov's inequality. On this event, if $t$ letters survived, the received word and the first $t$ letters of the assigned word share a subsequence of length at least $t-n\delta$. To see this, keep all survivors on which the sender advanced. They come from strictly increasing positions. If there are $f$ false negatives and $g$ false positives, we kept $t-f$ letters among the first $t-f+g$ positions. At most $g$ lie beyond position $t$, leaving at least $t-f-g$ matches.

Given the output, put on a candidate list all messages whose first $t$ letters satisfy this subsequence test. The number of possible such prefixes is bounded by

$$
\sum_{0\le j\le \min(t,\lfloor n\delta\rfloor)}
 \binom tj^2 q^j
 \le 2^{nL_\delta},\qquad
 L_\delta=2h_2(\delta)+\delta\log q .
$$

Indeed choose the omitted positions on both sides and fill the missing letters. The bound uses $\sum_{j\le n\delta}\binom nj\le 2^{nh_2(\delta)}$, obtained by weighting each summand by $\delta^j(1-\delta)^{n-j}\ge 2^{-nh_2(\delta)}$.

Conditional on the transmitted message, its assigned word and channel history, the other assigned words are still independent and uniform. Thus the expected number of competing candidates is at most $(M-1)2^{nL_\delta}q^{-t}$. If the transmitted message is on the list with $h$ competitors, sampling up to $J$ candidates uniformly succeeds with probability at least $J/(J+h)$. Jensen's inequality and the preceding error bound now give average success at least

$$
\frac{1-e/\delta}{2}\,
 \mathbb E\min\left(1,\frac JM q^{T_n}2^{-nL_\delta}\right).
$$

Fix the codebook and decoder coins by averaging. Section 2 gives the exponent of this expectation at shifted rate $r+L_\delta$. Letting $\delta$ decrease to $e$ proves the upper bound on the exponent. Its zero set gives $C_G\ge C_*-L$, and evaluating at $z_*-L$ gives $a_*-a_G\le bL$.

### Entropy lost in an ambiguous block

Use the revealed block data of Section 3, and condition on these data and all earlier split outputs. In a block counted by $Z$ let $Y$ be the block word, $t$ its known length and $A$ the event that its prefix is $ad$. Conditional on any possible message, $A$ has probability $s\le1-\epsilon$ even after averaging over earlier private histories. The entropy of the word under that message is at least $h_2(s)\ge \beta s$, by concavity on $[0,1-\epsilon]$. Thus the conditional mutual information between the message and the block word is at most

$$
H(Y)-\beta\Pr(A)
 \le t\log q+\log\left(1-\frac{1-2^{-\beta}}{q^2}\right).
$$

Here the entropy and probability use the stated conditioning. The last bound follows by nonnegativity of relative entropy against the distribution with weights $2^{-\beta}$ on $A$ and one elsewhere. Other blocks contribute at most $t\log q$ each. The revealed data are independent of the message. The chain rule, $\mathbb E T_n=np$ and $\mathbb E Z\ge n\tau/4$ from Section 4 at $\theta=0$ therefore give the lower bound on the capacity loss by Fano's inequality along multiples of four. Both capacity bounds have the claimed order since $\epsilon$ and $e$ are fixed positive multiples of $\alpha$.

## 8. A uniform law for varying reliability targets

**Theorem 3.** With constants depending only on $K$, the survival probabilities and $q$, for all sufficiently small $\alpha>0$ and all $b,c>0$,

$$
a_*-a_G\asymp
 b\alpha\min\left\{\log(1/\alpha),\ \max(1,\sqrt{b/c})\right\}.
$$

Here $\asymp$ means upper and lower bounds by fixed positive multiples. The comparison is between the infima defined for each fixed pair $b,c$. The transition to the order of the capacity loss occurs when $c/b$ is of order $1/\log^2(1/\alpha)$.

### An exponent bound depending on the tilt

For $0<\theta<1$ set $\lambda=1/(1-\theta)$ and define

$$
w_\theta=\left(\frac{(1-\epsilon)^\lambda}{1-\epsilon^\lambda}\right)^{1/(\lambda-1)},
 \qquad z_\theta=1-\frac{1-w_\theta}{q^2},
 \qquad \Delta_\theta=-\tfrac14\log(1-\tau+\tau z_\theta).
$$

Then

$$
E_G(r)\ge\theta(r+\Delta_\theta)-\psi(\theta).
$$

To prove this, condition on the revealed data as in Section 3. In a penalized block of length $t$ use a reference law $Q$ on its output words with weight $w_\theta$ on the event $A$ of prefix $ad$ and one elsewhere. The normalizer is $q^t z_\theta$. For the actual law $P$ given the message and past split outputs, put $s=P(A)$. We have

$$
\sum_y P(y)^\lambda Q(y)^{1-\lambda}
 \le (q^t z_\theta)^{\lambda-1}
 \left[s^\lambda w_\theta^{1-\lambda}+(1-s)^\lambda\right]
 \le (q^t z_\theta)^{\lambda-1}.
$$

The first inequality groups words according to $A$. The expression in brackets is convex in $s$ and equals one at both ends of $[0,1-\epsilon]$. In other blocks take uniform reference and omit $z_\theta$. Summing from the last block backwards multiplies these bounds because they hold at every history of positive probability.

Use the uniform message law times the product of the reference laws. Under this distribution the success event has probability at most $J/M$. Applying Hölder's inequality to its indicator and the likelihood ratio, with exponents $1/\theta$ and $\lambda$, bounds true conditional success by

$$
(J/M)^\theta q^{\theta T_n} z_\theta^{\theta Z}.
$$

Section 4 with $z=z_\theta$ proves the asserted inequality. By continuity it extends to $\theta=1$ using $w_1=1-\epsilon$.

Uniformly for $0<\theta\le1$,

$$
\Delta_\theta\asymp
 \alpha\min\{\log(1/\alpha),1/\theta\}.
$$

Indeed, writing $h=\lambda-1$ for $\theta<1$, we have

$$
-\log w_\theta=-\log(1-\epsilon)
 +\frac1h\log\frac{1-\epsilon^{1+h}}{1-\epsilon}
 \asymp \epsilon\left(1+\frac{1-\epsilon^h}{h}\right).
$$

The comparison follows from bounded positive derivatives of $-\log(1-s)$ for $0\le s\le1/2$. Also $1-\epsilon^h\asymp\min\{1,h\log(1/\epsilon)\}$ and $1+1/h=1/\theta$. The resulting bound on $-\log w_\theta$ tends to zero uniformly, so $1-w_\theta$ and $\Delta_\theta$ have the same order. The endpoint follows directly.

### Behavior near the capacity threshold

There exist constants $A_1,A_2>0$ such that

$$
A_1\theta^2\le\psi(\theta)-C_*\theta\le A_2\theta^2
 \qquad(0\le\theta\le1).
$$

For the upper bound use bounded second derivative of the log of a simple positive eigenvalue on the compact interval. For the lower bound take even $n$ and condition on all even-indexed states. The survival bits are then independent. At each odd time the conditional probability of survival lies strictly between zero and one, uniformly over the finitely many neighboring state pairs, by positivity of $K$ and $0<p<1$. For any such probability $s$ the function $\log(1-s+s q^\theta)$ has strictly positive second derivative on $[0,1]$, uniformly bounded below over those pairs. Each odd time thus contributes a fixed positive multiple of $\theta^2$ beyond its linear term to the conditional log moment. Even times contribute at least their linear terms by convexity. Jensen's inequality bounds the unconditional log moment below by the average conditional log moment. Divide by $n$ and pass to the limit.

Let $x=c/b$ and $s=z_*-C_*$. From the upper quadratic bound, testing $\theta=\min(1,s/(2A_2))$ gives $s=O(\sqrt{x}+x)$. If $\theta_x$ maximizes the expression for $E_*(z_*)=x$, it is positive, and the lower quadratic bound gives $\theta_x\le s/A_1$. Thus $\theta_x=O(\min(1,\sqrt x))$. Applying the new exponent bound at $r=z_*-\Delta_{\theta_x}$ yields

$$
z_*-z_G\ge\Delta_{\theta_x}.
$$

This gives the desired lower bound.

Finally put $d=-\log(1-H\alpha)=O(\alpha)$. If $x>2d$, the secant estimate of Section 6 gives $z_*-z_G\le2ds/x=O(\alpha(1+1/\sqrt x))$. Theorem 2 also gives $z_*-z_G\le L=O(\alpha\log(1/\alpha))$. When $x\le2d$ the latter bound suffices since $1/\sqrt x$ then exceeds $\log(1/\alpha)$ for all sufficiently small $\alpha$. Multiplying by $b$ proves the uniform law.

## 9. The exponent above perfect-feedback capacity

As a further consequence put $A=\alpha\log(1/\alpha)$. Uniformly over $s\ge0$ and all sufficiently small positive $\alpha$,

$$
E_G(C_*+s)-E_*(C_*+s)\asymp
 \min\{\alpha,\ sA+A^2\}.
$$

The vertical bound in Section 5 gives the upper bound of order $\alpha$. Theorem 2 gives an increase of at most $L$ times a maximizing tilt at $C_*+s+L$, by evaluating the same tilt at $C_*+s$. This tilt is at most $(s+L)/A_1$ by the lower quadratic bound of Section 8. Since $L=O(A)$ this proves the other upper bound.

At $s=0$ use $\theta=tA$ with $t>0$ a sufficiently small fixed constant. For small $\alpha$ the estimate of Section 8 gives $\Delta_\theta\ge c_0 A$ with $c_0>0$ independent of $t\le1$. The exponent is at least $(tc_0-A_2t^2)A^2$. By monotonicity and $E_*(C_*+s)\le s^2/(4A_1)$ the difference remains at least a fixed multiple of $A^2$ for $0\le s\le c_1 A$ with $c_1$ sufficiently small.

For $s>c_1 A$, testing $\min(1,s/(2A_2))$ gives $E_*(C_*+s)\ge c_2\min(s^2,s)$ for a constant $c_2>0$. Thus a maximizing tilt satisfies $\theta\ge c_2\min(s,1)$ since the objective is at most $\theta s$. At this tilt the improvement is at least $\theta\Delta_\theta$, bounded below by a positive multiple of $\min(sA,\alpha)$. This proves the claim also in the remaining range.
