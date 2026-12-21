# Weighted walks determine the exact binary pair threshold

Use the single-forbidden-tuple costs of [EntropyRounding.md](EntropyRounding.md), with two Boolean sites per test and at least one test. Write $u$ for a literal, meaning a specified bit at a specified site, and $\bar u$ for its opposite. For a test forbidding the pair $u,v$ at price $w$, introduce two directed arcs

$$
\bar u\to v,\qquad \bar v\to u
$$

each of weight $w^{-1/2}$. Parallel arcs are allowed.

For a finite directed walk $W$ of positive length let $A_W$ be the symmetric tridiagonal adjacency matrix of a path with those successive arc weights on its two off-diagonals. Occurrences of a repeated vertex along the walk receive separate positions in this path. Then the supremal universal rounding threshold is

$$
\boxed{\Gamma=\frac1{\displaystyle\sup_W\rho(A_W)^2}.}
$$

There is also a finite Boolean test for attainment at $\Gamma$. We first prove the formula.

## Necessity from individual walks

The entropy note reduces the numerical problem to finding center probabilities $x_u$ such that $x_u+x_{\bar u}=1$ and for each arc $i\to j$ of weight $b$,

$$
(1-x_i)x_j\ge t b^2.
$$

Along any walk write $x_0,\ldots,x_l$ for the successive probabilities and $b_1,\ldots,b_l$ for the weights. For any real vector $z$,

$$
2\sqrt t\, b_j z_{j-1}z_j
\le (1-x_{j-1})z_{j-1}^2+x_jz_j^2.
$$

Summing shows $I-\sqrt t A_W$ is positive semidefinite. A weighted path is bipartite so its eigenvalues are symmetric about zero. Hence $t\rho(A_W)^2\le1$.

## One common solution from all walks

Suppose $t>0$ obeys these inequalities. For a walk start with $y_0=0$ and follow the recursion

$$
y_j=\frac{t b_j^2}{1-y_{j-1}}.
$$

This is well defined with $y_j<1$ before the last position and $y_l\le1$. Indeed elimination on $I-\sqrt t A_W$ gives successive diagonal pivots $1-y_j$, beginning with one. In a positive semidefinite matrix a zero diagonal forces the corresponding row to vanish. Since each next off-diagonal is nonzero, pivots before the last must be positive.

For each literal $i$ let $L_i$ be the supremum of the final $y$ over walks ending there, including the length-zero value zero. Appending an arc $i\to j$ of weight $b$ shows $1-L_i\ge t b^2$ and

$$
L_j\ge\frac{t b^2}{1-L_i}.
$$

In particular $L$ obeys every arc inequality, even when it does not satisfy the complement equations. The reflected vector $U_i=1-L_{\bar i}$ also obeys them by the reflected arcs. The arc regions are convex on the unit box because $z\mapsto t b^2/(1-z)$ is convex. Thus

$$
x_i=(L_i+U_i)/2
$$

obeys every inequality and satisfies the complement equations. The supremum of the walk spectral radii is finite by the maximum row sum bound and positive since a test is present. Taking its squared reciprocal gives the formula including the numerical endpoint.

## Testing attainment

Use the displayed midpoint at $t=\Gamma$. Require a Boolean assignment to use only literals of positive midpoint mass and to avoid every test tight there. This is a two-literal satisfiability test with unary exclusions.

To see its exactness, any feasible center vector $z$ dominates $L$ by induction along each walk. By reflection it is bounded above by $U$. A zero midpoint coordinate is therefore zero for all feasible centers. If an arc is tight at the midpoint, strict convexity of $t b^2/(1-z)$ forces $L_i=U_i$ at its source, and equality in the averaging inequality then forces $L_j=U_j$ at its endpoint as well. Thus every midpoint-tight test is tight for all feasible centers. Necessity and sufficiency now follow by the same center argument as in [EntropyRounding.md](EntropyRounding.md).

## The unweighted formula

When every price is one, let $l$ be the supremum of the directed walk lengths. If the graph is acyclic this is the longest directed path length. Otherwise it is infinite. The path on $l+1$ vertices has largest eigenvalue $2\cos(\pi/(l+2))$, by the positive eigenvector with entries $\sin(j\pi/(l+2))$ for $j=1,\ldots,l+1$. Consequently

$$
\Gamma=
\begin{cases}
1/(4\cos^2(\pi/(l+2))) & l<\infty,\\
1/4 & l=\infty.
\end{cases}
$$

With a directed cycle the endpoint is attained under the non-strict input convention exactly when the original Boolean pair constraints are satisfiable. Indeed uniform inputs test every pair at cost $1/4$, and a satisfying assignment supplies tie choices for the maximum-probability rules.

For an acyclic graph the numerical endpoint is **never** attained under that convention. On a longest walk take the positive eigenvector above in the necessity proof. Equality at the spectral bound forces $x_0=0$ and $x_l=1$ from the two unused end contributions in the sum. Every arc is tight since every entry of the eigenvector is positive. Avoiding the forbidden pair on a tight arc requires selection of its terminal literal to imply selection of its initial literal. The final literal is forced by mass one, so selection propagates backwards to the impossible initial literal of mass zero.

Thus the unweighted numerical threshold and its attainment are determined by ordinary directed paths, cycles and Boolean satisfiability. No search over functions on the input continuum is required.
