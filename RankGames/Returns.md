# Returning blocks at specified reflection points

Write $M_\alpha=H_{(\beth_\alpha)^+}$ as in [Stages](Stages.md). A block $B(\gamma,\xi,\eta)$ is the set of triples

$$
(i,e,\bar a),\qquad i<\xi,\quad \bar a\in V_\eta^{<\omega},
\qquad M_{\gamma+i}\models\varphi_e(\bar a),
$$

using matching arities. Require $\gamma>\eta$ to be a beth fixed point. Then $V_\eta\subset M_\gamma$. Malformed codes are rejected. The block remembers all assignments of the stated ranks, including assignments nobody has named.

**Theorem.** There is a fixed finite reflection test on beth fixed points with the following properties.

1. Above any prescribed bound there is a **least** point $\beta$ passing the test. There are closed unboundedly many passing points.
2. At **each** such $\beta$, for **all** $0<\xi<\beta$ and $\eta<\beta$, the block $B(\beta,\xi,\eta)$ recurs at starts cofinal below $\beta$ and unbounded above it.
3. For any infinite initial ordinal $\eta<\beta$, an earlier such start belongs to no subset of $\beta$ of size below $\eta$ definable in $M_\beta$ from a finite tuple in $V_\eta$.

This specifies a returning stage by a fixed finite condition in the ambient universe. It does not require a large cardinal axiom or give the stage an internal name in its own membership structure.

## The finite test

Let $R(\gamma,\xi,\eta,x)$ say that the start is permitted and the displayed block equals $x$. This is a **single ordinary set formula**. Form the relevant beth segment, the hereditary structures at those indices and their satisfaction tables on finite syntax. All structures in this construction are sets, and all the required witnesses exist by set recursion and Replacement. There is no satisfaction predicate for the universe in $R$.

Put

$$
E(d,\xi,\eta,x)\ \equiv\ \exists\gamma>d\ R(\gamma,\xi,\eta,x),
\qquad
C(\xi,\eta,x)\ \equiv\ \exists d\ [d\text{ ordinal and }\neg E(d,\xi,\eta,x)] .
$$

All bounds and indices are ordinals. Use as test agreement of $V_\beta$ with the universe on these three formulas and their subformulas, for all tuples from $V_\beta$. Fix expansions in the membership language with negation, conjunction and existential quantification. Agreement is expressible for this finite list by directly using each formula and its relativization.

To see that passing points exist above every bound, start above it. At each step bound the least ranks of witnesses for all true existential subformulas on tuples from the current rank. Replacement applies separately to the fixed formulas. Increase strictly past all these bounds and the beth of the current ordinal. At the countable supremum $\beta$, continuity and $\beth_\beta\ge\beta$ give equality. Every tuple occurs at a finite step and every needed witness at a later one. Induction on subformulas proves agreement. Limits of passing points pass by the same witness argument. Hence the class is closed unbounded and one can take the least member above a bound.

## Why the answer table returns

Fix $\xi,\eta<\beta$ as in the theorem and let $x=B(\beta,\xi,\eta)$. The structures being tested can lie well above $V_\beta$. Nevertheless $x$ belongs to $V_\beta$, because it consists only of offsets below $\xi$, integer syntax and finite tuples from $V_\eta$. Their ranks, including the ranks needed for tuples of unbounded finite length and the full set of triples, are bounded below the uncountable initial limit ordinal $\beta$.

For each $d<\beta$, $E(d,\xi,\eta,x)$ holds with witness $\beta$. Reflect it to $V_\beta$. Correctness of $R$ makes the resulting smaller witness an actual occurrence. If all occurrences were bounded, $C(\xi,\eta,x)$ would reflect to a bound $d<\beta$. Correctness of $E$ would make that bound genuine, contradicting the occurrence at $\beta$ itself. The argument allows the smaller starts to depend on both $\xi$ and $\eta$.

The theorem applies to entire families of graph statements by the translations in [Diagrams](Diagrams.md). Agreement at offset $i+1$ includes the winning predicate of [OpenGames](OpenGames.md) for offset $i$, by its uniform definition in the successor. Thus one recovers the complete intermediate game degrees alongside the graph degrees by asking for one extra offset.

## Why small lists miss all earlier returning starts

Suppose a returning $\gamma<\beta$ lies in such a list. Its index in the increasing enumeration is below $\eta$ since $\eta$ is an initial ordinal. That index belongs to $V_\eta$. The enumeration is available in $M_\beta$ since the list and its order have hereditary size at most $\beth_\beta$. Thus a finite tuple $\bar c$ from $V_\eta$ defines $\gamma$ in $M_\beta$.

By [Stages](Stages.md), satisfaction for $M_\gamma$ is then definable in $M_\beta$ using $\bar c$. It supplies the integer theory of $M_\gamma$ with constants for $\bar c$. By return at offset zero this is precisely the theory of $M_\beta$ with those same constants. Its ordinary halting jump would now be definable using those constants and hence reducible to that very theory by numeral substitution. This contradicts the halting diagonal.

## Exact test for recovery at a later stage

For $\alpha<\lambda$ the following conditions are equivalent.

* $D_\alpha$ is definable without parameters on the integers in $M_\lambda$.
* Some $\gamma<\lambda$ with $D_\gamma=D_\alpha$ is definable without parameters there.
* The least such $\gamma$ is definable without parameters there.

Indeed the earlier-stage evaluator of [Stages](Stages.md) reads the bits from a named start. Conversely, given the bit predicate, minimize the ordinal among earlier stages agreeing on all sentence codes. The index $\lambda$ itself is available by the beth list. This gives the three implications. The [probability version](Probabilities.md) shows why naming **some** representative is the right criterion, even when the original index has no definition.
