# A spectral obstruction at one extra summand

Rank of a matrix triple is the fewest rank-one matrices whose span contains the three slices. Border rank uses Euclidean limits over the indicated field.

**Dichotomy.** Suppose the real $n$ by $n$ matrices $A,B$ have $K=AB-BA$ of rank two and $W=\operatorname{im}K$ invariant under both. If $(I,A,B)$ has real border rank at most $n+1$, at least one assertion holds.

1. Both induced maps on $\mathbb R^n/W$ have entirely real spectrum.
2. Some $sA+tB$ with $s^2+t^2=1$ has entirely real spectrum on the full space.

## Proof

Approximate by triples with $n+1$ summands, padding if necessary. Perturb first-slice coefficients to be nonzero, making the matrix error tend to zero even for unbounded factors by choosing perturbations separately at each step. Eventually the first slice is invertible. Left multiplication by its inverse preserves convergence to the given triple. Absorb first coefficients into columns to obtain

$$UV=I,\qquad A_j=U D V,\qquad B_j=U E V,$$

where $U$ has $n+1$ columns and $D,E$ are real diagonal. Append to $U$ a nonzero row annihilating $V$. The result is invertible since the first $n$ rows restrict independently to the image of $V$. Its inverse begins with the columns of $V$. Conjugating $D,E$ gives commuting extensions

$$X=\begin{pmatrix}A_j&u\\ v&\alpha\end{pmatrix},\qquad Y=\begin{pmatrix}B_j&w\\ z&\beta\end{pmatrix}.$$

Every real combination has real spectrum. Rotate the pair by a determinant-one orthogonal matrix diagonalizing the Gram matrix of $u,w$, larger eigenvalue first. Reuse the symbols for rotated data. The commutator is unchanged and

$$K_j=[A_j,B_j]=wv-uz,\qquad A_jw-B_ju+\beta u-\alpha w=0.$$

Since $K_j\to K$, its rank is eventually two. Thus $u,w$ span its image. By common conjugation scaling the extra coordinate arrange $\|u\|=1$, $0<\|w\|\le1$, $u^\top w=0$. Pass to a subsequence on which rotations and both columns converge. The rotated leading blocks converge to a rotation of $A,B$. Both limiting columns lie in $W$, since two independent limiting columns of $K_j$ give converging bases for the images.

Now $z=-u^\top K_j$ and $\beta=-u^\top(A_jw-B_ju)$ are bounded. Pass to a limit of $Y$. If $w\to0$, the limit is block lower triangular, giving alternative 2 from its leading block. Real-rootedness is closed for monic polynomials of fixed degree by continuity of roots.

Otherwise $v=w^\top K_j/\|w\|^2$ and $\alpha=w^\top(A_jw-B_ju)/\|w\|^2$ are bounded. Take limits of both extensions. Every fixed real combination still has real spectrum. Both preserve $W\oplus\mathbb R$ by invariance and the column limits. The characteristic polynomial on the quotient divides the full one. Undoing the limiting rotation gives alternative 1.

## Exact formula and polynomial tests

Let $C=\begin{pmatrix}0&-1\\1&0\end{pmatrix}$, let $H$ be any real $d$ by $d$ matrix with $d\ge1$, and set $n=d+2$,

$$A=\operatorname{diag}(H,E_{11}),\qquad B=\operatorname{diag}(0_d,C),$$

using two-dimensional matrix units. Then

$$\underline{\mathrm{rank}}_{\mathbb R}(I,A,B)=n+1+\mathbf 1_{\{H\text{ has a nonreal eigenvalue}\}}.$$

Indeed the commutator is supported on the last plane with block $-E_{12}-E_{21}$. Border rank at most $n$ would force commutation, since the normalization above with $n$ summands makes $U,V$ square inverses. If $H$ has a nonreal eigenvalue the first alternative fails. For $s\ne0$ the first block of $sA+tB$ retains a nonreal eigenvalue and for $s=0$ the second has eigenvalues $\pm it$. This proves the lower bounds.

The last block costs three terms using $E_{11},E_{22},C+E_{11}-E_{22}$, each rank one. If $H$ has real spectrum, triangularize over the reals and perturb diagonal entries to be distinct. Diagonalization then costs $d$ terms for the first block. For arbitrary $H$ approximate by matrices cyclic on $e_1$, since the Krylov determinant is a polynomial nonzero on the shift. In the cyclic basis change only the last column of the companion matrix to prescribe distinct real roots. This costs at most one extra rank-one term in the second slice. Adding the block constructions gives the matching bounds.

For $H=C$ the same three matrices also handle the first block, so real rank and border rank are six. Diagonalizing $C$ over the complex numbers gives complex rank and border rank five by the commutator lower bound.

Finally take $H$ companion to $\prod_{j=1}^q(x^2-f_j(y))$ for real polynomials $f_j$, $q\ge1$. This gives a polynomial family with constant commutator rank two. Its real border rank is $n+1$ precisely on the basic closed set where every $f_j\ge0$, and $n+2$ elsewhere.
