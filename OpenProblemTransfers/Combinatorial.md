# Temporal fair division with identical days requires the full buffer in the worst case

**Theorem 1.** For two identical days, temporal envy-freeness up to any good (TEFX) is guaranteed for two agents and can be computed in polynomial time. For every $n\ge3$ it can fail with $n$ agents, even with identical positive bi-valued utilities and exactly $n$ goods per day. In fact, for any fixed $\alpha>0$, no universal $\alpha$-TEFX guarantee exists for $n\ge3$ in that setting.

**Theorem 2.** For every horizon $T\ge2$, there is a single identical-days instance with $T+1$ agents and identical strictly positive bi-valued utilities for which no buffer $r<T$ permits TEFX, and no buffer $r<T$ permits temporal maximin share fairness (TMMS). With buffer $r=T$, both guarantees can always be met simultaneously for identical strictly positive utilities. Moreover, for every fixed $\alpha>0$, even $\alpha$-TEFX cannot be guaranteed with any $r<T$, with the same number of agents, the same arrival pattern, and a suitable choice of the higher value.

The first statement resolves the two-day identical-days TEFX entry of Choi and Li's Table 1. The second resolves their Table 2 questions of whether scheduling can guarantee TEFX or TMMS on identical days with a buffer smaller than the full horizon, uniformly over the number of agents. Their prior counterexamples for shorter buffers use nonidentical arrival batches, including empty intermediate days. Their follow-up keeps the identical-days TEFX impossibility at $T>2$ and treats strong binary valuations separately, without release buffers. Here every round is populated by an exact copy of the same day and all utilities are positive. [Kui-Wang Choi and Minming Li, *Temporal Fair Division of Indivisible Goods with Scheduling*, Tables 1–2 and §§5.2–5.3](https://arxiv.org/pdf/2601.12835v3) · [Choi and Li, *Temporal Fair Division of Indivisible Goods with Structured Constraints*, §4, Theorem 2](https://arxiv.org/pdf/2607.17224)

## Definitions

Goods arrive in rounds $1,\ldots,T$. Identical days means each round offers a new copy of the same goods with the same valuations to all agents. Each bundle grows by irrevocable assignments. A scheduling buffer $r$, for $1\le r\le T$, permits assignment of a good from round $s$ at a round $s'$ with $s\le s'\le\min(T,s+r-1)$. All goods must be assigned by the end of the horizon. With $r=1$, assignment occurs in the arrival round.

For bundles $A_i,A_j$, the $\alpha$-EFX inequality for agent $i$, agent $j$, and $g\in A_j$ is $v_i(A_i)\ge\alpha v_i(A_j\setminus\{g\})$. TEFX means these inequalities with $\alpha=1$ at every round, and $\alpha$-TEFX uses the stated $\alpha$ at every round. Agent $i$'s maximin share on the current goods is the maximum, over all partitions of those goods into $n$ bundles, of her least bundle value. TMMS means each agent receives at least her maximin share after every round. We use the prefix of scheduled goods for the benchmark. At the two checkpoints below the impossibility of TMMS also holds if the benchmark uses all goods released by that time. [Choi and Li, Definitions 5–10 and §5](https://arxiv.org/pdf/2601.12835v3)

## A deadline and final-bundle argument

Fix $n>T\ge2$. On each day there are $n-1$ unit-value goods and one large good of value $L\ge1$. Both types are valued identically by all agents. By time $r$ all $n$ first-day goods have passed their last possible assignment time. Each bundle must then be nonempty under either of the following guarantees.

- Under $\alpha$-TEFX with $\alpha>0$, an empty bundle would imply that another agent holds at least two positive goods. Removing one cannot eliminate the first agent's envy, even at factor $\alpha$.
- Under TMMS, a partition with at least one of the $n$ already assigned goods per bundle certifies maximin share at least $1$ for all agents. The same lower bound holds if released goods are used for the benchmark. An empty bundle has value $0$.

When $r<T$, the last day's large good has not arrived at this checkpoint, so it must later be placed into a bundle that already contains a good. In the final allocation, removing one such earlier good from its recipient's bundle leaves at least value $L$. There are only $T$ large goods, so some other agent has no large good, and her final utility is at most the total value $T(n-1)$ of all unit goods. Consequently $\alpha$-TEFX requires $\alpha L\le T(n-1)$. Taking $L>T(n-1)/\alpha$ rules out any prescribed positive factor, simultaneously for all $r<T$. With $T=2$ and each $n\ge3$, this proves the negative assertions of Theorem 1. With $n=T+1$, it gives the approximation claim in Theorem 2.

