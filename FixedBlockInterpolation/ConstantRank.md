# Interpolation at constant geometric rank

Let $F$ have characteristic different from two. Prescribe symmetric matrices at $m\ge1$ distinct parameters in $F$, all with the same principal block $A$. We require polynomial entries, the fixed block identically equal to $A$, and the same rank at **every affine point over the algebraic closure**. Write the constant congruence splitting of $A$ as $D\oplus 0_u$ with $D$ nonsingular of order $s$. Use $e$ free coordinates and put $N=u+e$. In these coordinates write

$$
L=\begin{pmatrix}D&0&X\\0&0&Y\\X^T&Y^T&Z+X^TD^{-1}X\end{pmatrix},
\qquad H=\begin{pmatrix}0&Y\\Y^T&Z\end{pmatrix}.
$$

Thus the required rank is $s+q$ exactly when $H$ has rank $q$. The block $X$ interpolates freely. Subscripts denote prescribed values.

## Criterion

All $H_i$ must have rank $q$ and their quotients by their radicals must be isometric to one nonsingular form $B$. Subject to this requirement the following list gives all additional conditions.

* If $q=N=2u$, the determinants of the square $Y_i$ must coincide.
* If $q=N$ and $N\ne 2u$, the determinants of the $H_i$ must coincide.
* If $q<N$, $q=e$ and $B$ is anisotropic, the determinants of the $Z_i$ must coincide.
* In all remaining cases there is no additional condition.

These conditions suffice in degree at most $16(m-1)$ independently of dimension. Over number fields, existence over every completion implies existence globally with the same bound. We use determinant one for the empty matrix.

## Necessity

Smith reduction over $F[t]$ shows that all nonzero invariant factors are units. Otherwise a geometric root lowers rank. The radical splits off and the induced polynomial form on a complement is unimodular, by using a basis adapted to the radical and comparing the ideal of maximal nonzero minors.

We include the argument that every unimodular symmetric form over $F[t]$ is congruent to a constant form. A generic isotropic line supplies a primitive polynomial isotropic vector after clearing denominators and cancelling the gcd. Unimodularity gives a vector pairing to one with it. Subtract half its norm times the first vector to split off a hyperbolic plane. The orthogonal complement is free and unimodular, so induction applies.

In the generically anisotropic case use degree of a rational function, numerator degree minus denominator degree. In a polynomial lattice with rational pairing choose a nonzero vector $v$ of minimum norm degree $d$. A common denominator bounds degrees below and anisotropy excludes zero norms. This vector is primitive since dividing by a nonconstant common factor lowers degree. Extend it to a basis and project the other basis vectors orthogonally away from $v$. Any nonzero vector in the projected lattice lifts to $y$ with $B(y,v)/B(v,v)$ zero or of negative degree by subtracting a polynomial multiple of $v$, writing $B$ here for the pairing. Its projected norm equals $B(y,y)-B(y,v)^2/B(v,v)$, with subtracted term zero or of degree less than $d$. Thus the new minimum is at least $d$. Repeat. The Gram determinant degree is the sum of the pivot degrees, since each lattice basis change has unit determinant up to a constant and each orthogonal projection performs Schur elimination. Starting with a unimodular polynomial form these degrees are nonnegative, nondecreasing and sum to zero. The first vector therefore has nonzero constant norm. Split off its line and apply induction.

Consequently all quotient forms are isometric, even generically after extending scalars. In full rank the determinant is a unit. When $N=2u$ in full rank the block $Y$ is square and everywhere invertible, giving the stronger determinant condition. An anisotropic constant form stays anisotropic over $F(t)$ by clearing denominators and considering the highest vector coefficient. Thus in the anisotropic case the fixed totally isotropic space maps to zero in the quotient, so $Y=0$. If $q=e$ this forces $\det Z$ to be a unit.

## Polynomial interpolation in the special linear group

Every determinant-one matrix over a field is a product of four unit triangular matrices in lower, upper, lower, upper order. Here is a proof. In size at least two, right multiply by an upper first-row shear to make the tail of the first row nonzero, then by a lower first-column shear to make the top left entry one, then by an upper first-row shear to clear the tail. Left multiply by a lower first-column shear to clear the first column. This leaves $\operatorname{diag}(1,C)$ with determinant one. Undoing the operations gives the original matrix as

$$
L_1\operatorname{diag}(1,C)U_2 L_3 U_4
$$

