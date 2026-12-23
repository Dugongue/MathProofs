# The least entropy compatible with exact observations

A stationary sequence can have entropy exactly one half bit per site, have full support, be mixing of all orders, and give independent fair bits on the even sites. For any fixed $k$ we can even require mutual independence at every choice of $k$ distinct times. We determine the minimum rate for a general class of observation families, including aperiodic ones of positive density and observations of interacting fields.

Two effects matter. The observed sets themselves may carry information through their possible shapes. They may also synchronize with a factor of the source. We give examples separating these effects and a finite-volume formula for the infimum for arbitrary observation sets with an iid source.

## 1. Results

Let $G$ be an infinite countable amenable group. All alphabets are finite, entropy is in bits, and stationarity means invariance under left translations. Take a nonempty family of subsets of $G$. Identify a set with its indicator and let $M$ be the closure of all left translates of the family in $\{0,1\}^G$. We call its members masks. Given a stationary source $X$, a stationary **match** $Y$ must satisfy

$$
\mathcal L(Y|_S)=\mathcal L(X|_S)\qquad(S\in M).
$$

This is equivalent to requiring equality on the original family, by stationarity and finite restrictions. In particular the laws agree on entire infinite sets.

For finite nonempty $F$ put

$$
P(F)=|\{F\cap S:S\in M\}|,\qquad
R(F)=\max_{S\in M} H(X|_{F\cap S}),\qquad
R=\inf_F R(F)/|F|.
$$

Here $H(X|_T)$ means the joint entropy on $T$. Write $\delta=\inf_F\max_{S\in M}|F\cap S|/|F|$. The mask space has **zero topological entropy** if $\inf_F |F|^{-1}\log P(F)=0$. Each infimum is the corresponding limit on every right Følner sequence, as shown below.

**Theorem 1.** Suppose $M$ has zero topological entropy. Let $X$ be a local observation of a stationary ergodic finite-range Markov random field $Z$. Assume that every invariant joining of $Z$ with a random mask supported on $M$ is a product. Then the minimum entropy rate of a match is $R$. Every rate in $[R,h(X)]$ is attained with the following simultaneous properties.

* The support is exactly that of $X$.
* The match is ergodic and inherits mixing of all orders if $Z$ has it.
* For every $r$ one local observation of $Z$ augmented by finitely many independent iid layers agrees with the match on **every** set of at most $r$ sites, with no restriction on their diameters.

One may additionally require agreement with $X$ itself on all sets of at most any one fixed size. A local observation here has the form $X_g=f((Z_{gu})_{u\in K})$ for a finite window $K$. A finite-range Markov random field has a finite symmetric neighborhood $D_0$ containing the identity $e$ such that the conditional law inside any finite $C$ given the exterior depends only on $CD_0\setminus C$.

**Corollary.** For an iid source of marginal law $p$ the entire attainable interval is

$$
[\delta H(p), H(p)].
$$

Every rate admits all the conclusions of Theorem 1. More generally the theorem applies to any local observation of iid labels. In both cases, for every $r$ there is a finite $D_r$ such that any two sets $A,B$ with $|A|+|B|\le r$ and $AD_r\cap B=\varnothing$ give independent vectors.

Indeed the joining hypothesis for iid labels is proved in Section 2. For the iid source, $R(F)=H(p)\max_S |F\cap S|$, and every single-site marginal of the constructed matches can be fixed to $p$. If $M$ contains a nonempty mask, the single-site law is forced and $H(p)$ is the upper bound. If $M$ consists only of the empty mask, the interval assertion is understood among matches with this prescribed single-site law. The independence property follows by taking $D_r=K_rK_r^{-1}$ for the window $K_r$ in the third conclusion.

For instance, on the integers take all masks with indicators

$$
s_n=\lfloor (n+1)\alpha+t\rfloor-\lfloor n\alpha+t\rfloor,\qquad 0\le t<1,
$$

at a fixed $\alpha\in[0,1]$. On an interval of length $n$ there are at most $n+2$ patterns by the breakpoints in $t$, and the sum differs from $n\alpha$ by at most one. Thus the minimum is $\alpha H(p)$ for every real $\alpha$. The choice $\alpha=1/2$ gives the opening example.

