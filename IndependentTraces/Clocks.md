# A linear preparation for clocks with interval support

We recover arbitrary laws on the entire weak Hilbert ball with a single **linear** preparation. Clock speeds may have any distribution in a compact positive interval, and the observing points may move freely in three dimensions. The instrument reads the mean vertical velocity at the moving point. It uses neither a spatial average nor a second experiment with modified data.

Two effects of distant pressure are essential. Its leading effect is independent of position and measures every input degree. Its next effect translates the local fluid. By extracting successive time derivatives of that translation we recover the information of an auxiliary experiment measuring a spatial derivative, separately for every input and clock. This is enough to recover all observable position laws.

## 1. The theorem

Let $B$ be the weak closed unit ball of real $\ell^2$. Use real linear maps $L$ into horizontal divergence-free fields on $\mathbb R^3$, sufficiently small in operator norm into $H^{1/2}$, with finite operator norms into Fourier $L^2$ weighted by $e^{j|\xi|}$ for every positive integer $j$. Write $u_x$ for the global solution of unforced incompressible Navier–Stokes at viscosity one from $Lx$, and $v_x=u_{x,3}$.

Consider a finite real signed Borel measure $\mu$ in variables $(a,x,z,w)$, where $x\in B$, $a$ lies in a compact subinterval of $(0,\infty)$, $z,w\in\mathbb R^3$, $w$ is bounded, and

$$
\int (1+|z|)^{4+\delta}\,d|\mu|<\infty
\quad\text{for some }\delta>0.
$$

In particular arbitrary compactly supported laws in these variables are allowed. Put

$$
V_\mu(t)=\int v_x(at,z+tw)\,d\mu,\qquad
\Pi_s(a,x,z,w)=(a,x,z+sw),\qquad
\mu^*=\mu|_{x\ne0}.
$$

Call $\mu$ visible if $(\Pi_s)_*\mu^*$ is nonzero for some real $s$.

**Theorem.** For any positive sequence $\epsilon_d\to0$ one can choose a single $L$ so that for every visible $\mu$,

$$
g_d=\left(\frac{|V_\mu^{(d)}(0)|}{(d!)^2}\right)^{1/d}
\longrightarrow 0,\qquad
\limsup_{d\to\infty}g_d/\epsilon_d=\infty .
\tag{1}
$$

Invisible measures give the zero record. One may require identical radial energy spectra on the unit sphere and arbitrary smallness in finitely many of the exponential norms.

Thus samples at any sequence of positive times tending to zero determine all the joint laws of speed, input and current position off zero input, at every real time. For a stationary sensor they determine the full joint law there. At a fixed site this includes arbitrary signed laws of the whole Hilbert ball and clock, with no restriction on their dependence. In the moving case the full-law criteria and the viscosity reduction of [Free motion in three dimensions](../Instant/Motion.md), §7, apply with effective speeds in any compact positive interval.

Increasing $\epsilon_d$ to at least $1/\log(d+2)$ gives also the conclusion of [Removing every timestamp](../Clockless/Arcs.md), §1. Among visible laws the unordered simultaneous pairs of a signal and its derivative at any infinite bounded set of distinct positive times determine the projected laws above and any additive disturbance analytic near each nonnegative time. Its proof uses (1) and positive-time analyticity, which holds uniformly for bounded velocities and compact positive clock intervals.

We refer to [Remote pressure at every order](../AllOrders/Pressure.md) as P, [Clock speeds with interval support](../AllOrders/Intervals.md) as I, [An unknown continuum of clock speeds](../Clockless/Speed.md) as S, [Unknown clocks, viscosities and moving observation points](../Clockless/Motion.md) as M, and the free-motion result above as F. We use M, §2 for the ordered jet formula and regularity, S, §§2 and 5 for the upper bound in (1), and P, §3 for a shear interaction. The restriction on quadratic tests in I is removed here. We impose a position moment to control the moving locations of the distant disturbances.

## 2. What the remote tests must approximate

For the current family $L$ write

$$
G_l^L(a,x,z,w)=
\left.\partial_s^l\partial_3 v_x(as,z+sw)\right|_{s=0}.
$$

