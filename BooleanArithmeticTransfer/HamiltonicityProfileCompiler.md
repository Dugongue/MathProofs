# Exact multilinear compilation from Hamiltonian restriction profiles

A Boolean evaluator with polynomial-rank cuts on a supplied binary variable tree has a polynomial-size circuit for its formal multilinear extension. A polynomial-time evaluator lets an NP oracle find the necessary full-rank minors in output-sensitive polynomial time. In particular, under `P=NP` this is a deterministic polynomial-time compiler if the cut ranks are polynomial. For directed Hamiltonicity, a sufficient host property is that each cut of the supplied arc tree has logarithmically many distinct restrictions of Hamiltonian cycles after recording their boundary degrees and endpoint pairings. A broader sufficient condition gives polynomially many compatibility neighborhoods of constant inclusion width. It permits linear-size boundaries and exponentially many distinct signatures from Hamiltonian cycles.

## Learning the full-rank minors

Fix the characteristic. Use exact scalar arithmetic in `Q` in characteristic zero or in the fixed prime field in positive characteristic. The resulting circuits can be interpreted over any field of that characteristic. Given a Boolean function `f` on a variable set `V`, write `F_S(a,b)=f(a,b)` for the evaluation matrix at a tree cut `S ⊆ V`, with `a` assigning `S` and `b` assigning its complement. Write `r_S` for its rank in the chosen field. Let a current nonzero minor `M` be indexed by row and column lists `R,C`. The formula

\[
F_S(a,b)-F_S(a,C)M^{-1}F_S(R,b)
\]

is the Schur complement at `(a,b)`. With the empty minor take it to be `F_S(a,b)`. A nonzero value extends the minor by precisely that row and column. If the expression vanishes at every `(a,b)`, all entries satisfy the rank-`|R|` factorization and the current minor has full rank.

A polynomial-time Boolean evaluator makes existence of a nonzero entry of this remainder an NP predicate. Its witness is just the pair of assignments, whose combined length is `|V|`. The verifier uses the current polynomial-sized minor and polynomially many evaluator calls. In characteristic zero, every minor of a `k × k` binary matrix is an integer of bit length `O(k log(k+1))` by the determinant bound, so the inverse entries and the exact test have polynomial bit complexity. The computation in fixed positive characteristic also has polynomial bit complexity. An NP oracle finds a witness by fixing its bits one at a time while retaining existence. At each cut there are `r_S` extensions and one final failure. Thus a polynomial upper bound on the ranks suffices for polynomial total work, even when the ranks and bases are unknown at the start.

For directed Hamiltonicity the evaluator is the decision function on the active arcs of the host. Under `P=NP` it is polynomial-time, and the remainder predicates and their witness searches are also polynomial-time. This is how the compiler discovers its bases in that hypothesis.

## From the evaluation minors to formal arithmetic

For a tree node `v` with variable set `S_v`, choose full-rank row and column lists `R_v,C_v` and let `M_v = F_{S_v}(R_v,C_v)`. Assume `f` is nonzero, since the rank-zero case gives the zero circuit. Define the coefficient row vector

\[
w_v(a)=F_{S_v}(a,C_v)M_v^{-1}.
\]

It expands the whole row `F_{S_v}(a,−)` in the basis of rows indexed by `R_v`. If `v` has children `l,r`, first expand the left assignment in its row basis, with the right assignment included in the complement. Then expand the right assignment with the left basis choice fixed in its complement. For each parent coordinate `j` this gives

\[
w_v(a_l,a_r)_j=\sum_{p,q}w_l(a_l)_p w_r(a_r)_q D^v_{pqj},
\quad
D^v_{pqj}=\bigl(F_{S_v}((R_l[p],R_r[q]),C_v)M_v^{-1}\bigr)_j.
\]

