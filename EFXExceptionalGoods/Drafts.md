# When different agents can start picking at different times

Consider nonnegative additive valuations on indivisible goods. EFX requires each agent to value her own bundle at least as much as every other bundle after removing any one good from it. This includes deleting goods worth zero. We give two ways of relaxing a condition used in equal-round drafts.

## Only some first picks need protection

Suppose $m=nd+b$ with $0\le b<n$. For $d=0$ give the goods to different agents. Otherwise use a fixed order of the $n$ agents. Each takes a favorite remaining good once in each of $d$ rounds. Give the last $b$ agents one additional pick in order.

**First-pick criterion.** It suffices that whenever $j$ precedes $i$, the first good chosen by $j$ is worth at most any two distinct goods still available immediately before the first choice of $i$, in the valuation of $i$.

Thus the first agent's values are unrestricted. The test concerns only the first round. It is vacuous when fewer than two goods remain at the indicated turn. In particular it permits many goods per row to be worth more than the two cheapest goods together.

**Proof.** An observer who picks before the target in every full round covers the corresponding pick in each round. If the target has a bonus and a full-round pick is deleted, the observer can use the unused corresponding pick to cover the bonus instead.

If the observer picks later, she has at least as many goods as the target. Cover every retained pick after the first by the observer's pick one round earlier, treating the bonus as a final round. If the target's first good survives, the observer has at least two unused picks. Both were available at her first turn, so they cover that good by the criterion. This proves EFX.

For example, mark in each row all goods worth more than the sum of that row's two smallest values, assuming $m\ge2$. If each good is marked by at most one agent, let agents with marks choose first, followed by everyone else. Each agent with marks can choose a marked favorite since earlier agents with marks choose only their own marked goods. This proves complete EFX under this incidence condition without bounding the number or value of marks in any row.

## Large goods in place of initial turns

Set aside disjoint bundles $X_i$, one per agent, possibly empty. Call all remaining goods ordinary and assume there is at least one. In row $i$ denote the minimum and maximum ordinary values by $\ell_i$ and $M_i$, respectively. Assign an integer $a_i\ge0$ to each agent, positive exactly for nonempty $X_i$. It counts how many initial turns this agent will miss.

**Theorem.** Let $r$ denote the number of ordinary goods and write
$$
 r+\sum_i a_i=nd+b,\qquad 0\le b<n.
$$
Assume $a_i\le d$ for all $i$ and that at least $b$ agents have $a_i=0$. Suppose the following conditions hold.

1. Every agent with $a_i=0$ values any two distinct ordinary goods together at least as much as any one ordinary good.
2. Each agent values her own initial bundle at least at $a_i M_i$.
3. For each $j$ with $a_j>0$ and each $i\ne j$,
   $$
   v_i(X_j)\le(a_j+1)\ell_i,\qquad
   v_i(X_j\setminus\{g\})\le a_j\ell_i\quad(g\in X_j).
   $$

Then there is a complete EFX allocation keeping every $X_i$ with its assigned owner. The ordinary values of positive-credit agents can have arbitrary spread subject to the displayed comparisons.

**Construction.** Order agents by weakly decreasing $a_i$. In rounds $1,\ldots,d$ visit them in that order, giving each a favorite remaining ordinary good only in rounds strictly greater than $a_i$. The last $b$ agents each get an additional favorite pick. The count identity uses all goods.

**Proof.** Fix observer $i$ and target $j$, and put $a=a_i$, $c=a_j$, $M=M_i$, $\ell=\ell_i$. Values below are measured by $i$. Every ordinary pick of the observer covers any good picked later.

If $c=0$ and $a=0$, the first-pick argument applies to these two agents. If $c=0$ and $a>0$, the observer precedes the target. She can cover the target's picks in rounds $a+1$ through $d$ with her corresponding picks. If a pick in this range is deleted, its counterpart can cover the bonus if present. At most $a$ goods then remain to be covered, and $X_i$ suffices. This includes deletion in the first $a$ rounds, in which case the bonus itself may be among the $a$ goods.

Suppose now $c>0$. The target has no bonus. We may ignore any bonus of the observer.

* If $a<c$, cover each retained ordinary pick of $j$ by the observer's pick one round earlier. If an initial good is deleted, there are $c-a$ unused ordinary picks, so $X_i$ and those picks cover $c\ell$. If an ordinary good is deleted there is one additional unused pick, covering the whole $X_j$ together with the previous resources.
* If $a\ge c$ and the observer precedes the target, use same-round picks from round $a+1$ onward. When a good of $X_j$ is deleted, at most $(a-c)M+c\ell$ remains, covered by $X_i$. Deletion in a later matching round frees a pick worth at least $\ell$, paying for the additional $\ell$ allowed for the full $X_j$. Deletion among the first $a-c$ ordinary picks of $j$ instead reduces the upper bound for those picks by $M$, which also suffices.
* The remaining case has $a=c\ge1$ and the observer later in the order. If $c=d$, the target has no ordinary picks and the claim is immediate. Otherwise cover every retained ordinary pick after the first by the observer's pick one round earlier. If an initial good is deleted, one unused ordinary pick and $X_i$ together suffice since $aM+\ell\ge M+a\ell$. If the first ordinary pick is deleted, the same resources cover $(a+1)\ell$. If a later ordinary pick is deleted, two unused picks and $X_i$ suffice since $aM+2\ell\ge M+(a+1)\ell$.

These exhaust all comparisons.

## One exceptional good at any supply size

Suppose there is just one exceptional good $x$ and some agent $h$ and positive integer $p$ satisfy
$$
 v_h(x)\ge p M_h,\qquad v_i(x)\le(p+1)\ell_i\quad(i\ne h).
$$
Suppose every agent except $h$ passes the ordinary pair test in condition 1. Then complete EFX exists for every number of ordinary goods. If $r\ge(n-1)p$, use the theorem with $X_h=\{x\}$ and $a_h=p$. If $r<(n-1)p$, give $x$ alone to $h$ and apply the equal-round draft to everyone else. Each other bundle contains at most $p$ goods, so $h$ covers it. Deleting $x$ leaves nothing.

There need be no common ranking, even of the exceptional good, and no upper bound on its value to its owner. The integer condition is sufficient. It does not hold for arbitrary valuations.