Fix compact bounds $a_-\le a\le a_+$ with $a_->0$, $|w|\le W$, and use weighted supremum in all variables with weight $(1+|z|)^{-4-\delta}$. In the approximation argument the starting family $L_0$ has finite rank with smooth compact Fourier support. Let $m\ge2$, $f$ be a unit input direction, and $N\ge0$.

We will use every sufficiently large integer $D$ for each $m,N$. There are real smooth functions $P_m,Q_m$ of a scalar variable with $Q_m'=P_m$, $Q_m(0)=P_m(0)=0$, chosen separately per test. We can require either $P_m^{(D)}(0)\ne0$ or $Q_m^{(D-N)}(0)\ne0$, according to which coefficient we want to read. For arbitrarily large $\lambda$, $\rho=1/\lambda$, by an arbitrarily small addition to $L_0$ in a fresh frequency band we approximate the expression below for the resulting family $L$.

$$
\langle f,x\rangle^m\left[
a^D P_m^{(D)}(0)-
\sum_{l=0}^N
\rho^{2l+2}\binom Dl a^{D-l}Q_m^{(D-l)}(0)G_l^L(a,x,z,w)
\right].
\tag{2}
$$

The approximation is a linear combination $\sum c_d J_d^L$ of

$$
J_d^L(a,x,z,w)=\left.\partial_t^d v_x(at,z+tw)\right|_{t=0}.
$$

For each fixed positive integer $b$ we can take only $d>b$ and require both the error in (2) and the cost

$$
\sum_d |c_d|(d!)^2(b\epsilon_d)^d
\tag{3}
$$

below $\rho^{2N+2}/b$. The functions and the designated nonzero coefficient can be fixed before taking $b$ large. We prove this assertion in §§3–6.

## 3. Polarized pressure and translated copies

For a real horizontal solenoidal profile $g$ with smooth compact Fourier support away from zero let $F_j$ be the homogeneous coefficient of order $j$ of the velocity from $\tau g$. Define $A_j^g,P_j^g,Q_j^g$ by P, §2. Thus, writing $\mathcal N(y)=1/(4\pi|y|)$,

$$
A_j^g(s)=-\nabla^3\mathcal N(-e_3):
\sum_{i=1}^{j-1}\int F_i(s,y)\otimes F_{j-i}(s,y)\,dy,
\qquad
P_j^g(s)=\int_0^s A_j^g(t)\,dt,\qquad Q_j^g(s)=\int_0^s P_j^g(t)\,dt .
\tag{4}
$$

At $j=1$ these functions vanish. The colon contracts the final two indices.

For the prescribed $m,D,N$ take a **finite real linear combination** of the order $m$ functions in (4) with resulting $A_m=e_3 A$, $P_m^{{\rm vec}}=e_3 P_m$, $Q_m^{{\rm vec}}=e_3 Q_m$ having the following two properties.

* The designated derivative in §2 is nonzero.
* $A$ is a finite sum of terms $s^q\int e^{-rs}\,d\sigma_q(r)$ with finite real signed measures on a compact subinterval of $(0,\infty)$.

Here are details of the choice. In P, Lemma 2, the limiting polarized coefficient of degree $m$ is a nonzero exponential polynomial with strictly positive decay rates. Its derivatives of every sufficiently high order at zero are nonzero by dominance of the largest rate, as in P, §4. Use order $D-1$ or $D-N-2$ and keep $D>N+2$. The frequency tuple in the proof of that lemma consists of $m-2$ copies of $e_3$, one $e_1$ and one $-e_1-(m-2)e_3$. No nonempty proper sublist sums to zero. After the small tilt and smoothing there, all proper nonempty partial sums stay bounded away from zero on the product of the indicated Fourier supports. The designated derivative stays nonzero after these choices and the scalar normalization there. The stress integral is taken on the sum-zero hyperplane. Each time simplex before the stress contraction has at least two groups, each a proper sublist. Its heat rates are uniformly positive and bounded. Scaling the time simplex to unit length therefore gives exactly the stated representation, with $r$ a convex combination of those rates. Take a real or imaginary part with nonzero vertical derivative, polarize back into a real linear combination of diagonal values, and average also with the half-turn around the vertical axis. This last operation kills the horizontal components and preserves the vertical one. The positive-rate assertion concerns the combination, so reflected supports in the individual real directions cause no problem.

