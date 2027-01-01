# Skew-adjoint transports near the completion endpoint

Use the notation $p,q,t$ and the variational formula from [positive completions](../TernaryCompletion/Completion.md). Write $M(A)$ for the [eleven-test norm](../TernaryCube/Three.md) and $\omega=\exp(2\pi\mathrm i/3)$.

**Theorem.** Let $E\ne0$. Suppose one maximizing triple of isometries in the formula (2) for $p$ admits unitary extensions $W_i$ which after permutation and common left multiplication are
$$
 I,\quad \omega^k U,\quad \omega^l V,
$$
where $U,V$ are skew-adjoint unitaries and $k,l$ are integers. There is no commutation condition between $U$ and $V$. Then
$$
 \sqrt{\frac{t+q}{p+q}}\ge
 \frac{\sqrt3}2-\sqrt{\frac{2q-p}{p+q}} .
$$
In particular, for
$$
 \frac12\le\frac qp\le\frac{1601}{3199}
$$
one has $(p+q)/(t+q)<17/12<1+s_*$ with the [phase parameter](../TernaryPhaseOptimum/Root.md). At the endpoint $q=p/2$ the quotient is at most $4/3$.

There is also a weighted form in Section 4. In particular let $a_0=a$, $a_1=a_2=b$ with $0\le a\le2b$ and take any nonzero positive $H$ on the label space. For the above unitary triple in the displayed order, set
$$
 E_{ij}=a_i a_j W_i^* H W_j\quad(i\ne j),\qquad E_{ii}=0 .
$$
If $b>0$, the quotient is at most $4/3$ for **all** these weights. Varying the weights includes every ratio $1/2\le q/p<3/5$. Neither $H$ nor the optimizing upper bound in the eleven tests has to commute with the unitaries. The unrestricted comparison remains open.

## 1. A polar estimate for quaternion coefficients

Identify a quaternion with its standard two-dimensional complex matrix. Its operator norm is its Euclidean length in $\mathbb R^4$. Two triples of quaternions with the same real Gram matrix have the same norm $M$. Indeed they are related by common left and right unit quaternions. After moving a nonzero entry to the positive real axis on each side, the imaginary parts of the other two entries can be aligned by a rotation in three dimensions, implemented by quaternionic conjugation. The zero triple needs no argument.

For a quaternionic coefficient triple $A$, regarded as a real matrix with three columns, put $P=(A^{\mathsf T}A)^{1/2}$. Let $S$ be the average of all conjugates of $P$ by permutation matrices. Denote its eigenvalues on the constant line and its orthogonal complement by $s,t$, respectively. Then
$$
 M(A)\ge \frac{s+2t}{3}\, f(x),\qquad
 x=\frac{s^2}{s^2+2t^2},\qquad
 f(x)^2=\max\left\{9x,9(1-x),\frac{9+3\sqrt{1+12x(1-x)}}2\right\}. \tag{1}
$$
Take $A$ nonzero. Regard both $P,S$ as triples in a fixed three-dimensional real subspace of the quaternions. The Gram identity gives $M(A)=M(P)$. The permutation symmetry from [the quaternionic comparison](../TernaryCompletion/Quaternion.md), Section 1, and convexity give $M(P)\ge M(S)$. The columns of $S$ have equal lengths $\ell=\sqrt{(s^2+2t^2)/3}$ and equal pairwise inner products. Their common component along the constant axis has length $s/\sqrt3$. Thus the two-parameter model in Section 2 of that comparison yields $M(S)=\ell f(x)$. This proves (1) by Cauchy-Schwarz.

In particular, with $\alpha=(1+1/\sqrt3)/2$,
$$
 M(A)\ge\sqrt\alpha\,\operatorname{Tr}P .
$$
Indeed $f(x)\ge3\sqrt\alpha$ by Section 3 there and $\operatorname{Tr}P=s+2t$. If $1/3\le x\le2/3$, we can use the larger factor $\sqrt{(3+\sqrt{11/3})/6}$ instead of $\sqrt\alpha$, by the third term of (1).

## 2. A coefficient estimate

For unit imaginary quaternions $U,V$ and $a,b\ge0$, we claim
$$
 M(aI,bU,bV)\ge \tfrac{\sqrt3}2(a+2b). \tag{2}
