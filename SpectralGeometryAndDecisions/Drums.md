# Prescribing joint Weyl remainders on a single Jordan drum

## The results

Fix $1<D<2$. Put $A_t=\operatorname{diag}(\sqrt t,1/\sqrt t)$ for $1\le t\le 2$. For a bounded planar domain $\Omega$ of area $V$, let $N_t(R)$ count Dirichlet eigenvalues of $A_t\Omega$ at most $R^2$, with multiplicity. Equivalently work on $\Omega$ with the divergence form operator of constant matrix $\operatorname{diag}(1/t,t)$. Use the normalized remainder

$$
F_R(t)=R^{-D}\left(N_t(R)-VR^2/(4\pi)\right).
$$

**Finite measurements.** Given any distinct $t_1,\ldots,t_d$ in this interval, there is a nonempty open ball $B\subset\mathbb R^d$ such that every nonempty compact connected subset of $B$ is exactly the cluster set at infinity of $(F_R(t_i))_{i=1}^d$ for a single bounded Jordan domain. In particular some measurements may have prescribed constant second coefficients while others oscillate independently within a box. For $d=1,t_1=1$ this gives nonexistence of the ordinary second coefficient on a Minkowski measurable Jordan drum.

**Whole profile.** There is a fixed affine copy of the Hilbert cube in the space of continuous functions on $[1,2]$ such that every nonempty compact connected subset of this copy is exactly the set of uniform subsequential limits of $F_R$. The profiles at finite $R$ can have jumps. Their distances in supremum norm to this compact set tend to zero. Consequently any compact connected metrizable space occurs up to homeomorphism as a profile limit set.

All constructions can share the same area, the same block bounding boxes at each scale, and the same leading inner and full tube volumes for each $t$ throughout $[1,2]$. Both Minkowski dimensions are $D$ with positive finite contents and the boundary has Hausdorff dimension one. Even the inner tube volumes of the disconnected rooms before joining are identical at every radius for each $t$.

