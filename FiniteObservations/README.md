# Finite observations and exact witnesses

When does a longer block permit the first extra message? A single binary tensor can record the answers at three different lengths. The same codes also parametrize a locus of stable-bundle maps and the settings at which a bank of three-mark sensors fails to identify a control problem.

## One tensor, three questions

Let $J$ be a finite confusability graph with a specified independent alphabet of $R$ letters. Let $n_*$ be the first length at which the strong power admits more than $R^n$ messages, with infinity allowed. For every positive $l$ the construction in [Section 6 of the transfer proof](Witnesses.md) gives a binary tensor $T_l$ of flattening rank $b$. At **every** grouped power $a\ge1$ the following tests agree.

| Rank of $T_l^a$ equals $b^a$ | First extra message | Equivalent witness |
|---|---|---|
| Complex border rank | $n_*\le4l$ | A code at length $4l$ |
| Ordinary complex rank | $n_*\le2l$ | A code at length $2l$ |
| Rank with integral factors | $n_*\le l$ | A code at length $l$ |

A code here means one with exactly one message above the pure baseline. When $l<n_*\le2l$, ordinary rank attains the bound over every field and locally at every prime. Integral rank can still exceed it by at least $(b^a)^{1-\epsilon}$ simultaneously for all $a\ge\lceil4/\epsilon\rceil$ after polynomial padding for each fixed $0<\epsilon<1$. The construction is polynomial in the explicit graph at length $4l$, which can be very large.

For a concrete instance take the five-cycle and $l=1$. There are no three-message codes at length one and exactly ten five-message codes at length two. Thus the array passes the first two tests and fails the third. The length-two incidence chart has ten points. There are exactly ten bad settings for the associated bank of sensors.

## Proofs and dependencies

1. [The transfer theorem](Witnesses.md) proves the table and the correspondence with sensor settings and Hom incidence. It also gives a quantitative converse for learning when no bad setting exists.
2. [Moving one path endpoint](Capacity.md) proves an equivalence with uniform computation of Shannon capacity. The graphs agree on large induced decks and on entire lists of nearly optimal codes through any prescribed computable horizon under the finite promise.
3. [Dense changes and delay](Delay.md) constructs actual pairs with capacities $R$ and $R+\delta$ and $n_*$ of order $R/\delta$ on the positive side. The two graphs differ on just two adjacency bits. For every fixed degree at least two the attainable changes are dense in the unit interval across pairs.
4. [Rank over fields and the integers](Rank.md) proves the quantitative product and direct sum inequalities, the integral undecidability result and a binary border-rank test. It supplies the three factors used in the table.
5. [Decomposition schemes and stable quotients](Incidence.md) realizes an affine witness scheme and all its Cartesian powers in specified charts. It gives a version where nonreducedness encodes satisfiability even when optimal decompositions are supplied.
6. [Renewal clocks and control](Control.md) gives the exact three-row identification criterion and arbitrarily high exponents in the information cost of learning. It proves the statistical results used in the transfer theorem.
7. [Finite examples and reproducible checks](Checks.md) contains four independent Python programs. They check small cases and identities. The general results rely on the mathematical arguments.

## What the results separate

There are countably many finite graphs. Density of exact changes and long delays alone give no undecidability theorem for graph capacity. The unconditional computability obstruction here concerns **integral tensor factors**. The geometry concerns incidence inside smooth moduli spaces, with ranks allowed to vary on a fixed curve. The certified border-rank examples retain the asymptotic rank given by their degeneration. The learning theorem uses a small ternary prior and separate training traces. Its capacity estimate tends to zero with the information budget.

These are research proofs with finite computational checks. No formal verification or claim of priority is made.
