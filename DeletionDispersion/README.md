# Gaussian fluctuations and the cost of a random survivor count in the binary deletion channel

**Research manuscript for independent review**

## 1. Two experiments

A binary word of length $n$ is sent. In the independent experiment each position survives with probability $p\in(0,1)$, independently of all other positions. In the fixed experiment a uniformly random subset of exactly $\lfloor np\rfloor$ positions survives. In both experiments the receiver observes the surviving symbols in order, without position information. There is no feedback. Information is in bits and $\log$ denotes $\log_2$.

Write $M_j^*(n,\epsilon)$ for the largest number of equiprobable messages transmissible at average error at most $\epsilon$ in experiment $j$. Let $C(p)$ be the vanishing-error capacity per input bit in the independent experiment. Write $\Phi$ for the standard normal distribution function.

**Theorem.** The function $C$ is continuously differentiable on $(0,1)$. There are finite continuous nonnegative functions $V_{\rm iid}$ and $V_{\rm fixed}$ on this interval such that, in both experiments at each fixed $p$ and each fixed $0<\epsilon<1$,

$$
\log M_j^*(n,\epsilon)
 = nC(p)+\sqrt{nV_j(p)}\,\Phi^{-1}(\epsilon)+o(\sqrt n).
$$

Their difference is

$$
\boxed{V_{\rm iid}(p)-V_{\rm fixed}(p)=p(1-p)C'(p)^2.}
$$

The conclusion allows a dispersion to vanish. The parameter $p$ always means survival probability.

**Approach.** A unique stationary optimizer fixes local statistics. A multiscale comparison converts local information into a variance limit for deterministic input words. Independent blocks substantially longer than $\sqrt n$ give a joint Gaussian limit with the survivor count. Uniformly subsampling a trace transfers the coding bounds to exactly one count.

For context see [Dobrushin](https://www.mathnet.ru/eng/ppi1919) on synchronization channels, [Kanoria and Montanari](https://arxiv.org/abs/1104.5546) on small deletion probabilities, [Polyanskiy, Poor and Verdú](https://doi.org/10.1109/TIT.2010.2043769) on finite-blocklength coding, and [Morozov and Duman](https://arxiv.org/abs/2504.20961) on finite-length deletion and insertion bounds. Section 2 includes the stationary-source and trace-cut arguments from the companion manuscript *The unique capacity-achieving stationary input of the binary deletion channel*.

## 2. The stationary optimizer

### Finite windows

Write $W_n$ for the channel on words of length $n$. For a trace $y$ of length $k$, the transition probability is its number of subsequence embeddings in $x$ times $p^k(1-p)^{n-k}$. Put $I_n(P)=I(X;W_n(X))$ for $X$ of law $P$, and $H_n=H(\operatorname{Bin}(n,p))\le\log(n+1)$. For a stationary law $\mu$ on two-sided binary sequences, write $\mu_n$ for its $n$-word law and $\mu(f)$ or $\mu f$ for the expectation of a function of a finite window. Then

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
n A(f)-B\le M_n(f)\le n A(f)+H_n+B.
$$

The left side follows by taking a maximizing stationary source. For the right side concatenate independent $n$-blocks of law $P$ and make their phase uniform to obtain a stationary source. Conditional on phase, a long interval contains $m$ full blocks and at most two edge fragments. Revealing the individual trace lengths costs at most $(m+2)H_n$ bits of entropy (binomial entropy increases with the number of trials by independence). The separated information is at least $m I_n(P)$. Removing the phase conditioning loses at most $\log n$ bits. Passing to rates gives at least $(I_n(P)-H_n)/n$. The reward per bit is at least $(\mathbb E_P s_n-B)/n$ because at most $r-1$ windows per block cross its right boundary. This proves the finite-block bound.

For completeness $A(0)=C(p)$. The converse follows from Fano's inequality and the finite-block bound. For achievability use independent $n$-blocks of law $P$ in each random codeword, with $m$ blocks. Try every division of the observed trace into $m$ pieces of lengths from zero to $n$. Accept a message if some division has summed information density above $m(I_n(P)-\epsilon)$, declaring an error in case of ambiguity. For the true division this succeeds with probability tending to one by the law of large numbers. For each false message and fixed division, the likelihood ratio against the product output law has mean one over the false codeword, conditional on the observed string (ignore divisions with zero product probability). A union bound over at most $(n+1)^m$ divisions, with $\epsilon>0$ arbitrarily small, gives every positive rate below $(I_n(P)-\log(n+1))/n$. For arbitrary total lengths a final shorter fixed fragment introduces at most another $n$ candidate cuts and no asymptotic rate cost. Let $n$ increase and use the finite-block bound.

### Distinct sources remain distinguishable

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

### Recovering a boundary

Suppose two stationary ergodic input laws have distinct survivor laws $U,V$. Pick a finite word with different probabilities under them and disjoint open intervals around these probabilities. In a string use its empirical frequency among all internal windows of that word length.

Take independent input segments of the two types in order, with input lengths independent of their contents and masks, possibly correlated with one another. Suppose the first length lies in $[4n,5n]$ and the next in $[4n,8n]$. Denote their survivor counts by $K,K'$. We observe the concatenation $Y$ of their traces, possibly followed by more symbols. Then

$$
H(K\mid Y)=o(\log n).
$$

Here and below constants may depend on the fixed sources and $p$. With probability tending to one $K$ is in $[3.5pn,5.5pn]$ and $K'\ge 3pn$ by binomial concentration. For any $\epsilon>0$ choose a fixed integer $T$ so that with probability at least $1-\epsilon$ all the following tests hold at the true cut, when the length bounds hold (that is, the probability of a test failure together with good lengths is at most $\epsilon$). Take $T$ at least the word length. For each integer $T\le t\le \lfloor 3pn\rfloor$ the preceding $t$ symbols have frequency in the interval for $U$, and the following $t$ symbols in that for $V$. To see this, extend each input to a two-sided sample with independent mask and start reading backwards from the end of the first segment and forwards from the start of the second. Frequencies on the left are counted in chronological order even when the window grows to the left. The ergodic theorem in both directions gives simultaneous typicality for all $t\ge T$ with high probability. The random input endpoints are independent of those samples. We do not condition the ergodic theorem on survivor counts.

Choose the first integer cut in the stated range passing all tests with sufficient symbols on both sides, using a fixed default if none exists. Any two passing cuts are less than $T$ apart. Otherwise the interval between them has length at most $2pn$ and must pass two incompatible tests. Hence except with probability at most $\epsilon+o(1)$ the estimate is within $T$ of $K$. Encoding the exceptional flag and then either the discrepancy or the whole count gives

$$
H(K\mid Y)\le 1+\log(2T+1)+(\epsilon+o(1))\log(5n+1).
$$

First let $n$ grow and then let $\epsilon$ decrease to zero. This proves the cut estimate with no mixing-rate assumption.

### Switching forces uniqueness

The stationary maximizers form a compact face of the compact convex set of invariant laws, by affinity and upper semicontinuity. If this face is not a singleton it has at least two distinct extreme points by the Krein–Milman theorem. They are extreme in the ambient set, hence ergodic (an invariant event of intermediate probability would split the law). Call them $U_0,V_0$. The preceding arguments show that the cut estimate applies to them in either order.

Take three independent integers $L_i$ uniform on $[4n,5n]$ and a fourth $L_4=20n-L_1-L_2-L_3\in[5n,8n]$. Independently draw four source realizations of types $U_0,V_0,U_0,V_0$ and use their indicated lengths to form the input $X$ of length $N=20n$. Write $L$ for the length vector, $Z$ for the four separate traces, $K$ for their lengths and $Y$ for their concatenation. By the chain rule and the cut estimate,

$$
H(K\mid Y)=o(\log n).
$$

Indeed, after preceding lengths are given, one can discard those prefixes and apply the cut estimate to the suffix, dropping any further conditioning for the upper bound. The fourth count is determined by the total.

For $i=1,2,3$ each $K_i$ has maximum point probability at most $1/(p(n+1))$, since

$$
\sum_{\ell=k}^\infty\binom{\ell}{k}p^k(1-p)^{\ell-k}=1/p.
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

Combining yields $M_N(f)\ge N A(f)+\tfrac32\log n-o(\log n)-O(1)$, contradicting the finite-block bound, since $H_N\le\log(20n+1)$. This proves uniqueness.

## 3. Uniform fluctuations of a reference score

Constants may depend on the channel parameter. Section 4 records the required uniformity. Fix $0<p<1$, put $q=1-p$, and let $W_{s,t}$ be the channel retaining each of $s$ input bits independently with probability $t$. Let $K$ denote output length on the input interval being discussed. We use the unique stationary maximizing law $\mu$ at $p$ and the following consequences of the stationary variational principle. Write $\mu_s$ for the $s$-bit marginal and $C=C(p)$. Then

$$
sC\le I(\mu_s,W_{s,p})\le \max_P I(P,W_{s,p})\le sC+\log(s+1).
$$

For each cylinder indicator $f$ of width $r$ and each real $b$, put

$$
P_f(b)=\max_{\rho\ {\rm stationary}}(J_p(\rho)+b\rho f),
\qquad
F_s(x)=\sum_{j=1}^{s-r+1} f(x_j,\ldots,x_{j+r-1})
$$

with empty sums zero. Here $J_p$ is the information rate $J$ of Section 2 with its parameter displayed. The score $J_s(x,Y)$ below is a separate finite random variable indexed by block size. By Section 2 and the argument below we have $P'_f(0)=\mu f$ and

$$
\max_P\big(I(P,W_{s,p})+b\,\mathbb E_P F_s\big)
\le sP_f(b)+\log(s+1)+|b|(r-1).
$$

The finite upper bounds follow by independently repeating the optimized block, randomizing the phase, and paying for the block output lengths and the windows crossing boundaries. The lower bound is subadditivity for stationary inputs. The derivative follows by compactness and upper semicontinuity, since as $b\to0$ every limit of maximizing laws maximizes at zero. More explicitly, if $\rho_b$ maximizes at $b\ne0$, then $(P_f(b)-P_f(0))/b$ lies between $\mu f$ and $\rho_b f$ by testing each optimizer in the other objective. Both bounds tend to $\mu f$.

### Reference laws

Construct input laws $\nu_s$ recursively, writing $Q_s=\nu_s W_{s,p}$. Start with a mixture of four families, each with weight $1/4$.

1. The marginal $\mu_s$.
2. A maximizer of $I(P,W_{s,p})$.
3. A mixture of maximizers of $I(P,W_{s,p})+b\,\mathbb E_P F_s$ for all pairs $(f,b)$ with $b$ rational, assigning every pair its own positive weight independent of $s$.
4. Choose a split $a$ uniformly from $1,\ldots,s-1$ and take $\nu_a\otimes\nu_{s-a}$. For $s=1$ use the uniform law instead.

Smooth this mixture on the graph of $s$-bit words in which a move removes a bit and inserts an arbitrary bit at any position, keeping the length fixed. This is an undirected connected graph of degree at most $2s^2$. From each word $x$ send mass to $x'$ proportionally to $(4s^2)^{-d(x,x')}$, using graph distance. The normalizer lies in $[1,2]$ by counting walks. The resulting law $\nu_s$ retains at least half the initial mass at every word, has full support, and gives neighboring words probabilities within a factor $4s^2$ of one another by the triangle inequality. The construction is used only for existence of a reference law.