The starting point is Y. Endo, [Counterexamples to the modified Weyl–Berry conjecture on simply connected fractal drums](https://arxiv.org/abs/2612.17027), particularly Theorem 2.1 and Section 3. Endo obtains two Jordan domains with different second coefficients. We use the same principle of grids connected by small windows. The changes here are pairwise conservation of lengths, varying distributions on sliding scale ranges and simultaneous separation under area-preserving metric changes. Endo's fixed-generator theorem does not directly cover the varying rooms. We give the bracketing and passage argument for this setting. For earlier spectral zeta comparisons see M. L. Lapidus and C. Pomerance, *Counterexamples to the modified Weyl–Berry conjecture on fractal drums*, Math. Proc. Cambridge Philos. Soc. 119 (1996).

## 1. Geometry with a conserved pair

Take the length interval $I=[2,4]$. Every room of scale $r$ has height $r$ and length $rx$ with $x\in I$. Consecutive rooms are paired with lengths $r(3-u),r(3+u)$ for some $0\le u\le1$. Choose an integer $q>(D-1)/(2-D)$, put $M_n=2n^q$, $m_n=M_n^2$, $J_n=\sum_{j\le n}m_j$, $r_n=J_n^{-1/D}$ and $J_0=0$. Each block has $M_n$ rows of $M_n$ rooms and scale $r_n$. Thus

$$
r_n\asymp n^{-(2q+1)/D},\qquad
\sum_n M_n r_n<\infty.
$$

Separate neighboring rooms and rows by gaps $g_n=r_n 2^{-n-5}$. Row lengths including gaps are identical by pairing. Arrange the bounding rectangles side by side along a common baseline with interblock gaps $h_n=r_{n+1}2^{-n-5}$. These widths, heights and separations are independent of every pair choice. The boxes accumulate at one point and have summable perimeters.

Connect horizontal neighbors by square passages of side $g_n$ at mid-height. Connect vertically adjacent rows only through their first rooms by squares of side $g_n$ centered at horizontal distance $r_n$ from the left edge. Join consecutive blocks by a square of side $h_n$ at height $r_{n+1}/2$ through their bottom rows. Include each passage interior and the relative interiors of its two end windows. Every window lies strictly within a room side. Distinct passage closures are disjoint. The sum of all passage side lengths is finite. The area is independent of the choices, since each pair has area $6r_n^2$ and passage areas are fixed.

For each finite block the room adjacency with passages is a tree. Attaching a new rectangle by one passage along two subintervals of edges preserves a polygonal disk. On each intermediate block removal of the incoming and outgoing window interiors leaves two simple boundary arcs. Concatenate them using the two passage sides, matching upper ends to upper ends and lower to lower in the order determined by the planar disk. Equivalently follow the two boundary paths from the first outgoing window in each finite prefix. Earlier segments stay unchanged. Each infinite path tends to the accumulation point since tail boxes have total width and maximal height tending to zero. The paths meet only there, and the complementary arc of the first block completes a simple closed curve. Away from the accumulation point local finiteness identifies this curve with the boundary. The open domain is connected and bounded, hence is the Jordan interior. Countably many segments and one point give Hausdorff dimension one.

## 2. Interior and exterior parallel volumes

A room after applying $A_t$ has side lengths $\sqrt t\,xr,r/\sqrt t$. Its inner strip of thickness $\epsilon$ has area

$$
xr^2-(\sqrt t\,xr-2\epsilon)_+(r/\sqrt t-2\epsilon)_+ .
$$

The first side is always at least the second. Thus the expression is affine in $x$ on $I$ for every fixed $r,t,\epsilon$. Summation over pairs gives exactly the same value as using $x=3$ everywhere. For $r=1$ write this latter expression as $v_t(\epsilon)$. The interior tube volume divided by $\epsilon^{2-D}$ tends to

$$
D\int_0^\infty v_t(z)z^{D-3}\,dz.
$$

Indeed enumerate rooms in order, with scale $\ell_j=r_n$ for $J_{n-1}<j\le J_n$. Uniformly in the tail $\ell_j=j^{-1/D}(1+o(1))$, since $J_{n-1}/J_n\to1$. In the normalized sum use the variable $y=j\epsilon^D$. On compact subintervals of $(0,\infty)$ it is a Riemann sum with integrand $y^{-2/D}v_t(y^{1/D})$. The bound $v_t(z)\le C\min(z,1)$ gives integrable power bounds at both ends, also for the discrete tails by comparison with sums of powers. Substitution gives the formula. It is positive and finite.

Passages add at most $\epsilon$ times their total perimeter to the strip area. Deleting a window from the boundary can remove strip points only where a nearest boundary point was inside that window. Inside each incident rectangle these points lie in a strip of the window width and depth $\epsilon$. Thus joining changes the interior volume by $O(\epsilon)$ uniformly.

For the exterior strip, the union of the bounding boxes together with the interblock passage closures and their limit point has exterior tube area $O(\epsilon)$. For example the union of their boundary curves is contained in a connected rectifiable path of finite length by traversing the common baseline and making excursions around the boxes and the interblock rectangles. A path of length $L$ needs at most $2+L/\epsilon$ balls of radius $2\epsilon$ to cover its $\epsilon$-neighborhood. Inside a box the gaps have total area at most $C m_n r_n g_n$. For $n\le N$ bound the exterior strip there instead by $C\epsilon m_n r_n$ per block when $r_n\ge\epsilon$, using the sum of the room and passage perimeters and the corner disks. When $r_n<\epsilon$ use the entire box area $O(m_n r_n^2)$. For the first bound, an exterior point inside a box near another block can also be counted in the strip along its box edges. Taking $N=\lceil 4\log_2(1/\epsilon)\rceil$, the first $N$ blocks cost at most $\epsilon$ times a fixed polynomial in $N$, and the remaining gaps have total area $O(2^{-N})$. Both contributions are $o(\epsilon^{2-D})$. The estimates hold throughout the bounded family of stretches. This proves the tube assertions with the convention of dividing by $\epsilon^{2-D}$.

## 3. The scale schedule

Write $\mathcal P$ for the probability measures on $[0,1]$ with their weak topology. Use the bounded Lipschitz metric, which is convex under mixing. Let $K\subset\mathcal P$ be nonempty, compact and connected.

There is a path $b:[0,\infty)\to\mathcal P$ with cluster set $K$ such that for every fixed $L$,

$$
\sup_{|h|\le L}d(b(s+h),b(s))\longrightarrow0
\quad (s\to\infty).
$$

For each integer $k\ge1$ visit a finite $1/k$-net of $K$ by chains of steps less than $1/k$ in $K$, beginning and ending at one fixed point. Such chains connect any two points by connectedness, since each chain component is relatively open and closed. Allow a repeated point at each stage. Interpolate by convex combinations on consecutive unit intervals. Distances of the segments to $K$ tend to zero and the speeds tend to zero. This includes continua with no nonconstant internal paths.

In block $n$ choose the empirical distribution of the $m_n/2$ pair parameters to approximate $b(\log J_n)$ with error tending to zero. Partition into $\lfloor\sqrt{m_n/2}\rfloor$ nearly equal intervals, round the masses to multiples of $2/m_n$ with total preserved and place atoms at representatives. Both rounding and transport errors tend to zero. Denote the empirical distribution by $\nu_n$. On any scale band

$$
0<\alpha\le J_n/R^D\le\beta<\infty
$$

the distance from $\nu_n$ to $b(\log R^D)$ tends uniformly to zero. This is the only slow variation used in the spectral calculation.


## 4. Uniform spectral averaging with shrinking windows

Let $n(t,x,z)$ count the positive integer pairs $(k,l)$ with

$$
\pi^2\left(k^2/(tx^2)+tl^2\right)\le z^2.
$$

This is the unit-scale room count. Put $f(t,x,z)=n(t,x,z)-xz^2/(4\pi)$. Its absolute value is at most $Cz$ for $z\ge1$ by lattice squares along the ellipse boundary, and at most $Cz^2$ for $0<z\le1$ by the uniform positive lower edge. All such constants can be taken uniform on the two compact parameter intervals.

Dirichlet cuts at the windows give a lower bound on the count of the connected domain. Allowing independent traces across each window gives an upper bound with Neumann conditions there and Dirichlet elsewhere. These are direct-sum form comparisons. Extension by zero of functions with Dirichlet cuts gives the first inclusion. Restriction of compactly supported smooth functions and form closure gives the second. All comparisons include multiplicities.

For a passage of length $d$ and width $w$ after stretching, the end conditions in the upper problem allow longitudinal index zero while the transverse index stays positive. In either problem the error from the area term is at most $C R(d+w)$. Indeed for $Rw<\pi$ the count is zero and the area term is at most $C Rd$. Otherwise the elementary lattice estimate in a quarter ellipse has error $O(1+Rd+Rw)$ and the constant is absorbed. Passage errors therefore sum to $O(R)$.

For rooms rescaled to unit height before stretching, the mixed eigenvalues with the window set of block $n$ converge to the corresponding Dirichlet ones, uniformly in room and stretch for each fixed eigenvalue index. Here are details. The total normalized window length per room tends to zero. On the fixed unit square the forms are diagonal uniformly elliptic constant forms after a linear change and cancellation of the constant mass factor. Along any subsequence the coefficients have a convergent subsequence. The first $k$ orthonormal mixed eigenfunctions have bounded $H^1$ norms by the Dirichlet upper bound. By weak compactness, Rellich compactness and compactness of the trace into boundary $L^2$, extract limits orthonormal in $L^2$ with zero boundary traces. For the latter assertion, the traces are supported on sets of vanishing length, hence a strong limit must vanish. Lower semicontinuity on each fixed linear combination gives the lower min–max inequality in the limit. The upper one follows by Dirichlet trials. This proves the stated uniform convergence, including a uniform positive first eigenvalue for late blocks. Initial rooms have Dirichlet boundary on an open segment and positive first eigenvalue as well.

Thus the upper direct sum has compact resolvent since the first room energies grow at least as a positive multiple of $r_n^{-2}$ and passage energies at least as $\pi^2/w^2$. For large $z$ the mixed counts are sandwiched between full Neumann and Dirichlet counts, with the same $O(z)$ remainder. For small $z$ they vanish below a uniform threshold. These bounds allow us to treat the window error by the same limiting measure as the area-subtracted count.

For a probability $\mu$ on the pair parameters let $\sigma_\mu$ be the distribution of $3-u$ and $3+u$ with equal probabilities conditional on $u$ of law $\mu$. Define

$$
\Phi(\mu)(t)=
D\int_{I}\int_0^\infty f(t,x,z)z^{-D-1}\,dz\,d\sigma_\mu(x).
$$

We claim that

$$
\sup_{1\le t\le2}|F_R(t)-\Phi(b(\log R^D))(t)|\longrightarrow0.
\tag{1}
$$

To prove this take any sequence $R\to\infty$ and parameters $t_R$. Pass to a subsequence with $t_R\to t_*$ and $b(\log R^D)\to\mu$. Give mass $R^{-D}$ to each room at $(J_n/R^D,x)$ with its actual length parameter $x$. On every compact band in the first variable these measures converge weakly to $dy\,d\sigma_\mu(x)$. Indeed each block contributes a right-endpoint Riemann weight $m_n/R^D$, and $m_n/J_n\to0$. For a continuous test, uniform continuity and the uniform weak approximation on the band prove the assertion, including the two possibly partial end blocks.

At this point the rescaled frequency is exactly $z=y^{-1/D}$. On the band only a fixed finite number of eigenvalues can contribute, by the full Neumann comparison. For each one the discontinuity set in $(y,x)$ at $t_*$ is a graph of a continuous function of $x$, hence has zero product measure even for atomic $\mu$. Ordering the continuous eigenvalues with multiplicity preserves continuity. Outside arbitrarily small closed neighborhoods of these graphs the indicators agree eventually, including for the mixed inequalities by uniform eigenvalue convergence. The upper limit of the masses of those neighborhoods is bounded by the limiting mass, which tends to zero as they shrink. This proves convergence of both counts after area subtraction on the band.

The two tails are uniformly negligible as the band expands. The absolute bounds there are multiples of $y^{-1/D}$ at zero and $y^{-2/D}$ at infinity. Right-endpoint sums of the decreasing powers are controlled by their integrals, taking the first interval in the large-$y$ tail from at least half its endpoint for sufficiently large $R$. Both integrals converge at the relevant ends. The substitution $y=z^{-D}$ gives $\Phi(\mu)(t_*)$. The passage error tends to zero after normalization. The same zero-mass graph argument with dominated tails proves joint continuity of $(\mu,t)\mapsto\Phi(\mu)(t)$, hence continuity into supremum norm by compactness. The subsequence argument proves (1). In particular the exact uniform cluster set is $\Phi(K)$.


## 5. Spectral separation

Set $s=D/2$ and use the positive quadrant zeta function

$$
Z(a,s)=\sum_{k,l\ge1}\big((k/a)^2+l^2\big)^{-s}
$$

continued from $\Re s>1$. For a single room the integral in $\Phi$, including its factor $D$, equals

$$
\pi^{-D}t^{-s} Z(tx,s).
\tag{2}
$$

Indeed for $\Re s>1$ integrate the counting function against $2s z^{-2s-1}$. On $[1,\infty)$ subtract the leading area term and add back its meromorphic integral. For $1/2<\Re s<1$ this latter integral is exactly the negative integral of that term on $(0,1)$. The remainder estimates above justify continuation and give (2).

Here is the feature of the zeta function needed for independence. Suppressing $s$ on the left, one has for $a>0$

$$
Z(a)=A+Ba+E(a),\qquad
E(a)>0,\quad \lim_{a\to\infty} a^{-1}\log E(a)=-2\pi.
\tag{3}
$$

All terms are real analytic for $a>0$. For completeness apply the Gaussian Poisson identity to the $k$ sum in the Mellin integral. The zero frequency and the missing $k=0$ term give respectively

$$
B=\frac{\sqrt\pi\,\Gamma(s-1/2)}{2\Gamma(s)}\zeta(2s-1),
\qquad A=-\tfrac12\zeta(2s).
$$

The remaining contribution is

$$
E(a)=\frac{a\sqrt\pi}{\Gamma(s)}
\sum_{j,l\ge1}\int_0^\infty v^{s-3/2}
\exp(-l^2 v-\pi^2j^2a^2/v)\,dv .
$$

The initial calculation is absolutely convergent for $\Re s>1$. The latter series is locally normally convergent also for $1/2<\Re s<1$, including a small complex neighborhood of each positive $a$ with $\Re(a^2)>0$. To check the decay, substitute $v=(\pi ja/l)w$. The exponent is $-\pi jla(w+1/w)$. For $a\ge1$ factor out $\exp(-2\pi jla)$ and bound the remaining integral by the one at $jla=1$ with the minimum subtracted. The power prefactor grows at most polynomially and the double sum is bounded by a polynomial in $a$ times $\exp(-2\pi a)$. Restricting the first integral to $1\le w\le1+a^{-1/2}$ gives a reverse bound with polynomial loss. The same estimates with real parts give the asserted local convergence. Finally interchange the two indices to obtain

$$
Z(a)=a^D Z(1/a).
\tag{4}
$$

Write $\psi_t(u)=\Phi(\delta_u)(t)$. For any distinct positive $t_i$ in the allowed interval the functions $1,\psi_{t_1},\ldots,\psi_{t_d}$ are linearly independent on $[0,1]$. Suppose otherwise. By (2) and real analyticity, a linear combination of the functions

$$
Z(t_i x)+Z(t_i(6-x))
$$

is constant for $0<x<6$. Thus the combination of $Z(t_i x)$ alone extends analytically to zero. By (3) and (4) this combination is a linear combination of $x^D$, $x^{D-1}$ and the flat remainders $(t_i x)^D E(1/(t_i x))$. The two nonintegral powers must have zero coefficients, as follows successively by comparing the Taylor terms through order two. The remaining sum is smaller than any power, so its analytic extension vanishes identically near zero. If any coefficient is nonzero, the term with largest such $t_i$ dominates all others exponentially by (3), a contradiction.

## 6. Finite-dimensional and infinite-dimensional prescription

The vectors $(\psi_{t_i}(u))_{i=1}^d$ therefore span affinely. Select $d+1$ affinely independent ones and take a ball in the interior of their simplex. Barycentric coordinates lift any compact connected subset of the ball continuously to probabilities on those $d+1$ parameters. Apply (1) to this lift. This proves the finite assertion, including the case of just the ordinary Dirichlet spectrum. For example in dimension two take a vertical segment inside the ball with $t_1=1$. The unstretched drum has a second coefficient while the stretched one has a nondegenerate interval of subsequential coefficients.

For the infinite assertion set $u_j=1/j$ and take

$$
\mu_\xi=\sum_{j\ge1}2^{-j}
\big(\xi_j\delta_{u_j}+(1-\xi_j)\delta_0\big),
\qquad \xi\in[0,1]^{\mathbb N}.
$$

The map $\xi\mapsto\Phi(\mu_\xi)$ is continuous and affine. To prove injectivity suppose two images coincide on $[1,2]$. Their difference continues analytically to all $t>0$ by the locally uniform bounds in (3), since all lengths lie in $I$. The affine terms cancel by equality of mass and mean length. If $j$ is the first differing coordinate, the smallest length in the signed difference is $3-u_j$ with nonzero mass. The remaining lengths are at least $3-u_{j+1}$, strictly larger. As $t\to\infty$, (3) makes their combined contribution exponentially smaller than the first one, since total variation is bounded. This contradicts equality. Compactness now gives a homeomorphism onto the image. Every compact metric space embeds in the Hilbert cube by bounded distance coordinates to a countable dense set. Pull back the desired continuum and apply (1).

These are exact cluster sets, without a convex hull operation. The distinction is important for nonconvex continua such as circles. The proof uses connected chains between successive visits and requires no convexity of the requested limit set.
