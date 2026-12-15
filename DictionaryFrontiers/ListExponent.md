# Guessing a seed after deletions and adaptive questions

How many random bits does a constant-time dictionary need when the input selector sees a random subsequence of its seed and can then ask arbitrary yes-or-no questions about it? The answer depends on the probability of putting the seed on a list of exponential size. We give a finite-block formula for that probability's exponent and an exact threshold for the seed length. All logarithms are binary.

## 1. An observation followed by a conversation

Let $X$ be a finite seed and $Y$ any finite observation. Write

$$
V_j(X\mid Y)=\sum_y\max_{|A|\le j}\Pr(X\in A,Y=y).
$$

This is the optimal probability that a list chosen after seeing $Y$ contains the seed. Lists larger than the alphabet are allowed.

**Lemma 1.** After observing $Y$, asking at most $t$ adaptive binary questions about $X$ and then submitting a list of size at most $j$ gives optimal success probability exactly $V_{2^t j}(X\mid Y)$.

**Proof.** Fix the questioner's independent coins. For any given observation, the union of the leaf lists has size at most $2^t j$. Conversely, partition an optimal larger list for each observation into at most $2^t$ groups of size at most $j$. Ask for the bits of the seed's group index, assigning a default index to seeds outside the list. Return the indicated group. $\square$

We use the model of [Randomness observed through a channel](Information.md). A dictionary uses $O(N)$ cells of $2\lceil\log N\rceil$ bits and a seed from an alphabet of size at most $N^b$ for fixed $b$. After initialization it is deterministic. Nonuniform computation is free. A legal input has at most $2N$ operations and at most $N$ keys at once. A failure is a wrong answer, a reported failure or a violation of the probe deadline. The selector sees $Y$ and can interleave the $t$ questions with operations. Its only other feedback before failure consists of correct membership answers.

**Theorem 2.** Let $D_t$ be the largest probability of any failure on the selected input. For any fixed deadline $d\ge1$ and space constant, all dictionaries obey, for sufficiently large $N$,

$$
D_t\ge V_{2^t k_d}(X\mid Y),\qquad
k_d=\lfloor c_d N^{\gamma_d}\rfloor,\qquad
\gamma_d=20/160^{2^d},
$$

for a positive constant $c_d$. For every fixed $\eta>0$ there is a constant-deadline dictionary satisfying

$$
D_t\le V_{2^t\lceil N^\eta\rceil}(X\mid Y)
$$

simultaneously for all joint laws on the given seed alphabet and any finite observation alphabet, and all $t$.

**Proof.** The proof of Theorem A in the companion gives two facts. Any $k_d$ seed labels can be defeated on a common input. Conversely there is one dictionary for which every fixed input defeats fewer than $\lceil N^\eta\rceil$ labels. For the lower bound use Lemma 1 and attack the returned group. For the upper bound fix the selector's coins and an observation. Each transcript padded to $t$ bits determines a reference input by supplying truthful membership answers, stopping before an illegal operation on any impossible branch. Up to and including the first failing operation the actual input follows one of these reference inputs. The union of their bad sets has size at most $2^t\lceil N^\eta\rceil$. Average its mass over observations and coins. $\square$

Consequently a family of joint laws admits a common constant deadline and failure at most $\delta_N$ eventually exactly when, for some fixed $\eta>0$, all its laws satisfy $V_{2^t\lceil N^\eta\rceil}\le\delta_N$ eventually. Necessity uses any $0<\eta<\gamma_d$.

## 2. A finite-block formula for the deletion channel

Let $X_m$ be a uniform binary word of length $m$. Each bit survives independently with probability $0<p<1$. The output $Y_m$ consists of the survivors in order, with no position information. Denote their joint law by $P_m$. If $E(x,y)$ counts embeddings of $y$ in $x$ as a subsequence, then

$$
P_m(x,y)=2^{-m}p^{|y|}(1-p)^{m-|y|} E(x,y).
$$

For $R\ge0$ consider lists of size $\lfloor 2^{mR}\rfloor$. For any joint law $Q$ supported on the support of $P_m$, let $D(Q\Vert P_m)$ be relative entropy in bits and $H_Q(X\mid Y)$ conditional entropy in bits. Put