The profiles can all avoid a fixed pair of small opposite latitude bands by P, §3. Integrating the representation once or twice shows that $P_m,Q_m$ have the same kind of representation plus a polynomial of degree at most one.

We now implement these signed combinations with a **single** addition to the initial field. In scaled spatial coordinates use centers $R b_i e_3$ with distinct nonzero real $b_i$. Give a copy of profile $g$ the multiplier $t_i$. Its leading pressure at order $j$ has weight

$$
\operatorname{sgn}(b_i)|b_i|^{-4}t_i^j
$$

after extraction of $R^{-4}$, by oddness and homogeneity of the kernel. For every profile separately choose distinct nonzero $t$ values so that a signed combination of their powers vanishes for $2\le j<m$ and has the desired coefficient at $j=m$. This is the invertible Vandermonde system with powers $2,\ldots,m$. Each nonzero signed weight can be written as the sum of two weights of the same sign, choosing the split to avoid all previous absolute radii and any equality within the pair. This realizes the system by distinct centers, repeating the same multiplier when splitting. In particular **all** lower homogeneous pressure functions cancel as functions of time.

## 4. A uniform estimate for distant jets

We give the spatial estimates in detail. A large translation limit at each fixed derivative would not justify using derivatives of order comparable to $\lambda$.

Use scaled time and space, so the background solution is

$$
U(s,y)=\rho u_x^{\,0}(\rho^2s,\rho y)
$$

where the superscript denotes $L_0$. Add to its initial field

$$
h\langle f,x\rangle\sum_i t_i g_i(y-R b_i e_3).
\tag{5}
$$

Write $Y$ for the solution with the addition. Our scaled observation is $Y(as,\lambda z+\rho s w)$. Put

$$
\mathcal P_j=\sum_i \operatorname{sgn}(b_i)|b_i|^{-4}t_i^j P_j^{g_i},
\qquad
\mathcal Q_j=\int_0^\cdot\mathcal P_j .
$$

At order $j\ge1$ in $h$ the distant contribution to the vector observation has leading expression

$$
R^{-4}\langle f,x\rangle^j
\left[\mathcal P_j(as)-
(\mathcal Q_j(as)\cdot\nabla_y)U(as,\lambda z+\rho s w)\right].
\tag{6}
$$

For $d\le C_0\lambda$, every $d$th derivative at zero of the difference between the actual coefficient and (6) is bounded, in the weighted supremum of §2, by

$$
R^{-4-\eta}\exp\{C_1\lambda(1+\log(1+j))\},
\qquad \eta=\min(1,\delta).
\tag{7}
$$

The derivative of (6) itself has the same bound with $R^{-4}$ in place of $R^{-4-\eta}$. Here $R\ge\lambda^2$ and $C_1$ is independent of $R,h$. Fixed powers of $\lambda$ are absorbed in the exponential.

### Localized operators

Expand a time derivative at zero by successively replacing an active factor by its Laplacian or by the projected bilinear term

$$
\mathcal M(F\otimes G)=-\mathbb P\operatorname{div}(F\otimes G)
$$

with the convention of M, §2. Spatial differentiations from the motion can be applied at the end. Each term is a tree with unary Laplacians and binary interactions. For a node let $S$ be the sum of bounds for the lengths of its descendant frequencies, counting $H$ per packet leaf and $M_0\rho$ per background leaf, with $H,M_0\ge1$ fixed. Insert a smooth radial Fourier cutoff equal to one on the ball of radius $S$, supported in twice that ball, at each operator.

The resulting convolution kernels at a unary or binary node are bounded by

$$
C S^{p+3}(1+S|y|)^{-4},
\qquad p=2\ \text{or}\ 1
$$

respectively. A first spatial derivative has the same bound with $p=1$. The local differential operators have rapid decay after cutoff. For $\mathcal M$ the nonlocal part is $-\nabla^3\mathcal N$ convolved with the cutoff kernel. For $S|y|\ge1$ it equals $-\nabla^3\mathcal N(y)$ up to $O(S^{-1}|y|^{-5})$, with the local term absorbed in the error. Indeed at unit scale the cutoff kernel has integral one and rapid decay. On shifts of size below $|y|/2$ use the first derivative bound on the homogeneous kernel. On the complement put derivatives on the rapidly decaying cutoff kernel using a smooth partition and integrate against the locally integrable Newton kernel. This gives arbitrary power decay there. Scaling proves the estimates. In particular, one or more spatial differentiations after $\mathcal M$ remove the order $|y|^{-4}$ term. More explicitly $q$ final Laplacians and $l$ final directional derivatives applied directly after a binary node give a kernel bounded for $q+l>0$ by

