# A sharp operator inequality for a cyclic pair of tests at every multiplicity

Write $s=s_*$ for the real algebraic parameter in [the phase optimum](../TernaryPhaseOptimum/Root.md). Thus $5/12<s<1/2$ and the six-dimensional phase family has minimum generalized visibility $1/(1+s)$. We prove that the same constant controls a larger class of dual tests. Matrix size is unrestricted and the third tests can mix the spectral spaces of the first two.

## 1. Statement

For a finite-dimensional complex space $K$, a unitary $W$ on $K$, $x,y\ge0$ and $\omega=\exp(2\pi\mathrm i/3)$, use block columns into $K^3$:
$$
 f_a=(\sqrt x I,\sqrt y\,\omega^a I,\sqrt y\,\omega^{-a}I)^{\mathsf T},
 \qquad
 g_b=(\sqrt x I,\sqrt y\,\omega^b W,\sqrt y\,\omega^{-b} W)^{\mathsf T}.
$$
Indices run modulo three. Take arbitrary positive matrices of the form
$T_c=\operatorname{diag}(T_{c0},T_{c,12})$ satisfying
$$
 f_a f_a^*+g_b g_b^*+T_c\le I\qquad\text{for all }a,b,c .\tag{1}
$$
The blocks are on $K$ and $K\oplus K$, so mixing the last two coordinates is allowed. No commutation with $W$ or between the $T_c$ is required.

**Theorem.** For any linear map $S:K^3\to H$ and any three ternary POVMs $(P_a),(Q_b),(R_c)$ on a finite-dimensional complex space $H$,
$$
 \sum_a\operatorname{Tr}(P_a S f_a f_a^* S^*)+
 \sum_b\operatorname{Tr}(Q_b S g_b g_b^* S^*)+
 \sum_c\operatorname{Tr}(R_c S T_c S^*)
 \ \le\ (1+s)\operatorname{Tr}(SS^*). \tag{2}
$$
The coefficient is best possible, already for $\dim K=2$. The estimate also holds for any finite number of third outcomes. Section 5 removes the block restriction entirely for a range of parameters including the optimizing phase.

The relation to the unrestricted question is the [visibility dual](../PhysicalTernary/Symmetry.md). The left side is the dual score with total bound $SS^*$. In that dual one may use arbitrary positive tests subject to (1) in place of the first two column families and arbitrary positive $T_c$. Here the input measurements are free, while the **tests** are restricted. This is not a reduction of arbitrary tests to this form.

## 2. Bounds on the third setting

We may assume strict feasibility by scaling $x,y,T_c$ down together and passing to the limit. Put
$$
 B=[f_a\ g_b],\quad \delta=1-x-2y,\quad
 Z=(W+W^*)/2,\quad V=-x Z,\quad m=\omega^{b-a}+\omega^{a-b}\in\{2,-1\}.
$$
Scalars in operator expressions stand for scalar identities. The diagonal of $I-B^*B$ is $\delta$ and the upper off-diagonal is $-F$ with $F=x+myW$. Hence
$$
 D_m=\delta^2-x^2-m^2y^2+2myV>0 .
$$
In particular $\delta>|x-2y|$ by the case $m=2$, so $t=1-2x>0$ and $y<1/4$ (take $K$ nonzero).

Even an arbitrary positive $T_c$ in (1) satisfies
$$
 T_c^{1/2}(I-BB^*)^{-1}T_c^{1/2}\le I
$$
by the contraction criterion after conjugation by $(I-BB^*)^{-1/2}$. Average the middle factor over all $a,b$ at fixed $m$ **before** inverting it. If the resulting middle factor is $G$, this gives $T_c\le G^{-1}$ by applying the contraction criterion to $G^{1/2}T_c^{1/2}$. In fact
$$
 (I-BB^*)^{-1}=I+B D_m^{-1}
 \begin{pmatrix}\delta& F\\ F^*&\delta\end{pmatrix}B^*
