# The exponent for symmetric subgraph circuits

**Answer to the symmetric version of [Grochow and Urisman, Open Question 1.11](https://arxiv.org/pdf/2606.26244v2#page=11).** The proposed bound $f(H)n^{O(\operatorname{tw}(H))}$ is impossible, even for paths or for matchings. In fact the exponent needed by symmetric circuits is linear in the vertex cover number. The lower bound holds already for exact evaluation on simple graphs. This does not give a lower bound for unrestricted arithmetic circuits.

Here is a quantitative derivation from known results. Let $H$ be a fixed finite simple undirected graph with an edge. On $n$ vertices put

$$
S_{H,n}(X)=\frac{1}{|\operatorname{Aut}H|}
\sum_{\phi:V(H)\hookrightarrow[n]}
\prod_{ab\in E(H)}X_{\{\phi(a),\phi(b)\}}.
$$

Changing between labeled and unlabeled normalization only costs a scalar. For patterns without isolates this is precisely the [orbit sum of §3](https://arxiv.org/pdf/2606.26244v2#page=23) after padding to $n$ vertices. Designated isolated vertices in a fixed pattern give an additional scalar counting choices of those vertices. With ordered-pair variables one may orient each pattern edge and specialize both directions of each host pair to the same variable and the diagonal to zero. This preserves the symmetry and yields the undirected sum up to a nonzero scalar. Alternatively the lower bound argument applies directly to the ordered inputs on symmetric adjacency matrices. Work in characteristic zero with symmetric arithmetic circuits in the sense of [Grochow and Urisman, Definition 3.5](https://arxiv.org/pdf/2606.26244v2#page=20). Every permutation of the host vertices must extend to a circuit automorphism fixing the output. Gates use addition and multiplication with arbitrary fan-in, and field constants are allowed.

Let $h$ be the maximum treewidth of a loopless homomorphic image of $H$ surjective on both vertices and edges. Write $s_H(n)$ for the least symmetric circuit size computing the polynomial. For all sufficiently large $n$ depending on $H$,

$$
\binom{n}{\lfloor h/2\rfloor+1}\ \le\ s_H(n)\ \le\ C_H n^{h+1}.
\tag{1}
$$

The lower bound also holds for the maximum gate orbit in the rigid circuit model. By [Curticapean, Dell and Marx, Fact 5.1](https://arxiv.org/pdf/1705.01595#page=19), $h$ is within absolute constant factors of the maximum matching size. This size is between half the minimum vertex cover number and that number, since endpoints of a maximal matching cover all edges.

## 1. Small gate orbits give small supports

We include the quantitative step for clarity. It is a version of the support and game arguments of [Dawar and Wilsenach, §4](https://arxiv.org/pdf/2107.10986#page=13). A support for a gate is a set of host vertices whose pointwise stabilizer fixes that gate.

We can identify gates with identical formal expressions, keeping multiplicities of children as a multiset. This never increases size. Relabeling inputs acts on the resulting expressions, since any extending automorphism sends a gate to a gate with exactly the relabeled expression. The action is now unambiguous. This reduction is only for the lower bound.

Fix $r\ge3$, let $n\ge4r$ with $n>8$, and suppose all gate orbits have size strictly below $\binom nr$. For each gate its stabilizer inside the alternating group has index below $\binom nr$. By [Dixon and Mortimer's small-index theorem as stated in Dawar and Wilsenach, Theorem 4.10](https://arxiv.org/pdf/2107.10986#page=14), all even permutations fixing some set $A$ of size less than $r$ pointwise fix the gate.

In fact every gate has a support of size less than $r$ for the full symmetric group. For inputs use the endpoints or the empty set. Induct up the circuit. For an odd permutation fixing $A$ and a child with support $B$ of size less than $r$, compose on the right with a transposition off $A\cup B$. The resulting even permutation fixes the parent and has the same effect on this child. The original permutation therefore preserves each child's multiplicity in the parent. As this holds for every child, it fixes the expression. Thus $A$ is a support.

We use also the following consequence for matrices with independent row and column permutations. On square matrices of side $n$ with all orbits smaller than $\binom nr$, the identical argument in each symmetric factor gives supports of at most $r-1$ rows and $r-1$ columns. Indeed the separate pointwise stabilizers generate the product stabilizer, and in the induction only vertices of the current sort need be avoided. The argument works for rectangular matrices when the orbit bound is below the corresponding binomial on each side and each side satisfies the size conditions.

## 2. Supports and the counting game

If all gates have supports of total size at most $b$, then inputs equivalent in the bijective $2b$-pebble game have the same output. The same proof works for sorted rows and columns with rational edge weights, treating each weight as a relation.

Recall that a winning position for Duplicator is a partial isomorphism. With a pebble pair free, Duplicator can choose a bijection extending the position such that any new placement matched by that bijection remains winning. Winning positions are closed under forgetting pebbles.

Inductively, if a support $A$ of size at most $b$ for a gate is matched by a winning position, then its value equals that of the transported gate on the other input. Transport by any permutation extending the matching gives the same gate. For inputs the assertion follows from partial isomorphism, using the endpoint support. Any support of size at most $b$ for an edge variable contains both endpoints when there are at least $b+2$ vertices of each relevant sort, as we may assume.

For the induction, partition the children into orbits of the pointwise stabilizer of $A$. Each orbit has constant multiplicity. For a representative with support $B$, enumerate placements of the ordered vertices of $B\setminus A$ outside $A$ without repetitions and respecting sorts. Each placement determines the transported child uniquely. Every member of the orbit occurs equally frequently by transitivity. The bijective game matches the placements bijectively with those on the other side, using one new pebble pair at a time and at most $2b$ pairs altogether. The correspondence is a bijection because at each prefix of the placement it matches the available next choices bijectively. Each matched child has the same value by induction after forgetting surplus pebbles. The two orbits have equal sizes and identical repetition factors by transport. Thus the multisets of values agree for each orbit, proving the induction step. The output has empty support.

## 3. Fixed patterns and arbitrarily large hosts

For $h\ge4$ take $r=\lfloor h/2\rfloor+1$. Put $b=r-1$. By [Neuen, Theorem 1.3](https://arxiv.org/pdf/2304.07011#page=2), there are simple graphs indistinguishable by $(2b-1)$-dimensional Weisfeiler–Leman refinement on which the two subgraph counts differ, because $2b-1<h$. Equivalently Duplicator wins with $2b$ pebble pairs, by the standard counting logic and bijective game characterization of Weisfeiler–Leman equivalence. The two hosts have equal order.

They can be enlarged to **every** greater order by adjoining equally many isolated vertices. Duplicator combines the old strategy with a fixed matching of the added vertices. For patterns without isolates the counts are unchanged. If $H$ has $z$ isolates and $a$ other vertices, its count at order $n$ is the count of its nonisolated part times $\binom{n-a}{z}$, since subgraphs need not be induced. Thus the inequality persists. Sections 1 and 2 give the lower bound in (1). For $1\le h\le3$ even the input orbit has size $\binom n2$, since the polynomial depends on every edge and so does the count on simple graphs for $n\ge |V(H)|$.

For the upper bound apply Möbius inversion on the partition lattice of $V(H)$ to the injectivity condition. Each term is a homomorphism polynomial on a quotient, setting diagonal variables to zero and retaining parallel edges as powers. The underlying simple graph of any nonzero term has treewidth at most $h$. Use a fixed tree decomposition of width at most $h$, with single-vertex introduction and forgetting steps and binary joins. For each bag keep a gate for each assignment of its vertices to the host. Sum over forgotten labels, multiply the two tables at joins for identical assignments, and multiply each edge weight at one chosen bag containing its endpoints. This evaluates the sum over all homomorphisms, since subtrees share only their bag labels. There are at most $n^{h+1}$ assignments per bag, and each forgetting step uses at most that many wires in total. Permuting the host relabels all gates compatibly. Combining the finitely many quotient terms proves (1). This is the undirected version of the construction in [Dawar, Pago and Seppelt, Theorem 7.1](https://arxiv.org/pdf/2502.06740#page=38).

In particular, for paths of growing length or matchings of growing size, the treewidth stays one and $h$ grows without bound. Given any proposed absolute exponent, first fix a pattern making the lower exponent larger. Then let the host order grow with that pattern fixed, absorbing any prefactor depending only on the pattern. This proves the negative answer.
