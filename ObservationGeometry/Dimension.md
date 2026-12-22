# Exact overlaps for diagonal affine measures with infinite memory

This is an informal extension conditional on the finite-state argument identified below. We extend the entropy method of [the finite-state proof](../MarkovDiagonalDimension/Proof.md), hereafter M. We retain M's notation, equation numbers and binary logarithms. The conditional convolution argument uses [Rapaport](https://arxiv.org/abs/2612.02048) and [Z. Feng](https://arxiv.org/abs/2501.17378). We replace the Markov bridges by random finite dependencies. The dependencies can cross a cut at unbounded distances. Both uses of stopping times therefore require estimates that are uniform in the crossing level.

## Statement

Let $(D_i)_{i\in\mathbb Z}$ be stationary on a finite alphabet with full support on a mixing one-step subshift of finite type. Assume the shift under this law is totally ergodic. Suppose the conditional probability of $D_i=a$ given the infinite future $x=(D_{i+1},D_{i+2},\ldots)$ has a version $g(a,x)$ positive on allowed continuations, zero otherwise, with
$$
 v_r:=\sup_{a,x_1^r=y_1^r}|g(a,x)-g(a,y)|,\qquad \sum_{r\ge1}v_r<\infty.
$$
This includes Gibbs laws of Hölder potentials on mixing shifts of finite type, recoding by higher blocks if needed. Indeed by the Ruelle–Perron–Frobenius theorem a one-sided Hölder potential $\varphi$ has a positive Hölder eigenfunction $u$ with eigenvalue $\lambda$, and the normalized predecessor law is $e^{\varphi(ax)}u(ax)/(\lambda u(x))$ on allowed transitions. The corresponding Gibbs measure is mixing. See [Bruin's thermodynamic formalism notes](https://www.mat.univie.ac.at/~bruin/TF.pdf). We only use the explicitly stated probabilistic assumptions.

For diagonal affine contractions $\phi_a$ of $\mathbb R^p$ with nonzero diagonal entries, let $\chi_j$ be the means of the negative log absolute coordinate ratios. Assume $\chi_1<\cdots<\chi_p$. Let $X$ be the coded point starting at time zero. For a coordinate subset $S$, write
$$
 h(S)=\lim_{n\to\infty}\frac{H((\phi_{D_0}\cdots\phi_{D_{n-1}})_S)}n,\quad
 c(S)=\sum_{j\in S}\chi_j,\qquad
 e(S)=\min_{T\subseteq S}(h(T)+c(S\setminus T)).
$$
Here the whole coordinate map is recorded and identical maps are merged under their actual probabilities. The entropy limit exists by subadditivity.

**Theorem.** The law of $X$ is exact dimensional and
$$
 I(D_0;\pi_S X\mid D_{i<0})=e(S),\qquad
 \dim_H\mathcal L(X)=\sum_{j=1}^p\frac{e([j])-e([j-1])}{\chi_j}.
$$
No separation is assumed.

## 1. Raw suffixes and projection information

There is a constant $K$ such that at any fixed cut the joint law of the two raw halves is bounded above by $K$ times the product of their marginals. This remains true on adding independent uniform seeds, one per site. Indeed conditional probabilities of any fixed preceding word given two compatible futures have bounded ratio, by multiplying $g$ backwards, using its positive minimum on allowed pairs and summable log variations. The compatible futures have probability uniformly bounded below by the minimum positive one-symbol mass, since compatibility depends only on the first symbol. Averaging proves the assertion on cylinders, hence on the full product sigma field. In particular the mutual information across a cut is bounded by $\log K$.

Write $f(S)=I(D_0;\pi_S X\mid D_{i<0})$. This equals the projection entropy in [Feng–Hu, Theorem 2.11](https://arxiv.org/abs/1002.2036). Indeed write $X_i$ for the coded point at time $i$, suppressing projection, and $P$ for the past. By stationarity,
$$
 I(P;X_0)=I(P,D_0;X_1)=I(D_0;X_1)+I(P;X_0\mid D_0),
$$
since the first map is invertible given its label. All terms are finite, so the chain rule gives $f=I(D_0;X_0)-I(D_0;X_1)$. The dimension formula with $f$ follows.

In M §2 one still has $F_{v_{n,S}}(\pi_S X)/n\to f(S)$, where $F$ is Gaussian resolution information and $v_{n,j}=2^{-n\chi_j}$. Reveal the entire past first at cost at most $\log K$. Reveal the next $n$ labels, with residual information $o(n)$ by bounded support and the grid estimate, since the centered log ratio sums are $o(n)$ in $L^1$ by ergodicity. Each contribution after inverting the known prefix is bounded in expectation by $f(S)$. Through $(1-\epsilon)n$ labels the rescaled noise tends to zero uniformly in probability, by the ergodic theorem and positivity of increments. For a lower bound compare on the good event to fixed noise $\rho$ in every coordinate, using degradation conditionally on the entire past at the respective step. The exceptional cost is bounded by log alphabet size times its probability. The fixed-noise contribution averaged over pasts converges to $f(S)$ as $\rho\downarrow0$ by bounded convergence and the vanishing-noise argument of M §2. Let $\epsilon\downarrow0$. Revealing just the projected word map also leaves residual $o(n)$, so the same upper bounds $f\le e$ hold.

## 2. Finite dependencies with a small boundary record

For a site with present letter $a$ and future $x$ let
$$
 g_r=\inf_{y_1^r=x_1^r}g(a,y),\qquad r\ge1,\qquad g_0=0.
$$
Telescope only at positive dyadic lengths $r=1,2,4,\ldots$, setting $w_1=g_1$ and $w_r=g_r-g_{r/2}$ for $r\ge2$. Given the raw labels choose independent lengths $L_i$ with masses $w_r/g$ evaluated at that site.

Here is an exact sampler using independent seeds per site. Let $v_r$ be the variation in the statement, $M_1=1$ and $M_r=v_{r/2}$ at larger dyadic lengths. Then $0\le w_r\le M_r$ and $\sum r M_r<\infty$ by monotonicity and summability of the variations. At each site propose lengths independently with probabilities proportional to $M_r$, accepting each proposal with probability $w_r/M_r$ using an independent uniform auxiliary number. Stop at the first acceptance. This gives the required law. A proposal of length one with auxiliary number below the minimum of $g$ on allowed transitions always succeeds. Let $R_i$ be the largest proposed length up to and including the first such guaranteed success, continuing the proposal stream even if the actual sampler stopped sooner. The envelopes are iid, depend only on the seeds and have finite mean by the geometric waiting time and finite mean proposal length. Moreover $L_i\le R_i$, and the result of the sampler only requires the present label and at most $R_i$ labels to its right.

Split into blocks of $B$ labels. At every boundary $jB$ temporarily record all intervals $[i,i+L_i]$ with $i<jB\le i+L_i$, including their offsets, lengths and all letters on each interval. This is a finite record almost surely by finite mean of the envelope. The actual environment symbol of a block consists only of its product matrix and, within this block, the following data. Indicate the starts whose interval leaves the block and pin the letters at every site covered by an interval crossing either adjacent boundary. Use a blank elsewhere. This finite alphabet has entropy $b=o(B)$. Indeed the covered part is contained in a prefix and suffix. The expected lengths of these strips are $o(B)$ since each is bounded by $B$ and also by a stationary finite boundary overhang, using truncated expectations and dominated convergence. Specifying their lengths costs $O(\log(B+1))$ bits, with bounded cost per covered site for the pins and flags. The matrix also costs $O(\log(B+1))$ since it depends only on letter counts. The environment is ergodic for the block shift as a factor of the raw process with independent seeds.

Given this environment, block words are independent and each conditional law depends only on its own symbol. Here are details. For a finite stretch of complete blocks condition on the infinite future beyond its right end. The joint probabilities of the letters and specified lengths inside are products of $w_{L_i}$ by the backward chain rule. At a start within a block with $s$ steps to the next boundary, summing over lengths $<s$ gives $g_{r(s)}$, internal to the block, where $r(s)$ is the largest dyadic length below $s$ or zero if none. For a crossing start the factor is fixed by its record. Record consistency only pins letters individually, apart from imposing each block's own matrix. This also holds when first extending the stretch an arbitrary integer number of blocks to the left, so all recorded starts under consideration are included.

To pass to the infinite past one may use truncated records that ignore starts before the left endpoint. For every finite collection of boundary records, the truncated records agree with the true ones eventually almost surely by the summable envelope tails. Against any bounded cylinder test on the temporary boundary records and local matrices, including records adjacent to the resampled blocks, the product identity for the conditional block laws therefore passes by bounded convergence. The local law is just the normalized product of the internal factors at unflagged sites with the record pins and the matrix constraint. It thus depends only on the actual compressed symbol. This proves the assertion for any finite collection, and also when conditioning only on environment symbols starting at block zero, by the tower property.

Consequently all conditional convolution identities of M §3 hold. In particular its formula (1) and $L^1$ limit use only stationarity, ergodicity, finite per-block translation support and conditional independence. The comparison $Bf(S)-b\le\bar g_S\le Bf(S)$ follows exactly there with all scale replacement and residual costs $o(t)$ for $t$ blocks. Indeed the first $t$ conditional block laws depend only on the first $t$ symbols, so further environment information is independent of their words given these symbols. The same observation proves M §6's lower bound on the expected entropy of the partial translation.

## 3. Domination at a crossing, including backward windows

We prove M (2) for every nonnegative measurable function $W$ of the one-sided environment. A projected crossing $\tau$ at fixed positive level is defined using the raw matrix walk $C_{i,j}$ of M. We suppress $j$. For every integer $l\ge0$ we need
$$
 \mathbb E[1_{\tau\ge l} W(T^{\tau-l}\omega)]\le K_B\mathbb E W,
$$
with a constant independent of $l$ and level. Conditioning directly on the environment prefix would not give a finite-state comparison.

For each candidate $i=\tau-l\ge0$ let $s$ be the maximum of 1 and the distances $d\ge1$ for which $R_{iB-d}\ge d$. This maximum is finite almost surely. The event that the maximum equals $s$ consists of the local condition $R_{iB-s}\ge s$ and the event of no earlier envelope reaching $iB$. The latter depends only on older seeds. For every $s$ of positive probability its probability is bounded below by a common $\delta>0$, since these probabilities increase to one. On the event in question the environment from $i$ onwards is computed by ignoring starts before $iB-s$. This truncated version is measurable on the raw suffix from $iB-s$.

First consider $iB\ge s$. Drop the no-earlier-envelope restriction **using the truncated version** of $W$. Split the raw law at $iB-s$ using Section 1. For a fixed replacement suffix and a single independent raw prefix walk, sum over $i$ with this same $s$. The event $\tau=i+l$ requires the prefix log contraction through $iB-s$ to lie in an interval of length bounded by the maximum log contraction per block. Indeed the remainder of the walk through $(i+l)B$, of length $s+lB$, is fixed by the replacement suffix, and the overshoot is bounded. The prefix totals are separated by at least the minimum block log contraction. Thus at most a constant number of these $i$ contribute. Integrate over the replacement suffix. The expectation of the truncated $W$ times the local condition is at most $\delta^{-1}$ times the expectation of the actual $W$ on the event of maximum $s$, because the omitted condition uses independent earlier seeds. These latter events partition the law at a stationary cut, so summing costs only a constant.

If $iB<s$, the total through $(i+l)B$ is read entirely from the same replacement suffix aligned at $iB-s$. Its right endpoint is fixed there and its left endpoint moves in steps of $B$ as $i$ varies. The same overshoot count applies without decoupling. This proves (2). It gives (3), (4) and all shifted crossing estimates in M §§4–5, whose remaining arguments only use ergodicity, convolution and (1).

## 4. Removing the bias in pair selection

The other use of domination, in M §7, conditions on a long fixed prefix. We give the replacement in detail. Use M's block constants $a,A$, the gap $D=B\delta_{\rm gap}$, the conditional partial translation law $\theta_n$, the weights $W_r$ of (8) and $r_n=\lceil\gamma n\rceil$ with $\gamma>1$. Use the same definition of good time in §5, also defining **strictly good** by halving all positive error tolerances in (3) and (4). Its failure probability at a crossing and any fixed bounded shifts backwards, restricted to eligible times, is still $o_m(1)$ by Section 3.

Fix a buffer of $H$ whole blocks. All environment symbols through block $n-1$ can be simulated from the raw past strictly before $(n+H)B$ with probability of any error at most $\varepsilon_H\to0$, uniformly in $n$. Complete the labels by a fixed admissible continuation depending only on the last letter. Recompute marks at all starts $i<nB$. Any discrepancy requires some $i<nB$ with $R_i\ge (n+H)B-i$. Its probability is at most the tail sum of envelope probabilities starting at $HB+1$, tending to zero by finite mean. Recovered prefix records determine a proxy for $\theta_n$ and hence for every weight. If any required law is undefined on a simulated symbol, use a point mass. The scale walk through $n$ is exact.

In the opposite direction start at block $n+2H$, ignoring all interval starts before $(n+H)B$. The entire environment from $n+2H$ onwards then depends only on the raw future from $(n+H)B$. It agrees with the actual one except on an event of probability at most $\varepsilon'_H\to0$ uniformly, by summing envelope tails. This statement holds also under an independent stationary draw for that future, coupled to a full stationary process.

Here is why deleting $2H$ initial symbols of the suffix is harmless. For a candidate $l\ge r_n$ and $q=l-n$, all windows of size $m$ in the goodness test start beyond $2H$ for sufficiently large $n$ with $H,m$ fixed. For the suffix beginning at $n$, each $F_t$ with $t\ge2H$ differs from the corresponding $F_{t-2H}$ in the shortened suffix by between zero and $2H\log Q_0$, where $Q_0$ bounds the block translation support size. Condition on the first $2H$ independent translations and invert their scales to get the shorter term. The difference is the information about these translations. Therefore strict goodness at $q-2H$ in the shortened suffix implies goodness at $q$ in the original suffix for $m$ large compared with $H$. Window scale differences and the $F_m^S$ tests agree exactly.

For each coordinate and integer $r$, the number of $l$ with $\lceil C_{l,j}\rceil=r$ is bounded by a constant depending only on $a$. By (8) the sum of the weights over $r$ for each coordinate is at most $C n\log Q_0$ both before and after simulation. Thus on the union of simulation errors we can charge at most $O((\varepsilon_H+\varepsilon'_H)n)$ in expectation, without any independence. On its complement use the simulated prefix weights and charge failures to the shortened, truncated suffix. Split at $(n+H)B$ by the raw comparison of Section 1. Now fix the prefix and $r$. The amount $C_{n+H,j}-C_{n,j}$ is fixed by the prefix, and $C_{n+2H,j}-C_{n+H,j}$ lies between zero and $HA$. Therefore for any eligible $l$ in this bin, $l-(n+2H)$ is within a bounded number of steps **before or at** the shortened suffix crossing of $r-C_{n,j}$. This level is positive for large $n$ and the number of steps is bounded in terms of $H,a,A$ only. Replace the truncated suffix by a full stationary one, losing at most $\varepsilon'_H$ in probability. Section 3 gives an additional $o_{m\to\infty;H}(1)$ for failure of strict goodness. Integrate and sum by (8). The total expected discarded pair mass is at most
$$
 O\big((\varepsilon_H+\varepsilon'_H)n\big)+o_{m\to\infty;H}(1)n,
$$
with constants in the first term independent of $H$, since the number of eligible times in the bin itself is uniformly bounded. Choose $H$, then $m$, then $n$ large to retain half the linear mass of M (7). This proves the required substitute for M §7.

## 5. Completion

Apply M §§3–8 with these replacements. More explicitly, if all $h(S)\ge c(S)$, induct on the number of coordinates. A positive full-set gap after saturation of proper projections allows $B$ with $b<B\delta_{\rm gap}/10$. The estimates above supply M (1)–(4). The deterministic visible-pair argument in M §5 then gives a fixed positive gain for good crossings. M §6 uses the finite support and independent conditional translations to get (7), Section 4 here retains half that mass, and M §8 sums the gains on disjoint intervals, contradicting the bounded information decrease. This proves full saturation, including the induction base with the empty proper projection.

Finally the padding argument in M §9 applies. Any fixed nonoverlapping block process is still totally ergodic. Its predecessor probabilities are products of the old predecessor probabilities, positive on allowed block transitions with variations bounded by $u v_{ur}$ at block distance $r$ for fixed block size $u$. Adjoining finitely many independent finite-valued digits per block preserves these properties on the support. Thus saturation applies to all padded systems. The entropy of the added series at the indicated deterministic resolution uses the $o(n)$ residual estimate of Section 1. M §9 gives $f([p])\ge e([p])$ by letting the padding block size tend to infinity. Apply this to each coordinate subsystem and combine with Section 1. This proves the theorem.
