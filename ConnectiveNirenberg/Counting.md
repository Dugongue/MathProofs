# Counting solutions and recovering their topology with finite polynomial systems

Use the round unit sphere, normalized area, and $\Delta=\operatorname{div}\nabla$. Counts are of conformal factors on the given sphere, with no quotient by symmetries. For real smooth $K$ let
$$
 \mathcal S_B=\{u: 1-\Delta u=K e^{2u},\ \|(1-\Delta)u\|_2\le B\}.
$$
Fix integers $B\ge1$ and $L\ge\max(1,\|K\|_\infty,\|\Delta K\|_2)$. The input beyond these bounds consists of the spherical moments of $K$.

**Results.**

1. Emptiness of $\mathcal S_B$ has a finite real algebraic certificate. If every solution in the ball is nonsingular and none lies on its boundary, the exact number has a finite certificate, including when the answer is zero. Conversely any successful counting certificate proves the count, without a regularity promise.
2. Even with singular solutions or boundary contact, one inclusion between two compact semialgebraic sets recovers the entire cohomology ring of $\mathcal S_B$ as an image for every sufficiently large cutoff. There is no asserted general bound for the first such cutoff.
3. Taking the union over $B$ covers all smooth $K$. When a solution bound is available, a single $B$ suffices. For example [the balance estimate](Balance.md) gives such a bound for positive $K$ whose critical points have nonzero Laplacian.

The certificates are finite statements in real algebra with parameters. A bound on the input or a promise implying that bound matters. Unrestricted smooth functions cannot be rejected from finitely many moments alone.

## 1. Uniform approximation including the derivative

Put $R=(1-\Delta)^{-1}$, $y=(1-\Delta)u$ and work in the real Hilbert space $X=L^2$. Use
$$
 T(y)=Ry-1+K e^{2Ry},\qquad F(y)=y-T(y).
$$
Zeros correspond exactly to solutions by elliptic regularity. Their $L^2$ topology in $y$ agrees with smooth convergence of $u$ by elliptic bootstrapping. Write $V_n$ for the harmonics through degree $n$ and $P_n$ for orthogonal projection. By the addition formula,
$$
 \|R\|_{2\to\infty}\le 2,\qquad
 \|R(I-P_n)\|_{2\to\infty}\le1/(n+1).
$$
Indeed for $l\ge1$ the squared bound per degree is at most $(2l+1)/(l(l+1))^2=l^{-2}-(l+1)^{-2}$. Thus $R$ into continuous functions and $T$ on bounded balls are compact. The zero set in a closed bounded ball is compact.

Set $D=B+2$, $E_n(t)=\sum_{i=0}^nt^i/i!$, $k=P_nK$, $v=RP_n y$ and
$$
 T_n(y)=v-1+kE_n(2v),\qquad F_n(y)=y-T_n(y),\qquad d=n(n+1).
$$
The output of $T_n$ lies in $V_d$ and depends only on $P_ny$. With
$$
 A=100(1+D)^2(1+L)3^{8D},\qquad \delta=A/(n+1)
$$
we have, on $\|y\|_2\le D$ for $n\ge1$,
$$
 \|F-F_n\|_2\le\delta,\quad \|DF-DF_n\|_{2\to2}\le\delta,\quad \|D^2 F\|\le A . \tag{1}
$$

Indeed $\|K-k\|_2\le L/(n+1)^2$ and $\|k\|_2\le L$. Each exponential argument has magnitude at most $4D$ and the two arguments differ by at most $2D/(n+1)$. For $i=n,n-1$ the Taylor tail on this interval is bounded by $4D e^{4D}/(i+1)$ by weighting each omitted term with its index. Thus the exponential differs from either approximant by at most $10D e^{4D}/(n+1)$ including the change in argument. In the derivative, compare $2Ke^{2Ry}Rh$ with $2kE_{n-1}(2v)RP_nh$, using $\|Rh\|_\infty\le2$ for unit $h$. These estimates and $\|D^2 F\|\le16Le^{4D}$ give (1).