$$
where $D_m^{-1}$ acts on both summands. Simultaneously shifting $a,b$ conjugates the inverse by $\operatorname{diag}(I,\omega I,\omega^{-1}I)$, so averaging kills all off-diagonal blocks. The products $f_{aj}^*g_{bj}$ of the column entries average to $x$ for $j=0$ and $myW/2$ for $j=1,2$. All these entries are functions of $W$. We obtain
$$
 T_c\le \operatorname{diag}(C_m,d_m,d_m),\tag{3}
$$
where
$$
 C_m=\frac{D_m}{D_m+2x(\delta+x+myZ)},\qquad
 d_m=\frac{D_m}{D_m+2y(\delta+m(xZ+my)/2)}.
$$
These fractions are in the commutative algebra of $W$, and all denominators are positive. If $y=0$ then $C_m=t$, $d_m=1$ and summing the POVMs proves (2) even with coefficient one. Suppose $y>0$.

With $N=(1-y)(1-3y)$, $a_0=1-2y$ and $L=t(1-y)-y$, expansion gives
$$
 C_{-1}=1-\frac{2(xa_0+yV)}N,\qquad
 2-d_{-1}=\frac{t-3y^2}{L-yV},\qquad
 2-d_2=\frac{t}{L+2yV}.
$$
Indeed $D_m=2(L+myV)-t+(4-m^2)y^2$ and the denominator of $d_m$ is $L+myV$. Thus $t>3y^2$ since $d_{-1}\le I$.

## 3. A block comparison without commutation

Use the block restriction from Section 1. In the following comparison we work on $K\oplus K$, amplifying $W$ and all its functions by two identical copies. Then $T_{c,12}\le d_m$ for both $m$, and we claim
$$
 \begin{pmatrix}
 M&-\sqrt{8xy}\,I\\
 -\sqrt{8xy}\,I&(1+s-4y)I-T_{c,12}
 \end{pmatrix}\ge0,\qquad
 M=1+s-2x-C_{-1}=s+\frac{2y}N[(2-3y)x+V]\ge s .\tag{4}
$$
Set $U=(2I-T_{c,12})^{-1}$. Inversion reverses order, so
$$
 U\ge I/2,\qquad tU\le L+2yV,\qquad (t-3y^2)U\le L-yV .
$$
Adding the second bound to twice the third, and separately using $V\le xI$, gives
$$
 U\le u_b I,\qquad u_b=\min\{a_0,L/(t-2y^2)\}.
$$
Also the second bound gives $M\ge\ell(U)$ for
$$
 \ell(u)=s+\frac{3y(1-y)+t(u-1-y+3y^2)}N .
$$
For $1/2\le u\le a_0$,
$$
 H(u)=s+1/u-1-4y\ge s-\frac{2y(1-4y)}{1-2y}\ge s-(3-2\sqrt2)>0
$$
by $2a_0+1/a_0\ge2\sqrt2$. The lower diagonal in (4) is $H(U)$. Thus the Schur complement asks for $M\ge g(U)$ where
$$
 g(u)=\frac{4y(1-t)}{H(u)}=\frac{4y(1-t)u}{1-(1+4y-s)u}.
$$
This function is increasing and convex in the weak sense. If $g(u_b)\le s$ we are done. Otherwise we will show that $\ell$ majorizes $g$ at both endpoints of $[1/2,u_b]$. Convexity then gives $\ell(U)\ge g(U)$ by single-operator functional calculus. In particular we never take a pointwise maximum of two noncommuting lower bounds.

**Upper endpoint.** Set $r=1/u_b$, so $1/a_0\le r\le2$. Then
$$
 t\ge T=\frac{ry-2y^2}{r(1-y)-1}.
$$
At fixed $y,r$ the expression $H(u_b)\ell(u_b)-4y(1-t)$ is affine in $t$. At $T$ it is the determinant of $(1+s)I-M_*$ of [phase elimination, Sections 1 and 4](../TernaryPhaseOptimum/Phase.md), hence nonnegative by the definition of $s$ and continuity at the boundaries. At $t_0=2yr/(r-1)\le1$ we have $\ell(u_b)\ge s$ and
$$
 sH(u_b)-4y(1-t_0)>0
