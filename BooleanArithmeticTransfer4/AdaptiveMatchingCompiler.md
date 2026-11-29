# Adaptive matching compilation beyond a single variable tree

A read-once selection DAG with separately compilable leaf functions has an exact formal multilinear compiler. Each leaf may use its own variable tree and rank profile. A fixed explicit family of perfect matchings gives Boolean functions with linear-size arithmetic circuits for their multilinear extensions and first accepting layers, while every global binary variable tree has an exponentially large cut rank. The first-layer polynomials themselves also have an exponentially large coefficient cut rank on every such tree. These statements hold over every field.

## Compiling separately represented leaves

Take a rooted acyclic decision graph whose internal nodes test Boolean variables and have two outgoing branches. Require every path from the root to a leaf to test each variable at most once. At a leaf `l`, evaluate a supplied Boolean function `f_l` on a set `U_l` disjoint from the variables tested on every path reaching that leaf. Let `Q_l` be a circuit for its exact multilinear extension. This circuit may come from a rank-profile construction on a tree specific to `U_l`, or from any other exact compiler.

For a branch node `v` testing `x_i`, form in reverse topological order

\[
Q_v=(1-x_i)Q_{v0}+x_iQ_{v1}.
\]

On Boolean inputs this performs the test. The variable `x_i` occurs in neither child polynomial. A descendant test of `x_i` would repeat it on a path from the root, and any descendant leaf reached through `v` has its variables disjoint from that path. Thus the resulting polynomial at each node is multilinear by induction, and equality on the Boolean cube proves formal equality with the desired extension at the root. A shared decision node requires only one copy of its circuit. With `T` internal nodes and leaf circuit sizes `s_l`, the gate count is `O(T+Σ_l s_l)`.

The construction is uniform when each leaf compiler is uniform. In particular, one may give each leaf a separate binary variable tree with polynomially bounded evaluation-matrix ranks. Full-rank minors at its cuts give the exact multilinear leaf circuit by matrix-cross interpolation and tree contraction. Under `P=NP`, for a polynomial-time leaf evaluator the minors can be found uniformly by asking for a nonzero Schur-complement entry and finding its row and column assignments by prefix search. The total rank condition is local to the leaves.