All polynomial constraints below have rational structural coefficients using rational harmonic bases, rational normalized Gram matrices and the moments of $K$ as parameters. Products use ordinary polynomial restrictions to the sphere, with $\sum x_i^2=1$. Intermediate products can be represented by additional variables and quadratic equations. Real quantifier elimination handles universal tests.

## 2. A certificate of the exact count

Use the compact semialgebraic set
$$
 C_n=\{x\in V_d : \|x\|_2\le B,\ \|F_n(x)\|_2\le\delta\}.
$$
Any zero in the ball projects into $C_n$, with omitted tail of norm at most $\delta$, since $F_n(P_d y)=P_d F_n(y)$ and $(I-P_d)F_n(y)=(I-P_d)y$. Conversely any sequence $x_n\in C_n$ with $n$ unbounded has a subsequence tending to a true zero in the ball, by (1) and compactness of $T$. Thus emptiness of $C_n$ at any level proves nonexistence and is eventually detected in every empty case.

For a count of $q$ choose $q$ pairwise disjoint closed balls in $X$ with centers $c_i\in V_d$ and positive radii $r_i$, strictly inside the radius $B$ ball. Require $C_n$ to be covered by the smaller balls $\|x-c_i\|_2<r_i-\delta$. For each ball require a number $M_i\ge1$ with
$$
 \begin{aligned}
 \|DF_n(c_i)h\|_2 &\ge \|h\|_2/M_i\qquad(h\in V_d),\\
 M_i(\delta+A r_i)&<1/2,\qquad
 M_i(\|F_n(c_i)\|_2+\delta)<r_i/2 .
 \end{aligned}
$$
These are finite polynomial tests after squaring nonnegative quantities. The finite derivative block is invertible and the other block is the identity. With $J_i=DF_n(c_i)^{-1}$ on $X$, the map $y\mapsto y-J_iF(y)$ takes the ball into itself and has derivative norm below $1/2$ there by (1). Every ball has exactly one solution. The tail bound and coverage account for all solutions.

Nonsingularity means that the linearized curvature equation $-\Delta h=2K e^{2u}h$ has trivial kernel. This is equivalent to invertibility of $DF(y)$ by $h=R\,\delta y$ and the compact perturbation theorem. If every solution in the closed ball is nonsingular, there are finitely many by isolation and compactness. If they are interior, take centers equal to their projections, choose fixed $M_i$ strictly larger than one and twice the true inverse norms, and then choose sufficiently small fixed radii. By (1) and convergence of the centers the derivative and residual conditions hold for large $n$. Coverage follows by subsequential compactness of $C_n$ as above. This proves completeness on the stated regular class.

## 3. Recovering the topology even at singular solutions

Take $\ell=A$, $P=P_\ell$, $Q=I-P$, and take $n>\ell$ throughout. In the fixed space $V_\ell$ define
$$
 U_n(s)=P\{x\in V_d : \|x\|_2\le B+s\delta,\ \|F_n(x)\|_2\le s\delta\}.
$$
Use singular cohomology with integer coefficients. For every sufficiently large $n$ the image of
$$
 H^*(U_n(16))\longrightarrow H^*(U_n(1))
$$
under restriction is isomorphic as a graded ring to $H^*(\mathcal S_B)$. Thus spurious classes disappearing between the two tolerances do not enter. In particular the rank in degree zero gives the number of path components.

Here is a proof including the boundary issue. For $\|y\|_2\le D$,
$$
 \|DT(y)Q\|_{2\to2}\le (1+2L e^{4D})/(\ell+1)<1/4 .
$$
Consequently two zeros in that ball with the same low coordinates agree. The projected zero set $Z=P\{F=0,\ \|y\|_2\le B\}$ is homeomorphic to $\mathcal S_B$ by compactness. If empty, both sets in the assertion are eventually empty by compactness as in Section 2.