$$
The case $b=0$ is immediate. Normalize $b=1$ and put $U=d\mathbf i+e\mathbf j$, $V=d\mathbf i-e\mathbf j$ by a common rotation, with $d,e\ge0$ and $d^2+e^2=1$. Here $\mathbf i,\mathbf j$ are perpendicular imaginary quaternion units. If $a\le1/4$, discard the first coefficient by averaging its three cube-root phases. The norm is invariant under independent cube-root phases by twisting the regular representation by characters. For the remaining two coefficients the relative regular generator $u^{-1}v$ has order nine, since its cube is the central generator $z$ by the group relations. Its spectrum contains all ninth roots, so
$$
 M\ge\max_{\nu^9=1}\|U+\nu V\|\ge2\cos(\pi/18)>9\sqrt3/8 .
$$
Indeed rotate any eigenvalue of $U^*V$ to within $\pi/9$ of one. The final bound follows from $\cos x\ge1-x^2/2$ and $\pi^2<10$.

For $a>1/4$ two scalar tests give
$$
 M^2\ge a^2+4d^2+2\sqrt3 ad,\qquad
 M\ge\sqrt{a^2+d^2}+\sqrt3 e .
$$
For the first, evaluate $\omega aI+U+V$ on the two eigenlines of $\mathbf i$. For the second, $aI+\omega U+\bar\omega V=aI-d\mathbf i+\mathrm i\sqrt3 e\mathbf j$, where $\mathrm i$ is the complex scalar. The quaternion $aI-d\mathbf i$ is orthogonal to $\mathbf j$, so dividing out its direction leaves a scalar plus $\mathrm i$ times a pure imaginary quaternion. This gives the stated norm.

If $d\ge\sqrt3/2$, the first test gives (2). If $d\le4\sqrt3/13$, the second test suffices, since
$$
 \sqrt{a^2+d^2}\ge\tfrac{\sqrt3}2 a+d/2,\qquad
 d/2+\sqrt3\sqrt{1-d^2}\ge\sqrt3
$$
by Cauchy-Schwarz and concavity between the two endpoints.

For the remaining interval apply (1). In the first coordinate and the symmetric and antisymmetric combinations of the last two, $P$ has eigenvalues $a,\sqrt2 d,\sqrt2 e$. Hence
$$
 s=(a+2\sqrt2 d)/3,\quad t=(a+(d+3e)/\sqrt2)/3,\quad
 s+2t=a+\sqrt2(d+e).
$$
For $1/\sqrt2\le d\le\sqrt3/2$, one has $1\le s/t\le2$, using $d\le3e$. Thus $1/3\le x\le2/3$, and
$$
 \frac M{a+2}\ge
 \sqrt{\frac{3+\sqrt{11/3}}6}\,\frac{1+\sqrt3}{2\sqrt2}
 >\frac{\sqrt3}2 .
$$
Here $d+e$ is minimized at $d=\sqrt3/2$ on this interval. For $4\sqrt3/13\le d\le1/\sqrt2$ use $d+e\ge(4\sqrt3+11)/13$ and $a\ge1/4$. Then
$$
 \frac M{a+2}\ge
 \sqrt\alpha\,
 \frac{1/4+\sqrt2(4\sqrt3+11)/13}{1/4+2}
 >\sqrt\alpha\frac{122}{125}>\frac{\sqrt3}2 .
$$
The strict scalar comparisons follow by squaring, or using $\sqrt3>433/250$, $\sqrt2>707/500$ and $1/\sqrt3>577/1000$. This proves (2).

## 3. Arbitrary positive weights on the label space

For three maps $B_i$ on a common finite-dimensional domain $K$ with common target, define
$$
 \mathcal T_B=\sum_i B_i\otimes\lambda(s_i),\qquad
 L(B)^2=\min\{\operatorname{Tr}D: D\otimes I\ge\mathcal T_B^*\mathcal T_B\},
$$
where $s_i$ are $1,u,v$ and $\lambda$ is the left regular representation. This is a norm. Indeed, the minimum exists by compactness on bounded trace sublevels. The triangle inequality follows from
$$
 (\mathcal T_B+\mathcal T_C)^*(\mathcal T_B+\mathcal T_C)
 \le (1+h)\mathcal T_B^*\mathcal T_B+(1+1/h)\mathcal T_C^*\mathcal T_C
$$
with $h=L(C)/L(B)$ when both are nonzero. Positive definiteness follows by compression to a group coordinate. Also
$$
 L(B)\le\left(3\sum_i\|B_i\|_{\rm HS}^2\right)^{1/2} \tag{3}
$$
by the three-term square inequality.

For $B_i=a_i Y W_i$, $a_0=a$, $a_1=a_2=b$, and $W_i$ as in the theorem in the prescribed order, we claim
$$
 L(B)\ge\tfrac{\sqrt3}2(a+2b)\|Y\|_{\rm HS} . \tag{4}
