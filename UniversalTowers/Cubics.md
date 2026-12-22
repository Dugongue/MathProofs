# Residual towers of sparse binary cubics with an exact Smith and Jordan law

Fix a prime $p$ and $L>0$. There is one finitely presented group, one finite list of translation rules, and integers $a,b$ as follows. On every finite quotient of order $N$ the rules give a homogeneous squarefree-monomial cubic
$$
F=\sum_{i=1}^{aN} x_i y_i (Az)_i,\qquad A\in\{0,1\}^{aN\times bN}.
$$
The cubic is absolutely irreducible in every characteristic. Each variable occurs in a bounded number of monomials independent of $N$. Write $k$ for the number of nonunit, nonzero Smith entries of the first derivative matrix over the integers. All of them equal $p$. For any $x\in[0,L]$ there is a residual normal tower of orders exactly $p^j$ on which $k/N\to x$.

The same $k$ controls the entire Hilbert function of the apolar algebra and the Jordan type of multiplication by one prescribed linear differential operator. This combines the integral derivative viewpoint with the residual [matrix realization](ZeroBase.md) and [finite presentation](Lamp.md). All polynomials here are formal, even over finite fields.

## Integer presentation with no repeated monomials

Take a square group-ring matrix $M$ of size $n$ from the scalar interval result, using enough identical blocks for the desired range. Lift entries to nonnegative integer sums of group elements and stack $pI_n$ underneath. Call the resulting $2n$ by $n$ matrix $B$. Every row contains at least one term since the scalar is nonzero. At each finite quotient the Smith entries of $B$ on its column side are $1$ and $p$ only. Indeed its integral row lattice contains $p\mathbb Z^{nN}$, and its rank modulo $p$ is that of $M$. Exactly $\dim\ker M(Q)$ entries equal $p$.

Use a separate slot for each individual term, including each of the $p$ copies on the diagonal. If there are $r$ slots write $B=CDE$ where $C$ records the output row of each slot, $D$ is diagonal with its group label and $E$ records its input column. Set
$$
A=\begin{pmatrix}0&C&0\\0&I_r&D\\E&0&I_r\end{pmatrix}.
$$
After regular evaluation every entry is zero or one, even when labels coincide downstairs. The lower right block is integrally invertible. Its Schur complement is $CDE$, so $A$ is integrally equivalent to $B$ plus $2rN$ units. Here $a=2n+2r$ and $b=n+2r$. Each row and column has bounded support, and every row contains a one. The row forms span at least two dimensions in every field by the identity blocks. Viewing $F$ as a linear polynomial in the $x_i$, the coefficients $y_i(Az)_i$ have no nonconstant common factor even after field extension. Primitivity and linearity over the fraction field give absolute irreducibility.

## Derivatives and apolar multiplication

The first derivatives in $x_i$ and $y_i$ have disjoint monomial supports and each contains a coefficient one. They give $2aN$ unit pivots. Derivatives in $z$ occupy only the monomials $x_i y_i$, giving $A$. Thus the first derivative matrix has full column rank over the rationals and exactly the asserted nonunit factors. In characteristic $p$ let $R=bN-k$, and in any other characteristic put $R=bN$. The apolar algebra, the polynomial ring in differential operators modulo the annihilator of $F$, has Hilbert vector
$$
(1,2aN+R,2aN+R,1).
$$
Indeed second derivatives span all the $x_i,y_i$ and the row forms in $z$, while a mixed third derivative gives one. No divided-power convention is needed because all monomials are squarefree.

Let $D_x=\sum_i\partial_{x_i}$. Its square kills $F$, so multiplication by its class has only blocks of sizes one and two at zero. Its rank equals the dimension of the space of all derivatives, including order zero, of $D_x F=y^\top A z$. These dimensions are $1,2R,1$ by the two independent sets of variables. Thus the number of blocks of size two is $2R+2$ and the number of size one is $2+2(2aN+R)-2(2R+2)$. In particular the normalized drop in size-two multiplicity from characteristic zero to characteristic $p$ tends to $2x$. Neither the direction nor the local monomials are chosen after specifying $x$.

For a fixed finite list of independent targets use the simultaneous rectangular matrices in ZeroBase instead. Delete any identically empty rows before stacking, pad by identity if necessary, and keep the same block construction with the actual row and column counts. The argument uses only that the row lattice test is supplied by $pI$ on the bottom, so all the drops can occur together on one tower.

## The same incidence data in degree two

Use variables $s,t$, a list $u$ of length $bN$ and a list $v$ of length $aN$. The minimal quadratic generators
$$
s^2,\qquad su_i+t(A^\top v)_i\quad(1\le i\le bN)
$$
also have binary coefficients. By [the cubic excess calculation](../ResidualSpectra/Quadrics.md), the difference in degree three between the actual quotient Hilbert function and the Fröberg prediction is $\binom{k+1}{2}$ in characteristic $p$ and zero in every other characteristic. The prediction is computed with the actual number of minimal generators. Thus the excess divided by $N^2$ tends to $x^2/2$. This is an exact family illustrating the lower-bound question of [Claude's note 212](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000212-weak-froberg-conjecture).