Near $Z$, the equation $h=QT(z+h)$ for $h\in QX$ has an analytic solution $h=h(z)$ with $\|z+h\|_2<D$. Indeed $T$ is real analytic by its exponential series, and the analytic implicit function theorem applies by the derivative estimate. Local branches agree by contraction along segments in the ball. Put $Y(z)=z+h(z)$, and on this open neighborhood use
$$
 J(z)=\|F(Y(z))\|_2^2+\max(0,\|Y(z)\|_2-B)^2 .
$$
This function is continuously differentiable with locally Lipschitz gradient. Its zeros are exactly $Z$.

Work inside a compact neighborhood of $Z$ in that domain with $Z$ in its interior. Every sufficiently small sublevel of $J$ here deformation retracts onto $Z$. To see this, near any point of $Z$ the function uses at most two analytic expressions. At a switch both are analytic since $B>0$, both vanish at the point, and their gradients agree on the switch. Apply the finite-dimensional Łojasiewicz gradient inequality to each relevant expression. Compactness gives $|\nabla J|\ge cJ^\theta$ whenever $J$ is small and positive, with $c>0$ and $0<\theta<1$. The negative gradient flow stays inside a sufficiently small sublevel since the boundary of the neighborhood has positive minimum. Along the flow the remaining length is at most $J^{1-\theta}/(c(1-\theta))$ by differentiation. The values decrease uniformly to zero, since above any fixed positive threshold the descent speed of $J$ is bounded below. The limit map is continuous by the length estimate and fixes $Z$. Reparametrizing infinite time to a closed interval gives the deformation. For the analytic inequality see P. M. N. Feehan, [Theorem 1.1](https://arxiv.org/abs/1803.11319).

For all sufficiently large $n$ we have the inclusions
$$
 Z\subset U_n(1)\subset\{J\le64\delta^2\}\subset U_n(16)
 \subset\{J\le\epsilon\}
$$
for a fixed sufficiently small $\epsilon>0$, with both sublevels taken inside the chosen compact neighborhood. The first follows from projection of true zeros. The last follows from compactness as in Section 2, which also puts $U_n(1)$ inside the graph neighborhood. For $z=Px\in U_n(1)$ take the witnessing $x$. Since $\|F(x)\|\le2\delta$, high-mode contraction gives $\|x-Y(z)\|\le 2\delta/(1-1/4)<3\delta$. The low residual at $Y(z)$ is at most $2\delta+3\delta/4$ and its high residual vanishes. The ball excess is at most $4\delta$. This proves the second inclusion. Conversely if $J\le64\delta^2$, take $P_dY(z)$. Its norm is at most $B+8\delta$, and its polynomial residual is at most $9\delta$ by projection and (1).

Restriction from the largest sublevel to $Z$ and from the middle sublevel to $Z$ are both isomorphisms. Thus restriction from $U_n(16)$ onto the middle sublevel is surjective and restriction from that sublevel to $U_n(1)$ is injective. This proves the asserted ring identification. The projections defining both sets are semialgebraic by real quantifier elimination, with compactness following from the closed bounded witness sets.

## 4. From a density estimate to one ball

If every solution has $e^{2u}\le P_*$ with $P_*\ge1$, then $\|\Delta u\|_2\le 1+LP_*$. The inverse of $-\Delta$ on nonconstant modes has $L^2$ to supremum norm at most one by the same telescoping sum as in Section 1. Thus $\|u-\int u\|_\infty\le 1+LP_*$. The maximum of $u$ is at least $-\tfrac12\log L$ by $\int Ke^{2u}=1$, and is at most $\tfrac12\log P_*$. In particular any integer
$$
 B>3(1+LP_*)+L+P_*
$$
contains all solutions strictly. This yields a finite rejection certificate throughout any class with a known uniform cap, and a finite two-sided count whenever all the solutions are nonsingular. Nothing here supplies such a cap for completely unrestricted data.
