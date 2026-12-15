# Coupling rectangular Toeplitz blocks

Let $h(d,2)$ be the least number of simultaneous input directions required to recover the full operator norm distance to $\{T\otimes I_2:T\in M_d(\mathbb C)\}$, allowing a different answer on each tested subspace. Then
$$
 h(3m+2,2)\ge4m+3\qquad(m\ge1).
$$
In particular the dimension upper bound $\lfloor\sqrt{2d^2+1}\rfloor$ is attained at $d=5,8,11,14$, giving thresholds $7,11,15,19$. The proof uses one chain of input length three coupled to $m$ chains of input length four. It uses the explicit positive metrics from the two-dimensional argument, recalled below.

## 1. A criterion with block Toeplitz matrices

Take one block numbered zero of input size three, and $m$ further blocks of input size four. Their output sizes are two and three respectively. Set $r=4m+3$, $d=3m+2$. Write $R_1,R_2: \mathbb C^r\to\mathbb C^d$ for the simultaneous deletions of the last and the first coordinate in every block, respectively. In particular
$$
 R_1 X R_1^*=R_2 X R_2^*
$$
says that each rectangular block of $X$ is Toeplitz, meaning constant along each diagonal. Call this space $\mathcal T$. Choose positive definite $d\times d$ weights $P_0,Q_0$ and set
$$
 P=\sum_{i=1}^2R_i^*P_0R_i,\qquad Q=\sum_{i=1}^2R_i^*Q_0R_i,\qquad
 G=P^{-1/2}(P^{1/2}QP^{1/2})^{1/2}P^{-1/2}.
$$
Then $GPG=Q$ and $G$ is positive definite.

It suffices to find weights for which $X\in\mathcal T$ and $XG=GX^*$ force $X$ to be a real scalar. Indeed put $M=G^{1/2}PG^{1/2}$ and use the components
$$
 U_i=P_0^{1/2}R_i G^{1/2} M^{-1/2},\qquad
 V_i=(-1)^{i-1}Q_0^{1/2}R_i G^{-1/2} M^{-1/2}.
$$
These are isometries after stacking. The condition on $\mathcal T$ says the Hermitian kernel of $Z\mapsto\operatorname{Tr}_2(UZV^*)$ consists just of the line through $M$, by substituting $X=G^{1/2}M^{-1/2} Z M^{-1/2}G^{-1/2}$. Thus $UMV^*/\operatorname{tr}M$ is extreme in the nuclear unit ball with zero partial trace. Indeed a midpoint decomposition must saturate the real pairing with $UV^*$ in both summands and therefore have positive semidefinite middle factors of trace one. By trace duality tests of dimension less than $r$ use only lower-rank dual witnesses, whose compact convex hull omits this extreme point. Separation gives the lower bound. Conversely the same Hermitian kernel criterion at any extreme point of rank $s$ gives $s^2-1\le2d^2$, since a second Hermitian kernel direction gives a nonzero traceless perturbation of the positive definite middle factor.

## 2. The initial block metrics

Start with block diagonal weights. Denote the resulting metric blocks by $H$ of size three and $K_i$ of size four. Write $\mathcal T_{ab}$ for the rectangular Toeplitz space of size $a\times b$. We will choose the weights with all the following properties.

1. In each individual diagonal block the only Toeplitz solutions of $XG=GX^*$ are real scalars.
2. For two distinct blocks with metrics $F,K$ of sizes $a,b$, the complex-linear map
$$
  (A,B)\longmapsto AK-FB,\qquad A,B\in\mathcal T_{ab}
$$
is injective. For $a=3,b=4$ it is an isomorphism since the dimensions agree.
3. By varying the weight blocks between block zero and the other blocks we can independently prescribe arbitrary first derivatives of the metric blocks $G_{0i}$, keeping all diagonal and all other upper triangular block derivatives zero.

Each property is the nonvanishing of some maximal minor of a real analytic matrix on a connected open set of positive definite block weights. Indeed $G$ varies real analytically by the positive square root formula, and a derivative in a single off-diagonal block of the weights affects only the corresponding block and its adjoint by differentiating $GPG=Q$ at block diagonal weights. Thus it suffices to realize each individual requirement separately, since the intersection of finitely many open dense sets is dense.

### Individual blocks

For the block of size three use the weights from the two-dimensional example,
$$
 \begin{pmatrix}5&\epsilon p\\\epsilon\bar p&3\end{pmatrix},\qquad
 \begin{pmatrix}5&\epsilon q\\\epsilon\bar q&27\end{pmatrix},
 \quad p=(21-25\mathrm i)/4,\quad q=21+2p.
$$
That proof gives property 1 for sufficiently small nonzero real $\epsilon$. We will also use the expansions there,
$$
 H(0)=\operatorname{diag}(1,2,3),\quad H_{12}=\epsilon+O(\epsilon^2),\quad
 H_{23}=\mathrm i\epsilon+O(\epsilon^2),\quad
 H_{13}=\epsilon^2 w+O(\epsilon^3),\quad w=-11/7+11\mathrm i/28 .