In particular, $Q_s\ge\mu_s W_{s,p}/8$. For any split into lengths $a,b$ with $a+b=s$ and any two traces $u,v$ of those lengths or shorter,

$$
Q_s(uv)\ge \frac{Q_a(u)Q_b(v)}{8(s-1)}.
$$

Also $|\log Q_s(u)-\log Q_s(u')|=O(\log(2s))$ when one trace is obtained from the other by one insertion. To see this, suppose $u'$ is longer, fixing which symbol was inserted and where. Any word-mask pair producing $u$ has a deleted position. Remove the first such position from the word and mask, then insert the required new symbol marked retained in the required gap among survivors, using a deterministic position. The new pair has weight at least $p/(4s^2q)$ times the old weight. Given the new pair, the inserted retained position is known from its order, and at most $2s$ choices restore the deleted position and symbol. In the other direction, mark the designated retained position deleted, which changes the weight by $q/p$ and has at most $s$ preimages. These inequalities prove the bound.

Define a random score conditional on a deterministic input $x$ by

$$
J_s(x,Y)=\log\frac{W_{s,p}(Y\mid x)}{Q_s(Y)},\qquad Y\sim W_{s,p}(\cdot\mid x),\qquad
d_s(x)=\mathbb E_p[J_s(x,Y)\mid x].
$$

The ratio on valid outputs is unchanged if $p$ is replaced by $t$ in both channel factors with the same input law $\nu_s$, since the mask probability depends only on the output length.

For a maximizer $P$ with reward $bF_s$, the directional derivative toward a point mass at $x$ gives

$$
D(W_{s,p}(\cdot\mid x)\Vert P W_{s,p})+bF_s(x)\le I(P,W_{s,p})+b\mathbb E_P F_s.
$$

All reachable outputs have positive probability at a maximizer, since otherwise an appropriate direction has infinite positive derivative. Domination by the mixture gives

$$
d_s(x)\le sC+O(\log(2s)),\qquad
d_s(x)+bF_s(x)\le sP_f(b)+O_{f,b}(\log(2s))
$$

for each fixed rational $b$. For every input law $P$, adding and subtracting the log output probability under $P$ gives

$$
\mathbb E_P d_s=I(P,W_{s,p})+D(PW_{s,p}\Vert Q_s).
$$

In particular $\mathbb E_{\mu_s}d_s\ge sC$. Thus good words, defined by $d_s(x)\ge sC-s^{1/4}$, exist at every length and have $\mu_s$-probability $1-O(\log(2s)/s^{1/4})$. Along every sequence of good words of increasing length, frequencies of each fixed word converge to those of $\mu$. Indeed, divide the rewarded bound by $s$, take the limit inequalities for positive and negative rational $b$, then let $b$ tend to zero.

### Uniform conditional tails

On the set of traces of length at most $s$, use the undirected insertion-deletion graph of degree at most $3s+2$. Smooth the numerator row by the same construction as for input words, now with kernel proportional to $[2(3s+2)]^{-d}$. Denote this smoothed row by $\widetilde W_x$. It dominates half the true row and its log changes by $O(\log(2s))$ per edit. Replacing the numerator by $\widetilde W_x$ gives a score with bounded differences $O(\log(2s))$ in the independent masks. The change in score is at least $-1$ and has upper tail at level $u$ at most $2^{-u}$ under the true row, by the likelihood ratio inequality.

Consequently, uniformly in $x$ and $s$, with a constant $c_p>0$,

$$
\Pr_p(|J_s-d_s(x)|>u\mid x)\le
O(1)\left[\exp\!\left(-\frac{c_p u^2}{s\log^2(2s)}\right)+\exp(-c_p u)\right].
$$

In particular the second and fourth centered moments are respectively $O(s\log^2(2s))$ and $O(s^2\log^4(2s))$. The same bounds with changed constants apply to $J_s+aK$ for any fixed real $a$ by the binomial tail bound.

### Conditional variance has a universal limit

Fix $a\in\mathbb R$, and let $v_s(x)$ be the conditional variance of $J_s+aK$ given $x$ under independent masks at $p$. We prove that $v_S(x)/S$ tends to a common finite value $V(a)$ uniformly over all good words of dyadic length $S$.

In a fixed input word, write $J_I$ for the score on an interval $I$ using its own reference of the corresponding length and its actual mask. For a split $I=I_1 I_2$ put

$$
R_I=J_I-J_{I_1}-J_{I_2}.
$$

This is also the defect for $J+aK$ since counts add. If $s=|I|$, then uniformly in the input and split,

$$
\mathbb E R_I^+\le C_1\log(2s),\qquad
\operatorname{Var}(R_I)\le C_2\sqrt{s}\log^2(2s)(1+\mathbb E|R_I|).
$$

Indeed, in the numerator the log ratio of the joined row to the two separate rows is minus the log conditional probability of the actual output cut given the input and the joined output. Its mean is at most $\log(s+1)$ and it is nonnegative. In the denominator, the concatenation bound for the reference contributes at most $\log(8(s-1))$. For the variance, the centered defect has the preceding tail bound with changed constants by a union bound. Above $A\sqrt{s}\log^2(2s)$, for a sufficiently large fixed $A$, the integrated second moment of this centered variable is bounded uniformly in $s$, by the fourth-moment bound and Cauchy–Schwarz. Below the cutoff use the cutoff times $\mathbb E|R_I-\mathbb E R_I|\le 2\mathbb E|R_I|$.

For any binary partition tree inside a single good $S$-word, summing over all internal nodes gives

$$
\sum_I\mathbb E|R_I|
\le S^{1/4}+O\left(\sum_{\text{all nodes }I}\log(2|I|)\right).
$$

This follows by telescoping the expectations using $|R|=2R^+-R$, the good lower bound at the root and the row upper bounds at the leaves. No assumptions on the words at the leaves are needed.

Fix a dyadic $\ell$ and $S\ge 2\ell$ dyadic. For each offset $0\le h<\ell$ first cut into consecutive lengths

$$
h,\ S/2,\ S/4,\ \ldots,\ \ell,\ \ell-h
$$

omitting zero lengths. Use any binary tree with these leaves. There are $O(\log S)$ cuts, so their total absolute expectation is at most $S^{1/4}+O(\log^2 S)$. By the variance bound and the triangle inequality the sum of their centered defects divided by $\sqrt S$ has $L^2$ norm

$$
O\left(\frac{\log^2(2S)}{S^{1/4}}\sqrt{1+S^{1/4}+\log^2(2S)}\right)=o(1).
$$

Next, bisect the middle dyadic intervals until length $\ell$. For any dyadic $2\ell\le s\le S/2$, truncate this refinement immediately after all length-$s$ splits, retaining smaller original pieces without further subdivision. The sum of node logarithms in that tree is $O(\log^2(2S)+(S/s)\log(2s))$. Indeed besides the first cuts, the number of nodes of a given dyadic length $b\ge s/2$ in the refinement is at most $S/b$, and one sums a geometric series with linear weights. Thus for the set $\mathcal I_s$ of length-$s$ splits in the refinement,

$$
\sum_{I\in\mathcal I_s}(1+\mathbb E|R_I|)
= O\left(S^{1/4}+\log^2(2S)+(S/s)\log(2s)\right).
$$

Conditional on the fixed input, different intervals in this set have independent masks. The $L^2$ norm of their summed centered defect divided by $\sqrt S$ is therefore at most

$$
O\left(\frac{\log^{3/2}(2s)}{s^{1/4}}
 +\frac{s^{1/4}\log(2s)}{\sqrt S}\big(S^{1/8}+\log(2S)\big)\right).
$$

Summing the second term over dyadic $s$ gives $o(1)$ as $S\to\infty$. The first term sums to a bound $E_\ell$ tending to zero as $\ell\to\infty$. We can take $E_\ell$ to be a fixed constant times $\sum_{j\ge1}(2^j\ell)^{-1/4}\log^{3/2}(2^{j+1}\ell)$.

The two end pieces have centered $L^2$ norm $O_a(\sqrt{\ell}\log(2\ell))$ and can be omitted at fixed $\ell$. By the triangle inequality and independence of the complete length-$\ell$ intervals,

$$
\left|
\sqrt{v_S(x)/S}
-
\sqrt{\frac1S\sum_{j=0}^{S/\ell-2}
v_\ell(x_{h+j\ell+1}^{h+(j+1)\ell})}
\right|
\le E_\ell+o_{S\to\infty}(1).
$$

All bounds are uniform in good $x$ and $h$. Take the root mean square over the $\ell$ offsets, using the reverse triangle inequality for Euclidean norms. The square of the second root mean square is

$$
\frac1{\ell S}\sum_{j=1}^{S-\ell}v_\ell(x_j^{j+\ell-1}),
$$

which tends to $\mathbb E_{\mu_\ell}v_\ell/\ell$ by convergence of fixed-window frequencies. Here one possible final window is omitted. Thus all limit points of $\sqrt{v_S(x)/S}$ lie within $E_\ell$ of the same finite number $\sqrt{\mathbb E_{\mu_\ell}v_\ell/\ell}$, for every dyadic $\ell$. Boundedness follows already with $\ell$ fixed, and $E_\ell\to0$ proves uniform convergence. In particular

$$
V(a)=\lim_{\ell\to\infty,\ \ell\ {\rm dyadic}}\frac1\ell\,\mathbb E_{\mu_\ell}v_\ell.
$$

Polarization, or just taking $a=0,1$, gives convergence of the covariance with the count. Denote the limiting covariance per bit by $\beta$. Then $V(a)=V(0)+2a\beta+a^2pq$.

## 4. Dependence on the survival probability

Write $V=V(0)$ in the notation $V(a)$ of Section 3, and restore dependence on $p$ by writing $V_{\rm iid}(p)=V$ and $\beta(p)=\beta$. We show that both functions are continuous and that $C'(p)=\beta(p)/(pq)$.

### Uniformity on compact intervals

Fix a compact interval $D\subset(0,1)$. In the reference construction use the same mixture weights and smoothing kernels for every parameter in $D$. For every finite input length the maximizing input law, with or without any fixed additive reward, is unique and continuous in $p$. Indeed the input-to-output map on probability laws is injective since its length-$s$ part is the input law times $p^s$. Strict concavity of output entropy and linearity of conditional entropy give uniqueness. Continuity follows by compactness and joint continuity of the finite objective. The countable mixture defining $\nu_s$ is continuous by uniform control of its tail, with recursion only through smaller sizes. Hence at fixed $s,x$ the variance $v_s(x)$ depends continuously on $p$, since $Q_s$ has full support.

The function $C$ is continuous by uniform approximation from Section 2. The information rate $J_p(\rho)$ is jointly upper semicontinuous as an infimum of continuous functions. Every limit of stationary maximizing laws along $p_i\to p$ therefore maximizes at $p$, and uniqueness gives continuity of $\mu$ in finite marginals. For fixed $f,b$, the value $P_f(b)$ is continuous too, by the two-sided finite-window estimate of Section 2 divided by the length.

In particular, along any sequence of good words with lengths tending to infinity and $p_i\to p$ the word frequencies converge to those of $\mu$ at $p$. To see this, take each fixed rational $b$ in the rewarded inequality of Section 3. Its additive error is uniform because the corresponding mixture weight is fixed. Pass to the limit first at that $b$, then send $b$ to zero from either side using $P'_f(0)$ at the limiting parameter.

All concentration and partition estimates of Section 3 are uniform on $D$. The only parameter-dependent probabilities in the edit comparison occur through $p/q$ and $q/p$, which are bounded on $D$. The defect and moment estimates then have common constants. Consequently for good dyadic words of lengths $S_i\to\infty$ at $p_i\to p$, the rolling-window argument at each fixed $\ell$ gives the same limit bound $E_\ell$ about the value computed using $\mu_\ell$ and $v_\ell$ at $p$. It follows that $v_{S_i}(x_i)/S_i$ converges to $V(a)$ at $p$. This also proves continuity of $V(a)$ in $p$ for each fixed $a$. Indeed for any sequence $p_i\to p$ choose at $p_i$ a good dyadic word of length at least $i$ whose normalized variance is within $1/i$ of the limit at $p_i$, using the pointwise result. Applying the preceding sequential conclusion proves continuity. Compactness now gives uniform convergence over parameters in $D$ and good dyadic words. Taking $a=0,1$ gives the same assertions for the covariance per bit and $\beta(p)$.

### Differentiating finite-block capacities

Set $A_s(p)=\max_P I(P,W_{s,p})$ and let $P_s$ be its maximizing input at $p$. For an arbitrary fixed input law $P$ and a word with positive $P$-probability, the score relative to $PW_{s,p}$ is independent of $p$ on the conditional support. The count factor $p^K q^{s-K}$ cancels. Differentiation of the mask weights gives

$$
\frac{d}{dp}I(P,W_{s,p})
 =\frac{1}{pq}\operatorname{Cov}\left(
 \log\frac{W_{s,p}(Y\mid X)}{(PW_{s,p})(Y)},K\right).
$$

Equivalently, the information is a finite sum of binomial probabilities times the mutual information for the fixed counts, since $K$ is independent of the input. This shows joint continuity of the partial derivative even at input laws with zero entries. Bounding the increment of $A_s$ by increments at the two endpoint optimizers and using their continuity yields the displayed derivative for $A_s$ with $P=P_s$ held fixed on the right.

Under $P_s W_{s,p}$ the difference between this true information density and $J_s$ is a log ratio of output laws with bounded second moment uniformly in $s,p$. Indeed $(P_sW_{s,p})/Q_s\le8$ by construction, and the probability that this ratio is below $2^{-t}$ under $P_sW_{s,p}$ is at most $2^{-t}$. By Cauchy–Schwarz the change in covariance with $K$ divided by $s$ is $O(s^{-1/2})$.

The mean of $d_s(X)$ under $P_s$ is at least $A_s(p)\ge sC$, by the divergence identity. Thus the probability of a word failing the good-word test is $O(\log(2s)/s^{1/4})$, just as under $\mu_s$. The conditional covariance per bit is $O(\log(2s))$ on every word by Section 3 and Cauchy–Schwarz. Since $\mathbb E[K\mid X]=sp$, the unconditional covariance equals the average conditional covariance. Taking dyadic $s$ gives

$$
\frac{A_s'(p)}{s}\ \longrightarrow\ \frac{\beta(p)}{pq}
$$

uniformly on $D$. Since $A_s(p)/s\to C(p)$ uniformly as well, integration over any subinterval of $D$ proves that $C$ has the asserted continuous derivative. No derivative of a limiting optimizer was taken.

## 5. A joint Gaussian limit with the input word held fixed

Fix $p$. Put $s=2^{\lfloor (3/5)\log n\rfloor}$ and partition the input into consecutive blocks of length $s$, followed by a shorter remainder if necessary. Let $b$ be the number of nonempty blocks and $s_i$ their lengths. Thus $s$ is of order $n^{3/5}$ and $b\log(2n)=o(\sqrt n)$. Temporarily reveal the separate traces $Y_i$. For a fixed input word $x$ with blocks $x_i$ put

$$
Z=\sum_i J_{s_i}(x_i,Y_i),\qquad
 d(x)=\sum_i d_{s_i}(x_i),\qquad K=\sum_i |Y_i|.
$$

The row bound gives $d(x)\le nC+O(b\log(2n))$ uniformly. Write $\mathcal H_n$ for the set of words satisfying

$$
d(x)\ge nC-\sqrt n\,\log^2(2n).
$$

For every sequence $x\in\mathcal H_n$, under the independent mask,

$$
\left(\frac{Z-d(x)}{\sqrt n},\frac{K-np}{\sqrt n}\right)
 \ \Longrightarrow\ (G,B),
 \qquad
 \operatorname{Cov}(G,B)=\beta,\quad
 \operatorname{Var}G=V,\quad
 \operatorname{Var}B=pq ,
 \tag{1}
$$

where the pair is centered Gaussian, possibly singular.

In fact each full block failing the good-word test costs at least $s^{1/4}$ in mean deficit, while all surpluses together are at most $O(b\log(2n))$. The fraction of full-block positions in bad blocks is at most

$$
O\left(\frac{s^{3/4}}{\sqrt n}\log^2(2n)\right)
 =O(n^{-1/20}\log^2(2n)).
$$

Even with the worst conditional variance per bit $O_a(\log^2(2n))$ for $J+aK$, their contribution vanishes. The remainder contributes at most $O_a(s\log^2(2n)/n)$ after normalization. On all the other blocks Section 3 applies uniformly. Hence the variance per bit for every fixed linear combination converges to the indicated quadratic form. The case of the count alone follows directly from its binomial law. The block variables are independent for fixed $x$. For each linear combination the sum of centered fourth moments divided by $n^2$ is at most $O(s\log^4(2n)/n)=o(1)$. Lyapunov's theorem applies whenever the limiting variance is positive. For variance zero use Chebyshev's inequality. This proves (1) by the Cramér–Wold theorem. The conclusion along every such sequence gives uniform probability limits on fixed continuity sets.

For $x\notin\mathcal H_n$, the probability that $Z$ exceeds $nC+t\sqrt n$ tends to zero uniformly for each fixed real $t$. Indeed its variance is $O(n\log^2(2n))$ and the mean falls short of that threshold by at least half $\sqrt n\log^2(2n)$ for large $n$.

For achievability draw each input block independently from $P_{s_i}$, the finite information maximizer at $p$. Call the resulting word law $\Pi_n$. Since $\mathbb E_{\Pi_n} d(X)\ge nC$ and the uniform upper bound is $nC+O(b\log(2n))$,

$$
\mathbb E_{\Pi_n}|d(X)-nC|=O(b\log(2n))=o(\sqrt n).
$$

Thus $\Pr_{\Pi_n}(\mathcal H_n)\to1$. Conditioning on $X$ in (1) and removing the random centering by the preceding estimate gives

$$
\left(\frac{Z-nC}{\sqrt n},\frac{K-np}{\sqrt n}\right)
 \ \Longrightarrow\ (G,B)\quad\text{under }\Pi_n .
 \tag{2}
$$

The input ensemble is independent of the realized survivor count.

## 6. Coding with observable count windows

For an interval $D$ of positive Gaussian mass with boundary of zero mass for $B$, write $E_n(D)$ for the event $(K-np)/\sqrt n\in D$. Allow also $D=\mathbb R$. Its probability is independent of the input, tends to $\Pr(B\in D)>0$, and the receiver can determine the event from the trace length. Put

$$
F_D(t)=\Pr(G\le t\mid B\in D).
$$

We work at continuity points $t$ of this distribution. Consider a sequence of message counts with $\log M=nC+t\sqrt n+o(\sqrt n)$. We prove that the best conditional average error given $E_n(D)$ tends to $F_D(t)$.

**Converse.** Even a decoder given the separate block traces satisfies the following bound. Use reference output $\prod_i Q_{s_i}$ and a threshold $\theta=\log M-n^{1/4}$. On the part of a decoding region with $Z\le\theta$ the conditional output mass for that message is bounded pointwise by $2^\theta$ times the reference mass. Summing over messages bounds the probability of correct decoding there, jointly with $E_n(D)$, by $2^{-n^{1/4}}$. This uses disjoint regions, or decoding probabilities summing to at most one. It applies to randomized encoders by averaging over their input words.

For the remaining success probability use the supremum over input words of $\Pr_x(Z>\theta,E_n(D))$. Words outside $\mathcal H_n$ contribute $o(1)$. Inside $\mathcal H_n$ the uniform upper bound on $d(x)$ and (1) give a limit superior at most $\Pr(G>t,B\in D)$. This follows by first lowering $t$ by an arbitrarily small amount at a continuity point. Divide by the event probability to obtain the conditional error lower bound $F_D(t)$.

**Achievability with the joined trace.** Draw $M$ words independently from $\Pi_n$. On the actual unsegmented output try every division into $b$ pieces of lengths at most the corresponding $s_i$. Test each candidate message using the sum of reference scores for those pieces, assigning score $-\infty$ to an impossible output. Accept a unique message passing at least one division at threshold

$$
\theta'=\log M+b\log(8(s+1))+n^{1/4}.
$$

For a fixed division and observed string, the expectation of $2^Z$ over an independent wrong word is at most $8^b$, since each $Q_{s_i}$ dominates $P_{s_i} W_{s_i,p}/8$. A union bound over the messages and at most $(s+1)^b$ divisions costs at most $2^{-n^{1/4}}$. On the true division, (2) shows that the probability of failing the test jointly with $E_n(D)$ tends to $\Pr(G\le t,B\in D)$ because all threshold overhead is $o(\sqrt n)$. Divide by the event probability and average over the codebook to obtain the upper bound. A deterministic code exists. If distinct words are required, direct all decisions for identical words to one representative and reassign unused inputs to the others. This preserves the success sum of each duplicate group before reassignment, so it cannot worsen average error. There are enough words since $C\le p<1$ by the information bound conditional on length.

For completeness, $C>0$ at every $p>0$. For large $s$, use three independent uniform integer run lengths in $[4s,5s]$ and a fourth completing $20s$, with alternating bits. The three counts carry at least $\tfrac32\log s-O(1)$ bits about the lengths by Section 2. Except with exponentially small probability all runs survive and their counts are read off from the trace. The conditional entropy of the counts given the trace is $o(1)$ by the exception flag and the polynomial number of possibilities. Thus $A_{20s}>\log(20s+1)$ for some $s$, proving positivity by the finite-block bound. Integer rounding of $M$ at the rates used here is harmless.

## 7. Passing to the specified count and inverting the error curve

For an encoder with $M$ messages write $e(k)$ for the least average error when exactly $k$ positions are kept. This function is nonincreasing. If $j<k$, subsampling $j$ of the $k$ observed positions uniformly produces exactly the $j$-survivor experiment. A randomized decoder can implement the thinning and optimal deterministic decoding does at least as well. Under independent retention, conditional on $K=k$ the channel is precisely this fixed-count experiment. The receiver can optimize decoding separately for each count.

Set $k_n=\lfloor np\rfloor$. Fix $h>0$ and take $D_+=(h,2h)$ and $D_-=(-2h,-h)$. For large $n$ every count in the first window exceeds $k_n$, and every count in the second is smaller. For each encoder,

$$
\mathbb E[e(K)\mid E_n(D_+)]\le e(k_n)
 \le\mathbb E[e(K)\mid E_n(D_-)].
$$

Take the infimum over encoders in all three expressions. The two outer quantities are exactly the optimal window errors of Section 6. This step never optimizes the encoder separately at different counts inside a window.

Gaussian regression gives

$$
G=\frac{\beta}{pq}B+G_0,\qquad
 G_0\ \text{independent of } B,\qquad
 \operatorname{Var}G_0=V-\frac{\beta^2}{pq}\ge0.
$$

At every continuity point $t$ of the law of $G_0$, the window limits from both sides tend as $h\downarrow0$ to $\Pr(G_0\le t)$. Indeed the shift has absolute value at most $2h|\beta|/(pq)$. These $t$ are also continuity points for both window laws. If $G_0$ vanishes identically, only $t=0$ is excluded, and the comparison at any strictly positive or negative threshold still works.

Thus the asymptotically optimal error at second-order offset $t$ is the distribution function of $G_0$ in the fixed-count model and of $G$ in the independent model, the latter by taking $D=\mathbb R$. For positive variance evaluate just below and above the $\epsilon$-quantile. For zero variance use $-\eta$ and $+\eta$ and let $\eta\downarrow0$. The optimal error is nondecreasing in the number of messages, by keeping the messages with smallest individual errors. This proves both expansions.

Finally $V_{\rm fixed}=V_{\rm iid}-\beta^2/(pq)$ is continuous by Section 4. Substitution of $\beta=pqC'(p)$ gives the claimed difference. $\square$

### Scope

The proof gives asymptotic coefficients and a limiting variance prescription. It gives no positive lower bound for the fixed-count variance and no efficient numerical convergence rate. Dependence among successive input symbols is allowed. The independence used for the Gaussian limit is independence of disjoint portions of the deletion mask after fixing the input word.

[Finite checks and source](Checks.md)
