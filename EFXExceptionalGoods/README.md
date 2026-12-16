# Complete EFX with exceptional goods and different rankings

Given $n$ agents and $m$ indivisible goods, can we allocate every good so that no agent prefers someone else's share after removing any one good from that share? We require the comparison even when the removed good is worth zero to the observer. This is the strong form of envy-freeness up to any good (EFX).

These notes give direct mathematical arguments. **Unrestricted additive EFX remains open here.** Unless otherwise indicated, values are nonnegative and additive. There is no limit on the number of distinct goods types.

## A good of arbitrary value in every row

Set aside one good. For each agent $i$ let $\ell_i>0$ and $M_i$ be her smallest and largest values for all the other goods. Write $H=2^{n-1}-1$. For $n\ge2$, complete EFX exists whenever
$$
 M_i/\ell_i\le 1+\frac{1}{n(3n+4H)}
 \qquad\text{for every }i .
$$

The good set aside can be worthless to one person, the most valuable item to another, and anywhere in between for everyone else. No agreement on rankings is needed. The bound on the other values is restrictive, especially for large populations.

The proof has three parts.

1. [Matching and rounding](Classes.md) assign exceptional goods and convert supporting prices into integer numbers of ordinary goods. This also gives a result with a wider spread of values if the agents share a bottom part of their rankings.
2. [Choosing bundles with replacements](Reserve.md) handles the goods left over from rounding. An early recipient can choose a bundle anticipating later exchanges. This removes any need for a shared bottom ranking. Up to $n$ exceptional goods can have arbitrarily high values provided each ranks above or ties every ordinary good in every row.
3. [Arbitrary values and contested goods](Arbitrary.md) removes the last ranking restriction for one exceptional good. It also treats several exceptional goods that attract enough high bids. The proof uses the picking rules in [Drafts](Drafts.md).

## Other ways to obtain EFX

**A bounded number of extra goods.** Write $m=n+k$ with $k\ge1$. Select some additive agents. In row $i$ of this group, exclude the $r_i$ highest-valued goods and require that any two distinct remaining goods together cover any one remaining good. If
$$
 \sum_i 2^{1-r_i}>k-1,
$$
then [the exchange argument](Exchange.md) gives complete EFX. The other agents can even have arbitrary monotone valuations. No restriction is placed on overlap among the excluded sets. With five extra goods it suffices to have nine such agents excluding two goods each, or seventeen excluding three each.

**Delayed turns.** [Drafts](Drafts.md) gives sufficient conditions for reserving valuable goods in exchange for missing initial turns. It also shows when only the first choices in a draft need to be checked. One consequence allows each good to be worth more than the sum of the two cheapest goods in at most one row, with no bound on how many such goods an agent can have.

## A limit on extending a given allocation

[The cost of keeping old bundles intact](Paths.md) gives a four-agent example in which two arrivals force an old bundle to split even if every agent is allowed to lose utility. The best EFX approximation factor with intact bundles on that instance is exactly $\sqrt{2/3}$. Moving one old good out of its bundle restores exact EFX. This distinguishes an obstruction to a proof strategy from a counterexample to EFX itself.

For related results see [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) on arbitrary monotone valuations and [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) on four additive agents and up to nine goods. The notes make no claim of priority.