$$
by the quadratic comparison of [Section 3 there](../TernaryPhaseOptimum/Phase.md). Since $g(u_b)>s$, necessarily $t<t_0$. Affine interpolation proves the assertion.

**Lower endpoint.** The same case assumption gives
$$
 4y(1-t)>sH(u_b)\ge (5/12)(5/12-3+2\sqrt2)>1/10.
$$
Expanding gives
$$
 \begin{aligned}
 N(\ell(1/2)-g(1/2))&=sN-(1-4y)/2+4y(1-t)J,\\
 J&=\frac{1/2+y-3y^2}{4y}-\frac{N}{1+s-4y}.
 \end{aligned}
$$
For $1/6\le y\le1/4$ the first two terms together are at least $-1/12+y/3+5y^2/4>0$. The first fraction of $J$ decreases to $9/16$, and $N\le(9/16)(17/12-4y)$ by convexity and the endpoint values, so $J\ge0$.

For $0<y\le1/6$ we have $N\le1-48y/17$, hence $J\ge1/(8y)+1/4-3y/4-12/17>0$. It suffices that
$$
 -1/12+y/3+5y^2/4+\tfrac1{10}\left(\frac1{8y}+\frac14-\frac{3y}4-\frac{12}{17}\right)>0.
$$
This follows from $5y^2/4\ge y/4-1/80$ and $1/(80y)+61y/120\ge2\sqrt{61/9600}>3/20$. This proves (4).

## 4. Assembly and sharpness

Since $M\ge sI>0$, taking the other Schur complement in (4) yields
$$
 T_{c,12}\le D'\oplus D',\qquad D'=(1+s-4y)I-8xy M^{-1}
$$
with $M$ now back on a single copy of $K$. Consequently (4) holds on $K\oplus K$ as a two-by-two block inequality with lower diagonal $(1+s-4y)I-D'$. We can assume $P,Q,R$ projective by a common dilation with $S$ composed with the embedding. Indeed, use a separate auxiliary summand for each dilation and extend each measurement arbitrarily on the unused summands. Write $S=[S_0\ S_1\ S_2]$. For $i=P,Q$ put $J_i=\sum_a\omega^a i_a$, $W_P=I$, $W_Q=W$ and $\epsilon_1=1,\epsilon_2=-1$. Each $J_i$ is unitary. The score for setting $i$ equals
$$
 \left\|\sqrt x S_0+\sqrt y\sum_{j=1,2}J_i^{\epsilon_j}S_j W_i\right\|_{\rm HS}^2
 \le\frac12\sum_{j=1,2}
 \left\|\sqrt x S_0W_i^*+2\sqrt y J_i^{\epsilon_j} S_j\right\|_{\rm HS}^2
$$
by orthogonality of the outcome projections and convexity.

