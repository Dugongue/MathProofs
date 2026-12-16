# The exact exponential rate of repeated observation tasks

A player faces $n$ copies of a finite task. The hidden worlds may be chosen arbitrarily, including repeated or correlated choices. The player can adaptively interleave observations on different copies. A hard budget $B$ applies to the entire run. Win if at most $E$ replies are wrong.

The calculation below uses just one copy. It gives an upper bound on the optimal worst-case winning probability and a lower bound within a polynomial factor. In particular it determines the exact exponential rate even for a fully adaptive player. A strategy using only sequential execution with truncation achieves that rate.

## Model and formula

There are $m$ possible worlds, a finite menu of deterministic binary questions at nonnegative integer prices and a finite answer set. Every world has a valid answer. A question addresses one coordinate only. The player has private randomness independent of the inputs. All trees are finite. Let $P_n(B,E)$ be the supremum, over strategies respecting the cost cap on every path, of their worst-case success probability.

For one task discard any query constant on the current possible worlds, following its known branch. This never raises the cost. Every remaining path has length less than $m$. The finite collection of resulting deterministic trees, including constant answers, gives a set of profiles $T$. For a tree $t$ and world $x$ let $c_{tx}$ be the actual path cost and $e_{tx}$ the error bit. It suffices to retain undominated profiles under coordinatewise comparison of both costs and errors. Write $s=|T|$, $K=ms$. Each world still has a profile with zero cost and zero error on that world.

For $0<u,v\le1$ compute the finite matrix game
$$
M(u,v)=\max_{q\in\Delta(T)}\min_x\sum_t q_t u^{c_{tx}}v^{e_{tx}}.
$$
Define
$$
U=\inf_{0<u,v\le1}\frac{M(u,v)^n}{u^Bv^E}.
$$

**Theorem.** For $n\ge1$ and nonnegative caps,
$$
\frac{U}{(n+1)^{s+K}(\mathrm e Kn)^{2K}}
\ \le\ P_n(B,E)\ \le\ U .
$$
Thus $-\log P_n(B,E)$ differs from $-\log U$ by at most $O_{T,m}(\log(n+1))$ uniformly over both caps. For fixed rational per-copy caps $D,F$ along multiples clearing their denominators the rate per copy is exactly
$$
\sup_{a,b\ge0}\{-aD-bF-\log M(\exp(-a),\exp(-b))\}.
$$
Natural logs are used. The bounds are finite since guessing uniformly among the single-task profiles has probability at least $1/s$ of zero cost and zero error in each world.

## Upper bound, including interleavings

For fixed $u,v$, choose a prior on one world under which every deterministic tree has expected discounted payoff at most $M(u,v)$. This is finite minimax. To see the dual directly, the convex hull of the row vectors is disjoint from the open orthant with every entry strictly above $M$. A separating normal must be nonnegative and can be normalized to a probability vector, giving the desired prior.

For a set $S$ of remaining worlds define $H(S)$ as the best expected discounted payoff using the original prior restricted to $S$ **without normalization**. For each answer it bounds the corresponding leaf reward. For any question of price $c$ splitting $S$ into $S_0,S_1$ it bounds
$$
u^c\big(H(S_0)+H(S_1)\big).
$$
Indeed the player can ask that question and then use the best trees on both sides. A constant question cannot improve the objective. At the root $H=M$.

Use independent copies of this prior. At every transcript the remaining set is a rectangle. Its product of $H$ values bounds the expected joint discounted score on the rectangle. At a leaf the expected reward factors, and at a split only one factor changes, so the displayed inequality proves the claim inductively for every interleaving. Conversely running optimal single-copy trees in sequence attains the product for this prior. The [Lean product certificate](../DiscountProduct/Mathproof/Computability/UEJoint1216Discount.lean) proves the abstract multiplicative step and attainment for rational Bellman data. The same elementary inequalities hold over the reals.

The expected discounted score of any randomized strategy is therefore at most $M^n$. Every winning run contributes at least $u^Bv^E$. Its average win probability under this prior bounds the worst case from above. Taking the infimum gives the upper bound. No independence assumption is imposed on the adversary.

## A conditional distribution for each input frequency vector

Fix a frequency vector $p$ of worlds. Consider stochastic rows $W(t\mid x)$ with expected cost at most $D=B/n$ and expected error at most $F=E/n$ under $p$. Let $R$ be their least mutual information $I(X;T)$. Feasibility holds even at zero caps by the world-specific constant answers. We claim
$$
R\le -\frac1n\log U.
$$

Here are details of the convex argument, including the boundary cases. Mutual information is continuous on the finite simplex and convex in the stochastic rows for fixed $p$. For the latter, one can implement a mixture using an independent selector. Revealing the selector increases information by a nonnegative conditional mutual information and gives the average of the original informations. Nonnegativity follows from the log-sum inequality, or directly from $\log t\le t-1$ applied to relative entropy.

