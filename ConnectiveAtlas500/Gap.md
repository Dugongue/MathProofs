# A bounded or linear alternative for quadratic witnesses

Let $K$ be any smooth real function on the unit round sphere. Normalize area to one. Write $\Pi_N$ for projection through degree $N$. Fix positive integers $m,N$. Use the following constraints on real spherical polynomials $q,w,H$.
$$
 \deg q\le mN,\qquad w=m^{-1}+q^2,\qquad
 H=w^2+w\Delta w-|\nabla w|^2,\qquad
 \|\Pi_N(H-K)\|_2^2\le N^{-2}.
$$
Degrees $2mN$ and $4mN$ suffice for $w$ and $H$. Define $E_{m,N}$ as the infimum of $\|H\|_2$ subject to these constraints, with value $+\infty$ for an empty family.

**Alternative.** For every smooth input exactly one case holds.

* If $K$ is realizable by a smooth conformal metric, then $E_{m,N}$ stays bounded as $N\to\infty$ for every sufficiently large fixed $m$.
* Otherwise, for every sufficiently large fixed $m$ there are $0<a\le b<\infty$ with $aN\le E_{m,N}\le bN$ for all sufficiently large $N$. The lower bound holds for every fixed $m$ with an $m$-dependent constant.

In particular sublinear size along any unbounded subsequence for a single fixed $m$ implies realizability.

## Proof

The curvature of $w^{-2}g_0$ is the displayed $H$. The degree bound follows by writing $|\nabla w|^2=|\nabla_{\mathbb R^3}w|^2-(x\cdot\nabla_{\mathbb R^3}w)^2$ for any ambient representative. Every witness has density at most $m^2$.

For a realization $w_*^{-2}g_0$, take $1/m<\min w_*$. Project $\sqrt{w_*-1/m}$ through degree $mN$ to obtain $q$. The projection error in $C^2$ decreases faster than every inverse power of $N$ by smoothness, spectral expansion and Sobolev embedding. The same holds in $C^0$ for the resulting error in curvature. This gives the first case.

If $K$ is unrealizable, [closedness at the Sobolev endpoint](Threshold.md) gives $\delta_m>0$ such that every witness satisfies
$$
 \delta_m\le\|H-K\|_{H^{-1}}
 \le N^{-1}+\frac{\|H\|_2+\|K\|_2}{\sqrt{1+(N+1)(N+2)}} .
$$
The two terms bound the projected error and its high-frequency complement. This proves the linear lower bound.

For the upper bound choose $c>0$ with $c^2>\max K$ and use [polynomial completion](Completion.md). It supplies
$$
 v=c+t,\qquad \deg t\le AN,\quad
 \|t\|_\infty=O(N^{-1}),\quad
 \|\nabla t\|_\infty=O(1),\quad \|\Delta t\|_\infty=O(N)
$$
whose curvature matches through degree $N$ and is $O(N)$ in supremum norm. The derivative bounds follow from Section 3 of that construction. Fix $m\ge4A$ with $1/m<c$. For $q$ use the fourth Taylor polynomial in $t$ of $\sqrt{c-1/m+t}$ at zero. Its degree is at most $mN$. Then $w-v=F(t)$ with $F$ vanishing to order at least five at zero. Thus
$$
 \|w-v\|_\infty=O(N^{-5}),\quad
 \|\nabla(w-v)\|_\infty=O(N^{-4}),\quad
 \|\Delta(w-v)\|_\infty=O(N^{-3}).
$$
Indeed $\Delta F(t)=F'(t)\Delta t+F''(t)|\nabla t|^2$. Substitution gives curvature error $O(N^{-3})$ in supremum norm. The projected error is therefore within tolerance for large $N$, and the norm of the completed curvature is $O(N)$.

## A formulation using only common real zeros

Impose the additional constraint $\|H\|_2^2\le N$. For fixed $m,N$ all equalities are quadratic or linear in coefficients. Each inequality $A\le B$ can be written $A+s^2=B$ with its own real variable. Rational harmonic bases and normalized integration make all fixed coefficients rational, as in [the spherical moment criterion](Curvature.md). For example, with Gram matrix $G$, input moment vector $y$ through degree $N$, and matching moments $\mu(H)$ of the witness, the tolerance equation is $(\mu(H)-y)^{\mathsf T}G^{-1}(\mu(H)-y)+s^2=N^{-2}$. Rationality holds jointly in the variables and the input moments. Substituting real data can produce irrational coefficients. The alternative gives the equivalence
$$
 K\text{ realizable}
 \quad\Longleftrightarrow\quad
 \text{for some fixed }m\text{ the quadrics have a common real zero for infinitely many }N.
$$
One may equivalently require every sufficiently large $N$ for that existential choice of $m$. Here the cutoff $\sqrt N$ on the norm is just one choice between bounded and linear growth. This is a countable real algebraic characterization. It supplies no finite stopping rule for an arbitrary smooth input.
