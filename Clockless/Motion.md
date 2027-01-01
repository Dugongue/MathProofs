# Unknown clocks, viscosities and moving observation points

In each trial of an unforced three-dimensional Navier–Stokes experiment, draw an initial field, a clock rate, a starting point and a velocity of the sensor. Observe only the **mean vertical velocity**, with no labels on the individual trials. All initial fields are horizontal. Their vertical heat response vanishes everywhere.

A moving point creates a genuine ambiguity. At time $t$ one sees the position $z+tw$, never the pair $(z,w)$ separately. We construct a fluid family for which the mean record recovers **all the joint position laws that could possibly be observed**, separately for each clock rate. The rates form an arbitrary unknown finite set. The sensor velocities can have a continuous distribution in a prescribed plane, with an exponential moment. Starting positions are unrestricted, and the random variables need not be independent.

For a sensor moving parallel to a fixed line this gives the whole joint law, apart from trials with zero input. For planar velocities we give distinct smooth position-velocity distributions with identical data even if the entire observation procedure is changed to other fields. On the unit parameter sphere the same result holds with an unknown random viscosity and clock rate, both possibly continuously distributed, provided their product takes finitely many values.

## 1. Exact observation equivalence

Let $E$ be the real Hilbert space of square summable sequences and $B$ its closed unit ball with the weak topology. Consider the horizontal solenoidal linear families $L$ of [the stationary sensor theorem](../UnlabelledSampling/Sensor.md), denoted below by S. Thus the data are $Lx$ with $x\in B$, the norm into $H^{1/2}(\mathbb R^3)$ is sufficiently small, and the operator norms

$$
\|L\|_{[b]}=\sup_{x\in B}\|e^{b|D|}Lx\|_2,\qquad b=1,2,\ldots
$$

are finite. Let $u_x$ be the global solution for viscosity one. Fix a two-dimensional linear subspace $W\subset\mathbb R^3$.

Let $\mu$ be a finite real signed Borel measure on

$$
(0,\infty)\times B\times\mathbb R^3\times W ,
$$

with coordinates $(a,x,z,w)$, supported on finitely many values of $a$ and satisfying $\int e^{\sigma|w|}\,d|\mu|<\infty$ for some $\sigma>0$. Define

$$
V_\mu(t)=\int u_{x,3}(at,z+tw)\,d\mu,\qquad
\Pi_t(a,x,z,w)=(a,x,z+tw).
$$

Velocity is measured per unit of the displayed time $t$. Put $\mu^*=\mu|_{\{x\ne0\}}$. Finite differences of probability laws are included, with no advance knowledge of the combined list of clock rates.

**Theorem 1.** There is a dense countable intersection of open sets of families $L$ for which, simultaneously for every such $\mu$, the following are equivalent.

1. $(\Pi_t)_*\mu^*=0$ for every real $t$.
2. $V_\mu(t)=0$ for all positive $t$.
3. $V_\mu^{(d)}(0)=0$ for all sufficiently large integers $d$.

When these conditions fail, $V_\mu$ has infinitely many nonzero right derivatives at zero and for some $d\ge1$, $c\ne0$,

$$
V_\mu(t)=ct^d+o(t^d)\quad(t\downarrow 0).
\tag{1}
$$

Hence any sequence of observation times tending to zero suffices for identification modulo condition 1, even with errors smaller than every power of the sampled time. The same holds for exact averages against any sequence of probability measures carried on $(0,b_j]$ with $b_j\downarrow 0$. If the velocities are bounded, the exact record on any positive time window suffices as well.

The topology is given by the displayed operator norms. The generic conclusion holds also within the space with the additional radial energy condition

$$
\|\widehat{Lx}(r\,\cdot)\|_{L^2(S^2)}=A(r)\|x\|\quad\text{at almost every radius}
\tag{2}
$$

and within the space with any prescribed sufficiently small band-limited map fixed on a low-frequency ball, with both conditions if compatible. Thus one can keep the initial fields spatially entire, with identical spectra on the unit sphere and a scaled kinetic isometry. One family works for any countable list of prescribed planes, with the theorem applied separately in each plane. Section 7 describes identifiability of the individual variables. Section 8 allows three-dimensional velocities under regularity in just one starting-position coordinate.

## 2. The derivatives containing at least $n$ factors of velocity

We use the regularity and interaction formulas of S, §2, and [the ordered-tree argument](../UniversalSampling/Entire.md), §§2–3. We detail how motion and a clock rate enter them.

Write $v_x(t,z)=u_{x,3}(t,z)$. The data have bounds in every Sobolev norm. For each fixed number of time and spatial derivatives, high-order Sobolev local existence and the equation give continuous derivatives uniformly bounded in $x,z$ through time zero on a common short interval. For a compact positive range of $a$, the derivatives of $v_x(at,z+tw)$ through order $d$ therefore cost at most $C_d(1+|w|)^d$. These statements follow also from the mild iteration in $H^s$, $s>3/2$, using the heat derivative cost $C(t-\tau)^{-1/2}$ for products and losing at most two spatial orders per time derivative. The exponential moment permits differentiation of $V_\mu$ at zero to all orders.

