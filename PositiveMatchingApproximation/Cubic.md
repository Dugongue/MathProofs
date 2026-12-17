# A degree threshold for positive approximation of perfect matchings

For a bipartite graph $G$ on $n+n$ vertices let $P_G$ be the sum of the edge monomials of its perfect matchings. Fix any $0<h\le1$. At maximum degree two, every such polynomial has a linear-size exact monotone circuit. At degree three there are simple regular bipartite graphs for every sufficiently large $n$ on which **even factor-two approximation on $\{e^{-h},1,e^h\}$ requires exponential monotone circuit size**. The constants in the exponent may depend on $h$.

In fact the [size–accuracy inequality](Principle.md) holds for one sequence of cubic graphs simultaneously for all $0<h\le1$. This is a worst-case degree threshold. Disjoint copies of a fixed cubic graph can still be easy.

## The easy side

Components of a graph of maximum degree two are isolated vertices, paths and cycles. An even-order path has a unique perfect matching, an even cycle has two, and an odd-order component prevents any perfect matching. Multiply the component polynomials. An identically zero answer is represented by the constant zero.

## A deterministic criterion for the hard side

Let $a=\log(3/e)>0$. Choose $\epsilon>0$ small and an integer $L$ large enough that
$$
(3\epsilon+2/L)\log 2<a/4.
$$
Suppose a simple cubic bipartite graph on $2n$ vertices satisfies both requirements below for a constant $\alpha>0$.

* Every set of $s\le2\alpha n$ vertices induces at most $(1+\epsilon)s$ edges.
* The number of simple cycles of length at most $L$ is at most $\epsilon n$.

The number of perfect matchings is at least $3^n n!/n^n\ge e^{an}$ by the van der Waerden permanent bound applied to the adjacency matrix divided by three. See also [Gurvits and Leake](https://arxiv.org/abs/2609.21083) for background on this bound.

Fix any partition into parts of size at most $2\alpha n$. Let $D$ consist of the edges internal to the parts. Its cycle space over $\mathbb F_2$ has dimension at most $(3\epsilon+2/L)n$. Indeed a connected component with $v$ vertices and $m$ edges contributes $m-v+1$, by deleting a spanning tree and using the fundamental cycles. Trees contribute zero. Each remaining component contributes at most $\epsilon v+1$. At most $\epsilon n$ of them have at most $L$ vertices since each contains a distinct short cycle, and at most $2n/L$ others are possible.

Fix the set of crossing edges used by a perfect matching. The symmetric difference of any two completions lies in that cycle space, since each degree in the difference is even and crossing edges cancel. Subtracting a fixed completion injects the completions into the space. Thus at most $e^{an/4}$ completions use the prescribed crossing set.

Choose $\rho>0$ small enough that $\rho\log(3e/\rho)<a/4$. There are at most
$$
\sum_{i\le\rho n}\binom{3n}{i}\le \exp(\rho n\log(3e/\rho))
$$
possible small crossing sets, by evaluating $(1+x)^{3n}$ at $x=\rho/3$ and dividing by $x^{\rho n}$. Hence at most an $e^{-an/2}$ fraction of perfect matchings use fewer than $\rho n$ crossing edges. The estimate is uniform in the partition. This is exactly condition (1) of the principle.

## Existence by three permutations

Take three independent uniform permutations from the left side to the right and superimpose the corresponding matchings, counting parallel edges with their colors. Simplicity has probability bounded away from zero. Given the first permutation, at least a fraction $(1-1/n)^n$ of permutations avoid it by van der Waerden applied to the complement. Given disjoint first and second permutations, at least a fraction $(1-2/n)^n$ avoid both, by the same argument.

For a fixed set of $s$ vertices with $u$ on the left and $v$ on the right, take $t=\lfloor(1+\epsilon)s\rfloor+1$. If at least $t$ edges are internal, some $t$ of the $3u$ colored left slots land on these $v$ right vertices. For any given slots this probability is at most $(v/n)^t$, since within a color sampling is without replacement and colors are independent. For $s\le 2\alpha n<n$, a union bound over the vertex sets gives at most
$$
\binom{2n}{s}2^{3s}(s/n)^{(1+\epsilon)s}
\le [16e(s/n)^\epsilon]^s.
$$
Choose $\alpha$ so small that $16e(2\alpha)^\epsilon<1/2$. The sum through $\sqrt n$ tends to zero by a geometric bound with ratio $16e n^{-\epsilon/2}$, and the remaining tail by ratio $1/2$.

For each fixed even $\ell\ge4$ the expected number of simple cycles of length $\ell$ is bounded independently of $n$. At most $(2n)^\ell 3^\ell$ vertex and color prescriptions are possible. Inconsistent prescriptions have probability zero. Each consistent one specifies $\ell$ distinct permutation values across the colors and has probability at most $(n-\ell)^{-\ell}$ for $n>\ell$. Markov's inequality proves the short-cycle requirement with probability tending to one. Both requirements therefore hold together with simplicity for all large $n$. This proves existence and completes the degree threshold.

## Two positive values under a degree restriction

There is an additional strengthening for **any** bipartite perfect matching family satisfying the partition condition. If the output polynomial of the approximating circuit has degree at most $n$, two values $\{1,e^h\}$ suffice for the tradeoff (2), up to constants. No homogeneity assumption on intermediate gates is needed.

To see this sample the circuit monomials at the all-high input, weighting each coefficient by $e^{h\deg}$. Give every edge incident to a left vertex $v$ weight $e^{h(1+\sigma_v)/2}$ with independent signs. Divide the evaluated polynomial by its all-high value and multiply by $\exp((h/2)\sum_v(1-\sigma_v))$ over left vertices. For the target this gives one pointwise. For a circuit monomial of degree $d$ the sign average of the resulting ratio of monomial values is
$$
e^{h(n-d)/2}\prod_{v\text{ left}}\cosh\bigl((h/2)(u_v-1)\bigr).
$$
The prefactor is at least one. Hence the same Jensen estimate bounds expected left defect by $2\log K/\log\cosh(h/2)$. Repeat on the right and add. The product decomposition is unchanged, with factor masses evaluated at the all-high point. Lowering just the crossing edges to one provides precisely the suppression test. This proves the assertion. The unrestricted-degree result above uses three values.
