# Simultaneous perturbations of both pencil slices

For the [chain plus pencil family](../TensorCertificateCircuits/Pencils.md) and every nonlinear IPS polynomial $C$ there, we strengthen the bound to
$$
 \mu(C)\ge\left\lceil(13m^2/2+m-3)/2\right\rceil .
$$
This holds also for coefficientwise limits and coexists with exponential degree. We use polynomial identities up to order $2m$ along invisible perturbations.

## 1. The test space

The pencil is $(I,J)$ with $J$ the $2m$-square matrix having only an upper right block $I_m$. Use an exact list for the chain part, leaving $3m-1$ slots for the pencil. As in Section 3 of the cited construction, take the $m^2$ list directions adding $D,-D$ in right halves of the two row-factor blocks. Allow all pairs $A,E$ of $2m$-square placeholder slices. Let $W$ be the subspace of these $9m^2$ directions killing the directional derivative of $C$ identically. Require zero, even for the direct affine term.

Projection of $W$ to $(A,E)$ is injective. Indeed for nonzero $D$ take a projector $Q$ with kernel $\ker D$, and invertible $S$ with $SD=Q$. Put $M=S^{-1}(t^{-1}Q+I-Q)$. The two matrix products
$$
 \binom{S}{0}(S^{-1},M),\qquad \binom{S}{-M^{-1}}(0,-M)
$$
with weights $(1,t),(1,0)$ have first slices summing to identity and second slice tending to the upper right block $Q$. Add at most $m-1$ terms for $I-Q$ in that block. The only pole is $t^{-1}$ times the indicated list direction. Invariance in this pure list direction would allow its subtraction from the first argument of $C(X,F(X))=1$ while the residual tends to zero, contradicting $C(X,0)=0$.

Every triple in $W$ forces $(I+tA,J+tE)$ to have rank at least $3m$ for **every** complex $t$. Otherwise its list with the exact chain would have placeholders $(tA,tE)$. Translation by minus $t$ times the triple would give a certificate value both one and zero.

## 2. First slice

A singular square pencil of size $2m$ has rank strictly below $3m$. Use [Kronecker normal form](https://arxiv.org/pdf/0909.4262). A right singular block of size $p$ by $p+1$ costs at most $p+1$ terms if $p>0$ and zero otherwise. Multiply its slices $(I,0),(0,I)$ on the right by a Vandermonde matrix to make corresponding columns proportional. The transpose has the same bound. Paired right and left blocks of indices $p,q$ have total square size $p+q+1$ and cost strictly below $3(p+q+1)/2$, including zero indices. The regular part costs at most three halves its size by putting an invertible combination first, reducing to identity and using one correction per nonsingleton Jordan block. Indeed a cyclic block becomes diagonalizable by changing a companion column to give simple spectrum. There is at least one singular pair.

Thus every pencil on the line is regular. For generic $t$, $K=(I+tA)^{-1}(J+tE)$ has one eigenvalue $\lambda(t)=\operatorname{tr}(K)/(2m)$ and $(K-\lambda I)^2=0$. Indeed maximal rank requires $m$ nonsingleton blocks of size two. Two blocks at different eigenvalues would be jointly cyclic and cost only one correction.

Set $f(t)=\det(I+tA)$. Over the rational functions in $t$,
$$
 \det(I+tA+z(J+tE))=f(t)(1+z\lambda(t))^{2m}.
$$
At a root of $f$, regularity forces a pole of $\lambda$, else every coefficient would vanish. The coefficient of $z^{2m}$ is polynomial, so that root has multiplicity at least $2m$. Thus either $f$ is constant and $A$ nilpotent, or all eigenvalues of $A$ are the same nonzero scalar. Subtracting $\operatorname{tr}(A)I/(2m)$ gives a linear space of nilpotent matrices. By the [nilpotent dimension bound](../TensorSliceCircuitBounds/README.md) the first-slice projection of $W$ has dimension at most $2m^2-m+1$.

## 3. Second slice with first fixed

On the kernel $A=0$ write $b=\operatorname{tr}(E)/(2m)$. Comparing coefficients in $(J+t(E-bI))^2=0$ gives
$$
 E=\begin{pmatrix}bI+N&H\\0&bI-N\end{pmatrix},\qquad N^2=0,\quad NH=HN .
$$
Let $\mathcal N$ be the projected space of $N$ and $\mathcal H$ the space of $H$ with $b=N=0$. Every such $H$ is nilpotent, since a singular $I+tH$ would make the second slice have rank below $m$ and give a list shorter than $3m$. By polarization every element of $\mathcal H$ commutes with every element of $\mathcal N$.

Simultaneously conjugate the two spaces by a diagonal matrix with entries $s^{2^i}$. Echelonize bases independently by increasing weights $2^i-2^j$, rescale each vector by the inverse of its leading power and let $s$ tend to zero. The properties of being square-zero in $\mathcal N$, nilpotent in $\mathcal H$ and commuting across spaces persist for all linear combinations by polynomial identities. A leading diagonal is impossible because the limit would be nonzero diagonal and nilpotent. The other weights are distinct, leaving distinct matrix units within each basis.

Draw $i\to j$ for the unit in position $(i,j)$. The first space has no directed path of two edges, since adding the corresponding units would violate the square identity. Let $a,b',c$ count sources, sinks and isolated vertices respectively. The second space has no directed cycle by nilpotence. By commutation its edges cannot end at a first-space source or start at a first-space sink. Hence
$$
 \dim\mathcal N+\dim\mathcal H\le
 2ab'+(a+b')c+c(c-1)/2\le m^2/2.
$$
Adding the scalar parameter gives at most $1+\lfloor m^2/2\rfloor$ dimensions for the kernel of projection to $A$, using injectivity from Section 1.

Therefore the first partial span has dimension at least $9m^2-(2m^2-m+1)-(1+\lfloor m^2/2\rfloor)$. A circuit with $s$ products has partial span of dimension at most $2s+1$ by counting its affine operand forms and output form. This persists under limits by minors, proving the claim.
