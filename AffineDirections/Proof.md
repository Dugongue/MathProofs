# Synchronized gaps in the parameters of polynomial copies

Let $A\subset\mathbb R$ be bounded with at least $d+1$ distinct accumulation points, where $d\ge1$. Identify a real polynomial $P$ of degree at most $d$ with its coefficient vector in increasing order and write $P^*$ for the vector obtained by dropping the constant term. Use maximum norms and put
$$
 \mathcal S(E)=\{P:P^*\ne0,\ P(A)\subset E\}.
$$
A point $P$ of this set has **radial gaps** if for each $C>1$ there are arbitrarily small $r>0$ with
$$
 Q\in\mathcal S(E)\quad\Longrightarrow\quad
 \|Q-P\|\notin[r/C,Cr].
 \tag{1}
$$

**Theorem.** Let $h$ be a Hausdorff gauge with $h(r)/r^d\to\infty$ as $r\downarrow0$. There is a dense $G_\delta$ set $\Lambda\subset\mathbb R^d$ such that

* for every sequence of bi-Lipschitz homeomorphisms $f_j$ of $\mathbb R^d$ and nonempty open set $V$,
$$
 \mathcal H^h\left(V\cap\bigcap_j f_j^{-1}(\Lambda)\right)=\infty,
 \tag{2}
$$
and the intersection has Hausdorff dimension $d$,
* for every $\eta>0$ there is a compact $E\subset[0,1]$ of length greater than $1-\eta$ such that every $P\in\mathcal S(E)$ with $P^*\in\Lambda$ has radial gaps.

There is **no restriction on the competitor $Q$** in (1) beyond membership in $\mathcal S(E)$. For $d=1$ the result concerns the joint space of translations and dilations around a copy at a selected dilation. In particular the selected copies cannot contain a uniformly perfect subset with two or more points. At each point of such a subset other points would occur in all sufficiently small annuli of a fixed ratio.

**Examples with surviving copies.** For each $d$ we can choose $A$ to be the union of $d+1$ convergent sequences with their limits, with gaps in their logarithmic scales growing arbitrarily rapidly, and obtain both conclusions with
$$
 \dim_H\{P\in\mathcal S(E):P^*\in\Lambda\}=d+1.
 \tag{3}
$$
Thus even full Hausdorff dimension of the surviving family is compatible with these gaps.

