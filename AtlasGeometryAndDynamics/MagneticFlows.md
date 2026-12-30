# Smooth magnetic flows with prescribed times of unbounded energy

The uniqueness clauses in [ProofAtlas 74 and 438](https://www.proofatlas.ai/open-problems/) depend on what is required of a smooth solution at spatial infinity, uniformly in time. Consider the following explicit class on Euclidean space. The fields are jointly $C^\infty$ in space and time up to time zero. On **each** time slice they and all their time derivatives are Schwartz functions of space. No continuity into a global spatial norm is built into this definition.

**Theorem.** In this class there are distinct global solutions with the same zero data for both of the following systems.

* Three-dimensional incompressible MHD with equal positive viscosity and magnetic diffusivity.
* Two-and-a-half-dimensional incompressible Hall-MHD on $\mathbb R^2$ with any positive viscosity and magnetic diffusivity and any Hall coefficient.

More precisely, for either system the possible sets

$$
K=\{t>0:\ \|u(s)\|_2+\|B(s)\|_2
\text{ is unbounded in every neighborhood of }t\}
$$

are exactly the relatively closed nowhere dense subsets of $(0,\infty)$. For nonempty $K$ with $\inf K>0$ the solutions agree with zero on an entire initial time interval. In particular they attain their initial data in every Sobolev norm.

**Scope.** The examples with nonempty $K$ lie outside the usual locally energy-bounded class. They do not give blowup from a regular solution branch or disprove uniqueness in the standard Sobolev evolution spaces. In particular the global regularity questions for those spaces remain open here. For the regularity context see [Zhang, Li and Zhang on three-dimensional MHD](https://doi.org/10.1002/mma.10281) and, for Hall-MHD, [Rahman and Yamazaki, Sections 1 and 2](https://arxiv.org/pdf/2206.12026). For related use of Tychonoff solutions in fluid mechanics see [Scrobogna](https://arxiv.org/abs/1801.05193).

## A heat solution with two expansions

Let $m=2$ or $3$, $\alpha=m/2$, and $(\alpha)_j=\alpha(\alpha+1)\cdots(\alpha+j-1)$, with empty product one. For $t>0$ put

$$
G(t,x)=(4\pi t)^{-\alpha}\exp(-|x|^2/(4t)),\qquad
F(t,x)=\sum_{k\ge0}
\frac{(-1)^k\partial_t^{2k}G(t,x)}{k!(\alpha)_{2k}}.
$$

Extend $F$ by zero for $t\le0$. We first verify the two seemingly competing properties of this extension.

**Spatial decay away from the starting time.** On the complex circle $|z-t|=t/2$ the real part of $1/z$ is bounded below by $c/t$ for some absolute $c>0$. Cauchy's estimate bounds the numerator in absolute value by

$$
C_m (2k)!\,(2/t)^{2k}t^{-\alpha}\exp(-c'|x|^2/t).
$$

Because $(2k)!/(\alpha)_{2k}\le1$, the series converges in all spatial Schwartz seminorms locally uniformly for positive times. Indeed spatial derivatives of the kernel only add polynomial factors in $x$ with coefficients bounded on compact positive time intervals. Extra time derivatives add at most a polynomial in $k$ and a bounded factor on each such interval. Thus $F_t=\Delta F$. Replacing $|x|^2$ by $x\cdot x=\sum_i x_i^2$ also gives normal convergence for complex $x$ on compact sets, locally holomorphically in time near each $t>0$.

**Flatness at time zero on compact sets.** The value at the origin is

$$
f(t)=F(t,0)=(4\pi t)^{-\alpha}e^{-1/t^2}.
$$

The entire radial series in $x\cdot x$ is determined by this value. Indeed $\Delta(x\cdot x)^j=4j(j-1+\alpha)(x\cdot x)^{j-1}$, so the heat equation gives

$$
F(w,x)=\sum_{j\ge0}
\frac{f^{(j)}(w)(x\cdot x)^j}{4^j j!(\alpha)_j}.
$$

For $|z-t|\le t/4$ one has $\operatorname{Re}(1/z^2)\ge c_0/t^2$ for an absolute $c_0>0$. For $|w-t|\le t/8$ Cauchy's estimate on the circle of radius $t/8$ around $w$ therefore gives, for complex $|x|\le R$,

$$
|F(w,x)|\le C_m t^{-\alpha}
\exp(-c_0/t^2+2R^2/t),
$$

using $(\alpha)_j\ge j!$. Further Cauchy estimates on smaller disks and spatial polydisks inside a larger ball give local uniform decay faster than any power of $t$ for every mixed derivative. Hence the zero extension is smooth and caloric across zero. Since $f(t)>0$, it is nontrivial at every positive time.

## The two systems

Use total pressure $P=p+|B|^2/2$. The equations for solenoidal fields are

$$
\begin{aligned}
u_t+(u\cdot\nabla)u-(B\cdot\nabla)B+\nabla P&=\nu\Delta u,\\
B_t+(u\cdot\nabla)B-(B\cdot\nabla)u
+h\nabla\times((\nabla\times B)\times B)&=\eta\Delta B.
\end{aligned}
$$

In three dimensions take $h=0$, $\nu=\eta>0$ and
$u=B=(\partial_2,-\partial_1,0)F(\nu t,x)$ with $m=3$. The two transport differences cancel and the field is divergence free. It is nonzero by radiality, decay and the nonzero central value of $F$.

In two spatial variables set $\partial_3=0$ and take $u=e_3 F(\nu t,x)$, $B=e_3 F(\eta t,x)$ with $m=2$. The transport terms vanish and $(\nabla\times B)\times B=-\nabla(|B|^2/2)$ has zero curl. In both cases $P=0$ works, fixing even the ordinary pressure by $p=-|B|^2/2$. The same cancellations hold for any convergent smooth linear combination of time translates within either family, with the pressure defined from the resulting field.

Let $V=(u,B)$ be one such basic solution before translation. Its $L^2$ norm tends to infinity as $t\downarrow0$. Otherwise, along a bounded subsequence $s_j\downarrow0$, local convergence to zero and density of compactly supported tests give weak $L^2$ convergence to zero. At any fixed $t>0$ the positive-time Schwartz evolution gives $V(t)=S(t-s_j)V(s_j)$ for $s_j<t$, where $S$ is the diagonal heat semigroup. The adjoints on each fixed test converge strongly to $S(t)^*$. Thus $V(t)=0$, a contradiction.

## Prescribing every possible exceptional set

For any solution in the stated class the sum of norms is finite and lower semicontinuous by Fatou's lemma. Its closed integer sublevel sets cover $(0,\infty)$. By the Baire theorem applied in each open interval the union of their interiors is dense. Its complement is exactly $K$, proving necessity.

For sufficiency let $K$ be relatively closed and nowhere dense. Use zero for the empty set. Enumerate the complementary intervals $(a_j,b_j)$ whose left endpoint belongs to $K$, omitting an interval starting at zero. These left endpoints are dense in $K$. Indeed every $x\in K$ is approached from above by points of the complement, whose interval starts between $x$ and the chosen point.

Choose $0<c_j\le 2^{-j}$. When $b_j<\infty$, choose it small enough that on $[b_j,\max(b_j,j)]$ the first $j$ Schwartz seminorms of $c_j V(t-a_j)$, including time derivatives in a fixed enumeration and including the $L^2$ norm, are at most $2^{-j}$. This is possible since $b_j>a_j$. No such requirement is needed for the possible last unbounded interval. Set

$$
(u,B)(t,x)=\sum_j c_j V(t-a_j,x).
$$

The coefficients are summable and on every compact space-time set all derivatives of the translates are uniformly bounded, since negative arguments give zero. This proves joint smoothness. At a fixed time, all earlier intervals except at most one have ended. For all sufficiently large indices from these ended intervals the seminorm bounds apply. Thus every slice and every time derivative is Schwartz.

On a compact subinterval of a single gap the same bounds apply uniformly to all earlier intervals. The term belonging to that gap, if present, is uniformly Schwartz there and future terms vanish. At a left endpoint $a_j\in K$, the earlier terms remain uniformly bounded in $L^2$ all the way down to $a_j$ from within the gap, by the same tail bound and finitely many positive-time estimates. The term $c_j V(t-a_j)$ has norm tending to infinity. The reverse triangle inequality prevents cancellation. The unboundedness set is closed and contains a dense subset of $K$, proving equality.

One may add a regular heat evolution of any common compactly supported smooth solenoidal initial field in the equal-diffusivity case, or of any two smooth compactly supported vertical fields in the planar case. The cancellations persist. This gives the same exceptional sets for those nonzero data.
