# Uniform equilibrium with strategic excursions between opportunities to exit

A finite stochastic game has finitely many states, players and actions. Actions are simultaneous and independently randomized conditional on the public history. The state and realized actions are public. Write $g_i(s,a)\in[-1,1]$ for stage payoffs, after a common positive rescaling if necessary, and $P(t\mid s,a)$ for transition probabilities. Draw a directed edge $s\to t$ whenever this probability is positive for some joint action.

**Theorem.** Suppose every strongly connected component $C$ has a state $h$ satisfying both conditions below.

1. All transitions from $C$ to its complement start at $h$.
2. From every other state in $C$, the expected time to hit $h$ is bounded uniformly over all policies, even those choosing joint actions.

Then each initial state has a uniform equilibrium payoff $w$. For every $\varepsilon>0$ there is a behavioral profile and a common $N$ such that at every horizon $T\ge N$ the expected average payoff of each player is within $\varepsilon$ of $w_i$ under compliance and at most $w_i+\varepsilon$ under **every** unilateral behavioral deviation.

The hypotheses are finite graph conditions with action labels. For condition 2, repeatedly enlarge the set starting at $\{h\}$ by adding any state at which every joint action has positive probability of reaching the current set in one step. If this stops short, a policy can stay forever in the complement. Otherwise the finitely many positive transition probabilities give a uniform positive chance of hitting $h$ within $|C|$ steps and hence a geometric tail.

The interior states need not be chance states. Any number of players may influence the length, path and payoffs of an excursion. For example, the theorem permits arbitrarily many interior states with arbitrary strategic transitions if every action there has probability at least $\delta>0$ of returning immediately to $h$. Exit decisions and probabilities at $h$ are unrestricted.

## Prior results and scope

