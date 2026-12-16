# Complete EFX by reserving favorites and exchanging pairs

Suppose $n$ agents divide $n+k$ indivisible goods. Each valuation is a real-valued function on sets of goods, normalized to zero on the empty set and monotone under inclusion. When we assume additivity, we mean that the value of a set is the sum of its nonnegative item values. Write $v_i(g)$ for $v_i(\{g\})$.

An allocation $A$ is **complete EFX** if its bundles partition the goods and
$$
v_i(A_i)\ge v_i(A_j\setminus\{g\})
$$
for every $i,j$ and every $g\in A_j$, including goods of zero value to $i$.

Say an additive agent passes the **pair test** on a set of goods if she values any two distinct goods in that set together at least as much as any single good in the set. For at least two goods, it suffices to compare her two smallest values together with her largest. A ratio of at most two between her largest and smallest positive values suffices when all values are positive.

## Main consequences

**Theorem 1.** Let $1\le k\le 2n$. Complete EFX exists in each of the following cases.

1. At least $\lceil k/2\rceil$ agents are additive and pass the pair test on all goods. The other agents may have arbitrary monotone valuations.
2. For odd $k$, at least $\lfloor k/2\rfloor$ agents are additive and pass the pair test on all goods, and one further agent is additive with no restriction on item values. The others may have arbitrary monotone valuations.

There is a polynomial-time construction using value queries. All bundles have size at most three. In particular, for **five extra goods**, two agents passing the pair test and one additional additive agent suffice.

For comparison, [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) prove existence for up to four extra goods under arbitrary monotone valuations. [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) treat four additive agents and up to nine goods. Our hypotheses allow arbitrarily many extra goods when the population grows, but do not settle unrestricted additive EFX.

The main idea is to leave the future triples unassigned. An agent who would object to two goods of a future triple can take those two goods instead. We must then account for the goods she returns, since an item that used to be alone can become a cause of envy as soon as it is paired. The next lemma controls this change and keeps track of how many triples will still be needed.

## A completion lemma

Split the agents into two groups $S$ and $V$. Agents in $S$ may have arbitrary monotone valuations. Agents in $V$ are additive. Each $i\in V$ marks some number of her highest-valued goods, breaking ties as desired, and passes the pair test on her remaining, **ordinary** goods. The marked set $F_i$ can be empty or can consist of all goods.

Initially give each agent in $S$ a distinct singleton. All other goods are unassigned. Call goods outside the singleton bundles **exposed**. Suppose the following conditions hold.

* Every agent in $S$ values her singleton at least as much as each exposed good.
* Each agent of $V$ with an exposed marked good can reserve a marked favorite among the exposed goods. All these reservations are distinct.
* There exists a subset $U\subseteq V$ of size $k-|V|\ge0$ whose members have no exposed marked goods. Their marked sets are pairwise disjoint.

**Lemma 2.** Under these hypotheses there is a complete EFX allocation into singletons, pairs and triples. Given the initial data, it can be constructed in polynomial time.

### The invariant

Keep $S$ agents assigned singletons or pairs, with $p$ pairs. No agent leaves $S$, though agents may move from $V$ to $S$. At all times between operations let the exposed goods be those outside the singleton bundles. In particular, **both goods of each assigned pair are exposed**. Maintain the following properties.

1. Each $S$ agent values her bundle at least as much as each exposed good.
2. Each $V$ agent with an exposed marked good has a reserved marked favorite among **all** exposed goods. Reserved goods are distinct and unassigned.
3. The agents in $U\subseteq V$ have no exposed marked goods, their marked sets are pairwise disjoint, and
   $$
   |U|=k-|V|-p.
   $$

Call the unassigned, unreserved goods **free**. There are $|V|+k-p=2|V|+|U|$ unassigned goods, including reservations. Thus the eventual plan is to give pairs to $V\setminus U$ and triples to $U$.

### Giving a free pair to an agent

As long as $U$ is nonempty and some agent in $S$ strictly prefers two distinct free goods to her own bundle, give her such a pair.

If she held a pair, return her old pair to the free goods. The set of exposed goods is unchanged. She improves, every other assignment is unchanged, and all three properties continue to hold.

If she held a singleton, let $h$ be the good she returns. Temporarily keep this good separate. The former exposed set is unchanged until we decide whether to expose an additional good. In particular it already contained the two goods she just received. Every $S$ agent still covers each good of this former exposed set.

Whenever an $S$ agent strictly prefers $\{h\}$ to her present bundle, give her $\{h\}$.

