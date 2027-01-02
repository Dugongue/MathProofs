# Tensor isomorphism with repeated pairs confined to paths

Use the coordinate axes and a simple list of triples with all entries one. The multiplicity of a coordinate pair is the number of listed triples containing it. Form the graph on the coordinates whose edges are the pairs of multiplicity at least four.

**Theorem.** Even when this graph is a disjoint union of paths and isolated vertices, quadratic completion equivalence has the polynomial-time many-one degree of trilinear tensor isomorphism over each prime field. This holds uniformly in a binary prime. The input squares can be required independent.

Thus outside the edges of a single linear forest each pair is used at most three times. The forest can also be required to be a subgraph of the consecutive pairs in the input order. In comparison, if every pair is used at most once, the degree is GI by [Equivalence](Equivalence.md). These statements neither separate the degrees nor decide the unrestricted problem with a fixed cap of two or three on **every** multiplicity.

## 1. A path of copies

Start with the signed lists of [Cycle, §3](Cycle.md) with the indicated padding to common dimension $n$. Write $\pi$ for the downstairs map there. Regard each old seed of support two or three as having specified signs on its indices. In the binary case read all signs as positive.

For each old coordinate $i$ take a path of $L$ coordinates $i_1,\ldots,i_L$. Let $\epsilon_a=(-1)^{a-1}$ and let $S$ be signed summation, taking $e_{i_a}$ to $\epsilon_a e_i$. Take $L$ a common multiple of six large enough to assign **a different copy to each occurrence** of an index in an old pair or triple, with the prescribed sign, avoiding positions one and three. Twice the total number of incidences plus twelve rounded up to a multiple of six suffices, using the larger bound on the two inputs. Each old triple gives one triple on its assigned copies. Each old pair gives a pair on its assigned copies, to be implemented below.

First describe three more families of tests, before implementing the pairs.

1. Require zero on all adjacent pairs within each path.
2. For $b\ge a+2$ include the triple $i_a,i_{a+1},i_b$.
3. For each two distinct paths $i,j$ traverse the $L$ by $L$ array of pairs $(i_a,j_b)$ row by row, reversing direction in alternate rows. For each step include the triple formed by the union of the two successive pairs. Each step changes just one index by one, so the union has size three and contains a path edge.

Include all axes. A quadratic vanishing on these tests has zero diagonals. Write $b_{xy}$ for the coefficient on two distinct coordinates $x,y$. The second family forces all within-path coefficients to vanish, by induction on distance using the adjacent pairs. The third forces successive cross coefficients in the traversal to be negatives of one another. Thus for some constants $c_{ij}$ the entries are
$$
b_{i_a j_b}=\epsilon_a\epsilon_b c_{ij}.
$$
Consequently the polynomial is a pullback by $S$. The tests on assigned copies are exactly the old signed tests for its downstairs polynomial. Conversely all these equations hold on any such pullback. This proves that the full space of vanishing quadratics before pair removal is the span of the components of $q_T\pi S$.

Each nonadjacent pair in a path occurs at most twice in the second family, once as the outer pair and once as the shorter pair. A cross pair occurs at most twice in the third family, by the predecessor and successor of its cell. Assigned-copy tests add at most one occurrence to any cross pair. The graph of pairs of multiplicity at least four is therefore already confined to the paths.

## 2. The binary field

Introduce a single additional coordinate. Implement each pair by its triple with that coordinate. Retain all axes and all triples from §1. A pair involving the extra coordinate is used at most three times, from at most two path edges and one assigned pair.

This is precisely the chart construction of [Cycle, §4](Cycle.md) applied to the expanded list. In the chart coordinate equal to the sum of all coordinates, the nonzero completed points are $(1,v)$ for $v$ on the old expanded cone. Hence any comparison induces an affine comparison of those cones, whose linear part transports their polar systems by the binary identity in that section. Quotienting the common polar radical removes exactly $\ker(\pi S)$. The recovery lemma of [Cycle, §2](Cycle.md) gives a tensor witness. Conversely the linear lifts through $\pi S$ given there lift through the chart, since the kernel dimensions agree.


