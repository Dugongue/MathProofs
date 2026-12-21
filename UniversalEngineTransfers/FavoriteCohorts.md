# Reserving one unrestricted bundle in an EFX allocation

Let $n$ agents have nonnegative monotone valuations on $m$ goods, with empty value zero. An allocation is complete EFX when all goods are assigned and every agent values her bundle at least as much as any bundle after deletion of any one good, including deletions of value zero.

Fix $2\le h\le n$. Suppose a set $A$ of $n-h$ goods can be assigned bijectively as favorite singletons to the remaining agents after **any** $h$ agents are omitted. A favorite attains the agent's maximum singleton value among all goods. Put $B$ equal to the remaining goods. For strictly monotone valuations normalize each row by its maximum singleton value. For $D\subseteq B$ put

$$
 F(D)=\max_i v_i(D).
$$

**Theorem.** Suppose every nonempty $D\subseteq B$ has at least $h-1$ maximizers in this formula. Then there is a complete EFX allocation for $m\le 2n$. More generally if every set of fewer than $p$ goods in $B$ has $F$ value at most one, with $p\ge2$, the conclusion holds for

$$
                      m\le2n+h(p-2).
$$

For weakly monotone preferences the same conclusions hold when the hypotheses hold along a sequence of strictly monotone profiles converging to the given one, with favorite matchings and the stated bounds preserved. In particular one may take any number of types of normalized valuations on $B$, each present at least $h-1$ times, for the $2n$ bound. For this sufficient condition with positive singleton maxima, add the same vanishing positive multiple of bundle size to all normalized rows, then divide by the common new singleton maximum. Favorite matchings are unchanged. With $h=2$ no agreement on preferences is required, even for weakly monotone rows with zero singleton maximum, by perturbation before normalization.

Only the top of the normalized valuation list for each bundle is used. Agents below it can differ arbitrarily. For example it suffices that every row on $B$ is bounded pointwise by a row represented at least $h-1$ times. For additive valuations that last dominance check uses only individual goods. The theorem concerns the joint effect of this condition and the favorite matchings.

## Allocations below the singleton threshold

It suffices to handle strict monotonicity. A sequence argument uses finiteness of allocations and closedness of the inequalities. If $m\le n$ use only singletons and empty bundles. Otherwise $|B|>h$ and $F$ is strictly increasing under strict inclusion.

Call a subset winning if $F>1$. First suppose there are no $h$ disjoint winning sets. Partition $B$ into $h$ parts maximizing the increasingly sorted list of $F$ values lexicographically, as in the common-valuation argument of [Plaut and Roughgarden](https://timroughgarden.org/papers/efx.pdf). Its minimum $b$ is at most one. Every one-good remainder has $F$ value at most $b$. Otherwise moving that good to a minimum part decreases the number of minimum parts and lowers none below $b$. The parts are nonempty because a partition into nonempty parts has positive minimum.

If the sets of maximizers admit distinct representatives for all $h$ parts, assign each part to its representative. Otherwise every proper nonempty subfamily has union of size at least $h-1$, so by Hall's theorem failure can occur only when all the sets are the very same set of $h-1$ agents. Use an agent outside that set as chooser and then the common maximizers for the rest.

The maximizers receive at least $b$ and the chooser, if used, prefers her part to every other part. All remaining agents receive favorites from $A$, hence have normalized score one. These observations verify EFX.

## Disjoint winning sets

Suppose $h$ disjoint winning sets exist. Shrink each to an inclusion-minimal winning set. If each can go to a different agent valuing it above one, do so. Every proper subset has $F$ value at most one. The leftover goods will be handled below.

Otherwise the sets of agents who value these minimal winners above one are all the same set $U$ of size $h-1$, by the same Hall argument. Call a subset of $B$ low if each agent outside $U$ values it at most one. All these minimal winners are low. **Every low winning set is maximized by all of $U$**, since its $h-1$ required maximizers must belong to $U$.

Partition $B$ into $h$ winning parts with one designated part $T$ unrestricted and the others low. This is possible by adding all leftovers to one minimal winner. Among such labeled partitions

1. maximize the minimum $b$ of their $F$ values,
2. subject to this, minimize the number attaining $b$,
3. subject to both, maximize $|T|$.

We claim every proper low subset of any part has $F$ value at most $b$.

* If a proper subset of a part other than $T$ has value above $b$, keep that subset and transfer its complement in the part to $T$. The kept part remains low and above $b$. No minimum value decreases and no new minimum appears. If the first two criteria stay unchanged the third improves.
* If a proper low subset of $T$ has value above $b$, then $T$ is above $b$. Keep the subset as a low part and move the rest to a minimum part, designating that enlarged part as the new unrestricted one. The number at the old minimum strictly decreases and nothing falls below it.

Both changes contradict the choice of partition. This proves the claim.

If $T$ is low, let an agent outside $U$ choose her favorite part and give the remaining $h-1$ parts to $U$. Every member of $U$ receives at least $b$ and covers all deletions by the claim. All outside agents other than the chooser receive favorites from $A$ and all parts are low. This is a complete EFX allocation.

If $T$ is not low, take a minimal non-low subset $D$ of $T$ and give it to an agent outside $U$ valuing it above one. Give all $h-1$ low parts to $U$. Every proper subset of $D$ is low, and hence covered by all members of $U$ by the claim. The other deletions are covered by the same claim on the low parts. Every observer outside $U$ values every remainder at most one.

## Finishing the allocation

In either case leaving unused goods, each of the $h$ selected agents has value above one and took at least $p$ goods, where $p=2$ works without the additional size assumption. Match everyone else to favorites in $A$. At most

$$
                   m-(n-h)-hp\le n-h
$$

goods remain. Give them to distinct favorite holders as second goods. All recipients weakly improve and every deletion from a new pair leaves a singleton of value at most one to every observer. This finishes the proof.

For excess $m-n=k$ the partition choices are confined to $k+h$ goods. The proof does not require solving a fair division problem on the full population as an intermediate step.