For bounded velocities the sector estimate of S for small data gives positive-time analyticity even after integration. Indeed on a small disk about any fixed positive time, the Fourier envelope has weight $\exp(\sqrt{|at|}\,|\xi|)$ in the sector $|\arg t|<\pi/4$. Substitution of the complex location $z+tw$ costs at most $\exp(|\operatorname{Im}t|\,|w|\,|\xi|)$. Shrinking the disk leaves a positive exponential weight uniformly for the finite clock list and bounded $w$. The identity theorem and (1) then give the window assertion.

Put

$$
J_{d,\ge n}^a(x,z,w)=
\sum_{\ell=n}^d {d\choose\ell} a^{d-\ell}
(w\cdot\nabla_z)^\ell \partial_t^{d-\ell}v_x(0,z)
\tag{3}
$$

with an empty sum zero. At $n=0$ this is the observed derivative. The plan is to separate the clocks in (3) and obtain, at each successive $n$, the spatial Fourier tests multiplied by $(\zeta\cdot w)^n$. The lower powers of velocity will vanish upon integration by the preceding steps.

For use below recall the tree formula. With the Fourier inversion convention $\int e^{i\xi\cdot z}\widehat f(\xi)\,d\xi$, the projected derivative symbol is

$$
\mathcal M_\xi(v,v')=-i(\xi\cdot v)P_\xi v',\qquad P_\xi\text{ the projection off }\xi ,
$$

extended by zero at $\xi=0$. For a polynomial of derivatives at zero expand the mild equation in ordered binary trees. A tree with $k$ leaves has frequency at a vertex equal to the sum of descendant frequencies and vector factor given by composing these symbols. For a legal time order, start at the root and split one available vertex into its children at each step, latest time first. Let $E_i$ be the sum of squared lengths of the resulting $i$ frequencies, for $1\le i\le k$. Before motion, the time factor at clock $a$ for the derivative polynomial $P$ is

$$
\frac{a^{k-1}}{2\pi i}\oint
\frac{P(y)}{\prod_{i=1}^k(y+aE_i)}\,dy .
\tag{4}
$$

Indeed integrating the successive time gaps gives the convolution of the heat exponentials with those rates, times $a^{k-1}$. The transform of the convolution is the reciprocal product, whose expansion at infinity gives the derivatives. This includes coincident poles and vanishes for $k>\deg P+1$. For each tree shape the sum over time orders of the products of symbol costs is at most the sum of leaf lengths raised to $k-1$, since the available vertices at each split have disjoint leaf sets.

Use a large frequency scale $\lambda$ and set $\rho=1/\lambda$. For $U_x(s,y)=\lambda^{-1}u_x(s/\lambda^2,y/\lambda)$ the moving observation in scaled variables is $U_{x,3}(as,\lambda z+\rho s w)$. An output of scaled frequency $\xi$ contributes the factor

$$
e^{i\lambda\xi\cdot z}\exp(i\rho^2 s\chi),\qquad \chi=\lambda\xi\cdot w .
$$

Given a filter polynomial $p$, let $P$ be its $n$-fold primitive with zero integration constants, taking $P=p$ if $n=0$. In (4) retain only the terms of $P(y+i\rho^2\chi)$ of degree at least $n$ in $w$, and divide by $\rho^{2n}$. Taylor's integral formula replaces the numerator by

$$
\mathcal P_n(y,\chi)=
\begin{cases}
p(y),& n=0,\\
\displaystyle\frac{(i\chi)^n}{(n-1)!}
\int_0^1(1-\theta)^{n-1}p(y+i\theta\rho^2\chi)\,d\theta,&n>0 .
\end{cases}
\tag{5}
$$

This is precisely a real linear combination of (3) on the original data, including the scaling factors $\lambda^{-1-2d}\rho^{-2n}$ on the coefficients of $P$. The coefficients are common to all clocks.

## 3. Separating an arbitrary finite list of clocks

Fix $m\ge3$, the degree of the parameter power to be inserted, and $q\ge1$, the number of distinct clocks. We work uniformly on a compact set $\mathcal A$ of lists $(a_1,\ldots,a_q)$ bounded above, bounded away from zero, and separated by a common positive gap. We will use more than $q^2$ blocks of parallel nominal frequencies, all along a unit normal $e$ to $W$.

For each block $b$ take $r=m-1$ positive numbers $A_{b,i}$, **jointly algebraically independent over all blocks**, and put $S_b=\sum_i A_{b,i}$. The types in that block are

$$
A_{b,1} e,\ldots,A_{b,r}e,-S_b e
$$

with either sign allowed. Call the last type special and put $E_b=S_b^2+\sum_i A_{b,i}^2$. Form the finite set $\mathcal R$ of rates of all lists of at most $m$ signed types from arbitrary blocks with repetitions. A rate is the sum of squared lengths of the vector sums of groups in an arbitrary partition of the list. Include zero. Extra zero leaves do not change this set.

**Rate lemma.** If a nonzero rate is proportional as a polynomial to $E_b$, it equals $E_b$ and requires all $m$ types in block $b$ once each, in separate groups, up to signs. Further, for a fixed number $c>0$, $c\ne1$, there is at most one block $b$ with $c E_b\in\mathcal R$.

For the first assertion write each group sum along $e$ as an integer linear combination of all the $A_{b,i}$. Variables outside block $b$ have zero diagonal coefficient in a proportional rate, so their coefficients in every group vanish. In block $b$ let the integer coefficient vectors be the rows of $D$. Proportionality says

$$
D^{\mathsf T}D=c(I_r+\mathbf{1}\mathbf{1}^{\mathsf T}).
$$

Here $c$ is a positive integer by the off-diagonal entries since $r\ge2$. Every nonzero row uses at least one leaf, so there are either $r$ or $r+1$ such rows by rank. A single leaf in the block gives a signed coordinate vector or the signed all-ones vector. Every square maximal minor from such rows has magnitude at most one, since two all-ones rows are dependent and expansion along coordinate rows handles the rest. With $r+1$ rows every row is a singleton, so Cauchy–Binet bounds the determinant by $r+1$. With $r$ rows at most one can involve two leaves, so multilinearity bounds the determinant of $D^{\mathsf T}D$ by four. But that determinant equals $c^r(r+1)$, excluding $c\ge2$.

When $c=1$ each column has exactly two entries $\pm1$, and different columns have scalar product one. Their two-element supports are distinct and pairwise intersect in one place. Such a family is a star or a triangle. Indeed a third edge missing the common vertex of two intersecting edges must join their other endpoints, and then no fourth distinct edge meets all three. The triangle would require $r=3$ and three rows each with support size two. Each needs at least two leaves, impossible with $m=4$. A star uses $r+1=m$ rows. These are singletons and the off-diagonal and diagonal entries force one special type and one of each ordinary type. This proves the first assertion.

For the second, if $R/E_b=R'/E_{b'}$ for distinct blocks and rates $R,R'$, algebraic independence gives the polynomial identity $R E_{b'}=R'E_b$. The two denominator polynomials use disjoint variables and are relatively prime. Thus $E_b$ divides $R$, giving proportionality by degree. The first assertion proves the second.

