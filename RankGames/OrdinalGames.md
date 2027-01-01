# One terminal formula and truth in the universe of sets

The game lasts $\omega$ turns. The players alternately choose strictly increasing beth fixed points, above an optional starting bound. At the end put $\theta$ equal to their supremum, again a beth fixed point. All plays are sets, though the moves range over a proper class. A strategy here is a definable rule on finite histories, allowing set parameters. No general determinacy principle for class games is used.

There is a **single first-order terminal test**, with integer input $e$, in the full diameter graph of dimension $\theta$. For any particular sentence $\varphi$ of set theory, use its syntax number $e$. Player I wins if the test holds and II wins otherwise.

**Theorem.** For each sentence $\varphi$, I can force a win if $\varphi$ is true in the universe, and II can force a win if it is false. The winner can use a tactic depending only on the last move, with a fixed opening if needed. Either player can force simultaneous correctness for any prescribed finite list of sentences. The accuracy statement also holds for all assignments from a prescribed set rank in that list of formulas.

This is a theorem scheme in classical set theory. It gives a translation for each formula and no internal truth predicate for the universe. The distinction is essential to the nonuniformity result below.

## The terminal test

By [Stages](Stages.md), the largest cardinal of $M_\theta=H_{\theta^+}$ is $\theta$. The subdomain of hereditary size strictly below it is exactly $V_\theta$. It is a set in $M_\theta$ and so is its first-order satisfaction table with all finite assignments. Ask for satisfaction of the input sentence there, rejecting malformed syntax. [Frames](Frames.md) translates this single formula, with integers represented by the interpreted natural numbers, into graph language. Equivalently the terminal test evaluates the membership interpretation of the **strictly supported** graph at the same dimension. It is crucial that the interpreter has access to the larger domain.

## A tactic for either side

Fix a finite list, close under subformulas and write universal quantification using negation and existence. For each ordinal $\delta$ consider each existential subformula on every parameter tuple in $V_\delta$. Whenever the assertion is true in the universe, take the least rank bound containing a witness. For this fixed finite list, each assertion is used directly as a formula. Replacement bounds all the resulting ordinals by a single ordinal $b(\delta)>\delta$.

On each turn play the least beth fixed point above $b(\delta)$ and the prescribed starting rank, where $\delta$ is the previous move or the starting bound for an opening. Fixed points exist above every ordinal by countably iterating the beth function from a larger ordinal and using continuity, stopping early at equality if necessary. Along a play following this tactic, every finite tuple of parameters in $V_\theta$ is in some $V_\delta$ before a later response. Every true existential assertion from the list about that tuple has a witness below $\theta$. Induction on the subformulas gives agreement of $V_\theta$ with the universe for the whole list. This argument is independent of which side uses the tactic. Two opposing winning strategies cannot coexist, by recursion along the natural numbers.

The same construction handles each fixed sentence of the class graph of [Support](Support.md). Translate it into membership by [Diagrams](Diagrams.md). At a beth fixed point the translation is evaluated in $H_\theta=V_\theta$. Thus for any finite list of class graph formulas, even with a set of old tuple records, either side can force the strictly supported terminal graph to give all the correct answers.

## Exact criterion for definable tactics

A class of ordinals is closed unbounded if it is unbounded and contains suprema of increasing nonempty set sequences from it with no last element. For any specified definable set-theoretic condition on the terminal ordinal, a given player can force that condition by a definable strategy **if and only if** it holds on the cofinality-$\omega$ points of some definable closed unbounded class of beth fixed points above the starting bound.

Sufficiency follows by always playing a larger member of the class. For necessity, close ordinals under the responses of the given strategy to all legal finite histories below them, including any opening, and under passage to the next strictly larger beth fixed point. The limit closure points above the starting bound form a definable closed unbounded class. Indeed each step bounds a set of values by Replacement, countably many strict enlargements give a closure point, and each finite history below a limit already occurs below some earlier bound. The next-fixed-point condition makes the closure points limits of beth fixed points. At any such point of countable cofinality the opposing player can drive the moves cofinally to it, using a fixed cofinal sequence and staying below it. The strategy cannot escape that bound. Hence the condition holds there. This also replaces any such strategy by a rule using just the last move.

## Why no fixed family of tactics suffices

Suppose one first-order formula of pure set theory, with an arbitrary set parameter slot, could describe a winning strategy for whichever player wins, for every integer instance. Include the side and integer as further inputs. Whether a parameter gives a legal winning strategy for I is itself first-order expressible. Quantify over finite histories and set-coded infinite plays, and use the uniform terminal satisfaction test for **set** structures. Existentially quantifying the parameter would define truth for the universe on all sentence codes without parameters. Indeed on the false instances II has a winning strategy, so none can pass for I.

For clarity, if $T$ were that definition, form a formula of a number $x$ denying $T$ of the code obtained by substituting the numeral for $x$ into the one-variable formula coded by $x$. The finite substitution on syntax is arithmetically definable. Substituting this very formula's number gives a sentence equivalent to the denial of its own truth, an impossibility.

In particular no finite menu works, and no fixed bound on quantifier nesting of the defining formulas works even with arbitrary set parameters. For a fixed depth, satisfaction on that fragment is uniformly definable. At depth zero evaluate the finite Boolean syntax on the atomic facts. At the next depth evaluate each outermost quantified piece by the previous definition on its body and take the finite Boolean combination. Finite parameter tuples can be packed into one set. This would give the forbidden uniform family.

The theorem concerns definable strategies for each individual instance. It neither postulates a set of all class strategies nor treats the resulting scheme as an ordinary set-sized oracle.
