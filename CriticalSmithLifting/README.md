# The first obstruction to lifting constant directional Smith rank

Let $k$ be any field, $R=k[x,y]/(x,y)^h$, and $H$ a rectangular matrix over $R$. Suppose on every projective direction over the algebraic closure the substitution $x=at,y=bt$ modulo $t^h$ has the same list of nonzero Smith orders $d_1,\ldots,d_\rho$. Set $D=\sum_i d_i$. Write $\operatorname{irank}$ for least free factorization size over $R$.

**Theorem 1.** If $D=h+2$ then
$$
\operatorname{irank} H\in\{\rho,\rho+1\}.
$$
A single linear system over $k$ determines which value occurs. Add an unknown homogeneous degree-$h$ matrix to the representative with all degrees below $h$. Set the homogeneous terms of degree $D+h$ of **all** $(\rho+1)$-minors equal to zero. The answer is $\rho$ exactly when this system is consistent.

The preceding sufficient range $D\le h+1$ always gives rank $\rho$ by [directional Smith lifting](../DirectionalSmithLifting/README.md). The two values at $D=h+2$ both occur, including the rank jump in [the three-by-three family](../SmithRankCompletion/README.md).

We also give a finite test beyond this first degree, and a bound on the rank increase when one leading space is constant.

## 1. Leading spaces and their degrees

Write $S=k[x,y]$. On the chart $x=t,y=tz$ put the truncated matrix into diagonal form with pivots $t^{d_i}$ by invertible operations over $k[z][t]/(t^h)$. The same holds on the other chart $x=wt,y=t$. Indeed the coefficient at the least remaining order has constant rank at every point by hypothesis. Over $k[z]$ its nonzero Smith factors are therefore units. Isolate its identity block, invert the active block after removing the common power of $t$, and clear its row and column rectangles by divisibility. Iterate on the remaining matrix.

Use $U$ for the leading column space, spanned on either chart by the first $\rho$ columns of the inverse left operation at $t=0$. Similarly use $V$ for the leading row space from the inverse right operation. Equivalently take the coefficient of $t^{h-1}$ on images divisible by $t^{h-1}$, and repeat on the transpose. Thus these spaces are intrinsic direct summands on the charts, compatible on the overlap. Lifting to higher precision with the same orders preserves them.

We need homogeneous bases in the following precise sense. There are homogeneous polynomial columns $u_i$ of degrees $a_i\ge0$ whose dehomogenizations on each chart are a basis for $U$ there. Likewise there are homogeneous rows $v_i$ of degrees $b_i\ge0$ for $V$. Moreover
$$
\sum_i a_i+\sum_i b_i=D. \tag{1}
$$

Here is a proof. The rational column space on the first chart, extended by $z=y/x$ into $k(x,y)$, defines a homogeneous rational subspace of the ambient column space. Intersect it with the free polynomial module. The result $F$ is finite graded, since rational equations for the subspace can be cleared to homogeneous equations. If $xf=yg$ with $f,g\in F$, then $f/y=g/x$ lies in the same rational space and is polynomial. Thus $F/yF$ is torsion-free over $k[x]$. Homogeneous lifts of a basis modulo $(x,y)$ give a free basis, by first reducing modulo $y$ and using injectivity of $x$ there, then lifting and using injectivity of $y$. In both steps generation follows by decreasing degree and independence by removing the least power of the variable in a relation.

On the $x$ chart dehomogenizing this basis gives precisely a basis for the chart module. Indeed a polynomial column in the chart rational space homogenizes to an element of $F$, and the chart module is already saturated because it is a direct summand. Independence follows over the rational field. The same applies on the other chart and to the row space.

For (1), take the degree-$D$ part of the matrix of $\rho$-minors of any lift. Chart diagonalization shows that it is pointwise a nonzero exterior column times an exterior row, spanning the exterior powers of $U,V$. Terms involving an error in degree $h$ or higher have strictly larger total order since each $d_i<h$. Thus over the rational field this matrix is a scalar multiple of
$$
(u_1\wedge\cdots\wedge u_\rho)(v_1\wedge\cdots\wedge v_\rho).
$$
The product entries have no common nonconstant divisor, as otherwise their homogeneous forms would have a common projective root. The scalar is consequently a homogeneous polynomial and has no projective root either, so is a nonzero constant. This proves (1).


## 2. A finite criterion

Set $c=\max_i\{a_i,b_i\}$, taking zero for the empty list, and $p=\max\{h,c-1\}$.

**Theorem 2.** The equality $\operatorname{irank}H=\rho$ holds if and only if one can choose homogeneous corrections of degrees $h,\ldots,p-1$ so that all $(\rho+1)$-minors vanish in degrees **below** $D+p$. When $p=h$ no corrections are needed.

*Proof.* The least inner rank equals the least fraction-field rank of a lift to $k[[x,y]]$. Indeed a factorization lifts, and conversely a formal matrix factors through a free module of its rational rank by intersecting its rational column space with the ambient free module. That intersection is free by the $xf=yg$ argument of Section 1 with power series in place of polynomials, lifting a basis modulo $y$ by Nakayama's lemma. Directional specialization gives the lower bound $\rho$.

