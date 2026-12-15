# Two copies attain the dimension bound

Let $h(d,2)$ be the least number of simultaneous input directions needed to recover the full operator norm distance to $\{T\otimes I_2:T\in M_d(\mathbb C)\}$, allowing a different $T$ on each tested subspace.

**Theorem.** For every positive integer $d$,
$$
 h(d,2)=\lfloor\sqrt{2d^2+1}\rfloor .
$$

We use two ingredients proved separately. The two-dimensional Toeplitz example supplies a metric in size three with only scalar solutions and records its first two derivatives. The coupled-chain construction gives $h(d,2)\ge d+\lfloor d/3\rfloor$ for $d\ge3$. We extend the Toeplitz example by coupling arbitrarily many chains of lengths three and four. The main issue is that two chains of length three have an unavoidable joint kernel before coupling.

Put $r=\lfloor\sqrt{2d^2+1}\rfloor$. The upper bound follows by trace duality as before. The extremal ranks in the nuclear unit ball with zero partial trace give the threshold, and a rank $s$ extreme witness needs $s^2-1\le2d^2$ because the trace-free Hermitian perturbations of its positive middle factor must be detected by the partial trace. The case $d=1$ is immediate and $d=2$ is the two-dimensional example. If $3r\le4d$, the coupled-chain lower bound suffices. Otherwise set
$$
 m=3r-4d,\qquad l=3d-2r.
$$
Then $m,l$ are positive for $d\ge3$ and
$$
 d=2m+3l,\qquad r=3m+4l,\qquad m^2-2l^2=r^2-2d^2\le1.
$$
Here $r<3d/2$ follows by squaring for $d\ge3$.

## 1. Toeplitz reduction

Take $m$ short blocks of input size three and $l$ long blocks of input size four. Their output sizes are two and three respectively. Write $R_1,R_2: \mathbb C^r\to\mathbb C^d$ for simultaneous deletion of the last and first coordinate in every block, respectively. Then $R_1 X R_1^*=R_2 X R_2^*$ says precisely that every rectangular block of $X$ is Toeplitz, meaning constant along its diagonals. Call this space $\mathcal T$, writing $\mathcal T_{ab}$ for a single rectangular Toeplitz space of size $a\times b$.

Choose positive definite $d\times d$ weights $P_0,Q_0$ and put
$$
 P=\sum_{i=1}^2R_i^*P_0R_i,\qquad Q=\sum_{i=1}^2R_i^*Q_0R_i,\qquad
 G=P^{-1/2}(P^{1/2}QP^{1/2})^{1/2}P^{-1/2}.
$$
Thus $GPG=Q$ and $G>0$. We seek weights for which $X\in\mathcal T$ and $XG=GX^*$ force $X$ to be a real scalar.

Indeed put $M=G^{1/2}PG^{1/2}$ and take isometries with components
$$
 U_i=P_0^{1/2}R_i G^{1/2} M^{-1/2},\qquad
 V_i=(-1)^{i-1}Q_0^{1/2}R_i G^{-1/2} M^{-1/2}.
$$
By substituting $X=G^{1/2}M^{-1/2} Z M^{-1/2}G^{-1/2}$, the condition on $\mathcal T$ says that the Hermitian kernel of $Z\mapsto\operatorname{Tr}_2(UZV^*)$ is the line through $M$. Then $UMV^*/\operatorname{tr}M$ is an extreme rank $r$ witness. Every midpoint decomposition must saturate pairing with $UV^*$ on both summands, forcing positive semidefinite middle factors of trace one. Tests of dimension less than $r$ allow only dual witnesses of lower rank, by restriction and extension by zero. Their compact convex hull omits this extreme point, so separation gives the lower bound.

## 2. Choosing the two local metrics

Start with block diagonal weights identical across short blocks and identical across long blocks. Write $H$ and $K$ for their metric blocks of size three and four. For size four define the real subspace
$$
 \mathcal N_K=\{C=C^*: \operatorname{tr}(CYK)=0\text{ for all }Y\in\mathcal T_{44}\}.
$$
We require the following properties.