For any list in $\mathcal A$ and any chosen target index $i$, there is therefore a block $b$ such that the value $a_i E_b$ is separated from every $a_l R$ with $(l,R)\ne(i,E_b)$, $R\in\mathcal R$. Indeed each distinct clock ratio can obstruct at most one block. The separation may be taken uniformly positive on $\mathcal A$ by taking the maximum over blocks of the minimum of the finitely many gaps, then the minimum of that continuous positive function on the compact list space. The successful block may depend on the list. **All** blocks will be inserted into the same data before the clock list is known.

## 4. The pressure interaction normal to the velocity plane

Fix a spatial frequency $\zeta$ whose vertical component is nonzero. After a horizontal rotation take $e=(u,0,v)$ with $u\ge0$. If $u>0$ require the second component $b$ of $\zeta$ to be nonzero. If $u=0$ choose horizontal axes so that $b\ne0$, requiring a nonzero horizontal projection. In both cases these frequencies form a dense set. Write $\zeta=(d,b,c)$, $bc\ne0$. Define

$$
K_\rho=
\begin{cases}
e,&u>0,\\
e+\rho(1,0,0),&u=0 .
\end{cases}
$$

In every block replace $A_i e$ by $A_i K_\rho$ and $-S e$ by $-S K_\rho+\rho\zeta$, suppressing the block index. Negatives use the opposite frequencies. The small tilt for a vertical normal permits a horizontal plane of sensor velocities. The positive list always has total frequency $\rho\zeta$.

Use polarization $a=(0,1,0)$ on the ordinary waves and

$$
v_0=\frac{1}{\kappa_\rho}(\rho b,S(K_\rho)_1-\rho d,0),
\qquad
\kappa_\rho=
\begin{cases}
1,&u>0,\\
\rho,&u=0
\end{cases}
$$

on the special one. These are bounded horizontal perpendiculars to their respective frequencies. Constant complex phases may multiply them, using conjugate phases on the negatives. We first ignore phases.

For $m$ leaves the rate $E_b$ can occur only at the final splitting stage by §3. For the list with the displayed signs the surviving trees attach ordinary waves one at a time to the special one, because two ordinary waves have zero interaction. In a given permutation $A_1,\ldots,A_r$ put

$$
p_j=-S+\sum_{i=1}^j A_i,\qquad
q_j=p_j K_\rho+\rho\zeta\quad(0\le j\le r).
$$

Summing both orders at each attachment and removing the factors $-i$ gives the recurrence

$$
v_j=P_{q_j}\big(\rho b v_{j-1}+A_j(K_\rho\cdot v_{j-1})a\big).
$$

For $j<r$ put $U_j=\rho^{-j}v_j$ and $T_j=\rho^{-1}K_\rho\cdot U_j$. Then $T_0=b(K_\rho)_1/\kappa_\rho$ has a nonzero limit. For $1\le j<r$ one has

$$
U_j=P_{q_j}(b U_{j-1}+A_j T_{j-1}a),\qquad
T_j=bT_{j-1}\left(1-\frac{2A_j K_\rho\cdot q_j}{|q_j|^2}\right).
\tag{6}
$$