The unrestricted Erdős similarity conjecture remains open here. For background see [Ganz on two summands](https://hexagonmath.org/pdf/2612.05234v1) and [Kulkarni and Mora Cuéllar on exceptional parameters](https://arxiv.org/abs/2611.15734). We adapt the one-direction test from *Radial gaps among affine and polynomial copies* and the sparse constraints of *Large sets of dilations with small exceptional sections under every translation*. At one accumulation point a gap can fail to detect polynomial changes nearly vanishing there. Separate annuli from different tests need not overlap. We make several limit images agree modulo the periods in a finite test. This gives a common list of radii where every displacement is detected by at least one test. We give all arguments.

## 1. Sparse periodic constraints

In $\mathbb R^b$ write $\|z\|_{\mathbb T^b}$ for the maximum distance of the coordinates to the nearest integer. For each $n$ impose
$$
 \|z/s_n\|_{\mathbb T^b}<e_n,\qquad 0<e_n<1/10.
 \tag{4}
$$
Here $e_n$ may depend on earlier choices, and $s_n$ can be taken arbitrarily small after $e_n$ is known. Given a gauge $g$ with $g(r)/r^b\to\infty$, one can arrange that for every sequence of bi-Lipschitz homeomorphisms $F_n$ of $\mathbb R^b$ with Lipschitz and inverse Lipschitz constants at most $n$ eventually, every open ball contains a compact set of infinite $\mathcal H^g$ measure on which $F_n(z)$ satisfies (4) for all sufficiently large $n$. One may obtain dimension $b$ as well by replacing $g$ near zero with $\min(g(r),r^b\log(1/r))$.

Here are details, using the possibly reduced gauge. Put $t_n=e_n s_n/(4n)$ and $t_0=1$. Within any closed cube of radius $t_{n-1}$ one can retain at least
$$
 (t_{n-1}/(4n s_n))^b
$$
closed cubes of radius $t_n$, with centers at mutual distances at least $s_n/n$, satisfying the pulled back constraint. Indeed the image of the concentric cube of half the radius contains a cube of radius $t_{n-1}/(2n)$. Use inverse images of lattice points there as centers. Take $s_n<t_{n-1}/(1000n)$.

Split mass equally among children. If the mass of a parent is at most $D t_{n-1}^b$, each child has mass at most $D L_n t_n^b$, where $L_n=(16n^2/e_n)^b$. A ball of radius $t_n\le r<t_{n-1}$ meets only boundedly many parents and at most $O_b((1+nr/s_n)^b)$ children per parent by separation. Its mass is therefore at most
$$
 O_b(D)\max\{L_n t_n^b,n^{2b}r^b\}.
$$
When choosing $s_n$ require in addition
$$
 \inf_{0<r\le t_n} g(r)/r^b
 \ \ge\ (n+1)^{2b+2}\prod_{k\le n} L_k .
$$
Begin sufficiently late inside the prescribed ball with a cube of radius $t_{n-1}$. Its initial mass density contributes just a fixed factor. The first term in the maximum including the parent density is $o(g(r))$ by the bound at $t_n$ and monotonicity of $g$. The second is $o(g(r))$ by the preceding bound at $t_{n-1}$. The resulting probability has mass $o(g(r))$ uniformly on balls of radius $r$, giving infinite gauge measure by the covering definition.

In particular we may group constraints into successive finite stages and require success at infinitely many stages of each of countably many prescribed types, each occurring infinitely often. This defines a dense $G_\delta$ set. To obtain (2), assign a single map $f_j$ to each stage so every pair of map and type recurs infinitely often. Make the stages assigned to each new map late enough for the Lipschitz bounds, using the first map in unused stages. The assertion just proved applies. A fixed invertible linear change of the constrained coordinates is allowed by composing it with the maps.

## 2. A common group of labels

Fix distinct accumulation points $a_0,\ldots,a_d$. Write $D=d+1$. Evaluation there is invertible by polynomial interpolation, so for some $B\ge2$ and every polynomial $W$ of degree at most $d$,
$$
 B^{-1}\|W\|\le\max_l |W(a_l)|\le B\|W\|.
$$
Also take $B$ large enough to bound $|W'|$ by $B\|W\|$ within distance one of the anchors. The map
$$
 P^*\longmapsto Z=(P(a_l)-P(a_0))_{l=1}^d
$$
is linear and invertible, since a polynomial equal at all the anchors is constant.

Fix an annulus ratio $C\ge2$ and a stratum of nonconstant polynomials defined by integers $J\ge2$, $1\le b_l\le d$ with
$$
 J^{-1}|u-a_l|^{b_l}\le|P(u)-P(a_l)|\le J|u-a_l|^{b_l}
 \quad(0<|u-a_l|<1/J).
$$
Taylor expansion provides such data for each polynomial. Use this data and integral $C$ as stage types. At stage $n$ with small budget parameter $0<p<1/10$, set
$$
 W_0=\max(BC,J^2),\quad k=\lceil100/p\rceil,\quad
 L=\lceil 4W_0^2 k\rceil,\quad N=D(k-1)+1,\quad m=L^N .
$$
Choose $H$ with $(1-(16 W_0)^{-Dm})^H<p$. Set $0<\tau<1/2$ with $LH N\tau<1/10$. Assign the list $R,R\tau,\ldots,R\tau^{HN-1}$ to $r_{hj}$ with $h=H,\ldots,1$ in decreasing order and $j=1,\ldots,N$ increasing inside each group. Here $R$ will be chosen later. Put $\lambda=\tau^{HN-1}$ and take $0<\delta<1$ with
$$
 \delta H N L/(W_0 k\lambda)<1/k .
$$
Choose $0<\sigma<1/(10W_0)$ with $100D Hm W_0\sigma<p$.

At each $a_l$ choose $Hm$ points $u_{lhi}\in A$ indexed in increasing lexicographic order by $(h,i)$, $1\le i\le m$, with
$$
 0<|u_{lhi}-a_l|<\min(1/J,\delta/(2BC)).
$$
The row scales $U_{lhi}=|u_{lhi}-a_l|^{b_l}/J$ are at most one with successive ratios below $\sigma$. At every row of scale $U$ impose (4) on $Z$ with $s=4W_0 U$, $e=1/(100W_0)$. Choose the points successively, one anchor after another. Each scale can be arbitrarily small, as needed in Section 1 over all stages with $b=d,g=h$ (the gauge in the theorem). Choose $R<\sigma\min U_{lhi}$ and $R<1/n$.

At each row take an independent uniform translate of a periodic union of half-open intervals of length $U/2$ and period $4W_0U$. Within each selected interval call its middle half the core. The expected length in $[0,1]$ of the set of points belonging to no group $h$ of simultaneous cores across all $Dm$ rows of that group is below $p$. Fix translates achieving this and delete that set. Also delete the collars of radius $3W_0\sigma U$ around all endpoints at each row. There are at most $10/U$ relevant endpoints there, so the total cost of collars is below $p$.

If one surviving point equals $P(a_l)$ and the stage conditions on $Z$ hold, there is a single group $h$ where **every** $P(a_b)$ belongs to all corresponding intervals. Indeed the differences between any two anchor images are within $2es<U/8$ of period multiples at each row.

For an anchor $l$, write $I_{lg}(y)$ for the first index $i$ whose test in group $g$ at this anchor misses $y$, or zero if there is none. If $P(a_l)$ and its row points survive, then in the common group
$$
 I_{lh}(P(u_{lhi}))=i,\qquad
 I_{lg}(P(u_{lhi}))=I_{lg}(P(a_l))\quad(g<h).
$$
Indeed the displacement has magnitude between $U$ and $W_0U$, flipping its own test while preserving earlier tests by the collars. Every label at a surviving point is stable under shifts of magnitude at most $2W_0R$.

## 3. The common annulus

Enumerate the vectors of $\{0,\ldots,L-1\}^N$ as $b_i$. Define
$$
 F_{g,i}=\sum_{j=1}^N\frac{b_{ij}}{W_0 k r_{gj}},
 \qquad F_{g,0}=0,\qquad
 F_l(y)=\sum_{g=1}^H F_{g,I_{lg}(y)}.
$$
For each anchor delete the points with distance from $F_l(y)y+\gamma_l$ to the nearest integer less than $p$. By averaging choose the phases $\gamma_l$ with total cost at most $2Dp$. Let $S$ be the remainder of the unit interval.

Suppose $P$ satisfies the stage conditions and its anchor and row images lie in $S$. If every radius $r_{hj}$ in the common group has a competing polynomial $Q_j$ in its closed annulus of ratio $C$ whose row images also survive, choose for each $j$ an anchor $l$ maximizing $|(Q_j-P)(a_l)|$. Some anchor occurs at least $k$ times. Keep $k$ such slots $j_1<\cdots<j_k$, put $v_s=(Q_{j_s}-P)(a_l)$, and note
$$
 r_{h j_s}/W_0\le |v_s|\le W_0 r_{h j_s},\qquad
 |(Q_{j_s}-P)(u_{lhi})-v_s|<\delta R.
$$
The latter follows from the derivative bound and the choice of row points.

Put $T=\sum_{g<h} F_{g,I_{lg}(P(a_l))}$. Choose a digit vector with unused positions zero such that, simultaneously in $s$,
$$
 \|(T+F_{h,i})v_s-s/k\|_{\mathbb T}<2/k .
$$
Indeed choose digits in decreasing order of $s$. The current step has magnitude in $[1/(W_0^2 k),1/k]$, so the first $L$ multiples cover the circle within $1/k$. Later choices change that phase by at most $LN\tau/k<1/k$.

At $w=P(u_{lhi})$ for this vector, the groups $g>h$ add at most $L H N\tau/k<1/k$ to each phase by the reverse order. Take $s$ with $s/k$ within $1/(2k)$ of $-(F_l(w)w+\gamma_l)$ modulo one. The competitor point $Q_{j_s}(u_{lhi})$ differs from $w+v_s$ by less than $\delta R$. Its labels equal those at $w$, and this error contributes less than $1/k$ in phase by the choice of $\delta$. The final distance to an integer is below $5/k<p$, contradicting survival.

Schedule every type infinitely often with summable $p$ and define $\Lambda$ by the infinitely many successes of each type as in Section 1. Use only sufficiently late deletions for the given length budget, and take a compact subset of the remainder by inner regularity. Anchor images belong to it by closure whenever the pattern does. Every selected surviving polynomial therefore has arbitrarily small gaps for each integer ratio, proving the theorem.

## 4. Keeping a full-dimensional family of actual copies

Use anchors $0,1,\ldots,d$ and
$$
 A=\bigcup_{l=0}^d\left(\{l\}\cup\{l+q_j:j\ge1\}\right),
$$
where the positive rationals $q_j<1/2$ decrease to zero and will be chosen as needed. Enlarge $B$ to be an integer. At stage $n$ take a fresh $q_j$ for each successive row. It can be arbitrarily small, so one may impose any prescribed lower bounds on successive logarithmic gaps. We keep all preceding choices.

Independently of the schedule of constraints defining $\Lambda$, impose additional constraints of Section 1 in dimension $D$ on coefficient vectors $z\in[1,2]^D$, using $g(r)=r^D\log(1/r)$ near zero. We describe the constraints so that the period in each may be arbitrarily small after the tolerance is known. Section 1 with identity maps then gives a compact set $K$ in this box of dimension $D$ satisfying all sufficiently late constraints, with a common starting index.

At each row with period $s=4W_0U$ and tolerance $e=1/(100W_0)$ for $Z$, impose (4) on $z$ with period $2^n s$ and tolerance $e/(4B\,2^n)$. This is possible simultaneously with the original requirement since $U$ is chosen at this step. For every $0\le b\le n$ the vector $2^{-b}z$ is then within $es/(4B)$ of a vector of multiples of $s$. Evaluation at the integer anchors uses integer coefficients, so all required differences of evaluations are within $es$ of multiples of $s$. Consequently for every integer $b\ge0$ the polynomials with coefficients in $2^{-b}K$ have nonconstant vectors in $\Lambda$.

One further constraint at the end of the stage ensures gaps in the added part of the host. Write $D_n$ for a common positive integer denominator of all powers through degree $d$ of every rational sample point chosen so far, including the anchors. Put
$$
 T_n=10BC R,\qquad \xi_n=\lambda/(100BC).
$$
Impose (4) on $z$ with period $s'=2^n D_n T_n$ and tolerance $\xi_n R/(4B s')$. The latter is independent of $R$, so $R$ can be chosen sufficiently small to satisfy all requirements. Also take $R<1/(n C)$ and require every future $q_j<\xi_n R/(8B)$. For $z\in K$ and $b\le n$, at all sufficiently late stages, evaluation of $2^{-b}z$ at the points chosen so far is within $\xi_n R/4$ of a multiple of $T_n$, by rounding coefficients to multiples of $D_n T_n$. Future points are covered by the derivative bound at their anchors. Hence **all** images of $A$ under these polynomials are within $\xi_n R$ of this lattice.

For the desired length budget take $0<\rho<\min(\eta/4,1/4)$ and fix $b$ so large that the compact union $Y$ of the images of $A$ under $2^{-b}K$ lies in $[0,\rho]$. Use as host $Y$ together with a compact subset of $[2\rho,1]$ remaining after the ordinary late deletions, leaving length greater than $1-\eta$.

To verify (1) for the enlarged host, take arbitrarily late successful stages for $P$ of the required type. If an anchor image lies in $Y$, every competitor in any tested annulus moves that image by at most $BC R$ and therefore must keep it in $Y$ by the separation of components. The lattice estimate bounds its movement by $2\xi_n R<\lambda R/(BC)$. Such an anchor cannot maximize the movement for a competitor since that maximum is at least $\lambda R/(BC)$. If all anchors lie in $Y$, no competitor exists. Otherwise use any anchor in the other component to obtain the common group. The maximizing anchors all lie in this other component. Their row images for $P$ and the competitors stay in the same component for sufficiently late stages, since the row distances tend to zero and the competitors converge uniformly to $P$ on $A$. The argument of Section 3 uses only the tests at such anchors and yields the required gap. Finally the surviving family includes $2^{-b}K$, proving (3). $\square$

