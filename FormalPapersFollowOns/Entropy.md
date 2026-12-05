# Sharp second-order entropy concavity along heat flow

These are informal proofs. Lukang Sun proves concavity through order 3 and leaves the multidimensional lower endpoint open in Section VI. The Formal Papers audit identifies missing integrability in the one-dimensional subunit range. The admissibility criterion below uses Loring's Gaussian filtering estimate, Lemmas 2.2–2.3. Wu and Yu's November preprint proves Rényi concavity in the multidimensional range $[1,2]$. A bounded literature check found no statement of the thresholds below. The proofs have no Lean certification. [Sun](https://arxiv.org/html/2601.12944v3) · [Formal Papers audit](https://github.com/google-deepmind/formal-papers-2026/blob/18792c65c1a00793f457747d168fb4eef3dd5513/arxiv/2601.12944/README.md) · [Loring](https://nyjm.albany.edu/j/2007/13-11p.pdf) · [Wu and Yu](https://arxiv.org/html/2611.13040v1)

## 1. Sharp Euclidean Tsallis cutoff

For $d\ge2$, define

$$c_d=\frac{(d-1)^2}{d(d+2)},\qquad q_d=\frac{2c_d}{1+c_d}=\frac{2(d-1)^2}{2d^2+1}.$$

Let $0<q<1$ and let $f_t=K_t*\mu$, where $K_t(x)=(4\pi t)^{-d/2}e^{-|x|^2/(4t)}$ and $\mu$ is a probability measure on $\mathbb R^d$. Suppose that $\int f_{t_0}^q<\infty$ for some $t_0>0$. Then $S_q(f_t)=(\int f_t^q-1)/(1-q)$ is twice differentiable on $(0,\infty)$. It is concave for every such $\mu$ if and only if $q\ge q_d$. For example, the lower orders in dimensions 2 and 3 are $2/9$ and $8/19$. For every lower order there is a smooth positive polynomial-tailed initial probability density with strictly positive second derivative at sufficiently small positive times.

**Admissible data and differentiability.** Let $m_j=\mu(j+[0,1)^d)$. A Gaussian has a positive minimum on $[-1,1]^d$, so integrating $(K_t*\mu)^q$ over each cube gives a lower bound by a positive constant times $\sum_j m_j^q$. For an upper bound, on cube $i$ write $f_t\le\sum_j a_{i-j}m_j$, where $a_k=\sup_{z\in k+[-1,1]^d}K_t(z)$. Because $0<q<1$, $(\sum_j a_{i-j}m_j)^q\le\sum_j a_{i-j}^qm_j^q$, and $\sum_k a_k^q<\infty$. Thus finiteness at one positive time, finiteness at every positive time, and $\sum_j m_j^q<\infty$ are equivalent. This argument is the Gaussian case of Loring's comparison.

For any fixed finite set of positive-order time and space derivatives $\partial^\alpha$, any $0<\varepsilon<1$ and any compact time interval $[a,b]\subset(0,\infty)$, differentiating the heat kernel gives a polynomial times $K_t$. Exponential decay absorbs this polynomial, so $|\partial^\alpha K_t|\le C K_t^{1-\varepsilon} K_{2t}^{\varepsilon}$ uniformly on this interval. Hölder in $\mu$ gives

$$|\partial^\alpha f_t|\le C f_t^{1-\varepsilon} f_{2t}^{\varepsilon}.$$

For any $\beta>0$ and any finite list of derivative products of the form $f_t^{\beta-k}\prod_{i=1}^k |\partial^{\alpha_i}f_t|$, choose $k\varepsilon\le\beta$ for all products on the list. Since $K_t,K_{2t}\le C K_{2b}$ on the interval, each product is bounded by $C f_{2b}^{\beta}$. This dominates the chain rule for $f_t^q$, its first two time derivatives, and $L^2$ quantities for $u=f_t^{q/2}$ and its needed derivatives. It also gives the required $L^2$ bound on $b_u=|\nabla u|^2/u$ by applying the bound with $\beta=q/2$ and $k=2$. In particular, $u$, $\nabla u$, $\nabla^2 u$, $\partial_t u$, $\nabla\partial_t u$, and $b_u$ are in $L^2$. The chain rule, differentiation under the integral, and Sobolev integration by parts apply.

**The new identity.** Suppress the time subscript. Let $P=\nabla^2 u$, $Q=\nabla u\otimes\nabla u/u$, $a_u=\Delta u$, and $b_u=\operatorname{tr}Q$. Put $D=\int a_u^2$, $A=\int a_u b_u$, $B=\int b_u^2$. Integrating by parts twice, or applying Plancherel, gives $\int\|P\|^2=D$. Also $\nabla b_u\cdot\nabla u=2P:Q-b_u^2$. The vector $b_u\nabla u$ and its divergence are integrable by the bounds just established, so a cutoff tending to 1 yields $A+2\int P:Q-B=0$.

Let $P_0=P-(a_u/d)I$ and $Q_0=Q-(b_u/d)I$. The rank-one identity $\|Q\|^2=b_u^2$ gives

$$\int\|P_0\|^2=\frac{d-1}{d}D,\quad \int\|Q_0\|^2=\frac{d-1}{d}B,\quad \int P_0:Q_0=\frac B2-\frac{d+2}{2d}A.$$

Expanding the square with $k=d/(d-1)$ cancels the $B$ terms and gives the identity

$$A+c_dD=\frac{d-1}{d+2}\int\left\|P_0-\frac d{d-1}Q_0\right\|^2.\tag{1}$$

Put $\delta=2/q-1$ and $G=\int|\nabla u|^2$. The heat equation implies $u_t=\Delta u+\delta b_u$. With $U=\int u^2$, one obtains $U'=2(\delta-1)G$ and $G'=-2(D+\delta A)$ by integration by parts. Therefore

$$S_q'=2(1+\delta)G,\qquad S_q''=-4(1+\delta)(D+\delta A).\tag{2}$$

For $q_d\le q<1$ we have $\delta c_d\le1$, so (1) implies $D+\delta A\ge(1-\delta c_d)D\ge0$.

**Sharpness and equality.** Take $u_0=(1+|x|^2)^{-(d-1)}$. The traceless Hessian of $u_0^{-1/(d-1)}$ vanishes, which by the chain rule is exactly $P_0=k Q_0$. Thus (1) is saturated, $D>0$, and $D+\delta A<0$ when $q<q_d$. Choose the probability density $f_0=u_0^{2/q}/\int u_0^{2/q}$. Its $q$-power is integrable and the normalization rescales $D,A$ by the same factor. To pass to positive time, write $f_0=C(1+|x|^2)^{-p}$, $p=2(d-1)/q$. The elementary bound $1+|x|^2\le2(1+|x-z|^2)(1+|z|^2)$ gives $f_t\le C'f_0$ uniformly for $0\le t\le1$ by Gaussian moments. Derivatives of each fixed order of $f_0$ are bounded by constants times $f_0$, and differentiating its convolution gives the same estimates relative to $f_t$. Hence the integrands defining $D,A,G,U$ are bounded by $C f_0^q$, and their pointwise convergence follows from the Gaussian approximate identity. This gives the required continuity at zero. In particular, (2) yields $S_q''>0$ at small positive times.

Any positive smooth $u$ with $u^2$ integrable that attains equality in (1) has $\nabla^2 v$ proportional to the identity for $v=u^{-1/(d-1)}$. In dimension at least 2, the mixed second derivatives vanish, and equality of the diagonal derivatives forces each to be the same constant. It follows that $v$ is a quadratic of the form $a|x|^2+b\cdot x+c$. Its positivity and the integrability of $u^2$ force $a>0$ and its minimum to be positive. After translation and rescaling, these are precisely the displayed profiles.

At the critical order, equality is impossible at strictly positive heat time. After translation an equality density would have the form $f_t=C(a+b|x|^2)^{-p}$ for $a,b>0$ and $p=2(d-1)/q_d>d/2$. The Gamma-integral representation and the Fourier transform of a Gaussian give, up to a positive factor,

$$\widehat f_t(\xi)=\int_0^\infty s^{p-1-d/2}\exp\left(-as-\frac{\|\xi\|^2}{4bs}\right)\,ds.$$

Integrating over $s\in[r,2r]$ with $r=\|\xi\|\ge1$ gives a lower bound $c r^{p-d/2}e^{-Cr}$. But $f_t=K_t*\mu$ implies $|\widehat f_t(\xi)|\le e^{-t r^2}$. The bounds are incompatible at large $r$. Hence $S_{q_d}''(f_t)<0$ for every $t>0$.

## 2. Sharp Euclidean Rényi cutoff and the critical entropy power

For the same admissible class, the Rényi entropy $H_q=(\log U)/(1-q)$ is universally concave for the subunit orders $q_d\le q<1$, and for each $q<q_d$ there is a smooth positive initial probability density for which concavity fails. At $q=q_d$ the sharp universal range of positive $\beta$ for concavity of $\exp(\beta H_{q_d}/d)$ is $0<\beta\le d(1-q_d)$.

**Concavity.** $H_q''=S_q''/U-(1-q)(H_q')^2$, which proves sufficiency. For sharpness, choose the witness for (2) at a fixed time $t_*>0$ with $F=D+\delta A<0$. Its $G,U$ are finite. Mix its initial density with a Gaussian of width $L$, translated by $R e_1$. Give the Gaussian weight $w_L=L^{-(m-\eta)/q}$ where $m=d(1-q)$ and $0<\eta<\min(m,2)$. The original component has weight $1-w_L$.

At $t_*$ and for each fixed $L$, as $R\to\infty$, each of $D,A,G,U$ tends to the sum of its two component values, computed with their respective weights. To see this, the integrands are finite sums of derivative products of total degree $q$ in $f_t$ and its spatial derivatives. The derivative estimates above and $q$-subadditivity uniformly bound their absolute values by a constant times the sum of the component $q$-powers at time $2t_*$. On fixed balls around either center, the other density and its derivatives tend to zero, giving pointwise convergence to the local component's integrands. Outside both fixed balls the integrated upper bound is controlled by the integrable tails of the two components. Enlarge the balls after taking $R\to\infty$.

The heat-smoothed Gaussian's width at $t_*$ is comparable to $L$. Under spatial dilation, its contributions to $U,G,D,A$ scale respectively as $w_L^q L^m$, $w_L^q L^{m-2}$, $w_L^q L^{m-4}$, and $w_L^q L^{m-4}$. Thus the contribution to $U$ tends to infinity, and those to $G,D,A$ tend to zero. The original component's weight tends to 1. For large $L$ followed by large $R$, $D+\delta A$ stays bounded away from zero on the negative side while $G^2/U$ becomes arbitrarily small. From (2) and the identity for $H_q''$, the curvature is positive since the sign equals the sign of

$$-4(1+\delta)(D+\delta A)-4(1-q)(1+\delta)^2G^2/U.$$

**Critical entropy power.** The second derivative of $e^{\beta H_q/d}$ has the sign of $S_q''/U+(\beta/d-(1-q))(H_q')^2$. At $q=q_d$ the Tsallis result proves sufficiency for $\beta\le d(1-q_d)$. For a larger $\beta$, start from the saturating profile above. At time zero the right limits satisfy $D+\delta A=0$ and $G>0$. The same continuity argument as above gives strictly positive second derivative at small positive times.

## 3. Weighted curvature-dimension extension and sharp flat tori

Let $(M,g)$ be a compact smooth connected Riemannian manifold without boundary, of dimension $n\ge2$. Write $L=\Delta+\nabla V\cdot\nabla$ with reference measure $e^V\,d\mathrm{vol}$. If $m>n$ and

$$\operatorname{Ric}-\nabla^2V-\frac{\nabla V\otimes\nabla V}{m-n}\succeq0,$$

then $S_q$ and $H_q$ are concave along $L$-heat flow from a smooth positive probability density for $q_m\le q<1$, with $q_m=2(m-1)^2/(2m^2+1)$. The same holds for $m=n$ when $V$ is constant and $\operatorname{Ric}\succeq0$. In particular $q_n$ is sharp on each flat $n$-torus.

**Proof.** Use $a_u=Lu$, $Q$ as above and weighted integrals. Weighted divergence retains $A+2\int P:Q=B$, where $P$ in that pairing means $\nabla^2 u$. For $m>n$, enlarge the fiber of symmetric matrices by a real coordinate, setting

$$\mathcal P=\left(\nabla^2u,\frac{\nabla V\cdot\nabla u}{\sqrt{m-n}}\right),\quad \mathcal Q=(Q,0),\quad e=(I,\sqrt{m-n}).$$

Their contractions with $e$ are $a_u,b_u$, and $\|e\|^2=m$. By the integrated weighted Bochner identity and the stipulated curvature bound, $\int\|\mathcal P\|^2\le\int(Lu)^2=D$. Project orthogonally off $e$. The expansion that yielded (1) gives instead

$$0\le\frac{m-1}{m+2}\int\left\|\mathcal P_0-\frac m{m-1}\mathcal Q_0\right\|^2\le A+c_m D.$$

For $m=n$ use the original matrix fiber and the same inequality from ordinary Bochner. The chain rule and (2) now yield the two concavity statements.

For sharpness on flat $n$-tori, let $u=(1+|x|^2)^{-(n-1)}$. Use the smooth positive function $u_R=\chi(x/R)u+(1-\chi(x/R))c_R$ on $\mathbb R^n$, where $c_R=R^{-2(n-1)}$ and $\chi$ is a smooth radial cutoff equal to one at radii at most $1/4$ and zero at radii at least $1/2$. On the transition annulus, $u_R\asymp c_R$ and derivatives of orders 1 and 2 are $O(c_R/R)$ and $O(c_R/R^2)$. Thus the annular integrals of $D,A$ are $O(R^{n-4(n-1)-4})$, which tends to zero. The interior integrals tend to the Euclidean values and the exterior contributes zero. Thus $F_R=D(u_R)+\delta A(u_R)<0$ for large $R$ when $q<q_n$.

Fix such an $R$. On any prescribed flat torus transplant $u_R(x/\varepsilon)$ into a ball of radius $\varepsilon R$ smaller than the injectivity radius and set it equal to $c_R$ outside. For this profile $F=\varepsilon^{n-4}F_R$, $G=\varepsilon^{n-2}G(u_R)$ and $U\to c_R^2\operatorname{vol}(M)>0$. The ratio $G^2/(U|F|)$ therefore tends to zero. The sign tests for both entropies give positive second derivative at time zero in the right-limit sense. Normalizing the initial $q$-root to a probability density preserves both signs, since $D,A,G,U$ all scale quadratically with $u$. Smooth positive heat evolution gives continuity and realizes the failure at positive time.

At $q=q_n$ the critical Rényi entropy-power bound is also sharp on each flat torus. Use the same profiles with $R\to\infty$ and $\varepsilon=\kappa/R$ for a fixed small $\kappa$. The rescaled quantities $\varepsilon^{4-n}F$, $\varepsilon^{2-n}G$ and $\varepsilon^{-n}U$ tend to the Euclidean values $0$, $G(u)>0$ and $U(u)>0$, respectively. For $G$ the transition annulus estimate has two fewer powers of $R^{-1}$ than for $D$. For $U$ the exterior scaled error is $O(R^n c_R^2)=o(1)$, and the transition annulus has the same bound. Thus $UF/G^2\to0$, which realizes positive entropy-power curvature at positive time whenever $\beta>n(1-q_n)$ by the sign test from Section 2.

## Supporting moment condition

If the initial measure on $\mathbb R^d$ has finite moment of order $s>0$, then $U(t)<\infty$ for every $t>0$ whenever $q>d/(d+s)$. No smaller universal $q$ including equality suffices. For the upper assertion write $f_t^q=[(1+|x|)^s f_t]^q(1+|x|)^{-s q}$ and use Hölder. Gaussian convolution preserves finiteness of the moment. For the endpoint and lower orders, take the radial probability density proportional to $(1+|x|)^{-d-s}(\log(e+|x|))^{-\gamma}$ with $1<\gamma\le1/q$. It has the required moment. Integrating the heat convolution over shifts of length at most 1 gives a fixed positive multiple of this density as a pointwise lower bound at each positive time. Radial integration of its $q$-power diverges since the power of the radius is at least $-1$ and at equality the logarithmic power is at most 1. See [Lutwak, Yang and Zhang's moment–entropy inequalities](https://projecteuclid.org/journals/annals-of-probability/volume-32/issue-1B/Moment-entropy-inequalities/10.1214/aop/1079021463.full) for the classical moment threshold in the static setting.

## 4. Rényi orders up through 3 in dimensions at most 4

For $1<q\le3$ and $d\le4$, order-$q$ Rényi entropy is concave under heat flow from every probability measure on $\mathbb R^d$. The upper endpoint 3 is sharp. In dimensions 2, 3 and 4, combining this with Section 2 gives precisely the interval $[q_d,3]$ when entropy finiteness is imposed at orders $q\le1$. At $q=1$ this includes the classical Shannon result. The $1<q\le3$ sufficient result also holds on the compact weighted manifolds of Section 3 when $m\le4$.

For $q>1$, the heat density is bounded and integrable, so $U$ is finite and the derivative justification in Section 1 applies. Writing $J=G^2/U$ and $\delta=2/q-1$, differentiating $H_q$ shows that concavity is equivalent to

$$D+\delta A\ge(1-\delta)J.\tag{3}$$

Indeed $H_q''=S_q''/U+(q-1)(H_q')^2$ and $(q-1)(1+\delta)=1-\delta$. Integration by parts gives $D\ge J$, while $D+A=\int\|P-Q\|^2\ge0$. Hence (3) holds for $0\le\delta\le1$.

Sun's identity (Proposition 16) and the pointwise trace inequality give

$$3D-A=2\int(a_u-b_u/3)^2+\int\|P-Q/3\|^2
  \ge (2+1/d)\int(a_u-b_u/3)^2.$$

Because $\int u(a_u-b_u/3)=-4G/3$, Cauchy–Schwarz gives $D-A/3\ge 16(2+1/d)J/27$. When $d\le4$ this is at least $4J/3$, exactly what (3) requires at $\delta=-1/3$. Interpolation of the two sides of (3), both affine in $\delta$, now covers $-1/3\le\delta\le0$. On a weighted manifold, $D+A\ge\int\|\mathcal P-\mathcal Q\|^2$ and $3D-A\ge2\int(a_u-b_u/3)^2+\int\|\mathcal P-\mathcal Q/3\|^2$ by the same integrated contractions of Section 3. The trace inequality uses $\|e\|^2=m$, so the argument works for $m\le4$.

For failure above 3, use Sun's sharp test profile, as follows. In one dimension choose a smooth positive $u_\varepsilon$ equal to $(x^2+\varepsilon^2)^{3/4}$ on $[-1,1]$, glued by a fixed smooth cutoff to a fixed positive polynomial tail outside $[-2,2]$. On $\varepsilon\le |x|\le1$, $u_\varepsilon''=(3/4)|x|^{-1/2}(1+O(\varepsilon^2/x^2))$ and $b_{u_\varepsilon}=(9/4)|x|^{-1/2}(1+O(\varepsilon^2/x^2))$. The intervals $|x|\le\varepsilon$ and $|x|\ge1$ contribute bounded errors. Thus $D=(9/8)\log(1/\varepsilon)+O(1)$ and $A=3(9/8)\log(1/\varepsilon)+O(1)$. In higher dimensions replace this by $u_\varepsilon(x_1)h(x'/L)$ for a fixed sufficiently fast decaying positive polynomial profile $h(y)=(1+|y|^2)^{-p}$. At fixed $\varepsilon$, terms involving derivatives in $x'$ are lower order than $L^{d-1}$, so letting $L\to\infty$ recovers the one-dimensional ratio $A/D$. When $q>3$ choose parameters with $D+\delta A<0$. We may take both polynomial tails fast enough that $f_0\propto u^{2/q}$ is a probability density. For fixed parameters it and its derivatives satisfy the polynomial comparisons used in Section 1, coordinate block by coordinate block. The resulting Tsallis convexity at small positive time implies Rényi convexity by the displayed relation between the second derivatives.

## 5. Rényi order 3 fails in every dimension at least 20

Let $d=32$ and let $f_0$ be the probability density proportional to $(1-|x|^2)_+^4$. At positive times put $U=\int f_t^3$, $X=\int f_t|\nabla f_t|^2$, $Y=\int f_t(\Delta f_t)^2$, and $Z=\int f_t\|\nabla^2 f_t\|^2$. Weighted integration of the Euclidean Bochner formula gives $Z=Y+(3/2)\int\Delta f_t|\nabla f_t|^2$. Differentiating $U$ gives $U'=-6X$, then

$$U''=6\int f_t(\Delta f_t)^2+3\int f_t^2\Delta^2 f_t
=12Y+6\int\Delta f_t|\nabla f_t|^2=4(2Y+Z).$$

The middle equality uses $\Delta(f_t^2)=2f_t\Delta f_t+2|\nabla f_t|^2$. Since $H_3=-\frac12\log U$, its curvature is positive precisely when $(2Y+Z)U<9X^2$. The four quantities here are continuous to $t=0$. The initial function is bounded, uniformly continuous and in $W^{2,2}$, so Gaussian convolution converges uniformly and in $W^{2,2}$. Uniform convergence of $f_t$ and $L^2$ convergence of the derivatives give continuity of $X,Y,Z$ by Cauchy–Schwarz. Uniform convergence, a uniform $L^1$ bound and $L^1$ convergence give continuity of $U$. Gaussian tails for the compactly supported data justify the integrations at positive times.

At $t=0$ we can omit the normalizing constant because the ratio is invariant under multiplication of $f_0$. Let $s=|x|^2$. Under weight $f_0^3/U$, $s$ has the Beta$(16,13)$ law with density proportional to $s^{15}(1-s)^{12}$. On $s<1$,

$$\|\nabla f_0\|^2/f_0^2=64s/(1-s)^2,\qquad \nabla^2 f_0/f_0=aI+b x\otimes x,$$

where $a=-8/(1-s)$, $b=48/(1-s)^2$. Therefore $X/U=64\mathbb E[s/(1-s)^2]$, and $Y/U$, $Z/U$ are the expectations of $d^2a^2+2dab s+b^2s^2$ and $da^2+2ab s+b^2s^2$. The four needed expectations of $s^i/(1-s)^j$, for $(i,j)=(1,2),(0,2),(1,3),(2,4)$, are $112/33$, $63/11$, $504/55$, $952/55$ by the Beta factorial formula. They give

$$X/U=7168/33,\quad Y/U=10450944/55,\quad Z/U=2451456/55,\quad
\frac{(2Y+Z)U}{X^2}=\frac{161271}{17920}=9-\frac9{17920}.$$

Hence $H_3''>0$ at sufficiently small positive times.

**A dimension-20 witness.** Take $f_0\propto (1-r^k)_+^p$ where $r=|x|$, $k=1/3$ and $p=23/12$. It is bounded and continuous. The second derivatives grow at most as $r^{-5/3}$ near zero and $(1-r)^{-1/12}$ near the boundary of the unit ball. These are square-integrable in dimension 20. The first derivatives vanish at the sphere, and the boundary terms on small spheres around zero tend to zero because their surface area is $O(r^{19})$. Thus $f_0\in W^{2,2}$ and the same continuity argument applies.

Under weight $f_0^3/U$, $s=r^k$ has the Beta$(60,27/4)$ law. Write $a=-pk r^{k-2}/(1-s)$ and $b=p(p-1)k^2 r^{2k-2}/(1-s)^2$. The tangential eigenvalues of $\nabla^2 f_0/f_0$ are $a$, and the radial eigenvalue is $(k-1)a+b$. Denote $E_{i,j}=\mathrm B(60+i,27/4-j)/\mathrm B(60,27/4)$. Direct substitution gives

$$\begin{aligned}
X/U&=p^2 k^2 E_{-4,2},\\
\mathbb E[a^2]&=p^2 k^2 E_{-10,2},\\
\mathbb E[ab]&=-p^2(p-1)k^3 E_{-9,3},\\
\mathbb E[b^2]&=p^2(p-1)^2 k^4 E_{-8,4},\\
Y/U&=(d+k-2)^2\mathbb E[a^2]+2(d+k-2)\mathbb E[ab]+\mathbb E[b^2],\\
Z/U&=(d-1+(k-1)^2)\mathbb E[a^2]+2(k-1)\mathbb E[ab]+\mathbb E[b^2].
\end{aligned}$$

The Gamma recursion at integer offsets makes every entry rational. It yields

$$\frac{(2Y+Z)U}{X^2}=\frac{954052696912020307}{106010034377301171}
=9-\frac{37612483690232}{106010034377301171}<9.$$

For any $d>20$ multiply the dimension-20 initial density by a Gaussian on the extra coordinates. The heat flow remains a product, so the Rényi curvatures add. The extra Gaussian's curvature is $-(d-20)/(2(t+T)^2)$ when its starting heat time is $T$. Choosing $T$ large preserves positive curvature. At the witness time the heat density has a Gaussian upper bound, allowing time derivatives of $\int f_t^q$ to vary continuously with $q$ near 3 by the derivative bound from Section 1. The failure thus persists for an interval of orders below 3 in each of these dimensions.

[An exact witness in dimension 9](RenyiOrderThree.md) strengthens the upper-order obstruction established by the examples above.