$$
C^{q+l+1} S^{2q+l+4}(1+S|y|)^{-5}
\tag{8}
$$

for bounded directions. For a Laplacian the symbol becomes polynomial before cutoff. For first or higher directional derivatives apply the preceding tail proof to one derivative of the Newton kernel term, convolving with the cutoff carrying the remaining derivatives. The fixed number of Schwartz seminorms needed for that proof costs at most $C^{q+l+1}$ by differentiation of the compactly supported polynomial multiplier. The repeated cutoffs on a unary chain can be replaced by one cutoff since they act as the identity on the relevant support.

Let $W_A(y)=(1+\rho|y-A|)^{-4}$ and $V_0(y)=(1+\rho|y|)^{-3}$. Convolution with the absolute kernel bounds preserves each such weight at cost $CS^p$, since $S\ge\rho$. For $W_A$ split at half the distance to $A$ and use its integral $O(\rho^{-3})$ on the far-shift part. For $V_0=W_0^{3/4}$ use Hölder and the kernel mass. Products for distinct centers satisfy

$$
W_A W_B\le C(\rho R)^{-4}(W_A+W_B),
\tag{9}
$$

including zero among the centers. The initial functions satisfy their respective $W_A$ bounds uniformly, with rapid decay in the corresponding scaled distance, by the Schwartz assumption.

### Leading terms and errors in the trees

In this paragraph factor out the product of the $S^p$ of all operators, allowing a constant per node. The remaining losses denoted by $\lambda^K$ below are fixed powers independent of the number of nodes. They occur only a bounded number of times in a tree.

A subtree using only one remote center $A=R b_i e_3$ is bounded by $C W_A$. On $|y|\le cR$ for sufficiently small fixed $c$, its value is a constant to error

$$
C\lambda^K R^{-5}(1+|y|).
\tag{10}
$$

For a binary root the constant is $-\nabla^3\mathcal N(-A)$ contracted with the spatial integral of the two child factors multiplied together, with the operator factors understood as above. To see this, the product is bounded by $C W_A^2$, of mass $O(\rho^{-3})$ and first absolute moment about $A$ of order $O(\rho^{-4})$. Apply the kernel expansion within distance $cR$ of $A$, and use the kernel mass times $O((\rho R)^{-8})$ outside. The constant is zero with a final Laplacian or spatial differentiation by (8), and also for a single differentiated or undifferentiated initial leaf by rapid decay. In this last case the differentiated cutoff estimate of any fixed decay order costs only a constant per differentiation. The constant in (10) is bounded by $C\lambda^K R^{-4}$. All bounds here use the full subtree estimate on each child before taking the tail, so the moment losses are paid only at the root of the pure subtree.

Put $\Delta_R=(\rho R)^{-4}$. A subtree involving $q$ distinct centers, including zero if present, is bounded by a constant per node times $\Delta_R^{q-1}\sum_A W_A$. This follows by induction from (9). If the child center sets intersect their internal powers already suffice, otherwise the product gives one more power. At $|y|\le cR$ all trees with at least two distinct remote centers are therefore $O(\Delta_R^2)$, whether or not zero occurs.

For one remote center and the background, retain only trees with a single pure remote subtree meeting the background and thereafter meeting only pure background branches. Indeed if this fails there is a mixed branch meeting either another mixed branch or another pure remote branch. At that product the estimate is

$$
C\big[\Delta_R^2 W_0+\Delta_R W_A\big],
$$

by (9), and this bound persists through all subsequent operations. It is $O(\Delta_R^2)$ near zero. For a retained tree replace the pure remote subtree at the first meeting by its constant from (10). Before applying the joining operator the error is bounded on all space by

$$
C\lambda^K\big[R^{-5}V_0+R^{-4}W_A\big].
\tag{11}
$$