Indeed the dot product before projection with $q_j$ is $2\rho b A_j T_{j-1}$. The parenthesis tends to $1-2A_j/p_j>0$ since $p_j<0$. All $U_j$ for $j<r$ have horizontal limits perpendicular to $e$, by induction from $U_0$ and convergence of the projections to $P_e$. At the final step the projection is $P_\zeta$. Before projection the normalized vector $bU_{r-1}+A_r T_{r-1}a$ has dot product $2bA_r T_{r-1}$ with $\zeta$, since $\zeta\cdot U_{r-1}=-p_{r-1}T_{r-1}$. Thus its projected vertical component has nonzero limit

$$
-\frac{2cb A_r}{|\zeta|^2}\lim_{\rho\downarrow 0}T_{r-1}.
$$

All permutations give the same sign. Their other nominal rates are strictly less than $E_b$ because a group containing the special type and some ordinary types has length equal to the sum of the remaining ordinary lengths. Thus all denominator products at the final pole have the same sign. There is no cancellation in the sum of the normalized vertical coefficients.

We need the same principal term with packet frequencies varying by $O(\rho^2)$ about the shifted centers, projecting the polarizations back onto horizontal perpendiculars. Even in the tilted case their horizontal frequency lengths are bounded below by a positive multiple of $\rho$ because $b\ne0$. Thus the changes in polarization are $o(1)$. Any proper nonempty subset of a selected list has nonzero nominal sum for any choice of signs by independence of the $A_i$. At each vertex the two child frequencies therefore have nonzero nominal components along $e$. Subtract from the second frequency its longitudinal ratio times the first before taking the dot product with the first vector. The remainder is $O(\rho)$ and has the same limit after division by $\rho$ under $O(\rho^2)$ perturbations. Consequently every normalized multiplier obtained by dividing by $\rho$ has the same limit on the recursively normalized vectors. Projections tend to $P_e$ for nonzero nominal outputs and $P_{\pm\zeta}$ at the two balanced roots.

Only the displayed signs and their simultaneous negatives have zero total nominal frequency. For all other choices every limiting projection is $P_e$. The initial limiting vectors are horizontal and perpendicular to $e$, so all normalized outputs in those trees have zero vertical limit. Hence only the two balanced lists contribute at order $\rho^{m-1}$, and their coefficients are conjugates. This verifies the extension of the stationary pressure interaction of S, §4 to every plane $W$.

## 5. Simultaneous approximation with truncated velocity derivatives

Fix $m\ge3$, a unit parameter $f\in E$, $\zeta$ as in §4, a real phase $\phi$, an integer $n\ge0$, a list space $\mathcal A$ as in §3 and one target index $i$. For each list we want a single real linear combination of $J_{d,\ge n}^a$, $d>N$, evaluated at each $a=a_l$, approximating the following vector of $q$ functions.

$$
\mathbf{1}_{\{l=i\}}\langle x,f\rangle^m
(\zeta\cdot w)^n\cos(\zeta\cdot z+\phi).
\tag{7}
$$

We require error less than $\epsilon$ on $x\in B$, $|z|\le R$, $w\in W$ in the supremum weighted by $e^{-\delta|w|}$, for fixed $\delta>0$. In addition the same weighted supremum of the linear combination over **all** $z$ must be below a fixed constant independent of $R,\epsilon$ and the list. For example take

$$
C_{\delta,n,\zeta}=3+2\sup_{r\ge0}e^{-\delta r} (1+|\zeta| r)^n .
$$

The approximating coefficients may depend on the list. We show these requirements are dense in the data spaces of Theorem 1, with a preliminary truncation to a bounded band as in S, §7.

### Packet insertion and filter

Start with a bounded Fourier background of radius $M\ge1$. Take all the blocks in §3 with the shifted frequencies of §4. As in S, §5 take smooth nonnegative Fourier bumps of integral one and radius $1/\lambda$ about $\lambda$ times each shifted frequency, projected onto the horizontal perpendiculars with their phases and their reflected conjugate partners. Use a common real factor $\lambda h\langle x,f\rangle$, where $h=e^{-\beta\lambda}$. Take $\beta$ large enough that the perturbation tends to zero in every one of the finitely many prescribed exponential norms. This is possible since the largest frequency is at most $H\lambda$ for a fixed $H$ and the $L^2$ cost before weighting is $O(\lambda^{5/2}h)$. At scaled frequencies the packets have radius $\rho^2$ and Fourier $L^1$ cost $C h$, and the background has radius $M\rho$ and cost $C\rho$ by rescaling. The phases on the special types are fixed to realize $\phi$, as detailed below.

For the actual list choose a successful block $b_*$ as in §3, with $E_*=E_{b_*}$. Use the finite collection of numbers $a_l R'$ for $R'\in\mathcal R,\ 1\le l\le q$, omitting the single selected pair $(i,E_*)$. Keep repetitions. Denote this collection by $\mathcal U$. Define

$$
P_0=\left\lceil\frac{10(m\beta+1)\lambda}{\log\log\lambda}\right\rceil,\qquad
p(y)=\prod_{r\in\mathcal U}
\left(\frac{y+r}{r-a_iE_*}\right)^{P_0},\qquad
D=|\mathcal U|P_0+n .
\tag{8}
$$

