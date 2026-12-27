# Conditional matrix tests and strict two-particle slack

We use [Row Hessians](RowHessians.md). Throughout $g=\rho^{1/3}$, $K=\int|\nabla g|^2$, $F=\int g^4$ and $\alpha=4C_N/3$ for a Euclidean fixed-count optimizer. The row Hessian has diagonal block traces $a_i=4\pi\rho(X_i)+\alpha\Delta_{\rm ac}g(X_i)$ and off-diagonal blocks $-H_{ij}$, the negatives of the Coulomb Hessians. Write $D=\operatorname{diag}(a_i)$ and let $M$ be the semidefinite maximum in that note. The results below are informal.

## A conditional sequence of tests

Fix $t>0$, and form the symmetric scalar matrix $T$ with diagonal zero and entries

$$
T_{ij}=\frac{e^{-|X_i-X_j|^2/(2t^2)}}{t^2|X_i-X_j|}\quad(i\ne j).
$$

Then $D-T$ is positive semidefinite. Indeed use the block Gram matrix $B_t(X_i-X_j)$ of the transverse kernel in the companion note, multiply each frame by an arbitrary real scalar and sum the row Hessian on all its columns. Entrywise nonnegativity of $T$ gives $|v^\top T v|\le |v|^\top T |v|\le v^\top Dv$ where $|v|$ denotes componentwise absolute value. The resulting contraction in the $D$ metric gives

$$
|v^\top T w|\le\sqrt{(v^\top Dv)(w^\top Dw)}.
$$

One can first replace $D$ by $D+\epsilon I$ and then pass to zero. The argument also applies to the nonnegative multiscale contraction kernel $\sum_j\theta_j(g_i)\theta_j(g_l)L_{t_j}(X_i-X_l)$ off the diagonal, with notation as in the companion note.

Let $I$ be an independent uniform label. Allow nonnegative row-dependent vectors $b$ satisfying $\mathbb E[b_I^2\mid X_I=x]=g(x)^{-2}$. Then $\mathbb E b^\top D b=\int ga\le4\pi F-\alpha K$. Consequently the cross expectation of $T$ between any two such vectors is bounded above by the same number.

For $N\ge2$, start from $b_i^{(0)}=1/g(X_i)$ and use the single positive kernel above. Recursively define

$$
s^{(n)}=T b^{(n)},\qquad
h_n(x)=\sqrt{\mathbb E[(s_I^{(n)})^2\mid X_I=x]},\qquad
b_i^{(n+1)}=\frac{s_i^{(n)}}{g(X_i)h_n(X_i)}.
$$

At fixed count all denominators are almost surely positive and finite by separation, compact support and $\mathbb E\sum_i b_i^2=\int g$. Conditional Cauchy–Schwarz proves that the new vector is admissible and maximizes the cross expectation against the preceding vector. Symmetry then gives

$$
\mathbb E[(b^{(0)})^\top T b^{(0)}]\le\int g^2 h_0
\le\int g^2 h_1\le\cdots\le4\pi F-\alpha K.
$$

The first gain is strict if $s_I^{(0)}$ has positive conditional variance on a set of positive marginal measure. This optimization imposes the diagonal normalization condition after conditioning on position. It need not equal the original rowwise semidefinite maximum. Asymptotic convergence of any such lower test divided by $F$ to $4\pi$ would suffice for the gradient argument.

## The original upper bound is strict at count two

We prove $\alpha K+\mathbb E M<4\pi F$ for every Euclidean two-particle optimizer. Suppose equality. Write $b=\alpha g-v$ with $v=|\cdot|^{-1}*\rho$. For a typical pair $x,y$ put

$$
d=|x-y|,\quad n=(x-y)/d,\quad H=(3nn^\top-I)/d^3,
\qquad P=2nn^\top-I,\quad\lambda=g(x)/g(y).
$$

The optimal frames are realized by $I,P$ using the polar decomposition of $H$. Equality forces the positive semidefinite row Hessian to annihilate the stacked columns $I/g(x),P/g(y)$ almost surely. Thus