Inside $|y|\le cR$ this follows from (10) times $W_0$. Outside, use $W_0\le C\Delta_R$ against the remote term and $W_0\le C(\rho R)^{-1} V_0$ against the constant. The convolution bounds propagate (11) through the remaining operators, including the final spatial derivatives. At $|y|\le cR$ this gives the desired extra inverse power of $R$. This argument uses just one tail replacement per retained tree.

Summing the constants of the pure remote subtrees gives $R^{-4}\mathcal P_j$ after including the profile multipliers and suppressing the common input power. Indeed their last operation must be a bilinear one, and the time derivative recurrence at that operation is precisely the derivative of (4). Summing the retained trees then gives the formal linearized equation at $U$ with additive forcing $\mathcal P_j'$ constant in space and zero initial value. Equivalently each product rule in that equation chooses the unique branch containing the remote contribution. Its solution as a Taylor series is

$$
\mathcal P_j-(\mathcal Q_j\cdot\nabla_y)U .
$$

Direct differentiation verifies this since spatial derivatives solve the homogeneous linearized equation and advection of $U$ by a constant vector is its directional derivative. This proves (6) at the level of all finite jets. Final spatial differentiations of a pure remote term kill the constant as required.

### Counting the derivative terms

For a fixed ordered binary shape and fixed leaf labels, sum over the histories of Laplacians and splits. At each step the active vertices have disjoint descendant sets. Thus the sum of the available operator costs at that step is bounded by $C(S_{\rm tot}^2+S_{\rm tot})$ where $S_{\rm tot}$ is the sum for the whole tree. This counts the product-rule multiplicities without a factorial loss. The binomial choices of final spatial derivatives and the bounded clock and motion factors cost at most an additional constant to the power $d+1$ times corresponding powers of $1+S_{\rm tot}$. There are at most $d+1$ leaves and at most exponentially many shapes and labels. Since $S_{\rm tot}\le Hj+M_0\rho(d+1)$, the total cost, including any fixed powers of $\lambda$, is bounded by the exponential in (7).

For $|\lambda z|\le cR$, (10) after weighting costs at most $C\lambda^{K+1}R^{-5}$ and the other errors are covered by (11) and $\Delta_R^2$. For $|\lambda z|>cR$ use the global bounds for the actual trees and the leading terms, with $(1+|z|)^{-4-\delta}\le C(\lambda/R)^{4+\delta}$. This completes the proof of (7).

## 5. Passing the nonzero rates and rejecting the background

We need a polynomial with large minimum degree that acts nearly as $v^D$ on the positive decay rates in §3 and is negligible near zero. Those rates, multiplied by $a$, lie in a fixed interval $[u,U]$ with $u>0$. Take $T>2U$, $0<\theta<u/(2T)$ and integer $\lambda$ tending to infinity. Put

$$
p_\lambda(v)=v^D
\sum_{j>\theta\lambda}\binom{\lambda}{j}
(-v/T)^j(1+v/T)^{\lambda-j}.
\tag{12}
$$

Every degree lies between $\theta\lambda$ and $2\lambda$ for large $\lambda$. The absolute coefficient sum is at most $e^{C\lambda}$. On a fixed complex neighborhood of $[-U,-u]$ the difference from $v^D$ is exponentially small. Indeed for $z=-v/T$ bound the complementary sum by

$$
e^{t\theta\lambda}(|1-z|+e^{-t}|z|)^\lambda
$$

with small $t>0$. The base including $e^{t\theta}$ is strictly below one on the real interval and hence on a neighborhood. On a sufficiently small fixed disk about zero the polynomial itself is exponentially small by its minimum degree and coefficient bound.

Apply $p_\lambda(\partial_s)$ at $s=0$ to the vertical component of the scaled observation. Choose

$$
h=e^{-\beta\lambda},\qquad R=e^{\gamma\lambda}.
$$

The estimates of §4, including the polynomial coefficient cost, have constants independent of $\beta,\gamma$. After multiplying by $R^4 h^{-m}$, all terms with $j>m$ are negligible exponentially by taking $\beta$ sufficiently large, since their estimates are bounded by

$$
e^{-\beta(j-m)\lambda+C\lambda(1+\log(1+j))}.
$$