1. In each diagonal block the Toeplitz solutions of $XG=GX^*$ are real scalars. In particular $\dim_{\mathbb R}\mathcal N_K=3$, since the image of $Y\mapsto YK-KY^*$ has dimension $2\cdot7-1=13$ in skew-Hermitian dimension sixteen, and its annihilator under trace against Hermitian matrices is $\mathcal N_K$.
2. The complex-linear map $(A,B)\mapsto AK-HB$ on two copies of $\mathcal T_{34}$ is invertible onto $M_{3,4}(\mathbb C)$. Its domain and target both have dimension twelve.
3. By varying the weight blocks from short to long we may prescribe the corresponding metric derivatives arbitrarily and independently.
4. For a real basis $C_1,C_2,C_3$ of $\mathcal N_K$, the map from Hermitian variations of the two local long weights to $(\operatorname{tr}(C_j\dot K))_{j=1}^3$ is onto $\mathbb R^3$. Consequently variations of the full long-to-long weight matrices permit arbitrary projected Hermitian variations across the $l$ long blocks, by tensoring local weight variations with arbitrary Hermitian $l\times l$ matrices.
5. There are $A_1,A_2\in\mathcal T_{34}$ such that
$$
 B\longmapsto\big(\operatorname{tr}(C_j K A_a^* B)\big)_{j=1,2,3,\ a=1,2}
$$
is an isomorphism from $\mathcal T_{34}$ to $\mathbb C^6$.

We prove these by separate examples. The metric depends real analytically on the positive definite weights, by the analytic positive square root. The first three rank conditions are open dense once realized, by a nonvanishing minor on a connected open parameter set. For conditions 4 and 5 we only need one open neighborhood where both hold along with the long part of condition 1. There the kernel basis can be chosen continuously by a nonzero rank minor. We can then impose the open dense conditions from the short block and conditions 2 and 3.

### The long block

Take $K=\operatorname{diag}(1,2,4,7)$ from diagonal weight lists $(1,3,1)$ and $(1,15,49)$. Differentiating $KPK=Q$ at this point gives
$$
 (K_{ii}P_{ii}+K_{jj}P_{jj})\dot K_{ij}
 =\dot Q_{ij}-K_{ii}K_{jj}\dot P_{ij}.
$$
One may therefore prescribe $\dot K_{24}=\dot K_{42}=1$ and all other entries zero by varying entries $(1,3),(3,1)$ of both weights. Indeed these contribute equally to positions $(1,3)$ and $(2,4)$ before multiplication by the metric entries, and $K_{11}K_{33}\ne K_{22}K_{44}$.

At the initial diagonal metric the Toeplitz solutions of $XK=KX^*$ have real diagonal and vanish off the diagonal except possibly at the two opposite corners. This follows by comparing the ratios of diagonal entries of $K$ along each diagonal of $X$. Thus $Y\mapsto YK-KY^*$ has rank eleven. Its derivative on the two real corner directions has image supported at $(1,2)$ and its reverse, with $(1,2)$ entry $X_{14}$. These directions are independent modulo the initial image. Indeed if $YK-KY^*$ vanishes at $(2,3),(3,4)$ then both first off-diagonals of $Y$ vanish, since $4/2\ne7/4$.

Consequently the perturbed image has dimension thirteen and tends to the sum of the initial image and those two directions. This follows by continuing eleven independent image vectors and adding the images of the two corner directions divided by the perturbation parameter. The dimension cannot exceed thirteen since the identity is always in the kernel. Thus property 1 holds for the perturbed $K$. The limiting $\mathcal N_K$ consists of the diagonal Hermitian $C$ with $\operatorname{tr}(CK)=0$ at the initial metric. Indeed these three dimensions annihilate the full thirteen-dimensional limiting image.

At the diagonal point all four diagonal entries of $\dot K$ may be specified arbitrarily. The diagonal variations of $Q$ span the hyperplane orthogonal to $(1,-1,1,-1)$ by adjacent addition. Those of $K\dot P K$ span a different hyperplane because the squares of the diagonal entries vary. The derivative formula now gives the assertion, proving property 4 at the limit.

