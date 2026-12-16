# Complete EFX from the number of exceptional goods in each row

There are $n$ agents and $m=n+k$ indivisible goods with nonnegative additive values. A complete allocation assigns each good exactly once. It is EFX if every agent values her bundle at least as much as every other bundle after deletion of any one good, even one she values at zero.

For context, [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) treat $k\le4$ for arbitrary monotone valuations. [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) treat four additive agents and up to nine goods. The sufficient conditions here apply to unbounded $k$, unbounded numbers of agents and unrelated rankings. They leave unrestricted additive existence open.

## The threshold

Let $2\le k\le n$. In each row $i$, mark the $r_i$ highest-valued goods as exceptional, breaking ties arbitrarily, and write $F_i$ for the marked set. The sets may overlap arbitrarily. Define
$$
 W=\sum_i 2^{-r_i}.
$$
The ordinary goods for an agent are those outside her own $F_i$.

**Theorem.** Suppose every agent values any two distinct ordinary goods together at least as much as any one ordinary good.

1. If $W>k-1$, complete EFX exists with bundles of size at most two.
2. If $W=k-1$, complete EFX exists with bundles of size at most three and at most one triple.
3. If $k\ge3$ and each good is marked by at most two agents, the conclusion of part 2 holds whenever $W>k-2$.

The constructions take polynomial time. In particular, with five extra goods, 16 agents suffice if each row has two unrestricted top values and all its other values lie within a factor of two. With the incidence restriction, 13 suffice. These conclusions hold for all larger agent counts as well. More generally $n\ge 2^r(k-1)$ suffices for at most $r$ exceptions per row. The strict inequality in part 1 is sharp for the restriction to bundles of size at most two, as shown below.

**Weaker hypothesis for part 1.** When row $i$ has at least $2k$ ordinary goods, take the $2k$ cheapest and list their values in increasing order as $a_1,\ldots,a_{2k}$. It suffices that
$$
 a_j+a_{2k+1-j}\ \ge\ \max_{g\notin F_i} v_i(g)
 \qquad (2\le j\le k).
$$
A row with fewer than $2k$ ordinary goods needs no test for part 1. The very cheapest good can have value zero, and different rows need not share any of these cheap goods.

## Eliminating collisions

At any stage an agent still present with at least one remaining marked good claims her favorite remaining marked good. This is also a favorite among all remaining goods. If $s_i$ of her marked goods remain, give her weight $w_i=2^{-s_i}$, including weight one when $s_i=0$.

Whenever two agents claim the same good, retain the heavier claimant and send the other away with that good alone. Break ties arbitrarily. The retained claimant's weight doubles, paying for the lost weight. All other weights weakly increase. In particular if a third agent still present had also marked this good, her increase contributes a strictly positive surplus. The number of remaining goods always equals the remaining agent count plus $k$.

Stop when the claims are distinct. If at least $k$ agents remain, reduce to exactly $k$ as follows. While possible, send a claimant away with her claimed good. This preserves every other claim. If there are no claims, send away any agent with her favorite remaining good. Each departing agent obtained a favorite when she left. Thus she accepts all later bundles of size at most two after a deletion. No one can object to a singleton after deletion.

## Matching the last pairs by rank

There are now $k$ agents and $2k$ goods. Put the claimants first in a list. Let the agents pick favorite goods, once in list order and once in reverse order, taking their claimed goods on the first pass when applicable. Every claimant therefore covers every remaining singleton.

An unmarked agent, meaning one with no remaining marked goods, in position $j$ picks at times $j$ and $2k+1-j$. An agent picking at time $t$ gets at least her $t$-th highest value among the $2k$ goods, since only $t-1$ goods are gone. Position one picks a favorite. For $j\ge2$, the sum of the two rank guarantees is at least $a_j+a_{2k+1-j}$ because the goods here are a subset of her ordinary goods. Thus even the weaker hypothesis suffices. Every agent covers every singleton left by a deletion, and earlier singleton bundles leave only the empty set.