The physical addition in (5) has the form $\lambda h$ times a rescaled translated profile. Its norms through any requested finite exponential weight tend to zero exponentially by increasing $\beta$ first. For $1\le j\le m$ choose $\gamma$ large enough that (7) after normalization is exponentially small. The lower orders in (6) cancel exactly by §3.

The pure background also becomes negligible, even after the fixed exponential normalization. We recall the relevant derivative estimate. For either $v_x^0$ or $\partial_3 v_x^0$, at $(at,z+tw)$ the suprema of the absolute derivatives at zero have bounds

$$
B_d\le (d!)^2 b_d^d,\qquad b_d\longrightarrow 0
\tag{13}
$$

for $d\ge1$. This is S, §§2 and 5 uniformly on the bounded clock and velocity ranges, with one extra factor of the total leaf length for the spatial derivative. That factor is absorbed in the arbitrary exponential Fourier weight by increasing it by one. In scaled variables each derivative contributes $\rho^{2d}$ in addition to the initial $\rho$. Since $\theta\lambda\le d\le2\lambda$, (13) beats every fixed exponential in $\lambda$.

## 6. Reading the translation of the local flow

Only the normalized order $m$ term of (6) remains. Omitting the common input factor it is

$$
P_m(as)-\rho^2 Q_m(as)\,\partial_3 v_x^0(a\rho^2 s,z+\rho^2s w).
\tag{14}
$$

To evaluate the polynomial of derivatives it is enough to multiply finite Taylor expansions. On a term $s^j e^{-ar s}$ the functional is $p_\lambda^{(j)}(-ar)$. For each fixed $j$ this differs exponentially little from the corresponding value for $v^D$ by (12) and Cauchy's estimate. On a fixed polynomial of degree less than $D$ both functionals vanish for large $\lambda$.

Consequently the first term of (14) gives $a^D P_m^{(D)}(0)$ up to exponentially small error. In the second, the local Taylor powers $s^l$ for $l\le N$ give exactly the terms of (2) with $G_l^{L_0}$ up to the same error, since the polynomial part of $s^l Q_m(as)$ has degree at most $l+1<D$. To justify discarding all larger $l$, Cauchy's estimate on the fixed disks about zero and the negative rates gives

$$
|p_\lambda(\partial_s)[s^l Q_m(as)](0)|\le C^{l+1}(l+J)!
$$

for a fixed $J$, by the finite representation in §3. Thus the discarded sum is bounded by

$$
\rho^2\sum_{N<l\le2\lambda}
\rho^{2l} C^{l+1}(l+J)!\,B_l/l!=O(\rho^{2N+4}).
$$

Indeed factor out $\rho^{2N+4}$, use $l!\le l^l$, $\rho l\le2$ and (13). The remaining fixed polynomial powers of $l$ are summable against a geometric bound for sufficiently large $l$. This also explains the use of a polynomial transmitting a whole interval of rates with bounded complex neighborhoods.

The jets $G_l^{L_0}$ for $l\le N$ can be replaced by the corresponding ones of the new family since the addition tends to zero exponentially in each required fixed Sobolev norm, uniformly under translation. The actual coefficients on the physical jets are

$$
c_d=R^4h^{-m}\rho^{1+2d}[v^d]p_\lambda(v).
$$

Their cost (3) is at most

$$
e^{O(\lambda)}
\max_{\theta\lambda\le d\le2\lambda}
(4b\epsilon_d)^d ,
$$

which tends to zero faster than every fixed inverse power. This proves the approximation assertion of §2.

## 7. Auxiliary jets for position and velocity

We need one additional property of the final family. For each $x\ne0$ and each finite signed measure $\tau$ of $(z,w)$ with bounded $w$, we require

$$
\int \left.\partial_s^l\partial_3 v_x(s,z+sw)\right|_{s=0}\,d\tau=0
\quad(l\ge0)
\quad\Longrightarrow\quad
(z+sw)_*\tau=0\quad(s\in\mathbb R).
\tag{15}
$$

The notation on the right denotes pushforward by the indicated map. We explain why this follows from the packet argument of F, §§2–6, with the observation differentiated vertically. This is a property used in the proof. No spatial derivative is measured by the instrument.

