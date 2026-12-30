# Polynomial-time interpolation from quadratic characters

Let $y\in\mathbb F_2^a$ and $z\in\mathbb F_2^b$. The index sets can be exponentially large. Write $\chi_\omega(z)=(-1)^{\omega\cdot z}$, and use the uniform probability measure for inner products. Suppose a matrix is given by

$$
F(y,z)=\sum_{i=1}^s c_i(-1)^{q_i(y)+r_i(z)},
$$

where the $c_i$ are binary rationals and the $q_i,r_i$ are binary polynomials of degree at most two. Dimensions and polynomials are explicit, and $k\ge1$ is given in unary.

**Theorem.** There is a uniform deterministic polynomial-time separator for the following two classes of descriptions.

* On the first side there is a row $h=F(y,\cdot)$ with at most $k$ nonzero Walsh coefficients and a frequency $\alpha$ such that

$$
|\widehat h(\alpha)|>\sum_{\omega\ne\alpha}|\widehat h(\omega)|.
$$

* On the second side there is a column $z$ on which $F(y,z)=0$ for every $y$.

The promised first-side row cannot vanish anywhere, so the two classes are disjoint. Both are NP-complete individually. The separator also accepts when a row satisfying the displayed conditions exists anywhere in the rational **span** of the rows. There is no need to find a satisfying witness $y$.

In particular let two existential second-order classes on finite ordered structures have descriptions of this form generated in polynomial time from the common ordered input. It suffices that membership on the respective sides implies the stated row and column conditions. Then the classes have an $\mathrm{FO}(\mathrm{LFP})$ separator on the common vocabulary. This is a sufficient condition for interpolation. The proof does not assert that arbitrary disjoint classes admit such descriptions.

## Exact operations with exponentially many coordinates

The sum of a quadratic sign over a binary cube can be evaluated exactly in polynomial time. After reducing squares to linear terms, if a mixed term $uv$ is present, write the exponent as

$$
uv+uA+vB+C,
$$

where $A,B$ are affine in the other variables. Summing over $u,v$ gives $2(-1)^{C+AB}$. This removes two variables and retains degree at most two. A final affine sign sums to zero unless constant, in which case its sum is immediate.

Let $u(y)$ be the column with entries $c_i(-1)^{q_i(y)}$, and write $w_i(z)=(-1)^{r_i(z)}$. The range of the matrix $\mathbb E_y u(y)u(y)^{\mathsf T}$ is exactly the linear span of the vectors $u(y)$, since its kernel is their common orthogonal complement. Its entries are quadratic sums. Thus we obtain generators for the space $U$ of row functions by taking linear combinations of the $w_i$ with these coefficient vectors. Their Gram matrix is available by the same method. Select a basis $h_1,\ldots,h_d$, where $d\le s$. If $d=0$ reject.

Write $V$ for the matrix with rows $\widehat h_i$ in the Walsh basis. We can compute each individual column $v_\omega$ and, more importantly, the block Gram matrix

$$
G_B=\sum_{\omega\in B}v_\omega v_\omega^{\mathsf T}
$$

for every set $B$ of frequencies specified by a prefix. For a prefix $t$ of length $j$, the kernel of the sum defining each entry is

