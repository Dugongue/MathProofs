# When an entire family of input constraints can be removed

An infinite choice of schedules sometimes has exactly the same rate as unrestricted powers of one ordinary finite graph. We characterize when this replacement can be made by a fixed expression in the underlying graphs. The expression need not be chosen anew as the desired accuracy changes.

## Setup and classification

Let $`H_1,\ldots,H_d`$ be nonempty finite simple graphs. Two symbols are confusable if equal or adjacent, and the strong product requires confusability in every coordinate. Write $`\Theta`$ for ordinary Shannon capacity and use logarithms to base two.

At each time a mask $`S\subseteq\{1,\ldots,d\}`$ activates the indicated slots. In slot $`i\in S`$ choose any letter of $`H_i`$, independently of all other choices. The other slots carry blanks confusable with every letter. Two words are distinguishable if at some time they have nonconfusable letters in a common active slot. An arbitrary language of mask schedules is allowed, with words of unbounded length. No effectiveness, nesting or concatenation hypothesis is imposed.

Let $`A_n`$ be the largest pairwise distinguishable family at length $`n`$, allowing different schedules in the same code, or zero for empty lengths. Write
```math
 \Lambda(H)=\limsup_{n\to\infty} A_n^{1/n}.
```
If $`c_i`$ counts the uses of slot $`i`$ in a schedule of length $`n`$, let $`K`$ be the set of limit points of $`c/n`$ along schedules with $`n\to\infty`$. It is nonempty compact. Write $`K^\downarrow=\{x\ge0:x\le y\text{ for some }y\in K\}`$, with coordinatewise order.

**Theorem 1.** Fix a positive integer $`D`$. The following statements are equivalent.

1. One fixed finite graph expression $`E`$ satisfies $`\Theta(E(H))=\Lambda(H)^D`$ for every choice of the graphs $`H_i`$. The allowed operations are strong product and substitution into any fixed finite nonempty graph, including disjoint union and join. Arbitrary finite nonempty constant graphs may also be used. In a substitution the vertices of the template are replaced by the argument graphs, with all cross edges exactly between adjacent template vertices.
2. $`K^\downarrow`$ is a convex polytope and all its vertices belong to $`D^{-1}\mathbb Z^d`$.

In this case just one join of strong products suffices. A factor of one vertex denotes the empty product. If $`v`$ runs over the vertices of $`K^\downarrow`$, take
```math
 J=\bigvee_v\ \mathop{\boxtimes}_{i=1}^d H_i^{\boxtimes Dv_i}.
```
A join has every edge between distinct parts. If each time also supplies one unrestricted use of any further graph $`B`$, write $`\Lambda(H;B)`$ for the resulting base. The very same $`J`$ satisfies
```math
 \Theta(J\boxtimes B^{\boxtimes D})=\Lambda(H;B)^D
```
for all $`B`$. In particular any individual Turing degree of the rates in this case occurs in a single ordinary graph. The theorem concerns expressions valid for *all* input graphs. It places no necessity condition on an unrelated graph that happens to have the right value at one particular input.

**Theorem 2.** For two schedule languages with limit sets $`K,L`$, one has $`\Lambda_K(H)\le\Lambda_L(H)`$ for every graph tuple exactly when $`K^\downarrow\subseteq L^\downarrow`$. This detects nonconvexity. For example, the choice of using only slot one forever or only slot two forever has the same linear maxima as the allowance of all mixtures, but the two families are distinguished by ordinary channel graphs.

## Product rates and changing masks

For integer multiplicities $`u\ge0`$ put
```math
 H(u)=\mathop{\boxtimes}_i H_i^{\boxtimes u_i},\qquad
 F_H(u)=\log\Theta(H(u)).
```
The identity $`\Theta(G^{\boxtimes k})=\Theta(G)^k`$ follows by concatenation and taking a subsequence in the limit. Thus $`F_H`$ extends homogeneously to nonnegative rational vectors. It is nondecreasing and satisfies
```math
 |F_H(x)-F_H(y)|\le\sum_i |x_i-y_i|\log |V(H_i)|.
```
For comparable integral vectors, fix the extra letters for the lower bound and partition codes by these letters in every block for the upper bound. Compare general vectors via their coordinatewise minimum and clear denominators. This gives a continuous homogeneous extension to the whole nonnegative orthant.

If $`c(n)/n\to x`$ along any sequence of lengths tending to infinity, then
```math
 \frac1n\log\alpha(H(c(n)))\longrightarrow F_H(x).
```
Indeed the identical Lipschitz estimate holds on integer vectors for $`\log\alpha(H(u))`$. For any nearby rational vector $`p/q`$ compare $`c(n)`$ with $`\lfloor n/q\rfloor p`$. For the latter the limit is $`F_H(p/q)`$ by the definition of capacity. Now let $`p/q`$ tend to $`x`$.

