# Four ranks for a matrix moment interval

Fix the parameter. All matrices below are real and symmetric when square forms are intended. For a scalar weight polynomial $w$ define $H(w)$ to be the block matrix of the form

$$ (p,q)\longmapsto\sum_{i,j,k} w_k p_i^* M_{i+j+k} q_j $$

on vector polynomials of degree at most $\lfloor(d-\deg w)/2\rfloor$. Negative degree gives the zero space. Let $r,b,c,l$ be the ranks for weights $1,x,1-x,x(1-x)$ respectively.

**Theorem.** The data are realizable exactly when all four forms are positive semidefinite. For realizable data the smallest number of rank-one atomic terms is $r$. The next moment varies over a closed matrix interval $[L,U]$, and

$$e=\operatorname{rank}(U-L)=|r-b-c+l|.$$

The affine dimension of the interval is $e(e+1)/2$. Uniqueness holds exactly at $e=0$. For $Y$ in this interval put $p=\operatorname{rank}(Y-L)$ and $q=\operatorname{rank}(U-Y)$. Appending $Y$ changes the respective parameters to

$$e'=p+q-e,\qquad r'=r+\mathbf{1}_{d\ \mathrm{odd}}p.$$

In particular either endpoint gives unique continuation. These statements include $d=0$ and zero total mass.

## Finite-dimensional realization

Necessity is integration of a nonnegative weight against a positive form. For sufficiency write $d=2s$ or $2s+1$. Let $E$ be the quotient of degree-at-most-$s$ vector polynomials by the null space of $H(1)$, with the induced inner product. Write $J_i v=[x^iv]$, and let $D$ be spanned by the images through $J_{s-1}$. Then $\dim E=r$.

For odd degree the form for $x$ lies between zero and that for $1$. It descends to a positive contraction $T$ on $E$ satisfying $T J_i=J_{i+1}$ for $i<s$, by pairing against every $J_j$.

For even degree we first define $A:D\to E$ by the same shift. Positivity for $x(1-x)$ gives $\|Au\|^2\le\langle Au,u\rangle$ on representatives, so the shift descends. Its compression $B=P_D A$ is symmetric, $A^*A\le B$, and $B^2\le B$ since projection contracts. In particular $0\le B\le I$. The operator

$$T_-=AB^\dagger A^*$$

uses the inverse on the range and zero on the kernel. It extends $A$ because $A$ vanishes on $\ker B$. It is a positive contraction since $AB^{\dagger/2}$ is contractive. Here and below a dagger followed by a half power denotes the positive square root of the generalized inverse. This argument works for a shift defined on any subspace.

In both cases take a positive contraction $T$ as constructed. The spectral projections $P_\lambda$ give a representing measure with weights $J_0^* P_\lambda J_0$. Indeed powers up to $s$ send $J_0$ to $J_i$, and pairing these powers gives moments through $2s$. The remaining odd moment, when specified, is $J_s^*T J_s$. Splitting the projections into rank-one terms uses at most $r$ terms. Each such term contributes rank at most one to $H(1)$, proving minimality.

## The interval and its rank in even degree

Every extension by one moment is obtained from a positive contraction on $E$ extending $A$, by applying the odd construction to the extended data. Conversely each such contraction works. Put $A'=I_D^{E}-A$ where $I_D^{E}$ is inclusion, and $C=I_D-B$. The complete range of contractions is

$$T_-\le T\le T_+=I_E-A'C^\dagger A'^*.$$

For necessity, if $T$ is positive and extends $A$, minimizing the nonnegative quadratic form $\langle T(y-u),y-u\rangle$ over $u\in D$ gives $T\ge T_-$. The same calculation applies to $I-T$. The two endpoints are feasible by the extension construction, and their difference annihilates $D$. Hence every intermediate operator agrees with $A$ on $D$.

Set $K=B-A^*A=A^*A'$. This is the induced form for $x(1-x)$ on $D$ with rank $l$. The ranks of $B,C$ are $b,c$. The identities $K=C-A'^*A'$ and $0\le K\le B,C$ imply that $K$ vanishes on both kernels. On $\operatorname{ran} B\oplus\operatorname{ran} C$ use the row operator