For the common exact witness in Theorem 2, set $n=T+1$ and $L=T^2+1$. There are $T^2$ unit goods and $T$ large goods. TEFX fails by the preceding argument. The final maximin share equals $T^2$: at least one bundle in every partition has no large good, so its value is at most $T^2$, and a partition attaining $T^2$ is obtained by giving each large good a separate bundle and grouping all unit goods in the last bundle. In any final MMS allocation all unit goods must therefore be held by one agent, since a bundle with no large good needs them all. But by time $r<T$, all $n=T+1$ agents already have nonempty bundles and at most $r$ of those bundles can contain a large good, since at most $r$ large goods have been released. At least two distinct agents have already acquired unit goods. Their assignments are irrevocable, so the final MMS allocation is impossible.

## Positive cases

For two agents and two identical days, construct an EFX partition of the first day's goods according to one agent's valuation, temporarily treating it as common to both bundles. Process goods in nonincreasing order of that valuation, and add each to a currently least-valued bundle. For any nonempty final bundle, immediately before its last item was assigned its utility was no larger than that of the other bundle. That last item is a minimum-valued item of its bundle. Removing any one item from the final bundle thus leaves a value no larger than that of the other final bundle. Let the other agent choose a favorite bundle according to her own valuation. The chooser is envy-free and the first agent retains the EFX guarantee. On day two, give each agent the copy of the other agent's day-one bundle. Each agent's cumulative bundle now has the valuation of a whole day under her own valuation, so the final allocation is envy-free. The construction uses sorting, a running total for each bundle, and the identical-day correspondence. If this correspondence is implicit in the input, for exact valuations it can be found by sorting the two daily multisets of valuation profiles.

For buffer $r=T$, defer all assignments until round $T$. Let $v$ be the common strictly positive valuation and choose a final allocation whose nondecreasing list of bundle utilities is lexicographically largest. Its minimum utility equals the common maximin share. If EFX failed for some ordered pair, write $a$ for the first bundle's utility, $b$ for the other bundle's utility, and $w>0$ for the removed good's value. We would have $b-w>a$. Transferring that good from the second bundle to the first replaces $a,b$ by $a+w,b-w$, both strictly larger than $a$, leaving all other utilities unchanged. This increases the sorted list lexicographically, a contradiction. Hence the final allocation meets both guarantees. The empty scheduled prefixes meet them as well. This is an existence proof, with no efficient algorithm asserted for computing an exact maximin allocation in general.

All proofs are informal. The impossibility results allow the scheduler to know all valuations and arrivals ahead of time and to choose arbitrary recipient counts in every round.

## Exact worst-case EF1 exchange distance for identical binary utilities

Consider a different reformation model. There are $n$ agents, each holding exactly $s$ goods. Each good is worth either $0$ or $1$, identically to all agents. An exchange swaps one good held by one agent for one good held by another. Let $f_{\mathrm{id,bin}}(n,s)$ be the maximum over such starting allocations and valuations of the minimum number of exchanges needed to reach envy-freeness up to one good (EF1).

**Theorem 3.** For all positive integers $n,s$,

$$
f_{\mathrm{id,bin}}(n,s)
=\max_{0\le k\le n}k\left\lfloor\frac{(n-k)s}{n}\right\rfloor.
$$

For a $k$ attaining the maximum, an extremal example has $k$ agents holding only zero-valued goods and distributes $n\lfloor(n-k)s/n\rfloor$ goods of value $1$ among the other agents, subject to their bundle capacities $s$.

This gives the exact function for the identical binary case of Yuen, Igarashi, Kamiyama, and Suksompong's worst-case question. Their Theorem 5.3 gives upper and lower bounds, and Theorem 4.7 provides an optimal algorithm for particular instances. For example, $n=5,s=7$ gives exact distance $8$, while their displayed lower bound is $6$. Their question on tightening bounds for general utilities remains separate. The later reallocation work of Bredereck et al. considers the number of goods changing owner without requiring size-preserving exchanges. [Yuen et al., *Reforming an Unfair Allocation by Exchanging Goods*, Theorems 4.7 and 5.3](https://doi.org/10.1007/s00453-026-01401-8) · [Bredereck et al., *Reaching Fairness by Reallocating Goods*, §3.4](https://arxiv.org/pdf/2608.30669)

