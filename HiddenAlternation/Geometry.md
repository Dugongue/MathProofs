# Continuous optimization and graph cuts

## A continuous quadratic test with no Boolean-domain promise

An input is a rational quadratic polynomial on the unit box, a partition of its coordinates into ordered blocks, and a rational threshold. Apply maximum or minimum over each block, outermost first in the specification, and ask whether the resulting scalar reaches the threshold. Only the expression is supplied. There is no external play or input-dependent oracle.

Use the explicit rounding condition below. It requires nonnegative square coefficients on maximized coordinates and nonpositive ones on minimized coordinates, with magnitudes sufficient to dominate all cross effects.

**Theorem.** For exactly $j>0$ alternating nonempty blocks, the decision is $\Sigma_j^P$-complete starting with maximum and $\Pi_j^P$-complete starting with minimum. Unbounded alternation gives PSPACE-completeness. Ground evaluation is in P. Hardness holds with integral coefficients.

### Why the upper bound is delicate

Convexity of an outer maximized variable can be lost after an inner minimum. Thus the sign condition, by itself, does **not** justify the vertex reduction. The theorem uses the following strengthened input condition for every coordinate. With the other coordinates held fixed on the box, rounding to the nearer endpoint must be uniformly favorable for its own optimization direction. We impose this by the explicit coefficient test below.

Write the polynomial as
$$
 F(x)=Q(x)+\sum_i \epsilon_i K_i x_i(1-x_i)
$$
where $Q$ is multi-affine quadratic, $\epsilon_i=-1$ for maximum and $+1$ for minimum. Require
$$
 K_i\ge 2\left(|b_i|+\sum_{j\ne i}|b_{ij}|\right)
$$
where $b_i$ is the linear coefficient in $Q$ and $b_{ij}$ the coefficient of the unordered product. For distance $d$ to the nearer endpoint, rounding changes $Q$ by at most $d$ times the quantity in parentheses, whereas $x_i(1-x_i)\ge d/2$. Thus rounding is favorable pointwise, regardless of all inner coordinates. Inner extrema preserve that comparison. Inductively the nested value equals the value on vertices. The problem reduces to Boolean quantification of a polynomial-time rational comparison.

### Lower bound

Start with a polynomial-time Boolean verifier written as a circuit of AND and NOT gates. At a Boolean vertex the penalty
$$
 xy-2xz-2yz+3z
$$
is nonnegative and zero exactly for $z=xy$. For $z=1-x$ use $(z+x-1)^2$. Add gate penalties and an output penalty to require the desired output. Replace squares by the variable on vertices to get a multi-affine quadratic penalty $P$ (also simplify any repeated variable). Every incorrect certificate costs at least one.

If the last block is a maximum, append gate bits there, use $Q=-P$ with an accepting certificate and threshold zero. If the last block is a minimum, append gate bits there, use $Q=P$ with a rejecting certificate and threshold one. Then the innermost threshold test has precisely the intended Boolean truth. Iterating extrema preserves the two truth ranges. Add the specified rounding terms, which vanish on vertices and have polynomial-size coefficients. This proves the classification under the explicit test.

With only sign restrictions the example $\max_{x\in[0,1]}\min_{y\in[0,1]}(x+y-2xy)$ has value $1/2$, while restriction to vertices gives zero. This shows why a local sign check misses the effect of composition.

## Eliminating every square term

There is also a multi-affine version with an explicit paired structure. Give each $x_i$ a companion $y_i$ in its own block (that is, the same block as $x_i$). Replace its rounding term by
$$
 \epsilon_i K_i (x_i+y_i-2x_i y_i).
$$
Require no other occurrence of $y_i$ and keep the same coefficient bound. For fixed $x_i$, the favorable choice of $y_i$ is the nearer endpoint to $x_i$, giving mismatch cost $d$. This choice is independent of every inner variable. Moving both to that endpoint eliminates the cost and loses at most $K_i d/2$ in the unpenalized objective. Thus paired rounding dominates pointwise and all the classifications hold with zero square terms in this paired family. Each companion is a leaf of the interaction graph, removable before its partner within the block.

## A signed graph with a single threshold

On bits let a weighted edge contribute $w_{ij}[x_i\ne x_j]$. Permit signed integer weights and one reference vertex fixed at zero. Given a block order, maximize and minimize the cut weight successively and compare with a threshold. The same hierarchy holds with no coefficient test. Membership uses direct bit evaluation. Hardness follows from the quadratic proof because
$$
 2x_i x_j=x_i+x_j-[x_i\ne x_j].
$$
Linear terms are edges to the reference vertex. Clear denominators and move constants to the threshold. Maximum alone gives NP-completeness and minimum alone gives coNP-completeness. One minimum block followed by one maximum block gives $\Pi_2^P$-completeness. This makes the distinction between a universal test and a universal test with a response concrete.

## A structural removal independent of alternation

For either model restrict the interaction graph on unfixed variables. Eliminate coordinates from innermost to outermost, in any supplied order respecting the blocks. At each step connect all current neighbors of the eliminated vertex. Let $w$ be the largest number of neighbors then present. After the vertex reduction, represent each summand by its table on one or two bits. To remove a bit, sum its incident tables and take the prescribed extremum over that bit for each assignment to the other incident coordinates. All nonincident terms pass through unchanged. The new table is supported on the neighbors, exactly the fill operation. Induction proves exactness. With a common denominator, bit lengths stay polynomial since each intermediate entry is a sum of choices from disjoint groups of original factors. Time is $2^{O(w)}$ times a polynomial in input length.

Thus logarithmic elimination width gives polynomial time at arbitrary alternation depth. Deleting interaction edges with the order held fixed can only reduce fill by induction. For the continuous problem retain the rounding condition, for example by leaving penalties fixed while deleting cross terms. Width is an upper-bound certificate. Large width alone does not supply a universal compiler.