$$
\sum_{\omega\in B}\chi_\omega(z)\chi_\omega(z')
=2^{b-j}\mathbf 1_{z_{>j}=z'_{>j}}
(-1)^{t\cdot(z_{\le j}+z'_{\le j})}.
$$

Substituting this kernel into the two normalized Walsh sums and identifying the equal suffix variables gives only quadratic sums. This works for arbitrary interactions **within** either variable block of each sign.

## Locating all potentially sparse coordinates

We prove a general fact for an implicitly presented rational row space with the two operations just established. One polynomial-size list $S$ can be found in deterministic polynomial time containing the supports of **all** row combinations with support size at most $k$. The bit bound on entries and a common denominator of polynomial bit length are required. In this application they follow by clearing the denominators of the coefficient vectors and the Walsh normalization. The basis can consist of a subset of the original generators, without orthonormalization.

Start with $S$ empty. On the remaining columns, retain independent rows spanning the current restricted space and let $G$ be their Gram matrix. For each surviving column $v_\omega$ in those rows, its leverage score is

$$
\ell_\omega=v_\omega^{\mathsf T}G^{-1}v_\omega.
$$

This is the corresponding diagonal entry of the orthogonal projection onto the remaining row space, by the full-row-rank projection formula. The scores are nonnegative and sum to the current rank. The sum on a prefix block is $\operatorname{tr}(G^{-1}G_B)$ with previously deleted columns subtracted from $G_B$ and rows restricted accordingly.

If any score is at least $1/k$, find one and move that frequency to $S$. To search, descend the binary prefix tree, pruning any block of mass less than $1/k$. At every depth at most $kd$ blocks pass the test. Stop when the rank is zero or there is no such frequency.

**Termination bound.** Multiply the starting matrix by a single common denominator. All entries are now integers of polynomial bit length, and the scores are unchanged. On an interval of steps with the same independent rows, deleting a column changes the Gram determinant by

$$
\det(G-v_\omega v_\omega^{\mathsf T})=\det(G)(1-\ell_\omega).
$$

If rank survives, this is a positive integer at most $1-1/k$ times the previous determinant. The logarithm of the starting determinant of every such interval is polynomial by the entry bound, the dimension $d$ and the fact that there are at most $2^b$ columns. For $k=1$ every deletion drops rank. Otherwise each constant-rank interval therefore takes polynomially many steps. A rank drop requires only a new independent subset of the retained rows, found by the restricted Gram matrix. There are at most $d$ drops. All exact rational operations have polynomial bit complexity by the same entry bounds and determinant bounds for linear systems.

**Coverage.** If a vector with support of size at most $k$ had some coordinate outside $S$, its restriction at termination could be normalized to a unit vector in the remaining row space. Some squared coordinate would be at least $1/k$. The squared coordinate of any unit vector in a subspace is at most the corresponding diagonal of its orthogonal projector. This contradicts termination. This argument covers vectors whose entries outside a previously deleted set are arbitrarily small.

## Constructing the separator

Compute the kernel of the original basis Gram matrix restricted to the complement of $S$, by subtracting the listed outer products. Its coefficient vectors give exactly the functions in $U$ supported in frequency on $S$. Their restrictions to $S$ are explicit.

For each $\alpha\in S$ test by rational linear programming whether this space contains a coefficient list $v$ with

$$
v_\alpha=1,\qquad \sum_{\omega\in S\setminus\{\alpha\}} |v_\omega|<1.
$$

Minimize the sum via ordinary upper bounds on both signs and compare the exact optimum to 1. Accept if any test succeeds. A promised first-side row survives the support search and is normalized by division by its dominant coefficient. On the second side every element of $U$ vanishes at the same column. A successful test gives a function bounded away from zero everywhere by the triangle inequality, which is impossible.

## Scope of the interpolation theorem

The first side belongs to NP. Give $y$ and the sparse coefficient list, whose entries have polynomial bit length. Check the strict inequality and verify that the claimed expansion equals the row by computing the mean square of their difference with the quadratic sum procedure. For the second side give $z$ and check the squared norm of the column in the same way.

For first-side hardness, let $C_1,\ldots,C_m$ be the clauses of a 3-CNF in $y$ and use

$$
F(y,z)=1+\sum_{j=1}^m \mathbf 1_{C_j\ \mathrm{false\ on}\ y}(-1)^{z_j}.
$$

Each indicator expands into at most eight linear signs with rational coefficients by multiplying the literal-failure indicators. A satisfying assignment gives the constant row 1. Any failing assignment has at least two coefficients of magnitude one and none larger. This works even for $k=1$. For second-side hardness use the number of violated clauses in $z$, independent of $y$. A zero column is exactly a satisfying assignment. These are hardness statements about the two individual membership problems. They do not give an NP-hardness statement for the separator.

A dense matrix can also be used directly in the statement of a disjoint pair. For instance let

$$
M(y,z)=(-1)^{y^{\mathsf T}Dz} F(y,z)
$$

with an arbitrary binary matrix $D$. Existence of an all-ones row of $M$ and existence of an all-zero column of $M$ are separated by the algorithm with $k=1$ applied to $F$. The winning row of $F$ is a character, and the zero column is unchanged. For $D=I$ and $F=1$, $M$ itself has full exponential rank by character orthogonality.

Finally, canonical ordered encodings turn the separator into a polynomial-time property of the common structure. The ordered fixed-point theorems of [Immerman](https://people.cs.umass.edu/~immerman/pub/RelationalQueriesSTOC82.pdf) and [Vardi](https://www.cs.rice.edu/~vardi/papers/stoc82.pdf) give the required sentence. Conversely the two concrete NP classes above are existential second-order definable on ordered encodings by [Fagin's theorem](https://s3.us.cloud-object-storage.appdomain.cloud/res-files/500-genspec.pdf). Ill-formed descriptions may be excluded from both classes.