Thus $D=o(\lambda)$, and all denominators in (8) have a uniform positive lower bound even if the unselected rates collide. Use (5) with this $p$. The primitive has degree $D$ and all terms below order $P_0+n$ vanish because zero is an unwanted rate. The resulting combination in (3) uses only orders above $N$ for large $\lambda$.

### Uniform error estimates

Here are the details of the estimates with the additional velocity and clock variables. In a tree of $k\le D+1$ leaves let $j$ be the number of packet leaves. Leaf weights and choices of types and tree shapes cost at most

$$
C^k h^j\lambda^{-(k-j)}.
\tag{9}
$$

The sum of leaf lengths is at most $Hj+M k/\lambda$. The factors $a_l^{k-1}$ cost at most another $C^k$. Since every nominal frequency is perpendicular to the velocity plane, the vector sum $\xi$ at the root satisfies

$$
|\chi|=|\lambda\xi\cdot w|\le C k |w|.
\tag{10}
$$

Thus the extra power in (5) costs at most $C_n k^n$ after using half the exponential weight. It remains to control the imaginary shift $O(k|w|/\lambda^2)$ of the polynomial argument with the remaining weight.

For $j\le m$, each rate in (4) multiplied by the clock differs from some nominal rate times that clock by at most $C k/\lambda$. This follows from the bound $C k/\lambda$ on the sum of all frequency deviations. Around the negatives of the unwanted nominal rates use the boundary of the **union** of disks of radius $d_k=A k/\lambda$, with $A$ large enough for the errors to be below $d_k/2$. This contour has length at most $2\pi|\mathcal U|d_k$ and is separated from the selected pole. All denominator factors on it have modulus at least $d_k/2$ for large $\lambda$. One may enlarge the radii by a common factor between one and two to avoid tangencies, ignoring identical disks. The numerator polynomial at the shifted argument has bound

$$
C^D d_k^{P_0}(1+C|w|/\lambda)^D .
$$

Indeed the boundary is within $2d_k$ of some unwanted center, giving the small factor there, while all centers lie in a fixed bounded set. The last factor is absorbed uniformly by $e^{-\delta|w|/2}$ since $D/\lambda\to0$. As in S, §5, summing symbol costs over orders for $j\le m$ costs at most $C^k$. The unwanted contour bound including (9) is therefore at most

$$
h^j e^{C_1D}\lambda^m (A k/\lambda)^{P_0} k^{-k}
\tag{11}
$$

in the weighted supremum, absorbing $k^n$ into the exponential. For $k\le\lambda/\sqrt{\log\lambda}$ the power in (11) is at most $\exp(-0.4P_0\log\log\lambda)$ eventually. For larger $k$, $k^{-k}\le\exp(-\lambda\sqrt{\log\lambda}/2)$ and $d_k^{P_0}\le1$. The total is $o(h^m\rho^{m-1})$.

For $j>m$ use one circle of radius $C_2(1+j)^2$ about zero with unit clearance from all poles. This is possible by the bound on the sum of leaf lengths. The shifted numerator costs at most

$$
\big(C_3(1+j)^2\big)^D\exp(C_3 D k|w|/\lambda^2).
$$

Again the exponential is absorbed since $D^2/\lambda^2\to0$. With the symbol costs and (9), the bound is at most $h^j\exp(C_4D(1+\log(1+j)))$. The ratio $(1+\log(1+j))/(j-m)$ is bounded, so the sum here is also $o(h^m\rho^{m-1})$.

The selected circle can contribute only for clock $a_i$ and a list with $j=m$ of the selected block, each type once. Its rate can occur at most $k-m+1$ times by the rate lemma. For $k>m$ use radius $r_k=A k/\lambda+D^{-1}$. The shifted numerator is bounded by $\exp(C D r_k+C D k|w|/\lambda^2)$ by normalization at the center and uniform separation. The unselected denominator factors are bounded away from zero and the circle length cancels one inverse power of the radius. The weighted scalar cost is at most $C^k k^n r_k^{-(k-m)}\exp(C D r_k)$.

For these trees mark each vertex whose two child subtrees both carry packets. There are $m-1$ marked vertices by counting mergers of packet groups. At each such vertex both child frequencies have nonzero nominal longitudinal components, since their packets form proper nonempty subsets of the list. Their deviations from the normal line are $O(k/\lambda)$. Perpendicularity to the child frequency hence bounds the multiplier cost there by $Ck/\lambda$, exactly as in §4. Pull out $k/\lambda$ at each marked vertex. In the sum over orders the remaining costs of available vertices sum to at most $C(m-1)+Hm+Mk/\lambda$ at each step. This proves a total symbol cost at most $C^k(k/\lambda)^{m-1}$. The full selected contribution with background leaves is now bounded by

$$
h^m\rho^{m-1}\sum_{k=m+1}^{D+1} C_5^k k^{n+m-1}
e^{C_5D k/\lambda}(D/\lambda)^{k-m}
=o(h^m\rho^{m-1}).
$$

### The surviving signal

For $k=j=m$ at the selected pole the denominator has a simple zero at $-a_i E_m$ where $E_m$ is the true final rate. The factor $a_i^{m-1}$ cancels against the $m-1$ other differences of scaled rates. The remaining scalar numerator is (5) evaluated at that pole. Uniformly for bounded velocities the polynomial in (5) tends to one by $D/\lambda\to0$ and $E_m-E_*=O(1/\lambda)$. The convergence with the polynomial prefactor is uniform in the weighted norm as well, by the bound $C(1+|w|)^n\exp(CD/\lambda+CD|w|/\lambda^2)$ and a tail truncation.