$$
I_m(R)=\min_Q\left[D(Q\Vert P_m)+\big(H_Q(X\mid Y)-mR\big)_+\right],
\qquad z_+=\max(z,0).
$$

**Theorem 3.** The limit

$$
\lambda_p(R)=\lim_{n\to\infty}
-\frac1n\log V_{\lfloor 2^{nR}\rfloor}(X_n\mid Y_n)
$$

exists and for every $m\ge1$ satisfies

$$
\frac{I_m(R)}m\le\lambda_p(R)\le\frac{I_m(R)+\log(m+1)}m .
$$

The gap bound holds uniformly over all list rates. In particular $\lambda_p(0)$ is the single-guess exponent of Theorem C in the companion.

**Proof.** First reveal the output boundaries between $\ell$ consecutive blocks of $m$ input bits. This gives $\ell$ independent pairs with law $P_m$. Classify pair sequences by their empirical joint distribution $Q$. For fixed $m$ there are at most $(\ell+1)^{|\operatorname{supp}P_m|}$ such types. A type has probability

$$
2^{-\ell D(Q\Vert P_m)+O_m(\log(\ell+1))}.
$$

For each fixed output sequence of marginal type $Q_Y$, the number of input sequences forming this type is

$$
\prod_y\frac{(\ell Q_Y(y))!}{\prod_x(\ell Q(x,y))!}
=2^{\ell H_Q(X\mid Y)+O_m(\log(\ell+1))}.
$$

The first estimate follows by multiplying the joint multinomial coefficient by the common probability $\prod_{x,y}P_m(x,y)^{\ell Q(x,y)}$ of a sequence of this type. Both estimates use the factorial estimate $\log k!=k\log k-k\log e+O(\log(k+1))$ for $k\ge1$, with zero counts contributing a factor of one.

The inputs in each displayed class are equiprobable given the output and type. A list of size $\lfloor2^{\ell mR}\rfloor$ can capture at most the smaller of one and the ratio of the list size to the class size. A list targeting just one type attains that fraction for every output of the matching marginal type. Thus summing the upper bounds over types and taking the best single type for a lower bound agree up to polynomial factors in $\ell$. The exponent per block tends to $I_m(R)$ because types approximate every law on the finite support and the objective is continuous there.

Now hide the boundaries. Revealing them could only improve success. Conversely one may independently guess each block's survivor count uniformly from $0,\ldots,m$ and then run the revealed-boundary decoder. If the guesses are inconsistent, use an arbitrary list. All guesses are correct with probability $(m+1)^{-\ell}$ conditional on the true input and deletion pattern. The best deterministic decoder does at least as well as this randomized one.

For general $n=\ell m+s$ with $0\le s<m$, revealing the last $s$ input bits and their separate output leaves the independent full-block problem with list size $\lfloor2^{nR}\rfloor$. This increases the previous list size by a factor at most $2^{sR+1}$. Multiplying a list size by a bounded factor increases success by at most its rounded-up factor, by partitioning the larger list. For a lower bound guess all $\ell$ survivor counts as before. The remaining output is the suffix on a correct guess. Append one uniformly guessed $s$-bit suffix to every candidate from the full blocks, losing only a factor $2^s$. These factors are bounded for fixed $m,R$.

The lower and upper limits of the negative normalized logarithm therefore both lie in the displayed interval for every $m$. Its width tends to zero. $\square$

## 3. Shape and endpoints of the exponent

**Proposition 4.** The function $\lambda_p$ is nonnegative, convex, nonincreasing and $1$-Lipschitz. It is strictly decreasing up to its first zero, which occurs at

$$
R_0=\lim_{m\to\infty}\frac{H(X_m\mid Y_m)}m .
$$

**Proof.** The objective defining $I_m(R)$ is the maximum of $D(Q\Vert P_m)$ and

$$
D(Q_Y\Vert (P_m)_Y)-\mathbb E_Q\log P_m(X\mid Y)-mR .
$$

