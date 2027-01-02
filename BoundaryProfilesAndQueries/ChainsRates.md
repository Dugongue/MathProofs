# Exact success exponents for pooled quantum queries in finitely many batches

The cut description in [NuShen, *Alternation rank in adaptive NP-oracle computation*, Appendices A–C](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Computer-Science/Alternation-Rank/paper.pdf) gives a small phase alphabet for one instance. For many instances a coherent query can address the instance index in superposition. We derive the exact worst-case exponent for pooled widths, allowing even a tolerated fraction of incorrect answers.

The result holds for every finite Boolean oracle task with a fixed number of rounds, repeated arbitrarily often. For comparison, [Lee and Roland](https://arxiv.org/abs/1104.4468) give general strong direct product estimates in terms of quantum query complexity. We use positive semidefinite duality in the spirit of [Gutoski's strategy formalism](https://arxiv.org/abs/1003.0038). The extra step recovers sharp hard budgets from one-instance weighted values without knowing the empirical distribution of inputs.

## 1. Task and formula

Let $X,Y$ be finite nonempty input and answer sets. On each input at least one answer is correct. Let $e(x,y)$ be zero for correct answers and one otherwise. Fix $r\ge1$. In round $i$ the oracle acts diagonally by signs $s(x)$ on labels $s$ in a finite alphabet $\mathcal S_i$, with nonnegative integer costs $c_i(s)$. Include the constant one at cost zero. Intervening operations and workspace are unrestricted. For $N$ inputs the oracle on a label $(s_1,\ldots,s_N)$ has phase $\prod_j s_j(x_j)$ and cost $\sum_j c_i(s_j)$. The entire superposition in each round must be supported on labels within that round's cap.

Ordinary parallel Boolean queries fit this convention. Conjugate response registers by Hadamards. Collect active addresses by instance, retaining original labels in private workspace. Each instance uses a product of query signs. Charge its shortest such expression, finite because repeated addresses cancel in pairs. Conversely implement a tuple of expressions coherently by computing its list of queries, padding with inactive slots, querying and uncomputing. This works for any finite family of predicates, including all monotone predicates on a finite poset. Queries address individual instances. Joint predicates on the product input are excluded.

For $b=(b_1,\ldots,b_r,\delta)$ nonnegative with $\delta\le1$, let $p_N(b)$ be the optimal worst-input probability of at most $\lfloor N\delta\rfloor$ errors with cap $\lfloor Nb_i\rfloor$ in batch $i$. When $b_i=0$ restrict to zero-cost labels and omit this coordinate below. When $\delta=0$ give incorrect answers weight zero and omit the error coordinate. Write $b_+$ for the remaining strictly positive coordinates.

For prices $\theta\ge0$ on the remaining coordinates replace each oracle by the contraction acting on label $s$ by
$$
 D_{i,s}(x)=e^{-\theta_i c_i(s)/2}s(x),
$$
omitting absent factors. Use unnormalized final probabilities, with no renormalization between rounds. Weight answers by $h(x,y)=\exp(-\theta_e e(x,y))$ when errors are priced, and by the correct-answer indicator otherwise. Let $F(\theta)$ be the optimal worst-input weighted probability on **one** instance with these contractions, allowing every retained label.

**Theorem.** With natural logarithms,
$$
 \lim_{N\to\infty}\frac{\log p_N(b)}N
 =\inf_{\theta\ge0}\{\log F(\theta)+\theta\cdot b_+\}. \tag{1}
$$
The empty-vector case means just $\log F$. Each $F$ is the value of a fixed finite semidefinite program. The right side lies in $[-\log |Y|,0]$. Its strict negativity characterizes exponential decay.

## 2. Tensorization

Use matrices indexed by inputs and write $D_{i,s}$ also for the diagonal matrix of the indicated entries. Start with the all-ones Gram matrix $G_0=J$. Choose positive semidefinite $M_{i,s},P_y$ with
$$
 \sum_s M_{i,s}=G_{i-1},\qquad
 G_i=\sum_s D_{i,s}M_{i,s}D_{i,s},\qquad
 \sum_y P_y=G_r .
$$
Maximize the minimum over $x$ of $\sum_y h(x,y)(P_y)_{xx}$. These are NuShen's Theorem C.4 constraints with attenuation. Necessity follows by decomposition into orthogonal sectors before each query and at the measurement. For sufficiency factor each summand into Gram vectors and stack the factors in orthogonal sectors. Equality of incoming Gram matrices gives an isometry on the span, extendible with workspace. Unit norms are unnecessary. Diagonals are bounded by one, giving compactness.

By minimax the value equals the least average-case optimum over input priors $\pi$. At a fixed prior the dual minimizes $\operatorname{Tr}(JB_0)$ subject to
$$
 B_r\succeq\operatorname{diag}(\pi(x)h(x,y))\quad(\forall y),\qquad
 B_{i-1}\succeq D_{i,s}B_iD_{i,s}\quad(\forall i,s).
$$
These are the multipliers for equality of successive sums after substituting for $G_i$. Strict dual feasibility follows by choosing sufficiently large scalar matrices backwards. The primal is feasible, hence there is no gap. All dual matrices are positive semidefinite by backward induction.

The weighted $N$-instance game uses all label tuples, with product answer weights. Tensor dual matrices for a minimizing prior and an arbitrarily close dual bound, taking the product prior. All inequalities survive since tensor products preserve order on positive factors. This bounds the weighted worst-case optimum by $F(\theta)^N$. Independent play gives the reverse bound.

## 3. Recovering costs

For the upper bound in (1), take a hard strategy. Before each attenuated query, on an allowed label of total cost $c$, multiply its amplitude by
$$
 \exp[-\theta_i(\lfloor Nb_i\rfloor-c)/2].
$$
Implement the contraction with a fresh success flag and retain failures in orthogonal sectors. On the surviving branch the hard phase now has a uniform attenuation factor. Each accepted output receives weight at least $\exp(-\theta_e\lfloor N\delta\rfloor)$ if errors are priced. Failure sectors contribute nonnegative payoffs. Thus $F(\theta)^N\ge e^{-N\theta\cdot b_+} p_N(b)$.

Fix a block length $k$ and a type $a$, meaning counts of the different inputs in a word of length $k$. Let $P_a(c)$ be the optimum average success under the uniform prior on that type with integer hard caps $c$ on all priced coordinates. Take all vectors from zero to $k$ times the respective maximum costs, with error cap at most $k$ when present. Their number $L_k$ is polynomial in $k$. Uniform permutation makes the type-average probability hold on each word of the type. Guessing gives $P_a(c)\ge |Y|^{-k}$.

We claim
$$
 F(\theta)^k\le L_k^2\max_c e^{-\theta\cdot c}P_a(c). \tag{2}
$$
Purify an optimal weighted strategy including the answer register. Expand each query as a sum over exact cost sectors and decompose the payoff vector for each input into orthogonal sectors of exact error count, retaining only correct answers when errors are forbidden. Each resulting vector carries factor $e^{-\theta\cdot c/2}$. Removing that factor leaves squared norm at most the success probability of a hard strategy at caps $c$ on this input. Indeed at each round test the projection onto that exact cost before querying. On failure switch to an inactive strategy with an absorbing flag. On success the phase acts within the cap. Outputs with exactly the indicated errors on the surviving branch count toward success. This defines a single algorithm for all inputs at those caps. Error counts are used only in the analysis.

The squared norm of the sum is at most $L_k$ times the sum of squared norms. Average over the type, and bound the sum by $L_k$ times its maximum. This proves (2) without assuming orthogonality between different cost histories.

## 4. Time sharing for unknown inputs

Let $\Lambda$ denote the right side of (1). At each type the best time-sharing value
$$
 \max_{\alpha_c\ge0,\ \sum\alpha_c=1,\ \sum\alpha_c c\le k b_+}
 \sum_c\alpha_c\log P_a(c)
$$
is at least $k\Lambda-2\log L_k$. Indeed the finite linear programming dual is
$$
 \inf_{\theta\ge0}\left(k\theta\cdot b_+
    +\max_c\{\log P_a(c)-\theta\cdot c\}\right),
$$
and (2) applies at every price. Zero caps are available.

Let $a_N$ minimize the optimum type-average success at length $N$ with the specified hard caps. A uniform mixture of strategies optimized and symmetrized for each possible type gives worst-case probability at least this minimum divided by $(N+1)^{|X|}$. Take a subsequence giving the lower limit of $\log p_N(b)/N$, then a further subsequence with $a_N/N\to\nu$. Fix large $k$. Choose counts $a$ of length $k$ by rounding $k\nu$ within one in each coordinate, retaining its support. Form
$$
 M=\min_{x:a_x>0}\left\lfloor a_N(x)/a_x\right\rfloor
$$
blocks of that type, leaving $R=N-kM$ positions. At fixed $k$, $kM/N$ tends to $\min_{x:a_x>0}\nu_x/(a_x/k)$, which tends to one as $k$ grows.

On the first $M$ blocks run the optimal hard block strategies with caps from a maximizing mixture. Round down the number of blocks of each cap and assign remaining blocks cap zero. The rounding loss in log success is bounded at fixed $k$. Guess independently on remaining positions and count only exact guesses. Total hard caps are respected by integrality. Conditional on every full block having type $a$, the log success is at least
$$
 M(k\Lambda-2\log L_k)-O_k(1)-R\log |Y|.
$$

Under a uniform permutation of a word of type $a_N$ the conditioning event has probability
$$
 \frac{\binom{k}{a}^{M}\binom{R}{a_N-Ma}}{\binom{N}{a_N}}.
$$
Its normalized log has lower limit at least
$$
 \lim_{N\to\infty}\frac{kM}{N}
 \left(H(a/k)-\frac{|X|\log(k+1)}{k}\right)-H(\nu)
$$
along the chosen subsequence by multinomial type bounds, where $H$ is entropy with natural logs. This tends to zero as $k\to\infty$. For the type bounds draw with probabilities equal to the type frequencies. The prescribed counts maximize the multinomial probability by the ratio under a unit transfer, so their probability lies between the reciprocal number of types and one.

Divide by $N$, take the subsequence limit and then let $k$ grow. The guessed positions, type selection, conditioning and sector losses all vanish on the log scale. This proves (1).

## 5. The one-batch transition

Suppose there is one batch and all answers must be correct. Let $C_*$ be the least mean cost of a strategy succeeding with certainty on every input, or infinity if none exists. The mean uses the squared norms of the orthogonal query-label sectors.

**Corollary.** At a per-copy budget $b<C_*$ success decays exponentially. For $b>C_*$ success tends to one with exponentially small error. For finite $C_*$ the exponent is zero at equality.

Use the entire alphabet to define the weighted value in this paragraph. If no exact strategy exists, compactness gives $F(0)<1$. Otherwise
$$
 F(t)=1-t C_*+o(t)\qquad(t\downarrow0).
$$
For the lower bound run a minimizing exact strategy. Attenuation changes its state by $O(t)$ in norm, so erroneous mass is $O(t^2)$ since all error components originally vanished. Total squared norm is $1-t C_*+O(t^2)$. For the upper bound total surviving squared norm is $1-tC+O(t^2)$ uniformly in strategies, with $C$ the initial mean. Along any sequence $t\downarrow0$ optimizing strategies have limit points that are exact and therefore have limiting mean at least $C_*$. Compactness holds in fixed dimension by using one vector per initial label and compressing the measurement to their span. This proves the expansion and strict negativity below threshold. The weighted upper bound applies also at budget zero.

Above threshold tensor the least-mean exact strategy and project the initial state onto the allowed total cost. The lost squared norm is exponentially small by bounded independent concentration. Normalize on success. The final vector is exponentially close to the exact one uniformly over inputs. At equality $F(t)\ge e^{-t C_*}$ since projection onto the original correct state gives squared overlap at least $(\mathbb E e^{-tc/2})^2$ in an isometric implementation. Apply (1), or use the zero-cost exact strategy if $C_*=0$.

For monotone predicates on a finite poset with bottom and a Boolean target of maximum alternation $A$, the exact transition is
$$
 C_*=A/2.
$$
Restrict to a chain of $A+1$ alternating positions. Every neighboring pair must be perfectly distinguishable, so its post-query inner product vanishes. The sign thus changes with probability one half across each adjacent edge. Summing gives the lower bound since a product of $m$ monotone query signs changes at most $m$ times. Conversely the rank below an input counts the maximum number of changes from the bottom in a chain ending at or below it. Its parity determines the answer up to the bottom bit by appending the input if necessary. Each rank threshold is monotone. Choose a uniform coherent superposition of all subsets of the $A$ thresholds, querying the included thresholds by phases. The mean cost is $A/2$ and distinct ranks give orthogonal states by character orthogonality. Thus the many-instance threshold removes the rounding in the single-instance exact width $\lceil A/2\rceil$ from NuShen's Theorem C.1. No conjecture about adaptive NP computation is needed.