On a chart at precision $n\ge h$ with the original orders, lift the diagonalization to precision $n+1$. The matrix becomes the diagonal pivots plus an error of order $n$. Only the bottom right error block outside the pivot rows and columns matters. Other entries can be cleared against their pivots with positive-order operations. The lower block must be zero for the same orders to persist. Equivalently every $(\rho+1)$-minor vanishes through degree $D+n$. Indeed after clearing, the bordered minors with the full pivot block detect precisely those error entries in degree $D+n$, and all earlier degrees vanish. One may perform this comparison on formal lifts of the diagonalizing operations, since invertible operations preserve the ideal of minors. Corrections in degree above $n$ cannot affect the tested degree, because the $\rho$-minors have order at least $D$ throughout. This proves by induction that the finite criterion is exactly persistence of the original orders through precision $p$.

For clarity, once precision $n\ge p$ is reached a global correction is automatic. Each chart admits a correction by canceling the order-$n$ error after diagonalization. Two possible corrections differ by a matrix with columns in $U$ plus one with rows in $V$, since the only constraint is the bottom right block. On the overlap write the difference between the first correction and $z^n$ times the second at $w=1/z$ in these generators. It is a sum of Laurent coefficients times single columns $u_i(1,z)$ or single rows $v_i(1,z)$ placed in the matrix. For a generator of degree $d$ split its Laurent coefficient as
$$
f(z)=f_+(z)+z^{n-d} f_-(1/z)
$$
with polynomial $f_+,f_-$, possible since $n-d\ge-1$. Subtract the first pieces on the first chart and add the second pieces on the other chart in its own bases. The corrected matrices now agree on the overlap as degree-$n$ forms. They give a homogeneous correction over $k$. Repeating yields a formal lift of rank $\rho$. Conversely, truncating a formal lift of that rank satisfies the criterion by the same minor-order calculation. $\square$

## 3. Bounding loss by dropping independent combinations of extra columns

**Theorem 3.** Suppose $V$ is constant, meaning all $b_i=0$. Then
$$
\operatorname{irank} H\le \rho+
\sum_{i=1}^{\rho}\binom{\max\{a_i-h,0\}}{2}. \tag{2}
$$
The transposed assertion holds if $U$ is constant.

*Proof.* A constant change of columns makes $V$ the first $\rho$ row-coordinate directions. Call the corresponding columns the core and the remaining columns the extras. On each chart the core has the same Smith orders as the whole matrix and every extra is a combination of the core with coefficients divisible by $t$. Indeed in the diagonalization the active rows of the inverse right operation restrict to a square invertible matrix on the core, since their reductions are a basis of $V$. On the extras those same rows have zero reduction.

At precision $n\ge h$ with these properties, choose any homogeneous continuation of the core to degree $n$. For example take zero for that coefficient. It still has the same orders, as it has just $\rho$ columns and all its pivots have smaller orders. On each chart lift an expression for each extra using the core. The degree-$n$ correction obtained in this way preserves the required orders. All other allowed corrections for that extra differ by a column in $U$, as seen from the bottom right block test with the core fixed. Equivalently, varying the core expression by a coefficient at order $n-d_i$ on a diagonal pivot changes exactly its leading direction at order $n$.

The mismatch on the overlap for any extra can be written uniquely as
$$
\sum_i f_i(z)u_i(1,z).
$$
The splittings of Section 2 remove all Laurent powers except those strictly between $n-a_i$ and zero. Their number is $\max(0,a_i-n-1)$. Thus for constant linear combinations of the current extra columns the unsplit coefficients define a $k$-linear map with target dimension at most
$$
\sum_i\max(0,a_i-n-1).
$$
Here the chart corrections can simply be chosen on a basis of extras and extended linearly. Keep a basis of the kernel and set aside complementary combinations. The kept columns glue to homogeneous corrections, retain the same leading spaces on their restricted matrix and can be treated again at the next precision. All changes of basis among extras are constant and reversible.

After finitely many stages the unsplit coefficient count is zero forever. The retained matrix admits a rank-$\rho$ formal lift. Restore the set-aside combinations as arbitrary lifts of their original columns, costing at most one rank each, then undo the constant changes. The sum over $n\ge h$ of the displayed counts gives (2). $\square$

## 4. The critical degree

If $D=h+2$, equation (1) leaves just two possibilities. Either all degrees are at most $h+1$, in which case Theorem 2 gives equality, or exactly one degree is $h+2$ and all others vanish. In the latter case one side is constant and Theorem 3 gives an increase of at most one. In both cases the criterion needs at most the single correction at order $h$. All smaller minor degrees than $D+h$ vanish automatically. The degree-$D+h$ equations are affine linear in that correction by the bordered error calculation. Even in the automatic case they are consistent by taking the first step of the formal lift. This proves Theorem 1. $\square$
