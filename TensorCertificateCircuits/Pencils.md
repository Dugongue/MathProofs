# Quadratic multiplication cost and exponential degree in the same tensor refutation

Work over $\mathbb C$. For integers $m,h\ge1$ there are explicit binary three-tensors of mode dimensions $O(m+h)$ with $O(m+h)$ ones and at most four ones per designated slice. Their exact rank is $R+1$ with $R=O(m+h)$, and their border rank is at most $R$. Write $F(X)$ for the full coordinate array of the sum of $R$ variable simple tensors minus the target. For **every** polynomial $C$ satisfying the nonlinear Ideal Proof System identities
$$
 C(X,0)=0,\qquad C(X,F(X))=1
$$
we have
$$
 \deg_X C\ge 3\cdot 2^h,\qquad
 \mu(C)\ge\left\lceil\frac{4m^2-1-\lfloor m^2/2\rfloor}{2}\right\rceil .
$$
Here $\mu$ counts binary nonscalar multiplications in a division-free arithmetic circuit. Arbitrary affine combinations, complex constants, fan-out and cancellation are free. The multiplication bound holds even for coefficientwise limits of such circuits computing the certificate polynomial. With $h=m$ this is quadratic in the linear dimension parameter, of the same order as the number of list variables. It gives no superpolynomial size claim.

