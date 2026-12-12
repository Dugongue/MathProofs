# Two nonidentity coordinates per generator: two graph tests and a sharp 4/3 bound

**Status.** Written proof. The graph test for the algebraic bound and the sharp example are unconditional. The general analytic test uses a stated p-adic independence hypothesis.

Let Γ be given by m generators in 𝔾_m^d(ℚ). Each generator has at most two coordinates different from 1, and each such coordinate is a prime other than the fixed p. The generators need not be independent. Write a for the dimension of their p-adic closure and b for [Poonen's bound](https://math.mit.edu/~poonen/papers/leopoldt.pdf), the minimum of dim H+rank Γ−rank(Γ∩H) over algebraic subgroups H.

Both dimensions admit deterministic polynomial-time graph algorithms under the logarithm hypothesis below. In this class b≤4a/3, sharply. The companion note *Testing equality of p-adic closure dimensions is symbolic determinant testing* gives symbolic determinant hardness as soon as three coordinates per generator are allowed. The two-coordinate algorithm needs no bound on the number of generators meeting a coordinate.

## 1. Graphs and tests

Discard identity generators. Coordinates are vertices. A generator supported on two vertices gives an undirected edge with the two primes as its labels at the corresponding ends. A single-coordinate generator marks its vertex. Parallel edges are allowed.

Associate a letter X_q to each prime. Traversing an edge with departure and arrival labels q,r appends the word X_q X_r^{-1}. A connected component on v vertices contributes v or v−1 to each dimension as follows.

* If it has a marked vertex it contributes v to both.
* Otherwise it contributes v−1 to a precisely when every closed walk is even and its word has zero exponent sum in each letter.
* It contributes v−1 to b precisely when every closed walk is even and its word reduces to the empty word by cancelling adjacent inverse pairs.

The test for a assumes [weak p-adic Schanuel for logarithms, OpenAI family 382, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex). It suffices that distinct monomials of equal degree in the selected prime logarithms never agree up to sign. One checks only fundamental cycles for a spanning tree, since parity and both word evaluations respect concatenation and inverse traversal. Word lengths in these tests are linear in the component size.

## 2. Matrix interpretation and the first test

Let M(X)=Σ_q X_q M_q have a column per generator, replacing q by X_q and 1 by zero. The dimension a is the rank after X_q=log_p q, by the local logarithm on a finite-index subgroup. The value b is

    min_{U⊆ℚ^m} (m−dim U + dim Σ_q M_q U).

Indeed for a connected subtorus with rational cocharacter space W the exponent combinations mapping into the subtorus span ∩_q M_q^{-1}W by prime factorization and clearing denominators. The generator kernel cancels from the difference of ranks. Now use W=Σ_q M_q U in one direction and U=∩_q M_q^{-1}W in the other. Passing to connected components of algebraic subgroups leaves the ranks unchanged. The minimum adds under direct sums. To see the lower bound for two blocks, split U by its intersection with the first domain and its projection onto the second. The corresponding image spans respectively lie in the first-block intersection and equal the second-block projection of the total image span. The reverse inequality uses direct sums of choices of U.

All log values are nonzero, so the left kernel of each connected block has dimension at most one by propagation along a spanning tree. A marked vertex forces that kernel to vanish. Otherwise a nonzero kernel vector exists exactly when the gain −log_p(q)/log_p(r) multiplies to 1 around every closed walk. The independence assumption makes this the first word test. The symbolic rank over ℚ(X) always obeys that test unconditionally and is at most b by the minimum formula.

## 3. Free words and the algebraic bound

A marked vertex or odd cycle already gives full symbolic row rank in the component. Suppose henceforth that the graph is unmarked and bipartite.

If some closed walk gives a nontrivial free word, we can substitute real two-by-two determinant-one matrices for the letters so this word has no eigenvalue 1. Here are details. For every letter choose a hyperbolic real projective transformation with its two fixed points distinct from all the others. Take small pairwise disjoint closed intervals about those points. Sufficiently large positive powers and their inverses each carry the complement of their repelling interval strictly inside their attracting interval. Any nonempty cyclically reduced word then carries its first letter's attracting interval strictly inside itself, and the inverse has the analogous property in a disjoint interval. The word is not the identity and has two distinct real fixed lines. Any determinant-one lift therefore has no eigenvalue 1. Conjugation handles arbitrary nontrivial reduced words.

With this substitution the block matrix Σ M_q⊗X_q has full row rank. A vector in its left kernel consists of row pairs satisfying z_w=−z_v X_q X_r^{-1} along each edge. The selected walk forces its initial row pair to vanish, and the graph is connected. Consequently for every rational U, the space U⊗ℝ² maps into (Σ M_q U)⊗ℝ² and the total rank is at most twice the expression in the minimum formula. This forces b=v.

Conversely suppose all closed walks reduce to the empty word. Fix a root and let P_v be the reduced word of any path from it to vertex v. Let ε_v be the bipartition sign. Write h for the number of distinct potentials P_v. Project the vertex space onto a space of dimension h by sending e_v to ε_v e_{P_v}. For every traversed edge v,w with labels q,r one has P_v X_q=P_w X_r=R. Organize the projected columns by this right-hand word R. Up to sign each is a difference

    X_q e_{P_v} − X_r e_{P_w}.

Consider the bipartite incidence graph with left vertices the distinct P, right vertices the occurring R, and one edge whenever P X_q=R occurs. For fixed P,R the letter is unique. This graph is a forest. Indeed a simple cycle would give a nonempty reduced free word equal to the identity: successive letters at every left or right turn would be distinct. For a right vertex of degree j the projected columns in its group span at most j−1 dimensions over ℚ, since they are differences of j fixed polynomial vectors. The sum of j−1 over right vertices is at most h−1 by the forest count, including the isolated-vertex case.

Take U the rational kernel of the projected polynomial column map. Its codimension is at most h−1. Every M_q U lies in the kernel of the vertex projection, which has dimension v−h. Hence b≤h−1+v−h=v−1. The spanning tree has symbolic rank v−1, proving equality.

## 4. Sharpness

A component with b>a must be bipartite and contain a closed walk that is balanced in exponent sums but nontrivial as a free word. A parallel-edge two-cycle has word of the form X_a X_b^{-1} X_c X_d^{-1}. Balance forces one of the two possible pairings of positive letters with negative letters, both giving free cancellation. Thus if every cycle is balanced and there are at most three vertices, all fundamental cycles in a bipartite component are freely trivial. Every gap component has v≥4, giving b/a=v/(v−1)≤4/3. Isolated unmarked vertices contribute zero to both quantities.

For equality take a four-cycle. In cyclic order use distinct primes a,b,c,d as departure labels and c,d,a,b as arrival labels. The word is balanced but reduced and nonempty. The logarithmic kernel propagates consistently because the products agree identically, and the spanning tree has rank three. Thus a=3 and b=4 unconditionally, for every p outside the four labels. Direct sums give arbitrarily large examples.
