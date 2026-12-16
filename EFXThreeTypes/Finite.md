# Complete EFX with a different exceptional good for each agent

This is a sufficient condition for [EFX with additive goods](https://arxiv.org/abs/2608.08590), ProofAtlas 390. It applies without a bound on the number of distinct types or rankings. The unrestricted problem remains open here.

There are $m$ goods and $n\ge1$ agents with nonnegative additive values. EFX requires that, for every ordered pair of agents, the first values her own bundle at least as much as the second's bundle after deletion of **any** one good, including one of zero value.

Say a set passes an agent's **pair test** if she values every two distinct goods in that set together at least as much as every single good in it. For a set of size at least two it suffices to compare the two cheapest goods together with the most valuable one.

**Theorem.** Suppose each agent $i$ can designate a favorite $f_i$ such that the set remaining after excluding $f_i$ passes her pair test. Let $b$ be the number of agents for whom the full set passes. A complete EFX allocation can be constructed in polynomial time in each of the following cases.

1. $m\le 2n+b$.
2. Any $m$ if the favorites can be chosen all distinct, or if $b=n$.

In particular, for five agents and ten goods there may be five different exceptional values of arbitrarily large magnitude, or several agents may compete for the same exceptional good. For four agents and ten goods the first conclusion applies with two arbitrary favorites and two agents passing the full test. All other goods can have distinct, agent-specific values. Values between one and two, with one arbitrarily high exception per agent, are a simple example at $m=2n$.

## A picking rule

When all agents pass the full test write $m=qn+r$, $0\le r<n$. Fix an order, let everyone choose a favorite remaining good in each of $q$ rounds, then give just the **last** $r$ agents one extra turn in order.

To check agent $i$ against a longer bundle, each of her $q$ picks dominates the corresponding pick of the other agent in the same round. If a pick from those rounds is deleted, its counterpart can cover the extra pick instead. For a bundle no longer than her own, match every surviving pick except the first-round pick to her pick in the preceding round. Those goods were still available then. If the first-round pick survives a deletion, at least two of her own goods are unmatched. They cover it by the pair test. This proves EFX.

With distinct favorites, first assign each favorite to its agent. The remaining set passes all tests, so apply the picking rule there. When a deletion is in the remaining set, the comparison follows by adding back the two favorite values. When the other favorite is deleted and the other residual bundle is nonempty, compare after removing any one residual good and use the agent's own favorite to cover that good. An empty residual bundle causes no problem.

## Reserving contested favorites

Assume $n\le m\le 2n+b$ since for fewer goods distinct singleton assignments suffice. Set
$r=\max(0,m-2n)$ and $s=\max(0,2n-m)$.
Set aside $r$ agents passing the full test as future triple recipients. Group the other $n-r$ agents by designated favorite and reserve one copy of each such good. Let $h$ be the number of groups. All unreserved goods form the pool.

If $s>h$, then $r=0$. Give every reserved good as a singleton to one of its claimants. The remaining $m-h$ goods pass the remaining agents' tests and number fewer than $2(n-h)$. The picking rule gives them bundles of size at most two. Earlier singleton recipients hold favorites, so they also pass every deletion comparison.

Otherwise $s\le h$. In each group of size $d$, designate one member to wait and process the other $d-1$ members one by one. Process groups in any order.

* If the current agent values her best pair from the pool at least as highly as her designated favorite, assign her that pair and remove it.
* At the first failure in the group, give the failing agent the reserved favorite as a singleton. Stop processing this group. The waiting member and any other unprocessed members remain to be assigned.
* In a group with no failure, earmark the reserved favorite for the waiting member.

There is room for all tests. At most $n-r-h$ pairs are attempted and the initial pool size is $2(n-r-h)+h-s+3r$. In particular a failed attempt always compares an actual pair with the favorite.

Write $f$ for the number of failures. Start by planning pairs for everyone except the $f$ singleton holders and the $r$ agents set aside for triples. This uses $2n+r-f$ goods against a supply of $2n+r-s$.

* If $f<s$, make $s-f$ waiting members of successful groups singleton holders of their earmarked favorites. There are enough since $s\le h$. In this case there are no triples.
* If $f>s$, select $f-s$ failed groups and upgrade their waiting members from pairs to triples.

Complete all remaining pairs before any triples. An agent with an earmarked favorite takes it and her favorite pool good. A remaining pair recipient without such a favorite takes her best pool pair. The counts now leave exactly three pool goods per triple recipient. Each triple recipient picks one favorite remaining good in turn. Distribute two further goods to each arbitrarily.

## Checking every comparison

Singleton holders have favorites, so no deletion from a pair causes envy. If there are triples, every singleton arose at a failed test. All triple goods were available in the pool at that failure, so every pair from a triple is worth less to that singleton holder than her favorite.

Anyone assigned a pair in the testing phase met her favorite's value. A completed pair containing a reserved favorite also meets this threshold. Both kinds therefore pass comparisons to pairs. They also dominate any two goods from a triple. The first chose a best pair while those goods were available. The second can charge one of those goods to her favorite and the other to her pool pick.

Everyone else holds only pool goods. For each such agent either her designated favorite is a singleton in a failed group or she passes the full test. Thus any two of her goods dominate a single good left by deletion from any pair. If she received a pair she chose it before triples, so it covers any two goods from a triple. If she received a triple, at most one good of another triple was taken before her first choice. Of the two goods surviving a deletion, at least one was therefore available to her and is covered by her first choice. The other is covered by her two remaining goods. This proves the theorem.

## A common favorite beyond twice the agent count

**Proposition.** Let $2n\le m\le3n-2$. Suppose everyone has a common favorite $x$, and the other goods pass every agent's pair test. If at most one agent values $x$ more than her cheapest triple of other goods, complete EFX exists. This includes four agents with ten goods. For instance, with ten goods each row may independently assign $x$ value five, two ordinary goods value three and all other goods value two. Here the favorite falls strictly between the cheapest and most valuable ordinary pairs, and every triple of ordinary goods covers it.

Put $s=3n-m\ge2$. Designate the exceptional agent, if any, and otherwise anyone. Reserve $x$. Ask $s-1$ different nondesignated agents in sequence to take their best available pair if it matches or exceeds their value for $x$.

If all succeed, the designated agent takes $x$ and her favorite remaining good. The other $n-s$ agents receive triples. If a first refusal occurs, give that agent $x$ alone. Complete a total of $s-2$ ordinary pairs by letting as many other unassigned agents as necessary choose best remaining pairs, without a threshold. Give the remaining $n-s+1$ agents triples. In each branch the counts use exactly $m$ goods. Form triples as before, with each recipient picking once before the rest are distributed.

All comparisons among ordinary bundles hold by the preceding pair and triple argument. When $x$ is alone, the refusal protects its holder against every triple. When $x$ is paired, its holder chose the companion before triples were formed. The other pair holders met the threshold for $x$, and every triple holder covers $x$ by hypothesis. These are all the remaining comparisons.
