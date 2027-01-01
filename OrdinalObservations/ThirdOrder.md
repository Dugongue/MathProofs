# One probability complete for existential third-order arithmetic

Let $E$ be the set of true sentences of the form $\exists Z\,\varphi(Z)$, where $Z$ ranges over arbitrary collections of reals and $\varphi$ is a full second-order arithmetic formula allowed to query $Z$. Tuples and several collections are combined by tags. Write $\Sigma^2_1$ for this class, $\Pi^2_1$ for its dual and $\Delta^2_1$ for their intersection. These superscripts refer to types. In particular $\Sigma^2_1$ differs from the countable-witness class $\Sigma^1_2$.

**Theorem.** For the unrestricted [smooth pair constraint](Replies.md) the inner probabilities on the calibrated space are precisely the reals in $[0,1]$ with $\Sigma^2_1$ strict lower rational cut, allowing the indicated program prefixes. They are all attained on Borel events. The greatest individual degree and the least uniform evaluation degree are both $\deg_T(E)$. One raw Gaussian probability of the five-body lower power attains this degree. It strictly exceeds the repeated-visit degree $W_\infty$ of [Recurrence](Recurrence.md).

## A universal formula at fixed type

The truth of a variable second-order formula in a given $Z$ can be checked using one more collection of reals. Store the truth values of all subformulas on all assignments, coding finite tuples of sets and numbers by reals. The requirements at truth-functional symbols and quantifiers are second-order conditions in the table and $Z$. Finite syntax induction gives a unique correct table. Thus $E$ is itself $\Sigma^2_1$, uniformly universal by substitution of numerals, and is not $\Pi^2_1$ by the diagonal argument. More explicitly, if the universal relation had its complement in the same class, negating it on the diagonal would give a section missing from its own list.

Two-sided integer predicates at this type are closed under arithmetic operations and ordinary Turing reductions. For countably many bit claims supply one collection containing the proposed answers and the positive certificates in the appropriate polarity, and check every certificate. Hence every $\Delta^2_1$ set of integers has degree **strictly** below $E$. Otherwise $E$ would itself have both descriptions.

## Probability comparison at fixed type

For a $\Sigma^2_1$ event $A$, inner mass greater than $q$ is witnessed by a compact code of mass greater than $q$ whose every point belongs to $A$, as in [Capacity](Capacity.md). This time we must move a collection quantifier past the points of the compact set. For each point choose a witnessing collection. One collection of reals stores all the chosen collections as sections indexed by the point, since a pair of reals is coded by one real. The remaining test is second order. Conversely the sections of such a certificate prove the containment. This is an ordinary choice argument, with no requirement that the chosen family be measurable.

For a number with a $\Sigma^2_1$ lower cut, the predicate $F(u)<p$ uses only a rational witness and the defining formula of the cut. It belongs to the same class and is relatively open. By [Replies](Replies.md) the fixed smooth pair constraint expresses it on the power tape. Apply this to the separated digit series $p_E$ in [Basis](Basis.md). Its lower cut uses a finite list of positive certificates. The degree is exactly $E$, and scaling by $d$ as in that proof gives the raw statement. For the raw upper bound one uses fair Gaussian tapes as in [Truth](Truth.md). The input tape on the compact power set is read through the inverse of the explicitly given embedding $g$. These are exact predicates on the real input.

## Strictness over recurrence

For an effective game on Baire moves, a strategy is a collection of reals coding its graph on finite histories. Being a winning strategy for the infinitely-many-reports objective is a second-order condition in that graph, quantifying over all plays. Thus $W_\infty$ is $\Sigma^2_1$. Its complement has the same description with a defending strategy once determinacy is established. Here is a direct proof for this objective.

Mark the positions reporting success, inserting forced positions so every play is infinite. For a set $X$ let $P(X)$ contain the positions where the first player can force the next position into $X$ in one move, using existential or universal successor quantification according to turn. Write $\operatorname{Reach}(Y)$ for the reachability winning set with target $Y$, including immediate hits. It is determined by the construction in [Games](Games.md). Descend from all positions by

$$
X_{\alpha+1}=\operatorname{Reach}(\mathrm{Marked}\cap P(X_\alpha)),
\qquad X_\lambda=\bigcap_{\alpha<\lambda}X_\alpha .
$$

Monotonicity makes the sequence decreasing. It stabilizes by cardinality. At the fixed point the first player can reach a mark, force one further move back to the fixed point and repeat forever.

Outside it every position has a least removal stage, necessarily a successor $\alpha+1$. The second player can avoid $\mathrm{Marked}\cap P(X_\alpha)$ forever. Follow that policy until a mark is encountered. At that mark the second player can ensure the following position lies outside $X_\alpha$, because the mark was outside $P(X_\alpha)$. Start again with strictly smaller removal stage there. There is no infinite descending sequence of ordinals, so this allows only finitely many marks. This proves determinacy, hence $W_\infty\in\Delta^2_1$ and $W_\infty<_T E$.

## A stronger closure under well-founded truth recursion

The comparison extends beyond an integer list of computably presented orders. Let a relation on a definable domain of reals be given by a second-order formula with no extra parameters. Include the domain formula in its code. Validity here means absence of an infinite descending sequence. It is second-order expressible for a fixed formula, since a sequence of reals can be stored in one real. For varying formulas use the satisfaction tables above.

On every valid relation evaluate at each point the full second-order truth relation with real assignments, allowing queries to the preceding truth rows. A query outside the predecessor domain returns false. Formally the named predicate at a point takes a real coding a predecessor, a sentence code and an assignment. Each row and the whole collection of rows are sets of reals. For invalid relations put all rows zero. This includes relations much longer than countable well-orders. For example the strict comparison by order type on codes of countable well-orders is well founded of height $\omega_1$. Comparison is expressible by the existence of an isomorphism to a proper initial segment.

There is one collection coding the entire table for **all** such formulas and domains. Its correctness is checked by second-order conditions with that collection as predicate. Include ordinary satisfaction for the defining formulas, validity bits, and the compositional truth clauses at every point and assignment. Existence follows by well-founded recursion on each valid relation, uniqueness by the same induction and induction on finite syntax. A uniform integer query about this table, for example truth at any arithmetically specified point or the truth of a second-order sentence with the whole table named, has both $\Sigma^2_1$ descriptions. Guess the unique correct table, include a satisfaction table for the final query and ask for the indicated bit. Hence even the complete integer theory with this entire collection named has degree strictly below the single probability above.

No enumeration of arbitrary sets of reals by reals was used. The third-order existential quantifier is precisely where such a collection is permitted.
