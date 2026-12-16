# Complete EFX by exchanging goods and shifting bundles

Can every finite set of indivisible goods be divided among agents with nonnegative additive valuations so that nobody envies another bundle after **any one good** is deleted from it? All goods must be assigned. Deletions of goods that the observer values at zero count as well.

These notes give direct mathematical proofs for several classes of instances. **The unrestricted additive conjecture remains open here.** The arguments use no computational case search. For background see [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) on four additive agents and [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) on small numbers of extra goods.

Write $n$ for the number of agents and $m=n+k$ for the number of goods. An agent passes the pair test on a set of goods if she values any two distinct goods in that set together at least as much as any one good in it.

## Five extra goods

At $k=5$ two separate guarantees illustrate how the proofs work.

* [Exchanging pairs](Triples.md) suffices if two agents pass the pair test on all goods and one further agent is additive. All remaining agents may even have arbitrary monotone valuations.
* [Overlapping exceptional goods](Overlap.md) permits each agent to exclude her own two highest-valued goods from the pair test. Ten or more additive agents suffice, even when their excluded goods coincide.

The first proof lets an agent who would object to a future triple take a pair from the unassigned goods. The second counts shared marks and resolves the case where a single contested good could repeatedly reappear during exchanges.

## More general results

| Hypothesis | Guarantee |
| --- | --- |
| $1\le k\le2n$ and $\lfloor k/2\rfloor$ additive agents pass the pair test, with one additional additive agent when $k$ is odd | [Complete EFX with bundles of size at most three](Triples.md), even with arbitrary monotone preferences for the remaining agents |
| $k\ge5$, each additive agent passes the test outside her top $r$ goods, $r\ge2$ | [Complete EFX for $n\ge(2^r-1)(k-2)+1$](Overlap.md), with a weighted version for differing numbers of exceptions |
| One exceptional good, bounded spread of ordinary values and a condition on the last $n-1$ goods | [An owner and allocation for any total number of goods](Outlier.md), with a separate average-value test requiring no common order |
| Goods arrive singly or in pairs, with at most one dissenter per block from the rule that new goods rank below all old goods | [Extension of any initial EFX allocation](Pairs.md), preserving each old bundle and weakly improving all utilities |

The [four-agent obstruction](Obstruction.md) shows why the last guarantee cannot simply allow a different dissenter for each of the two goods in a pair. Its explicit EFX allocation separates failure of the preservation requirements from failure of existence.