The constants use polynomially many evaluator calls and exact field operations when the ranks are polynomial. At a leaf with variable `x`, replace the two coefficient rows by `(1−x)w_v(0)+x w_v(1)`. Apply each internal formula to the child polynomials. The child variable sets are disjoint, so the resulting polynomials are formally multilinear at every node. When the variable set at the root is all of `V`, its single coefficient is multiplied by the single nonzero entry of the root minor to obtain `f` on the Boolean cube. Uniqueness of multilinear interpolation proves that the circuit computes the full formal extension. Shared pairwise products at internal nodes give size `O(|V|+Σ_v r_l r_r(1+r_v))`, up to constant factors. The construction uses the exact matrix-cross identity underlying hierarchical tensor interpolation. [Ryzhakov–Chertkov–Basharin–Oseledets, *Black-Box Approximation and Optimization with Hierarchical Tucker Decomposition*](https://arxiv.org/abs/2402.02890)

## A structural rank bound for directed Hamiltonicity

Split the arc set of a simple directed host arbitrarily into sides `S` and `V\S`. A boundary vertex is incident with at least one host arc on each side, in either direction. The restriction to `S` of a directed Hamiltonian cycle has a signature. Unless the whole cycle is in `S`, this signature records the selected indegree and outdegree at each boundary vertex and the directed pairing of start and terminal vertices of the nonempty path components in `S`. Use the empty degree and pairing data when the restriction has no arcs. Give the whole-cycle case a separate symbol. Vertices incident only with `S` have both their required incidences within the `S` restriction. Every nonempty path endpoint is on the boundary, since one selected incidence there lies on the other side. Thus these data determine compatibility with the complementary restriction. Directed path contraction leaves the same graph on the selected endpoints, so whether the glued degree-one system is a single cycle depends on these same data. This is the directed form of the connectivity fingerprints used in Hamiltonian-cycle algorithms. [Curticapean–Lindzey–Nederlof, *A Tight Lower Bound for Counting Hamiltonian Cycles via Matrix Rank*](https://arxiv.org/abs/1709.02311)

For an active assignment on `S`, record exactly the signatures that occur as restrictions of host Hamiltonian cycles whose `S` arcs are all active. This is a subset of the signatures realized by some host cycle, regardless of active assignment. If two assignments give the same subset, then their residual Boolean functions on the other side are equal. Indeed take any accepting witness using the first assignment, keep its complementary restriction, and replace its `S` restriction by one with the same signature that is active under the other assignment. The unchanged boundary degrees and endpoint pairing give another single spanning cycle. If the signature represents a whole cycle, use that cycle directly. The reverse implication uses the same replacement. Therefore if the host realizes at most `h_S` signatures on `S`, the evaluation matrix has at most `2^h_S` distinct rows. Its rank is at most that value in every field.

For a supplied arc tree on `M` variables, it is sufficient that each represented side has `h_S ≤ c log₂(M+2)` for a fixed constant `c`. The host condition is itself checkable in polynomial time under `P=NP`. At a given cut maintain a list of signatures already found and ask for a Hamiltonian cycle with signature outside the list. A cycle is a polynomial-size witness whose signature is computable directly. Witness search or an end-of-list test gives the exact property after at most `1+floor(c log₂(M+2))` successful discoveries and a possible final failure. This rank criterion counts only realizable connectivity data from full host cycles. It permits much larger boundaries than the signature bound.

## Compressing the compatibility neighborhoods

For a realized signature `γ` on side `S`, let `N(γ)` be the set of all realized complementary signatures compatible with `γ`. Compatibility is evaluated using the boundary and endpoint data. Give a whole-cycle signature the empty complementary restriction as its compatible signature. If profiles are `P,Q` on the two sides, the active host is Hamiltonian exactly when `Q` intersects the union of `N(γ)` for `γ ∈ P`. Indeed a compatible pair of active restrictions glues to a spanning cycle by the preceding argument, and a spanning cycle supplies such a pair.

Take the distinct neighborhoods `N(γ)` ordered by inclusion. Let their number be `b_S`, and let the maximum size of a pairwise incomparable family be `w_S`. Every profile union is the union of its inclusion-maximal neighborhoods, and those form an antichain of size at most `w_S`. Thus the number of distinct rows, and hence the rank, is at most

\[
\sum_{j=0}^{w_S}\binom{b_S}{j}.
\]

Having polynomial `b_S` and constant `w_S` at all cuts is sufficient for the compiler, even when the number of raw signatures is exponential. These conditions can be tested under `P=NP` given a polynomial cap on `b_S` and a fixed width limit. To find a new class, an NP witness gives one host cycle realizing its proposed signature and, for each representative already found, a complementary host cycle whose signature distinguishes the two neighborhoods. After finding all classes or exceeding the cap, test each inclusion by asking whether a complementary host cycle witnesses its failure. For a fixed width limit, checking every subset of that size plus one detects a violation. All witness lengths and all list sizes before the cap test are polynomial.

For example, make `m ≥ 2` blocks with vertices `s_i,a_i,a′_i,b_i,b′_i,t_i`. Include two mandatory marker arcs `a_i→a′_i`, `b_i→b′_i`. The remaining local arcs are exactly the connectors occurring in one of these two paths.

\[
s_i\to a_i\to a'_i\to b_i\to b'_i\to t_i,
\qquad
s_i\to b_i\to b'_i\to a_i\to a'_i\to t_i.
\]

Include the single joins `t_i→s_(i+1)` cyclically. Every Hamiltonian cycle uses the joins and both markers in each block, and chooses one of the two local paths independently. Thus there are `2^m` Hamiltonian cycles and every arc occurs in at least one. At the root cut, put all optional local connectors on one side and all markers and joins on the other. The connector side has a linear-size boundary and `2^m` distinct realized endpoint pairings. Every one is compatible with the same unique complementary signature, so there is one neighborhood class. Split the connector subtree into whole blocks before individual arcs. For any cut consisting of whole sets of block connectors, the complementary choices belong to the remaining blocks and are independent, so there is again one neighborhood class. A cut inside one block has at most two raw signatures. All marker-and-join cuts have one raw signature, because those edges are mandatory in every witness. The semantic condition therefore holds throughout this tree.

For any such host with `n ≥ 2` vertices, its Hamiltonian-cycle polynomial is the degree-`n` homogeneous part of the Boolean Hamiltonicity extension. All accepting arc sets have size at least `n`, so by Boolean Möbius inversion every coefficient of degree less than `n` vanishes and each degree-`n` coefficient is exactly the corresponding Boolean value. A set of `n` arcs supports a spanning cycle exactly when it is the cycle. Ordinary degree truncation extracts degree `n` from the compiled circuit with polynomial overhead.

## Relation to the separation target

Hrubeš shows that unrestricted multilinear interpolation of polynomial-time Boolean functions is VNP-hard over every fixed field, already for a polynomial-time constructible family of monotone 2-CNFs. His Proposition 3 puts the multilinear extensions of polynomial-size Boolean circuits in VNP. The compiler above proves a sufficient cut condition for producing the formal polynomial and gives a concrete Hamiltonian witness class with that condition. Its hypothesis is on the host and the variable tree. The archived separation target still requires an input-unrestricted transfer to the formal hard polynomial, or another sufficient assembly argument. [Hrubeš, *On Hardness of Multilinearization and VNP-Completeness in Characteristic 2*, Theorem 1 and Proposition 3](https://eccc.weizmann.ac.il/report/2015/067/)

This is a written proof. The full-rank minor condition is verified by existence of the final remainder test outcome, and the construction has no reliance on random evaluation points.