$$
Absorb the common left unitary into $Y$. Remove the cube-root phases by character twisting as before. Decompose the two skew-adjoint unitaries into simultaneous summands of dimension at most two. To see this, $S=-\mathrm i U,T=-\mathrm i V$ are self-adjoint involutions. Conjugation by $S$ inverts $ST$, so for nonreal spectral pairs of $ST$ a basis on one side and its images under $S$ on the other give two-dimensional summands. At real eigenvalues $T=\pm S$ and one diagonalizes $S$. On the two-dimensional summands $S,T$ both have trace zero since they interchange the paired eigenspaces. Thus $U,V$ are unit imaginary quaternions there (traceless skew-adjoint two-by-two matrices).

Compress the defining inequality for $L(B)$ to each summand tensored by the regular space. On a two-dimensional summand let $H_0,D_0$ denote the compressions of $Y^*Y,D$. The right side is linear in $H_0$, with terms $a_i a_j W_i^*H_0 W_j\otimes\lambda(s_i^{-1}s_j)$ using the restricted labels. Average the inequality with its image under the antiunitary $(x,y)\mapsto(\bar y,-\bar x)$ combined with ordinary conjugation on the regular factor. This fixes the labels and regular matrices and takes the average of each Hermitian block $H_0,D_0$ with its image to half its trace times the identity. Consequently
$$
 \operatorname{Tr}D_0\ge \operatorname{Tr}H_0\,M(aI,bU,bV)^2
 \ge \tfrac34(a+2b)^2\operatorname{Tr}H_0
$$
on that summand. The same holds on a one-dimensional summand because the scalar entries are $\pm\mathrm i$ for $U,V$ and adjoining the conjugate triple gives imaginary quaternions with unchanged norm (the regular matrices are real). Sum over summands to obtain (4).

## 4. Stability and the completion costs

In the setup of [the completion formula](../TernaryCompletion/Completion.md), let $G$ minimize the completion trace for $q$ and factor $G_{ij}=B_i^*B_j$. Extend domains by zero when extending the maximizing isometries to unitaries $W_i$. Then
$$
 L(B)^2=q+t,\qquad \sum_i\|B_i\|_{\rm HS}^2=q,\qquad
 \left\|\sum_i B_i W_i^*\right\|_{\rm HS}^2=p+q .
$$
Indeed subtracting $\sum_iG_{ii}$ from $D$ in the definition of $L$ gives precisely the inequality for $t$. Padding does not change its minimum, by compression and zero extension. The last identity follows by expanding and using the maximizing property for $p$. Reordering the indices simultaneously is allowed by the permutation symmetry of the regular test (its automorphisms and common left multiplications act unitarily on the regular factor).

More generally, for any unitaries $S_i$ of the type used in (4) and any maps $Y$ with the same domain and target as $B_i$, (3) and (4) give
$$
 \sqrt{q+t}\ge
 \tfrac{\sqrt3}2(a+2b)\|Y\|_{\rm HS}
 -\left(3\sum_i\|B_i-a_i Y S_i\|_{\rm HS}^2\right)^{1/2}. \tag{5}
$$
In particular this weighted sufficient estimate can be used even without the hypothesis on the maximizing isometries. To prove the theorem itself choose $a=b=1$, $S_i=W_i$, $Y=\sum_i B_i W_i^*/3$. The squared error sum is $q-(p+q)/3$, by centering the three maps. This proves the stated estimate, since $(2q-p)/(p+q)\le1/1600$ in the indicated interval and $(\sqrt3/2-1/40)^2>12/17$.

For the displayed family of off-diagonal blocks take $B_i=a_i\sqrt H W_i$. In the correlation formula for $p$ these unitaries attain the maximum since the Hilbert-Schmidt triangle inequality is then an equality. For $q$ the diagonal completion by $B_i^*B_i$ gives an upper bound. The matching lower bound follows by multiplying the $W_i$ independently by phases $\eta_i$ with $\sum_i a_i\eta_i=0$, possible by $0\le a\le2b$. The resulting correlation makes the trace pairing with this completion zero. Hence
$$
 p+q=(a+2b)^2\operatorname{Tr}H,\qquad q=(a^2+2b^2)\operatorname{Tr}H .
$$
Now (4) proves the uniform $4/3$ comparison. For $a$ between zero and $b$, the ratio $q/p$ varies continuously from one to one half. This completes the proof. $\square$
