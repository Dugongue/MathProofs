# Infinite digital menus with real calibration and real answers

Can a planner choose a single real calibration, then ask finitely many questions from an unbounded menu, and finally give both an integer and a continuous answer? Here is a decidable case. It permits arbitrarily many free questions in the menu, requires a finite tree, and computes the least worst-case price with no supplied depth bound.

The [implementation and tests](Source.md) combine sign charts with digit automata. The argument is mathematical. The implementation uses exact rational and integer operations and can be expensive even on small formulas.

## An example where the best calibration is irrational

The hidden data are $n\in\mathbb N$ and $x\in[-1,1]$. Return the parity of the $n$th Catalan number and a real $y$ with $|x-y|\le1/2$. Choose $z\ge0$ before seeing either datum.

* Question zero is free and returns the parity bit.
* Question 17 costs three. If $z^2=2$, it tests equality of the parity bit with the truth of $x\ge0$. Otherwise it always returns false.
* Question one costs seven and returns the sign test directly. All other questions cost seven and return false.

With $z=\sqrt2$ the first two questions recover the sign. The two real answers are $-1/2$ and $1/2$. A strategy without any informative sign test must use the same real answer at $x=1$ and $x=-1$ for fixed $n$, which is impossible. Thus every other allowed calibration has optimum seven. The program certifies the prices and represents $\sqrt2$ by its defining polynomial and ordered root. The Catalan bit is obtained from the diagonal of $(1-Y)/(1-X(1+Y)^2)$. The coefficient of $X^nY^n$ is $\binom{2n}{n}-\binom{2n}{n-1}$ with a missing term interpreted as zero.

## Input class

Let $z$ be a real calibration tuple constrained by a semialgebraic predicate. Worlds have a tuple $w$ of naturals and a real tuple $x$. The query index $q$ and its nonnegative integer price are related by a total single-valued digit formula. A leaf emits $a\in\mathbb N$ and a real tuple $y$. All dimensions are fixed by the input.

Use the [coefficient logic](../CartierLogic/Cartier.md) with its natural-number quantifiers, signed linear constraints and coefficient predicates on multivariate rational series at a common prime power. The following additional atoms may appear under Boolean operations and natural quantifiers.

* Legality of $(w,x)$ and the bit at $(w,q,x)$ may test polynomial conditions in $(z,x)$.
* Validity of $(a,y)$ at $(w,x)$ may test polynomial conditions in $(z,x,y)$.

Real atoms are Boolean combinations of integer polynomial comparisons. The two sorts interact through logic. A natural variable cannot be used as an arbitrary real polynomial coefficient. Questions have no new real control beyond the fixed calibration. The strategy may select a different real output at every leaf. The output may be arbitrary real in the mathematical problem, even though the solver can always use algebraic numbers when successful.

## The finite calculation on real variables

Use the [real sign charts](../RealObservationCharts/RealCharts.md) in order $z,y,x$ on the combined polynomial family. Separate truth bits into three lists consisting of the calibration constraint, all real atoms of legality and reading, and all real atoms of validity. Call the latter two lists $u$ and $v$.

Each row at a prefix of the sign chart has the same set of attainable child rows for every point realizing it. This follows from the ordered one-coordinate sign calculation used to construct the chart. Iteration gives the same property over blocks of coordinates. For each allowed calibration row and every attainable response row record

$$
P_y=\{(u(z,x),v(z,x,y)):x\in\mathbb R^{\dim x}\}.
$$

This finite set is constant on that response row. For any fixed calibration row, its collection of distinct such sets is constant. All project onto the same list of $u$ patterns, since $y$ does not occur in those atoms. For each set retain one witness path through the chart. The [algebraic sample construction](../RealStrategyTables/RealGraph.md) chooses a calibration on the required row and then chooses response samples over that same calibration.

## Reduction to an automatic menu

Fix a calibration row. Append the index of $u$ to $w$ as one natural world coordinate. Legality and every query now become digit formulas by substitution. Every legal compressed world has a realization, and all realizations have exactly the same observations. A bad choice here would be to select one representative $x$ and test leaf validity only there. Even the unobserved task $y=x$ over all reals would appear solvable.

Number the distinct sets $P_y$ by $j=0,\ldots,m-1$. Encode a leaf by $ma+j$. For each $u$ and $j$ conjoin the digit validity formula with its real atoms replaced in turn by **every** $v$ for which $(u,v)\in P_j$. In this sentence the conjunction ranges over the substituted copies of the formula. The same $a$ must work in every copy. The code uses an existentially quantified quotient and the linear equation for the packed integer.

Indeed a leaf reached by one $(w,x)$ is reached by all realizations of $(w,u)$. The conjunction is exactly the condition for that leaf to work on the entire class. Conversely a successful packed answer can be decoded using the chosen representative $y$ of its set, for every class reaching that leaf. This transfers arbitrary finite trees in both directions with unchanged prices. It also explains why the order of the real chart matters. The response can depend on the transcript but cannot be chosen separately for each unobserved $x$.

Use [the free-menu optimizer](../InfiniteFreeObservations/Free.md) for each of the finitely many resulting digit tasks. Its uniform free prefix and bounded paid-depth witness characterize an executable finite strategy. Taking the least of the finite answers proves global optimality. If none exists, no allowed calibration works. An empty legal set permits a vacuous zero-price tree for that calibration. Execution expects a legal world. The solver does not restrict to generic parameters or approximate roots.

