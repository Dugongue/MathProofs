# Finite adaptive strategies from p-adic limits

Fix a prime $p$. A hidden $x\in\mathbb Q_p$ is either zero or nonzero. For every integer $i$ one may ask whether $v(x)<i$, using $v(0)=+\infty$. The complete word of threshold bits recognizes zero. Yet no finite tree does so, since any finite set of thresholds misses all sufficiently large finite valuations. Under the promise that every nonzero value has valuation below nine, one threshold suffices.

## Result and language

Allow finite tuples of hidden field and integer variables. Designs, binary questions and replies can all use field and integer parameters. There are finitely many types with domains depending on the design. Question prices are fixed nonnegative integers by type. Use the quantifier-free predicates of [affine valuations and integer scales](../ValuationScales/Valuations.md). These include rational affine forms in field variables, zero tests, valuation comparisons, finite angular components, product power predicates, and linear comparisons and congruences on integers and valuations. A finite linear valuation test is false at any listed zero factor.

**Theorem.** One can decide whether an allowed design with nonempty legal worlds admits a finite adaptive tree at a given budget, without any limit on the number of zero-price questions. One can also decide the same problem with no price bound and compute the minimum feasible price when finite. With integer design parameters left free after existentially quantifying field design parameters, the successful design set is effectively Presburger definable for each of the two decision questions.

The [implementation](Source.md) handles one hidden field coordinate and no external design. It permits integer and field parameters at every query and reply. The general finite-dimensional construction is proved below. The decisions are mathematical results with an executable special case.

## The compact decision principle

For a fixed design, complete each legal world to a bit record containing every question outcome and the validity bit of every reply. Take the closure in the compact product of discrete bit spaces. A particular finite tree succeeds on a clopen set of records, hence works on the closure if it works on ordinary worlds.

As in the [free observation theorem](../FreeRealStrategies/README.md), the paid-budget problem is equivalent to the following test. For each limiting record, one finite tree using only paid questions must work on all limiting records having the same full free word. Necessity follows by fixing the free bits. Conversely the failure set of each proposed paid tree projects to a closed set of free words. Wherever the tree works on a whole fiber, there is a finite free neighborhood on which it works. Compactness gives a finite subcover and a finite free scan. With no price bound, mark all questions free and ask for a common reply on each fiber.

Thus it suffices to represent the legal limiting records by finitely many kinds of parameters with definable admissibility and evaluation. Agreement on all free questions then uses ordinary quantification. Existence of a paid tree on a class is first-order by recursion on budget. Choose one reply valid throughout the remaining class or choose an affordable positive-price question and require both subclasses to be solvable with the residual budget. In particular the two subproblems share the actual selected question.

## A scalar description

For a nonzero $y$ write $\operatorname{ac}_m(y)=p^{-v(y)}y\bmod p^m$. Choose $m\ge1$ at least the unit precision of every test and at least $2v(n)+1$ for every $n$th-power test, as in the [power criterion](../ValuationScales/Valuations.md). Let $r$ be the least common multiple of all congruence moduli and power exponents, taking one for the empty list.

Every limiting record is obtained in one of the following ways.

* Take the value at a point $c$.
* Put $x=c+\delta$ with $k=v(\delta)$ tending to $+\infty$.
* Put $x=\delta$ with $k$ tending to $-\infty$.

In the last two cases fix $\operatorname{ac}_m(\delta)=u$ and $k\bmod r$. To see completeness, extend the inverse images of finite neighborhoods of a limiting record to an ultrafilter of legal worlds. If it contains a bounded ball, compactness of that ball gives a limit $c$. At $c$ the ultrafilter chooses the point itself or a punctured approach. Otherwise valuations tend to negative infinity. In either punctured case one of finitely many unit and residue pairs is selected.