* If she held a singleton, let its good become the new $h$ and continue.
* If she held a pair, return it to the free goods and finish this operation. The set of singleton goods is now exactly what it was before the operation, although their owners may have changed. The count $p$ is back to its old value. Every agent who changed bundles improved, so the invariant holds.

Each exchange strictly improves a participating agent, so these exchanges cannot continue indefinitely. If they stop with $h$ still separate, every $S$ agent now covers $h$ as well as all the formerly exposed goods. The number of pairs in $S$ has increased by one.

### Deciding whether to expose the last good

First look for an agent $i\in V\setminus U$ such that $h\in F_i$ and either she has no reservation or she strictly prefers $h$ to her reservation. If such an agent exists, give her $\{h\}$, cancel her reservation if present, and move her to $S$. She covers every formerly exposed good. Indeed, without a reservation she had no formerly exposed marked good, and otherwise her reservation was already a favorite among those goods. The exposed set has returned to its original state. The decrease of one in $|V|$ cancels the increase of one in $p$, so we keep $U$ unchanged.

Otherwise expose $h$. No agent in $V\setminus U$ needs a change of reservation. If she marks $h$ she already has a reservation at least as valuable, and if she does not mark $h$ any marked favorite remains a favorite. By disjointness, at most one member of $U$ marks $h$. If there is one, reserve $h$ for her and remove her from $U$, keeping her in $V$. This is a favorite for her because all previously exposed goods were ordinary to her. If nobody in $U$ marks $h$, just remove any one member from $U$, again keeping her in $V$. This is possible because an operation started only when $U$ was nonempty. The decrease in $|U|$ accounts exactly for the extra pair.

These cases verify the invariant even though the group of agents holding assigned bundles can grow and the identity of a future triple recipient can change.

### Termination and the final allocation

Each operation strictly improves at least one old member of $S$ and never reduces any member's value. After entering $S$, an agent remains there and can receive only a singleton or pair. With $m=n+k$ goods, there are at most $m+\binom m2$ such bundles. This bounds the total number of strict improvements by $n(m+\binom m2)$. Testing all free pairs and all candidate exchanges takes polynomially many queries per operation.

Upon termination, either $U$ is empty or every $S$ agent covers the value of every pair of free goods. Complete the allocation in this order.

1. Each agent with a reservation takes it and chooses her favorite free companion, sequentially.
2. The other agents in $V\setminus U$ each take their two favorite remaining free goods, sequentially.
3. Exactly $3|U|$ goods remain. Each agent in $U$ picks a favorite remaining good in turn. Give each two more of the remaining goods arbitrarily.

The count of unassigned goods in the invariant ensures there are enough at every step. No reservation is used as another agent's companion.

**Verification.** A singleton leaves nothing after deletion. Each $S$ observer covers every one-good remainder of every pair by property 1. If triples occur, every two-good remainder of a triple was a pair of free goods at termination and is covered by the stopping condition.

Each $V$ observer covers every exposed single good, whether it occurs in a final pair or was already in an $S$ pair. She either received a reserved favorite or sees only ordinary exposed goods and received at least two of them.

An observer in $V\setminus U$ covers any two goods of a triple. A reservation holder received a favorite over the full exposed set, then chose a companion while all triple goods were still available. An unreserved pair recipient chose her two best available goods while all triple goods were available.

Finally, consider an observer in $U$ and any two retained goods of another triple. At most one of those goods had been taken when she made her first pick. Her first pick therefore covers one retained good and her two other goods together cover the other one by the pair test. Additivity gives the desired inequality. This proves Lemma 2.

## Applying the lemma

**Proof of Theorem 1.** Let $q=\lceil k/2\rceil$ and put the specified $q$ agents into $V$. Have the other agents take favorite singletons sequentially. Each such singleton covers every good still unassigned. Take $k-q$ of the pair-test agents as $U$, with no marked goods. In case 1 mark no goods for anyone. In case 2 let the additional arbitrary additive agent mark all goods and reserve a favorite unassigned good. There is room for her outside $U$ because $k$ is odd. Lemma 2 applies.

More generally one may take any $q$ with $\lceil k/2\rceil\le q\le\min(k,n)$. It suffices to have $k-q$ pair-test agents and $2q-k$ further additive agents who can choose distinct favorites from the goods left by the initial singleton choices. The former mark nothing and the latter mark everything. This last choice of favorites is a bipartite matching problem.

### Many personal exceptions

**Corollary 3.** Suppose all agents are additive. Agent $i$ marks her top $r_i$ goods and passes the pair test on the rest. Each good is marked by at most two agents. If
$$
 \sum_i 2^{-r_i}\ge k/2,
$$
then complete EFX exists and can be constructed in polynomial time.