In F, §5 take known clock one, using the tests there with $1\in I$. Insert $\partial_3$ directly into the Fourier expansion of the approximating jets and their targets, before estimating errors. At output frequency $\xi$ in scaled variables this inserts the factor $i\lambda\xi_3$. The longitudinal packet direction in F is horizontal. Thus for $k$ leaves the extra factor costs at most $Ck$, and for fixed leaf slots, signs, bump variables and background frequencies it is **independent of the lengths on the grid**. In fact the longitudinal part has zero third coordinate, the special shift is common and the bump displacements are matched across the grid. Thus the finite-difference cancellation of F, §§3–4 is unchanged. The factor $Ck$ is absorbed in the exponential or geometric tails of F, §5, and the balanced pair of lists has limiting factors $\pm i\zeta_3$ uniformly. The leading bump average is bounded globally, with errors tending uniformly to zero except for convergence of the spatial phase, which is uniform on each bounded ball. The differentiated approximation therefore holds to arbitrary precision on bounded balls with a common bound over all positions and bounded velocities. These are countably many open approximation requirements with finitely many jets per witness, using growing integer balls, both phases, dense countable unit directions of finite support and dense frequencies with $\zeta_2\zeta_3\ne0$. As in F, each can be achieved from any finite-rank smooth band-limited background by an arbitrarily small packet addition in a fresh band.

For clarity, given the premise of (15), induct on $n$ to get

$$
\int e^{i\zeta\cdot z}(\zeta\cdot w)^n\,d\tau=0
$$

for every $\zeta$. In the differentiated truncated jets of F the omitted terms integrate to zero by the lower orders, using Fourier inversion and the integrability of the fixed jet multipliers. The approximation just proved gives both phases multiplied by the nonzero vertical frequency, a power of $\langle f,x\rangle$ and the indicated velocity power. Choose $f$ nonorthogonal to $x$. Dominated convergence and continuity in frequency finish the induction. Bounded velocities allow summation of the exponential series for the shift $sw$ and Fourier uniqueness gives (15).

## 8. One linear family, including equal radial spectra

We spell out the simultaneous construction because the estimates at large distance used a Schwartz background. Truncating a general operator at bounded frequency would not by itself give such a background uniformly on its unit ball.

Take the countably many requirements of §2 with $[a_-,a_+]=[1/i,i]$, $W=i$, $\delta=1/i$ for positive integers $i$, all $m,N,b$, both choices of designated derivative and all sufficiently large $D$ for each $m,N$, and a dense countable set of finitely supported unit vectors $f$. The functions in §3 can be fixed once per choice of $m,N,D$ and designated derivative. Include the countable requirements of §7. Each witnessed inequality is strict and continuous under small changes in the exponential norms by the finite Fourier kernel estimates of M, §2. For example, each fixed jet uses finitely many multilinear products with polynomially bounded Fourier symbols, bounded clock and velocity factors and spatial phases of modulus one.

Without a radial requirement, start at zero and meet the requirements successively by finite-rank smooth additions. Choose them small enough to converge in every exponential norm, keep the initial smallness bounds and preserve all earlier strict inequalities with positive limiting margins. For instance reserve at most $2^{-j-1}$ of the slack at the time an inequality was imposed for the change at its $j$th later stage. The limiting map works.

For equal spectra use finite-dimensional initial coordinate spaces increasing to the whole Hilbert space, enlarging them as necessary to include the current input direction. At each finite stage the map vanishes on the orthogonal complement and is an angular isometry times a smooth scalar function of radius on the active space, separately on each of the finitely many disjoint bands. Keep a pair of opposite latitude bands free of the packets on each new frequency band, as allowed by §3 and F, §5. We use two operations.

1. On adding a fresh band the new field depends only on the component along one unit vector $f$. Its angular $L^2$ norm for input $f$ is $\tau(r)$. To ensure smoothness of the radial multiplier, add an arbitrarily small smooth component along $f$ in a disjoint angular mode, with nonnegative radial amplitude $\varepsilon\chi(r)$ supported inside the fresh band and positive on the compact radial support of the packets. The new multiplier $(\tau(r)^2+\varepsilon^2\chi(r)^2)^{1/2}$ is smooth, since $\tau^2$ is smooth and outside the packet support it equals $\varepsilon\chi$ after taking the square root. Make this change after obtaining the strict inequalities. Complete the angular isometry on the rest of the active space using this same multiplier.
2. When increasing the active coordinate space, extend the isometries on the old bands to the new coordinates with the same multipliers. Do this before the new test, so the resulting background still has smooth compact Fourier support and finite rank.

