# Solving finite constraints by the size of their separators

**Decision rule.** For a finite-domain problem with an elimination order, form the filled graph below and compute
$$
 W=\sum_v d_v\prod_{i\in S_v}d_i,\qquad
 B=\sum_v\prod_{i\in S_v}d_i.
$$
The solver in [graphs.py](Source.md) visits exactly $W$ assignments to local groups of variables and records $B$ pairs of integers or infeasibility markers. Both numbers are known before looking for a solution. A checker uses the same number of local assignments on a valid certificate. The method solves arbitrary explicit finite constraints with additive costs. Section 3 applies it to the minimum size of a returned tensor for an entire family of arithmetic inputs.

## 1. Input and results

A problem uses zero-based variable numbers. JSON examples for the two tasks follow.

~~~json
{
  "kind": "graphs",
  "domains": [2, 3, 2],
  "constraints": [
    {"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
    {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}
  ],
  "costs": [[0, 2], [0, 0, 0], [1, 0]],
  "budget": 1,
  "order": [0, 2, 1]
}
~~~

The default task is `csp`. Each domain is $\{0,\ldots,d_i-1\}$ for a positive integer $d_i$. Scopes list distinct variables in the order of the allowed tuples. Duplicate tuples have no effect. A constraint with empty scope is true exactly when the empty tuple is allowed. Costs are optional nonnegative integer lists indexed by variable and value, defaulting to zero. If supplied, a nonnegative budget bounds the sum of chosen costs. The example has minimum zero at $(0,1,1)$.

~~~json
{
  "kind": "graphs",
  "task": "catalyst",
  "vertices": 5,
  "edges": [[0, 1], [0, 2], [0, 3], [0, 4]],
  "inverted": [1, 2, 3, 4],
  "budget": 2
}
~~~

Each nonempty edge is a list of distinct vertices and may have any cardinality. This task has a positive integer **mode dimension** budget. Omitting `inverted` asks for the rational optimum. Supplying the list asks for the optimum over the integers with those vertex primes inverted. In the example the center is unavailable, so all four leaves must be used. The optimum is $16$ and the answer is false. Without the list the optimum is two and the answer is true. Inverting just the center also suffices. With no edges take the identity conversion, of cost one.

Both tasks accept an optional permutation giving the elimination order. The functions `recognizes(p)` and `bound(p)` check the input, with the latter returning $W$ or `None` for unsupported input. Use the bound to decide whether to run the solver. The function `solve(p)` returns `None` on unsupported input. Otherwise the result gives a Boolean answer, the work count, and a certificate containing the order, the local tables, the optimum, its multiplicity and one optimal assignment. Infeasibility has null optimum, null witness and count zero. An over-budget but feasible problem still comes with its optimum. For catalysts the assignment is a bit vector marking selected vertices, and the count is the number of smallest permitted covers. No count of tensor isomorphisms is intended. The function `verify(p, result)` checks the supplied certificate, including negative answers.

## 2. The separator bound and its proof

Join any two variables that occur together in a constraint. When eliminating $v$, let $S_v$ be its remaining neighbors, connect all pairs in $S_v$, then remove $v$. In the absence of an explicit order take the vertex minimizing $d_v\prod_{i\in S_v}d_i$, breaking ties by its number. This choice is a heuristic. The bound holds for **every** order. If there are $n$ variables of domain size at most $D$ and at most $w$ remaining neighbors at each step, then $W\le nD^{w+1}$ and $B\le nD^w$. For example a forest of binary variables in a leaf-first order has $W=4n-2c$ for $c$ connected components. A path of one thousand vertices takes 3,998 local assignments. For the rational catalyst problem on this path the optimum is $2^{500}$, attained by 501 covers. Indeed the complement of a minimum cover is a set of 500 nonconsecutive positions. Subtracting $0,1,\ldots,499$ in order gives a 500-subset of 501 positions. The same recurrence counts these optima without enumerating all subsets.

This is a version of [Dechter's bucket elimination](https://doi.org/10.1016/S0004-3702(99)00059-4). Keep a list of original relations and previously computed tables. Take all remaining items mentioning $v$. Their joint set of variables, with $v$ itself included, is precisely $\{v\}\cup S_v$. This holds initially by construction and inductively because the output table on $S_v$ represents exactly the graph fill. Isolated variables are processed as well.

For each assignment on $S_v$, examine all $d_v$ choices at $v$. Reject a choice violating a relation or giving an infeasible child row. Otherwise add its unary cost to all child minimum costs, multiplying the child counts. Record the smallest total and the sum of counts attaining that total. With no feasible choice record the pair $[\mathrm{null},0]$. Rows are in lexicographic order of values, with separator variables sorted by number. Remove the consumed items and insert this table.

The consumed tables describe disjoint sets of previously eliminated variables. Each is used once, so conditioned on the current values their minimizing extensions combine independently. This proves the recurrence and the multiplicity by induction. At the end check constant constraints, add costs and multiply counts from empty-scope tables. The empty product has count one. Following minimizing choices in reverse order supplies a witness.

The verifier builds the active scopes directly, independently of the solver's filled graph and parent links. For each row its value must be a lower bound for every feasible choice. Its reported positive count must equal the number attaining the bound with child multiplicities included. An infeasible row passes exactly when there are no feasible choices. The checker also tests the witness against the original problem.

The work unit is one choice at $v$ with a fixed separator assignment. It counts a choice even when an early test rejects it. $W$ excludes graph planning, input reading, relation lookups, arithmetic and output encoding. The implementation has polynomial overhead per unit and polynomial planning overhead in the explicit problem size including the number of variables. Counts have at most $1+\sum_i\log_2 d_i$ bits and costs are bounded by the sum of the largest unary costs. The method therefore gives a polynomial-time sufficient condition whenever $W$ is polynomial in that size. A large $W$ for one order gives no lower bound for other algorithms or orders.

## 3. From hypergraph covers to exact tensor costs

Let $\mathcal E$ be a nonempty family of nonempty subsets of a finite vertex set $V$. For $S\subseteq V$ write $\tau_S$ for the minimum cardinality of a subset of $S$ meeting every edge, with value infinity if none exists. Write $\tau=\tau_V$.

**Theorem.** There are two equal-rank finite free commutative $\mathbb Z$-algebras $A,B$ and distinct vertex primes $p_i$ for which the following holds. For every positive $a$, consider a conversion
$$
 M_A^{\otimes a}\otimes C\longrightarrow M_B^{\otimes a}\otimes C
$$
over a ring $R$. Here $M$ is the multiplication tensor, $C$ is a nonzero three-tensor on finite free modules, and a conversion applies three independent linear maps after grouping corresponding modes. Over $\mathbb Q$ the simultaneous minimum of the three mode dimensions of $C$ is $2^\tau$. Over $\mathbb Z[1/p_i:i\in S]$ it is $2^{\tau_S}$, with infinity meaning no conversion. The lower bounds apply to each mode separately. One optimal catalyst works at every power.

Consequently the solver uses binary variables on available vertices and the singleton domain $\{0\}$ elsewhere. Each edge requires a nonzero bit among its vertices. Minimize the sum of the bits, then raise two to that minimum. This computes the exact mode threshold symbolically. The reported work counts these combinatorial tests. It excludes expanding the number fields or the tensors.

### Construction

Choose distinct primes $p_i\equiv1\bmod4$ and put
$$
 \omega_i=(1+\sqrt{p_i})/2,\quad
 L=\mathbb Q(\sqrt{p_i}:i\in V),\quad
 \Lambda=\bigotimes_i\mathbb Z[\omega_i].
$$
Such primes can be obtained successively by taking an odd prime factor of $(2\prod p_i)^2+1$. The sign-change group of $L$ is $G=\mathbb F_2^V$. Indeed by induction the products of distinct earlier square roots are a basis with distinct sign characters. A square root of a rational in that field must be a sign eigenvector, hence a rational multiple of a single such product. A new prime is excluded by its valuation. This also proves that $\Lambda$ embeds in $L$ and has the indicated tensor basis of products of the $\omega_i$.

For each edge $e$, put $F=\mathbb F_2^e$. For $K\le F$ define integers recursively by $u(F)=1$ and $u(K)=-\sum_{K<J\le F}u(J)$ for proper $K$. Let $c_K=|K|u(K)$ and divide all $c_K$ for this edge by their positive common greatest divisor $g_e$. On the positive side use $c_K/g_e$ copies of the transitive set $F/K$ whenever $c_K>0$. On the negative side use $-c_K/g_e$ copies when $c_K<0$. Inflate to $G$ by projection to the edge. The difference in fixed-point counts at any $H\le G$ is
$$
 \frac{|F|}{g_e}\sum_{K\supseteq\pi_e H}u(K)
 =\frac{|F|}{g_e}\,{\bf1}_{\pi_e H=F}. \tag{2}
$$
Indeed the cosets of $K$ are either all fixed or none are. At $H=0$ the difference vanishes, so the two sets have equal size.

Take disjoint unions over the edges to obtain $X,Y$. Replace each orbit $G/J$ by the invariant ring $\Lambda^J$ and disjoint unions by products of rings, obtaining $A,B$. Each invariant ring is finite free as a submodule of a free abelian group, and its rational extension is $L^J$ by clearing denominators. Its geometric homomorphisms to $\overline{\mathbb Q}$ correspond to $G/J$ by field embeddings. For an ordinary graph edge the positive orbits consist of a regular orbit and two singletons, and the negative ones are the three two-point orbits. Thus the graph case uses mode dimension six per edge.

### Exact size of the tensor represented by the edges

Each mode of the original tensor pair has dimension
$$
 \sum_{e\in\mathcal E}\ \prod_{a=0}^{|e|-1}(1+2^a).
$$
For completeness let $N(t,r)$ count codimension-$r$ subspaces in a binary vector space of dimension $t$. By duality this also counts $r$-dimensional subspaces. Splitting the latter according to containment in a fixed hyperplane gives
$$
 N(t,r)=N(t-1,r)+2^{t-r}N(t-1,r-1).
$$
In the second case choose the intersection and lift a vector outside the hyperplane modulo that intersection. Taking out-of-range terms as zero, induction gives
$$
 \sum_r N(t,r) 2^{\binom r2}z^r=\prod_{a=0}^{t-1}(1+2^a z).
$$
Evaluating at $-1$ in each positive-dimensional quotient $F/K$ shows that $u(K)=(-1)^r2^{\binom r2}$ for $r=\operatorname{codim} K$. Thus $g_e=2^{t-1}$ for $t=|e|\ge1$, since the minimum of $t-r+\binom r2$ is $t-1$. The positive side contributes $2\sum_{r\ \mathrm{even}}N(t,r)2^{\binom r2}$ points. The evaluations at $1$ and $-1$ give the asserted product. In particular a three-vertex hyperedge costs thirty dimensions. The fixed-count discrepancy in (2) is exactly two for every edge on which the projection is full.

### An upper bound from a cover

Let $T\subseteq S$ be a cover. Over $R$ take the algebra
$$
 E=\bigotimes_{i\in T} R[\omega_i].
$$
For the rational assertion take $R=\mathbb Q$ and $S=V$. Put $U=\mathbb F_2^{V\setminus T}$, viewed as the sign changes vanishing on $T$. All subgroups of $U$ have equal fixed counts on $X,Y$ by (2), so $X$ and $Y$ are isomorphic as $U$-sets. Indeed after cancelling equal transitive orbits, a largest remaining stabilizer fixes points only in orbits of its own type, impossible by equality of counts.

Each algebra for $i\in T$ splits into two factors over $E$, since the two generator roots differ by the unit $\sqrt{p_i}$. Write $P=E\otimes_R\bigotimes_{i\notin T}R[\omega_i]$. Over $E$ the algebra $\Lambda$ therefore becomes the algebra of functions $f:G\to P$ with $f(ug)=u f(g)$ for $u\in U$, with $G$ acting by right translation. To see this, evaluate the translated input at the chosen roots for $T$, leaving the other factors untouched. Values on representatives of $U\backslash G$ are exactly the independent split components. Taking $J$-invariants gives $U$-equivariant functions $G/J\to P$. Invariants commute with this base change since they are kernels of differences of actions and $E$ is flat over $\mathbb Z$. Thus the isomorphism of $U$-sets gives $A\otimes E\simeq B\otimes E$. Multiplication tensors of tensor products are grouped products, so $M_E$ works at one copy and by sequential reuse at all powers. Its three dimensions are $2^{|T|}$.

### Extracting a cover from any catalyst

All orders and modules below are over $R$. Intersect the rational supports of $C$ in each mode with their ambient lattices, where a support is the image of the flattening onto that mode. These saturated submodules are direct summands over the principal ideal domain $R$, and adapted bases show that $C$ belongs to their tensor product. The multiplication tensors have full rational supports by their units. Under grouped products supports tensor together, since flattenings tensor together up to permutations. Consequently the maps of a conversion restrict to square maps on the corresponding saturated supports. Indeed over the fraction field a map must carry the source support onto the target support by equal dimension and containment. Its integral restriction then carries the intersected lattices into each other in the indicated direction.

These restricted maps are invertible over $R$. To prove it, each mode flattening of a multiplication tensor over $R$ is a split surjection onto its mode, by inserting the unit or evaluating at the unit. The flattening is therefore equivalent to a padded identity. The maximal minors of a mode flattening on the two sides generate the same nonzero ideal, because both matrices are equivalent to the same repeated catalyst flattening with zero padding. By Cauchy–Binet the target ideal is contained in that ideal multiplied by the determinant of the map in this mode. Cancellation of nonzero principal ideals forces that determinant to be a unit.

On the saturated supports write $D$ for the centroid of $C$, the triples of endomorphisms with equal action on the three respective modes of $C$. After extension to $\mathbb Q$ each mode action on $C$ is faithful by full support. For two such triples $f,g$,
$$
 f_1g_1 C=f_1g_2 C=g_2f_1 C=g_2f_3 C=f_3g_2 C=f_3g_1 C=g_1f_1 C.
$$
The same applies in each mode, and moving both operations to another mode in reverse order proves closure under products. Thus $D$ is a commutative unital algebra, finite free as an $R$-submodule of a free module. Its equations are linear so formation commutes with extension to $\overline{\mathbb Q}$.

For every commutative finite free unital algebra $P$ of positive rank, the centroid of $M_P\otimes C$ is $P\otimes D$. Indeed elements of $P$ act by multiplication on the output and transposed multiplication on the inputs. All centroid operators commute with these actions. On the regular module a commuting operator is multiplication by its value at one, and the dual statement follows by transposition. In catalyst bases this applies entry by entry to the blocks of the three operators. Expand these entries in a basis of $P$. The centroid identities now hold separately at each coefficient since multiplication tensors acted on by the different basis elements of $P$ are independent, as seen by evaluating at $(1,1)$. This gives the asserted algebra identity. Conjugating centroid operators through the conversion therefore yields
$$
 A^{\otimes a}\otimes D\simeq B^{\otimes a}\otimes D. \tag{3}
$$

Use the finite set of geometric homomorphisms from such an $R$-algebra to $\overline{\mathbb Q}$. For each uninverted vertex prime fix a place above that prime. The images reduce at this place by integrality. For a subgroup $\Gamma$ of the absolute Galois group and any list of nonnegative integer exponents $b_i$, consider
$$
 J(U)=\sum_{x\colon U\to\overline{\mathbb Q},\ \Gamma x=x}
        \prod_{i\notin S} c_i(x)^{b_i},
$$
where $c_i(x)$ counts **all** geometric homomorphisms with the same reduction as $x$ at $p_i$. For $R=\mathbb Q$ use $S=V$. This sum is additive under products because idempotents distinguish the factors even after reduction. It is multiplicative under tensor products because geometric homomorphisms are pairs, and their reduction classes are products. It is invariant under isomorphisms by precomposition. No compatibility between the places and $\Gamma$ is needed.

Choose a geometric homomorphism $y$ of $D$. One exists since its rational extension is a nonzero finite-dimensional algebra and any residue field embeds in $\overline{\mathbb Q}$. Let $\Gamma$ be the stabilizer of $y$, with image $H$ in $G$. Since $J(D)>0$ for every list of exponents, (3) gives $J(A)=J(B)$ after cancellation and taking positive integer powers into account. By linearity the same equality holds with the monomial weight replaced by any polynomial in the class sizes. In particular it holds for the indicator that every class size is one, by interpolation on the finite list of positive integers up to the common rank of $A,B$. This interpolation is performed **after** cancelling the positive weights.

On a factor $\Lambda^J$ the reduction class at $p_i$ of the embedding $gJ$ consists exactly of the cosets in $g(J+\langle e_i\rangle)$, where $e_i$ flips the $i$th root. Indeed the two values of $\omega_i$ agree modulo that place. Conversely two cosets separated modulo $J+\langle e_i\rangle$ are distinguished by a binary character vanishing on that subgroup. The corresponding monomial in square roots belongs to $\Lambda^J$, omits $\sqrt{p_i}$ and has opposite, nonzero reductions at the odd prime $p_i$. Therefore singleton reduction at all uninverted primes means being fixed by the coordinate subgroup $U_0=\mathbb F_2^{V\setminus S}$.

It follows that $X$ and $Y$ have equal fixed counts for $H+U_0$. Formula (2) has only nonnegative differences, so no edge projection of $H+U_0$ is surjective. Take a matrix of basis rows of $H+U_0$. Its columns at all uninverted vertices are independent because the corresponding coordinate vectors are in the row space. Extend these columns to a column basis. The chosen vertices contain no edge, since independent columns on an edge would give surjective projection. Their complement is an allowed cover of size $|V|-\dim(H+U_0)\le |V|-\dim H$.

Finally, the orbit of $y$ has size at least $[G:H]$. Over $\overline{\mathbb Q}$ a finite-dimensional commutative algebra is a product of local Artinian algebras, one for each geometric homomorphism. Their identity idempotents act on each mode support of $C$ by nonzero mutually orthogonal projections by faithfulness. Each support therefore has dimension at least the orbit size, hence at least $2^{\tau_S}$. An impossible cover precludes any conversion. This proves the lower bound and the theorem.

