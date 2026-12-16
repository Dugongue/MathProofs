# Complete EFX with one exceptional good and varying ordinary rankings

We give sufficient conditions for the [additive EFX question](https://arxiv.org/abs/2608.08590). A complete allocation assigns every good. EFX means that each agent values her share at least as much as every other bundle after removal of **any** one good from that bundle, including one worth zero.

There are $n\ge 2$ agents, $m$ goods, nonnegative additive valuations, and one distinguished good $x$. Call all other goods ordinary. Assume every agent values any two distinct ordinary goods together at least as much as any single ordinary good. This is the **pair test**. Values for $x$ may be arbitrarily large and the ordinary rankings may all differ.

**Theorem.** Complete EFX can be constructed in polynomial time in either range.

* $m\le 3n-2$ and $x$ is a weak favorite of at least one agent. This includes four agents and ten goods.
* $m=q(n-1)+1$ for an integer $q\ge 3$, provided at least one agent values $x$ at least as much as her $q-2$ most valuable ordinary goods together.

For $q=3$ the extra hypothesis is exactly the one-agent favorite condition. Other agents can rank $x$ anywhere, even last. The proof selects the owner based on how much they value a selection of ordinary goods from separated positions in their rankings. The unrestricted problem remains open here.

## A lemma for prescribed classes of goods

**Lemma.** Suppose $N$ agents satisfy the pair test on a collection of goods partitioned arbitrarily into classes of $N$ goods each. There is a complete EFX allocation giving every agent exactly one good of each class.

For background on the envy graph and allocation by classes see [Biswas and Barman, *Fair Division Under Cardinality Constraints*](https://doi.org/10.24963/ijcai.2018/13). We use a stronger inequality for EFX. At the end of each class, for every observer $i$, every existing bundle $B$, and every good $g$ either in $B$ or still unassigned, maintain

$$
v_i(B)-v_i(B_i)\le v_i(g),
$$

where $B_i$ is the observer's own bundle. Initially this holds. Draw arcs from agents to those whose bundles they strictly prefer to their own. Rotate along any directed cycle so everyone in it improves. The inequality persists because every observer's own value weakly increases, and the collection of bundles is unchanged. There are at most $N-1$ strict improvements per agent while these bundles are fixed.

Once the graph is acyclic, visit the agents in topological order, letting each take her favorite remaining good in the next class. If $i$ previously envied the holder of $B$, then $i$ picks earlier and the gap cannot increase. The new good in $B$ was previously unassigned, so it was already covered by the inequality. Otherwise, letting $a$ be the pick of $i$ and $b$ the pick added to another bundle $B$, the new gap is at most $v_i(b)-v_i(a)$. This is at most $v_i(g)$ for each required $g$, by the pair test since $g\ne a$. The bundle of $i$ itself has gap zero. The invariant follows by induction and gives EFX at termination. Each rotation moves whole bundles, preserving the quotas.

## The case of $q(n-1)$ ordinary goods

Write $N=n-1$. Let $a_{i,t}$ be the $t$-th highest ordinary value to agent $i$ and put

$$
S_i=\sum_{s=0}^{q-2} a_{i,1+sN}.
$$

If $v_i(x)\ge S_i$ for some $i$, give her $x$ alone. Divide her ordinary ranking into $q$ consecutive classes of size $N$ and invoke the lemma on the other agents. After one deletion each bundle contains one item from each of $q-1$ different classes. Their total value to $i$ is at most the sum of the $q-1$ largest class maxima, precisely $S_i$. This proves EFX in this case.

Suppose henceforth that $v_i(x)<S_i$ for all $i$. Choose an owner $H$ satisfying the extra hypothesis of the theorem and give her $x$. Choose another agent $A$. Let $B$ denote the remaining $N-1$ agents in a fixed order. All turns below take a favorite remaining ordinary good.

1. Give $A$ one turn.
2. Repeat the order $A,B$ for $q-2$ rounds, visiting each member of $B$ once per round.
3. Give $H$ one turn.
4. Visit $B$ in its fixed order for two more rounds.

This uses $1+(q-2)N+1+2(N-1)=qN$ ordinary goods. A pick in position $t$ among all ordinary picks is worth at least $a_{i,t}$ to its recipient $i$.

**Comparisons involving $H$.** The $q-1$ turns of $A$ occur in positions $1,2,2+N,\ldots,2+(q-3)N$. Term by term these are no later than $1,1+N,\ldots,1+(q-2)N$, so $A$ gets value at least $S_A$. A member $i$ of $B$ picks in each of the first $q-2$ rounds no later than positions $1+N,\ldots,1+(q-2)N$. Her final two goods cover $a_{i,1}$ by the pair test, giving at least $S_i$ in total. Thus all these agents cover either good held by $H$.

In the other direction $x$ covers any $q-2$ ordinary goods for $H$, enough against $A$. After one deletion from a bundle of $B$, at least one of the two final picks remains. The ordinary pick of $H$ precedes and covers that good, leaving $q-2$ others.

**Comparisons among ordinary recipients.** Agent $A$ can pay for each surviving pick of a member of $B$ in the first $q-2$ rounds using her own pick in that round. Her unused picks cover the surviving final picks because all her picks occurred before those rounds and both sides have $q-1$ goods after the deletion.

For a member of $B$ comparing to $A$, pay for each surviving pick of $A$ after her first two using the observer's pick in the preceding round. If $e\le2$ of those first two survive, the observer has $q-(q-2-e)=2+e$ unused picks. These cover the $e$ remaining goods by the pair test. Finally, between two members of $B$, match each surviving pick after the first round to the observer's pick in the preceding round. If the first pick survives, the observer has two unused picks to cover it. This proves the second part of the theorem.

## All totals through $3n-2$

Fix one agent who ranks $x$ first. If $m\le 2n-1$, assign her $x$ alone. For the other $N$ agents there are at most $2N$ ordinary goods. When there are at most $N$, give each good to a different agent. Otherwise give $2N-(m-1)$ agents one favorite pick each, then distribute the remaining goods in pairs to the rest. Each ordinary singleton recipient chose before all pairs were assigned and a pair recipient passes the pair test.

Now let $2n\le m\le 3n-2$. Set $k=3n-m-2$, so $0\le k\le n-2$. Keeping the fixed agent in reserve, ask $k$ different other agents in succession to take their best remaining ordinary pair if its value reaches their value for $x$.

If all agree, the remaining $n'=n-k$ agents have $m-2k=3n'-2$ goods. Apply the preceding result with $q=3$ since the fixed agent remains. Its bundles have at most three goods. Each earlier pair holder covered $x$ and chose a best pair while all the later ordinary goods were still available, so she passes all comparisons. Later ordinary pair or triple holders can cover any single ordinary good. A singleton recipient values $x$ at least as much as an ordinary pair by the $S_i$ threshold, so the pair test covers even earlier single goods. If $x$ is paired, take the fixed agent as $H$ so she too covers every single good.

At the first refusal give the refusing agent $x$ alone. Complete a total of $k$ ordinary pairs by having as many remaining agents as necessary choose their favorite available pairs without a threshold. The remaining $n-k-1$ agents have exactly $3(n-k-1)$ goods. Apply the lemma to them with any three equal classes. The singleton holder passes comparisons to triples because every pair from a triple was available at her refusal. Each pair holder chose before the triples were formed. The pair test covers comparisons to pairs, since the singleton holder too values $x$ above an ordinary pair and hence above every single ordinary good. This completes the proof.