The total weight at the end of collision elimination is at least $W$, and each individual contributes at most one. This proves part 1.

## A single triple and an exchange

For the remaining cases suppose collision elimination stops with fewer than $k$ agents. Under either hypothesis of parts 2 and 3 it stops with exactly $k-1$ agents, called survivors. Write $R$ for the $2k-1$ remaining goods. At least one survivor has no claim. Indeed in part 2 every survivor has weight one. In part 3 their total weight exceeds $k-2\ge(k-1)/2$, whereas every claimant has weight at most one half.

Every singleton good assigned in collision elimination belongs to the marked set of **at most one survivor**. In part 3 the departing owner used up one of at most two marks. In part 2 the weight total cannot have increased at any step. Two survivors marking the same departed good would have contributed a surplus in addition to the weight of the retained claimant, or one would have been the retained claimant and the other would have contributed a surplus.

Choose a survivor without a claim to receive a triple. First assign all claimants their distinct claimed goods. Let each of them in turn pick her favorite available companion. Next, each remaining pair recipient takes her best two available goods in turn. The three remaining goods form the triple. Each pair holder covers every two goods of the triple since she could have chosen them instead, or received a favorite and then could have chosen either as its companion. Each claimant covers any single good of $R$ by her claim, and every other survivor does so by the ordinary-pair hypothesis. Every departing agent covers every single good of $R$ because she chose a favorite before $R$ was distributed. The only possible obstruction is therefore a departing agent who prefers a pair $P$ from the triple to her singleton.

Give this agent $P$ instead, free her old singleton good, and temporarily withdraw all survivor bundles. If a current singleton owner prefers the free good to her own, give her that good and free hers in turn. Each exchange strictly improves a singleton owner and preserves the multiset consisting of the free good and the remaining singleton goods. Hence exchanges terminate, in at most the square of the number of original singleton owners. Every such owner continues to cover every good of $R$, and on termination also covers the free good $h$.

The agent who received $P$ covers $h$ as well. To see this, index singleton goods by their original departure times. At each exchange the free good passes to an original owner with a strictly later departure time. Indeed earlier owners chose when the free good was available and have not lost utility. The owner who originally departed with that good cannot prefer it to her current holding either. Thus $h$ was available when the agent who received $P$ made her original choice.

It remains to give the survivors pairs partitioning $(R\setminus P)\cup\{h\}$. There are $2k-2$ goods. Every original survivor claim is still available, since $P$ came from the triple. Keep those assignments with a single possible change. If one survivor marks $h$, give her a favorite from $R\cup\{h\}$ by choosing the better of her old claim and $h$, or $h$ if she had no claim. No other claimant needs a change because $h$ is ordinary to her. Complete the pairs arbitrarily. Each survivor either owns a favorite over $R\cup\{h\}$ or sees only ordinary goods there. Thus every survivor covers every possible one-good remainder of a pair, including the two goods of $P$. This is complete EFX.

## Why the triple can be necessary

Fix $r\ge1$ and $k\ge2$. Take $k-1$ disjoint full binary trees of height $r$ with one agent at each leaf. Thus $n=2^r(k-1)$. Place a distinct good at each internal node and add $2k-1$ ordinary goods, for a total of $n+k$ goods. Each agent marks the $r$ goods on her path to the root. A marked good at depth $d$, with the root at depth zero, is worth $3^{d+1}$ to her. Every unmarked good is worth one.

In any complete EFX allocation with bundles of size at most two, no bundle can be empty, since some pair exists and all values are positive. Each internal-node good must be a singleton. Indeed, if its subtree contains $s$ leaves, there are only $s-2$ goods at strict descendant internal nodes. At least two of these $s$ agents receive no such good. If the node good is paired, at least one of these agents also misses the node good itself. Each of her at most two goods is worth at most one third as much as that good, contradicting EFX when its partner is deleted.

This forces $n-(k-1)$ singletons, but an allocation of $n+k$ goods into $n$ nonempty singles and pairs has exactly $n-k$. Thus pairs alone cannot always achieve the equality case.