Both are jointly convex in $(Q,R)$. Minimizing over the convex support simplex preserves convexity in $R$, by mixing minimizers. After division by $m$ the objective is nonincreasing and $1$-Lipschitz in $R$ uniformly in $Q$. These properties pass to the minimum and the limit. A positive flat interval is impossible by convexity since lists of rate one always succeed.

Conditional entropy is superadditive in block length because revealing the split can only reduce it and the separated pairs are independent. Hence the entropy rate exists and equals the supremum of the normalized entropies. By compactness and the equality condition for relative entropy, $I_m(R)=0$ exactly when $mR\ge H(X_m\mid Y_m)$. Below the supremum some block gives a strictly positive lower bound in Theorem 3. At or above it all the upper bounds tend to zero. $\square$

**Proposition 5.** With $B=\lceil48/p\rceil$,

$$
1-\log(1+p)<\lambda_p(0)
\le 1-\frac{\log(3/2)}{3B}<1.
$$

In particular $1-\lambda_p(0)=\Theta(p)$ as $p$ tends to zero.

**Proof.** Revealing the deletion mask gives single-guess probability $((1+p)/2)^m$ by guessing the missing bits. Hiding the mask gives a strict loss at length three. For output $01$, no word can realize that output on every possible pair of surviving positions. Revealing splits into independent triples therefore proves the strict lower bound.

For the upper bound use $h$ consecutive blocks, each independently chosen from the two words $0^B1^{2B}$ and $0^{2B}1^B$. Decode by reading the alternating runs in order, requiring positive counts and separating short from long at $3Bp/2$ survivors. A short run is good if its survivor count differs from $Bp$ by less than $Bp/2$, and a long run is good if its count differs from $2Bp$ by less than $Bp/2$. Chebyshev's inequality bounds the probability of a bad run in one block by $4/(Bp)+8/(Bp)\le1/4$. If all runs are good no boundary disappears and decoding is exact. Each of the $2^h$ words is thus decoded correctly with probability at least $(3/4)^h$. Under the original uniform input their contribution alone gives guessing probability at least $2^{-3Bh}(3/2)^h$. Take the exponent along these lengths. $\square$

## 4. Exact seed coefficient with both forms of information

**Theorem 6.** Let $c>0$, $u\ge0$ and $t=\lfloor u\log N\rfloor$. The selector first sees the deletion output of the uniform seed, then has $t$ binary questions as in Theorem 2. For failure at most $N^{-c}$ the infimum seed coefficient over constant deadlines is the unique positive solution $\alpha(u)$ of

$$
\alpha(u)\,\lambda_p\!\left(\frac{u}{\alpha(u)}\right)=c .
$$

Every coefficient strictly above it is achievable. Every fixed deadline $d$ requires

$$
\liminf_{N\to\infty}\frac{r_N}{\log N}\ge\alpha(u+\gamma_d)>\alpha(u)
$$

for seed lengths $r_N$ meeting the target. In particular the infimum is never attained by one constant deadline.

**Proof.** For $v\ge0$ the function $a\mapsto a\lambda_p(v/a)$ is continuous for $a>0$, tends to zero as $a$ decreases to zero and grows without bound as $a$ increases to infinity by Proposition 5. It is strictly increasing wherever positive by nonnegativity and monotonicity of $\lambda_p$. The root at height $c$ is unique and increases strictly with $v$ by Proposition 4.

If $r_N/\log N\to a>0$ and the logarithm of the list size divided by $\log N$ tends to $v$, the negative logarithm of optimal list success divided by $\log N$ tends to $a\lambda_p(v/a)$. This follows by bounding the rate between fixed rates approaching $v/a$ and using continuity, with zero as the lower endpoint if necessary.

For $a>\alpha(u)$ choose $\eta>0$ small enough that $a\lambda_p((u+\eta)/a)>c$. Use $r_N=\lceil a\log N\rceil$ and the upper bound of Theorem 2. Conversely a subsequence approaching the lower limit of $r_N/\log N$ must have positive limiting coefficient, since a single blind guess already succeeds with probability $2^{-r_N}$. The lower bound of Theorem 2 on this subsequence forces $a\lambda_p((u+\gamma_d)/a)\ge c$. This gives the claimed gap. $\square$
