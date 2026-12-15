# Coding the observation of a secret

Suppose a sender knows a secret and wants to reveal it over a channel with missing boundaries. The sender can react to earlier emissions, even when the observer cannot tell where one emission ended. We determine the exponential rate of optimal list decoding, with a finite approximation uniform over all message and list rates. We then determine the seed cost of a dictionary facing the best such sender.

The finite-channel expression is the classical [Dueck–Körner correct-decoding exponent](https://arxiv.org/abs/1008.1140). We prove the version needed here, including private feedback. The argument combines optimization over causal policies with the cost of concealing output boundaries in the hidden-state model. All logarithms are binary.

## 1. Model and result

An autonomous stationary Markov chain $S_0,S_1,\ldots$ has $h$ states, strictly positive transition matrix $K$ and stationary law $\pi$. At time $i$ the encoder chooses a letter in a finite alphabet $\mathcal X$ given its message and previous feedback. Conditional on $S_i$ and the chosen letter, a fixed kernel draws an output word $Z_i$ of length at most $B$ over a finite alphabet and a finite private feedback symbol $F_i$. The message is independent of the initial state and all channel randomness. The transition and emission draws use fresh independent randomness. The receiver sees only $Z_1\cdots Z_n$. Feedback can be constant, the whole emitted word, or even the pair $(S_i,Z_i)$. The encoder knows no future draws.

Let $P_n^*(R,L)$ be the best average probability of including a uniform message among $\lfloor 2^{nL}\rfloor$ guesses, with $\lceil 2^{nR}\rceil$ messages, $R,L\ge0$. Repetition of codewords is allowed. Independent random coins can be fixed by averaging over the policies they select.

For a block of $m$ uses form an ordinary finite channel $W_m$ whose input $T$ is a tree of $m$ letters chosen causally as functions of earlier feedback within that block. The tree is chosen before the block. Its output $Y$ is the concatenated word, starting with $S_0\sim\pi$. There is no feedback from before this block in the definition of $W_m$. Define

$$
 C_m=\max_{P_T} I(T;Y),\quad
 l=\min_{i,j}K_{ij}/\pi_j,\quad u=\max_{i,j}K_{ij}/\pi_j,\quad
 b_m=\log(Bm+1).
$$

For any joint law $Q$ of $(T,Y)$ on the allowed pairs put $D_m(Q)=\sum_t Q_T(t)D(Q_{Y|t}\Vert W_m(\cdot|t))$ and

$$
 J_m(r)=\min_Q\{D_m(Q)+(mr-I_Q(T;Y))_+\}.
$$

**Theorem 1.** For $r=R-L$ the limit $E(r)=\lim_n -n^{-1}\log P_n^*(R,L)$ exists. For every $m$,

$$
 \frac{J_m(r)-\log u}{m}\ \le\ E(r)\ \le\
 \frac{J_m(r)+b_m-\log l}{m}.
$$

It is convex, nondecreasing and $1$-Lipschitz, strictly increasing wherever positive and unbounded. Its zero set is $r\le C$, where $C$ is the operational capacity for vanishing average error with the specified feedback. In particular

$$
 \frac{C_m-b_m}{m}\ \le\ C\ \le\
 \frac{C_m+b_m+A(1-l)/l+\log h}{m},
 \qquad A=\log\!\left(\sum_{j=0}^B |\mathcal Z|^j\right)
$$

with $\mathcal Z$ the output letter alphabet. Below $C$ the list error can be made exponentially small. Above $C$ even optimal success is exponentially small. For one state the exponent interval has width just $b_m/m$, also for feedback of the individual emitted words.

## 2. The finite policy channel

Restart the chain independently at every block and reveal output splits. The encoder can still use private feedback across blocks. Over $q$ blocks, take message and list counts $M,J$ with $q^{-1}\log(M/J)\to mr$. We claim that the optimal negative log success divided by $q$ tends to $J_m(r)$.

For a fixed message the tree $T_i$ used in block $i$ is determined by past private history. Conditional on that history the block output has law $W_m(\cdot|T_i)$. Classify the $q$ pairs by joint empirical law $Q$. Change the output kernel to $Q_{Y|T}$ and retain the original conditional feedback history given tree and output. On the event of that type the original likelihood divided by the new one is $2^{-qD_m(Q)}$. Thus the type contributes at most that much to success. Instead change the kernel to $Q_Y$, independently of the tree. Now the outputs are independent of the message, so success is at most $J/M$. On the type the likelihood ratio is $2^{q(I_Q-D_m(Q))}$. Undefined conditional kernels off the type can be completed arbitrarily. Taking the smaller estimate and summing over polynomially many types proves the converse, including encoders adapting between blocks.

For achievability independently draw a sequence of trees for each message uniformly from the input type class $Q_T$. Ignore all feedback across blocks. Given the actual message, the event that the pair type is $Q$ has probability $2^{-qD_m(Q)+O_m(\log(q+1))}$. Conditional on the output and that event, each other message forms the same joint type with probability at most $2^{-qI_Q+O_m(\log(q+1))}$. These estimates follow by counting permutations of each conditional type using multinomial coefficients. If there are $H$ other matches, uniformly listing up to $J$ matching messages succeeds with probability at least $J/(J+H)$. Jensen's inequality gives the same lower bound with $H$ replaced by its conditional expectation. This attains the claimed exponent by approximating a minimizing law by types. Fixing the random choices gives a deterministic code and decoder.

## 3. Restoring the channel

With splits still revealed, compare complete paths, including private feedback, for the real and restarted laws. At each cut after state $i$ and before state $j$, the ratio contributes $K_{ij}/\pi_j$. Even an adaptive encoder chooses the same actions along a given path. Thus success probabilities differ by factors bounded by $l^{q-1}$ and $u^{q-1}$. Hiding the splits loses at most $(Bm+1)^q$ in success by guessing all block output lengths uniformly, then using the split decoder. The lower construction may ignore feedback across blocks.

A final remainder shorter than $m$ costs at most one more ratio factor. In the restarted model revealing its separate output can increase success by at most the size of its output alphabet, bounded by $2^{mA}$, since the union of the corresponding lists has at most that factor times the list size. Conversely one can discard the remainder on a successful split guess. This proves the two exponent bounds for the lower and upper limits. Their gap tends to zero. They apply also to counts with $\log(M/J)/n\to r$.

**Finite lengths.** At $n=qm$, put $r=\log(M/J)/(qm)$, and let $J_{m,q}(r)$ be the same minimum as $J_m(r)$ restricted to joint types with denominator $q$. Write $a$ and $f$ for the numbers of trees and output words in the block channel. With $P^*$ denoting optimal success for these integer counts, the proof gives

$$
 \frac{l^{q-1}2^{-qb_m}}{2(q+1)^{af+a}}
 \le P^*\,2^{qJ_{m,q}(r)}
 \le u^{q-1}(q+1)^{af}.
$$

Indeed each type class on $s$ letters has size between $(q+1)^{-s}2^{qH}$ and $2^{qH}$. Under independent draws from the type itself the prescribed count vector is a mode, as is seen by moving one surplus count to a deficit coordinate. Its probability is therefore at least the reciprocal of the number of types. Applying the size bounds row by row gives the true type probability at least $(q+1)^{-af}2^{-qD_m(Q)}$. Dividing the competing conditional type size by the input type size gives competing probability at most $(q+1)^a2^{-qI_Q}$. These bounds in the Jensen argument yield the left side. The right side counts at most $(q+1)^{af}$ joint types. The alphabets can be very large even when the exponent interval in Theorem 1 is narrow.

The finite objective is the maximum of $D_m(Q)$ and $mr-H_Q(Y)-\mathbb E_Q\log W_m(Y|T)$. Both are jointly convex in $(Q,r)$ by concavity of conditional and ordinary entropy. Mixing minimizers and passing to the limit gives convexity. Monotonicity and the Lipschitz bound are immediate. Since there are at most $2^{nA}$ outputs, $E(r)\ge r-A$. Also $E(r)=0$ for $r\le0$, so convexity gives strict increase once positive.

## 4. Locating the threshold despite feedback

The density comparison alone could lose a small positive exponent near capacity. We give estimates directly on the true channel.

**Direct part.** Draw independent trees from a maximizing law for $C_m$ at every block and for every message. Write $P_Y$ for the resulting one-block output law. Under the true message,

$$
 \sum_{i=1}^q \log\frac{W_m(Y_i|T_i)}{P_Y(Y_i)}
$$

has mean $qC_m$ and exponentially small lower tail below $q(C_m-\epsilon)$ for every fixed $\epsilon>0$. Here $Y_i$ means the true block word. Indeed each summand $Z$ is bounded on its finite support. The matrix with entries
$F_\theta(i,j)=\mathbb E[2^{-\theta Z}\mathbf1_{\{S_m=j\}}\mid S_0=i]$
is positive, with $F_0=K^m$. The exponential moment of the negative sum is $\pi^\top F_\theta^q\mathbf1$. The log of its Perron root has derivative $-C_m$ at zero by differentiating the simple eigenvalue against $\pi^\top,\mathbf1$. A positive eigenvector bounds the moment by a constant times the root to power $q$. Markov's inequality for small positive $\theta$ proves the tail bound.

Decode by accepting a message if any split has score above that threshold, rejecting impossible block words of zero marginal probability. For each split the expected exponential of a competing message's score, with base two, is one on supported words, by independence of its trees. Thus the probability of at least $J$ competing matches is at most

$$
 (M/J) 2^{qb_m-q(C_m-\epsilon)}.
$$

Truncate to $J$ messages and discard any remainder by allowing an arbitrary terminal word of length at most $Bm$ after the full blocks. The full-block lengths already determine that remainder. This gives exponentially small error when $mr<C_m-b_m$.

**Converse part.** For fixed starting state $i$, augment the block output by its final state. Its channel capacity over input trees is at most

$$
 U_m=C_m+b_m+A(1-l)/l+\log h .
$$

To see this, write each transition as a fresh stationary draw with probability $l$ and a residual transition otherwise, with independent choices of this coin. If $l=1$ use only fresh draws. Reveal the first fresh time, independent of the tree. Take the prefix to end immediately before that time or at $m$ if there is no fresh draw. Reveal its emitted words separately. Their information is at most $A$ times the prefix length. Conditional on those words and the fresh time, any nonempty suffix starts independently in stationarity. Its random input tree is determined by the original tree and earlier private history, independently of the fresh draw and subsequent channel randomness. By data processing, the suffix output with final state conveys at most $C_j+\log h$ further bits for suffix length $j$. When there is no suffix the final state contributes at most $\log h$. Padding from $j$ to $m$ shows $C_j\le C_m+b_m$ by appending fixed letters and revealing the split. Since the expected prefix length is at most $(1-l)/l$, this proves the estimate.

For each starting state take the output law of a capacity-achieving distribution of trees in this augmented channel. Every tree's output law has divergence at most $U_m$ from that reference. Indeed maximizing mutual information forces support on all possible outputs, since mixing in a missing output yields an entropy gain of order $t\log(1/t)$ at mixture weight $t$. The one-sided derivative towards any tree then equals its divergence from the reference minus the channel capacity.

Give the receiver all splits and boundary states. Replace each block output and final state by a draw from its starting state's reference law, retaining the actual conditional distribution of the remaining private history given those data and the tree. Complete the conditional kernels arbitrarily on outcomes impossible for the current tree. The resulting public observations are independent of the message. Under the true law the log likelihood ratio is a sum of bounded increments with conditional means at most $U_m$, since the past and message determine the next tree. Thus for each fixed $\epsilon>0$ the chance of exceeding $q(U_m+\epsilon)$ decays exponentially by the bounded martingale difference inequality. A short remainder adds only a bounded amount by using a uniform reference on its output words. The probability of success outside that exceptional event is at most $2^{q(U_m+\epsilon)+O_m(1)}J/M$. This proves exponential decay for $mr>U_m$.

Let $C$ be the supremum of rates achievable with vanishing error and one guess. The two bounds have gap tending to zero after division by $m$. They give $C_m/m\to C$, and therefore all the threshold assertions, including $E(C)=0$ by continuity.

## 5. Optimal disclosure against a dictionary

Use the model and common traces of the [dictionary lemma](Dictionary.md). A uniform $r_N$-bit seed selects the deterministic procedure. A cooperating sender knows the seed and can use the channel $\lfloor b\log N\rfloor$ times, $b>0$, with the specified feedback. The selector sees the concatenated output and may ask $\lfloor v\log N\rfloor$ further binary questions about the seed, $v\ge0$. There is no other disclosure. The dictionary must work for every such encoding and input policy.

**Theorem 2.** At target whole-input failure $N^{-c}$, $c>0$, let $z$ solve $bE(z)=c$. The infimum seed coefficient over constant deadlines is

$$
 v+bz .
$$

Every fixed deadline $d$ forces $\liminf r_N/\log N\ge v+bz+\gamma_d$ with $\gamma_d=20/160^{2^d}$.

**Proof.** The common-trace lower bound permits the selector to attack a list of $2^{\lfloor v\log N\rfloor}\lfloor c_d N^{\gamma_d}\rfloor$ seeds after the channel observation, by splitting it with the questions. Conversely one dictionary works for every signal law with risk bounded by optimal list success for list size $2^{\lfloor v\log N\rfloor}\lceil N^\eta\rceil$, for arbitrary fixed $\eta>0$. Optimizing the sender therefore gives precisely the coding problem on each side. Along any subsequence with $r_N/\log N\to a$ finite, the respective negative log bounds normalized by $\log N$ tend to $bE((a-v-\gamma_d)/b)$ and $bE((a-v-\eta)/b)$. The former must be at least $c$. For any $a>v+bz$ choose $\eta<a-v-bz$ positive to make the latter strictly greater than $c$ and take $r_N=\lceil a\log N\rceil$. Existence and uniqueness of the positive-level root follow from Theorem 1. $\square$