For property 5, number the diagonals of a $3\times4$ matrix by column minus row. Use $A_1$ equal to one on diagonals $-2,-1,0$ and zero elsewhere, and $A_2$ equal to one on diagonals $1,2,3$ and zero elsewhere. At the limit the diagonal lists of $C_j K$ span the traceless real diagonal matrices. Thus vanishing of all six pairings means that for either $A_a$ the four diagonal entries of $A_a^*B$ are constant. Writing $b_t$ for the value on diagonal $t$ of $B$, the difference of consecutive entries at columns $j+1,j$ for $A_1$ is $-b_{j-3}$ and for $A_2$ is $b_j$, for $j=1,2,3$. All $b_t$ vanish. Both properties 4 and 5 persist under small perturbation by continuity of rank minors using the limiting subspace.

### The short block and the mixed derivatives

For the block of size three use the weights from the two-dimensional Toeplitz example,
$$
 \begin{pmatrix}5&\epsilon p\\\epsilon\bar p&3\end{pmatrix},\qquad
 \begin{pmatrix}5&\epsilon q\\\epsilon\bar q&27\end{pmatrix},
 \quad p=(21-25\mathrm i)/4,\quad q=21+2p.
$$
That proof gives property 1 for sufficiently small nonzero real $\epsilon$. It also gives
$$
 H(0)=\operatorname{diag}(1,2,3),\quad H_{12}=\epsilon+O(\epsilon^2),\quad
 H_{23}=\mathrm i\epsilon+O(\epsilon^2),\quad
 H_{13}=\epsilon^2 w+O(\epsilon^3),\quad w=-11/7+11\mathrm i/28 .
$$
The diagonal changes only to second order.

Take $K=\operatorname{diag}(1,3,9,27)$ from diagonal weight lists $(9,10,1)$ and $(9,162,729)$. For $c=3$ and $c=1/3$ there is no projective $z$ with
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
for arbitrary polynomials $f,g$ of degree at most two. The space of such blocks has dimension six. Differentiating $GPG=Q$, the desired variation of the corresponding short-to-long block of $G$ is obtained by an invertible linear map from the difference of the variations $J_Q-HJ_PK$. Invertibility follows by differentiating the positive square root equation or by conjugating the derivative to a Sylvester map with positive eigenvalues. We need these two six-dimensional spaces to intersect trivially.

Every block in the first space is killed on the left in polynomial notation by $n(z)=(z^2,-z,1)$. Multiplication on the right by $K$ substitutes $3z$ for $z$. Thus a common block would give
$$
 n(z)H(1,3z,0)^{\mathsf T} f(3z)+n(z)H(0,1,3z)^{\mathsf T} g(3z)=0 .
$$
The two cubic coefficients have no common projective zero. At such a zero $n(z)H$ would be proportional to $(9z^2,-3z,1)$, including the limiting interpretation at infinity. Taking adjoints would give (1) at $-\bar z$ with $c=1/3$. Coprimality forces $f=g=0$ as above. This proves property 3.

## 3. A pair of auxiliary Hermitian measurements

Write $\operatorname{Im}B=(B-B^*)/(2\mathrm i)$ for square matrices. We need $m\times l$ matrices $W_1,W_2$ and $V_{aj}$ for $a=1,2$ and $j=1,2,3$, and Hermitian $l\times l$ matrices $Z_j$. For a Hermitian $m\times m$ matrix $S$ put
$$
 \Phi_j(S)=\sum_{a=1}^2 W_a^* S V_{aj}.
$$
We claim they can be chosen so that the equations on Hermitian $S,T$ of sizes $m,l$,
$$
 [T,Z_j]+ T\Phi_j(I)^*-\Phi_j(I)T+\Phi_j(S)-\Phi_j(S)^*=0
 \qquad (j=1,2,3), \tag{2}
$$
force $S,T$ to be the same real scalar times their respective identities. Here $[T,Z]=TZ-ZT$.

