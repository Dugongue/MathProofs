# A sharp inequality for equilateral quaternionic labels

Use the [three-coefficient comparison](../TernaryCube/Three.md). Denote its eleven-test denominator on coefficients $A_0,A_1,A_2$ by $M(A)$. For three unitary labels $R_j$ of equal size write
$$
 b_R=\sup_{M(A)\le1}\left\|\sum_j A_j\otimes R_j\right\|.
$$
This is $b(R_0^*R_1,R_0^*R_2)$ there. Its inverse square is a physical generalized visibility.

**Theorem.** Suppose the three labels are unit quaternions in their complex two-dimensional representation, with the three real inner products $\operatorname{Re}(R_i^*R_j)$ for $i\ne j$ equal. Then
$$
 b_R\le\sqrt{\frac{2}{1+1/\sqrt3}}<\sqrt{17/12}.
$$
The bound is attained. The same upper estimate holds on direct sums, after arbitrary common left and right unitary multiplications, and after tensoring by any representation triple $I,\pi(u),\pi(v)$ from the three-coefficient comparison with $\pi$ unitary. In particular the associated visibility is at least $(1+1/\sqrt3)/2$.

We derive an exact one-variable formula as well. Put $\omega=\exp(2\pi\mathrm i/3)$ and
$$
 R_j(a,b)=\begin{pmatrix}a&b\omega^j\\-b\omega^{-j}&a\end{pmatrix}
 \qquad (a,b\in\mathbb R).
$$
Every triple in the theorem can be put into this form with $a^2+b^2=1$. Indeed for common real inner product $r$ use $a^2=(1+2r)/3$, $b^2=1-a^2$. After normalizing the first quaternion to one by left multiplication, the other two have the same real parts and the same Gram matrix of imaginary parts as the normalized model. A rotation in three-space matches the two imaginary vectors, and is implemented by quaternionic conjugation (use the unit quaternion with the rotation axis and half the rotation angle).

## 1. Two scalar coefficients suffice

Use $G$ and its left regular representation $\lambda$ from the comparison, with $g_0=1,g_1=u,g_2=v$. We need the following form of the norm:
$$
 b_R=\max\operatorname{Re}\sum_j\operatorname{Tr}(B_j^*R_j)
$$
subject to two two-dimensional density matrices $\rho,\sigma$ and
$$
 \begin{pmatrix}
 \rho\otimes I &\sum_j B_j\otimes\lambda(g_j)\\
 \sum_j B_j^*\otimes\lambda(g_j)^* &\sigma\otimes I
 \end{pmatrix}\ge0 .
$$
Indeed in the supremum for $b_R$ we may replace the variable coefficients by their entrywise conjugates, which preserves their denominator because the regular matrices are real. Pair $\sum_j\bar A_j\otimes R_j$ against two unit vectors identified with matrices $H,K$ of Hilbert-Schmidt norm one, label indices first. This gives $\sum_j\operatorname{Tr}((H A_j K^*)^* R_j)$. Taking $\rho=HH^*$, $\sigma=KK^*$ and $B_j=H A_j K^*$ gives feasibility. Conversely the positive block factors through a contraction between the square roots of the diagonal blocks. Inverting those square roots on their supports gives $B_j=\sqrt\rho A_j\sqrt\sigma$ with $M(A)\le1$, since the regular matrices are linearly independent and off-support blocks vanish. Thus these data realize the objective.

Conjugation by the antiunitary $(x,y)\mapsto(\bar y,-\bar x)$ fixes the labels. Averaging with this conjugation makes $\rho=\sigma=I/2$ and the $B_j$ quaternionic. The block constraint is invariant under label permutations. Indeed exchanging $u,v$ is an automorphism with $z\mapsto z^{-1}$. Cycling the list $(1,u,v)$ and multiplying on the left by $u^{-1}$ gives $(1,u^{-1}v,u^{-1})$, also an automorphic image. This follows from $vu=zuv$, $u^3=z$, $v^3=z^{-1}$, with $z$ central of order three, since the two new generators have the original cubes and commutation relation and generate the group. These automorphisms permute the regular basis, and common left multiplication preserves the constraint.

Conjugation by $\operatorname{diag}(\omega^2,\omega)$ cycles the labels $R_j(a,b)$, and ordinary complex conjugation sends $j$ to $-j$. Average the tests under these transformations together with the matching permutations. They preserve the quaternionic form and the real objective. We obtain $2B_j=R_j(p,q)$ for real $p,q$, since the zeroth test is real quaternionic and determines the others. Hence
$$
 b_R=\max_{M(R(p,q))\le1}3(ap+bq). \tag{1}
$$

## 2. The two Weyl evaluations

Normalize $p^2+q^2=1$ and write $x=p^2$, $y=q^2$. We claim
$$
 M(R(p,q))^2=\max\left\{9x,9y,\frac{9+3\sqrt{1+12xy}}2\right\}. \tag{2}
$$
For the character evaluations the all-equal phases give $9x$ and the three different phases give $9y$. If two phases agree, each of the three Fourier sums of those phases has modulus $\sqrt3$, so the Hilbert-Schmidt norm squared is six. This cannot enlarge the claimed maximum.

