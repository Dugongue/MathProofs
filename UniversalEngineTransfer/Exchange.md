# Complete EFX by tracking who can receive a triple

There are $n$ agents and $m=n+k$ goods, with $k\ge1$. Valuations are normalized, nonnegative and monotone. A complete allocation partitions the goods into bundles $A_i$. It is **EFX** if
$$
 v_i(A_i)\ge v_i(A_j\setminus\{g\})
 \quad\text{for every }i,j\text{ and every }g\in A_j.
$$
This includes deletion of a good worth zero to the observer. Write $v_i(g)$ for the value of a singleton.

## A weighted sufficient condition

Choose a set $P$ of agents with additive valuations. For each $i\in P$ mark her $r_i$ highest-valued goods, breaking ties arbitrarily, and denote their set by $F_i$. Call the other goods ordinary for $i$. Suppose that in each such row **any two distinct ordinary goods together cover any single ordinary good**. This can be checked by comparing the two lowest ordinary values together with the highest. With fewer than two ordinary goods the condition is vacuous.

**Theorem.** If
$$
 \sum_{i\in P}2^{1-r_i}>k-1,
$$
there exists a complete EFX allocation with bundles of size at most three. The agents outside $P$ can have arbitrary monotone valuations. There is no restriction on how the marked sets overlap. Given the rows in $P$ and access to value queries for the other agents, the construction takes polynomial time.

For $r\ge1$, it suffices to have $2^{r-1}(k-1)+1$ additive agents who each pass the test outside their own $r$ most valuable goods. In particular, **for five extra goods, nine such agents suffice with two exceptions per row, or seventeen with three**. The exceptional goods may have arbitrarily large values, and they may be the same goods in every row.

For context, [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) establish existence through four extra goods for arbitrary monotone agents. [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) establish existence for four additive agents and up to nine goods. The theorem here gives a sufficient condition for arbitrarily large excess and leaves the unrestricted additive question open.

## Keeping disjoint marked sets during the first choices

Initially all agents in $P$ are eligible to receive a triple. Eligibility can be lost but never restored. At each stage, if $s_i$ of agent $i$'s marked goods remain, give her weight
$$
 w_i=
 \begin{cases}
 2^{1-s_i} & \text{if eligible},\\
 2^{-s_i} & \text{otherwise}.
 \end{cases}
$$
Count only agents in $P$ who have not left with a singleton. We maintain both of the following properties.

* The sum of their weights never decreases.
* Each departed good is marked by at most one eligible agent still present.

First let each agent outside $P$ take a favorite remaining good and leave. Each time a good leaves, revoke eligibility from all but at most one of its still-present eligible markers. This costs no weight. Losing one remaining mark doubles the weight before the eligibility change, exactly paying for the loss of eligibility.

Next, each present agent with a remaining marked good claims a favorite remaining marked good. This is also a favorite among all remaining goods. If two claims coincide, send the lighter of those two agents away with the good as a singleton. In case of equal weight either may leave. Retain the other claimant's eligibility status and revoke eligibility from every other present eligible agent marking the departing good.

The retained claimant's weight doubles, paying for the lost weight of the departing agent. Each additional marker either doubles her weight or keeps the same weight after losing eligibility. This proves both properties, even for a good marked by every agent.

Stop when all claims are distinct. Let $q$ agents remain, and let $z$ of them be eligible with no remaining mark. Only these $z$ agents can have weight greater than one, and each has weight two. It follows that
$$
 q+z\ \ge\ \sum_{\text{present }i} w_i
 \ \ge\ \sum_{i\in P}2^{1-r_i}\ >\ k-1 .
$$
In particular $q+z\ge k$. The $z$ agents have pairwise disjoint original marked sets, since all their marks are on departed goods.

If $q>k$, reduce to exactly $k$ agents by letting claimants leave with their claimed goods first. This preserves all other claims. Once there are no claims, anyone may leave with a favorite good. In this case use the new count $q=k$ below.

Let $S$ consist of the agents who left with singletons, and $V$ of the $q$ remaining agents. Select $k-q$ of the eligible agents with no remaining mark as a set $U$, using the empty set when $q=k$. For each claimant in $V$ reserve her claimed good. Every agent of $S$ chose a favorite before any of the goods still available had been removed.

## Exchange and completion

We give the remaining argument in detail because a good initially assigned as a singleton can become a cause of envy when it is later paired.

At the boundaries between operations the agents in $S$ hold singletons or pairs, with $p$ pairs. The agents in $V$ have not yet received their bundles. Call all goods outside singleton bundles **exposed**, including both items of every assigned pair. Maintain the following conditions.

