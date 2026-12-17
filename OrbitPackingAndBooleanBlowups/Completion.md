# A sharp sparsity threshold for binary rank two

A partial matrix specifies individual zeros and ones over $\mathbb F_2$. Its degree is the maximum number of specifications in any row or column. Count full matrices of rank at most two, with no multiplicity for their factorizations.

**Theorem.** At degree at most two, feasibility and exact counting are in polynomial time. At degree three, feasibility is NP-complete and counting is #P-complete under parsimonious reductions. The hard instances are square, contain a prescribed invertible two-by-two minor and have exactly one prescribed one per row and column. The input bits of a circuit are readable at designated cells and every satisfying input extends uniquely.

## Degree two

For $q=0,1,2$ count assignments of vectors in $\mathbb F_2^q$ to the row and column vertices with prescribed dot products on edges. Each component is an isolated vertex, path or cycle. Propagate counts indexed by the last vector, fixing the initial vector and testing the closing edge on cycles. Multiply component counts to get $T_q$.

Let $M_j$ count compatible matrices of rank exactly $j$. A fixed rank-$j$ matrix of size $a\times b$ has a number $f_{qj}$ of such factorizations depending only on these dimensions and ranks, by invertible row and column operations. For clarity, factor as $UV$ and sum over ranks $s$ of $U$ from $j$ through $\min(a,q)$. Its image is an $s$-space containing the given column space. There are

$$
f_{qj}=\sum_s {a-j\brack s-j}_2
\left(\prod_{i=0}^{s-1}(2^q-2^i)\right)2^{(q-s)b}
$$

choices in total, using the Gaussian binomial for the image, a surjection onto it and independent lifts of the columns. Solve $T_q=\sum_{j\le q} f_{qj} M_j$ successively up to $\min(2,a,b)$. The diagonal is positive. All counts have polynomial bit length for explicitly given dimensions.

## Unique graph extensions

Use three colors with named constants A, B, C and Boolean values A, B. Given a gate relation with $k$ allowed tuples, make the graph on $\{A,B,C\}^k$ joining words differing everywhere. Pin constant words to their colors. For each argument, including the output, the terminal is the word listing that argument across the tuples.

Every pinned proper coloring is a coordinate projection. Indeed the adjacency matrix is the tensor power of $J_3-I_3$ with degree $2^k$ and least eigenvalue $-2^{k-1}$ attained exactly on sums of mean-zero single-coordinate functions. For a color class of density $p$, splitting its indicator into constant and orthogonal parts in the zero adjacency quadratic form gives

$$
0\ge 2^k p^2-2^{k-1}p(1-p).
$$

All three densities must equal $1/3$, with equality in the spectral estimate. Each indicator therefore depends on just one coordinate, since two nonconstant summands would give at least three values by varying them independently. Each class fixes one symbol. Disjointness forces a common coordinate and the pins fix the permutation. Conversely every projection works.

Use AND and NOT gates, with at most $3^4$ vertices per gate. Give every wire its own vertex adjacent to C, including unused inputs. Enforce equal colors between terminals and wires, pin output to B, and use a reference triangle for A, B, C. Pins and equalities here mean membership in the same equivalence class of vertices. Every satisfying input determines all wires and then every gate coloring uniquely. Every vertex has an inequality edge.

## Degree three without losing a witness

For each end of every inequality edge create a separate copy with one row and one column. Write $u'$ for the opposite end of copy $u$. Prescribe

$$
M_{uu}=0,\qquad M_{u,u'}=1.
$$

For each equivalence class, order all its copies in a path and prescribe $M_{uv}=0$ for every forward step. If a step coincides with an inequality the instance is inconsistent. In that case output a fixed impossible instance, for example the fully prescribed three-by-three identity enlarged by a diagonal of prescribed ones with all other added cells free, allowing distinct spare cells for every input mark. Otherwise every row and column has at most three prescriptions. The two copies of the reference AB edge supply the invertible minor after swapping columns.

In a rank-two factorization write row vectors as $r_u$ and column vectors as $c_u$. Every factor is nonzero because of the ones. The diagonal forces $c_u$ to be the coordinate swap of $r_u$ (viewed as a column). Hence $M_{uv}$ is the binary determinant testing inequality of the three possible nonzero colors. The paths force equality throughout each class. Conversely these colors construct a completion. The reference triangle fixes all names up to a simultaneous permutation, which leaves the entire matrix unchanged. Reading entries against the triangle recovers every named color. In particular the column for A reads the Boolean bit on any wire row. This establishes the bijection. Evaluating gates, choosing projections and taking pairwise inequalities computes the extension in polynomial time. Membership follows by checking the full matrix. The standard circuit encoding of a polynomial-time witness verifier preserves its accepting inputs.

## Consequences using the external complexity notes

The following implications assume the cited theorems. Encode the dimension explicitly and use a polynomially bounded representation of the prescribed cells.

* By [Logarithmic Membership Comparability, Theorem 1](https://mkanat.github.io/axioms/complexity/comparability/one_wrong_answer_sheet.html), a deterministic polynomial-time algorithm guaranteed to give an incorrect joint feasibility vector on batches of $\lceil c\log_2 m\rceil$ instances of individual length at most $m$ (fixed positive integer $c$, $m\ge2$) implies P = NP. Indeed choose a power-of-two polynomial length bound for the circuit reduction, and run the comparator on the reduced batch. The batch size is logarithmic in the original length bound. Conversely a decider can flip the first answer.
* Mark the input cells. Promise their projection is a nonempty affine set over $\mathbb F_2$. Suppose polynomial-size randomized circuits produce polynomial-size predicates on full completions, selecting exactly one feasible completion with probability at least $c/\log_2 L$ for a fixed $c>0$ on sufficiently long promised instances of length $L$. Then NP is contained in P/poly by [Faster SAT Circuits, Theorem 1](https://mkanat.github.io/axioms/complexity/isolation/witness_isolation_and_sat_circuits.html). Compile the circuit instance, apply the filter to the computed extension and conjoin acceptance. Invalid inputs can use any dummy extension. The projection is exactly the original accepting set. Length grows polynomially, so the success guarantee loses at most a constant factor. One may multiplex advice for all polynomially many lengths and pad with unused gates. Conversely SAT circuits find a lexicographically first completion by prefix search, giving a deterministic filter.
* With success $\omega(1/n)$ uniformly on all satisfiable marked instances with $n$ input cells in the reduction, the same argument and Theorem 2 there give SAT circuits of size $(s+2)^{O(1)}2^{o(n)}$ on $s$-bit descriptions with $n$ inputs.

The affine promise concerns the marked projection only. No assumption on the geometry of the full completion set is used. The construction uses the classical coloring idea for rank problems and the least-eigenvalue bound. For broader context see [New Hardness Results for Low-Rank Matrix Completion](https://doi.org/10.4230/LIPIcs.MFCS.2025.37).
