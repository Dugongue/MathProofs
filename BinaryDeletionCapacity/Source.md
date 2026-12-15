# A unique stationary input for the deletion channel

Let each input bit survive independently with probability $p=1-d$, where $0<p<1$. The channel returns the surviving bits in order. Neither terminal sees the mask. Write $C(p)$ for average-error capacity in bits per input bit with equiprobable messages. All logarithms are to base two. We use two-sided stationary binary sources and measure their performance by mutual information per input bit.

**Theorem.** There is exactly one stationary law attaining capacity. It is ergodic, invariant under bit interchange and time reversal, and computable from $p$ in the sense of arbitrary-precision cylinder probabilities. Uniqueness and computability persist if one adds any real reward depending on a fixed finite input window, taking its coefficients as additional real data. The optimized value is continuously differentiable in those coefficients. Its gradient gives the window law.

In particular, let $b_p(t)$ be the probability of a one under the selected source when a one costs $t$ bits. Section 5 gives a finite recurrence and a stopping test for this function, using only subsequence counts and scalar arithmetic. Then

$$
 C(p)=\int_0^\infty b_p(t)\,dt,\qquad
 0\le\int_T^\infty b_p(t)\,dt\le\log(1+2^{-T})\quad(T\ge 0).
$$

This expresses the value through the response of a unique source to a price. The calculations can be large. We give no elementary closed form or efficient numerical algorithm. The uniqueness assertion concerns stationary laws, and places no uniqueness requirement on good codes.