$$
The diagonal changes only to second order.

For size four take first the diagonal metric $K=\operatorname{diag}(1,2,4,7)$ from diagonal weight lists $(1,3,1)$ and $(1,15,49)$. For any such positive diagonal metric with $K_{11}K_{33}\ne K_{22}K_{44}$ we may prescribe a Hermitian derivative supported just on the pair $(2,4),(4,2)$ by varying the entries $(1,3),(3,1)$ of both weights. Indeed differentiation of $KPK=Q$ at a diagonal point gives
$$
 (K_{ii}P_{ii}+K_{jj}P_{jj})\dot K_{ij}
 =\dot Q_{ij}-K_{ii}K_{jj}\dot P_{ij},
$$
and those two weight entries contribute equally to positions $(1,3)$ and $(2,4)$ before multiplication by the metric entries. Take $\dot K_{24}=1$.

For this initial $K$, Toeplitz solutions of $XK=KX^*$ have real diagonal and vanish off the diagonal except possibly at the two opposite corners. This follows by comparing the ratios of diagonal entries of $K$ along each diagonal of $X$. If nonscalar solutions persist along a sequence of small nonzero perturbations, subtract the real part of the diagonal and take Frobenius norm one. A convergent subsequence limits to a nonzero such corner pair $X$. Necessarily
$$
 YK-KY^*=-(X\dot K-\dot K X^*)
$$
for some Toeplitz $Y$. This follows by subtracting the initial linear operator applied to the perturbed solutions and dividing by the perturbation parameter, since a finite-dimensional image is closed. The right side is supported on $(1,2)$ and its reverse, with $(1,2)$ entry $-X_{14}$. But entries $(2,3),(3,4)$ on the left can vanish only if both first off-diagonals of $Y$ vanish, since $4/2\ne7/4$. This contradicts $X_{14}\ne0$.

### Two blocks of size four

For metrics $F,K$ use diagonal lists $(1,2,4,8)$ and $(1,3,9,27)$ respectively. They arise from the respective pairs of weight lists $((4,5,1),(4,32,64))$ and $((9,10,1),(9,162,729))$. In $AK=FB$ the two geometric progressions have distinct ratios, so all diagonals of length at least two must vanish in both Toeplitz matrices. Perturb $F$ and $K$ with the same derivative supported at $(2,4),(4,2)$ just used. A nonzero limiting kernel pair $A,B$ would give
$$
 YK-FZ=-(A\dot K-\dot F B)
$$
for some Toeplitz $Y,Z$, by the same normalization and closed-image argument. The right side has only entries $(1,2)$ and $(2,1)$, respectively $-A_{14}$ and $B_{41}$. Comparison along the remaining two positions on each of those diagonals forces both entries to vanish. Thus the corner pairs also vanish, a contradiction.

### A block of each size

Take $K=\operatorname{diag}(1,3,9,27)$ and $H$ as in the size-three perturbation. For $c=3$ and $c=1/3$ there is no projective $z$ with
$$
 H(z^2,z,1)^{\mathsf T}\ \text{proportional to}\ (z^2,c z,c^2)^{\mathsf T}
 \tag{1}
$$
for sufficiently small nonzero $\epsilon$. To check this, any solutions along a sequence tending to zero have a subsequence with $z$ tending to zero or infinity, by the diagonal limit and compactness of the projective line.

Near zero comparison of the second and third entries gives
$$
 z/\epsilon\longrightarrow \alpha=-c\mathrm i/(2c-3).
$$
Indeed the linear equation is $(2c-3)z+c\mathrm i\epsilon=o(|z|+|\epsilon|)$ with nonzero coefficient on $z$. The first and third entries at second order then require $(1-3/c^2)\alpha^2+\alpha+w=0$. This is impossible by the imaginary part, since $\alpha=-\mathrm i$ or $\mathrm i/7$. Near infinity use $s=1/z$. The first two entries give $s/\epsilon\to\beta=1/(c-2)$ and the third requires $(3-c^2)\beta^2-\mathrm i\beta+\bar w=0$, again impossible since $\beta=1$ or $-3/5$.

For property 2, suppose $AK=HB$ with $A,B\in\mathcal T_{34}$. Write the columns of $B$ as $(y_{j+2},y_{j+1},y_j)^{\mathsf T}$ for $0\le j\le3$. Put $u(z)=H(z^2,z,1)^{\mathsf T}$. For $A$ to be Toeplitz, the sequence $y_0,\ldots,y_5$ must be orthogonal under coefficient pairing to the six polynomials
$$
 z^j(3u_1-zu_2),\qquad z^j(3u_2-zu_3),\qquad 0\le j\le2 .