For a Boolean function that vanishes below Hamming weight `d`, the degree-`d` part of its extension is the sum of accepted degree-`d` squarefree monomials. This follows by subset Möbius inversion, since every proper subset of a degree-`d` support evaluates to zero. Thus degree truncation after the compilation also computes this first-layer polynomial with polynomial overhead. The branch operation is the arithmetic form of the established weighted model count on free binary decision diagrams. The extra representation considered here permits separately represented low-rank leaf functions. [Darwiche–Marquis, *A Knowledge Compilation Map*](https://arxiv.org/abs/1106.1819) · [Kimmig–Van den Broeck–De Raedt, *Algebraic Model Counting*](https://arxiv.org/abs/1211.4475)

## Finding an adaptive decomposition under P=NP

Suppose the input is a Boolean circuit for `f` and polynomial bounds on the selector DAG size and local cut ranks. Promise that an adaptive representation satisfying these bounds exists. The algorithm can find one without receiving the selectors, local trees or leaf functions. For a candidate guess only the selector DAG, the leaf variable subsets and the leaf trees. Verify the graph is acyclic and check disjointness by reachability. Two nodes on the same path cannot test the same variable, and no ancestor of a leaf can test a variable from that leaf's subset.

For each reachable leaf choose one path to it by graph search. Its edge decisions prescribe consistent values for the tested variables. Fill all remaining variables outside the leaf subset with zero. This gives a reference assignment outside the subset that leads to the leaf for every assignment inside the subset. Define the leaf's candidate evaluator by substituting these reference values into the input circuit. If the original candidate subsets and DAG support some correct leaf functions, these reference evaluations are exactly those functions, because assignments to the leaf subset range freely on the chosen path.

Candidate rejection has two possible NP witnesses. One is a complete assignment on which following the selector graph and evaluating the chosen reference leaf differs from `f`. The other is a cut of a candidate leaf tree and a square minor of size one larger than the rank bound with nonzero determinant. Verify the latter by listing its Boolean row and column assignments explicitly and evaluating the fixed-input leaf circuit at their pairs. Determinants of these binary matrices can be tested over the desired fixed characteristic in polynomial bit time. In characteristic zero use rational linear algebra. Existence of a valid candidate with any prescribed description prefix is therefore in `Σ₂^P`, with the polynomial bounds on size and rank determining the certificate length. Under `P=NP` it is polynomial-time decidable and prefix search recovers a candidate. The leaf-minor algorithm then constructs the arithmetic circuit.

For a first-layer target at weight `d`, one may apply the same synthesis theorem to the polynomial-time Boolean evaluator that agrees with `f` through weight `d` and is zero at higher weights. This requires local decomposability only for that truncated evaluator. The corresponding exact-layer polynomial follows by the stated degree extraction.

## The matching-selector family and its exact circuits

Let `M_1,…,M_d` be perfect matchings on the same `N` data vertices, with `d` constant. The matchings may repeat. Give each index a selector variable `s_j`. The Boolean function `F` first checks that exactly one selector is one. If it is `s_j`, `F` accepts exactly when for every edge `uv` of `M_j`, at least one of `x_u,x_v` is one. Its exact multilinear extension is

\[
\widetilde F(s,x)=\sum_{j=1}^d s_j\!\prod_{h\ne j}(1-s_h)
\prod_{uv\in M_j}(x_u+x_v-x_u x_v).
\]

The factors in each matching use disjoint pairs of variables, and all selector factors use separate variables. Thus the formula is formally multilinear and has size `O(dN+d²)`. For each branch, testing its pairs consecutively also gives a linear-size read-once decision graph. Each branch may therefore use its own pairing order. A local variable tree that first groups endpoints of each edge into a pair and then groups the pairs has evaluation ranks at most two. A cut within a pair splits just one factor, and a cut containing only whole pairs splits the branch function into a product of functions on the two sides.

There is also a monotone version `F_+` that accepts whenever at least one enabled selector's matching condition holds. Both functions vanish below Hamming weight `N/2+1`. At that weight an accepting assignment consists of exactly one selector and exactly one endpoint of each edge of its matching. Their common first-layer polynomial is

\[
P(s,x)=\sum_{j=1}^d s_j\prod_{uv\in M_j}(x_u+x_v).
\]

It has size `O(dN)` and consists of `d·2^(N/2)` distinct monomials with coefficient one. The distinct selectors distinguish terms from different branches, even if two branches have the same matching.

## Every global tree has an exponential-rank cut

Suppose the matching multigraph has a constant edge-expansion bound, in the form that every cut with between `N/3` and `2N/3` data vertices on a side crosses at least `cN` edges counted with multiplicity. Any rooted binary tree with one leaf per input variable has a cut with data-side size in that interval. Start at the root and descend to a child with the larger number of data leaves until the count first drops to at most `2N/3`. The parent then had more than `2N/3` leaves, so the chosen child has more than `N/3`.

At that cut some matching `M_j` has at least `cN/d` crossing edges. In the evaluation matrix of `F`, fix the selectors on both sides to enable just `j`, and set all endpoints of noncrossing matching edges to one. The remaining row and column factors are one crossing endpoint per edge. With ordering by matching pairs, the restricted evaluation matrix is a Kronecker product of copies of

\[
\begin{pmatrix}0&1\\1&1\end{pmatrix}.
\]

Its rank is `2^t` when there are `t` crossing matching edges, as the two-by-two constituent has determinant `−1` in every field. The same restriction applies to `F_+`. Hence every global tree has an evaluation cut with rank at least `2^(cN/d)`.

The evaluation and coefficient cut ranks of `\widetilde F` agree because the Boolean zeta transform is invertible separately on each side. For the first-layer polynomial `P`, the coefficient statement holds by a direct restriction. Fix the selector exponents to just `s_j`; on each noncrossing matching edge prescribe exactly one endpoint exponent one. On the crossing pairs the row and column exponent choices have coefficient one exactly when they select complementary endpoints. The matrix is a Kronecker product of the two-by-two swap matrix, which is invertible in every field. Thus the high rank persists even after taking only the first accepting layer.

## An explicit constant family of matchings

For `q≥2`, use the eight Margulis–Gabber–Galil permutations on `(Z/qZ)²`, formed by the maps

\[
(x,y)\mapsto(x+2y,y),\quad (x,y)\mapsto(x+2y+1,y),\quad
(x,y)\mapsto(x,y+2x),\quad (x,y)\mapsto(x,y+2x+1)
\]

and their inverses. The corresponding symmetric adjacency sum `A` is 8-regular with second largest eigenvalue at most `5√2`. Take two copies of the vertex set and join the left copy of each vertex to the right copy of its image under each permutation, one perfect matching per permutation. Add eight copies of the left-to-right identity matching. This is an explicit list of sixteen matchings on `N=2q²` vertices, where repeated edges count with multiplicity. Its adjacency matrix is

\[
B=\begin{pmatrix}0&A+8I\\A+8I&0\end{pmatrix}.
\]

The eigenvalues are the positive and negative eigenvalues of `A+8I`, which is positive semidefinite since the eigenvalues of `A` lie between `−8` and `8`. Thus `B` is 16-regular and its second largest eigenvalue is at most `8+5√2`. For a cut `S`, apply the quadratic form of `16I−B` to `1_S−(|S|/N)1`. This gives the crossing edge lower bound

\[
(8-5\sqrt2)\,|S|(1-|S|/N).
\]

For a balanced data cut it is at least `2(8−5√2)N/9`, and some matching crosses at least `(8−5√2)N/72` times. This proves the exponential rank bound with a fixed positive constant and an explicit polynomial-time family. [Gabber–Galil, *Explicit Constructions of Linear-Sized Superconcentrators*](https://doi.org/10.1016/0022-0000(81)90040-4) · [Karayel, *Expander Graphs*, formalization of the eight-map spectral bound](https://isa-afp.org/entries/Expander_Graphs.html)

## Related expander constructions

Kayal, Nair, and Saha use perfect matchings in a bipartite double cover of an explicit expander to build sums of matching products with exponentially large evaluation dimension across all cuts of a prescribed size. This supplies the matching-based rank mechanism above. The selector formulation gives a Boolean function and a monotone variant, isolates one matching by a Boolean restriction over every field, and retains the rank bound after taking the exact first accepting layer. It also gives an explicit example of the adaptive synthesis promise. [Kayal–Nair–Saha, STACS 2016, Section 3](https://doi.org/10.4230/LIPIcs.STACS.2016.46)

This is a written proof of the adaptive compiler and its rank comparison. The coefficient target is exact, and the comparison concerns a single global variable tree. An unrestricted transfer from `P=NP` to small adaptive representations suitable for the formal Hamiltonian-cycle polynomial remains open.
