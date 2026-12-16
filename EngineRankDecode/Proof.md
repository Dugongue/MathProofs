# Decoding by successive anti-diagonals

Take the integer designs from [EngineRankCurves](../EngineRankCurves/Proof.md) with rank parameter $k$, $2k\le n$. We recover a symmetric real or Hermitian complex matrix of rank at most $k$. It need not be positive. Readings and optional unit trace are exact. For related reductions of low-rank recovery to sparse recovery along successive diagonals see [Forbes and Shpilka](https://www.cs.tau.ac.il/~shpilka/publications/ForbesShpilka11.pdf).

## Reduction to a common linear system

Ignore marked erasures and try each set of $a$ further omissions where $a$ is the allowed arbitrary-error count. This includes a choice containing all actual corruptions. Fewer corruptions can be padded with clean positions. For each trial solve the exact problem on the retained rows and verify the result against all non-erased entries. Any two fits agree on at least the required number of common rows, hence coincide by the rank property.

In the protected trace case the synthesis applies a known invertible $P=D_w Z^{-1}$ to the curve vectors, followed by individual rescaling and omission of the first vector. Reproduce this transformation, storing the columns of $B=P^{-1}$. Write $H=P^* X P$, where $X$ is the desired matrix. Each actual probe $v$ gives an equation with effective vector $Bv$ on $H$. The trace equation uses the sum of the intensities of the columns of $B$. Recover $X=B^*HB$. When the trace is unrestricted work directly on $H=X$.

In either case the retained linear system has precisely the row span of the original intensity curve by [the survivor construction](../EngineRankCurves/Proof.md). The following conditions hold for every homogeneous solution whose entries vanish on all index sums below $s$.

* For real probes, if $H$ on $i+j=s$ is supported on at most $k$ unordered pairs it vanishes there.
* For complex probes, on $i+j=s$ it satisfies
$$
\sum_{i+j=s} H_{ij}\xi_j^a=0,\qquad
\xi_j=((3+4i_{\rm unit})/5)^{2kj},\qquad 1\le a\le2k,
$$
where $i_{\rm unit}^2=-1$. In particular support on at most $2k$ ordered entries forces zero there.

These are the evaluation conditions from the first anti-diagonal proof for the two curves.

Use real coordinates on the upper triangle, splitting complex off-diagonal entries. Eliminate the equations with pivots in descending order of index sum. A zero row with nonzero right side rejects the trial. For each $s$ the equations pivoting at sums up to $s$ are necessary and sufficient for a prefix through $s$ to extend to a solution of the **linear** system, without rank restriction. Indeed the remaining equations can be solved by back substitution with their higher pivots. Equivalently, any combination of rows eliminating higher coordinates must use only lower or equal pivot rows, by their distinct leading positions.

## The rank constraint on a prefix

Use separate Gaussian elimination on the **unknown matrix**, pivoting on its first nonzero anti-diagonal and processing those nonzero positions before moving to a larger sum. For a pivot at $(u,v)$ on the current least sum in the residual matrix $R$, the update is
$$
R'_{ij}=R_{ij}-R_{iv}R_{uj}/R_{uv}.
$$
This removes one rank and zeros the pivot row and column. For $i<u$ or $j<v$ the subtracted term vanishes. Outside the removed row and column the update thus changes only positions of strictly greater sum. All nonzero entries on the current anti-diagonal are valid successive pivots, in any order. Since the matrix starts symmetric or Hermitian these positions come in transpose pairs and possible diagonal singletons. After completing a sum the eliminated row and column sets agree and symmetry is restored. Indeed the combined elimination is a Schur complement of the invertible principal block on these indices, with zeros on its removed rows and columns. Invertibility follows from the nonzero pivot product up to the column permutation.

Consequently, on an unremoved position $(i,j)$ of the next sum $s$ the residual is $H_{ij}+E_{ij}$, where $E$ is computable solely from earlier sums. To see this, in each previous pivot update that changes a surviving position the two contributing indices have strictly smaller sums. Induction over the updates shows that setting all entries from sum $s$ onward to zero and replaying all earlier pivots gives exactly $E$ on sum $s$.

Let $b$ be the number of pivots already used and $r=k-b$. Call a current position covered if its row or column has been removed. There are at most $b$ covered unordered pairs, or $2b$ ordered entries, because distinct unordered pairs on a fixed sum are disjoint. The original values on those positions are free at this stage. Among uncovered positions at most $r$ ordered entries of $H+E$ may be nonzero, as each will consume a pivot.

In the real case enumerate possible uncovered supports with weight at most $r$, charging a diagonal singleton one and an off-diagonal pair two. Outside the support set $H=-E$ on the uncovered positions. Solve the current equations for the rest. Any two compatible choices must give the same current values. The union of two allowed uncovered supports has at most $r$ unordered pairs. For even $r$ each support has at most $r/2$ pairs, and for odd $r$ any support reaching $(r+1)/2$ must include the unique diagonal singleton. With covered positions the difference therefore uses at most $k$ pairs. Extend both prefixes to linear solutions and use the first evaluation condition. This also proves uniqueness within a fixed support.

For complex probes the same uniqueness argument uses $2b+2r=2k$ ordered positions. Here we find a permissible support algebraically.

## A locator polynomial for complex probes

Compute any linear completion on this sum by solving the current equations with free variables set to zero. Call its entries $G_{ij}$. Define $U_{ij}=0$ on covered positions and $U_{ij}=-E_{ij}$ elsewhere on this sum. Form the $2k$ numbers
$$
y_a=\sum_{i+j=s}(G_{ij}-U_{ij})\xi_j^a,\qquad a=1,\ldots,2k.
$$
For any admissible completion $H$, the second evaluation condition makes these numbers unchanged if $G$ is replaced by $H$. In that representation they are power sums with unknown coefficients at covered positions and at most $r$ additional active bases. For each covered column index $j$ replace the current list by $(y_{a+1}-\xi_j y_a)_a$. This removes the corresponding base, rescales all other coefficients by nonzero factors, and leaves a list of length at least $2r$.

If the remaining sequence is $f_1,\ldots$, solve for a monic polynomial $L(t)=\sum_{j=0}^r c_j t^j$ satisfying
$$
\sum_{j=0}^r c_j f_{a+j}=0,\qquad 1\le a\le r.
$$
Whenever an admissible matrix exists this is consistent. A monic polynomial with all active bases as roots can be padded to degree $r$. Moreover **every** solution vanishes at these bases, since the first $r$ equations apply a full-column-rank Vandermonde matrix to the nonzero amplitudes times the polynomial values. This includes the empty case with $r=0$.

Evaluate $L$ on the known distinct bases. Keep an uncovered pair only if both corresponding indices are roots, as the residual is Hermitian. At most $r$ ordered positions remain and all true active positions are included. Solve for those values and the covered values in the current equations. Failure of either linear system rejects the trial. All steps use rational arithmetic on real and imaginary parts.

## Completion

Proceed to the next sum after recording all new nonzero residual pivots. Local uniqueness ensures that if an admissible rank-constrained completion exists, the procedure follows it at every step. If the procedure finishes, the matrix satisfies all equations and has at most $k$ pivots, hence rank at most $k$. This proves both positive and negative decisions, including on inconsistent input. With complex probes, given the prepared experiment, each fixed omission trial uses polynomially many field operations in dimension and number of rows. The search over omissions, the real support search, preparation of the experiment and integer bit costs are separate.