If $l>m$, set $W_1=[I_m\ 0]$, $W_2=0$, $\Phi_1(S)=\mathrm i W_1^* S W_1$ and $\Phi_2=\Phi_3=0$. Take $Z_1=0$, $Z_2$ diagonal with distinct entries, and $Z_3$ the all-ones matrix. Commuting with the last two forces $T$ scalar, and the first equation gives the assertion.

Suppose $l\le m$. Stack $W_1,W_2$ into one isometry $W: \mathbb C^l\to\mathbb C^{2m}$. Take $Z_1=0$ and $\Phi_1(S)=\mathrm i W^*(I_2\otimes S)W$. It is enough to choose two matrices $V$ of size $2m\times l$ subject to $\operatorname{Im}(W^*V)=0$ such that the two observations
$$
 S\longmapsto\operatorname{Im}\big(W^*(I_2\otimes S)V\big)
$$
have only scalars in their joint Hermitian kernel. Indeed take the two observations before applying $\operatorname{Im}$ as $\Phi_2,\Phi_3$. Their values at $I$ are Hermitian, so in (2) choose $Z_j=-\Phi_j(I)$ for $j=2,3$ to cancel the resulting commutators. The first equation determines $T=W^*(I_2\otimes S)W$.

To see existence, the case $m=1$ is immediate. For $m>1$ normalize any nonscalar $S$ to trace zero and Frobenius norm one. Let $q_i$ be its eigenvalue multiplicities. Write $D=I_2\otimes S$ and let $h_i$ be the complex dimension of the intersection of $\operatorname{im}W$ with the $2q_i$-dimensional corresponding eigenspace of $D$. All parameter dimensions in the following count are real. We use the usual dimension bounds for semialgebraic sets, namely that projection does not increase dimension, and a bound on the dimensions of the base and of every fiber gives their sum as a bound for the total dimension.

For fixed $W,S$, the equation $\operatorname{Im}(W^*D V)=0$ on $V$ subject to $\operatorname{Im}(W^* V)=0$ has codimension at least $l^2-\sum h_i^2$. Indeed a Hermitian annihilator $Y$ of its image must satisfy
$$
 DWY=W Y'
$$
for some Hermitian $Y'$, by trace pairing with $V$ and the adjoint of the side condition. Hence $Y'=(W^*DW)Y$ is Hermitian, so $Y$ commutes with $W^*DW$. It follows that $DWY=WY(W^*DW)$ and $\operatorname{im}(WY)$ is invariant under $D$. Thus the range of $Y$ is supported on the preimages of the intersections above. Since it commutes with the compression it is block diagonal there, giving the stated bound.

For fixed $S$, the codimension of the indicated stratum of $W$ is at least
$$
 2\sum_i h_i(2m-l-2q_i+h_i).
$$
Indeed choose the intersections inside the eigenspaces using $2\sum_i h_i(2q_i-h_i)$ real parameters. An $l$-plane containing their direct sum costs $2(l-\sum_i h_i)(2m-l)$ further parameters by Grassmannian charts. Compare with $2l(2m-l)$ for an arbitrary $l$-plane. The frame basis contributes the same dimension on either side.

Adding the two observations, the codimension in all parameters at this $S$ is at least
$$
 2l^2+2\sum_i h_i\big(2(m-q_i)-l\big).
$$
The side constraints on the two $V$ have constant rank since $W$ is an isometry. If all terms in the sum are nonnegative, the bound exceeds $m^2-2$ because $m^2\le2l^2+1$. Otherwise only one term can be negative since $l\le m$. Put $u=m-q_i$ at this index. Since $h_i\le l$, the bound is at least $4lu$. Such normalized $S$ depend on at most $2u(m-u)+u^2$ real parameters, by choosing the exceptional eigenspace and the Hermitian restriction to its complement, with the trace fixing the exceptional eigenvalue. This is strictly less than $4lu$ since $m<2l$ and $u>0$. Thus in every stratum the incidence has dimension smaller than that of the parameter space even after varying $S$. Projection and the finite union over all multiplicities prove the claim.

## 4. Realizing the auxiliary measurements by coupling