The balanced positive list has $\lambda\xi=\zeta+O(1/\lambda)$, hence its moving multiplier tends in the weighted norm to $(i\zeta\cdot w)^n/n!$. Its spatial phase tends uniformly on the prescribed ball to $e^{i\zeta\cdot z}$. The negative list contributes the conjugate. All unbalanced lists vanish after normalization by §4 and (10). Write $C_b\ne0$ for the limiting complex coefficient of the positive list of block $b$ from §4 before multiplication by the free phases, including the other denominator factors. It depends on the block, not the clock list. Prescribe the special polarization phase in each block so that $i^n C_b$ times that phase is $|C_b|e^{i\phi}$. Divide by $2|C_{b_*}|h^m\rho^{m-1}/n!$.

This gives (7) with an error tending uniformly to zero on the prescribed spatial ball. On all space the bound is the weighted supremum of $|\zeta\cdot w|^n$ plus $o(1)$. Indeed all surviving chain coefficients of a given sign have the same argument, the scalar bumps integrate to one after removing the amplitudes, and the spatial phase has modulus one, as in S, §5. All estimates are uniform over the lists and the finitely many successful block choices.

### Equal spectra

The perturbation just used is a fixed field times $\langle x,f\rangle$. It can be completed to (2) by the construction in S, §6. We explain the required uniformity. Hold $\lambda$ fixed and let $\tau(r)$ be the angular $L^2$ norm at radius $r$ of the added field for $x=f$. Choose a fixed even smooth bump of the vertical cosine supported away from the poles and away from the finitely many small packet caps and their azimuthal orbits. Such a band exists for all large $\lambda$, since the directions converge to the two normals. Multiply by the tangential vector $(-\sin\theta,\cos\theta,0)$ and by $\cos(k\theta)$ for geometrically separated odd integers $k\ge H$, and normalize. The modes are orthogonal and satisfy Fourier reality. Use them for an angular isometry $T_H$ on the parameter space. Add

$$
\tau(r)\,T_H(x-\langle x,f\rangle f).
$$

This gives angular norm $\tau(r)\|x\|$ for the total addition, with no increase over the previous operator bound. For any fixed Fourier $L^2$ test on this bounded band, its pairing with the added modes times a spatial phase tends to zero uniformly over positions and the unit parameter ball as $H\to\infty$. Indeed the azimuthal integral of $e^{i(k\theta+R\cos(\theta-\theta_0))}$ is $O(k^{-1/3})$ uniformly in $R,\theta_0$, by the elementary derivative estimate in S, §6. Approximate the test by finitely many azimuthal modes and use square summability of these bounds on the geometrically separated orders.

Each derivative functional (3) on the fixed bounded region is a finite sum of multilinear kernel integrals times polynomials in $w,a$. Before the spatial phase, the kernels are bounded and approximable in $L^2$ by finite sums of tensor products. The phase factors over the leaves. Each additional term involving the new modes tends uniformly to zero by the preceding pairing estimate, with the polynomial velocity weights absorbed by $e^{-\delta |w|}$. For fixed $\lambda$ all filter coefficients are bounded uniformly over $\mathcal A$ and successful blocks by the common separation bound, and the derivative orders are bounded by $D$. Thus we may first take $\lambda$ large and then $H$ large to satisfy both approximation requirements simultaneously for all lists, retaining (2).

## 6. Passing to all lists and recovering the position laws

For each $q$ exhaust the distinct positive clock lists by compact sets of rates in $[1/J,J]$ separated by at least $1/J$ for integers $J\ge1$. Take countably many conditions in §5 using all target indices, all $n,N\ge0$, all $m\ge3$, dense countable sets of $f$ and $\zeta$ as above, both phases $0,\pi/2$, all weights $\delta=1/j$ and all ball radii $R=j'$ with $\epsilon=1/j'$ for positive integers $j,j'$. For every clock list in the specified compact set require existence of a common combination satisfying the two strict bounds in §5.

Each requirement is open. For any fixed finite combination, the weighted errors depend continuously on the family and the list, uniformly over the other variables. This follows from (3) and the Fourier moment bounds for finite jets in S, §2, with one additional Fourier power for each spatial derivative if needed. The polynomial weights in $w$ cost finite constants. For a map satisfying the requirement, cover the compact list space by finitely many neighborhoods where the chosen combinations still work, taking the intersection of the corresponding map neighborhoods. Each requirement is dense by §5 after truncating any starting map at a sufficiently high frequency using a higher exponential bound, preserving the fixed low band and radial equality when imposed. The operator space is Fréchet and the low-band and radial conditions are closed as in S, §7. Baire's theorem gives the simultaneous conclusion.

Fix any such $L$ and let $a_1,\ldots,a_q$ be the clock rates of a signed measure $\mu$ as in Theorem 1, writing $\mu_i$ for the restriction to the $i$th rate in the other variables. Suppose the derivatives of $V_\mu$ vanish above $N$. We claim, for all $n\ge0$, that at each clock separately

