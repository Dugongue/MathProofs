# Finite tests for the Lieb–Oxford and uniform gas constants

This informal proof gives a terminating search in the event of a strict gap. The universal inequality needed for equality remains open.

For a point law of intensity $\rho$ put

$$
D(\rho)=\frac12\iint\frac{\rho(x)\rho(y)}{|x-y|}\,dx\,dy,\quad
G=D(\rho)-\mathbb E\sum_{i<j}|x_i-x_j|^{-1},\quad F=\int\rho^{4/3}.
$$

Let $C$ be the supremum of $G/F$ over all fixed positive particle numbers in three dimensions, with $\rho\in L^1\cap L^{4/3}$. Write $U=-e_{\rm UEG}$ for the unit-density thermodynamic gain per volume. Thus $U\le C$ by taking canonical cubes. We use [Lewin, Lieb and Seiringer, Theorems 2.6 and 3.1 and Lemma 4.3](https://arxiv.org/pdf/1705.10676) for thermodynamic limits and Graf–Schenker localization.

## A rational interval for the gas

For integer $L\ge3$ put

$$
T=\{0<x_1<x_2<x_3<L\},\quad V=L^3/6,\quad B=2L^2,\quad h=L^{-5}.
$$

Let $U_T$ be the supremum of $G/V$ at intensity $1_T$ with random particle number. Then

$$
U_T\le U\le U_T+\frac{3(1+\sqrt2)}{4L}<U_T+2/L.
$$

Six isometric copies tile a cube and independent unions add gains exactly. Tiling arbitrarily large cubes and using the grand-canonical limit proves the first bound. Conversely restrict a canonical unit-density cube law to randomly placed and rotated copies of $T$. Graf–Schenker bounds its gain by the integral of restricted gains over translations and normalized rotations divided by $V$, plus $N S/(8V)$ where $S=L^2(1+\sqrt2)$ is the surface area. Indeed the normalized rotation-averaged overlap $H(r)$ has right derivative $-S/(4V)$ at zero. Each face loses its area times the positive normal displacement to first order, with mean positive direction cosine $1/4$. The positive definite remainder $(1-H(r))/r$ contributes at most half its diagonal per particle by positivity on the centered empirical measure. For a cube of side $R$, interior placements have gain at most $VU_T$ and translation volume at most $R^3$. Here $U_T\ge0$ by a Poisson law. Boundary placements have volume $O_L(R^2)$ and gain at most $D(1_T)$. Divide by $R^3$ and let $R$ tend to infinity.

Partition $T$ by the cubic mesh $s=h/6$. Retain positive-volume intersections with volumes $v_i$ and parent cube centers $z_i$. Volumes are rational by subdivision along coordinate orders. Set

$$
d_{ij}=s(2+\lceil |z_i-z_j|/s\rceil),\qquad c_{ij}=1/d_{ij}.
$$

For any two points in those cells, including the same cell, their distance $r$ satisfies $r\le d_{ij}\le r+h$ by the triangle inequality. All ceilings can be computed by integer comparisons.

For an integer occupation vector $a\ge0$ set

$$
P(a)=\frac12\sum_{ij}c_{ij}a_i(a_j-\delta_{ij}),\qquad
D_-(v)=\frac12\sum_{ij}c_{ij}v_i v_j .
$$

Minimize $\mathbb E P(a)$ subject to $\mathbb E a=v$ and $\sum a_i\le\lfloor1+(2L+h)B\rfloor$ in every row. Denote the optimum by $p$. This finite rational linear program gives

$$
q=\frac{D_-(v)-p}{V},\qquad
\boxed{q-hB^2\le U\le b_L:=q+13hL+2/L}.
$$

In particular the width is at most $7/L$.

**Why the cutoff works.** First drop the cutoff. Independent Poisson counts give cost $D_-(v)$. Since $P(a)\ge n(n-1)/(2(2L+h))$ for $n=\sum a_i$, a minimizing sequence has bounded second moments of $n$. Tightness, uniform integrability of first moments and lower semicontinuity give a minimizer. For support rows $a,b$ and $a_i>0$, transfer one particle from $a$ to $b$ on equal small portions of their weights. This preserves all means, even when two portions of the same atom are used. Optimality implies

$$
\sum_j c_{ij}(a_j-\delta_{ij})\le\sum_j c_{ij}b_j .
$$

Average over $b$. For any $x$ in cell $i$, the right side averages to at most $\int_T |x-y|^{-1}dy\le (\pi/2+1/3)L^2<B$, splitting at radius $L/2$. This proves the cutoff and shows every occupied pair has $d_{ij}\ge1/B$. Summing removal costs also gives $2p\le BV$.

**Rounding errors.** Projecting a continuum law gives expected pair cost at least $p$ by the unrestricted characterization. Conversely sample independent uniform points in the prescribed cells of an optimal row and randomize their labels. The intensity is exactly $1_T$. Since $hB\le1/2$, each occupied pair costs at most $(1+2hB)c_{ij}$. The excess is at most $hB^2V$ in expectation. Finally

$$
0\le D(1_T)-D_-(v)
\le \tfrac12 hV\int_{|z|\le2L}|z|^{-2}dz
=4\pi hLV<13hLV .
$$

Combining these inequalities proves the enclosure.

## A finite comparison at each integer

Use a separate witness mesh of side $t=2^{-j}$ for each $0\le j\le L$ in $[-L,L]^3$. Recompute $d,c,D_-$ on these cubes with $s=t$ and distance error $6t$. Keep $b_L$ unchanged.

Consider all lists of $L$ equally likely rows, each containing the same number $1\le N\le L$ of points. Require every occupied pair in each row to have $d_{ij}>12t$. Write $w$ for the mean occupation vector and $P_+$ for the average pair sum using costs $1/(d_{ij}-6t)$ on occupied pairs. Test

$$
\boxed{D_-(w)-P_+\ \le\ b_L\sum_i t^3(w_i/t^3)^{4/3}.}
$$

This is a finite algebraic comparison. **Equality $C=U$ holds if and only if every list passes at every scale and every $L$.** A failed test certifies a strict gap. It suffices to supply the list and a feasible rational dual lower bound for $p$ that still gives failure when substituted for $p$. Dual feasibility amounts to checking $\alpha+\lambda\cdot a\le P(a)$ on the finite cutoff rows, giving the lower bound $\alpha+\lambda\cdot v$.

For necessity, independent uniform sampling within cells gives exactly the displayed denominator and at least the left side as gain. For sufficiency suppose $C>U$. Choose a fixed-count law with strict excess and finite pair energy. Condition on all points lying in a growing box and all pair distances exceeding a decreasing positive threshold. The events increase to full measure. The resulting densities converge in $L^1$ and $L^{4/3}$ by domination by twice the original density eventually, and pair energies converge by integrability. Hartree energies converge by interpolation and the Hardy–Littlewood–Sobolev inequality. Fix a bounded, separated law retaining strict excess.

Project onto a fine dyadic mesh. The density averages converge in both norms. The lower Hartree sum converges by dominated convergence applied to the original density product and kernels bounded by the Coulomb kernel. By positive separation, the upper pair costs converge uniformly on the support and eventually satisfy the distance restriction. Fix a scale retaining strict excess with these rounded quantities. Approximate the finitely many row probabilities by rational weights preserving their sum. All functionals are continuous in these weights. Choose $L$ arbitrarily large along multiples of their common denominator. Repetition realizes the law exactly and $b_L\to U$, forcing a failed test.

The procedure gives no finite stopping rule in the equality case. Its enumeration cost can be very large even at the first scale.