The key formula is
```math
 \log\Lambda(H)=\max_{x\in K}F_H(x). \tag{1}
```
For the lower bound any fixed schedule supplies the full product $`H(c)`$. For the upper bound partition by count vector, costing at most $`(n+1)^d`$ classes. The following cancellation is the blank-filling argument of [Universal inequalities for zero-error codes, Section 8.1](https://hexagonmath.org/pdf/2612.03090v1#page=29), here applied with possibly overlapping active slots.

In a count class of size $`M`$, ignore the slots with $`c_i=0`$ and let $`U=H(c)`$. Choose an integer $`b\ge2`$ with $`bc_i\ge n`$ in every remaining slot. Give each slot $`bc_i`$ positions by padding with blanks. Concatenate $`l`$ independently chosen class words and fill each slot's blanks in order with the corresponding coordinates of a code for $`U^{\boxtimes(b-1)l}`$. Distinct outer tuples stay separated at a common occupied position. For equal outer tuples the blanks agree so all inner distinctions survive. This gives
```math
 M^l\alpha(U^{\boxtimes(b-1)l})\le\alpha(U^{\boxtimes bl}).
```
Take $`l`$th roots, pass to the limit, and cancel to get $`M\le\Theta(U)`$. If all counts vanish the same bound holds trivially. Compactness applied to the maximizing counts proves (1). An extra graph $`B`$ used at every time appends a coordinate of frequency one, so its formula is $`\max_{x\in K} F_{H,B}(x,1)`$.

The argument also permits extra distinctions between different masks if each length can be covered by $`2^{o(n)}`$ classes of schedules within each of which every distinction still has a witness in a common occupied slot. Here each fixed schedule must still give exactly its full product. In particular arbitrary cross-schedule confusability is allowed when there are subexponentially many schedules. Partition first by the covering classes, incurring only a vanishing normalized log cost.

## Removing the schedules

Let $`e_1,\ldots,e_r`$ be nonnegative integer vectors and $`P=\operatorname{conv}\{e_1,\ldots,e_r\}`$. Then
```math
 \log\Theta\left(\left(\bigvee_j H(e_j)\right)\boxtimes B\right)
 =\max_{x\in P} F_{H,B}(x,1). \tag{2}
```
At each use choose a part $`j`$ of the join. In slot $`i`$ supply the first $`e_{ji}`$ of $`\max_j e_{ji}`$ copies of graph $`H_i`$, leaving the remaining copies blank. A distinction in the join must use the same part on the two sides, or arise in $`B`$. Thus it survives this placement. For codes using the same choice sequence throughout, all the distinctions of the resulting product are available. The count argument for (1) now applies with total counts of copies, bounded by fixed multiples of $`n`$. Padding in that proof uses the total available positions per slot in place of $`n`$. The possible limiting average counts are exactly $`P`$ since part frequencies fill the simplex. This proves (2), even when the graph parts are identical.

Apply (2) with $`e_j=Dv_j`$ and auxiliary graph $`B^{\boxtimes D}`$. Homogeneity gives $`D\max_{x\in K^\downarrow}F_{H,B}(x,1)`$, unchanged on replacing $`K^\downarrow`$ by $`K`$ by monotonicity. This proves sufficiency in Theorem 1.

For example, the count vectors of a context-free language of masks form an effective finite union of linear sets after including the length coordinate, by [Parikh's theorem](https://arxiv.org/abs/1006.3825). The limit set of each unbounded component is the convex hull of its nonzero periods divided by their lengths. Indeed the base contributes vanishing weight, and integer rays approximate every convex mixture. A period of zero length is zero since counts are bounded by length. If schedules are closed under concatenation then $`K`$ is convex by repeating schedules and concatenating, giving a single graph. More generally a finite union of rational polytopes gives the maximum of a finite list of ordinary capacities raised to the reciprocal of a common denominator. For fixed input graphs some member has the same Turing degree, even if a maximizing index is not known effectively.

## Distinguishing nonconvex sets

We prove Theorem 2 on arbitrary nonempty compact sets in the nonnegative orthant, interpreting the test as the maximum in (1). Monotonicity gives one direction. For the other, the following elementary construction detects simultaneous coordinate requirements. It uses the modular intersection method of [Alon](https://web.math.princeton.edu/~nalon/PDFS/shann3.pdf) and the rank bound for independent sets. Related general finite approximations are given in [Universal inequalities for zero-error codes, Theorem 2.2](https://hexagonmath.org/pdf/2612.03090v1#page=8).

For every nonempty index set $`I`$ and positive integer weights $`r_i`$ on it, functions $`F_H`$ divided by positive constants approximate
```math
 x\longmapsto\min_{i\in I} r_i x_i
```
uniformly on bounded sets. For one index use an independent alphabet and make the other graphs singletons. Otherwise choose distinct large primes $`p_i`$ for $`i\in I`$, all between $`m`$ and $`2^{|I|}m`$ by successive applications of Bertrand's postulate. Set $`k=m^2`$ with $`m`$ a positive integer and let $`N=\binom{2k}k`$. Use the $`k`$-subsets of a $`2k`$-set as common vertices of graphs $`U_i`$, joining distinct $`S,T`$ in $`U_i`$ when
```math
 |S\cap T|\equiv k\pmod {p_j}\quad\text{for some } j\in I\setminus\{i\}.
```
No distinct pair is joined in every graph. Indeed $`k-|S\cap T|`$ is positive and at most $`k`$, so it is divisible by at most one of the distinct primes larger than $`m`$. If there is one such prime, the graph with its own index excludes the pair. The diagonal therefore gives $`N`$ independent words in the product of one of each graph.

Fix $`j\in I`$. For every $`i\ne j`$ the matrix over $`\mathbb F_{p_j}`$ with entries
```math
 1-(|S\cap T|-k)^{p_j-1}
```
has diagonal one and is zero at every nonedge of $`U_i`$ between distinct vertices. Its rank is at most $`L_j=\sum_{l=0}^{p_j-1}\binom{2k}{l}`$ since each row is a polynomial of degree at most $`p_j-1`$ in the indicator coordinates of $`T`$, reduced to squarefree monomials. For $`U_j`$ use the identity matrix. Such matrices multiply by tensor product over the same field and restrict to identity matrices on independent sets. Applying the rank bound to all powers gives, with $`\delta_m=\max_j\log L_j/\log N\to0`$,
```math
 \min_{i\in I} u_i
 \ \le\ \frac{F_U(u)}{\log N}
 \ \le\ \min_{j\in I} u_j+\delta_m\sum_{i\in I} u_i .
```
The lower bound pairs off full diagonals. The upper bound chooses a minimizing $`j`$. Both extend by continuity and homogeneity. The limit follows from $`\log L_j=O(m\log m)`$ for fixed $`I`$ and $`N\ge 2^{k}`$. Taking $`H_i=U_i^{\boxtimes r_i}`$ on $`I`$ and singleton graphs elsewhere proves the approximation assertion.

Now choose $`a\in K`$ outside $`L^\downarrow`$ and use $`I=\{i:a_i>0\}`$. The function $`\min_{i\in I}x_i/a_i`$ equals one at $`a`$ and has maximum strictly less than one on $`L`$ by compactness. Rational approximation of the coefficients and clearing denominators preserve strict separation. The graph approximation above therefore gives an actual finite tuple strictly separating the maxima. This proves Theorem 2.

## Why more general finite expressions cannot do better

Expand an allowed expression by choosing a single branch at every substitution and retaining both arguments at a product. The resulting finite list of monomials has the form $`C_j\boxtimes H(e_j)`$, with constant nonempty graphs $`C_j`$ and integer exponent vectors $`e_j\ge0`$. On the corresponding disjoint vertex sets its join has at least the edges of the expression and its disjoint union at most those edges. Indeed each selected monomial is induced, and the vertex partition follows recursively, distributing a Cartesian product over the parts in both factors.

Let $`P`$ be the convex hull of the exponents. Replace every input $`H_i`$ by its $`t`$th strong power. Then
```math
 t\max_{x\in P} F_H(x)
 \ \le\ \log\Theta(E(H_1^{\boxtimes t},\ldots,H_d^{\boxtimes t}))
 \ \le\ t\max_{x\in P} F_H(x)+\log(r\max_j |V(C_j)|).
```
For the lower bound retain one vertex from each constant factor and use the join in (2). For the upper bound partition a length-$`n`$ code by the $`r^n`$ possible branch sequences and the chosen constant letters. Each part projects injectively to a code with exponent vector in $`ntP`$, so its size is at most $`2^{nt\max_P F_H}`$. Taking roots proves the estimate.

If the expression gives $`\Lambda(H)^D`$ universally, (1) makes the middle quantity $`tD\max_K F_H`$. Divide by $`t`$ and pass to infinity. Theorem 2 now gives $`K^\downarrow=(P/D)^\downarrow`$. The latter is the convex hull of the boxes $`[0,e_j/D]`$, since coordinatewise decreases of a convex combination can be distributed among its terms. Its vertices lie in the required grid. This proves necessity, even if equality is allowed up to a fixed positive multiplicative factor independent of the input graphs.

The alphabet choices at occupied slots in these results are independent. In particular a rule requiring the simultaneous satisfaction of cross-word functional dependencies is not supplied by a schedule. The classification removes schedules completely under its stated criterion and does not exhibit an ordinary graph of noncomputable capacity.
