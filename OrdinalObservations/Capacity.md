# The exact cost of taking a probability

Use the compact tape law from [Basis](Basis.md) and the first-player winning predicates of [Games](Games.md). Call their class $\mathcal G$. A program may read the displayed input as a tape. No real oracle other than that input is available to it. The universal index set on integers is $W$.

**Theorem.** The following three sets of numbers in $[0,1]$ coincide.

1. Inner measures of arbitrary $\mathcal G$ events.
2. Probabilities of measurable $\mathcal G$ events.
3. Numbers whose strict lower rational cuts belong to $\mathcal G$.

Every such value can be attained by an ordinary relatively open threshold. The least oracle degree for uniform evaluation of inner measures and the greatest degree of an individual probability are both exactly $W$. On the original Gaussian space the same greatest degree holds for raw measurable tests of the lower power. The analogous outer-measure result uses complements of $\mathcal G$ events and strict upper cuts.

## Positive occurrences are enough

A game predicate can be combined with arbitrary finite strings of number and real quantifiers, conjunctions and disjunctions as long as the game predicate occurs positively. A challenge chosen by the second player checks a conjunction or a universal assertion. A choice by the first player checks a disjunction or an existential assertion. At the leaf enter the specified open game. Arithmetic side conditions may occur in either polarity. This follows directly from the rules in [Games](Games.md). Real parameters passed on from earlier moves are available throughout.

For an arbitrary winning event $A$ write $\mu_*(A)$ for the supremum of the measures of its measurable subsets. By inner regularity on the compact tape space, proved in [Uniform access](Truth.md),

$$
\mu_*(A)>q\iff
\exists C\ \big[\ C\text{ is a compact code},\ \mu(C)>q,\
\forall x\ (x\notin C\ \lor\ x\in A)\ \big].
$$

Here a compact code is a binary subtree and its set of paths is understood. All the conditions other than membership in $A$ are arithmetic, since the finite-depth masses are uniformly computable in a fixed finite jump. The one occurrence of $A$ is positive. Thus the right side is a **single open game**, uniformly in the event code and rational. In operational terms the first player supplies a compact subset, and the second may challenge its mass or a point in it. No single measurable choice of winning strategies on all the points is assumed.

Conversely for a lower cut in $\mathcal G$ use

$$
F(u)<p\iff\exists q\in\mathbb Q\quad F(u)<q\ \land\ q<p .
$$

This is a game predicate and an ordinary relatively open set. The numerical oracle $W$ gives arbitrary precision by querying the lower cut on rational grids. The event constructed in [Games](Games.md) attains its degree by the separated digits. The raw upper bound uses the same compact-code argument on the fair tapes for the Gaussian law from [Uniform access](Truth.md). Passing from a launch to an arithmetic name of the power can be expressed by an existentially supplied name with arithmetic correctness tests, up to a fixed null exceptional set. Changing a set on a subset of a completed null set preserves inner measure. The raw lower bound was already obtained by scaling. Finally $\mu^*(A^c)=1-\mu_*(A)$ gives the dual.

## Equivalent definition by increasing sets of reals

On integer inputs the same class is obtained by asking for membership in the least fixed point of a positive second-order rule on real codes. More precisely a rule defines $\Gamma(S)$ by a finite second-order arithmetic formula with a predicate for a collection $S$ of reals, used only positively in negation normal form. Queries may use real variables and effective tuple codings. Read the answer at a computable code for the integer.

For one direction the open-game winning positions are exactly such a fixed point. Code a finite history of real moves by one real. A position belongs if it is terminal winning or its allowed successors satisfy the existential or universal rule for the corresponding turn. This is the fixed point proved in [Games](Games.md).

Conversely iterate $\Gamma$ from the empty set, taking unions at limits. Positivity makes the iteration increasing. It stabilizes since the collection of possible elements is a set. A player claiming membership evaluates the defining formula by the finite game rules. At a leaf $S(y)$ begin again with the claim for $y$. Infinite evaluation loses for the claimant. When the claim is true use the least stage of entry. It is a successor. Evaluate the formula against the preceding stage. Every recursive claim reached under correct play has smaller entry ordinal, so the claimant wins in finite play. Outside the fixed point the other player keeps the assertion false by evaluating against the fixed point itself. An infinite play is then a successful defense. Finite successes are open by the same finite syntax argument as before.

Thus taking inner measure of such an inductively defined event preserves its one-sided definition on rational cuts, even if the iteration passes uncountably many stages. The compact witnesses themselves require only **real codes**.