$$
\int F(x)e^{i\zeta\cdot z}(\zeta\cdot w)^n\,d\mu_i(x,z,w)=0
\qquad
(F\in C(B),\ F(0)=0,\ \zeta\in\mathbb R^3).
\tag{12}
$$

To see the induction, suppose (12) has been proved for all $\ell<n$. In (3) the omitted terms $\ell<n$ then integrate to zero at each clock separately. Indeed at a fixed point of the spatial Fourier integral such a term has the factor $e^{i\zeta\cdot z}(i\zeta\cdot w)^\ell$ at its output frequency, times a polynomial of the data with no constant term. To justify this when the Fourier profiles are only square integrable, first project the parameter to its first $M$ coordinates. The jet is now a finite polynomial in the coordinates whose spatial coefficients have integrable Fourier transforms with all the required polynomial weights, by the exponential bounds and the multiplier formula. Fubini and (12) apply. Let $M\to\infty$ by convergence in the data norms for each $x$ and the common polynomial bound in velocity. For $n=0$ no terms need to be omitted. We have proved

$$
\sum_i\int J_{d,\ge n}^{a_i}\,d\mu_i=0\qquad(d>N).
$$

Choose $\delta<\sigma$ from the countable weights. Apply §5, letting the spatial ball grow and the error go to zero. The global bound by $C_{\delta,n,\zeta}e^{\delta|w|}$ permits dominated convergence for the finite list. The two phases give (12) at a single chosen clock for powers $\langle x,f\rangle^m$, $m\ge3$. Continuity extends these tests to every unit $f$ and every $\zeta$. The powers span a uniformly dense subspace of the continuous functions vanishing at zero. Indeed for a unit linear functional with value $t$ on $B$, the polynomials $t^j(1-(1-t^2)^M)$ for $j=1,2$ converge uniformly to $t^j$ and use only powers at least three. Polarization and Stone–Weierstrass then apply as in S. This proves (12) and completes the induction.

For fixed $F,\zeta$ the integral of $F(x)e^{i\zeta\cdot(z+tw)}$ against $\mu_i$ is analytic in a strip about the real $t$ axis by the exponential moment. For $\zeta=0$ it is constant. Its derivatives at zero all vanish by (12), so it vanishes for every real $t$. Fourier uniqueness in the position variable and measure uniqueness on the compact parameter ball, using all continuous functions vanishing at zero, show that the law pushed to $(x,z+tw)$ is concentrated on $x=0$ in the signed sense. This proves condition 1 of Theorem 1. It implies condition 2 directly because the zero input gives zero velocity, and condition 2 implies condition 3 by smoothness through zero. Failure of condition 3 gives (1) by Taylor expansion at the first nonzero derivative.

## 7. What is identifiable, and the effect of viscosity

**Scalar drift.** Suppose $w=s e$ for a fixed known unit direction $e$, choosing any one plane containing the line. At each clock and for every continuous $F$ vanishing at zero, equality of all projected laws yields the joint Fourier transform of position and scalar velocity at

$$
(\zeta,\ t\,\zeta\cdot e),\qquad \zeta\in\mathbb R^3,\ t\in\mathbb R .
$$

This set is dense in $\mathbb R^3\times\mathbb R$. Fourier uniqueness recovers the full joint law apart from the zero-input part. In particular the initial state, initial point, scalar velocity and clock may be arbitrarily dependent. If the spatial starting point is deterministic, even if unknown, it is determined by the projection at time zero on the nonzero inputs. In this case the projection at time one then recovers the whole velocity law for any allowed plane.

**Sharp planar ambiguity.** Choose orthonormal coordinates in the plane and use the corresponding components of $z$ and $w$. For a smooth compactly supported real function $g$ on $\mathbb R^3\times W$ put

$$
h=(\partial_{z_1}\partial_{w_2}-\partial_{z_2}\partial_{w_1})g .
$$

One can choose $h\ne0$, for instance by taking $g=z_1 w_2$ on a neighborhood and cutting off smoothly. Its integral is zero. It integrates to zero against every smooth compactly supported test of $z+tw$ by integration by parts and commutation of mixed derivatives. Adding and subtracting a sufficiently small multiple of $h$ from a smooth probability density strictly positive on its support gives distinct smooth probability densities with the same projected laws for every $t$. Use one fixed nonzero input and clock. No instantaneous observation averaged over the trials can distinguish these examples if it depends on the moving sensor only through its current position. Theorem 1 shows that for the constructed families this obstruction is exact.

**Viscosity and clock.** Let viscosity $\nu$ range over a compact interval $[\nu_0,\nu_1]\subset(0,\infty)$. Prepare the physical initial field $\nu_0 Lx$ with $\|x\|=1$. Use the same plane and velocity moment hypothesis. Allow an arbitrary positive physical clock rate $a$ provided the effective rate $a\nu$ takes only finitely many values. Direct substitution in the equation gives

$$
u^{(\nu)}_{\nu_0 Lx}(at,z+tw)
=\nu\,u_{(\nu_0/\nu)x}(a\nu t,z+tw).
\tag{13}
$$

