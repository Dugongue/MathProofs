# Why two different dissenters can force a loss

The [pair extension theorem](Pairs.md) keeps every old bundle intact and ensures that every agent weakly gains. What happens if each of the two new goods has its own exceptional agent?

**Proposition.** With different exceptions, a complete EFX extension can require a utility loss if the original bundles must stay intact, even with four strictly positive additive agents.

## An instance

There are four old bundles $S,T,D,E$, each containing two goods. The entries under those letters are **totals**. Each agent assigns half the total to each good of the bundle, with one exception. Agents $d,e$ each value the two goods of $T$ at 200 and 20 respectively. The last two columns give values of two new individual goods.

| Agent | Old bundle owned | $S$ | $T$ | $D$ | $E$ | $g$ | $h$ |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| $p$ | $S$ | 200 | 260 | 160 | 290 | 80 | 20 |
| $j$ | $T$ | 200 | 260 | 300 | 180 | 20 | 80 |
| $d$ | $D$ | 20 | 220 | 240 | 20 | 160 | 2 |
| $e$ | $E$ | 20 | 220 | 20 | 240 | 2 | 160 |

The initial allocation is EFX because the largest old singleton in each row is worth at most the agent's initial utility. Only $d$ ranks $g$ above any old good, and only $e$ ranks $h$ above any old good.

## Why the two guarantees conflict

Suppose an EFX allocation keeps all old bundles intact and nobody loses value. The two new goods together are worth less than every agent's original utility in her own row. Each agent must therefore receive exactly one old bundle.

Agent $d$ must get $D$ or get $T$ with $g$. Likewise $e$ must get $E$ or get $T$ with $h$.

* If $d$ gets $T$ with $g$, then $e$ gets $E$. Agent $p$ can get at most 220 from $S$ or $D$ with at most $h$ added. Yet deleting a new good from the bundle of $d$ leaves at least 260 to $p$.
* If $e$ gets $T$ with $h$, then $d$ gets $D$. Agent $j$ can get at most 220 from $S$ or $E$ with at most $g$ added, below her original utility of 260.

Thus $d,e$ keep $D,E$. Neither new good can go on $T$. With $g$ there, deleting the 20-valued old good leaves at least 360 for $d$, whose own value is at most 242. The argument with $h$ and $e$ is identical.

If a new good goes on $D$, then $j$ must cover 300 after a deletion. She has either bare $T$ or $S$ with at most one new good, worth at most 280. If a new good goes on $E$, agent $p$ must similarly cover 290 but has at most 280.

Hence both additions go on $S$. Whichever of $p,j$ gets bare $T$ values it at 260 and values $S$ with her preferred addition at 280. Deleting the other addition violates EFX.

## A complete EFX allocation

Give $S$ with both new goods to $p$, give $D$ to $j$, give $T$ to $d$, and give $E$ to $e$. The first two agents receive value 300 each, enough to cover every deletion. The last two receive 220 and 240. They value the enlarged $S$ at only 182 even before deletion, and every old singleton is worth at most 200 to them. Thus EFX holds with all old bundles intact. Agent $d$ loses 20.

This rules out a specific strengthening of the extension theorem. It leaves unrestricted additive EFX open.