For background see [Grochow and Pitassi on IPS](https://arxiv.org/abs/1404.3820). We use the usual equations without Boolean axioms or normalization of factors. Existence of certificates follows from the Nullstellensatz.

## 1. Count directions modulo constants

For a polynomial $C$ let $L(C)$ consist of input directions in which its directional derivative is constant, possibly nonzero. Its codimension is the dimension of the span of first partials modulo constants. Equivalently along any such direction $v$ one has
$$
 C(z+\alpha v)=C(z)+\alpha c_v.
$$
A circuit with $s$ products gives $\operatorname{codim} L(C)\le 2s$. Write each input to each product as an affine combination of raw inputs and earlier products. A direction killing the $2s$ raw linear parts leaves all products fixed and affects only the final affine term. The bound is closed under limits because it is a rank condition on a coefficient matrix of partial derivatives. This also works by taking finite minors if the approximating degrees are left unspecified.

## 2. A sparse pencil

Use slices $I_{2m}$ and
$$
 J=\begin{pmatrix}0&I_m\\0&0\end{pmatrix}.
$$
Denote this tensor by $P$. For any three-tensor $T$,
$$
 \mathrm R(T\oplus P)=\mathrm R(T)+3m.
$$
This case of [JáJá and Takche's direct sum theorem](https://doi.org/10.1137/0215071) has a short proof. The upper bound uses the displayed entries. Eliminate the bottom $m$ rows of the pencil by substitution. For clarity, for an independent designated row slice choose a summand with nonzero coefficient there, then subtract multiples of that row from all others to kill this summand and drop the row. The resulting rank is at most the previous rank minus one. Other designated independent rows remain independent modulo the eliminated ones. Here these operations affect only the right columns of the first pencil slice. The left $m$ pencil columns therefore still have independent slices supported only on that first slice. Eliminate them in the same way. Project away the first pencil slice. What remains is $T$ and a disjoint identity matrix of size $m$ on the second slice. Another $m$ row substitutions followed by projection to the modes of $T$ prove the lower bound. In particular $\mathrm R(P)=3m$.

Use the [squaring-chain tensor](../PredictionAndTensorCertificates/Degree.md) for $T$, with parameter $h$, exact rank $r+1$ and border rank $r$. Put $R=r+3m$. Permute the pencil modes so a row rather than a whole matrix indexes its designated sparse slices. For the calculations we keep matrix notation. All lists are embedded in the direct sum with the unused coordinates zero.

## 3. Invisible list directions

Use $r+1$ slots for an exact list of $T$ and $3m-1$ slots for the pencil. Write a group of pencil terms by columns $U$ and rows $V$, with a common pair of slice weights. Consider the $m^2$-dimensional space of list directions $D$ changing only the right halves of two consecutive $m$-row blocks of $V$ by $D,-D$.

No nonzero such direction belongs to $L(C)$ with placeholder direction zero. Indeed the affine change would be zero by $C(X,0)=0$. Let $\ell=\operatorname{rank}D>0$. Choose a projector $Q$ with kernel $\ker D$ and an invertible $S$ with $SD=Q$, extending the induced isomorphism on the image. Put
$$
 M=S^{-1}(t^{-1}Q+I-Q).
$$
Use the two blocks
$$
 U_1=\binom{S}{0},\quad V_1=(S^{-1},M),\quad (1,t),
 \qquad
 U_2=\binom{S}{-M^{-1}},\quad V_2=(0,-M),\quad (1,0).
$$
Their first slice is exactly the identity. The second tends to the matrix with upper right block $Q$ and other blocks zero. Add $m-\ell$ constant terms on the second slice for the upper right block $I-Q$, and pad with zero terms. Since $M^{-1}=(tQ+I-Q)S$, the only pole in this entire list is $t^{-1}$ times our direction. Subtract it from the **first argument only** of $C(X,F(X))$, leaving the actual residual in the second argument. The value stays one but the inputs tend to a finite list and zero placeholders, a contradiction.

## 4. Simultaneous placeholder directions

In the second pencil slice take the $3m^2$-dimensional placeholder space
$$
 E=\begin{pmatrix}A&0\\ B&G\end{pmatrix}.
$$
If a joint direction $(D,E)$ belongs to $L(C)$, then for all but at most one scalar $\alpha$ the pencil $(I,J+\alpha E)$ must have rank at least $3m$. Otherwise embed a list for the perturbed pencil using at most $3m-1$ terms and the exact list for $T$. On this input,
$$
 1=C(X,\alpha E)=C(X-\alpha D,0)+\alpha c_{(D,E)}=\alpha c_{(D,E)}.
$$
This can happen for at most one scalar.

A $2m$-square matrix $K$ with pencil rank at least $3m$ must satisfy $(K-\lambda I)^2=0$ for some $\lambda$. To see this, each nonsingleton Jordan block costs at most one extra term above its dimension. In a cyclic basis change the last column of the companion matrix to obtain simple spectrum. The resulting diagonalizable matrix together with identity costs its dimension, and the change costs one term. Singleton blocks need no correction. Thus there must be $m$ blocks of size two. Two blocks at distinct eigenvalues together are cyclic by coprimality, saving one correction. All eigenvalues must therefore coincide.

For $K=J+\alpha E$ the eigenvalue is $\alpha b$ with $b=\operatorname{tr}(A+G)/(2m)$. Comparing powers of $\alpha$ in the square identity gives
$$
 B=0,\qquad A+G=2bI,\qquad (A-bI)^2=0.
$$
These are identities since they hold at infinitely many scalars. On the projected subspace of admissible $E$ the matrices $A-bI$ form a linear space of square-zero matrices. Polarizing the trace of the square makes this space totally isotropic for the nondegenerate trace pairing, so its dimension is at most $\lfloor m^2/2\rfloor$. One further scalar $b$ determines the rest. The projection of the joint invisible space onto $E$ is injective by Section 3. Inside the $4m^2$ directions tested we have lost at most $1+\lfloor m^2/2\rfloor$ dimensions. Section 1 proves the multiplication bound.

## 5. A second allocation of the same slots

Now assign $3m$ slots to an exact pencil list and $r$ to the chain. We recall why the needed estimates from [the chain construction](../PredictionAndTensorCertificates/Degree.md) hold. Use the normalized gates $e=1,a=0,a=x_1^2,x_i=x_{i+1}^2,e=yx_h$. At $x_i=t^{3\cdot 2^{h-i}},y=t^{-3}$ only the first square has residual of order $t^{3\cdot2^h}$. In the indicated list section the two affected columns have exactly that projected residual. The inverse wire is placed first in its multiplication, so only one factor per term can grow as $t^{-3}$. Rescaling that factor by $t^2$ and the others by $t^{-1}$ bounds every entry by $O(t^{-1})$. The rank dichotomy and list construction are those of [Ganz, §8](https://hexagonmath.org/pdf/2612.03193v1).

Every monomial of $C$ has at least one placeholder by the first identity. If its list degree were less than $3\cdot2^h$, every term would tend to zero on the second allocation. This contradicts the second identity, proving the degree claim. In particular the total degree is at least $3\cdot2^h+1$ and the binary multiplicative depth is at least $\lceil\log_2(3\cdot2^h+1)\rceil$. The two allocations are legitimate because the IPS identity holds on **all** lists. No addition of independently measured circuit sizes is used.