Thus push the joint law forward under $(a,\nu,x,z,w)\mapsto(a\nu,(\nu_0/\nu)x,z,w)$ after weighting by $\nu$. The resulting finite measure satisfies Theorem 1, with no mass at zero input. From its transformed input $y$ one recovers $\nu=\nu_0/\|y\|$, $x=y/\|y\|$, and $a$ by division of the effective rate by $\nu$. These are Borel operations. The weight is undone by division by $\nu$. All these operations commute with projection to current position. Hence the exact equivalence is equality of the laws of

$$
(a,\nu,x,z+tw)\quad\text{for every real }t.
$$

In the scalar drift case this gives the entire original joint law. For example one may have a continuum of viscosities with a continuously varying reciprocal clock rate. The unit-norm convention supplies the viscosity information in (13). Without that convention the weighted transformed measure remains observable up to its projected laws and the zero-input ambiguity, but the separation of viscosity from input amplitude no longer follows.

## 8. Three-dimensional velocities and a one-dimensional distribution of starting points

There is a second regime with **three-dimensional** velocities. Keep the unit normal $e$ of the prescribed plane $W$. Allow any bounded velocities $w\in\mathbb R^3$ and assume that the signed measure has distributional derivatives of every order in the single position direction $e$ which are finite signed measures. This means the derivatives in $z$ alone, as measures on all variables together. No regularity in the two transverse position directions is needed. Under these assumptions all conclusions of Theorem 1 and the viscosity reduction hold, with $W$ replaced by $\mathbb R^3$ for this regime. The same generic family works in both regimes.

In particular suppose the starting point is on a fixed known affine line $z_0+\mathbb R e$. Its scalar coordinate $s$ can have a smooth compactly supported conditional density given the input, velocity and clock, with the $L^1$ norms of its successive derivatives integrable over those variables. Then one recovers the **whole joint law** off zero input, including arbitrary bounded velocities in three dimensions. Indeed the projected position laws give the Fourier transform in $(s,w)$, against every continuous test of $x$ vanishing at zero at each clock, at frequencies

$$
(\zeta\cdot e,\ t\zeta),\qquad t\in\mathbb R,\quad\zeta\in\mathbb R^3,
$$

after removing the fixed phase of $z_0$. This set contains every $(r,\omega)$ with $r\ne0$ and $\omega\cdot e\ne0$, by taking $t=(\omega\cdot e)/r$. Density and Fourier uniqueness prove the assertion.

Here is the modification of the proof. At the induction step $n$ use the position smoothing operator

$$
S_n=(1-\partial_e^2)^{-n},
$$

with $S_0$ the identity. This is convolution along the direction $e$ with the $n$-fold convolution of $e^{-|s|}/2$ on the real line. Apply $S_n$ to the approximation requirement in §5, both to the linear combination and to its target (7). Thus the target acquires a factor $(1+|\zeta\cdot e|^2)^{-n}$. Replace the exponential velocity weight by a supremum on each ball $|w|\le J$, $J$ a positive integer, and take a global bound $3+2(1+J|\zeta|)^n$. These are again open requirements by bounded convolution.

To see density, the contribution of an output of scaled frequency $\xi$ in (5) now has the additional factor $(1+|\lambda\xi\cdot e|^2)^{-n}$. The component of $\lambda\xi$ perpendicular to $e$ is still at most $C k$. Hence

$$
\frac{|\chi|^n}{(1+|\lambda\xi\cdot e|^2)^n}\le C_{n,J}(1+k)^n .
$$

The larger imaginary shift in (5) costs no extra powers of $\lambda$. More precisely, on trees with $j\le m$ packet leaves it has modulus at most $C_J/\lambda$ because the sum of leaf lengths is bounded. On the unwanted circles this is $O_J(d_k)$, allowing a changed factor $C_J^D$ in (11). On the selected circle it costs at most $\exp(C_J D/\lambda)$ in the normalized polynomial bound, and the selected simple-pole limit is unchanged. On trees with $j>m$ the shift is at most $C_J(1+j)/\lambda$, absorbed in the same large-circle estimate with radius $C_2(1+j)^2$. On the two balanced lists the smoothed factors converge to the ones for the stated smoothed target. The bounds on the unbalanced lists hold with the new polynomial prefactor bound. The angular completion still works by uniformity over positions and boundedness of $S_n$. This proves the additional dense requirements for all $n,J$, so they may be included in the same countable intersection.

Finally apply the induction in §6 to the original measure. The common combinations $F$ of (3) still integrate to zero by the lower-order induction hypothesis. For each clock use the finite signed measure $\mu_i'=(1-\partial_e^2)^n\mu_i$. We have

$$
\int F\,d\mu_i=\int S_n F\,d\mu_i'
$$

for every such combination, and likewise for the corresponding unsmoothed target. Indeed $S_n\mu_i'=\mu_i$ by the one-dimensional fundamental solution, or by Fourier transformation in position after testing against the other variables. Both sides are finite measures and the convolution kernel is symmetric. Now the smoothed combinations have a common bound over all positions for the bounded velocities, and converge pointwise to the smoothed targets. Integrating against the $\mu_i'$ and using the same identity for the target proves (12) without smoothing. This closes the induction. The viscosity transformation leaves the position derivatives unchanged apart from the bounded weight and pushforward in other variables, so the same extension applies there.
