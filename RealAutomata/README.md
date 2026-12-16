# Digit automata with semialgebraic output sets

One program can describe the valid real designs for infinitely many arithmetic parameter tuples. For example, demand a real $t$ with $t^2=x$ and with $t>0$ equivalent to oddness of $\binom{n+m}{n}$. The valid $x$ form $(0,\infty)$ if the binomial coefficient is odd, and $[0,\infty)$ otherwise. The program returns a digit automaton that chooses the real region, without a size bound on $n,m$.

## Language and conclusion

Use any finite number of natural and real variables. Atoms in the natural sort are from [digit coefficient logic](../CartierLogic/Cartier.md) in one fixed prime base with fixed precision. Real atoms are polynomial sign tests with rational coefficients. Combine the two sorts using Boolean operations, ordinary quantifiers over either sort, and the following [growth quantifiers](../AutomaticGrowthQuantifiers/Quantifiers.md) over nonempty tuples of naturals.

* Infinitude of the satisfying fiber.
* Finiteness with its cardinality in specified residue classes modulo a fixed positive integer.
* Zero natural box density with independently increasing side lengths.
* Convergence of the sum of $(1+\|u\|_\infty)^{-a/b}$ over the satisfying tuples $u$, for positive integers $a,b$.

Arbitrary nesting is allowed. A natural variable cannot serve directly as a real coefficient, exponent or coordinate. The two sorts interact through Boolean combinations and quantifier order. For instance, every natural $i$ permits a real $t$ with $t>0$ equivalent to $i=0$, but no single $t$ works for every $i$.

**Theorem.** Every resulting relation is an effective finite union of products of automatic and semialgebraic sets. More precisely a deterministic synchronous digit automaton selects a quantifier-free semialgebraic formula for the full real fiber, for every tuple of free natural parameters. Its output is invariant in meaning under high zero padding. Nonemptiness and truth of sentences are decidable.

## Proof and construction

Use least significant digits first and a common length for all natural tracks. The empty word represents the tuple of zeros. States have labels which are real formulas. A real atom needs just one state, and a natural atom uses the ordinary digit compiler with constant truth labels. A product machine carries out each Boolean connective on its output formulas. Real quantification eliminates the bound real coordinate in each distinct label via [sign charts](../RealObservationCharts/RealCharts.md). A universal quantifier can always be implemented by negation and existential quantification.

To eliminate a natural track existentially, keep the set of possible states of the original machine after each visible prefix, allowing arbitrary matching digits on the hidden track. At output, close that set under transitions with zero visible digits and arbitrary hidden digits. Disjoin the labels of all states in this closure. Any natural witness is available by following its low digits and any necessary extra digits after the prefix. Conversely every finite such path describes an actual natural witness. Ignoring the closure step can lose witnesses even on the empty word. This proves the step and the padding assertion by induction.

For a growth quantifier the hidden tracks must be counted with their entire semantics. Partition the space of remaining real variables by the simultaneous truth vector of all distinct output labels. Sign charts list exactly the realized vectors. In each region, replace every label by its fixed bit. This gives an ordinary automatic relation on all natural tracks, invariant under padding, to which the corresponding growth algorithm applies. Run these finitely many machines in parallel and return the union of exactly those regions whose machine accepts. This is valid even when an inner real quantifier chose a different witness at each natural input. It also handles equality on the boundary of a region.

The resulting machine has finitely many states, each with an effective real label. The set of natural tuples selecting each **semantic** fiber is automatic by collecting the states with equivalent labels, decidable by real elimination. For a literal partition one can merge equivalent labels before minimization. Our implementation merges syntactically identical labels. To decide nonemptiness, test all reachable labels for real satisfiability. All constructed machines retain only reachable states. This completes the proof.

## Example with an exact convergence boundary

For $n\ge0$ consider the set of natural $i$ satisfying $i\le n$ or $x^2>2$. The exponent-one sum converges precisely when $x^2\le2$. At exponent $3/2$ every pair $(n,x)$ succeeds. A finite cardinality divisible by five is equivalent to $x^2\le2$ and $n\equiv4\bmod5$. All of these regions use the same input predicate.

The [implementation](Source.md) includes tests for the binomial example, varying quantifier order, hidden witnesses larger than the input, and the four growth operations. This is a mathematical proof. The executable verifier recomputes the output. Synchronous alphabets, determinization and the real decomposition can all be large.
