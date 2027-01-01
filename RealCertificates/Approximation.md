# Approximation with arbitrarily many false answers

Let $B$ be a bounded open box of positive volume in $\mathbb R^n$, let $f$ be a polynomial of degree at most $d\ge 1$, and fix a bounded open interval $J$ containing $f(\overline B)$. Fix resource bounds $r,k,t$ for the number of blocks, total quantified dimension and terminal tree depth of a real arithmetic test, as in [Real quantifiers](Quantifiers.md). Use ordinary arithmetic and sign tests for now. At each tolerance $\delta>0$ the entire test may change, including all real constants. Write $A(x)\subset J$ for the accepted answers.

**Dichotomy.** Either $f$ has real border circuit size at most

$$
(2+n+d+k+r+t)^{C(r+1)}
$$

for an absolute $C$, or there are $c,C'>0$ such that every such test at every $0<\delta<1$ satisfies

$$
\operatorname{vol}\{x\in B \mid \operatorname{dist}(f(x),A(x))<\delta,\quad
                  |A(x)|\le\delta\}
\le C'\delta^c .
$$

Here $|A(x)|$ is **length**. In particular every finite list has length zero. The empty set has infinite distance. No accuracy or soundness is required away from the displayed success event. The constants in the volume bound may depend on the fixed instance and resource bounds. This is a small-tolerance statement at each fixed size. It gives no uniform estimate at inverse-polynomial tolerance as size grows.

## Small volume or a persistent box

All tests at these bounds belong to a finite collection of semialgebraic families with real parameters. Indeed the unrolled tree has finitely many nodes at bounded depth and each constant can have its own slot. Real quantifier elimination and cylindrical decomposition imply that the success sets form semialgebraic families. In particular the length of a bounded one-dimensional fiber is definable by summing endpoint differences of its finitely many interval pieces.

Let $R(\delta)$ be the supremum of the radii of open balls contained in any one success set at tolerance $\delta$, or zero if there are none. This is bounded, semialgebraic and nondecreasing. If it tends to zero then $R(\delta)=O(\delta^\alpha)$ for some $\alpha>0$ by one-variable semialgebraic growth, including the eventually zero case.

Here is a uniform conversion to volume. Quantifier elimination gives a fixed bound on the numbers and degrees of polynomials in $x$ describing any one success set. Discard identically zero specializations, substituting their truth values, add the box walls and normalize each remaining polynomial to maximum absolute coefficient one. All have uniformly bounded gradients on a larger box. For any $R(\delta)<\rho<1$, every point of success lies within distance $\rho$ of one of their zeros, since otherwise the signs are constant on a ball of radius $\rho$. Thus it lies in a sublevel set $|P|\le L\rho$ with fixed $L$.