The set of triples dominating achievable expected cost, expected error and information is convex and closed by compactness. For any $r<R$ strictly separate $(D,F,r)$ from it. The normal pointing toward the set has nonnegative coefficients by upward closure. The information coefficient is positive since zero cost and zero error are jointly feasible. Normalize that coefficient to one. We obtain $a,b\ge0$ such that
$$
r < \min_W\big(I+a\,\mathbb E c+b\,\mathbb E e\big)-aD-bF ,
$$
where this minimum no longer imposes the caps. Use $u=\exp(-a)$, $v=\exp(-b)$ and an optimal row mixture $q$ of the discounted game. Define $W(t\mid x)$ proportional to $q_tu^{c_{tx}}v^{e_{tx}}$ at each $x$. The normalizers $Z_x$ are at least $M$. Since average relative entropy from $q$ equals mutual information plus the relative entropy of the output marginal from $q$,
$$
I+a\,\mathbb E c+b\,\mathbb E e
\le\sum_x p_x\sum_t W(t\mid x)\log\frac{W(t\mid x)}{q_t}
 +a\,\mathbb E c+b\,\mathbb E e
=-\sum_x p_x\log Z_x\le-\log M .
$$
Terms of zero weight are omitted. This proves the claim by letting $r$ increase to $R$.

## One strategy independent of the hidden input

Choose uniformly a histogram of $n$ single-task profiles from the $s$ possibilities. Choose a sequence uniformly among those with that histogram. Execute those trees in order. If the next purchase would exceed the budget, terminate the purchases and fill missing replies arbitrarily. The strategy never needs to know the empirical distribution of the worlds.

Fix any actual world sequence with empirical distribution $p$. Take an optimal $W$ from the preceding argument. Round each joint count $np_x W(t\mid x)$ down and put the missing counts in that row on a profile with zero cost and zero error there. Row totals are preserved, neither cap increases and the new joint distribution $J$ has total variation from $pW$ at most $K/n$.

For clarity, the rounding raises information by at most $2K\log(\mathrm e Kn)/n$. Two distributions on at most $K$ symbols at variation distance $\delta$ can be coupled with disagreement probability $\delta$ by matching common mass first. Each conditional entropy is at most the binary entropy of disagreement plus $\delta\log K$, bounded by $\delta\log(\mathrm e K/\delta)$. This bounds the absolute entropy difference. For $\delta\le\min(1,K/n)$ the bound is at most $(K/n)\log(\mathrm e Kn)$ by monotonicity. Apply this to the joint and profile entropies, since the world marginal is unchanged.

The chance of choosing the profile histogram of $J$ is at least $(n+1)^{-s}$. Among sequences with that histogram, the fraction having exactly the required counts against the given world sequence is at least
$$
(n+1)^{-K}\exp(-n I_J(X;T)).
$$
Indeed the denominator is the multinomial count for the profile marginal and the numerator is the product of the multinomial counts in the world rows. For $N$ symbols drawn from an alphabet of size $s$ with empirical law $w$, the number of arrangements is between $\exp(NH(w))/(N+1)^s$ and $\exp(NH(w))$. Under independent draws from $w$ each arrangement has probability $\exp(-NH(w))$, and the designated count vector is a mode. Moving one count from a coordinate above its prescribed count to one below it increases probability, by the factorial ratio. There are at most $(N+1)^s$ count vectors. Empty rows contribute one.

On this event the original executions already meet both caps, so truncation never interferes. Combining the probability, rounding and information bounds proves the claimed lower estimate simultaneously for all world sequences.

## Computation and a check

At fixed rational discounts the [implementation](Source.md) solves the one-task matrix game with rational arithmetic and verifies both probability vectors and every row and column inequality. This supplies a certified upper bound for arbitrary block size. A separate exact test asks whether $U$ is strictly below a rational target $t$. Quantify $u,v$ and a single-task prior $\pi$ and impose
$$
\left(\sum_x\pi_x u^{c_{jx}}v^{e_{jx}}\right)^n<t u^Bv^E
$$
for **every** profile $j$. Finite minimax and the strict comparison justify this equivalence even when the infimum is unattained. The [real solver](../RealObservationCharts/RealCharts.md) decides this finite polynomial system. Its cost can be large.

For hidden bits with one unit-price revealing query, $M(u,v)=\max(u,(1+v)/2)$. For integer $B\le n$ the exact finite probability is $2^{-(n-B)}\sum_{j=0}^{\min(E,n-B)}\binom{n-B}{j}$. Under uniform independent input bits the remaining bits are still independent fair bits given the transcript. Revealing as many distinct bits as possible and guessing the rest independently attains this guarantee at every input. The executable tests compare the bound with these values and independently optimize small interleaved trees. The exponential theorem above is a written proof. Only the linked product step is formalized.
