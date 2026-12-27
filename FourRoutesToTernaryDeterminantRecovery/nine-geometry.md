# Recovering orientation from overcomplete summands on irreducible determinant hypersurfaces

Let $k=\mathbb F_3$, and let $T$ be a trilinear form of side $n$. Assume that over $\bar k$ it has a decomposition
$$
T=\sum_{i=1}^{r}u_i\otimes v_i\otimes w_i,\qquad
r=n+s,\qquad 1\le s,\quad 3s+3\le n,
$$
in which any $n$ factors in each list are independent. No summands or splitting field are part of the input. The bound $s$ can be supplied as a parameter.

**Theorem.** In every mode the formal contraction determinant is absolutely irreducible, minimum nonzero geometric contraction rank equals $s+1$, and every ordered pair is absolutely simple. Nevertheless on pairs satisfying this promise the full rational determinant coset, including detection of emptiness, reduces to ordinary three-tensor decision in Las Vegas expected polynomial time. If the summands have a bounded number of Frobenius orbits, no decision oracle is necessary.

This is a promise result. It neither requires nor supplies a polynomial test for independence of all the indicated subsets. Taking $s$ proportional to $n$ excludes even geometric low-rank points up to a linear threshold. The examples also escape decompositions by small variable spaces of determinant factors.

## Context

