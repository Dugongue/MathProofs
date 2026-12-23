# Spaces of drawings with and without a rank constraint

Use the [comparison conventions](README.md). A normalized shape is represented by its Gram matrix.

## Theorem 1. Planar realization at depth five

For every finite system of rational polynomial equations and strict inequalities there is a finite record whose planar shapes correspond bijectively to its real solutions. Both directions are polynomial over $\mathbb Q$ in normalized frame or Gram coordinates. Equations alone need only ties. Every participant has depth at most five. Label and question counts are linear in the size of a presentation by scalar inputs, constants $0,1$, sums, differences, squares and output tests.

This concerns realizations **among drawings in the plane**. Compare the universality of planar linkages in [Kapovich and Millson](https://arxiv.org/abs/math/9803150). Here nested midpoints supply the constraints, and no choice of branch remains over a given solution.

### Proof

Clear positive denominators. Introduce fresh scalar outputs for intermediate operations. Products require only squares and linear equations since

$$
 2z=(x+y)^2-x^2-y^2\quad\Longleftrightarrow\quad z=xy.
$$

Doubling uses addition. Each auxiliary scalar is uniquely determined and polynomial in the inputs.

Put $O$ at zero. Use labels $E,F$ with displacements $e,f$. Impose $e\perp f$ and $e+f\perp e-f$. Normalize the common length to one. This fixes the planar frame up to isometry. In formulas labels denote their displacements from $O$.

For each scalar indexed by $i\ge1$ put a label $H_i=-2i f$ and a label $P_i$ subject to

$$
 X_i=P_i-H_i+f,\qquad X_i\perp f.
$$

Thus $P_i=x_i e-(2i+1)f$ with $X_i=x_i e$. Impose linear equations by testing against $e$, for example $(X_i+X_j-X_k)\perp e$. Constants use $X_i$ or $X_i-e$ against $e$. Strict signs use the same inner product test.

For each square gate $x_k=x_i^2$ use its own index $j$ starting at two, a label $K_j=je$ and a label $R_j$. Write $Y_j=R_j-K_j$. Require

$$
 Y_j\perp e,\qquad
 (X_i+f)\perp(X_i-Y_j+f),\qquad
 (X_k-Y_j+f)\perp(e+f).
$$

Writing $Y_j=y_j f$, the latter equations give $y_j=x_i^2+1$ and $x_k=y_j-1$. All $R_j$ have positive height and distinct horizontal coordinates at least two. The $P_i$ have distinct negative odd heights and the $H_i$ negative even heights. The $K_j$ lie on the horizontal axis beyond $E$. Hence separation holds even if many scalars coincide or vanish.

Use zero tests for the recurrences

$$
 H_1=-2f,\quad H_{i+1}=H_i-2f,\quad K_2=2e,\quad K_{j+1}=K_j+e
$$

whenever needed. Every position is now polynomial in the inputs. Conversely inner products with $e$ recover every scalar linearly in Gram coordinates.

### Depth bound

For each orthogonality or sign test with arguments $a,b$, use integer changes including the origin coefficient. Their combined coefficient $\ell^1$ norm is at most $14$, and their joint support padded to three has size at most nine. Indeed $X_i$ has norm at most four, $Y_j$ at most two and $e,f$ each two. A sum test uses three $X$ terms and $e$. In the square test the arguments have norms at most six and eight. Distinct labels and fresh outputs ensure formally nonzero arguments with $a\ne\pm b$. Give each supporting label at least $1+|a_l|+|b_l|$ leaves out of 32 at the subject and distribute unused leaves there. The alternatives displaced by $(a\pm b)/32$ remain positive on this support. A recurrence residual $r$ has norm at most six, so $1+2|r_l|$ leaves per label likewise suffice for $r/32,2r/32$. Balanced trees give depth at most five.

On a line every feasible record has a rational normalized realization by the [linear factor argument](Forcing.md). The plane can already realize exactly the two roots of $x^2=2$ in a scalar coordinate.

## Theorem 2. Unrestricted realization with controlled dimension

Let $\mathcal S$ consist of symmetric positive semidefinite $n\times n$ matrices, $n\ge1$, satisfying finitely many rational affine equalities and strict inequalities. There is a record whose normalized Gram space is affinely isomorphic over $\mathbb Q$ to $\mathcal S$. A matrix of rank $r$ gives dimension $1+kr$, where $k$ is any positive integer at least the rank of each symmetric coefficient matrix of the tests. Equalities alone require only ties.

### Proof

Use an origin, a unit displacement $u$ after normalization, and $k$ blocks of $n$ labels. From each label subtract a distinct integer multiple of $u$, with multiplier at least two, obtaining formal vectors $v_{bi}$ for block $b$ and index $i$. Force them perpendicular to $u$ and different blocks mutually orthogonal. The distinct projections onto $u$ guarantee separation. Force identical within-block Gram matrices $G$ by ties

$$
 v_{bi}+v_{1i}\ \perp\ v_{bj}-v_{1j}\qquad(b>1).
$$

For a rational test $\operatorname{tr}(AG)+c$ with $A$ symmetric, write $A=\sum_b p_b q_b^T$ by rational rank factorization, padding with zeros. With $V_b p=\sum_i p_i v_{bi}$ the test is precisely

$$
 \left\langle u+\sum_b V_b p_b,\ c u+\sum_b V_b q_b\right\rangle .
$$

Apply the inner product test. Constant conditions need no test unless contradictory, when forcing $u=0$ suffices. Conversely place $k$ orthogonal copies of any Gram realization of $G$ perpendicular to $u$ and restore the translations. The full Gram entries are constants or constants plus entries of $G$. Subtracting the translations recovers $G$ linearly in normalized coordinates. Orthogonality proves the dimension formula.

In particular one can prescribe entries of a partial Gram matrix and recover the entire space of positive semidefinite completions without additional freedom of shape. The planar theorem concerns a rank slice, which explains how disconnected algebraic solution sets can coexist with convexity here.