On a fixed bounded box the volume of $|P|\le h$ for those normalized polynomials is $O(h^\beta)$ for some $\beta>0$. In one variable, if a subset of length $\ell>0$ has $|P|\le h$, choose $D+1$ points separated by at least $\ell/(3(D+1))$, where $D\ge1$ bounds the degree. Greedy deletion of intervals gives these points. Lagrange interpolation bounds every coefficient by $O(h\ell^{-D})$. In more variables pick a coefficient polynomial of the last variable with coefficient norm one. Outside a base set of volume $O(h^{\beta'/2})$ by induction, its absolute value exceeds $\sqrt h$. On those fibers the one-dimensional argument gives length $O(h^{1/(2D)})$. Integration proves the assertion. Sum over the bounded list and let $\rho$ decrease to $R(\delta)$. This proves the volume alternative when the radius tends to zero.

Otherwise there is a fixed nonempty open subbox $U\subset B$ on which every input succeeds for all sufficiently small $\delta$, using one test for each $\delta$. Indeed take balls of fixed positive radius along a sequence tending to zero and pass to convergent centers. Monotonicity fills in intermediate tolerances. By semialgebraic choice we can take test parameters depending semialgebraically on $\delta$, with one fixed shape after restricting the interval. This choice is used for analysis only. Its complexity is never charged as a circuit because each fixed tolerance uses constants.

## Isolating one cluster without counting answers

Shrink $U$ and the tolerance interval so that the nonempty fibers are a constant finite number of ordered components with semialgebraic endpoints, allowing singleton components. Such a product exists by cell decomposition near height zero. More explicitly, decompose the base first, then the tolerance axis, and restrict a full-dimensional base cell to a box where its first positive bounding function is bounded below. The lower and upper endpoints of each component have the same pointwise limit as $\delta$ decreases to zero, by boundedness, monotonicity near zero and the length bound. Denote these limit functions by $g_1,\ldots,g_q$. At each $x$ some $g_i(x)$ equals $f(x)$ by the distance bound.

On a smaller box the limits are continuous, and each is either identical to $f$ or strictly on one side. Choose a **constant** cutoff $a\in J$ above all values of $f$ there and below every strictly larger limit, shrinking the box about one point as needed. Consequently

$$
v_\delta(x)=\sup\big(\{\inf J\}\cup\{y\in A_\delta(x):y<a\}\big)
\longrightarrow f(x)
$$

pointwise. The cutoff removes distant false answers, including those on branches whose endpoint functions could be expensive to describe.

For each fixed $\delta$ the graph of this supremum has a test with at most $2r+O(1)$ blocks, $2k+O(1)$ quantified coordinates and depth $O(t+1)$. Require an upper bound and for every positive error a member above the proposed bound minus that error. Use two copies of the original predicate, negating one as necessary and moving their disjoint quantifiers out. This cost is independent of the number of components.

The graph recovery argument in [Real quantifiers](Quantifiers.md) also gives generic order $d$ Taylor jets at this same cost bound for a definable function in place of a polynomial. Indeed start on any open box of continuity and use the margin and maximizer argument there through the limit rule, omitting the final translation. Such boxes occur inside every open box, and the jet condition is definable. Hence the order $d$ jets of each $v_\delta$ generically have cost at most the claimed bound, after adjusting $C$. Apply the limit rule once more to the definable family $v_\delta$. Translating one limiting jet recovers $f$. This proves the dichotomy.

## Consequences

For the permanent, the directed Hamiltonian cycle polynomial and the centered polynomial $F$ of [the symmetry construction](Orbits.md), take any fixed polynomial resource budget with a fixed number of blocks. Assuming the cited arithmetic lower bounds, the small-volume alternative holds at every sufficiently large size. For $F$ this uses the polynomial-cost extraction by interpolation and series division. The same volume estimate holds in expectation over a random choice of a test independent of the input, by integration whenever the success event is jointly measurable.

One can weaken the arithmetic restriction to any fixed **uniformly definable family** of bounded-arity gates in a common o-minimal expansion if only a vanishing success fraction is desired. To see the persistent-box step in this case, a definable family in a bounded box with volume bounded below has a uniform positive inradius. Here is a proof. In dimension one this follows from uniform finiteness of the components. In higher dimension, a positive lower volume forces a positive lower volume of base points where the last-coordinate fiber has length above a fixed positive threshold, by Fubini. Uniform finiteness gives a fixed positive length of one interval on each such fiber. Some fixed open interval from a finite grid is contained in fibers above a base set of uniformly positive volume. Apply induction to the definable family of these base sets. The remainder of the proof uses definable choice, cell decomposition and the jet bound with exponent $O(r+b+1)$ for arity $b$. Arbitrary changes of the defining family with precision are excluded in this extension.

## A single computable precision schedule and finite rational inputs

There is one computable, strictly increasing sequence of integers $q_m$ with the following property, conditional on the degree-component lower bound in [Real quantifiers](Quantifiers.md). At size $m$ divide the unit cube into $2^{q_m}$ equal intervals on each axis. Give each resulting cell equal probability, and return any point of its interior, for instance the rational midpoint. Put $\delta_m=2^{-q_m}$.

For the permanent and directed Hamiltonian cycle, every polynomial-resource family with any fixed number of real quantifier blocks and ordinary arithmetic succeeds with probability at most $2^{-m}$ for all sufficiently large $m$. Success means an answer within $\delta_m$ and total accepted length at most $\delta_m$ in $J=(-m!-1,m!+1)$. A single guessed value and an arbitrary finite list both qualify for the length condition. The same schedule works for the centered polynomial of [the symmetry construction](Orbits.md), using its free coordinates and $J=(-M,M)$ with $M=1+2^{m^2}(1+N^2)^N$. Randomization independent of the input cannot increase this bound. No size bound on $q_m$ is asserted. In particular the assertion does not use the bit length as the input size.

**Proof.** For each $m$ consider all three problems and all integer budgets for depth, quantified dimension and number of blocks from zero to $m^m$. These are finite lists. For each problem and budget decide by real quantifier elimination whether $\lim_{\delta\downarrow0} R(\delta)=0$. Indeed a positive limit means that some fixed positive radius works at every positive tolerance with possibly different balls and test parameters. The input coefficients, boxes and tree descriptions are effective. Retain just the zero-limit cases. Every fixed polynomial budget and fixed block count eventually occur among the retained cases by the border bound and the persistent-box implication.

At candidate precision $q$, call a grid cell hit if its interior meets the success set for tolerance $2^{-q}$. For every retained case the fraction hit tends to zero uniformly over test parameters. In the proof of the volume bound every hit cell lies entirely in the same union of normalized polynomial sublevel sets after increasing the radius parameter to

$$
2R(2^{-q})+(1+\sqrt n)2^{-q}.
$$

Indeed its diameter is at most $\sqrt n\,2^{-q}$, and a success point lies within $2R(2^{-q})+2^{-q}$ of a zero of a describing polynomial. The uniform sublevel estimate applies.

Search above the preceding precision until no retained case admits one test hitting more than a $2^{-m}$ fraction. The search terminates by finiteness and uniform convergence. Each step is decidable by enumerating subsets of cells and testing simultaneous hits with shared real parameters. This defines the schedule and proves the claim.

The schedule does not require deciding whether the external arithmetic lower bound is true. That hypothesis is used only to show eventual retention of all the specified budgets.