1. Every agent in $S$ values her own bundle at least as much as each exposed good individually.
2. Each agent in $V$ with an exposed marked good has a distinct, unassigned reservation that is a marked favorite over all exposed goods.
3. The set $U\subseteq V$ has size $k-|V|-p$. Its members have no exposed marks, and their original marked sets are pairwise disjoint.

These hold initially with $p=0$. A free good is unassigned and unreserved. Reservations are exposed but cannot be taken as free goods.

While $U$ is nonempty and some agent of $S$ strictly prefers a pair of free goods to her own bundle, give her that pair. If she previously held a pair, return her old pair to the free goods. The exposed set and the number of pairs are unchanged, and the operation is complete.

If she previously held a singleton, set its good $h$ aside temporarily. The pair count has risen by one. Every agent in $S$ still covers each previously exposed good. Whenever an agent in $S$ strictly prefers the single good $h$ to her current bundle, give her $h$ alone.

* If she was a singleton holder, set her former good aside as the next $h$ and continue.
* If she was a pair holder, release her old pair to the free goods and finish this operation. The singleton goods as a set have returned to their original state. Thus exposure is unchanged, and the pair count has returned to its old value.

If the exchanges stop with a good $h$ still aside, every agent in $S$ now covers $h$ individually. There are two possibilities.

**A new singleton holder.** Suppose an agent in $V\setminus U$ marks $h$ and either has no reservation or strictly prefers $h$ to her reservation. Give her $h$ as a singleton, cancel her reservation if present, and move her from $V$ to $S$. If she had no reservation, all formerly exposed goods were ordinary to her. Otherwise her old reservation covered them all. Thus she covers every exposed good. The exposed set has returned to its original state. The decrease in $|V|$ cancels the increase in $p$, so $U$ stays unchanged.

**A new exposed good.** If no such agent exists, expose $h$. Every reservation outside $U$ remains valid. In fact, any agent outside $U$ still in $V$ who marks $h$ already has a reservation at least as valuable. At most one agent in $U$ marks $h$. If one does, reserve it for her, since all previously exposed goods were ordinary to her, and remove her from $U$ while keeping her in $V$. If none does, remove any member from $U$ while keeping her in $V$. In each case the decrease in $|U|$ matches the increase in $p$.

This proves the invariant. No agent leaves $S$, and each move by an agent already in $S$ strictly improves her utility. After entry into $S$ an agent receives only singletons and pairs. Thus at most $n(m+\binom m2)$ such strict improvements are possible. All searches for a preferred pair or singleton, and all reservation updates, use polynomially many queries and comparisons. The initial weights also admit exact comparison using at most $O(m+1)$ bits per weight.

## Filling the remaining bundles

At termination $U$ is empty or every agent of $S$ covers every pair of free goods. There are
$$
 m-(|S|+p)=2|V|+|U|
$$
unassigned goods, counting reservations. Give each reservation holder her reserved good and let these agents choose a favorite free companion one at a time. Next let each unreserved agent in $V\setminus U$ choose her two favorite remaining free goods in turn. Exactly $3|U|$ goods remain. Each member of $U$ chooses a favorite in turn and then receives two more goods arbitrarily.

For an observer in $S$, the first invariant handles every deletion from a pair. If there are triples, all their two-good remainders were free pairs at termination. The stopping test therefore handles those comparisons as well.

Every observer in $V$ covers every exposed single good. She either obtained a favorite over the exposed goods or saw only ordinary goods there and received at least two. In particular this covers remainders of pairs already assigned in $S$.

An observer in $V\setminus U$ covers any two goods of a triple. A reservation holder took an exposed favorite and chose her companion while all triple goods were available. An unreserved pair recipient chose both goods while all triple goods were available.

For an observer in $U$, at most one good of another triple was taken before her first pick. Of any two retained goods, one was therefore available at that pick. Her first pick covers it, and the pair test lets her two remaining goods cover the other one. Additivity gives the required comparison. A singleton leaves the empty set upon deletion. This verifies complete EFX.

## Implementation

The function exchange.solve(values, limit) specializes this construction to
additive integer rows and takes all agents in the eligible starting set.
In each row it marks exactly the entries above the sum of the two smallest
entries, or none when there are fewer than three goods. After removing
these entries the two smallest goods are still available. The function
can also succeed outside the weight bound. Only the checked allocation
is returned as evidence. The limit charges initial matrix size, favorite
scans and singleton searches. Exhaustion raises policy.Exhausted.