For fixed $i,j$ put $A=S_0W_i^*$ and $B'=J_i^{\epsilon_j}S_j$. Test this last block inequality on $(A^*u,\sqrt2 (B')^*u)$ for an orthonormal basis of the range of $J_i^{\epsilon_j} R_c J_i^{-\epsilon_j}$ and sum over that basis and $c$. As $C_{-1}$ commutes with $W_i$, rearranging gives
$$
 \begin{aligned}
 &2\|\sqrt x A+2\sqrt y B'\|_{\rm HS}^2+
 \operatorname{Tr}(S_0 C_{-1}S_0^*)+2\sum_c\operatorname{Tr}(R_c S_j D' S_j^*)\\
 &\hspace{2cm}\le(1+s)(\|S_0\|_{\rm HS}^2+2\|S_j\|_{\rm HS}^2).
 \end{aligned}
$$
Average the four inequalities. Since $\operatorname{diag}(C_{-1},D',D')\ge T_c$ for every $c$, the result implies (2).

Finally use the attaining parameters of [phase elimination](../TernaryPhaseOptimum/Phase.md) with $\theta=0$ in the [six-dimensional construction, Sections 2 to 4](../PhysicalTernary/Symmetry.md). To see the inclusion explicitly, represent each quaternionic coordinate by a complex pair labeled $+,-$. Group the six coordinates as
$$
 ((0,+),(0,-)),\quad ((1,+),(2,-)),\quad ((2,+),(1,-)).
$$
The first two whitened columns in complex block form are exactly $f_a,g_b$ with $W=\operatorname{diag}(e^{\mathrm i\phi},e^{-\mathrm i\phi})$. The third whitened tests commute with the cyclic diagonal unitary, whose three eigenspaces are these groups. They are therefore block diagonal as required. Taking $S$ to be the positive diagonal square root giving the maximizing Rayleigh quotient there realizes equality. $\square$

## 5. Unrestricted third tests on one side of the phase tie

Take a finite orthogonal sum of first and second column families, allowing **different** parameters $x,y,W$ on each summand. Require strict pair feasibility $f_af_a^*+g_bg_b^*<I$ and on every summand require
$$
 V\ \ge\ \frac{y L}{t-2y^2} I .\tag{5}
$$
Now the third tests may be **any** positive matrices satisfying (1), even coupling the first coordinate to the other two and mixing all summands. The same sharp (2) holds.

Use (3) with $m=-1$ for the orthogonal sum. The right hand side is the direct sum of the bounds there, since both inversion and averaging preserve this structure. On each summand (5) is exactly $d_{-1}\le d_2$ for $y>0$, by comparing the formulas for $2-d_m$. For $y=0$ both equal one. Therefore we can replace every third test in the score by the same matrix
$$
 \bigoplus_{\rm summands}\operatorname{diag}(C_{-1},d_{-1},d_{-1}).
$$
On each summand this meets all the estimates used in (4) and the assembly argument, which need only the separate bounds by $C_{-1}$ and by both $d_m$. The replacement need not itself satisfy (1). The score splits as a sum with $S$ restricted to the corresponding domain summands. The squared Hilbert-Schmidt norms of these restrictions sum to the squared norm of $S$, proving the claim. At the attaining parameters in Section 4 we have $d_{-1}=d_2$, so equality is still possible.

More generally, for any common $0\le p\le1$, the same unrestricted third-test conclusion holds in place of (5) if at every joint eigenvalue on every summand,
$$
 \lambda_{\max}\begin{pmatrix}
 2x+C(p)&\sqrt{8xy}\\ \sqrt{8xy}&4y+d(p)
 \end{pmatrix}\le1+s ,
$$
where $1/C(p)=p/C_2+(1-p)/C_{-1}$ and $1/d(p)=p/d_2+(1-p)/d_{-1}$. Indeed combine the two inverse averages with weights $p,1-p$ before inversion. This bounds $T_c$ by the direct sum of the diagonal triples $C(p),d(p),d(p)$. The displayed scalar test gives (4) with these replacements by spectral decomposition. A common weight matters because the third tests need not preserve any spectral space. This sufficient condition makes no assertion about all other parameters or general first and second tests.

## 6. A physical class with exact infimum

Here are sufficient hypotheses entirely on the **input measurements**. Call a unitary or antiunitary a symmetry if it preserves the third POVM up to a permutation of its outcomes and preserves the first two measurements up to exchanging settings and permuting their labels. Include the action on the labels in each symmetry, so fixing a projection here means fixing its labeled outcome. Suppose $P,Q$ are ternary projective measurements on a nonzero finite-dimensional complex space. Let $R$ be a POVM with any finite number of outcomes. Assume the following.

* A unitary $D$ with $D^3=I$ advances both cyclic labels by one and fixes each $R_c$. Write $H_j$ for its eigenspace of eigenvalue $\omega^j$ and $\Pi_j$ for the projection onto it.
* A unitary involution $J$ is a symmetry inverting $D$ by conjugation, fixing $H_0$ pointwise and preserving $P_0,Q_0$ individually.
* Some symmetry exchanges $P_0,Q_0$ and preserves $H_0$ as a space.
* For the subgroup of symmetries preserving $P_0$ and $H_0$, the only invariant self-adjoint operators on $\operatorname{ran}P_0$ are real scalars. Invariance includes conjugation by antiunitaries.

Then the generalized visibility is at least $1/(1+s)$, with unrestricted parents. This is sharp over this class even for three outcomes at the third setting.

**Proof.** Let $V_P: \operatorname{ran}P_0\to H$ denote inclusion. The three translates of $P_0$ under $D$ sum to the identity, so $\Pi_j P_0\Pi_j=\Pi_j/3$. It follows that $\sqrt3\Pi_j V_P$ is onto and coisometric. Since $\dim H=3\operatorname{rank}P_0$ and each $\dim H_j\le\operatorname{rank}P_0$, all three maps are unitary onto $H_j$. The same holds for $Q$. In particular $J$ fixes $\operatorname{ran}P_0$ pointwise by injectivity of its projection to $H_0$, and likewise for $Q_0$. Identify $H_2$ with $H_1$ via $J$.

Average the [visibility dual](../PhysicalTernary/Symmetry.md) over the compact group of symmetries together with their label actions. Conjugation by an antiunitary preserves positivity, real trace pairings of Hermitian matrices and the real convex constraints. Denote the total bound by $Z$ and individual tests by $Y$. We may add a small positive scalar identity to $Z$, letting it tend to zero at the end and keeping the score divided by $\operatorname{Tr} Z$. Thus $Z$ is invertible and commutes with $D,J$. For the test $Y$ at $P_0$, replace it by
$$
 Y V_P (V_P^*Y V_P)^\dagger V_P^* Y ,
$$
where the dagger means inverse on the support and zero on the kernel. This is $Y^{1/2}$ times the projection onto $\operatorname{ran}(Y^{1/2}V_P)$ times $Y^{1/2}$. It only decreases $Y$ and preserves its compression to the input subspace. Apply this equivariantly to both projective settings. Whiten by $Z^{-1/2}$. The resulting test at $P_0$ is $F F^*$ for
$$
 F=Z^{-1/2}Y V_P\big((V_P^* Y V_P)^\dagger\big)^{1/2}.
$$
The column intertwines every symmetry preserving $P_0$ with its restriction to the domain. Hence $F^*F$ and $F^*\Pi_0 F$ are scalars by the last hypothesis. By $J$, the remaining two rows of $F$ coincide in the chosen identification, so their squared moduli are also scalar. The corresponding column at $Q_0$ has the same three squared moduli $x,y,y$ by the exchange symmetry and $J$.

Each row is thus a nonnegative scalar times a unitary, with arbitrary unitary choice for zero rows. By changing the basis on $H_0$ and using the same basis change on $H_1,H_2$, put the first column in the form $f_0$. A right unitary change of the second column makes its top row $\sqrt x I$, leaving two identical rows $\sqrt y W$. Translating by $D$ now gives exactly the columns in Section 1. Each whitened third test commutes with $D$, so (2) applies with $S=Z^{1/2}$ in these coordinates. This proves the lower bound by duality.

For sharpness take the [attaining quaternionic triple](../TernaryPhaseOptimum/Root.md). In its quaternionic coordinates use $D=\operatorname{diag}(1,\omega,\bar\omega)$, the swap $J$ of the last two coordinates and the exchange $\operatorname{diag}(\bar w\mathrm j,\mathrm j,\mathrm j)$ as in [the rotation argument](../TernaryPhaseOptimum/Rotation.md). The quaternionic structure gives an antiunitary squaring to $-I$ that preserves all projections and $H_0$. On the complex two-dimensional range of $P_0$ it forces every invariant self-adjoint operator to be scalar, since each eigenvector is taken to an orthogonal eigenvector of the same eigenvalue. All hypotheses hold. $\square$
