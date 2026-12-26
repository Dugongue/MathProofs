# A quadratic symmetry gap for forest errors

**Theorem.** In the symmetric recovery model with arbitrary diagonal errors, $p$ wholly corrupted sites and a $d$-degenerate graph of remaining off-diagonal block errors, the optimal worst-case loss for equivariant **exact rank cap** $r\ge1$ is
$$
 \Theta\big(rp+r^2 d+r\big).
$$
The upper bound is deterministic fixed-parameter tractable in $r,p,d$ over arbitrary fields with unrestricted block dimensions. The lower bound holds over **each field**, for scalar sites and permutation equivariance alone, with no restriction on the form of editing or the computational resources.

More generally, at output rank cap $r+k$, the lower bound is
$$
 \Omega\left(r(d+1)+p+\frac{rp+r^2d}{k+1}\right).
$$
The assertion of matching bounds here is for $k=0$. Loss counts sites absent from a principal square of agreement with the hidden rank-at-most-$r$ ideal.

Already with $p=0$, maximum degree one costs order $r$ by [bounded-degree recovery](../SharpDegreeRecovery/README.md). Allowing forests costs order $r^2$. The example uses stars. One exceptional row of a grid can be the centers of all the stars, and the observation is invariant under which row is chosen.

## 1. Agreement of inverse forms

Work on a finite coordinate set over a field $F$. A subspace $U$ of the column space of the ambient coordinate array, with a nondegenerate symmetric pairing $Q_U$, defines a symmetric matrix $M_U$: restrict a coordinate functional to $U$ and return its representing vector under the pairing. In a basis matrix $B$ of $U$ it is $B Q_U^{-1}B^{\mathsf T}$, using the same symbol for the Gram matrix.

Suppose two such pairings agree on $T=U\cap V$, without requiring nondegeneracy there. Then
$$
 \operatorname{rank}(M_U-M_V)=\dim U+\dim V-2\dim T .
$$
Indeed the difference factors through the dual of $U+V$, onto which restriction is surjective. In this dual its kernel consists of functionals represented on both sides by a common vector $t\in T$. Each $t$ gives one such functional since the prescribed functionals agree on the intersection, and distinct $t$ give distinct functionals by nondegeneracy. This proves the formula.

## 2. A transitive grid with a rank drop of two

Take $d\ge1$. Choose $m\ge 4$ such that both $m$ and $m^2-m+1$ are nonzero in $F$. In any four consecutive positive integers such a choice is available apart from the size requirement. In characteristic at least five there are at most three forbidden residue classes, and in characteristics two and three the class of one works.

There are $m+1$ rows numbered $0,1,\ldots,m$, each with $m$ columns. Each cell contains $d$ distinct scalar sites. Call the positive rows moving. Let $u_i$ denote the indicator of column $i$ including row zero, and $v_g$ the indicator of moving row $g$. Their $2m$ vectors are independent by looking first at row zero. On their span $U$ take the pairing with matrix
$$
 Q_U=
 \begin{pmatrix} I & J\\ J & J-I\end{pmatrix},
$$
where $J$ is the all-ones matrix of order $m$. The Schur complement is $(1-m)J-I$, invertible by the choice of $m$. Observe $A=M_U$. Permuting the moving rows, permuting columns and permuting sites inside cells preserve this observation. The moving sites are one orbit.

The principal restriction to moving sites has rank $2m-1$. Indeed the kernel of restriction on $U$ is spanned by
$$
 w=\sum_i u_i-\sum_g v_g,\qquad Q_U(w,w)=-m^2\ne0.
$$
Functionals supported on the moving sites restrict onto the annihilator of this kernel and hence have representing vectors filling $w^\perp$. Restriction is injective on that orthogonal space, proving the claim.

Choose any one moving row $g$. In each column $i$ write $c_i$ for the indicator of its cell in row $g$ and $b_i=u_i-c_i$. Define
$$
 D=\sum_i (c_i c_i^{\mathsf T}+c_i b_i^{\mathsf T}+b_i c_i^{\mathsf T}).
$$
The graph off the diagonal is $d$-degenerate: remove noncenters first, each with just the $d$ centers of its column as neighbors, then the remaining cliques. For $d=1$ this is a disjoint union of stars.

This matrix equals $M_V$ for $V$ spanned by the $c_i,b_i$, with pairing in each ordered pair given by
$$
 \begin{pmatrix}0&1\\1&-1\end{pmatrix},
$$
and different pairs orthogonal. The intersection with $U$ is spanned by all $u_i$ and $v_g$. Indeed the entries outside row $g$ in a given column must agree with row zero, forcing all other moving-row coefficients to vanish. The two pairings coincide on this intersection: the column vectors have Gram matrix $I$, each pairs to one with $v_g=\sum_i c_i$, and $v_g$ has self-pairing zero. By Section 1 the hidden ideal
$$ L=A-D $$
has rank exactly $4m-2(m+1)=2m-2$. All formulas work also in characteristic two.

## 3. Why arbitrary equivariant editing cannot evade the example

Use $t=k+1$ disjoint identical copies, with zero entries between them. The observation admits permutations of the copies, so all $n_*=tdm^2$ moving sites form one orbit. Choose a center row in each copy for the ideal. If necessary pad both observation and ideal by disjoint all-ones squares to bring the ideal rank up to $r$. Use $a=r-t(2m-2)\ge0$ such squares, each on $n_*$ sites, with all cross entries zero. The observation on the moving and padding sites together has rank
$$ t(2m-1)+a=r+t>r+k. $$

Suppose the prediction agrees with the ideal after losing fewer than $n_*/4$ sites. On the moving sites also exclude the center rows, costing $n_*/m\le n_*/4$. The observation and prediction now agree throughout a principal square retaining strictly more than half of the moving sites and strictly more than half of each padding class.

This forces equality throughout the entire moving and padding square. For any ordered pair there, take a uniform random element of the specified symmetry group of the observation, including permutations in padding classes. Each endpoint is marginally uniform in its orbit, so with positive probability both land in the retained set, including for pairs of equal endpoints. Both arrays are invariant. This contradicts the rank bound. Therefore the loss is at least $n_*/4$.

For $r\ge 32t$ choose $m$ within three below $\lfloor r/(2t)\rfloor$ meeting the field conditions. This gives $a\ge0$, $m\ge r/(4t)$, and loss $\Omega(r^2 d/t)$. For smaller $r$ the same order is covered by the elementary $\Omega(r(d+1))$ bound from comparing the zero ideal and $r$ disjoint all-ones squares of size $d+1$ under the zero observation. The whole-site terms follow from [the diagonal lower bound](../DiagonalRankFrontier/README.md), which applies over each field. Taking the maximum proves the asserted lower estimate.

For exact rank use [polynomial-loss equivariant recovery](../PolynomialLossEquivariantRecovery/README.md) for $d\ge1$ and [diagonal recovery](../DiagonalRankFrontier/README.md) for $d=0$. Their bounds match the lower estimate up to absolute factors. $\square$
