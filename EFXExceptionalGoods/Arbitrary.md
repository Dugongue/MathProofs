# One completely arbitrary good, and several contested goods

**Theorem 1.** Let $n\ge2$ agents have nonnegative additive valuations. There is one exceptional good $x$ with completely arbitrary value in each row. Write $\ell_i>0$ and $M_i$ for the minimum and maximum values of the remaining ordinary goods to agent $i$. If
$$
 \Delta_i=M_i-\ell_i\le \frac{\ell_i}{n(3n+4H)},\qquad H=2^{n-1}-1,
$$
there is a complete EFX allocation. No agreement on rankings is required, even on the position of $x$. There is no restriction on the number of goods.

The empty ordinary supply is trivial. We use EFX in the sense of every one-good deletion, including deletions worth zero.

**Theorem 2.** Under the same spread bound, allow $h$ exceptional goods with $1\le h<n$. Write $\mu_i$ for agent $i$'s mean ordinary value. For each exceptional good $y$, suppose at least one of the following holds.

* Every agent $i$ values $y$ at least at $M_i$.
* At least $h+1$ agents $i$ value $y$ at least at $2\mu_i$.

Complete EFX exists. In the second case all other agents may place any value on $y$, including zero. The groups of high bidders may be different for different goods.

## When raising a bid is harmless

We first give a criterion for applying [the reserve argument](Reserve.md) when some exceptional values are low. We use the matching and rounding bounds proved there and in [Classes](Classes.md). Replace the value of each exceptional good in row $i$ by the larger of its true value and $M_i$. Use singleton exceptional lots and empty lots, and match using these raised values divided by $\mu_i$.

Suppose there is an empty lot at price zero and all prices are nonnegative. Let $Q$ be the ordinary quota of that empty lot. We use a level $\lambda$ with all fractional parts of $\lambda-p_j$ in $[0,1-1/n]$ and the largest integer shift feasible for the ordinary supply, as in the matching proof. The level is nonnegative since level zero or a level in $[0,1)$ with the chosen fractional part is feasible.

Assume that for each lot $j$ containing an exceptional good whose value was raised in some row,

1. its price satisfies $p_j>M_i/\mu_i$ for every row $i$ raised on this good, and
2. if it is eligible, its ordinary quota satisfies $q_j\le Q-2$.

**Claim.** Nobody receives a good whose value was raised in her own row.

For an ineligible lot, the matching is final. Its owner had normalized bid at least the price by comparison with the empty lot. This excludes a raised bid by condition 1.

For an eligible lot $j$, fix an active agent $i$ whose bid for its good was raised. Denote the raised normalized bids by $w$. Her originally matched lot $a(i)$ satisfies
$$
 w_{i,a(i)}+q_{a(i)}\ge Q-(1-1/n)
$$
by the normalized comparison with the empty lot. Yet
$$
 w_{ij}+q_j\le M_i/\mu_i+Q-2
 =Q-1+(M_i-\mu_i)/\mu_i\le Q-1+\Delta_i/\mu_i .
$$
Thus her initial base exceeds the base of $j$ in predicted value by at least $\mu_i/n-\Delta_i$. By the rounding and reserve mean estimates in (1) of the reserve proof, actual initial values differ from this predicted comparison by at most $(3n-1)\Delta_i$. During commitments, her own base value can fall by at most $2H\Delta_i$ in total and the labeled base $j$ can rise by at most $H\Delta_i$. Consequently, before bonuses her own final base exceeds the final base of $j$ by at least
$$
 \mu_i/n-(3n+3H)\Delta_i>0 .
$$
The strict bound uses the stated spread condition and $\ell_i>0$. She cannot hold that base. Bonuses never transfer an exceptional good. This proves the claim.

The reserve construction gives EFX for the raised values. Restoring the true values leaves each observer's own utility unchanged and can only decrease the value of other bundles after deletion. Thus EFX persists.

## Proof of Theorem 2

Use the supporting prices from the matching proof, normalized to have minimum zero. All empty lots have the same price by comparison with one another. If their common price were positive, an agent matched to an empty lot would prefer a lot of minimum price. Thus the common price is zero.

For each good that needed any raise there are at least $h+1$ high bidders. At most $h$ agents get nonempty lots in the matching. A high bidder matched to an empty lot must weakly prefer it at the supporting prices, forcing the price of the good to be at least two. This is strictly above every raised normalized bid. It also puts the quota at least two below $Q$ whenever the lot is eligible. The claim proves the result.

## Proof of Theorem 1

Write $x_i=v_i(x)$. We distinguish three ranges.

### A very high bid

Suppose $x_i>2\ell_i$ for at least one agent. Use the raised bids and give the exceptional lot to a highest normalized bidder. Give that lot price $p=\max_i \max(x_i,M_i)/\mu_i$ and every empty lot price zero. These prices support the matching. Since $M_i/\ell_i\le3/2$ and in fact $M_i/\ell_i\le 1+1/20$ by the spread bound, $p>3/2$ and $p$ exceeds every raised bid in a row that changed.

If $p\ge2$, use the usual level from the matching proof. If $3/2<p<2$, take an integer level instead, with the largest feasible integer shift. The fractional parts are zero and $2-p<1/2\le1-1/n$, so all the bounds in that proof apply. In either case an eligible exceptional lot has ordinary quota at most $Q-2$. Apply the claim.

### An owner can count the good as a first pick

Suppose every $x_i\le2\ell_i$ and some $x_h\ge M_h$. Use the one-good consequence in [Drafts](Drafts.md) with one missed turn. Each other row passes the ordinary pair test since $M_i\le2\ell_i$.

### The good is below every row's maximum

Now $x_i<M_i$ in every row. This last part needs only $M_i\le3\ell_i/2$. Let the total number of goods including $x$ be $nd+b$ with $0\le b<n$. For $d=0$ assign distinct singletons. Otherwise draft in a fixed order for $d$ rounds and give the last $b$ agents one more turn in order. On each turn choose a favorite remaining good, with one possible forced choice.

* If $b>0$ and $x$ remains at the first bonus turn, give it to that agent.
* If $b=0$ and $x$ remains at the first turn of the final round, give it to that agent.

If someone chose $x$ before the forced choice, she did so with an ordinary good still available, so $x$ is worth at least $\ell_i$ to her. Thus every observer has only goods each worth at least her own $\ell_i$, and every first pick is worth at most her $M_i$. The equal-round argument of [Drafts](Drafts.md) applies. Its only use of the pair test is to pay for a first pick with two unused goods of the observer.

Now suppose the forced choice occurs. For $b>0$ its recipient has $d$ ordinary picks. Against an agent with a bonus she picked earlier in all full rounds, so those $d$ picks suffice after a deletion, using a freed pick to cover the bonus if needed. Against an agent without a bonus, her $d$ ordinary picks suffice by matching later picks to preceding rounds and using two ordinary picks for a surviving first pick. Every other observer uses only ordinary picks and can use the usual comparison. In particular an earlier observer could have taken $x$ on every full-round turn.

For $b=0$ the forced recipient picked first in the first $d-1$ rounds. These picks cover any $d-1$ retained picks of another agent by matching in chronological order. Against her bundle, a different observer covers every retained ordinary pick after the first by her own pick from the preceding round. At most two goods remain to pay for, the first ordinary pick and $x$. If there are two, at least three ordinary picks of the observer are unused, and $3\ell_i\ge2M_i$ suffices. If one remains, two unused picks suffice. If $d=1$, deletion leaves nothing. Other comparisons are unchanged. This completes the proof.