$$
D^2 b(x)=\lambda |H|-H.
$$

Contact gives $\nabla b(x)=(x-y)/d^3$, so the partner is uniquely determined almost everywhere by $T(x)=x-\nabla b(x)/|\nabla b(x)|^{3/2}$. In this section $T$ denotes the partner map.

**Local regularity.** Equality also forces $\int g\,d(\Delta g)_{\rm sing}=0$. The positive semidefinite singular Hessian vanishes on $\{g>0\}$. At a differentiability point of a semiconvex function, gradients at nearby differentiability points converge to the central gradient, as follows from the two one-sided difference quotient bounds. Choose a typical pair with both points in the positivity set and both gradients defined. Nearby partners thus stay near the opposite member with $g$ bounded below there. The Hessian formula is locally bounded almost everywhere on both patches because the marginals have positive density there. This yields $C^{1,1}$ regularity locally, then $C^2$ since the formula now has a continuous right side. Differentiating again is justified by $g=(b+v)/\alpha$ and interior Poisson regularity. The partner formula gives $DT=I+H^{-1}D^2 b=\lambda P$. The inverse function theorem and the almost-everywhere partner identity make the two local maps inverse after shrinking the patches.

**Geometry.** Differentiating $x-T(x)=dn$ gives

$$
\nabla d=(1-\lambda)n,\qquad Dn=\beta^{-1}(I-nn^\top),\qquad\beta=d/(1+\lambda).
$$

At any point use coordinates with $n=e_3$. Commuting the first and second partials of the first two components of $n$ gives $\partial_1\beta=\partial_2\beta=0$. Commuting the first and third partials of the first component gives $-\partial_3\beta/\beta^2=-1/\beta^2$. Hence $\nabla\beta=n$ and $x-\beta n$ is constant. Translate this center to zero and set $r=\beta=|x|$. From $d=r(1+\lambda)$ and $\nabla d=(1-\lambda)n$ we obtain constant $r^2\lambda$. After common dilation this constant is one. Consequently

$$
T(x)=-x/r^2,\qquad g(Tx)=r^2g(x),\qquad
\nabla b(x)=xr/(1+r^2)^2 .
$$

The inverse gives the same formulas on the partner patch. Taking the divergence yields

$$
\alpha\Delta g+4\pi g^3=\frac{4r}{(1+r^2)^3}.
$$

By differentiating $g(Tx)=r^2g(x)$ twice,

$$
\Delta g(Tx)=r^6\Delta g(x)+2r^4(x\cdot\nabla g+g).
$$

Evaluate the Poisson equation at $Tx$ and subtract $r^6$ times the equation at $x$. This gives

$$
\alpha\partial_r(rg)=\frac{2r(1-r^2)}{(1+r^2)^3},\qquad
g(r,\theta)=\frac{B(\theta)}r+\frac{r}{\alpha(1+r^2)^2}.
$$

Work in a small product patch of radii and angles. For a fixed direction the Poisson equation becomes an identity of rational functions on an interval. At $r=\mathrm i$ the cubic term has a pole of order six, the Laplacian at most four and the right side three. This contradiction proves strictness.

## Why approximate row positivity alone is insufficient

Take $m$ independent copies of a compact two-particle optimizer with centers on a line at spacing $D_m\to\infty$. Once the supports are disjoint, gain and denominator both multiply by $m$, as does $K$. The ratio remains $C_2$. Orthogonal subspaces for different copies give a lower bound for the total matrix maximum by the sum of the individual maxima. Conversely all cross contributions together are bounded in expectation by $O(mD_m^{-3})$ by $\int\rho/g=\int g^2<\infty$ and summability of the inverse cubes of the index gaps. The full row Hessian with coefficient $4C_2/3$ differs from the direct sum by $O(D_m^{-3})$ in operator norm by the same row-sum estimate, including the remote Hartree Hessians. Thus actual laws with growing count and asymptotically nonnegative row Hessians can retain a strict normalized slack. These are not optimizers at the growing counts.
