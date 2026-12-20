# Short zero-error codes beyond prefix rules

Two proposed answers to questions in [D. Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, version 1](https://hexagonmath.org/pdf/2612.02558v1). Both are informal mathematical proofs.

1. [Three walks beat the optimal return rule](ThreeWalks.md) answers the first question of Chapter 24. A cyclic choice among three disjoint blocks gives a strict asymptotic improvement over the best rule based on returning to zero along one prefix. It also improves the upper constant in (21.3). The exact constant remains open.
2. [Auxiliary channels](AuxiliaryChannels.md) answers the necessity question in Section 23.2 negatively. A join preserves short optima despite violating an endpoint test. Two competing alternatives also give a change from bounded to logarithmic delay at imbalance four.

The first argument counts balanced patterns whose specified coordinates can depend on the word. The second bounds partial codes by averaging over a shifted distribution of signs. Each proof identifies which applications use estimates from the preprint.