For each particular parameter choice, evaluate an affine form $ax+b$. Near $c$, if $ac+b\ne0$, its valuation and angular component eventually equal those at the center. If $a=0$, use the constant itself, including zero. Otherwise at a vanishing center the form is $a\delta$. At infinity every form with $a\ne0$ has the leading data of $a\delta$. Such a form has valuation $k+v(a)$ and angular component that of $au$. Valuation sums have the form $C+ek$. In an inequality or equality, a nonzero slope determines the limiting result. At slope zero only $C$ matters. Congruences use the stored residue. To test an $n$th power of a nonzero product, replace each moving factor by $au$ and restore the total valuation shift modulo $n$ by a constant power of $p$. Zero factors are treated separately.

These rules are definable in the same language. They give eventual truth at every fixed parameter tuple, hence simultaneous truth on every finite list. Conversely each proposed germ marked legal gives a limiting record by taking $\delta=p^ku$ along the prescribed residue class. No uniform threshold in the query parameter is needed. The example of zero detection uses exactly this distinction.

## Several coordinates and integer scales

Write the field forms appearing in the finite input as
$$
L_j(x)+B_j(t)
$$
where $L_j$ is the fixed rational linear part in the hidden tuple and $B_j$ depends only on external parameters, including the design. The hidden integer tuple is $y$. The following data replace the scalar germ.

1. For each $L_j(x)$ record an actual constant, a punctured approach to a field center $c_j$, or escape to infinity. For a punctured approach write $k_j=v(L_j(x)-c_j)$, and for escape use $k_j=v(L_j(x))$. In both cases record the angular component to the chosen precision.
2. In each input atom, enumerate which field terms are moving at the fixed parameters. A punctured term moves only if $c_j+B_j(t)=0$, and an escaping term always moves. Once zero cases are separated, each integer comparison concerns a hidden expression $E(y,k)$ plus an ordinary external expression. Here $E$ is a fixed integer linear combination of the hidden integers and the moving scales. There are finitely many such expressions over all atoms and subsets. Include valuation differences and weighted sums for power tests. For each expression store either a fixed integer value or a direction $+\infty$ or $-\infty$, together with its residue modulo $r$.

Require these choices to be simultaneously realizable in the following precise sense. For every natural $N$ there must exist actual $x,y$ satisfying all constant equalities, the nonvanishing and unit conditions for moving terms, the indicated congruences, and every finite value of $E$. Require every positively diverging scale or expression to exceed $N$ and every negatively diverging one to be below $-N$. The scales can be named by integer variables and constrained by equality with the appropriate valuation. This is one formula of the original quantified language. It enforces all dependencies among the affine forms, even when some of them coincide. Restricted hidden domains can be imposed as part of legality.

Any ultrafilter giving a limiting record chooses these data. Each integer expression is either constant on a set in the ultrafilter or escapes every finite interval in one selected direction. Finite intersections give simultaneous realizability. Conversely witnesses for successively larger $N$ stabilize on each fixed external test. Terms with nonzero limits have eventually fixed angular data, and the remaining valuation comparisons and residues are exactly those recorded. Thus every legal realizable choice yields a limiting record. The rule remains valid when field or integer parameters in a test are arbitrarily large, since each coordinate of the product is evaluated at fixed parameters.

A product power test with several moving terms can use their recorded angular components as constant units and correct the valuation by the residue of the total moving scale sum. All remaining factors use ordinary affine expressions in the center and external variables. This keeps evaluation in the stated language.

## Elimination and limits of the result

Substitute the finite descriptions into the compact decision principle. [Mixed valuation elimination](../ValuationScales/Valuations.md) decides the resulting sentence or returns a Presburger formula in remaining integer parameters. After a positive unpriced decision one can increase the budget from zero until the first success. Termination follows from finiteness of the witness tree.

No uniform depth bound as the design varies is implied. For instance a bounded sequence of permitted valuations may grow in size with a free integer parameter. The implementation enumerates scalar units and residue classes, and the quantified elimination can be costly even for short examples.