$$S=[AB^{\dagger/2},A'C^{\dagger/2}].$$

Then $T_+-T_-=I_E-SS^*$. Direct multiplication gives $I-S^*S=R^*KR$ where $R=[B^{\dagger/2},-C^{\dagger/2}]$. Its rank is $l$, since $R$ has range containing $\operatorname{ran}K$. The eigenvalue one of $S^*S$ has multiplicity $b+c-l$, the same as for $SS^*$ by the bijection given by $S$ on these eigenspaces. The gap thus has rank $r-b-c+l$.

The next moment is $J_s^*T J_s$. Projection of $J_s$ onto $D^\perp$ is onto, since $D$ together with $J_s$ spans $E$. Thus pulling the gap back preserves its rank. It also preserves the full order interval. Indeed a form between zero and the pulled-back gap vanishes on the kernel of the projected map and descends uniquely to a form between zero and the gap there.

## The interval and its rank in odd degree

Here $T$ is already prescribed on $E$ as a compression. In the quotient space for one more moment, the shift on $E$ decomposes as $u\mapsto(Tu,Zu)$ in $E\oplus E^\perp$, with $Z$ vanishing on $D$. By positivity for $x(1-x)$,

$$0\le Z^*Z\le K=T-T^2.$$

Conversely any $F$ between zero and $K$ annihilating $D$ is realized. Take $Z=F^{1/2}$ into a second copy of $E$. The resulting shift on $E$ satisfies the extension inequality from the even construction, and hence extends to a positive contraction on the larger space. Its first $s$ powers on $J_0$ stay in the original $E$ and its compression gives the prescribed odd moment. The new moment is $J_s^*(T^2+F)J_s$.

The largest admissible $F$ is
$$W=K^{1/2}(I-P)K^{1/2},$$
where $P$ is orthogonal projection onto $K^{1/2}D$. It annihilates $D$ and lies below $K$. For any admissible $F$,
$$\langle Fy,y\rangle\le\inf_{u\in D}\|K^{1/2}(y-u)\|^2=\langle Wy,y\rangle.$$
Thus the range is exactly $[0,W]$ before translation and pullback. By the same surjectivity argument the matrix gap has rank $\operatorname{rank}W$. This is $\operatorname{rank}K-\dim K^{1/2}D$. By diagonalizing $T$, the first term counts its eigenvalues strictly between zero and one with multiplicity, hence equals $b+c-r$. On $D$ the form for $K$ is exactly the weighted form for $x(1-x)$ because the shift stays in $E$. The second term is therefore $l$. This proves the opposite sign of the four-rank expression.

## Continuation and implementation

For a positive semidefinite block matrix with top block $H$, off-diagonal block $G$ and bottom block $N$, one must have $\operatorname{ran}G\subseteq\operatorname{ran}H$ by testing vectors in $\ker H$. Under this condition completing squares gives the remaining test $N-G^*H^\dagger G\ge0$, and the rank is the sum of the ranks of $H$ and this residual. The program implements this identity with rational elimination, skipping zero pivots only when the entire residual row vanishes.

When the old degree is even, appending $Y$ enlarges just the forms for $x$ and $1-x$. Their bottom blocks are $Y$ and $M_d-Y$. The residuals are therefore exactly $Y-L$ and $U-Y$ because all earlier forms and range conditions already hold and these inequalities suffice for realization. Thus $b,c$ increase by $p,q$ and $r,l$ stay fixed. When the old degree is odd, it is the forms for $1$ and $x(1-x)$ which grow, increasing $r,l$ by $p,q$. Their bottom blocks again have the same two expressions. Substitution into the signed formulas above proves the continuation law.

The rational endpoint routine can also test feasibility from scratch. A valid enlarged pair of forms implies the other two. For odd enlarged degree, add the two forms for $x$ and $1-x$ to obtain $H(1)$, and use $x(1-x)=x(1-x)^2+(1-x)x^2$ for the fourth form. For even enlarged degree, use $x=x^2+x(1-x)$ and $1-x=(1-x)^2+x(1-x)$. All polynomial products fit the stated truncations.

The interval translated to zero consists of forms on the range of its gap, with a relatively interior point at half the gap. Its affine dimension follows. When $e>0$ the two endpoints already give distinct measures. When $e=0$ the continuation law forces a unique next moment indefinitely. Equality on all polynomial moments implies equality of finite measures entry by entry by uniform polynomial approximation on the compact interval.

A reservation subtracts $\sum x_i^j W_i$ from each moment and applies the same feasibility test, since adding the atomic measure back is reversible. For polynomial input, each symmetric form $H$ is tested by the coefficients of $\det(I+zH)$. They are nonnegative for positive semidefinite $H$. A negative eigenvalue would give a positive root, impossible with constant term one and nonnegative coefficients. For feasible forms the number of positive nonconstant coefficients is the rank by the eigenvalue product formula. The code obtains the coefficients by comparing powers in $(I+zH)\operatorname{adj}(I+zH)=\det(I+zH)I$ and the derivative identity $\frac{d}{dz}\det(I+zH)=\operatorname{tr}(H\operatorname{adj}(I+zH))$ from expansion in columns. Only divisions by positive integers are required.
