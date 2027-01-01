# How countably many exceptional inputs can raise the spectrum

This result is **conditional**. Use the atomless calibrated tape law of [Basis](Basis.md). Assume there is a well-order of binary tapes with countable initial segments and a lightface coanalytic certificate for a correct list of the segment through any specified tape, including its comparison table. Every tape must have at least one certificate and every accepted list must be correct and exhaustive. Repetitions are allowed. We do not assume the order is computable.

**Theorem under this hypothesis.** For measurable $\Sigma^1_2$ tests the exact scalar spectrum consists of the numbers with $\Pi^1_3$ strict lower rational cut. For measurable $\Delta^1_2$ tests it consists of the numbers with $\Delta^1_3$ rational cuts. Both bounds are attained by predicates differing from an ordinary open cut at only countably many inputs.

These are the upper bounds proved in [Witnesses](Witnesses.md) without the extra hypothesis. Here is why they are sharp under it. Use binary sequences for all real variables by coding subsets of the integers. The input $x$ is the actual tape in the compact restriction, not its cumulative probability coordinate.

## One-sided answers

Take any $\Pi^1_3$ predicate on integers in the form

$$
B(e)\iff \forall z\ \exists w\ \forall y\ R(e,z,w,y)
$$

with arithmetic $R$. On tape $x$ ask for an initial-segment certificate and simultaneously supply a witness $w$ for each listed $z$, subject to all the indicated challenges. The resulting predicate $B_x(e)$ is $\Sigma^1_2$. If $B(e)$ holds every tape passes. Otherwise every tape at or above a single counterexample fails. Thus outside a countable set all the answers for all the integers are correct together.

Use this procedure on the strict lower cut of $p$, with rational codes as integers. Accept if some rational $q>F(u)$ has an affirmative answer for $q<p$. This is $\Sigma^1_2$ and agrees with $F(u)<p$ except on countably many tapes. It is Borel and has probability $p$ by absence of atoms.

## Two-sided answers

Suppose $B$ is $\Delta^1_3$. Give the two answers by competing $\Sigma^1_3$ formulas

$$
B(e)=i\iff\exists z\ \forall w\ \exists y\ R_i(e,z,w,y).
$$

In the segment through $x$ choose the first candidate $z$ passing the displayed test with $w$ restricted to the same segment, using bit order to break ties. If none passes return zero. This local decision has both $\Sigma^1_2$ descriptions. Given the list, passing is analytic, by collecting witnesses for all listed $w$. Certify a complete table of candidate answers by supplying positive witnesses and requiring all negative entries to withstand every attempted witness. The table and the segment certificate can be checked together with one existential and one universal real block. Reading its first passing candidate is arithmetic and independent of the chosen enumeration of the segment.

For each $e$ there is a first genuinely successful tagged candidate. Each of its countably many earlier competitors has a particular refuting $w$. Outside a countable initial segment the good candidate and all those counterexamples occur in the list. Thus the decision is eventually correct, and again this holds simultaneously for all $e$ outside one countable set. Use these answers for the rational lower cut of $p$. The whole local answer table can be presented at once with the same certificates, so accepting when some affirmative rational exceeds $F(u)$ is $\Delta^1_2$ even on the exceptional inputs.

## Strictness

Take a universal $\Pi^1_3$ set of integers using paired indices and inputs. It is not $\Sigma^1_3$ by diagonalization as in [Basis](Basis.md). Its separated digit sum has a $\Pi^1_3$ lower cut by finite positive witnesses. If that cut were $\Sigma^1_2$, the digits would be arithmetic relative to a $\Sigma^1_2$ predicate and hence $\Delta^1_3$, a contradiction. For the two-sided version take a universal $\Sigma^1_2$ integer set, which is $\Delta^1_3$ but not $\Delta^1_2$. Its separated sum has $\Delta^1_3$ cuts and cannot have $\Delta^1_2$ cuts, since arithmetic operations in a $\Delta^1_2$ table stay in that class. Thus under the hypothesis both spectra strictly exceed the corresponding pointwise threshold spectra.

## A sufficient condition for the certificate hypothesis

Here is one way to specify the background assumption concretely. Form levels starting from the empty set, adjoining at a successor the family of subsets of the preceding level first-order definable over it with parameters, and taking unions at limits. Equivalently use $L_0=\varnothing$, $L_{\xi+1}=\operatorname{Def}(L_\xi)$. Old elements remain by transitivity and definability with parameters. Assume every real, regarded as a subset of the natural numbers, occurs at a countable level.

Order new elements after all previous ones, by the least defining formula number and then the lexicographically least tuple of parameters in the previous order, with arity specified by the formula code. The order is coherent under extension. Each countable level is countable by induction, so the induced order on reals has countable initial segments.

A certificate for a segment supplies a countable coded well-order of stages through some level beyond $\omega$ containing the specified real. Supply nested domains, membership, the comparison tables, a copy of the finite ordinals and the satisfaction tables for all stage structures. Apart from well-foundedness of the stage order the checks are arithmetic. Require empty start, unions at limits, preservation of old elements and all their members, extensionality, and at successors exactly one element for each distinct definable subset of the preceding domain and no others. Verify satisfaction by the compositional clauses for every finite formula and assignment. Check the rule for least definitions and read off exactly the reals no later than the specified one, identified by membership among the finite ordinals. Induction on the stage order proves that every certificate passing these checks describes the same required segment. Conversely a sufficiently long countable level provides such data. This proves the stated implication without asserting that the background assumption holds.