The finite block estimates go back to work including [Fertonani and Duman](https://arxiv.org/abs/0810.0785). For stationary inputs see [Kanoria and Montanari](https://arxiv.org/abs/1104.5546). [Zhang and Yang](https://hexagonmath.org/2612.02064v1) already give an explicit dyadic series for the value. Our focus is on identifying the optimizing law. The key argument lets changes between hypothetical optimizers transmit information about their locations. It compares the gain with the cost of concealing the locations from the receiver.

This edition clarifies the left-hand frequency test and the rounding convention. See the [section-by-section review](Review.md) and [quantitative recovery bound](Uniform.md).

## 1. Finite windows

Write $W_n$ for the channel on words of length $n$. For a trace $y$ of length $k$, the transition probability is its number of subsequence embeddings in $x$ times $p^k(1-p)^{n-k}$. Put $I_n(P)=I(X;W_n(X))$ for $X$ of law $P$, and $H_n=H(\operatorname{Bin}(n,p))\le\log(n+1)$. For a stationary law $\mu$, write $\mu_n$ for its $n$-word law. Then

$$
 J(\mu)=\lim_n I_n(\mu_n)/n=\inf_n I_n(\mu_n)/n.
$$

Indeed, revealing the split between two block traces can only help, and the separated channel has independent outputs given the inputs. Subadditivity of output entropy gives subadditivity of information, so the limit follows. This infimum is upper semicontinuous in the topology of finite marginals. It is affine under finite mixtures, since revealing a mixture label changes the information by at most the entropy of that label.

Fix a function $f$ on $r$-bit words, put $B=(r-1)\|f\|_\infty$, and let $s_n(x)$ be the sum of rewards over windows fully contained in $x$. Define

$$
 A(f)=\max_{\mu\ {\rm stationary}}\{J(\mu)+\mu(f)\},\qquad
 M_n(f)=\max_P\{I_n(P)+\mathbb E_P s_n\}.
$$

The maxima exist by compactness and upper semicontinuity. For $n\ge r$,

$$
 n A(f)-B\le M_n(f)\le n A(f)+H_n+B. \tag{1}
$$

The left side follows by taking a maximizing stationary source. For the right side concatenate independent $n$-blocks of law $P$ and make their phase uniform to obtain a stationary source. Conditional on phase, a long interval contains $m$ full blocks and at most two edge fragments. Revealing the individual trace lengths costs at most $(m+2)H_n$ bits of entropy (binomial entropy increases with the number of trials by independence). The separated information is at least $m I_n(P)$. Removing the phase conditioning loses at most $\log n$ bits. Passing to rates gives at least $(I_n(P)-H_n)/n$. The reward per bit is at least $(\mathbb E_P s_n-B)/n$ because at most $r-1$ windows per block cross its right boundary. This proves (1).

For completeness $A(0)=C(p)$. The converse follows from Fano's inequality and (1). For achievability use independent $n$-blocks of law $P$ in each random codeword, with $m$ blocks. Try every division of the observed trace into $m$ pieces of lengths from zero to $n$. Accept a message if some division has summed information density above $m(I_n(P)-\epsilon)$, declaring an error in case of ambiguity. For the true division this succeeds with probability tending to one by the law of large numbers. For each false message and fixed division, the likelihood ratio against the product output law has mean one over the false codeword, conditional on the observed string (ignore divisions with zero product probability). A union bound over at most $(n+1)^m$ divisions gives every positive rate below $(I_n(P)-\log(n+1))/n$. For arbitrary total lengths a final shorter fixed fragment introduces at most another $n$ candidate cuts and no asymptotic rate cost. Let $n$ increase and use (1).

## 2. Distinct sources remain distinguishable

For stationary $\mu$, define its stationary survivor law by conditioning on a survivor at input coordinate zero and reading the retained symbols in both directions, indexed by survivor number with the origin at that symbol. Its forward sequence starts with an ordinary stationary input symbol followed by independent geometric spacings with parameter $p$, independent of the input. The same forward law results if we start at the first survivor in an infinite half-line, by stationarity. The backward version holds at the last survivor before a fixed endpoint.

If $\mu$ is ergodic, so is its survivor law. Indeed, adjoining the independent Bernoulli mask preserves ergodicity, since the Bernoulli shift is mixing. The return map to the event of a survivor at zero is ergodic under the conditioned law. An invariant subset for the return map saturates under shifts to an invariant set whose intersection with the event agrees with that subset modulo null sets, proving this claim. Reading symbols is a factor of the return map.

The survivor map is injective on stationary laws. Fix symbols at $a+1$ sites with successive positive gaps $j_1,\ldots,j_a$. For their probability $u(j)$ under the input, form

$$
 F(z)=\sum_{j_i\ge1}u(j)\prod_i z_i^{j_i-1}.
$$

This is analytic on the open unit polydisc. For positive survivor gaps $h_i$, the corresponding probability in the survivor law equals

$$
 \left(\prod_i\frac{p^{h_i}}{(h_i-1)!}\right)
 (\partial_1^{h_1-1}\cdots\partial_a^{h_a-1} F)(1-p,\ldots,1-p).
$$

Indeed the input gaps are independent sums of $h_i$ geometric variables. Thus all Taylor coefficients at an interior point are known. Analytic uniqueness recovers every $u(j)$, and one-site marginals are unchanged. No numerical stability of analytic continuation is needed.

## 3. Recovering a boundary

Suppose two stationary ergodic input laws have distinct survivor laws $U,V$. Pick a finite word with different probabilities under them and disjoint open intervals around these probabilities. In a string use its empirical frequency among all internal windows of that word length.

Take independent input segments of the two types in order, with input lengths independent of their contents and masks, possibly correlated with one another. Suppose the first length lies in $[4n,5n]$ and the next in $[4n,8n]$. Denote their survivor counts by $K,K'$. We observe the concatenation $Y$ of their traces, possibly followed by more symbols. Then

$$
 H(K\mid Y)=o(\log n). \tag{2}
$$

Here and below constants may depend on the fixed sources and $p$. With probability tending to one $K$ is in $[3.5pn,5.5pn]$ and $K'\ge 3pn$ by binomial concentration. For any $\epsilon>0$ choose a fixed integer $T$ so that with probability at least $1-\epsilon$ all the following tests hold at the true cut, when the length bounds hold (that is, the probability of a test failure together with good lengths is at most $\epsilon$). Take $T$ at least the word length. For each integer $T\le t\le \lfloor 3pn\rfloor$ the preceding $t$ symbols have frequency in the interval for $U$, and the following $t$ symbols in that for $V$. To see this, extend each input to a two-sided sample with independent mask and start reading backwards from the end of the first segment and forwards from the start of the second. Frequencies on the left are counted in chronological order even when the window grows to the left. The ergodic theorem in both directions gives simultaneous typicality for *all* $t\ge T$ with high probability. The random input endpoints are independent of those samples. We do not condition the ergodic theorem on survivor counts.

Choose the first integer cut in the stated range passing all tests with sufficient symbols on both sides, using a fixed default if none exists. Any two passing cuts are less than $T$ apart. Otherwise the interval between them has length at most $2pn$ and must pass two incompatible tests. Hence except with probability at most $\epsilon+o(1)$ the estimate is within $T$ of $K$. Encoding the exceptional flag and then either the discrepancy or the whole count gives

$$
 H(K\mid Y)\le 1+\log(2T+1)+(\epsilon+o(1))\log(5n+1).
$$

First let $n$ grow and then let $\epsilon$ decrease to zero. This proves (2) with no mixing-rate assumption.

## 4. Switching forces uniqueness

The stationary maximizers form a compact face of the compact convex set of invariant laws, by affinity and upper semicontinuity. If this face is not a singleton it has at least two distinct extreme points by the Krein–Milman theorem. They are extreme in the ambient set, hence ergodic (an invariant event of intermediate probability would split the law). Call them $U_0,V_0$. Section 2 shows that (2) applies to them in either order.

Take three independent integers $L_i$ uniform on $[4n,5n]$ and a fourth $L_4=20n-L_1-L_2-L_3\in[5n,8n]$. Independently draw four source realizations of types $U_0,V_0,U_0,V_0$ and use their indicated lengths to form the input $X$ of length $N=20n$. Write $L$ for the length vector, $Z$ for the four separate traces, $K$ for their lengths and $Y$ for their concatenation. By the chain rule and (2),

$$
 H(K\mid Y)=o(\log n).
$$

Indeed, after preceding lengths are given, one can discard those prefixes and apply (2) to the suffix, dropping any further conditioning for the upper bound. The fourth count is determined by the total.

For $i=1,2,3$ each $K_i$ has maximum point probability at most $1/(p(n+1))$, since

$$
 \sum_{\ell=k}^\infty{\ell\choose k}p^k(1-p)^{\ell-k}=1/p.
$$

Consequently $H(K_i)\ge\log(p(n+1))$. Conditional on $L_i$, its entropy is at most $\frac12\log n+O(1)$ by adding independent uniform noise of width one and bounding differential entropy by that of a Gaussian with the resulting variance. The first three pairs are independent, so

$$
 I(L;K)\ge\sum_{i=1}^3 I(L_i;K_i)\ge\tfrac32\log n-O(1).
$$

The separate traces are determined by $(Y,K)$. Since $L,X,Y$ form a Markov chain,

$$
 \begin{aligned}
 I(X;Y)&=I(L,X;Y)\\
 &\ge I(L,X;Z)-H(K\mid Y)\\
 &\ge I(L;K)+I(X;Z\mid L)-H(K\mid Y).
 \end{aligned}
$$

Conditionally on $L$ the four experiments are independent. For each segment of length $\ell$ from law $\mu$, the information is at least $\ell J(\mu)$ and its internal expected reward is $(\ell-r+1)\mu(f)$ for sufficiently large $n$. The four internal rewards plus the crossing windows therefore give

$$
 I(X;Z\mid L)+\mathbb E s_N(X)\ge N A(f)-7B.
$$

Combining yields $M_N(f)\ge N A(f)+\tfrac32\log n-o(\log n)-O(1)$, contradicting (1), since $H_N\le\log(20n+1)$. This proves uniqueness. At zero reward the two stated symmetries follow from channel symmetry and uniqueness.

## 5. Recovering the source and the value

For clarity the following recurrence evaluates the theorem without solving an infinite optimization problem. Fix $n\ge r$, put $P_0(x)=2^{-n}$, and for $j=0,\ldots,n-1$ form

$$
 Q_j=P_jW_n,\quad
 a_j(x)=D(W_n(\cdot\mid x)\Vert Q_j)+s_n(x),\quad
 Z_j=\sum_x P_j(x)2^{a_j(x)},\quad
 P_{j+1}(x)=P_j(x)2^{a_j(x)}/Z_j.
$$

Here $D$ is relative entropy in bits, with zero numerator terms omitted. This is the Blahut–Arimoto update with a reward. Set $R_n(f)=n^{-2}\sum_{j=0}^{n-1}\log Z_j$. We claim

$$
 R_n(f)-\frac{\log(n+1)+B}{n}
 \le A(f)\le R_n(f)+\frac{1+B}{n}. \tag{3}
$$

For any input law $P$, the mean of $a_j$ under $P$ is its rewarded information plus $D(PW_n\Vert Q_j)$. Thus

$$
 \log Z_j=\mathbb E_{P_{j+1}}a_j-D(P_{j+1}\Vert P_j)\le M_n(f)
$$

by data processing. For a maximizing $P^*$ in the finite problem,

$$
 D(P^*\Vert P_j)-D(P^*\Vert P_{j+1})
 =\mathbb E_{P^*}a_j-\log Z_j\ge M_n(f)-\log Z_j.
$$

The initial divergence is at most $n$, so $M_n(f)-1\le nR_n(f)\le M_n(f)$. Now use (1).

Write $\mu_f$ for the unique maximizing law. As $(p,f)$ varies with fixed window size, $A(f)$ is continuous jointly by the locally uniform estimate (3). Each finite recurrence uses continuous operations for $0<p<1$. Joint upper semicontinuity of $J$ in source and parameter follows from its infimum representation. Hence every subsequential limit of maximizing sources maximizes at the limiting parameters, and uniqueness gives continuity of $\mu_f$.

For any other reward $g$ on the same window,

$$
 \mu_f(g)\le A(f+g)-A(f)\le\mu_{f+g}(g).
$$

Continuity of the finite window law now proves differentiability in the reward, with gradient $(\mu_f([w]))_{|w|=r}$, where $[w]$ is the event of reading $w$ at the origin. In particular for any indicator $g$ of a cylinder, enlarging the window as necessary,

$$
 \frac{A(f)-A(f-hg)}h\le\mu_f(g)\le
 \frac{A(f+hg)-A(f)}h\qquad(h>0).
$$

Use $h=2^{-j}$, $n=\max(r,2^{2j})$ and (3) with outward rounding of the value bounds to error at most $2^{-2j}$, for increasing positive $j$. Stop when the enclosing interval has the requested width, allowing extra precision in comparing widths. First compute rational lower and upper enclosures of the secant bounds from the enclosures of the values, then round those rational endpoints outward to multiples of $2^{-j}$ and use a strict rational width test. No comparison of an arbitrary real with a mesh point is required. The widths tend to zero, so this is a terminating rule from arbitrary-precision data. The same interval expanded by $\delta/h$ on both sides covers **every** stationary law within $\delta$ of the optimal rewarded value, by the same variational inequalities. This is a finite certificate of stability, even if the approximating law is unspecified.

Finally put $f(x)=-t x$ for a single bit. Then $A(f)$ has derivative $-b_p(t)$ with respect to $t$. It is convex as a supremum of affine functions, so $b_p$ is decreasing in the weak sense. For a source of one-density $u$, information per bit is at most the binary entropy $h_2(u)$. The constant zero source and the entropy bound give

$$
 0\le A(f)\le\max_{0\le u\le1}(h_2(u)-tu)=\log(1+2^{-t}).
$$

Integrating the derivative proves the asserted formula. On $[0,T]$ left and right rectangle sums differ by at most the uniform mesh size, since $0\le b_p\le1$. Together with the tail estimate and the finite stopping rule, this furnishes certified upper and lower sums for every real survival parameter given by an approximation oracle.

## 6. Random copies and noisy symbols

The same uniqueness, reward differentiability and evaluation results hold when each input bit independently contributes $D$ copies with a fixed law on $\{0,\ldots,m\}$ of mean $\lambda>0$, followed by independent substitutions on the copies through a fixed finite-output channel whose two rows are distinct. Symmetry assertions require corresponding channel symmetries. The entire block output is still concatenated without separators.

In (1) use the entropy of the sum of $n$ copy counts, at most $\log(mn+1)$. Replace $n+1$ by $mn+1$ in the division count and (3). Formula (3) still uses the binary input alphabet. To evaluate the iteration from real data even if some output probabilities vanish, write each divergence term as $w\log(w/q)$ with $w=W_n(y\mid x)$ and $q=Q_j(y)\ge P_j(x)w$. Define the term as zero at $w=0$. Its absolute value is bounded by $-w\log w+w\log(1/P_j(x))$, so the zero extension is effectively continuous for positive $P_j(x)$. The finite channel probabilities are polynomials in the primitive probabilities.

Use $\lambda$ in place of $p$ in the boundary windows of Section 3. Bounded independent counts give the same concentration, with at most $5mn+1$ possibilities for a first count. The variance bound remains $O(n)$. For a random input length uniform on $[4n,5n]$, the largest atom of its total count is at most $1/((n+1)\Pr(D>0))$. Indeed, an infinite walk with increments $D$ spends an expected at most $1/\Pr(D>0)$ steps at any given level, counting even the initial visit. This supplies all length estimates of Section 4.

It remains to prove separation by output word frequencies. Under an ergodic source, adjoin independent counts and substitution randomness to get an ergodic input-indexed process. For a fixed output pattern count its occurrences starting at each copy of input site zero, using the infinite continuation. Its expected count divided by $\lambda$ gives its stationary output frequency. The ergodic theorem applied to these bounded counts and to the number of copies proves convergence of empirical frequencies, forwards and backwards from input endpoints. Incomplete final sites and windows affect only a bounded number of starts. Hence the tests of Section 3 apply if two input laws have different output frequencies.

The substitution matrix has a right inverse, so tensor powers recover every contiguous word frequency before substitution. These in turn give frequencies at arbitrary prescribed positive output gaps by summing over omitted symbols. We show that they recover the input law.

For a pattern of $a+1$ symbols, $a\ge1$, let $G(z)$ be the generating function of its pre-substitution output frequencies, formed exactly as $F$ in Section 2 by weighting gaps $k_i$ with $z_i^{k_i-1}$. Work at $0<z_i<1$. In counting ordered tuples starting in the copies of site zero, first separate those whose selected sites of origin are all distinct. Their contribution to $G$ is

$$
 \frac{1}{\lambda}\left(\prod_{i=0}^{a} B_i\right)
 F\bigl(\phi(z_1),\ldots,\phi(z_a)\bigr),\qquad
 \phi(z)=\mathbb E z^D,\qquad
 B_i=\mathbb E\sum_{b=1}^D z_i^{b-1}z_{i+1}^{D-b},
$$

where $z_0=z_{a+1}=1$. Indeed the $b$th selected copy leaves $b-1$ copies to its left and $D-b$ to its right. Each intervening unselected input site contributes a factor $\phi$ in its gap. Independence gives the product. The counting identity follows by summing nonnegative terms, with the first site's copies counted per input site and normalized by $\lambda$.

All remaining terms involve fewer distinct input sites. For each consecutive grouping of pattern symbols by common site of origin, their contribution is determined by the count law and the input probabilities at that smaller number of sites. Inconsistent repeated symbols contribute zero. Thus two sources agreeing on those lower order probabilities have identical remaining terms, by conditioning on the counts and summing over the same tuples. Single-site probabilities are unchanged before substitution. Induction now recovers $F$ at each order since all $B_i$ are positive and $\phi((0,1))$ is an open interval in $(0,1)$. Analytic uniqueness in one variable at a time recovers its coefficients. Distinct ergodic inputs consequently admit the required boundary test, completing the extension.

## 7. Local statistics of every good code

Denote the maximizing stationary law at zero reward by $\mu$. Fix a window length $r$ and $\epsilon>0$. For an input word $x$ of length $N\ge r$, let $\widehat\mu_x(w)$ be the fraction of its $N-r+1$ windows equal to $w$. For some $a,b>0$ and every sufficiently large $N$, every deterministic code of rate at least $C(p)-a$ satisfies

$$
 \Pr\left\{\text{correct decoding and }
 \max_{|w|=r}|\widehat\mu_X(w)-\mu([w])|\ge\epsilon\right\}
 \le 2^{-bN}.
$$

Messages are uniform. In particular the fraction of atypical codewords is at most average error plus the displayed bound. This need not be exponentially small when the error decays slowly.

**Proof.** Take $g$ to be a signed indicator of an $r$-word and $u=\mu(g)$. For sufficiently small $t>0$ differentiability gives $A(tg)\le C(p)+t(u+\epsilon/8)$. Fix a sufficiently large block length $n$ so that

$$
 M_n(tg)/n\le C(p)+t(u+\epsilon/4),
 \qquad (r-1)/n\le\epsilon/8.
$$

Let $Q$ be the output distribution from a maximizing $n$-block input law in this rewarded problem. For every $n$-word $v$,

$$
 D(W_n(\cdot\mid v)\Vert Q)+t s_n(v)\le M_n(tg),
$$

where $s_n$ sums $g$ over internal windows. Indeed, mixing a point mass at $v$ into the optimum would have infinite positive right derivative if its output charged a zero of $Q$. Otherwise the derivative equals the left side minus the right side, by differentiating output entropy minus conditional entropy plus the reward.

Give the receiver separate traces from successive full $n$-blocks and one possible remainder. Use the product reference law $Q$ on full-block outputs with the uniform-input output law on the remainder. For a fixed input $x$, the log likelihood ratio against this reference is a sum of independent bounded variables, since $n$ is fixed, the alphabets are finite and all relevant denominators are positive. The remainder contributes at most $n$ bits since its input has uniform probability at least $2^{-n}$ under that reference experiment.

If the empirical average of $g$ is at least $u+\epsilon$, the internal full-block reward sum is at least $N(u+\epsilon)-(r-1)N/n-O(n+r)$, allowing for omitted windows. The divergence inequality therefore bounds the mean log likelihood ratio by $N(C(p)-t\epsilon/2)$ for large $N$. By Hoeffding's inequality the probability it exceeds $N(C(p)-t\epsilon/4)$ is exponentially small uniformly over such words. Below that threshold, each correct-decoding probability restricted to this event is at most $2^{N(C(p)-t\epsilon/4)}$ times the reference probability of its decoding region. These regions are disjoint, since the original decoder can simply concatenate the traces. Sum over the indicated messages and divide by the number of messages. Taking $a\le t\epsilon/8$ gives exponential decay. Finally take the minimum rate margin and a union bound over the finitely many signed indicators.

**A strict tradeoff.** Let $V(u)$ be the maximum of $J$ over stationary sources with one-density $u$, for $0\le u\le1$. It is continuous and strictly concave. Indeed the maximum exists by compactness and upper semicontinuity. Affinity under mixtures gives concavity, so continuity holds in the interior and the binary entropy bound gives it at the ends. If the graph contained a nontrivial straight segment, a supporting line at an interior point of that segment would touch both endpoints. Subtracting its slope times the one-density would make both endpoint sources optimal, contradicting uniqueness for that reward. The same supporting-line argument gives uniqueness at each prescribed density in the interior, and at the endpoints it is automatic.