We use the absorbing-game alternatives in [Marcos Cardozo, *Uniform equilibrium in absorbing games with finitely many players*, Corollary 1 and Section 2](https://arxiv.org/pdf/2612.27766). This is a recent preprint. Our result relies on those alternatives and makes no independent verification claim about their proof. We specify the input below. The assignment of punishments at rare leaves follows the argument in that paper. See also [*Identifying a Deviator in a Coalition*](https://hexagonmath.org/2612.03122v1). [Tohid Atashbar, *Continuation Resets in Recursive Stochastic Games*](https://hexagonmath.org/2612.04389v1), studies a related common return hypothesis for terminal laws in recursive games. Our conclusion concerns existence of uniform equilibria with running rewards. We require a single state through which all exits from each component pass. The general multiplayer question, [GAME-001](https://mathconjectures.com/conjectures/GAME-001), remains outside this theorem.

Simply treating a whole excursion as an action would obscure the information available to a deviator, and the number of excursions completed is itself strategic. We instead evaluate the interior at a player-specific price per unit of time. This yields a one-state game for the exit decisions. A bounded state potential then enforces the same price at actual calendar dates.

## 1. One component and the absorbing-game input

Fix a component and assign to each possible exit destination $t$ a vector $v(t)\in[-1,1]^n$ of permanent rewards starting the date after exit, with $n$ the number of players. The last section removes this convention. Write

$$
 p(a)=\sum_{t\notin C}P(t\mid h,a),\qquad
 r_i(a)=\mathbb E[v_i(t)\mid h,a,\ t\notin C],
$$

with $r_i(a)=0$ when $p(a)=0$. Consider an auxiliary one-state game with the actions at $h$, current rewards $g_i^*(a)$ to be specified, absorption probabilities $p(a)$, and permanent rewards $r_i(a)$. There is no restriction on its finite current reward bounds.

For this game define

$$
 \ell_i=\lim_{u\downarrow0}
 \min_{y_{-i}}\max_{a_i}
 \frac{\mathbb E_{a_i,y_{-i}}[p r_i+u g_i^*]}
      {\mathbb E_{a_i,y_{-i}}p+u}.
 \tag{1}
$$

Here $y_{-i}$ ranges over products of mixed actions. The limit exists by bounded semialgebraic monotonicity in one variable. These are the limiting discounted minmax levels in Cardozo's Lemma 1. We use the following dichotomy, invariant under common positive rescaling.

* **Finite trees.** For arbitrarily small $\delta>0$ there is a finite public tree of product plays, paying $r$ on absorption and $\ell$ at live leaves. The probability of a live leaf under compliance is at most $\delta$. For some fixed vector $w$, the prescribed expected payoffs are within $\delta$ of $w$, and all unilateral expected payoffs are at most $w_i+\delta$.
* **Safe play.** There is a product $x$ with $\mathbb E_x p=0$, $\mathbb E_x g_i^*\ge\ell_i$ and $\mathbb E_{a_i,x_{-i}}p(r_i-\ell_i)\le0$ for every $i,a_i$.

At least one holds. The finite trees depend on publicly observed actions and survival. We will use only actions actually observed at $h$ in playing those trees.

## 2. Pricing the interior

Fix player $i$ and price $q\in[-1,1]$. Give the player reward $g_i-q$ until reaching $h$, and zero on arrival. On the interior $C\setminus\{h\}$ define $b_i^q$ by

$$
 b_i^q(s)=\min_{y_{-i}}\max_{a_i}
 \mathbb E_{a_i,y_{-i}}\left[g_i(s,a)-q+
          \sum_{t\in C}P(t\mid s,a)b_i^q(t)\right],
 \qquad b_i^q(h)=0.
 \tag{2}
$$

This equation has a unique bounded solution. Indeed each application of the operator propagates absolute differences by at most the maximum over joint actions of the expected absolute difference before hitting $h$. By induction a sufficiently high iterate is a contraction in the supremum norm, using the uniform return tail. The unique fixed point of that iterate is fixed by the operator itself. Iterating from zero shows monotonic decrease in $q$, and the same comparison gives a Lipschitz bound in $q$ by the maximal expected hitting time. At $q=-1$ the values are nonnegative, and at $q=1$ they are nonpositive.

Take $g_i^*(a;q)=g_i(h,a)+\sum_{t\in C}P(t\mid h,a)b_i^q(t)$ and compute (1) using this reward, calling the result $\ell_i(q)$. Variation of $\ell_i$ is bounded by the supremum change in $g_i^*$ since $u/(\mathbb E p+u)\le1$. Thus $\ell_i(q)$ is continuous and nonincreasing. We have $\ell_i(-1)\ge-1$ and $\ell_i(1)\le1$. Choose the unique $\theta_i$ with $\ell_i(\theta_i)=\theta_i$. These choices are separate for the different players. Fix $b_i=b_i^{\theta_i}$, extend it by zero outside $C$, and take $g_i^*(a)=g_i^*(a;\theta_i)$. The artificial payoffs at live leaves are now precisely $\theta$.

We also need one simultaneous profile in the interior. Use stage rewards $g_i-\theta_i$ and stop at $h$. There exists a stationary product profile with expected total payoffs $c_i(s)$ satisfying

$$
 c_i(s)\ge b_i(s).
 \tag{3}
$$

For details, to each stationary product profile assign its vector of stopped expected payoffs, continuous in the profile by uniform convergence of the truncations. At every state and for every player take the set of mixed actions maximizing the one-step expected reward plus those continuation payoffs against the current opponents. The product correspondence has nonempty compact convex values and closed graph. Kakutani's fixed point theorem provides a profile attaining all these maxima. Its payoffs satisfy $c_i\ge T_i c_i$ with $T_i$ the operator in (2) at $\theta_i$, by the minimum over opponents there. Iteration and convergence give (3).

## 3. A punishment in calendar time

For any $\delta>0$, the opponents can hold player $i$, starting at $h$, to an expected total at most $T(\theta_i+\delta)+K_\delta$ for every horizon $T$ and every response. The constant is independent of the response. Suppress the player index, assume $\delta<1$ and put $z=\theta+\delta/2$.

At a live date write

$$
 D=g(s,a)-z+b(s')-b(s),
$$

where $s'$ is the next state. Let $J$ be zero except at the transition to an outside state $t$, where $J=v(t)-z$. In the interior use the minimizing opponents from (2). At $h$, for each sufficiently small $u>0$ use the minimizing opponents from (1) at parameter $u$. At every live date these choices ensure

$$
 \mathbb E[J+uD\mid\text{past}]\le -\delta u/4 .
 \tag{4}
$$

Indeed, at $h$ the expression is the numerator of (1) minus $z$ times the denominator for the chosen response. For sufficiently small $u$ the optimized ratio is at most $\theta+\delta/4$ for every pure response. The interior inequality follows directly from (2).

Let $S$ accumulate $D$ through the exit date and then freeze. Use $u(S)=\alpha\min(1,\exp(\beta S))$ at the start of a date, with $S$ initially zero. For $V(w)=\int_{-\infty}^w u(t)\,dt$ and a bound $|D|\le M$,

$$
 V(S+D)-V(S)\le u(S)D+\tfrac12\beta M^2e^{\beta M}u(S).
$$

This follows by integrating the bound $|u(S+t)-u(S)|\le \beta |t|e^{\beta M}u(S)$ for $|t|\le M$. Choose $\beta>0$ making the last coefficient below $\delta/8$, then $\alpha>0$ small enough for (4) and $V(0)=\alpha/\beta<\delta/2$. Summation gives, with exit date $\tau$,

$$
 \mathbb E[\mathbf1_{\tau\le T}(v(s_{\tau+1})-z)]
 +\mathbb E V(S_T)
 +(\delta/8)\mathbb E\sum_{j\le T,\ j\le\tau}u(S_{j-1})
 \le\delta/2.
 \tag{5}
$$

The first term is bounded below by $-3$. Hence the expected number of live steps starting with nonnegative $S$ is uniformly bounded, each contributing $\alpha$ to the sum. The positive part of $S_T$ is at most $M$ times one plus that count, by considering the last crossing of zero. Through the live portion the expected excess over $z$ per date summed up is bounded by a constant, by telescoping $b$. For all post-exit dates together the expected excess is at most $T\delta/2$, by summing the first-term bound in (5) over the preceding dates. This proves the punishment assertion.

## 4. If finite trees induce exit

Play the tree from the first alternative at successive visits to $h$, using any fixed interior profile and ignoring interior history when choosing the next tree action. Under a unilateral deviation the projected law is still obtainable by a unilateral tree response, by conditioning the deviator's actions at $h$ on the projected history. Opponents draw freshly according to the tree, and absent exit the next visit occurs almost surely. The expected time to exit or reach a live leaf is bounded by a constant depending on the tree, uniformly over deviations.

Here is the needed public assignment of a player to punish at each live leaf. Under any unilateral deviation by player $i$, the probability of reaching a live leaf assigned to someone else can be made at most $2\sqrt{\delta}$. Consider a prior on player identities and pure tree deviations, with probabilities $\lambda_i$ for the identities. Let $\nu$ be the prescribed subprobability on live leaves and $\nu_i$ the corresponding law conditional on identity $i$. Realize each mixture by conditioning at public histories. For $i\ne j$, use both resulting response kernels together to define $\nu_{ij}$. Independence of actions at each node gives

$$
 \nu_i(s)\nu_j(s)=\nu(s)\nu_{ij}(s)
$$

at each leaf $s$, by multiplying along its history. This holds also at null histories with arbitrary response kernels there. Put $a_i=\lambda_i\nu_i(s)$, $A=\sum_i a_i$, $M=\max_i a_i$. A most likely identity incurs loss $A-M$ and

$$
 (A-M)^2\le A^2-\sum_i a_i^2
 =\nu(s)\sum_{i\ne j}\lambda_i\lambda_j\nu_{ij}(s).
$$

Cauchy–Schwarz over $s$ bounds total loss by $\sqrt{\delta}$. Finite minimax gives a randomized assignment with this bound against every deviation. Round each leaf to a most probable identity under that assignment. When this is wrong the randomized loss there is at least $1/2$, proving the deterministic bound.

At live leaves start the punishment from Section 3 against the assignee. Under compliance this changes the ideal live-leaf award by at most $2\delta$ in expected average, up to time spent in the tree. Against any deviator the excess over that award is at most $\delta+4\sqrt{\delta}+K_\delta/T$ in expected average, again up to tree time. Correct assignments give the punishment estimate at the remaining horizon, while incorrect assignments cost at most two on their event. At exit the conditional mean of the permanent reward is exactly the tree reward. Replacing an ideal reward paid from date one by actual play up to the end of the tree costs at most twice the expected duration divided by $T$, even if the tree outlasts $T$. Thus the vector $w$ in the first alternative works by taking $\delta$ small and then $T$ large.

## 5. If safe play is available

Use the safe product $x$ at $h$ and the profile from (3) in the interior. Denote this stationary profile by $\sigma$. Starting from $h$ there is no exit under compliance. Let $L$ be the time to the next visit to $h$ and $G_i$ the total reward before that visit, including the initial action. Put $w_i=\mathbb E G_i/\mathbb E L$. By (3),

$$
 \mathbb E[G_i-\theta_i L]
 =
 \mathbb E_x\left[g_i(h,a)-\theta_i+
          \sum_{t\in C}P(t\mid h,a)c_i(t)\right]
 \ge \mathbb E_x g_i^*-\theta_i\ge0.
$$

Here $c_i(h)=0$. Thus $w_i\ge\theta_i$.

Let $f_i(s)$ in the interior be the expected sum of $g_i-w_i$ under $\sigma$ until hitting $h$. Put $f_i(h)=0$ and extend by zero outside $C$. This is bounded. At every state in $C$ define a score depending only on the state and the player's own realized action,

$$
 d_i(s,a_i)=
 \mathbb E_{a_i,\sigma_{-i}(s)}
 [g_i(s,a)-w_i+f_i(s')-f_i(s)].
$$

Its mean under $\sigma_i(s)$ is zero, at $h$ by the defining ratio for $w_i$ and elsewhere by the equation for $f_i$. Under $\sigma$ the expected total over $T$ dates is therefore $Tw_i+O(1)$ by telescoping.

Choose $\delta>0$ and run $\sigma$ until exit or an alarm. At each live date $t$ signal player $i$ if the running sum of that player's scores exceeds $K+\delta t$. Break ties by player index. For each compliant player the scores stopped after exit or alarm are bounded martingale differences even if another player deviates, since the score uses only the compliant player's action. If all scores are bounded by $M>0$, the probability of ever signaling any compliant player is at most

$$
 n\sum_{t\ge1}\exp\left(-\frac{(K+\delta t)^2}{2tM^2}\right)<\delta
$$

for sufficiently large $K$, by the bounded differences inequality and summability. After an alarm without exit, wait for the next available visit to $h$ and start the punishment against the selected player. The expected waiting time is uniformly bounded. No exit is possible during this wait.

Under compliance, alarms affect expected average payoffs by at most $2\delta$. Now consider a deviation by $i$. Through the earliest of date $T$, the alarm date and the exit date, the sum of player $i$'s scores is at most $K+\delta T+M$ pathwise. Conditional on the history and current own action, the score is the mean of the displayed increment defining it. The decision to include that date was made before the action. Taking expectations and telescoping $f_i$ bounds expected total excess over $w_i$ on this portion by $K+\delta T+M+2\|f_i\|_\infty$.

If exit occurs on this portion, including on the alarm date, subsequent dates together have nonpositive expected excess on the exit event. Indeed, at each date still under test the conditional expectation of $\mathbf1_{\rm exit}(v_i(s')-w_i)$ is nonpositive by the safe-play alternative and $w_i\ge\theta_i$. Multiply by the deterministic number of dates remaining and sum. For alarms without exit, the wait costs a bounded expectation. Correct punishments contribute at most $\delta T+K_\delta$ in expected excess, and the possibility of a wrong assignment costs at most $2\delta T$. Every deviation thus has expected total at most $Tw_i+4\delta T+O_\delta(1)$ uniformly in the deviation. This proves the safe case.

## 6. Joining the components

From an initial state of $C$ other than $h$, take any fixed play until the first visit to $h$ and then start the constructed profile. The uniform expected time bound makes the initial cost negligible. More explicitly, estimates valid for all large horizons can always be written with total error $\delta T+K$ for **all** horizons, after enlarging $K$. This permits conditioning on a random remaining horizon at a restart.

Order the finitely many components from sinks backwards. When solving $C$, assign each outside successor $t$ its already constructed uniform equilibrium payoff $v(t)$. Play in $C$ as above, then on exit restart the selected lower-component profile from $t$, ignoring the past. Conditional on every exit history the expected total payoff in the remaining $m$ dates differs from $m v_i(t)$ by at most $\delta m+K$ under compliance and is bounded above by $m v_i(t)+\delta m+K$ under a unilateral deviation. The constants can be chosen uniformly across the finitely many destinations. Hence replacing the permanent rewards changes the required comparisons by at most $\delta T+K$ in total. Choosing tolerances successively small proves the theorem. $\square$