## 3. Odd primes

Add five auxiliary coordinates $h_1,\ldots,h_5$ ignored by $S$. Retain all axes and all triples from §1. Use the following additional triples, omitting the pairs themselves.

* Include all triples on the five auxiliary coordinates.
* For every copy $x$ and $1\le j<5$ include $x,h_j,h_{j+1}$.
* For each adjacent pair $i_a,i_{a+1}$ include its triples with $h_1,h_2$ if $a$ is odd and with $h_5,h_4$ if $a$ is even. These are two separate triples in either case.
* Include $i_1,i_3,h_3$ for each path, and use $h_3$ to implement each assigned pair.

For any quadratic vanishing on this list the coefficients among the auxiliary coordinates are a common $\lambda$ with $3\lambda=0$, by the complete five-coordinate calculation in [Cycle, §5](Cycle.md). Subtract $\lambda F$, where $F$ is the sum of all square-free quadratic monomials on the entire ambient space. This preserves the tests. Denote the remaining coefficients again by $b$.

The tests with two auxiliaries now give
$$
b_{x h_j}=(-1)^{j-1} t_x .
$$
The two tests on each adjacent pair $x,y$ give $b_{xy}=0$ and $t_x+t_y=0$, since two is invertible. The triple $i_1,i_2,i_3$ from the second family of §1 gives $b_{i_1 i_3}=0$. Thus the test with $i_1,i_3,h_3$ forces $t_{i_1}+t_{i_3}=0$, and these two summands are equal. All $t_x$ vanish by propagation. We have recovered exactly the pairs in §1 and eliminated every auxiliary coefficient. Conversely the pullbacks from §1 satisfy the additional triples, and $F$ satisfies them in characteristic three. The full system is therefore the span of the components of $q_T\pi S$, plus $kF$ just in characteristic three.

Check the multiplicities. An auxiliary pair not consecutive on its path occurs three times. A copy paired with an auxiliary coordinate occurs once for each neighbor of the latter on the auxiliary path, hence once or twice. The tests for adjacent pairs of copies add at most one occurrence for each of $h_1,h_2,h_4,h_5$ by the alternating choice. The tests using $h_3$ add at most one occurrence per copy since positions one and three are reserved. The only extra within-path nonadjacent pair used is the first with the third, used once more. Thus every pair outside the indicated paths has multiplicity at most three.

## 4. The extra form

For odd primes other than three the same radical quotient and linear lifting as in [Cycle, §2](Cycle.md) complete the reduction. In characteristic three the dimension $m=nL+5$ now satisfies $m=2$ in the field. The polar matrix $J-I$ of $F$ has inverse $-I+J$, where $J$ is the all-ones matrix. All forms in the pullback summand have polar rank at most $\dim V$, with $V$ the space of $q_T$. Every form outside it has polar rank at least $m-\dim V>\dim V$ since $n\ge\dim V$ and $L\ge6$. Thus any comparison still preserves the pullback summand and yields a tensor witness.

The rows of $S$ have disjoint supports, coordinate sum zero and self dot product $L=0$ in the field. Their span is therefore totally isotropic for $-I+J$. The hyperbolic extension argument of [Cycle, §5](Cycle.md) applies to this common signed summation on the two inputs. Any desired invertible map in the $n$ old coordinates lifts through $S$ to an isometry of $F$. In particular use a lift through $\pi$ of the given tensor witness. This proves the converse including the extra equation.

All list lengths and dimensions are polynomial in the old list size. Path interiors and the auxiliary path can be ordered consecutively, and thinning to a basis of the square span with all axes retained can only decrease pair multiplicities. The reduction back to TI is [Completion, §2](../CurvatureComplexity/Completion.md). Section 1 there gives the same classification for the corresponding four-density admissible loci in McCormick's framework, using the finite lists as input.