In formulas involving both groups of blocks, abbreviate $I_m\otimes H$ and $I_l\otimes K$ to $H,K$, and $S\otimes I_3,T\otimes I_4$ to $S,T$ when multiplied by block matrices. On any long-to-long matrix $Y$, let $\Pi_j(Y)$ have entries $\operatorname{tr}(C_jY_{uv})$. These projections commute with adjoints and with left and right multiplication by matrices acting on the block indices.

Take $W_a,V_{aj},Z_j$ as in Section 3. Define the rectangular array $A=\sum_{a=1}^2 W_a\otimes A_a$ using the two Toeplitz blocks of property 5. Choose another rectangular array $B$ of Toeplitz blocks so that, for every $u,v$,
$$
 \operatorname{tr}(C_j K A_a^* B_{uv})=(V_{aj})_{uv}
$$
with $K$ here the single long block. Property 5 allows all six entries to be prescribed independently per block. Consequently
$$
 \Pi_j(KA^* S B)=\Phi_j(S).
$$

Vary the positive weights smoothly in a real parameter $t$ so that the resulting metric has expansion
$$
 G(t)=
 \begin{pmatrix}H&0\\0&K\end{pmatrix}
 +t\begin{pmatrix}0&D\\D^*&0\end{pmatrix}
 +t^2\begin{pmatrix}*&*\\ *&E\end{pmatrix}+o(t^2),
 \qquad D=AK-HB,
$$
where $\Pi_j(E-B^*HB)=Z_j$ for all three indices. Property 3 prescribes the first-order term. After fixing that term, adding arbitrary second-order variations of the long weights changes the second-order coefficient by the first derivative on those variations. Property 4 gives exactly the required freedom. Small perturbations preserve positivity.

## 5. The second-order obstruction

Suppose there are nonscalar solutions $X(t)\in\mathcal T$ of $X(t)G(t)=G(t)X(t)^*$ for arbitrarily small nonzero $t$. Subtract real scalars to make them orthogonal to the identity in the real Frobenius pairing, normalize to Frobenius norm one, and pass to a convergent subsequence. Its limit is of the form
$$
 X(0)=\begin{pmatrix} S&0\\0&T\end{pmatrix}
$$
with Hermitian $S,T$ on the block indices. Indeed property 2 forces the mixed blocks to vanish. Within each group, if $YF=FZ^*$ for two Toeplitz blocks and the common metric block $F$, then $(Y+Z)/2$ and $(Y-Z)/(2\mathrm i)$ satisfy the single-block equation. Property 1 gives scalar entries related by conjugation.

Write $X_{12},X_{21},X_{22}$ for the upper right, lower left and lower right blocks of $X(t)$ in this grouping. The mixed equation divided by $t$ gives
$$
 \frac{X_{12}}t\longrightarrow AT-SA,\qquad
 \frac{X_{21}^*}t\longrightarrow BT-SB .
$$
Indeed the image of the pair on the left under $(Y,Z)\mapsto YK-HZ$ tends to $DT-SD$, which is the image of the displayed limit by commutation within each group. Apply the bounded inverse from property 2. Likewise
$$
 X_{22}=T_t+o(t)
$$
for some Hermitian matrices $T_t$ acting on the long block indices and tending to $T$. The first-order change in the lower right equation is zero, since the first variation of $G$ has only mixed blocks and the limit of $X(t)$ is block diagonal. Apply the bounded inverse of $Y\mapsto YK-KY^*$ on a complement of its kernel.

Project the lower right equation by $\Pi_j$. The entire term $X_{22}K-KX_{22}^*$ vanishes under this projection by the definition of $\mathcal N_K$. Dividing by $t^2$ and taking limits gives
$$
 0=\Pi_j\big([T,E]+(T B^*-B^* S)D-D^*(BT-SB)\big).
$$
Substituting $D=AK-HB$ and using $SH=HS$ gives
$$
 0=\Pi_j\big([T,E-B^*HB]+T B^* A K-K A^* B T
                  +K A^* S B-B^* S A K\big).
$$
These are precisely the equations (2). Thus $S,T$ are the same scalar. This contradicts a norm-one limit orthogonal to the identity. All sufficiently small nonzero perturbations therefore attain the upper bound. $\square$