For both operations use fresh orthogonal angular modes as in M, §5, with smooth even latitude cutoff in the reserved bands, azimuthal tangent polarization and distinct odd cosine orders. They respect Fourier reality. Choose their orders sufficiently high to make the changes in every previously fixed jet expression as small as desired, including the new inequalities in operation 1. Indeed on a fixed bounded band the pairing of a new mode with a fixed Fourier $L^2$ function times a spatial phase tends to zero uniformly over positions by the azimuthal estimate of M, §5. Approximation of fixed multilinear kernels in $L^2$ by finite sums of products and factorization of the phase over leaves give the assertion, also when several new modes enter. Only finitely many modes and tests are involved at each step. Previously used orders are avoided.

The extensions on old bands need not tend to zero in operator norm. Instead define the final map on each band by its consistent isometries on the increasing coordinate spaces. The new-band multipliers are chosen summably small in each fixed exponential norm, by imposing the first $j$ norm bounds at stage $j$ with summable budgets. The resulting operator has all required bounds, with identical spectra on unit inputs. The finite stages converge on each individual input in every norm by coordinate convergence on old bands and the summable tail. The uniform slack estimates thus pass to the limit pointwise on the whole unit ball with a common margin. This proves simultaneous existence in both versions.

## 9. Separating clocks, inputs and trajectories

Suppose the limsup in (1) is finite. Take integer bounds in §8 covering the measure and its position moment. For every sufficiently large $b$ integration of the combination in §2 has absolute value at most (3), since $|V_\mu^{(d)}(0)|\le(d!)^2(b\epsilon_d)^d$ for all $d>b$. Thus the integral of (2) is bounded by

$$
\left(1+\int (1+|z|)^{4+1/i}\,d|\mu|\right)\rho^{2N+2}/b .
\tag{16}
$$

We can and do require $\lambda>b$ in each test.

First take $N=0$ and the nonzero $P_m^{(D)}(0)$ option. Letting $b\to\infty$ kills the correction, giving

$$
\int a^D\langle f,x\rangle^m\,d\mu=0
$$

for every sufficiently large $D$ at each $m\ge2$. On a compact positive interval all sufficiently high consecutive powers span a dense subspace of continuous functions, by division by a fixed power and polynomial approximation. Thus arbitrary continuous clock factors are available separately for each input degree. Polarization, Stone–Weierstrass and the uniform approximation $t(1-(1-t^2)^j)\to t$ on $[-1,1]$ give all continuous functions on $B$ vanishing at zero. We have proved that the $(a,x)$ marginal of $\mu^*$ is zero.

Next induct on $N$ to prove

$$
\int H(a,x)G_N^L(a,x,z,w)\,d\mu^*=0
\tag{17}
$$

for every bounded Borel $H$. Use the $Q_m^{(D-N)}(0)\ne0$ option. The leading term of (2) vanishes upon integration by the marginal statement. The lower corrections vanish by induction. Divide (16) by $\rho^{2N+2}$ and let $b\to\infty$. This gives zero against $a^{D-N}\langle f,x\rangle^m$ for every sufficiently large $D$ at each $m$. The same density argument and measure uniqueness on the product give (17), since we restricted to $x\ne0$. All the jets are bounded on the indicated clock and velocity ranges.

Disintegrate $\mu^*$ over the $(a,x)$ marginal of its total variation, using the sign of the signed measure in the conditional measures. By (17) almost every such signed conditional measure annihilates all $G_N^L$ simultaneously. Fix such an $(a,x)$. Dividing each identity by $a^N$ gives the premise of (15) with velocity $w/a$. Hence the conditional distribution of $z+s w$ vanishes for every real $s$, by changing the time variable. Integrating back proves invisibility.

The contrapositive gives the lower bound of (1). The converse statement about zero records follows from the definition of $\Pi_t$ and the zero solution. Finally any visible difference has a first nonzero derivative at zero, so Taylor expansion gives strict sign for all sufficiently small positive times. This proves the stated identification from samples.