The two Weyl evaluations have the same norm by quaternionic conjugation symmetry (entrywise conjugation on both factors followed by the real matrix of the quaternionic structure on the first). Use $U=\tau X,V=\tau^{-1}Z$ with $\tau=\exp(2\pi\mathrm i/9)$ and the shift and clock of the comparison. Define $H_j=I+\omega^j U+\omega^{-j}V$. The evaluation is
$$
 D=\begin{pmatrix}pH_0&qH_1\\ -qH_2&pH_0\end{pmatrix}.
$$
Use an eigenbasis of $UV$ ordered by eigenvalues $\omega^n$, possible because $(UV)^3=I$ and $U$ cycles them. Then $U e_n=d_n e_{n+1}$ for phases with $\prod_n d_n=\omega$, and $V e_n=\omega^n\bar d_{n-1} e_{n-1}$.

Here are the entries needed to evaluate $DD^*$. Write $E_{ij}$ for the three-dimensional matrix units. Then
$$
 \begin{aligned}
 H_jH_j^*&=3I+3(\omega^j d_2 E_{02}+\omega^{-j}\bar d_2 E_{20}),\\
 H_1 H_0^*-H_0H_2^*
 &=3(1-\omega)(\bar d_0 E_{01}-d_1 E_{21}).
 \end{aligned} \tag{3}
$$
For the first identity the $(n+1,n)$ entry at $j=0$ is $d_n(1+\omega^{-n-1}+\omega^{n-2})$ and conjugation by $(UV)^j$ gives the other cases. For the second identity the diagonal vanishes by the three phases summing to zero. The $(n+1,n)$ and $(n,n+1)$ entries are respectively
$$
 (\omega-1)d_n(1+\omega^{1-n}+\omega^{n-1}),\qquad
 (1-\omega)\bar d_n(1+\omega^n+\omega^{-n}).
$$
These follow by multiplying the three nonzero entries of each row against the corresponding conjugate row and using the product of the $d_n$.

By (3), $DD^*/3-I$ splits into a singleton, a two-by-two block on lower indices $0,2$ with off-diagonal modulus $|x+y\omega^2|\le1$, and a zero-diagonal Hermitian triangle on upper indices $0,2$ and lower index $1$. Its three entries in cyclic order are
$$
 d_2(x+y\omega),\qquad pq(\omega-1)d_1,\qquad pq(1-\bar\omega)d_0 .
$$
The sum of their squared moduli is $1+3xy$ and the real part of their product is $3xy/2$. Thus the triangle has characteristic polynomial
$$
 t^3-(1+3xy)t-3xy=(t+1)(t^2-t-3xy).
$$
The largest root is at least one, giving exactly the third term in (2) after rescaling. This proves (2).

## 3. Attainment

Equations (1) and (2) give the exact formula by maximizing $3(|a|\sqrt x+|b|\sqrt{1-x})$ divided by the square root of (2) over $0\le x\le1$. For the supremum over labels the numerator has maximum three by Cauchy-Schwarz, attained by the same weights as the coefficients. On $1/2\le x\le1$ the term $9x$ increases and the Weyl term decreases. They cross at $x=(1+1/\sqrt3)/2$, by squaring $6x-3=\sqrt{1+12x(1-x)}$. Symmetry covers the other half. This proves the bound and attainment. The extensions follow from the maximum rule for direct sums, norm invariance under unitary factors and [the tensor invariance, Section 6](../TernaryCube/Three.md). $\square$

## 4. Arbitrary quaternionic triples and a neighborhood estimate

The first averaging step of Section 1 did not use equal angles. For **all** triples of unit quaternions one has
$$
 b_R=\max_{A_j\in\mathbb H,\ M(A)\le1}
   \sum_{j=0}^2\operatorname{Re}(\bar A_j R_j),
 \qquad
 \sup_R b_R=\max_{A_j\in\mathbb H,\ M(A)\le1}\sum_{j=0}^2 |A_j|,
$$
where the bar here is quaternionic conjugation. Indeed set $A_j=2 B_j$ after averaging by the quaternionic structure. The real part of the complex matrix trace of a quaternion is twice its real part. The second equality follows by choosing each $R_j$ in the direction of $A_j$ independently. Thus even away from equilateral triples, two-dimensional quaternionic coefficients suffice for all such labels.

Finally let $S_j$ be any triple covered by the bound in the theorem, including the direct sum and tensor extensions. For any three unitaries $R_j$ of matching size,
$$
 b_R\le\sqrt{\frac{2}{1+1/\sqrt3}}
     +\min\left\{
     \left\|\sum_j(R_j-S_j)^*(R_j-S_j)\right\|^{1/2},
     \left\|\sum_j(R_j-S_j)(R_j-S_j)^*\right\|^{1/2}\right\}.
$$
Indeed averaging the nine character inequalities and their adjoint versions gives $\sum_j A_j^*A_j,\sum_j A_j A_j^*\le I$ when $M(A)\le1$. Apply both row-column bounds to $\sum A_j\otimes(R_j-S_j)$. Hence (1) of the [three-coefficient comparison](../TernaryCube/Three.md) holds strictly for nonzero coefficients whenever the displayed minimum is at most $1/16$, since $\sqrt{2/(1+1/\sqrt3)}+1/16<\sqrt{17/12}$. This neighborhood allows arbitrary complex perturbations.

The unrestricted sharp three-matrix inequality remains open here.