Let $x_i$ be the starting number of value-$1$ goods held by agent $i$, write $m=\sum_i x_i$, and put $F=\lfloor m/n\rfloor$. Each optimal target is an EF1 allocation, so its counts differ by at most one. Equivalently its counts are all in $\{F,F+1\}$. Define the deficit and excess

$$
D(x)=\sum_i(F-x_i)_+,\qquad E(x)=\sum_i(x_i-F-1)_+,
$$

where $z_+=\max(z,0)$.

The minimum number of exchanges is $\max(D(x),E(x))$, the instance formula of Yuen et al. For completeness, each swap increases the count in at most one bundle and decreases the count in at most one bundle, so both quantities are lower bounds. For the upper bound, first clip $x_i$ to $[F,F+1]$ as a hypothetical target vector. The clipped vector has total $m+D-E$. If its total exceeds $m$, reduce $D-E$ of the $F+1$ coordinates to $F$, which is possible because $m\ge nF$. These coordinates already had initial count at least $F+1$, so the total increase from the initial vector is still $D$. If the clipped total is below $m$, do the reverse by raising $E-D$ of the $F$ coordinates to $F+1$, which is possible because $m\le n(F+1)$. Their initial counts were at most $F$, so the required total decrease remains $E$. In both cases the final target stays within the capacity $s$, since $F=s$ occurs only when the initial allocation is all ones and needs no change. Meet the resulting target by swapping one value-$1$ good from a donor for one value-$0$ good from a recipient at each step. Any recipient below her target has a value-$0$ good, and conservation of the target sum continues to pair donors with recipients. Each swap realizes one unit of the required increase.

Replacing $x_i$ by $s-x_i$ for every $i$ replaces the floor of the average by $s-\lceil m/n\rceil$. The new deficit sum is $\sum_i(x_i-\lceil m/n\rceil)_+$, which dominates $E(x)$ because $\lceil m/n\rceil\le F+1$. Hence the maximum of $\max(D(x),E(x))$ over all feasible starting counts equals the maximum of $D(x)$.

For any fixed floor $F$, we may restrict to total $m=nF$, since lowering a vector with total greater than $nF$ down to that total preserves the floor and cannot decrease its deficit. Write

$$
D(x)=\max_{S\subseteq\{1,\ldots,n\}}\left(|S|F-\sum_{i\in S}x_i\right).
$$

For a subset of cardinality $k$ and total $nF$, the smallest possible sum in that subset is $(nF-(n-k)s)_+$. This follows by filling its complement to capacity, or until the total is exhausted. Thus the maximum deficit over all vectors of total $nF$ equals

$$
\max_{0\le k\le n}\min\bigl(kF,(n-k)(s-F)\bigr).
$$

For fixed $k$, the expression inside this maximum increases up to $F=(n-k)s/n$ and decreases afterwards. The optimum integer $F$ is therefore a floor or ceiling of this crossing point. The two possible values are $k\lfloor(n-k)s/n\rfloor$ and $(n-k)\lfloor ks/n\rfloor$. Their maxima over $k$ are equal by interchanging $k$ and $n-k$. This proves the claimed equality. For a maximizing $k$, the stated extremal allocation is possible by the capacity inequality $n\lfloor(n-k)s/n\rfloor\le(n-k)s$, and its $k$ zero bundles already force the required number of exchanges.

The same proof gives an exact size-preserving EFX decision and distance in this model. If $n$ divides $m$, an equal-count allocation is envy-free, and its optimal exchange distance is $D(x)$. If $m$ is not divisible by $n$, then any EFX allocation must be EF1 and has both an $F$-count bundle and an $F+1$-count bundle. The latter cannot contain a zero-valued good, since removing that good would leave its value above $F$. Thus EFX is reachable exactly when $F+1=s$ in this case. When that equality holds, every EF1 allocation is already EFX and its optimal exchange distance is $\max(D(x),E(x))$.

Verification is by informal proof.