[Koiran, Theorem 1](https://arxiv.org/pdf/2404.07801) gives uniqueness from invertible normalization and precise commutator image ranks for square slices. Its genericity statement is not itself a guarantee on a fixed small field. Below we verify a sufficient compression condition from the independence hypothesis, reconstruct by the commuting-extension mechanism with the required small-field accounting, and use the summands as intrinsic covariants for orientation. For a different flattening method see [Overcomplete Tensor Decomposition via Koszul–Young Flattenings](https://arxiv.org/abs/2411.14344). The geometric arguments here use the original contraction determinant, without assuming that determinant equality alone classifies the representations.

## Geometry

In the third mode the contraction is $U\operatorname{diag}(w_i(x))V^t$ with the first two lists as columns. A nonzero vector has at least $s+1$ active indices. At support size $h\le n$ the rank equals $h$, and otherwise it is at least $2n-h\ge n-s$ by the rank inequality. Killing any $n-1$ specified coordinates attains $s+1$.

For strict expansion suppose subspaces in the first two modes of dimensions $a,n-a$, $0<a<n$, annihilate one another under every label. The two evaluation codes on their respective lists have those same dimensions. The coordinatewise product of **any** two words lies in the kernel of the third list. Every nonzero word of this kernel has weight at least $n+1$. At least one of the two dimensions exceeds $s$, say $b>s$. For every word of that code vanishing on $b-1$ independent tests its weight is at most $r-b+1\le n$. Thus each such word vanishes on the entire support of the opposite code. These words span the $b$-dimensional code by choosing a coordinate information set and taking its systematic basis. This is impossible since the two support sizes are at least $s+a$ and $s+n-a$, with sum greater than $r$. This proves absolute simplicity; the minimum-rank bound ensures conciseness.

Write the third determinant as
$$
P=\sum_{|I|=n} c_I\prod_{i\in I}w_i,qquad c_I\ne0
$$
by Cauchy–Binet. Restrict to the subspace killing a chosen $s$-set $S$. There $P$ is a nonzero scalar times a product of $n$ distinct linear factors, since all the remaining forms restrict to pairwise independent forms. In any homogeneous factorization the degree of a factor therefore counts the linear factors it receives on this slice.

Each $(s+1)$-set $J$ determines a unique irreducible factor of $P$ vanishing identically on the subspace killing $J$. In fact restrict first by any $s$-subset of $J$ and use the squarefree product there. For any $(s+2)$-set $K$, take a point killing exactly $K$ over the algebraic closure. Such points exist by independence. The lowest Taylor term at this point is
$$
\sum_{i<j\in K} d_{ij}w_i w_j,\qquad d_{ij}\ne0,
$$
since the other $n-2$ entries must all be used. This quadratic is irreducible: any three of the independent coordinates give a symmetric matrix with nonzero determinant in characteristic three. Therefore only one irreducible factor of $P$ can vanish at this point. All $(s+1)$-subsets of $K$ receive the same factor. Exchanges connect all $(s+1)$-sets, so on any fixed $S$ the same factor receives all $n$ linear factors. It has full degree, proving absolute irreducibility. The same argument works in every mode. Any variable space for $P$ has dimension at least $n-s$: on the slice killing $S$ the product depends essentially on all $n-s$ variables, since a translation preserving it must preserve each of its finitely many linear factors up to scale and their restrictions span.

## Reconstruction over a small field

Pick a normalizing label $x_0$ and three further labels $x_1,x_2,x_3$ over a polynomial-sized extension of $k$. In the proof first take them generically over the algebraic closure. The normalizing contraction is invertible and all $w_i(x_0)$ are nonzero. Multiplying slices on the right by its inverse gives
$$
A_j=U D_j V',\qquad UV'=I,\qquad
D_j=\operatorname{diag}(w_i(x_j)/w_i(x_0)).
$$
Here $V'=\operatorname{diag}(w_i(x_0))V^t T(x_0)^{-1}$. Complete $U$ by $M$ and $V'$ by $N$ so that the stacked rows $(U;M)$ and juxtaposed columns $(V',N)$ are inverse. The commuting extensions have blocks
$$
\begin{pmatrix}A_j&C_j\\R_j&G_j\end{pmatrix}
=\binom UM D_j (V'\ N).
$$
The three $C_j$ together have independent columns and the three $R_j$ together have independent rows. For the first statement it suffices that $[N,D_1N,D_2N,D_3N]$ have rank $4s$. Any $s$ rows of $N$ are independent by the complementary minors of $U$. Choose the three labels supported on disjoint sets of size $s+1$ each, leaving at least $s$ other positions. This is possible by killing the complementary $n-1$ entries in each case. Restricting a dependence first to the unused positions and then to each support proves the claim. Transposition gives the other claim since $V'$ has independent sets of $n$ rows. These are open conditions, so also hold together with distinct diagonal entries of $D_1$.

Here are explicit linear steps recovering the extensions. From
$$
[A_i,A_j]=C_jR_i-C_iR_j
$$
the intersections of two column spaces sharing index $i$ give $\operatorname{im} C_i$; likewise for the rows. Choose a basis for $C_1$, which fixes the auxiliary gauge. Project the commutators for $(1,2)$ and $(1,3)$ onto its column space along the other summand to recover $R_2,R_3$. Now project the commutator for $(2,3)$ onto its two column summands and use right inverses of the known row matrices to recover $C_2,C_3$. Recover $R_1$ from the unused term of the first commutator. The equations
$$
C_iG_j-C_jG_i=A_j C_i-A_i C_j
$$
then give all $G_j$ uniquely by independent columns. This reasoning uses only subspaces and linear equations defined over the sampling field.

Diagonalize the first extension, with distinct eigenvalues. Its eigenprojectors have upper-left blocks $U_i V'_i$ where the subscripts mean column and row. Undo the normalization to obtain matrices $w_i(x_0)u_iv_i^t$. These matrices are linearly independent by the support rank inequality above applied to arbitrary diagonal coefficients. Thus every original slice has unique coordinates on them, recovering each entire summand. Perform this separately for each irreducible eigenvalue factor over the sampling field, using its finite extension. For instance the projector at a simple root $z$ of the characteristic polynomial $p$ is $\operatorname{adj}(zI-A)/p'(z)$ for the extended matrix $A$. To recover slice coordinates without a common splitting field, use the base-field basis of the matrix algebra generated by $A$, namely $I,A,\ldots,A^{r-1}$. Its upper-left blocks are independent by the same rank argument and Vandermonde invertibility. The polynomial expressing each normalized slice in this basis is evaluated at $z$.

For precision about random trials, failure of any observable rank, invertibility or separability check causes a retry. One must also exclude accidental trials with a vanishing $w_i(x_0)$, since that nonvanishing is hidden. The following verification works without assuming the random choice is generic. Check the reconstructed tensors sum to the input, are nonzero of rank one and number exactly $r$ (the sum can be taken by field traces over each factor). Any such decomposition agrees with the promised one by Kruskal uniqueness, since $3n\ge2r+2$. Equivalently, uniqueness follows from the reconstruction itself: for two length-$r$ decompositions take a generic normalization avoiding zero entries for both. The observed commutator ranks from the first force independence of the second extension's off-diagonal blocks, since each rank is $2s$ and their pairwise column and row sums have dimension $3s$. The same linear steps and simple spectrum then force identical summands. This latter proof needs no field restriction or independent verification of the promise.

Success probability is bounded below by a constant with a sampling field of size polynomial in $n$. Indeed for $x_0$ the conditions have bad degree at most $n+r$. Conditional on a good $x_0$, fix the completions. A witnessing minor for each of the two independence conditions has degree $3s$ in the other labels and distinctness requires at most $\binom r2$ linear inequalities. The polynomial root bound applies even to coefficients in the algebraic closure. Taking field size greater than four times the sum of the displayed degree bounds suffices. Factoring and field arithmetic are polynomial over the fixed characteristic: one may implement Frobenius splitting over the sampling field by its fixed subalgebra and enumerate the polynomially many field constants. All root fields have polynomial degree over $k$.

## From summands to orientation

Uniqueness makes the summands Frobenius-stable as a list and forces any transporter to permute them jointly. Each individual summand has degree at most $r$ over $k$. For ordinary decision queries, pin a proposed correspondence of projective lines of the first-mode factors, and similarly in the second mode, through extension of scalars as in *Determinant recovery from nonspanning contraction vectors*. Concretely a copy of the dual tensored with a field is tied to the original dual by its basis inclusions, and a line over that field is marked by a subspace inclusion over $k$. Use the field generated by the coordinates of the entire rank-one tensor, even when its projective lines have smaller degree. Candidate summands of different degrees cannot correspond. To orient the lists consistently, choose one model per degree, embed each orbit representative into that model once, and generate the whole orbit there by Frobenius, keeping the same embedding in all modes. Deduplicate these complete orbits. Independent choices for different representatives merely rotate the full orbits. This can be done by splitting the field generator polynomial in the model via Berlekamp splitting over the prime field: in the quotient algebra of a squarefree polynomial over an extension use the fixed space of cubing, whose elements on the field factors are tuples of ternary constants, and split by these three constants. The original tensor equation remains in every query.

It is enough to determine one matching and generators of the permutation image by successive point stabilizers, trying all feasible next images and greedily completing each successful prefix. This takes polynomially many tests. If the number of summand orbits is bounded, simply enumerate all Frobenius-compatible permutations by choosing an image of each orbit representative. For either method, a full permutation prescribes a projective frame in every mode. In each mode solve the rational linear equations sending the factor vectors into the assigned target lines. The solution space has dimension at most one: over the closure use the first $n$ independent factors as bases and the next with all coefficients nonzero to fix all ratios. Discard singular choices and test the constantly many rational scalar choices directly on the original tensor. This yields all signs in the permutation fiber. From one transporter, lifts of permutation generators and the identity fiber one obtains the full coset by multiplication. When using only first and second lines the common index matching is already determined because every factor list has distinct lines. This also justifies the direct enumeration without queries.

## Examples and remaining step

Take the $r$ conjugates of a degree-$r$ field generator and the corresponding Vandermonde columns of length $n$ in all three modes. Summing their threefold tensor powers gives rational examples with one Frobenius orbit. Every minor condition holds by Vandermonde. Thus even linearly growing minimum geometric rank and an irreducible determinant using linearly many variables allow a direct recovery mechanism.

The open step is to obtain comparably small intrinsic lists on tensors without the decomposition promise, or to handle their remaining transporter characters by another method. Absolute simplicity and irreducibility alone have not been shown to imply the simultaneous diagonal extension used here.