**Theorem 2.** For an arbitrary $M$ and iid marginal $p$, let $d(F)$ be the minimum joint entropy of a law on $F$ whose restriction to each $F\cap S$, $S\in M$, is the product of copies of $p$. For any right Følner sequence $(E_n)$,

$$
\inf_{\text{stationary matches }Y}h(Y)
=\lim_n d(E_n)/|E_n|.
$$

The infimum is unchanged if one requires a local observation of iid labels with support $(\operatorname{supp}p)^G$. Every strictly larger rate up to $H(p)$ is attained in this class. The endpoint statement for zero-entropy masks in Theorem 1 requires a separate limiting construction.

## 2. Entropy and joinings

A right Følner sequence satisfies $|E_n u\triangle E_n|/|E_n|\to0$ for each $u\in G$. Cover a finite set $E$ by $E\cap gF$ for $g\in EF^{-1}$. Each site is covered exactly $|F|$ times. Shearer's inequality follows by expanding joint entropies in one common order and using that conditioning reduces entropy. It also holds conditionally. For a stationary field $V$ this gives

$$
|F|H(V|_E)\le |EF^{-1}|H(V|_F).
$$

Hence its normalized entropies converge to their infimum. The same argument applies to $R(E)$ by restricting the cover to a maximizing trace, and to $\log P(E)$ by taking a uniform random trace on $E$. Counting sites gives the assertion for $\delta$. In particular every match has $h(Y)\ge R$. See also [Downarowicz, Frej and Romagnoli](https://arxiv.org/abs/1502.07459).

The joining hypothesis is stable under adding independent finite-valued iid layers. Indeed, in an invariant joining of $(Z,U)$ with a random mask $S$, where $U$ is iid and independent of $Z$, one has

$$
H(U|_E\mid Z|_E,S|_E)\ge |E|H(U_e)-\log P(E).
$$

Conditional Shearer gives the upper bound $|EF^{-1}|H(U|_F\mid Z|_F,S|_F)/|F|$ for the left side. Passing along a right Følner sequence proves independence of $U|_F$ from $(Z|_F,S|_F)$ for every $F$. Thus $U$ is independent of the entire pair. Taking $Z$ constant proves disjointness for iid fields. Another sufficient condition for the joining hypothesis is completely positive entropy of $Z$, by the disjointness theorem of [Glasner, Thouvenot and Weiss](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/abs/entropy-theory-without-a-past/698ECBB4D5E954E2EF94A4CCD0543367).

The product of an ergodic field with independent iid layers is ergodic. For example, in correlations of product cylinder functions the iid factors separate outside finitely many translates, and the mean ergodic criterion on a two-sided Følner sequence gives the assertion by approximation. The same cylinder argument preserves mixing of all orders.


## 3. A simultaneous bound on typical words

Let $V$ be any stationary match obtained as a local observation of $W$, where $W$ is $Z$ with finitely many independent iid layers. The next estimate is the step needed at positive density. It applies anew after each reduction of entropy.

**Lemma.** Given $\epsilon>0$, for every sufficiently invariant finite $C$, $m=|C|$, there is a set $\mathcal A_C$ of words on $C$ with

$$
\Pr(V|_C\in\mathcal A_C)\ge 1-\epsilon,\quad
P(C)\le 2^{\epsilon m},\quad
|\{v|_{C\cap S}:v\in\mathcal A_C\}|\le 2^{(R+3\epsilon)m}\quad(S\in M).
$$

Sufficient invariance means $|CD\setminus C|\le\eta |C|$ for some fixed finite symmetric $D$ containing $e$ and some $\eta>0$. To establish such a statement it suffices to prove it eventually along every right Følner sequence, by exhausting $G$ with the sets $D$ and taking $\eta$ to zero. We may also require $m$ as large as desired since $m(1+\eta)\ge |D|$.

**Proof.** Fix $F$ containing $e$ with $R(F)/|F|\le R+\epsilon$. For a configuration $v$ and mask $S$, use the nonnegative score

$$
\phi(v,S)=-|F|^{-1}\log \Pr(X|_{F\cap S}=v|_{F\cap S}).
$$

Define the score as zero on impossible patterns to obtain a bounded continuous function. We shall exclude impossible patterns when counting. For fixed $S$, its mean under $V$ is at most $R+\epsilon$.

For $C$ along a right Følner sequence, with probability tending to one,

$$
\max_{S\in M}\frac{1}{|C|}\sum_{g\in C}
\phi(g^{-1}V,g^{-1}S)\le R+2\epsilon .
$$

Otherwise pass to a subsequence on which the exceptional probabilities are at least $\rho>0$. Condition on the exceptional event and choose a maximizing mask, measurably by fixing one representative of each trace on $CF$. Average the joint law of $(W,S)$ under $g^{-1}$ over $g\in C$. Compactness gives a weak limit along a further subsequence. It is invariant by right Følner invariance. Its $W$ marginal is dominated by $\rho^{-1}\mathcal L(W)$ and hence equals $\mathcal L(W)$ by ergodicity. The limit is a product by Section 2. Integrating the score, composed with the local map from $W$ to $V$, contradicts its product mean bound.

Let $I=\{g\in C:gF\subset C\}$. Take as $\mathcal A_C$ the words in the support of $V|_C$ for which the score sum over $I$ is at most $(R+2\epsilon)m$ for every mask. This set has the asserted high probability. Fix a mask and give the distinct projected words on $C\cap S$ the uniform law. Apply Shearer to the traces of $gF$ for $g\in I$, adding singleton observations for each missing incidence to make a $|F|$-fold cover. At most $|F|(m-|I|)$ singletons are needed, by counting missing incidences first on all of $C$. Each window entropy is bounded by its cross entropy against the corresponding prescribed law. Impossible patterns have been excluded by the support requirement. Dividing by $|F|$, the logarithm of the number of projected words is at most

$$
(R+2\epsilon)m+(m-|I|)\log q,
$$

with $q$ the output alphabet size. Since $m-|I|=o(m)$, the word estimate follows. The trace count follows from Section 2. $\square$

## 4. Conditional compression on components

We give the details of the separator construction used in [the zero-density argument](Sparse.md). At positive density it is essential to compress the visible words, since thickening a mask by the observation window can raise its density all the way to one.

Fix a match $V$ as in Section 3, written as a local observation of $W$ on a window $K$ containing $e$. Given $r$ and $\xi>0$, we will construct another such observation of an augmented field, with the same support, all the same mask laws, and the same laws on all sets of size at most $r$, with entropy less than $R+\xi$.

Choose $0<\epsilon<1/4$ small. Choose $D,\eta$ as in Section 3 with $\eta\le 1$, enlarging $D$ to include $D_0,K,K^{-1}$. Call a component good in shape if $b_C=|CD\setminus C|\le\eta |C|$. Require also that for all good shapes of size $m$,

$$
\log m+1\le\epsilon m,\qquad
1+2^{(R+4\epsilon)m}+\sum_{j=0}^{\min(m,r)}\binom mj q^j
\le 2^{(R+5\epsilon)m}.
$$

This is possible by the lower bound on $m$.

**Partition.** Join distinct $x,y$ if $y\in xD$. Fresh iid marks can select locally a set $B$ of probability $\Pr(e\in B)\le\beta$ with all complementary components of bounded size, for any $0<\beta<1/2$. Choose a finite left Følner set $L$ nearly invariant under $D$. Each $x$ selects the site of smallest mark in $xL$. For independent continuous uniform marks, neighbors $x,xu$ disagree with probability $|L\triangle uL|/|L\cup uL|$. Large finite uniform alphabets change this by arbitrarily little, bounding the chance of ties and breaking them by a fixed ordering of $L$ relative to the center. Put $x$ in $B$ if any neighbor disagrees. The union bound gives the desired probability. On each component $C$ outside $B$ the selected site $w$ is constant, so $C\subset wL^{-1}$. Order $L^{-1}$ to choose a root in $C$ relative to $w$. All these operations are local and equivariant.

**Keep a boundary collar.** Freeze the hidden labels on $B$ and on each $L_C=C\cap BK$. The output on $B$ is now fixed, and the output on $C$ uses only labels in $C$ and in $CD\cap B$. Given the partition marks and the frozen labels, the remaining hidden regions $C\setminus L_C$ are conditionally independent. Indeed all their exterior Markov boundaries lie in the frozen sites. Conditioning first on the entire exterior of one region and then iterating on finite lists proves the assertion. The conditional law needed for each region uses only frozen labels in $CD$.

**Resampling.** On a good shape condition further on whether the original output word belongs to $\mathcal A_C$. Use the original conditional law on the exceptional event. On the typical event compress the conditional law of the output word, matching all its marginal laws on traces $C\cap S$ and on subsets of cardinality at most $r$. Take indicators of the projected words as coordinates. For the traces the total number of coordinates is at most $2^{(R+4\epsilon)m}$ by Section 3. Carathéodory's theorem and the choice of $D$ permit a law on at most $2^{(R+5\epsilon)m}$ original conditional words. Keep the original probabilities of the typical and exceptional events. On bad shapes use the original law unchanged.

On each component independently, switch between this replacement law with probability $\lambda$ and the original conditional law with probability $1-\lambda$. There are only finitely many rooted shapes and frozen boundary assignments up to translation. All choices, including the typical sets, may be fixed relative to the root. One fresh finite-valued iid label per root suffices, for instance a tuple of samples from all the finitely many required laws and an independent switch. The resulting field $V_\lambda$ is a local observation of an augmented hidden field. Its law at $\lambda=0$ is the law of $V$. All the required restrictions are unchanged for every $\lambda$, by conditional independence and agreement on each component. For $\lambda<1$ the support is unchanged, since any finite window meets only finitely many components and no new conditional words are introduced.

**Entropy.** In a large right Følner window $E$ record $B\cap E$, the output there and the frozen labels needed for complete components. Use components $C$ with $CD\subset E$. They can be identified from $B\cap E$ by finding components in $E\setminus B$ and checking their $D$-neighborhoods. The remaining sites outside $B$ cost $o(|E|)$ to encode directly, since they lie in a fixed-width boundary layer by the uniform size bound. On complete components,

$$
\sum_C b_C\le |D||B\cap E|,\qquad
\sum_C |L_C|\le |K||B\cap E|.
$$

The collars of complete components are known from $B\cap E$ since $K^{-1}\subset D$. Bad shapes therefore cost at most $|D||B\cap E|\log q/\eta$ bits in raw words. For each good shape at $\lambda=1$ record its root, a typicality bit and the compressed index or raw word as appropriate. Conditional on the partition marks alone, the probability of the exceptional branch is at most $\epsilon$, by independence of the partition and the original field and by averaging the conditional branch probabilities over the frozen labels. The decoder needs only the root, the shape and the frozen labels to interpret the index. The expected entropy cost on good shapes is at most $(R+6\epsilon+\epsilon\log q)|E|$ by the chain rule and support-size bounds.

Writing $s$ for the hidden alphabet size and $H_2$ for binary entropy, this gives

$$
h(V_1)\le R+6\epsilon+\epsilon\log q+H_2(\beta)
+\beta\big[(1+|K|)\log s+(1+|D|/\eta)\log q\big].
$$

Take $\epsilon$ small before fixing $D,\eta$, then take $\beta$ small. The last expression is below $R+\xi$. Coupling two switch probabilities with common uniforms at the roots gives disagreement at a site of probability $\rho\le|\lambda-\lambda'|$. Encoding error indicators and corrected symbols bounds the entropy-rate difference by $H_2(\rho)+\rho\log q$. Thus one can stop before $\lambda=1$ and interpolate to any intermediate rate strictly between the two endpoint rates.


## 5. Attainment

Take $a\in[R,h(X)]$. The upper endpoint uses $X$ itself. Otherwise start with $V_0=X$ and choose successive observations by Section 4 of rate

$$
h(V_{j+1})=(h(V_j)+a)/2.
$$

At step $j$ choose a finite nonempty $E_j$ with $H(V_j|_{E_j})/|E_j|\le h(V_j)+1/(j+1)$. Preserve all restrictions of cardinality at most $r_j$, increasing $r_j$ strictly and taking it at least $|E_j|$ and the initially prescribed order. The hidden fields at finite stages remain products of the original Markov field with iid layers.

Every finite law stabilizes, defining a stationary limit $Y$ with the required support and mask laws. Every finite normalized entropy of $Y$ is at least $a$, while the upper bounds on $E_j$ persist. Hence $h(Y)=a$. Any fixed number of cylinder events at arbitrary translates have the same joint probabilities as at one finite stage, since the sum of the cardinalities of their windows bounds the number of sites involved. This proves the third conclusion, transfers mixing of all orders and transfers the mean ergodic criterion for cylinder functions. Approximation extends the conclusions to arbitrary events. This proves Theorem 1.

## 6. An arbitrary family with an iid source

The finite minimum $d(F)$ exists by compactness. It is increasing by restriction and invariant under left translations. It is subadditive since laws on disjoint sets may be combined independently, and overlaps may first be removed from one set. The Ornstein–Weiss lemma gives a common limit $d_*$ of $d(E_n)/|E_n|$ along right Følner sequences. Apply [Theorem 4.8 here](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/160DB57C9179E50AB0394362378D9689/S014338572400052Xa.pdf#page=17) to $F\mapsto d(F^{-1})$ on the discrete group with counting measure and invert the sequence. Put $d(\varnothing)=0$. Every match has entropy at least $d_*$.

Use the partition of Section 4 with $D,\eta$ chosen so that good shapes satisfy $d(C)\le(d_*+\epsilon)|C|$ and $\log |C|\le\epsilon |C|$. On $B$ and on bad shapes use iid samples of law $p$. Fill good shapes independently with minimizing laws relative to their roots. If the family imposes no constraints, choose constant minimizing words in the support of $p$. Otherwise each site is covered by some mask and has law $p$. Every mask has the required product law conditionally on the partition marks. The entropy bound now records the mask of $B$, raw symbols on $B$ and bad shapes, and a root and a word on each good shape. Given the roots and component shapes the good words have entropies $d(C)$. Thus the entropy rate is at most

$$
d_*+2\epsilon+H_2(\beta)+\beta(1+|D|/\eta)\log q .
$$

As before, independent switches on good components interpolate continuously up to the iid law. Positive probability of the original iid law at each component gives full support on the source alphabet. All the constructions here are local observations of iid labels. This proves Theorem 2.

## 7. Two separations

**The same density can cost much more entropy.** On $\mathbb Z$ take all sets choosing at most two sites per aligned block of length $m\ge4$, and their translates. The finite union of these closed families is closed and has density parameter $2/m$. For any fair-bit match, code the symbols as signs. On $b$ aligned blocks, take all monomials choosing at most one site per block, including the constant. These $(m+1)^b$ signs are orthonormal because the symmetric difference for any two distinct monomials is a nonempty allowed observation. Bessel's inequality applied to the indicator of an atom of probability $u$ gives $(m+1)^b u^2\le u$. Thus

$$
h(Y)\ge \frac{\log(m+1)}m>\frac2m.
$$

In contrast, the translates of one periodic mask consisting of two residue classes modulo $m$ have minimum $2/m$. The ratio is unbounded as $m$ increases. The finite orthogonality argument is related to entropy bounds for limited independence, as in [Gavinsky and Pudlák](https://users.math.cas.cz/~gavinsky/papers/EntKInd.pdf).

**Ergodicity alone does not suffice.** Take a uniformly phased alternating binary sequence on $\mathbb Z$. The symbol at a site consists of the phase bit and a second bit. The second bits are independent fair bits at phase one and zero elsewhere. This is an ergodic finite-range Markov random field. Neighboring phases determine the phase on each interval, and the square of the shift on each fixed phase is a Bernoulli shift. The shift exchanges the two phases.

Use the mask $2\mathbb Z\cup\{1\}$ and its translates and limits. There are at most $2(n+1)$ traces on an interval of length $n$. The entropy of a nonempty trace $T$ is $1+|T|/2$, so $R=1/4$. Yet the neighboring pairs force phase alternation in every match. Each parity class has its entire prescribed law, which determines the conditional distribution of all active bits given the phase, and every other bit is fixed. The match is unique and has rate $1/2$. Here the alternating phase itself joins nontrivially with the two periodic masks in the closure.
