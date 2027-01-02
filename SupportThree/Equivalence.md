# Monomial equivalence and all extra symmetries

Let the input consist of all coordinate axes and one projective point per triple of a linear triple system, with arbitrary nonzero coefficients on its three coordinates. Each coordinate pair occurs in at most one triple. Keep isolated coordinates. Complete by the span of ordered squares as in [Graphs](Graphs.md).

**Theorem.** Over any field, two such completions are linearly projectively equivalent exactly when their original lists are related by a coordinate permutation and invertible diagonal scaling. This holds even when particular equivalences exchange axes and triple points. For unit entries the test is just hypergraph isomorphism. We also describe every possible exchange below.

In particular, for unit entries the entire linear restriction of the support-three problem is GI-complete even for primes given in binary, with no enumeration of subsystems. For arbitrary entries the same GI conclusion holds with a fixed or unary prime by the coefficient construction in [Graphs, §5](Graphs.md) on the recovered lists. The connected tripartite construction in §6 there gives hardness with bijective projective witnesses in both regimes.

## 1. Extracting a monomial witness

Take a linear representative $A$ of a comparison. Use the coordinate matching in [Matching](Matching.md) to relabel the target. With $S_i$ the support of column $i$ we have the following facts.

* $i\in S_i$, and $S_i$ is a singleton or a target triple.
* For each source triple $T=\{i,j,k\}$ we have
$$
S_i\setminus\{i\}\subset S_j\cup S_k
$$
and its cyclic versions, with inclusion allowing equality.
* If $j\in S_i$ with $j\ne i$, some source triple contains $i,j$.
* The image of every source triple point is a target list point.

Call an index active if $|S_i|=3$. Analyze a source triple $T$ by the number of its active indices.

**None.** Its image has support $T$.

**One, say $i$.** The inclusion forces $S_i=T$. The image of the triple point has support in $T$. It differs from the image of axis $i$ and its $i$th entry is nonzero, so it is axis $i$.

**Two, say $i,j$.** Both $S_i$ and $S_j$ would have to contain $k$ and intersect one another at a second coordinate, by the inclusions and the bound of one on intersections of distinct triples. This is impossible.

**Three.** Each pair of column supports meets once and the three meeting points are distinct, since each support has to cover its two off-diagonal entries by the other two. Its unique unshared point is its own index. Thus all three entries on $T$ survive in the image of the triple point. The image has support exactly $T$.

Every source triple is therefore a target triple. The inverse comparison gives equality of counts, hence equality of triple systems after relabeling. Moreover each active $i$ belongs to exactly one triple having only one active index, namely $S_i$. Indeed choose $j\in S_i\setminus\{i\}$. Some source triple contains $i,j$, and the three-active case would make $j$ exclusive to its own column there. This leaves only the one-active case. In particular all off-diagonal entries of active columns lie on inactive rows.

Write $d_i=A_{ii}$. The required diagonal witness in the relabeled coordinates has entries
$$
c_i=\begin{cases}
-d_i & i\text{ active},\\
d_i & i\text{ inactive}.
\end{cases}
$$
On triples with zero or three active indices the diagonal action agrees projectively with $A$ by the exclusive coordinates. For a triple with just $i$ active, write its representative as $t_i e_i+t_j e_j+t_k e_k$. Its image is on axis $i$, so
$$
t_i A e_i=t_i d_i e_i-t_j d_j e_j-t_k d_k e_k .
$$
This gives precisely the desired projective action of the diagonal matrix on the triple, since $A e_i$ represents the target triple. The converse follows from transport of square spans. When all coefficients are one, a permutation of the triple systems already suffices.

The matching used here is unique for the given matrix. Indeed each inactive column is confined to its own row. Once these rows are used, every remaining column has only its diagonal row available. This also rules out any dependence on the initial choice of a nonzero determinant term.


## 2. A unique factorization for individual witnesses

For each triple $T$ fix a representative $t^T$ with coordinates $t_i^T$. In the source choose a set $I$ of indices satisfying the following rules.

1. Every triple meets $I$ in zero, one or three points.
2. Each $i\in I$ belongs to exactly one triple $C_i$ meeting $I$ only at $i$. Write $w_i=t^{C_i}/t_i^{C_i}-e_i$.
3. For every triple $T$ contained in $I$ require $\sum_{i\in T} t_i^T w_i=0$.

Define $R_I$ to fix the remaining basis vectors and send $e_i$ to $-e_i-w_i$ for $i\in I$. It is an involution since each $w_i$ uses only fixed coordinates. It exchanges axis $i$ with the point on $C_i$, fixes all triples disjoint from $I$, and acts by minus one on the chosen representative of any fully active triple. Hence it preserves the entire completion.

Every linear witness is uniquely
$$
A=M R_I
$$
for a monomial witness $M$ between the lists and a set $I$ satisfying these three rules. Indeed §1 specifies $M$ and the first two rules. The one-active equation there gives $M^{-1}A e_i=-e_i-w_i$ on all active columns. The third rule holds since the image of a fully active triple under $M^{-1}A$ is supported on that triple and the $w_i$ are supported outside it. Conversely the formula gives a witness, and the nonzero entries of $M R_I$ give back the same matching and active set. In the projective version only $M$ is taken modulo scalars.

In particular over a finite field the number of projective comparisons is the number of allowed sets $I$ in the source times the number of projective monomial comparisons. For unit coefficients over $\mathbb F_q$ the latter is the number of hypergraph isomorphisms times $(q-1)^{c-1}$ for $c$ connected components including isolates, since diagonal entries must agree across every triple. This is a count by unique parametrization. No polynomial bound on the number of sets is required for decision.

In odd characteristic with unit coefficients, a fully active triple is impossible. Its three two-element supports for $w_i$ would have to meet pairwise in distinct coordinates as in §1, giving coefficient two at each meeting. Thus only indices of degree one can be active, at most one per triple. In characteristic two an additional possibility occurs already with triples
$$
123,\qquad 145,\qquad 246,\qquad 356 ,
$$
where each string denotes its three coordinates. Take $I=\{1,2,3\}$. The three extra pairs $45,46,56$ cancel in the third rule. All six coordinates have degree two. The resulting nonmonomial comparison exchanges three axes with triples while preserving the completion.

For the prime-field four-density spaces of [Completion, §1](../CurvatureComplexity/Completion.md), this describes exactly the homeomorphisms modulo isotopy. It counts projectivities on the entire ambient space, even when two have the same effect on the marked points.
