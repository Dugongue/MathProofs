# Every monotone diagram of enumeration degrees occurs by naming variables in Hilbert's tenth problem

Fix $d$ independent variables. For each subtuple indexed by $I\subseteq\{1,\ldots,d\}$ prescribe a set $S_I$ so that $S_J$ is enumeration reducible to $S_I$ whenever $J\subseteq I$. There exists **one regular Noetherian factorial domain**, a localization of $\mathbb Z[t_1,\ldots,t_d]$, with both of the following properties for every $I$ at once.

* The sets of natural numbers Diophantine using $t_I$ are exactly the sets enumerable from positive information about $S_I$.
* Hilbert's tenth problem naming $t_I$ is computably one-one equivalent to the universal set for enumeration from $S_I$.

For example, one can arrange that each newly named coordinate raises the Turing degree by one jump. One can instead arrange that **no proper subtuple changes the degree**, while naming all coordinates gives the jump of any prescribed oracle.

The [proof](Proof.md) also shows that adjoining an algebraic parameter to a characteristic-zero domain does not increase the one-one degree or change the Diophantine subsets of the natural numbers. The number of strict increases along nested parameter sets is therefore bounded by transcendence degree, and the first example attains the bound.

**Scope.** The rings in the realization theorem need not be computably presented or finitely generated as rings. The monotone assignments concern designated independent coordinates. No classification of arbitrary tuples by their transcendence degrees is asserted.

**Status and sources.** Written proof, without formal verification or independent audit. The argument for removing parameters extends [Ganz, Proposition 5.17](https://hexagonmath.org/pdf/2612.00860v1) from fields to domains and allows an existing parameter tuple. The realization theorem uses the rational case of [Jaswal and Ryan, Theorem C](https://hexagonmath.org/pdf/2612.01489v1) and the Davis–Putnam–Robinson–Matiyasevich theorem.
