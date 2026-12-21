# Programming an entire resource frontier by choosing tensor generators

Consider a mandatory task and a finite library of optional finite probability-list transformations. Some optional tasks are always available, and others are enabled by input switches. A bundle uses the mandatory task once and arbitrary nonnegative integer numbers of available tasks. Optimize the information order of a **fixed** bundle before letting the auxiliary size grow. This order controls the error exponent for all the homogeneous losses in [the cost theorem](Homogeneous.md).

**Theorem.** Given any descending chain
$$
 \mathcal U_1\supseteq\mathcal U_2\supseteq\cdots\supseteq\mathcal U_m
$$
of upward-closed families of subsets of $n$ switches, there are dyadic tasks, with only **one** switch-controlled task per switch, and strictly increasing positive integers $t_1,\ldots,t_{m+1}$ with the following property. At switch set $S$, let $j$ be the first index with $S\notin\mathcal U_j$, taking $j=m+1$ if none fails. Then:

* The best order is exactly $t_j$.
* Every bundle achieving that order has the same nonzero signed leading coefficient. For cost of contact $r$, the best leading loss for these bundles is therefore exactly $\kappa J_{t_j,r}a_j^r(\log N)^{-t_j r}$ with $a_j$ specified below.
* All orders are finite. The attainable menus on each side of every boundary are precisely the prescribed ones. One can put arbitrarily many unused rows between the tests.

The construction uses a number of equations, variables and nonzero matrix entries linear in the total size of monotone fan-in-two circuits presenting the families, counting wires and input occurrences. This bound concerns the integer cancellation system and its factored tensor description, counting indexed row gadgets as primitives and excluding index bit lengths and optional padding. Expanded probability lists can be exponentially larger.

## Integer flow equations

Every upward-closed family has a monotone circuit by taking a disjunction over minimal members of the conjunction of their bits, allowing constants. Use a separate circuit for each family. Work backwards from the output. Each gate has a nonnegative integer demand equal to the sum of the flows sent to it by its parents, with a free output demand $y_j$ added at the output gate. Introduce variables for every demand and wire flow. At an AND gate send the full demand down both input wires. At an OR gate the two flows sum to the demand. A false constant has zero demand. A true constant accepts any demand.

For each input occurrence use a leaf with no outgoing wires. Introduce one variable $x_i$ per switch for the total demand at **all** leaves bearing that switch, summed over every circuit. Require equality with that sum. Disable the variable by forbidding its use if the switch is off. These homogeneous internal equations are put first. Free variables here and below are nonnegative integers.

A positive output demand is possible only if the corresponding circuit evaluates to true. Indeed every positively demanded leaf must be available, and every positively demanded gate has enough positively demanded children for that gate to evaluate to true. Conversely any specified demands on true outputs, with the others zero, are possible simultaneously. Process gates in order from parents to children, sending all an OR gate's demand to one true child and all an AND gate's demand to both true children. At gates with zero demand send zero. Accumulation at shared gates and at input leaves creates no further restriction because the variables have no upper bounds.

## Ordered tests

Let $x_0$ count the mandatory task, so $x_0=1$. After the internal rows append the rows
$$
               x_0-y_1,\quad\ldots,\quad x_0-y_m,\quad x_0 .
$$
Let their row numbers be $t_1,\ldots,t_{m+1}$, inserting zero rows if desired. Apply [the rational cancellation theorem](Bundles.md) to the entire matrix, with all denominator multipliers equal to one. All internal variables other than the $x_i$ are always available optional tasks. The variables $x_i$ for $i\ge1$ are exactly the switch-controlled tasks.

One can set every earlier test to zero by choosing the corresponding demands to be one and setting subsequent demands to zero. Conversely any bundle that passes the internal equations has $y_j=0$ for a false output. Therefore at the first failed test the signed row value is forced to be one. At the last sentinel this is also true. The explicit coefficient formula in the cancellation theorem gives
$$
             a_j=2^{1-t_j}(\log 2)^{t_j}
$$
in absolute value. This proves all claims.

## Several resources

If a switch requires a specified vector of nonnegative resources and availability means componentwise affordability, an upward region given by finitely many minimal vectors is the OR of its affordability switches. For any finite descending chain of such regions use all their minimal vectors as the switch list and the corresponding OR tests. If some switch subsets outside the resource model violate nesting, replace each test by its conjunction with all earlier tests. The theorem gives the exact order and leading loss throughout the whole resource domain. This interprets resources as permission to use a generator, with unrestricted reuse once enabled. Additive expenditure per copy is a separate model.

For example suppose two switches are available at resource requirements $(1,0)$ and $(0,1)$. Use first their disjunction and then their conjunction. The origin, the two positive axes and the positive quadrant have three distinct optimal orders. The same inventory realizes the three corresponding regimes simultaneously for total variation, overlap loss and every other fixed admissible homogeneous cost.
