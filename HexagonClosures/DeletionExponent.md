# Sharp exponents for exceptional local statistics under binary deletions

The question at the [end of Chapter 13 of *The unique capacity-achieving stationary input of the binary deletion channel*, Hexagon 2612.02496v1](https://hexagonmath.org/pdf/2612.02496v1#page=81) concerns the sharp exponent of the exceptional event in [equation (5.3)](https://hexagonmath.org/pdf/2612.02496v1#page=39). We give an exact variational formula for the best probability over codes at a prescribed limiting rate. It applies to arbitrary reference frequencies and includes the case of capacity-approaching codes with vanishing average error. The event counts a message only when it is decoded correctly.

All logarithms are base two. Fix a survival probability $0<p\le1$. Let $W_s(y\mid x)$ be the probability that independently retaining each bit of $x\in\{0,1\}^s$ with probability $p$ gives the string $y$. A code has $M_n$ equiprobable messages, a deterministic length-$n$ encoder and a decoder of the received string. We allow repeated codewords. If $M_n\le 2^n$, imposing injectivity changes neither optimum success on the exceptional event nor the simultaneous attainability assertions below. Merge all decision cells of messages sharing an input into the cell of one representative. Their total contribution to success and to exceptional success is preserved, since both the channel law and the test depend only on that input. Assign the freed labels unused words with empty decision cells. Fix $r\ge1$, an $r$-word probability vector $b$, and $\epsilon>0$. Let $E_n$ mean that at least one $r$-word has internal frequency differing from its entry of $b$ by at least $\epsilon$. Internal frequencies use all $n-r+1$ starting positions. Write $P_n^*$ for the largest probability of $E_n$ and correct decoding among these codes.

## Formula

For a stationary binary law $\nu$ write $\nu_s$ for its length-$s$ marginal. For any input law $P$ on length-$s$ words and $0\le t\le1$ define

$$
F_s(P,t)=\max_V\{t I(P,V)-D(V\Vert W_s\mid P)\}.
$$

Here $V$ ranges over conditional trace laws supported on the possible outputs in each row of $W_s$, $I$ is mutual information under $PV$, and $D$ is row relative entropy averaged under $P$. This is the mutual-information and conditional-divergence tradeoff of the Dueck–Körner strong converse method, applied to whole deletion blocks. The output block boundaries are hidden in the actual experiment.

Set

$$
A_R(\nu)=\inf_{s\ge1,\ 0\le t\le1}
\left\{(1-t)R+\frac{F_s(\nu_s,t)}s\right\},
\qquad
\mathcal B=\{\nu:\max_w|\nu_r(w)-b(w)|\ge\epsilon\}.
$$

Only stationary laws enter $\mathcal B$. When $\log M_n/n\to R\ge0$ we have

$$
\boxed{\displaystyle
\lim_{n\to\infty}-\frac1n\log P_n^*
=R-\max_{\nu\in\mathcal B} A_R(\nu).} \tag{1}
$$

An empty maximum is $-\infty$. This formula has no code optimization. The maximum of the infimum is equivalently the decreasing limit of maxima obtained by imposing only $s\le j$ for each $j$. Each such problem uses the finite polytope of consistent length-$\max(j,r)$ word probabilities. Indeed balance at the overlapping prefixes and suffixes gives a stationary Markov extension by using the associated conditional probabilities on positive-mass states.

For $J_p(\nu)=\inf_s I(\nu_s,W_s)/s$, the exponent is positive exactly when no law in $\mathcal B$ has $J_p(\nu)\ge R$. In particular with $R$ equal to capacity and $b$ the marginal of the unique stationary optimizer in the question, this gives the sharp exponent for (5.3). The same exponent is optimal for exceptional frequencies conditional on success along sequences at this rate with success bounded below. It is attained on the exponential scale even by a sequence with average error tending to zero.

## Block identities

For a joint law on admissible pairs $(X,Y)$, the objective at fixed $t$ can be written

$$
t H(Y)+(1-t)H(Y\mid X)+\mathbb E\log W_s(Y\mid X).
$$

It is continuous and concave in the joint law. Thus $F_s$ is concave in $P$ by mixing joint laws, and continuous in $(P,t)$ by optimization over a fixed compact product of row simplices.

Suppose a long word is split into blocks of lengths $s_i$. Lift any joint law of the word and its concatenated trace by sampling the hidden trace cuts from their conditional distribution under the true channel given that word and trace. The lifted conditional divergence relative to the product channel is unchanged by the chain rule, and mutual information can only increase. The displayed entropy expression for the lifted law is at most the sum of those for its individual blocks, by entropy subadditivity, conditioning and the product reference law. Consequently the long-block objective is at most $\sum_i F_{s_i}(P_i,t)$ for the corresponding input marginals $P_i$. Also $0\le F_s\le s$ by taking the true channel for the lower bound and using $I\le s$ for the upper bound.

At a single length $s$ we have

$$
\inf_{0\le t\le1}\{(1-t)sR+F_s(P,t)\}
=\max_V\{\min(sR,I(P,V))-D(V\Vert W_s\mid P)\}. \tag{2}
$$

Indeed one can interchange maximum and minimum by the finite-dimensional minimax theorem for a continuous concave-affine function on compact convex sets. Equivalently, take the downward closure of the attainable pairs $(sR-D,I-D)$. It is closed and convex by the entropy expression at $t=0,1$. Separating it from a diagonal point strictly above the best achievable minimum gives nonnegative weights, which normalize to $(1-t,t)$. The same argument works with weighted averages of $I,D$ over finitely many prescribed input laws, optimizing a separate $V$ for each.

Consequently $0\le A_R\le R$ and $A_R(\nu)=R$ exactly when $I(\nu_s,W_s)\ge sR$ for every $s$, since equality at any length requires zero divergence. The function $A_R$ is concave and upper semicontinuous in $\nu$ as an infimum of continuous concave functions. Compactness of the stationary laws gives both attainment on a nonempty closed set and the decreasing-limit assertion in (1), by taking a convergent subsequence of maximizers.

## Converse by conditioning on success

Use one specified word and one specified sign as the exceptional test. Let $S$ be the sum, over the messages, of their probabilities of correct decoding with this test true. For $S>0$ condition the transmitted message and received trace on that joint event. Relative to the original joint law the divergence is $\log(M_n/S)$. Since the message is determined by the trace after conditioning, the divergence chain rule gives

$$
\log S=H(\text{message})-
D(\text{conditional trace law given message}\Vert W_n\mid\text{message}).
$$

The reference row here is indexed by the encoded word. At $t=0$ use $H(\text{message})\le\log M_n$. At $t=1$ use the entropy expression above with input the message, then replace the message by its encoded word $X$, which leaves the expression $H(Y)+\mathbb E\log W_n(Y\mid X)$ unchanged. Averaging the trace laws of messages with the same word also decreases conditional divergence by convexity. Interpolating gives, for the conditioned input law $P$,

$$
\log S\le(1-t)\log M_n+F_n(P,t).
$$

Let $\nu^{(n)}$ be the stationary law obtained by repeating $X$ periodically and choosing a uniform phase. Split into length-$s$ blocks using each of the $s$ offsets, leaving end pieces shorter than $s$. The block inequality, averaged over offsets, gives

$$
F_n(P,t)\le 2s+\frac ns F_s(\nu^{(n)}_s,t)
$$

for $n\ge s$. Every internal window is counted once before averaging. Add the nonnegative terms for the wraparound windows and apply concavity to the average of all the marginals.

Pass to a subsequence attaining the upper limit of $n^{-1}\log S$ and a further subsequence on which $\nu^{(n)}$ converges. Its limit $\nu$ satisfies the specified signed test by linearity and the vanishing boundary fraction. For every fixed $s,t$ the preceding bound holds in the limit. Taking their infimum gives $\limsup n^{-1}\log S\le A_R(\nu)$. A finite union over the words and signs costs no exponent, proving the converse in (1).

## Direct bound for a strict test

Take $\nu$ satisfying one of the signed tests strictly. Choose $s$ so large that concatenation errors of order $r/s$ preserve that strict inequality. Take $P=\nu_s$ and a law $V$ in (2). Abbreviate its information and divergence by $I,D$. With $N=\lfloor n/s\rfloor$ use independent $P$-blocks for each random codeword. Append fixed padding to length $n$ and first give the decoder the separate block traces.

Under the auxiliary product channel of rows $V$, rates per block below $\min(sR,I)$ can be used with vanishing average error. Explicitly choose a rate $a<\min(sR,I)$ and decode only a unique message whose sum of block information densities $\log(V(Y\mid X)/(PV)(Y))$ exceeds $N(a+\delta)$ for some $a+\delta<I$. The true message passes with probability tending to one by the law of large numbers. Each independent competitor passes with probability at most $2^{-N(a+\delta)}$ by Markov's inequality. Use $\lfloor 2^{Na}\rfloor$ messages. When the minimum is zero use a single message with automatic decoding.

The internal $r$-word frequencies of the constituent blocks converge in aggregate to $\nu_r$ by stationarity and the law of large numbers. At most a fraction $O(r/s)+o(1)$ of starts is lost at the seams and padding. Also the sum of the log likelihood ratios $\log(V/W_s)$ is at most $N(D+\delta)$ with probability tending to one. The expected fraction of correctly decoded, exceptional transmissions meeting this likelihood bound tends to one, so a deterministic codebook achieves the same conclusion. Changing back to the actual channel gives a sum of correct exceptional probabilities at least

$$
(1-o(1))\,\lfloor 2^{Na}\rfloor\,2^{-N(D+\delta)}.
$$

For the one-message case take $a=0$. For $p<1$ require the padding to be deleted, at a cost bounded below by $(1-p)^s$. Guess all $N$ trace lengths independently and uniformly in $\{0,\ldots,s\}$, rejecting inconsistent guesses. This costs at most the factor $(s+1)^N$ in the denominator. Some deterministic decoder does at least as well by averaging. At $p=1$ simply discard the padding and use the known cuts. Fill any remaining message slots arbitrarily, keeping this decoder.

Let $a$ approach its upper bound and $\delta$ decrease to zero. By (2) the lower limit of the normalized logarithm of the sum is at least $A_R(\nu)-\log(s+1)/s$. Let $s$ grow. If the signed test can be strict at any stationary law, a law on its boundary can be mixed with that strict law in arbitrarily small proportion. Concavity and nonnegativity of $A_R$ then give the same bound at the boundary.

## Endpoint tests

A positive deviation can require the largest possible frequency of a word $w$. Let $j$ be its smallest period, allowing $j=r$. Two occurrences must start at distance at least $j$, and repeating the initial $j$ symbols of $w$ gives occurrences every $j$ steps. Thus the stationary maximum is $1/j$. At equality every length-$j$ interval of starting positions must have exactly one occurrence almost surely, since the expected count is one and it cannot exceed one. The law is supported on the periodic orbit, so $A_R=0$ by the bounded entropy of all its marginals. At every finite length the periodic word starting at an occurrence passes the internal test, by rounding the number of occurrences up. A single correctly decoded message suffices. A requirement strictly above $1/j$ is impossible for all sufficiently large lengths.

A negative deviation at the lower endpoint requires avoiding $w$ altogether. We give the details because concatenating valid pieces without precautions could create a forbidden word. Consider the directed graph of binary $(r-1)$-words with edges the $r$-words from prefix to suffix, deleting the single edge $w$. For $r=1$ use one vertex. Its strongly connected components can be traversed in a single directed path in the condensation graph. Indeed, before deletion the graph was strongly connected and balanced. After deleting the edge from $u$ to $v$, every vertex can still reach $u$ and can still be reached from $v$, by stopping before a first use or starting after a last use of the deleted edge. If the condensation has more than one vertex, the source component has net outflow one, the sink net inflow one, and all others are balanced. In a topological order each proper nonempty prefix therefore has just one outgoing edge. Reachability from the source and to the sink forces these edges to link consecutive components.

A stationary law avoiding $w$ is a mixture $\sum_i\beta_i\nu^i$ of laws within the components, since stationary edge flow across every such cut vanishes. Use only positive weights. In a block of size $s\ge r$, revealing the component costs at most $H(\beta)$ bits. Specifically for every $t$,

$$
F_s(\nu_s,t)\le H(\beta)+\sum_i\beta_i F_s(\nu^i_s,t)
$$

by applying the entropy expression to any common channel, bounding output entropy by its conditional entropy plus $H(\beta)$, and using that the channel depends only on the input word. By weighted (2) choose channels $V_i$ so that

$$
\min\left(sR,\sum_i\beta_i I_i\right)-\sum_i\beta_iD_i
\ge s A_R(\nu)-H(\beta).
$$

Choose $N$ blocks in component order in proportions tending to $\beta_i$. Each word is a path. Connect its last vertex to the first vertex of the next word by a directed path of bounded length, then continue with the next word after the overlapping $r-1$ symbols. To keep whole blocks intact, choose connecting paths of length at least $r-1$ by first following a cycle at the departure vertex as needed. Every used component supports stationary paths and all its vertices belong to cycles. The graph is finite, so one constant $B$ bounds the number of inserted bits per join. The result contains all sampled blocks intact and avoids $w$. Use $N=\lfloor n/(s+B)\rfloor$ and extend the last path within its component to length $n$.

The preceding random coding proof works with the finitely many groups of independent blocks by applying the law of large numbers to each group. Use rates per block below $\min(sR,\sum_i\beta_i I_i)$. For $p<1$ require all $n-Ns$ extra bits to be deleted. Their number is fixed, even when their locations depend on the word. This contributes $(1-p)^{n-Ns}$, and guessing the $N$ lengths costs at most $(s+1)^N$ as before. The resulting lower limit of the normalized logarithm of the sum is at least

$$
\frac{s A_R(\nu)-H(\beta)-\log(s+1)+B\log(1-p)}{s+B}.
$$

At $p=1$ guess each connector length independently and uniformly from zero to $B$, read the intact blocks and discard the remaining suffix. Inconsistent guesses may be rejected. The correct guesses have probability at least $(B+1)^{-N}$, and averaging again yields a deterministic decoder. Thus the same bound holds with $-\log(B+1)$ in place of $-\log(s+1)+B\log(1-p)$. Sending $s$ to infinity proves the endpoint assertion. A negative threshold below zero is impossible. This completes (1).

## Attainment with high overall success

For clarity, the ordinary operational capacity equals $C=\max_\nu J_p(\nu)$. The upper bound follows from the same converse with no test, since a success probability bounded below forces $A_R(\nu)=R$ for a limiting law. For the direct bound take $R<J_p(\nu)$ and independent $\nu_s$-blocks under the true channel. Use the same information-density decoder but test all possible divisions of the received string into block traces and a possible final padding trace. For the true division the law of large numbers applies, and for each wrong message and any given division the Markov bound still holds conditional on the received string. The at most $(s+1)^{N+1}$ divisions cost $\log(s+1)/s+o(1)$ bits per symbol, absorbed by the rate margin for large fixed $s$. Diagonal selection gives reliable codes of rates tending to $C$.

Take such a reliable code with $K_n$ messages. Apply (1) to a separate exceptional code with $\lfloor K_n/n\rfloor$ messages at the same limiting rate, assuming $C>0$. Combine the encoders with disjoint message labels. Of the original decoder's $K_n$ decision cells, choose the $\lceil K_n/n\rceil$ contributing the most to the separate code's sum of successful exceptional probabilities. Use the separate decoder there and the original elsewhere. At least a fraction $1/n$ of the separate sum survives. The original code loses at most $\lceil K_n/n\rceil/K_n$ in average success and the additional messages form a vanishing fraction. All losses in the exceptional probability are subexponential, giving the same exponent with overall success tending to one. At zero rate one may simply use one exceptional word whenever the test is feasible. If the exceptional set of stationary laws is empty, the event is eventually impossible and any reliable sequence attains the infinite exponent. Conditioning on success bounded below changes no exponential rate.
