# The maximum dimension of smooth triple product sets in a Lie group

Let $G$ be a real Lie group of positive dimension $d$ with Lie algebra $\mathfrak g$. For $\lambda\in\mathfrak g^*$ put

$$
B_\lambda(u,v)=\lambda([u,v]),\qquad
2P=\max_\lambda\operatorname{rank}B_\lambda,\qquad
2K=\max_{\lambda\ne0}\operatorname{rank}(B_\lambda|_{\ker\lambda}).
$$

A triple of nonempty smooth submanifolds has the **triple product property** (TPP) if

$$
x_1y_1^{-1}x_2y_2^{-1}x_3y_3^{-1}=1,\qquad x_i,y_i\in M_i
\quad\Longrightarrow\quad x_i=y_i\quad(1\le i\le 3).
$$

**Theorem.** The maximum dimension sum $S=\sum_i\dim M_i$ of a TPP triple is

$$
S_{\max}=d+\max(0,K-1).
$$

For a nonabelian real reductive Lie algebra with Cartan dimension $r$, one has $K=P=(d-r)/2$. Consequently the Lie exponent of [Blasiak, Cohn, Grochow, Pratt and Umans, Definition 4.1 and §5](https://arxiv.org/pdf/2204.03826#page=9) is infinite for $r=1$ and equals

$$
\frac{3r}{r-1}\qquad(r\ge2).
$$

For example $\mathrm{SL}_n(\mathbb R)$ has Lie exponent $3(n-1)/(n-2)$ for every $n\ge3$. Thus within the nonabelian reductive class the exponents approach $3$ as the rank grows, and cannot approach $2$. For abelian Lie algebras the exponent is $3$. Outside the reductive class the formula allows values approaching $2$, as illustrated at the end.

These are dimension statements. They do not give a bound on the ordinary matrix multiplication exponent. For the additional role of separating functions see [Blasiak et al., *Finite matrix multiplication algorithms from infinite groups*, Theorem A](https://arxiv.org/pdf/2410.14905#page=4).

The proof has three parts. We construct patches by the Pfaff–Darboux theorem. For the upper bound we allow cyclically shared parameters so that passing to a smaller group preserves the problem. This gives a bound with $P$ in place of $K$. Finally we treat the only possible difference, $K=P-1$, using scaling of a covector.

## 1. Local attainment

The triple consisting of $G$ and two singleton identities attains $d$. For a nonzero $\lambda$ attaining $K$, let $\beta$ be its right-invariant one-form. We use right translation throughout, writing $g'g^{-1}$ for the right-translated velocity. The exterior derivative of $\beta$ in these coordinates is $B_\lambda$, since brackets of right-invariant fields have the opposite sign. Thus $d\beta$ on $\ker\beta$ has constant rank $2K$.

By the [Pfaff–Darboux theorem, as stated by Cavalcanti and Mărcuț, Theorem 5.3](https://research-portal.uu.nl/ws/portalfiles/portal/227766188/rnad280.pdf#page=7), take centered local coordinates $(u,v,z,w)$ at the identity with

$$
\beta=f(dz+u\cdot dv),\qquad u,v\in\mathbb R^K,\quad z\in\mathbb R,\quad
w\in\mathbb R^{d-1-2K},\quad f\ne0 .
$$

Split the $w$-space into three complementary subspaces $W_i$. Take the three patches

$$
(b,0,0,w_1),\qquad(0,b,0,w_2),\qquad
(b,b,-\|b\|^2/2,w_3),\qquad w_i\in W_i,
$$

with independent parameters. Each pulls $\beta$ back to zero and their dimension sum is $d+K-1$.

For any of these parametrizations $F$ put $A=\log(F(a+\xi)F(a)^{-1})$ in a local group logarithm. Then $\lambda(A)=O(\|\xi\|^3)$ uniformly near $a=0$. Indeed $\exp L(t)=F(a+t\xi)F(a)^{-1}$ has right velocity killed by $\lambda$. Its right velocity is $L'+[L,L']/2+O(\|L\|^2\|L'\|)$ by differentiation of the exponential. At zero the velocity and its derivative are $L'(0)$ and $L''(0)$, because $L(0)=0$. Hence the linear and quadratic terms vanish after applying $\lambda$, and uniformity follows by smoothness.

If no sufficiently small patches had the TPP, take nontrivial collisions with all six endpoints tending to the identity. Put $\rho^2=\sum_i\|\xi_i\|^2>0$ and pass to a subsequence for which the tuple $(\xi_i/\rho)_i$ converges to a unit vector. Then $A_i/\rho$ converge to tangent vectors $v_i$ given by the derivatives at zero, not all zero. By the Baker–Campbell–Hausdorff formula,

$$
0=\sum_i A_i+\tfrac12\sum_{i<j}[A_i,A_j]+O(\rho^3).
$$

At first order $\sum_i v_i=0$. The free components therefore vanish, and the paired components are $(-b,0),(0,-b),(b,b)$ for some $b\ne0$. Applying $\lambda$ and dividing by $\rho^2$, the individual terms vanish in the limit by the cubic estimate. The bracket terms give $B_\lambda(v_1,v_2)/2=f(0)\|b\|^2/2\ne0$, a contradiction.

## 2. A dimension bound with shared parameters

Let $B$ be a coordinate patch of dimension $h$, and let $X_i$ be coordinate patches of dimensions $n_i$. Take smooth functions $f_i:B\times X_i\to G$. Require the following implication for all choices of parameters, with $b_4=b_1$,

$$
\prod_{i=1}^3 f_i(b_i,x_i) f_i(b_{i+1},y_i)^{-1}=1
\quad\Longrightarrow\quad b_1=b_2=b_3,\qquad x_i=y_i\quad(1\le i\le 3).
\tag{1}
$$

The product is in increasing order. For $h=0$ this includes ordinary TPP patches. Define

$$
M=n_1+n_2+n_3+h-d.
$$

**Dimension lemma.** It is impossible to have both $M\ge P$ and $M+h>0$.

We prove this by descent in $d$, also allowing $d=0$. For a zero-dimensional group the functions are locally constant, so (1) forces every parameter dimension to vanish. Suppose the two inequalities hold and $d>0$.

### 2.1. Tangents and covectors

Work at a common base $b$ and one point $x_i$ in each patch. Write $V=\mathbb R^h$. Let $U_i\subseteq\mathfrak g\oplus V$ be the image of

$$
(\dot b,\dot x_i)\longmapsto \left((df_i)f_i^{-1},\dot b\right).
$$

We can assume these maps injective and the $U_i$ pairwise disjoint except at zero. Indeed the three cyclic pair maps $(b,x_i,x_{i+1})\mapsto f_i(b,x_i)^{-1}f_{i+1}(b,x_{i+1})$ are injective by (1), on taking the remaining quotient to be the identity. They are immersive on dense open sets by the constant rank theorem. Otherwise in an open set of deficient rank there would be a smaller open set of constant deficient rank, contradicting injectivity. Their differential kernels are given by equality of the two right velocities with the same base velocity. Intersect the three open dense conditions in the common product and shrink to product neighborhoods.

The sum $L=\sum_i U_i$ has codimension $c\ge1$. Indeed the differential of the product in (1) at equal bases and matched endpoints has image $\{u:(u,0)\in L\}$. The three base differences can be any vectors summing to zero, and the fiber differences are free. If $L$ were the full space, the identity fiber would locally have dimension $3h+2\sum n_i-d$, larger than the allowed $h+\sum n_i$ by $M+h>0$.

We work on an open set of constant codimension. In what follows we may shrink to nonempty open neighborhoods of constant rank for each of the finitely many smooth linear maps or differentials, successively choosing patches of maximal rank. Put $m=M+c$. Since the other pair lies in $L$ and has dimension $n_j+n_k+2h$, each $n_i\ge m$.

Form the incidence manifold $I$ of tuples $(b,x_1,x_2,x_3,\lambda,\theta)$ with $(\lambda,\theta)\in\mathfrak g^*\oplus V^*$ a nonzero covector annihilating $L$. This is a rank-$c$ vector bundle with its zero section removed. In particular $\lambda\ne0$ since each $U_i$ projects onto $V$. Let $\pi$ be projection to $(b,\lambda,\theta)$. Locally its image is a manifold $C$ and $\pi:I\to C$ a submersion by constant rank.

Let $T=T_{(b,\lambda,\theta)}C$, written in the order $(\dot\lambda,\dot\theta,\dot b)$. The vertical part $\dot b=0$ contains $L^\perp$ from varying the covector alone. Modulo $L^\perp$ it is the direct sum of the variations from varying one $x_i$ at a time while holding $b$ fixed. Indeed each such variation annihilates the other two $U_j$ and is determined modulo $L^\perp$ by its restriction to $U_i$. All fiber variations lift to $I$ by the bundle property. Denote the dimensions of the three images modulo $L^\perp$ by $t_i$, and put $t=\sum t_i$. Then

$$
\dim T=h+c+t,\qquad t_i\le n_i-m,\qquad
e_i=n_i-m-t_i\ge0,\quad e=\sum e_i .
$$

The inequality counts the dimension of $L$ modulo the other two planes. In particular

$$
d=2m+e+t+h+c.
\tag{2}
$$

### 2.2. Alternating forms and the smaller Lie algebra

Use the vector space $E=\mathfrak g\oplus V\oplus V^*$, paired with $(\dot\lambda,\dot\theta,\dot b)$ by $\dot\lambda(u)+\dot\theta(s)+q(\dot b)$ on $(u,s,q)\in E$. Define

$$
\Omega((u,s,q),(v,s',q'))= B_\lambda(u,v)+q(s')-q'(s).
$$

Write $2k=\operatorname{rank} B_\lambda$ and $R=\operatorname{rad} B_\lambda$. Then $\operatorname{rad}\Omega=R\oplus0\oplus0$, identified with $R$. Define

$$
J=T^\perp\subset E,\quad R_0=J\cap R,\quad
F_i=\{(u,s,q)\in J:(u,s)\in U_i\}.
$$

In particular $R_0$ consists of the $u\in R$ killed by every covector variation $\dot\lambda$ in $T$. Let $v$ denote the rank of restriction $T\to R^*$, $(\dot\lambda,\dot\theta,\dot b)\mapsto\dot\lambda|_R$, and put

$$
h_0=h+c+t-v,\qquad \ell=m-k\ge1.
$$

The last inequality uses $M\ge P\ge k$ and $c\ge1$. From (2),

$$
d'=\dim R_0=d-2k-v=2\ell+e+h_0,\qquad
\dim F_i=n_i+h-t_i=m+h+e_i.
\tag{3}
$$

For the second identity, the vertical part of $T$ imposes $t_i$ conditions on $U_i$. The remaining equations of $J$ determine $q$ uniquely because $T$ projects onto $V$.

Each $F_i$ is isotropic for $\Omega$. To check this, write $\alpha_i=(df_i)f_i^{-1}$ on $I$. The identity $\lambda(\alpha_i)+\theta(db)=0$ holds on $I$. Its exterior derivative on two variations with right velocities $u,u'$ and base velocities $s,s'$ is

$$
0=B_\lambda(u,u')+\dot\lambda(u')+\dot\theta(s')
-\dot\lambda'(u)-\dot\theta'(s).
\tag{4}
$$

Here $d\alpha_i$ evaluated on the two variations is $[u,u']$ by the right Maurer–Cartan identity. Any prescribed velocities in $U_i$ lift to $I$. If the two belong to $F_i$ after adding $q,q'$, the last four terms in (4) equal $-q'(s)+q(s')$, proving isotropy.

The space $R_0$ is a Lie subalgebra. First $R$ is the coadjoint stabilizer algebra of $\lambda$, hence closed under brackets by Jacobi. For $u,w\in R_0$ vary $\lambda$ along a curve in $C$ and extend $u,w$ smoothly in the corresponding radicals by constant rank. Differentiating $\lambda([u,w])=0$ gives $\dot\lambda([u,w])=0$, as the terms from varying $u,w$ vanish by the radical condition. This proves the assertion.

The maximum bracket-form rank $2P'$ of $R_0$ satisfies $P'\le P-k$. Extend a covector attaining $2P'$ to $\mu\in\mathfrak g^*$. Restrict $B_{\lambda+\epsilon\mu}$ to the sum of a complement of $R$ and a $2P'$-dimensional subspace of $R_0$ where $B_\mu$ is nondegenerate. Factoring $\epsilon$ from each row of the second summand in the determinant leaves, at zero, a block triangular matrix with nonsingular diagonal blocks. This proves the rank bound. Also $d'<d$, since scaling the covector gives $(\lambda,\theta,0)\in T$, so $R_0\subseteq\ker\lambda$.

Let $A_i$ denote the image of $F_i$ in the symplectic space $\overline E=E/R$ of dimension $2k+2h$. Write

$$
\dim A_i=k+h-\delta_i,\qquad
b_i'=\dim(F_i\cap R)=\ell+e_i+\delta_i,\qquad \delta=\sum_i\delta_i .
\tag{5}
$$

Isotropy makes every $\delta_i$ nonnegative.

### 2.3. Fixing three covectors

On $I$ define $\mu_i=\lambda\circ\operatorname{Ad}_{f_i}$ and $\mu=(\mu_1,\mu_2,\mu_3)$. Along a variation with right velocities $u_i$, the equation $d\mu_i=0$ means

$$
\dot\lambda+B_\lambda(u_i,-)=0.
\tag{6}
$$

We determine the tangent directions on a level of $\mu$. In $\overline E$ let $D$ be the symplectic orthogonal of the image of $J$. By (3) and $\dim J=d+2h-\dim T$, we have $\dim D=h_0$. Equivalently, the variations $\eta=(\dot\lambda,\dot\theta,\dot b)\in T$ with $\dot\lambda|_R=0$ correspond bijectively to classes $\bar a\in D$ by

$$
\eta+\Omega(a,-)=0,\qquad a=(u,\dot b,-\dot\theta).
\tag{7}
$$

Indeed $\eta$ annihilates $R$ and hence determines a unique class by nondegeneracy on the quotient. Being in $T$ is exactly annihilating $J$.

**Tangent claim.** The projection by $d\pi$ of $\ker d\mu$ corresponds under (7) to $D\cap A_1\cap A_2\cap A_3$. Its kernel on $\ker d\mu$ has the three independent right velocities $F_i\cap R$.

For necessity use (6) in (4), pairing the given variation with an arbitrary second one. The result is

$$
\dot\lambda'(u_i)+\dot\theta'(\dot b)-\dot\theta(\dot b')=0.
$$

Thus $(u_i,\dot b,-\dot\theta)\in J$, so it lies in $F_i$ and represents the common class (7).

Conversely, for a class in the stated intersection choose representatives in the $F_i$. Since they differ only in $R$, they have the same $\dot b,-\dot\theta$ components. The right velocities prescribe compatible variations of $b,x_i$. Lift those parameter variations to $I$, provisionally with covector derivatives $\widehat{\dot\lambda},\widehat{\dot\theta}$. For each $i$, membership in $J$ gives the preceding displayed equation against arbitrary second variations. Together with (6) this says (4) holds for the desired covector derivatives. Subtracting (4) for the provisional lift shows the difference of desired and provisional covector derivatives annihilates every $U_i$. It lies in $L^\perp$, so we can add it by a pure covector variation. This proves sufficiency, also when the common class is zero, giving the claimed kernel.

Set $h'=\dim(D\cap A_1\cap A_2\cap A_3)$. Then

$$
h'\ge h_0-\delta.
\tag{8}
$$

To see this, let the rank of the symplectic form on $D$ be $2q$. Since $D\subseteq A_i^\perp$, the projection of $D$ to $A_i^\perp/A_i$ has rank $2q$ for its restricted alternating form. This quotient is symplectic of dimension $2\delta_i$. The projected radical of $D$ is isotropic and orthogonal to a nondegenerate $2q$-plane in that image, so it has dimension at most $\delta_i-q$. Intersecting the radical of $D$ with all three kernels loses at most $\sum_i(\delta_i-q)$ dimensions. This leaves at least $h_0-\delta+q$, proving (8).

### 2.4. Descent in the dimension of the group

By constant rank take a local level $N$ of $\mu$, and project it by $\pi$. Its image has dimension $h'$ by the tangent claim. Use coordinates $z$ there, centered at the initial value. Its fibers locally have product coordinates $r_i$ of dimensions $b_i'$. Indeed, once $(b,\lambda,\theta)$ is fixed, annihilation of $U_i$ and the equation fixing $\mu_i$ involve only $x_i$. Their joint level is a smooth product locally. More explicitly the fiber of $\pi|_N$ has tangent the direct sum of the three kernels in the tangent claim. Choose $b_i'$ linear coordinates of each $x_i$ that are independent on its kernel. Together with $z$ these give coordinates on $N$. At fixed $z$ every other coordinate direction $r_j$ with $j\ne i$ leaves $x_i$ unchanged by the direct sum description. Thus on a smaller product neighborhood we may write the three group values as $g_i(z,r_i)$.

We show how to put them in one smaller group. With initial fiber coordinates zero, put

$$
Q_i(z,r_i)=g_i(z,r_i)g_i(0,0)^{-1},\qquad A(z)=Q_1(z,0).
$$

Along a path of parameters, $\operatorname{Ad}_{A(z)}$ carries the initial $R_0$ to the current $R_0$. Here are details ensuring that the transport controls **all** variations in $T$, even those transverse to $N$. Choose local coordinates on $I$ adapted to the level $N$ of $\mu$. Translation in its level coordinates gives a local diffeomorphism $\Phi$ of neighborhoods in $I$, preserving $\mu$ and carrying the initial point to the desired point with fiber coordinates zero. For $A(p)=f_1(\Phi(p))f_1(p)^{-1}$ we have identically

$$
\lambda(\Phi(p))\circ\operatorname{Ad}_{A(p)}=\lambda(p).
\tag{9}
$$

This transports the full radicals $R$. Differentiate (9) at the initial point on a fixed $u\in R_0$. The right side has zero derivative on $u$. The derivative of the adjoint action contributes zero as well, because $\operatorname{Ad}_{A(p)}u$ belongs to the current radical. Therefore the transported vector is killed by all current covector variations, since $\Phi$ is a local diffeomorphism and $\pi$ a submersion to $C$. Equal dimensions give the transport assertion. The same argument works when just one of the $\mu_i$ is held constant by the diffeomorphism and that factor is used to form $A$.

The right velocity of $A^{-1}Q_i$ along any path starting at the initial parameters is $\operatorname{Ad}_{A^{-1}}(u_i-u_1)$, where $u_1$ is taken on the reference section with zero fiber coordinates. By the tangent claim the two velocities represent the same class (7), even at different fiber coordinates, because $T,J,R$ depend only on the projected point. Their difference lies in the current $R_0$. Thus $A^{-1}Q_i$ has right velocity in the initial $R_0$. It starts at the identity and lies locally in the connected immersed subgroup $G'$ with that Lie algebra. Equivalently, in a Frobenius chart for the right translates of the initial $R_0$ the transverse coordinates are constant. Shrink to use a single local subgroup chart.

Set $f_i'(z,r_i)=A(z)^{-1}Q_i(z,r_i)$. These maps into $G'$ satisfy (1). In the cyclic product the right constants cancel within each quotient and the $A$ terms cancel at successive common bases, leaving the original cyclic product up to conjugation. Thus the old base points agree and the paired $x_i$ agree. For each matched pair the covectors $\lambda$ agree as well, since the corresponding $\mu_i$ is fixed and the group values agree. The covectors $\theta$ agree by annihilation of the same $U_i$, which projects onto all of $V$. Therefore the matched projected points, hence their $z$ coordinates, agree, and the fiber coordinates agree because they were selected from $x_i$.

The new excess satisfies

$$
M'=\sum_i b_i'+h'-d'\ge \ell=M+c-k>P-k\ge P'.
$$

Here we used (3), (5), (8) and $M\ge P$. In particular $M'+h'>0$. Since $d'<d$, induction gives the contradiction proving the dimension lemma.

For an ordinary triple this already gives $S\le d+\max(0,P-1)$.

## 3. When restriction lowers the rank

Restricting an alternating form to a hyperplane lowers rank by at most two. Thus it remains to improve the last bound by one when $K=P-1$ and $P\ge2$. Suppose an ordinary triple has $S=d+P-1$. Then $h=0$ and $M=P-1>0$. All the descent constructions in §2 still apply: properness required only $M+h>0$, and the counts now give $\ell=M+c-k\ge0$.

We still have $M'\ge\ell$ and $P'\le P-k\le\ell$. The dimension lemma for the new family forces $M'=h'=\ell=0$. In particular $c=1$, $k=P$, and $P'=0$, so $R_0$ is abelian. Equations (3) and (5) give $\delta=h_0$, and the stronger estimate in (8) forces $q=0$, so $D$ is isotropic. Moreover $h_0>0$. Indeed $\lambda$ annihilates $R$, since otherwise $\ker\lambda$ would project onto $\mathfrak g/R$ and give $K\ge P$. The nonzero scaling variation $\dot\lambda=\lambda$ thus contributes to (7).

Choose the indices so that $\delta_3>0$. The TPP is invariant under cyclic permutation, and the linear spaces above are unchanged up to relabeling. The same projection estimate as in (8) gives

$$
\dim(D\cap A_1\cap A_2)\ge h_0-\delta_1-\delta_2=\delta_3>0 .
$$

Shrink throughout to constant ranks for these pair intersections. Fixing just $\mu_1,\mu_2$ permits a motion projecting to any of those common classes. Indeed choose their two representatives as in the tangent claim. For the third velocity, the derivative of $\lambda$ on $U_3$ only has to match the derivative of the annihilation equations for $U_3$. Take the third parameter velocity from any lift of $\dot\lambda\in T$ to $I$. Since $h=0$, the third plane depends only on $x_3$, so this choice meets the third condition independently. As in the tangent claim the three choices then give a tangent to $I$ with the desired covector derivative. Constant rank for the pair of momenta integrates this tangent to a curve on their common level.

At a fixed projected point and fixed three momenta, the recentered fiber patches $r_i\mapsto g_i(0,r_i)g_i(0,0)^{-1}$ constructed in §2 lie in the abelian subgroup and have dimensions summing to $d'$. Choose the initial point so their tangents $E_i=F_i\cap R$ are independent. This is possible because in an abelian group the product of the three fiber patches is injective by the TPP, hence immersive somewhere. Recenter there. The open constant-rank conditions persist on sufficiently small neighborhoods.

Take the pair-level curve through this point corresponding to a nonzero common class. Denote its first two right quotients relative to their initial points by $A(s),D_2(s)$. By (9) applied along the pair level, $C_2(s)=A(s)^{-1}D_2(s)$ lies locally in the initial subgroup. Indeed the velocities of the two lifts agree modulo the current $R_0$ by (6) and (4). Its derivative at zero is $u_2-u_1$ and lies outside $E_1+E_2$. Otherwise disjointness of the original $U_1,U_2$ would put $u_i$ in $E_i$ for $i=1,2$, making the common class zero.

For small $s$ choose elements $r_i$ on the recentered fiber patches solving

$$
r_1 C_2(s) r_2^{-1} r_3=1 .
$$

They exist smoothly starting at the identities by the inverse function theorem and independence of the three tangent spaces. The third has nonzero derivative because $C_2'(0)\notin E_1+E_2$. But the equation reads $(r_1 A(s)^{-1})(D_2(s)r_2^{-1})r_3=1$, with legitimate right quotients of the original triple, since the paths and patches have the same initial points. This contradicts the TPP. If $E_1+E_2$ already fills $R_0$, the derivative contradiction alone suffices.

This proves the upper bound in the theorem for every Lie group.

## 4. Lie exponents

For the Lie exponent in [Definition 4.1](https://arxiv.org/pdf/2204.03826#page=9), $r$ is the real dimension of a Cartan subalgebra. The defining infimum takes the value

$$
\omega_L(G)=\frac{r}{S_{\max}/3-(d-r)/2}
$$

if the denominator is positive and $+\infty$ otherwise. For abelian Lie algebra $K=0$ and $r=d$, giving $3$.

Now let $\mathfrak g$ be real reductive and nonabelian. Use the nondegenerate invariant form given by the Killing form on the semisimple summand and a positive definite form on the center, with the summands orthogonal. Denote it by $C_0$. By the standard [Cartan and root decompositions](https://math.stonybrook.edu/~aknapp/pdf-files/1-27.pdf), a real Cartan subalgebra $\mathfrak h$ complexifies to a Cartan subalgebra. It is nondegenerate under $C_0$ by orthogonality to the nonzero root spaces. Choose $H\in\mathfrak h$ avoiding all root kernels and satisfying $C_0(H,H)\ne0$. Its centralizer is $\mathfrak h$ and $[\mathfrak g,H]+\mathfrak h=\mathfrak g$. Thus the map $(g,v)\mapsto\operatorname{Ad}(g)v$ on $G\times\mathfrak h$ is submersive at $(1,H)$. On its image the centralizer dimension is at least $r$. The minors of size $d-r+1$ of $\operatorname{ad}(w)$ therefore vanish on an open set and hence identically, being polynomials in $w$. Since $B_{C_0(w,-)}$ has radical the centralizer of $w$, this proves $2P=d-r$.

For $\lambda=C_0(H,-)$ the restriction to $\ker\lambda$ retains full rank because $H$ belongs to the radical and $\lambda(H)\ne0$. Hence $K=P=(d-r)/2\ge1$. The maximum sum $d+P-1$ gives denominator $(r-1)/3$, proving the formulas stated at the start.

In the real Heisenberg algebra of dimension $2n+1$ the central covector dual to the standard central generator has bracket form of rank $2n$ on its kernel. The algebra is nilpotent, so it is itself a Cartan subalgebra. Hence $K=n$, $r=2n+1$, and $\omega_L=2+1/n$. The underlying Heisenberg construction for the Lie pseudo-exponent is due to [Cohn and Umans, Proposition 7.1 and Corollary 7.2](https://arxiv.org/pdf/math/0307321#page=9). This explains the distinction between the unrestricted and reductive versions of the family question in [Blasiak et al., §5](https://arxiv.org/pdf/2204.03826#page=14).