**Proof.** Begin with all agents and goods present. If an agent has any remaining marked goods, she claims a favorite among them. Such a good is also a favorite among all remaining goods. Give an agent with $s_i$ remaining marks weight $2^{-s_i}$. While two agents claim the same good, give it as a singleton to the lighter claimant, breaking ties arbitrarily, and remove that agent and good. The retained claimant's weight doubles, offsetting the entire lost weight. The total weight cannot decrease.

Stop when the claims are distinct. If more than $k$ agents remain, send claimants away with their claimed singletons until there are $k$ agents or no claims. Other claims stay intact. If still necessary, send agents away with favorite remaining singletons until there are $k$ agents. With exactly $k$ agents left, apply Lemma 2 with these agents as $V$, their distinct claims as reservations, and $U$ empty.

Otherwise let $q\le k$ be the count at the end of the collision steps and $z$ the number with no claim. The final weight is at most $z+(q-z)/2$, so $z\ge k-q$. Every removed good was marked by its departing owner and hence by at most one remaining agent. Among claimless agents all original marks are on removed goods. Thus any $k-q$ claimless agents have pairwise disjoint marked sets. Take them as $U$ and apply Lemma 2. Every earlier singleton holder chose a favorite when leaving and therefore meets the initial comparison requirement.

For example, with five extra goods and two marked goods per agent, ten agents suffice under the incidence hypothesis. No restriction on the magnitudes of the marked values is needed.

## Larger bundles by minimal preferred sets

The following result uses a different way of keeping the unassigned goods under control. It allows a group with arbitrary monotone valuations even when there are many more than three goods per agent.

**Theorem 4.** Let $n\ge2$ and split the agents into $s$ arbitrary monotone agents and $q=n-s\ge1$ additive agents. Fix an integer $d\ge2$. Suppose the total number $m$ of goods satisfies
$$
 nd\le m\le s+q(d+1).
$$
Suppose further that each additive agent values her $d$ cheapest goods together at least as much as her $d-1$ most valuable goods together. Then complete EFX exists. The construction is polynomial for fixed $d$.

For example, a personal ratio of at most $d/(d-1)$ between the largest and smallest values suffices when they are positive. If $m=nd+r$ with $0\le r<n$, the size condition permits up to $\lfloor(n-r)/d\rfloor$ arbitrary monotone agents.

**Proof.** Give the $s$ monotone agents distinct singletons, leaving the additive group unassigned. Whenever some monotone agent strictly prefers a set of at most $d$ unassigned goods to her present bundle, choose an inclusion-minimal such set over **all** monotone agents. Give it to a claimant and return her old bundle to the unassigned goods.

All assigned bundles stay nonempty and of size at most $d$. Each change strictly increases a utility and reduces none. Initially EFX holds within the assigned group. Each deletion from a newly assigned set leaves a proper subset that nobody in the group strictly preferred before the change. Thus EFX in this group persists. There are only $\sum_{j=1}^d\binom mj$ possible bundles per agent, and for fixed $d$ the eligible sets and their proper subsets can be checked in polynomial time.

At termination the number of free goods is between $m-sd\ge qd$ and $m-s\le q(d+1)$. Let this number be $qd+b$ with $0\le b\le q$. Fix an order of the additive agents. In each of $d$ rounds, each picks a favorite remaining good in order. Give the last $b$ agents one additional pick each, in order.

Each monotone observer covers every deletion from an additive agent's bundle by the stopping test. Each additive observer covers every deletion from a monotone agent's bundle by the comparison of $d$ goods with $d-1$ goods.

For clarity, the additive hypothesis also implies the pair test. For a single good distinct from both members of a pair, add the same $d-2$ goods disjoint from all three to each side of the comparison, use the hypothesis, and cancel. There are enough goods since $m\ge nd$. If the single good belongs to the pair, monotonicity suffices.

Consider two additive agents. Against a longer bundle, the observer precedes its owner in every full round because only a suffix receives extra turns. Her picks cover the corresponding picks from those rounds. If a full-round pick is deleted, use its counterpart to cover the extra pick instead.

Against a bundle no longer than her own, the observer can cover each retained pick from round $t\ge2$ by her own pick in round $t-1$. If the first pick survives the deletion, at least two of her own picks are unused, and the pair test covers it. This finishes the proof.

**One arbitrary agent.** When $s=1$ the upper bound on $m$ can be replaced by $m< n(d+1)$. Let the arbitrary agent choose her best set of $d$ goods directly. The remaining number is $(n-1)d+b$ with $0\le b\le n-1$. Run the same draft. All comparisons hold as above, since the chosen set covers every set of size at most $d$ by monotonicity and optimality.