with the indicated first-column and first-row shears. By induction expand the middle block into four triangular factors. Move the first such lower factor next to $L_1$ and move the next upper shear left past the last three block factors by conjugation. Then move the lower shear left past the last two block factors in the same way. Block diagonal conjugation preserves each shear type. Combining adjacent like types proves the claim, starting with size one. Interpolating corresponding triangular factors entrywise therefore interpolates determinant-one matrices in degree at most $4(m-1)$ with determinant identically one. The same holds for any fixed nonzero determinant by a constant rescaling of one row. Empty factors are harmless.

## Sufficiency

The case $q=0$ is immediate. Write $U=F^u$ for the fixed zero part. Choose surjections $P_i:F^N\to F^q$ with $H_i=P_i^TBP_i$. The images of $U$ are totally isotropic and have dimensions $k_i=\operatorname{rank}Y_i$. Put $K=\max_i k_i$. By [Witt's extension theorem](https://wkchan.faculty.wesleyan.edu/files/2019/04/qflecturenotes.pdf) we can arrange by isometries that these images all lie in the same totally isotropic $K$-plane $J$, using a largest image. If $q=e<N$, $K=0$ and $B$ is isotropic, enlarge $J$ to an isotropic line and set $K=1$. If $q=e<N$ and $B$ is anisotropic, $Y_i=0$ and we need only interpolate the nonsingular $Z_i$. This reduces to the full-rank case with $u=0$ below.

In coordinates beginning with $J$, write

$$
P_i=\begin{pmatrix}A_i&C_i\\0&D_i\end{pmatrix},
\qquad \ell=e-q+K.
$$

The bottom map $D_i$ is onto $F^{q-K}$, hence $\ell\ge0$. If $\ell>0$ complete its rows to a square matrix $S_i$ of determinant one by adding rows above and rescaling one added row. If $\ell=0$ take $S_i=D_i$. In this latter case with $K>0$ we can normalize $\det D_i$ to one by a target isometry preserving $J$. Choose a basis of $J$ and dual partners, subtracting half the partner Gram matrix times the basis to make the partners mutually isotropic. Scale one hyperbolic pair by $\lambda,\lambda^{-1}$, acting trivially on its complement. This has determinant one and acts on the quotient by $J$ with determinant $\lambda^{-1}$.

First suppose $q<N$. The case $\ell=K=0$ was already disposed of. After right multiplication by $\operatorname{diag}(I_u,S_i^{-1})$ the map becomes

$$
\begin{pmatrix}A_i&C'_i&C''_i\\0&0&I_{q-K}\end{pmatrix}.
$$

The top left rectangle $[A_i\ C'_i]$ has full row rank $K$ and width $u+\ell>K$. Complete it to a determinant-one matrix by adding rows below. Interpolate these completions and the $S_i$ by the triangular construction. Use ordinary interpolation for $C''_i$. Reassemble the displayed map and right multiply by $\operatorname{diag}(I_u,S(t))$. It is onto at every geometric point and maps $U$ into $J$.

Now let $q=N$. Then $K=u$, $\ell=0$ and $q\ge2u$. We need both square diagonal factors to have constant nonzero determinants. If $q>2u$, equality of $\det H_i$ implies the determinants of $P_i$ agree up to sign. On the nonsingular complement of the hyperbolic pairs there is a nonzero-norm vector, and reflection in it changes the sign while preserving $J$. Arrange equal determinants before normalizing $D_i$. If $q=2u$ use a hyperbolic basis with $J$ first. Then $Y_i=A_i^T D_i$, so $\det P_i=\det Y_i$ already agrees. After normalization of $D_i$ when $K>0$, both diagonal determinants are constant. When $K=0$ the only diagonal factor of positive order is $P_i$ itself. Interpolate the diagonal blocks by the triangular construction and the remaining block freely.

In all cases $P$ has degree at most $8(m-1)$. The product $P^TBP$ gives the residual path with the claimed rank and zero block. Restoring $X$ in degree at most $m-1$ proves the bound.

## Arithmetic consequence

The common quotient isometry class descends by the [Hasse–Minkowski theorem](https://www.bprim.org/sites/default/files/sri.pdf). Indeed the orthogonal difference of two equal-dimensional quotients is locally hyperbolic, hence globally hyperbolic by successively splitting planes, and Witt cancellation applies. Full-rank determinant conditions descend immediately. If the common quotient is anisotropic globally and has positive dimension, it remains anisotropic at some completion by the same theorem. The condition on $\det Z_i$ therefore descends there. This proves the local-global assertion.