$$
Indeed these are the two equalities between each consecutive pair of columns of $HBK^{-1}$. The two parenthesized forms, homogenized to degree three, have no common projective zero by (1) with $c=3$. Thus the six polynomials span. A dependence would give a relation between coprime binary cubics with quadratic multipliers, impossible by divisibility. Therefore $B=0$ and property 2 holds.

For property 3, varying a $2\times3$ block of either weight gives a $3\times4$ block $J$ of the corresponding variation of $P$ or $Q$. Writing each row as the polynomial of its four entries in increasing degree, the three rows are
$$
 (f,\ g+zf,\ zg)^{\mathsf T}
$$
for arbitrary polynomials $f,g$ of degree at most two. The space of such blocks has dimension six. Differentiating $GPG=Q$, the desired variation of $G_{0i}$ is obtained by an invertible linear map from the difference of the variations $J_Q-HJ_PK$. Invertibility follows by differentiating the positive square root equation or by conjugating the derivative to a Sylvester map with positive eigenvalues. We need these two six-dimensional spaces to intersect trivially.

Every block in the first space is killed on the left in polynomial notation by $n(z)=(z^2,-z,1)$. Multiplication on the right by $K$ substitutes $3z$ for $z$. Thus a common block would give
$$
 n(z)H(1,3z,0)^{\mathsf T} f(3z)+n(z)H(0,1,3z)^{\mathsf T} g(3z)=0 .
$$
The two cubic coefficients have no common projective zero. At such a zero $n(z)H$ would be proportional to $(9z^2,-3z,1)$, including the limiting interpretation at infinity. Taking adjoints would give (1) at $-\bar z$ with $c=1/3$. Coprimality forces $f=g=0$ as above. This proves property 3.

## 3. Coupling the scalar parameters

Choose block weights satisfying all three properties. At this point $X\in\mathcal T$ solves $XG=GX^*$ only if it is a real scalar on each diagonal block, with all off-diagonal blocks zero. We next make the scalar values agree.

For each $i$ choose $A_i,B_i\in\mathcal T_{34}$ such that
$$
 K_i A_i^*B_i-B_i^*A_iK_i
 \ \notin\ \{Y K_i-K_i Y^*:Y\in\mathcal T_{44}\} .
 \tag{2}
$$
Indeed the right side has real dimension at most $2\cdot7-1=13$ since the identity lies in the kernel, while skew-Hermitian matrices of size four have dimension sixteen. Products $A^*B$ span $M_4(\mathbb C)$ over the reals. To see this, take $A$ supported at its upper right corner and vary the top row of $B$ arbitrarily, giving all matrices supported on row four. The lower left corner likewise gives row one. Moving one diagonal inward from either corner gives rows three and two after subtracting the already available rows. Left multiplication by $K_i$ is invertible and taking the skew part is onto. This proves the choice.

Use property 3 to perturb the weights along a line of real parameter $t$ with derivative
$$
 \dot G_{0i}=D_i=A_i K_i-HB_i
$$
and only the adjoint derivatives elsewhere. Suppose normalized nonscalar solutions still exist for $t\ne0$ approaching zero. Subtract a real scalar so each solution $X(t)$ is orthogonal to the identity under the real Frobenius pairing, normalize, and take a convergent subsequence. Its limit is block diagonal with real scalars $\lambda_0,\ldots,\lambda_m$.

Divide the off-diagonal equations by $t$. By the injectivity in property 2, the pair
$$
 (X_{0i}(t)/t,\ X_{i0}(t)^*/t)
 \longrightarrow
 (\lambda_i-\lambda_0)(A_i,B_i).
$$
Indeed its image under $(A,B)\mapsto AK_i-HB$ tends to $(\lambda_i-\lambda_0)D_i$ by moving the terms involving $G(t)-G$ to the other side. Other off-diagonal pairs divided by $t$ converge to zero. Similarly, on each diagonal block, subtracting the closest real scalar and dividing by $t$ gives a matrix tending to zero by property 1, since the corresponding diagonal derivative of $G$ is zero. All these inverse bounds hold in finite dimensions on complements of the kernels.

Finally in block $ii$ for $i>0$ the diagonal contribution to $X(t)G(t)-G(t)X(t)^*$ lies in the space on the right of (2) up to $o(t^2)$. Indeed the real scalar part cancels identically and the remaining $o(t)$ factor multiplying $G_{ii}(t)-K_i$ contributes $o(t^2)$. After division by $t^2$ the only other surviving contribution tends to
$$
 (\lambda_i-\lambda_0)(B_i^* D_i-D_i^* B_i)
 =
 (\lambda_i-\lambda_0)(B_i^* A_i K_i-K_i A_i^* B_i).
$$
This must belong to the same closed real subspace. By (2) every $\lambda_i=\lambda_0$. The normalized limit is therefore scalar and orthogonal to the identity, a contradiction. This proves the lower bound. $\square$
