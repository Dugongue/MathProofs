# Four constants from finite observations

This note gives a shorter spectral truncation for the real Grothendieck constant, a two-sided error test for a single crossing median, and bridge bounds with polynomial exponents independent of dimension. The estimates are uniform in the objects eliminated by the reductions. They give exact convergent representations. Whether the constants admit further evaluation remains open.

The [Atlas release](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) asks for exact values in entries 203, 284, 366 and 499. No numerical record, priority, formal verification or resolution of those entries is claimed.

## 1. A heat cutoff for the real Grothendieck constant

Let $K$ be the least uniform upper bound on the ratio for the unrestricted real unit-vector optimum $V$ over the sign optimum $S$ of any nonzero finite real matrix. Both optima maximize the bilinear score, with inner products replacing multiplication for vectors. Negating one side absorbs absolute values. Put $I=1/K$. We use the classical $1\le K\le2$. For the upper bound, expand $\sin(\pi t/4)$ in tensor powers, splitting absolute coefficients by square roots between the two inputs and putting the signs on one side. Since $\sinh(\pi/4)<1$, pad in mutually orthogonal directions to obtain unit vectors. Random hyperplane signs now have expected product $2\arcsin(\sin(\pi t/4))/\pi=t/2$ by the planar angle formula.

Take $d=2^k$, $k\ge6$, and $M=\lceil d\sqrt{k}\rceil$. On the unit sphere in $\mathbb R^d$ with probability measure let $\Pi_j$ project onto harmonics of degree $j$. Use odd indices through $M$, $q_1=1$, and other $q_j$ in $[-1,1]\cap d^{-1}\mathbb Z$. Define

$$
Q_q=\sum q_j\Pi_j,\qquad
v(q)=\sup_{|f|,|g|\le1}|\langle f,Q_q g\rangle|.
$$

**Theorem 1.** The finite list satisfies
$$
 I\le\min_q v(q)\le I+6/d.
$$
The retained dimension $N$ satisfies $\log N\le \tfrac12 d\log\log d+O(d)$. In the earlier Poisson construction with cutoff $kd$ the corresponding leading coefficient in the dimension bound was one.

**Dimension reduction.** Fix maximizing vectors in their finite span. For a standard Gaussian matrix $G$ with $d$ rows write $Z_u=Gu$, $F_u=Z_u/\|Z_u\|$, $c=\mathbb E\|Z_u\|/d$. The residual $F_u-cZ_u$ is orthogonal in vector $L^2$ to every $Z_v$ by Gaussian regression. Its squared norm is $1-w$ with $w=dc^2$. Integration by parts in the radial density gives $\mathbb E R=(d-1)\mathbb E(1/R)$ for $R=\|Z_u\|$, whence $w\ge1-1/d$. The residual score is at least $-(1-w)V$ by normalizing these Hilbert vectors, whose span is finite. The linear score is $wV$. Consequently the dimension-$d$ optimum $V_d$ is at least $(1-2/d)V$ without any dependence on the matrix size.

**Dual reduction.** The normalized zonal kernel $P_j(s\cdot t)$ is the Gram kernel of the evaluation vectors of degree $j$ divided by their common norm. In particular $P_1(t)=t$. The kernel of $\Pi_j$ is $H_j=(\dim\Pi_j)P_j$, with dimension denoting rank. See [Axler, Bourdon and Ramey, chapter 5](https://www.axler.net/HFT.pdf). The vector score of the kernel of $Q_q$ on inputs $s,t$ is one since it fixes coordinates. Integrate the kernel over pairs of partition cells and use unit representatives. Sign scores are at most $v(q)$ and vector scores tend to one as mesh tends to zero. This proves the lower bound.

For the other direction take dimension-$d$ optimizers $u_i,v_j$ for a matrix $a$. Average $\sum a_{ij} f(Uu_i)g(Uv_j)/V_d$ over Haar rotations and reflections $U$. Its bounded-input norm is at most $S/V_d$ by convexity. The multipliers are
$$
 b_l=\sum a_{ij}P_l(u_i\cdot v_j)/V_d,\quad b_1=1,\quad |b_l|\le(1-2/d)^{-1}.
$$
Indeed conditioning on the first point averages the second over its latitude. The stabilizer average on degree $l$ projects onto the zonal line, giving exactly $P_l$ times evaluation at the first point. The norm estimate follows from the Gram description. Density extends the computation to $L^2$ since each summand is bounded by the product of the two norms.

On one input take the odd part and apply spherical heat flow for time $1/d^2$. Both contract the supremum norm. For heat this follows from the maximum principle, first on smooth inputs and then by bounded approximation in $L^2$. The polar Laplacian on homogeneous harmonic polynomials gives eigenvalues $-\lambda_l=-l(l+d-2)$. Restore multiplier one at degree one by multiplying by $\exp((d-1)/d^2)$. For $l>M$ the absolute multipliers are at most
$$
 e^{-k+1/d}/(1-2/d)\le1/d.
$$
For odd $l\ge3$ they are at most $e^{-(2d+4)/d^2}/(1-2/d)\le1$, since $-\log(1-x)\le x+x^2/(2(1-x))$ at $x=2/d$. Thus discarding the tail and rounding the retained coefficients costs at most $1/d$ in total by orthogonality on disjoint degrees and the $L^2$ unit bound. The result is at most
$$
 \frac{e^{1/d}}{1-2/d}\frac SV+1/d.
$$
Use $e^{1/d}\le(1-1/d)^{-1}$ and take the infimum over matrices. Finally $N\le\binom{M+d}{d}\le(e(1+M/d))^d$ by counting monomials.

### Eliminating the remaining functions

Here are finite arithmetic instructions so the theorem does not depend on an oracle for $v$. Use the vector $Y$ of a real orthonormal basis of retained harmonics, so $\|Y\|=\sqrt N$. Put $m=2Nd^2+1$ and let $P(t)$ be the expected majority sign of $m$ independent signs with mean $t$. For unit $x,y$ in $\mathbb R^N$ set
$$
 f_x=P(x\cdot Y/\sqrt N),\quad F_q(x,y)=\langle f_x,Q_q f_y\rangle,\quad
 L=2dN\lceil\log_2(1+4dm)\rceil .
$$
For independent uniform $x,y$ form $B_d=\min_q(\mathbb E F_q^L)^{1/L}$. Then
$$
 \boxed{(B_d+4/d)^{-1}\le K\le(B_d-6/d)^{-1}} .
$$

Indeed $P$ is $m$-Lipschitz by coupling. For empirical mean $W$, Jensen and the standard deviation bound give $|t|-tP(t)\le \mathbb E|W-t|\le m^{-1/2}$. Against $Q_q g=a\cdot Y$, $\|a\|\le1$, choosing $x$ in the direction of $a$ loses at most $\sqrt{N/m}\le1/d$ from the optimal sign response (zero needs no choice). Repeat on the other side by self-adjointness. Each argument of $F_q$ has Lipschitz constant at most $m$. Two caps of chordal radius $1/(2dm)$ about a maximizer therefore retain $v(q)-3/d$. Each has mass at least $(1+4dm)^{-N}$ by covering with a maximal separated set and packing ambient half-radius balls. Taking the $L$th root loses at most another $1/d$ since $v(q)\le1$. Thus $I-4/d\le B_d\le I+6/d$, proving the displayed enclosure with positive denominators.

The moments are rational. Expand the power using separate sphere variables for each kernel copy. Integrate $x,y$ by replacing products of $2b$ linear forms by the sum over pairings of products of paired inner products divided by $N(N+2)\cdots(N+2b-2)$, and odd products by zero. This rule follows by Gaussian moments and independence of the radius. Replace $Y(s)\cdot Y(t)$ by $\sum H_j(s\cdot t)$, using
$$
 H_j(t)=[z^j] (1-z^2)(1-2tz+z^2)^{-d/2}.
$$
Integrate the remaining monomials by the same rule in dimension $d$. This uses only finite rational arithmetic before the positive root. The size remains prohibitive.

Background includes [Raghavendra and Steurer](https://www.dsteurer.org/paper/grothendieck.pdf), [Naor and Regev](https://arxiv.org/abs/1205.6415) and [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477). The spherical game and majority moment construction here adapt the earlier note *The real Grothendieck constant by counting circuits*. The change is the heat cutoff and its error analysis.

## 2. A square crossing median with two observable errors

Write $G$ for the square lattice and $G^*$ for the graph adding both diagonals of every face. For either graph let $H_n(p)$ be the occupied horizontal crossing probability in the vertex square $[0,n]^2$, and $f_r(p)$ the probability that zero connects to sup radius $r$ inside its radius-$r$ box. A star denotes the matching graph. Use the classical matching facts $p_c^*=1-p_c$ and $H_n^*(1-p)=1-H_n(p)$ by rotation and pixel duality, as in [Zeng](https://arxiv.org/pdf/1309.2273).

Let $h$ be the unique root $H_n(h)=1/2$, $n\ge1$. Existence and strict increase follow from the monotone coupling and a pivotal configuration. Put
$$
 D_n(p)=\min\left(1,\frac{3+16\sum_{r=1}^{n} f_r(p)}{n+1}\right),\qquad
 C_n=\tfrac14\log(512(n+1)^2).
$$

**Theorem 2.** For every $n$,
$$
 \boxed{h-C_nD_n(h)\le p_c\le h+C_nD_n^*(1-h)} .
$$
Both errors tend to zero at a power rate up to a logarithm. All inputs are finite counting polynomials at a single algebraic parameter. For a rational enclosure $a\le h\le b$, substitute $a,b$ for the left and right centers respectively and use $D_n(b),D_n^*(1-a)$ for the errors. A rational upper bound on $C_n$ suffices.

**Critical floor.** In either graph,
$$
 f_m\le 8(m+1)H_m,\qquad f_{3m+1}\le8(2m+1)f_m^2.
$$
For a first exit to the right side of the radius-$m$ box keep the part from the last visit to abscissa zero. If its vertical span is at most $m$, it crosses one of $m+1$ vertical translates of a square horizontally. Otherwise it contains a vertical crossing of one of them. Rotate for the other sides. For the second bound sum over the intermediate vertex on the radius-$(2m+1)$ shell. Its radius-$m$ box and the original one are disjoint and both require arms. Hence $g_m=64(m+1)f_m$ obeys $g_{3m+1}\le(3/4)g_m^2$. If $H_n<1/(512(n+1)^2)$ then $g_n<1$, excluding percolation even at a slightly larger parameter by continuity. Thus at criticality $H_n$ is at least this floor in both graphs.

**One-sided integration.** In a uniform random column query all sites and explore all occupied components touching it, including the sites needed to delimit them. Every horizontal crossing meets that column. At column distance $s\ge2$ a queried vertex must have a neighbor with an occupied arm to distance $s-1$. There are at most eight neighbors and two offsets at each distance. This directly bounds maximum query probability without conditioning.

For completeness, replace each queried bit by an independent fresh bit, continuing the decision process using the original answers. Given the transcript the final hybrid has product law independent of the original answer. Before each replacement, conditional on the past, the hybrid also has product law. The probability of changing the answer at a selected bit is $2p(1-p)$ times its pivotal probability. A union bound, followed by differentiation in the separate site parameters, yields
$$
 H_n(1-H_n)\le D_n(p)p(1-p) H_n'(p).
$$
If $h\ge p_c$, integrate the derivative of the log odds from $p_c$ to $h$. It is at least $4/D_n(h)$ throughout by monotonicity. The critical floor bounds the total change by $4C_n$. This proves the left inequality. If $h\le p_c$, repeat in the matching graph at median $1-h$. The other side in each case is automatic.

**Why the measured errors vanish.** We use the critical fixed-aspect-ratio crossing bounds for the matching pair in [Zeng, sections 3â€“4](https://arxiv.org/pdf/1309.2273). See also [KÃ¶hler-Schindler and Tassion](https://arxiv.org/abs/2011.04618). At either critical point $f_r\le A r^{-\eta}$ for common $A$ and $0<\eta<1$. Indeed in the annulus between radii $s$ and $2s$, long crossings of the opposite color in four side strips give a surrounding barrier with uniformly positive probability by positive association. Adjacent crossings join in the corner squares, since intersecting diagonals of matching paths also have adjacent endpoints. A nearest-neighbor path cannot cross a matching edge in its interior. Taking scales separated by a factor four gives independent trials.

Below criticality $D_n\le A' n^{-\eta}$ by monotonicity. If $h<p_c$, integrate the same log odds inequality up to $p_c$ with this bound, using the complementary critical floor. If $h>p_c$, do this in the matching graph. Thus $|h-p_c|=O(n^{-\eta}\log n)$. To transfer the arm bound to the possibly supercritical median put $r=\lfloor n^{\eta/4}\rfloor$. The shared uniform coupling gives
$$
 f_r(h)\le f_r(p_c)+(2r+1)^2|h-p_c|.
$$
All longer arms are bounded by this one. Splitting the defining sum at $r$ gives $D_n(h)=O(n^{-\eta^2/4})$, and identically for the starred term. No unknown constant appears in the finite certificate.

This uses the earlier notes *A single smooth quadrature for the square-lattice site threshold* and *Two crossing directions certify a site threshold*. The new test uses one median and local arm data in place of integrating a distribution. Related results include [Zhang and Yang's animal expansion](https://hexagonmath.org/2612.02114v1) and [Xu's bounds](https://hexagonmath.org/2611.01212v4).

## 3. Free transverse endpoints for both walk constants

Let $d\ge2$, $m\ge2$. Range means maximum coordinate span. A weak bridge starts at a minimum and ends at a maximum of a specified signed coordinate. Sum $z^{|\beta|}$ over rooted self-avoiding weak bridges of range in $[m,8m)$, once per eligible signed coordinate, to form $F_m(z)$. Length counts edges. This polynomial is finite because all vertices lie within distance $8m$ of zero. Put
$$
 P=32d^2m,\quad B=(100dm)^4,\quad F_m(s)=B^{-16},\quad F_m(t)=P .
$$
Straight walks and positivity give unique positive roots.

**Theorem 3.** For the unrestricted connective constant $\mu_d$ and the growth rate $\lambda_{4m}$ allowing returns only when the intervening subwalk has range at least $4m$,
$$
 \boxed{1/t\le\mu_d\le\lambda_{4m}\le1/s},\qquad
 \log(t/s)\le\frac{\log P+16\log B}{m}.
$$
In particular the polynomial powers are independent of $d$. The estimate concerns the full lattice. A tube bound requires separate control of transverse drift.

We adapt the extrema partition in *A spatial decomposition and two roots for the connective constant* and the pairing in [Finite boxes and the connective constant](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/). The key change is which endpoints must be observed to invert the pairing.

**Lower bound on growth.** Both growth rates exist by submultiplicativity. Write $x=1/\mu_d$. Fix a signed direction and span $h<8m$. The mass at $x$ of all weak bridges of this span and range below $8m$ is at most $1/x\le2d$, including the empty bridge when applicable. Indeed concatenate $k$ independently chosen bridges, inserting one positive longitudinal step after each. Transverse coordinates continue from the current endpoint. The slabs are disjoint and the first hits of levels $j(h+1)$ identify the separators, even at zero span. For $0<z<x$ the expression $(z\sum_\beta z^{|\beta|})^k$ is bounded by the finite walk susceptibility. Take $k$th roots and then $z\uparrow x$. Summing over spans and directions gives total mass at most $P$. Hence $x\le t$.

**Perpendicular supports.** Work at $1/(2d)\le z\le x$. Consider rooted simple pieces of range below $4m$, starting at a minimum of $X$ and ending at a minimum of a perpendicular signed coordinate $Y$. Use coordinates in which the start has $X=0$ and the end has $Y=0$. Let $a$ be the terminal $X$ coordinate. First take the family with $\max X\le2a$. For each $a$ write $A_a$ for its mass.

Pair two such paths with the same $a$. Follow the first, step down in $Y$, then follow the second in reverse after applying
$$
 (X,Y,Z)\mapsto(2a-X,-1-Y,Z+v)
$$
where $Z$ denotes all other coordinates and $v$ aligns the two terminal transverse positions. The image is a weak bridge of span $2a$ in $X$. Its range is below $8m$ since the $Y$ spans add with one separating step and the other coordinate intervals overlap at the join. Its two parts are disjoint. In the rooted output the separating level is unknown, but the initial height above it has just $4m$ possibilities. Given that height the unique downcrossing recovers both step words. The output span recovers $a$. Thus $z\sum_a A_a^2\le4mP$. Restricting both pieces to range at least $m$ gives the same inequality with $F_m(z)$ in place of $P$. Cauchyâ€“Schwarz over at most $4m$ choices gives total mass at most
$$
 4m\sqrt{2dP},\qquad\text{or}\qquad 4m\sqrt{2dF_m(z)}
$$
respectively. No transverse endpoint count occurs.

**Exposed pieces.** An exposed endpoint is extreme in some signed coordinate. Among rooted simple pieces of range below $4m$ with both ends exposed, total mass is at most $B$. For those of range at least $2m$ it is at most $B\sqrt{F_m(z)}$ if $F_m(z)\le1$.

To check this, fix the two supports. Opposite faces give a bridge. For equal faces split at a farthest point from the face, reversing the suffix to obtain two bridges. For perpendicular faces the preceding pairing covers $\max X\le2a$. Otherwise split at the first maximum $M>2a$. The prefix is a bridge. In the suffix use $X'=M-X$, whose maximum is at most $M\le2(M-a)$, so the pairing estimate applies. The step words reconstruct the original by translation. Dropping compatibility only increases the sum. A piece of range at least $2m$ has some factor of range at least $m$ by subadditivity of range. With $U=4m\sqrt{2dP}$ each family therefore costs at most $(1+P)(1+U+P)$, or twice this times $\sqrt{F_m(z)}$ under the large range restriction. Multiplying by $(2d)^2$ still gives at most the asserted constants since $U\le32d^2m^2$.

**Partition and upper bound on growth.** For a walk of range $D\ge4m$ choose a signed coordinate attaining it with minimum zero before maximum $D$, at times $a<b$. After $a$ let $r$ first hit $\lfloor D/2\rfloor$. Choose $v$ minimizing the coordinate on $[r,b]$ and $u$ maximizing it on $[a,v]$. Then $r\le u\le v$, the pieces $[a,u],[v,b]$ have range at least $2m$, and $[u,v]$ is a reverse bridge if nonempty. Cut at $a,u,v,b$, omitting empty pieces. Each cut is exposed on both sides. Recurse on children of range at least $4m$. Length strictly decreases and endpoint exposure is inherited.

If there are $I$ internal nodes and $K$ leaves of range at least $2m$, then $2I\le I-1+K$ by counting large children. There are at most $4I+1\le4K-3$ leaves. This holds even with repeated vertices. Under the relaxed rule all leaves are simple. The first and last leaves cost at most a finite constant $C_m\ge1$ each, since their lengths are bounded. All interior leaves satisfy the exposed estimates.

If $F_m(z)\le B^{-16}$, for a fixed pattern of $L$ leaves with $K$ large ones the mass is at most
$$
 C_m^2 B^L B^{-8(K-2)}\le C_m^2 B^{16-4K}.
$$
The ordered step words suffice for reconstruction, so summing over fewer than $2^{4K+1}$ patterns for each $K$ converges. Walks of range below $4m$ add finite mass. At $x$ even ordinary susceptibility diverges because $c_n\ge\mu_d^n$. Hence $s<x$. Apply the argument at $s$ if $s\ge1/(2d)$, otherwise use $\lambda_{4m}\le2d$. Finally every exponent is at least $m$, so $(t/s)^m\le PB^{16}$. This proves the theorem for both $d=2$ and $d=3$.

### What the Euler products recover

In the earlier *Two Euler products for the square-lattice connective constant*, write $b_j$ for strict-start bridge counts, $c_j$ for all simple counts. At the reciprocal alphabet size, a primitive-cycle expansion with allowed alphabet size $u$ divided out of a larger alphabet of size $v$ contributes $(1-u/(2d)^n)/(1-v/(2d)^n)$ by summing repeated words in the logarithm. For a cut at $i$ the bridge and simplicity tests give ratios $b_n/(b_i b_{n-i})$ and $c_i c_{n-i}/c_n$. With weight $2/((n-1)n(n+1))$ the sum over cuts telescopes because
$$
 \frac{2\sum_{j\le n}a_j}{n(n+1)}-\frac{2\sum_{j<n}a_j}{(n-1)n}
 =\frac{2\sum_{i=1}^{n-1}(a_n-a_i-a_{n-i})}{(n-1)n(n+1)}.
$$
Thus at word cutoff $N$ the logarithms are precisely the weighted average $2\sum_{j\le N}\log b_j/(N(N+1))$ and $\log(2d)-2\sum_{j\le N}\log c_j/(N(N+1))$. The products reorganize the ordinary counts. This calculation gives no additional equation for either value.

## 4. Uniform recovery and its limit

The Universal Engine question here is which finite observations suffice for recovery with the same error for every hidden choice. The first proof retains harmonic moments and discards the matrix size. The second retains arm counts and discards the infinite cluster. The third retains a span and at most one separating height in the paired word, discarding all transverse coordinates of the join.

For each constant take successive dyadic scales (starting at 64 for the first and 2 for the others) in its theorem. Round the endpoints outwards to dyadic rationals with rounding loss at most $2^{-j}$ per side at stage $j$, then intersect all intervals through that stage. If $l_j,u_j$ are the resulting endpoints, each value has two nonnegative-increment descriptions
$$
 l_1+\sum_{j\ge1}(l_{j+1}-l_j)
 =u_1-\sum_{j\ge1}(u_j-u_{j+1}).
$$
Both tails after stage $j$ are bounded by $u_j-l_j$, which tends to zero by the respective theorem. For real arithmetic one can use strict outward slack to avoid testing equality. This final step works for any computable real given enclosures. The specific content lies in the estimates preceding it. It does not settle the interpretation of exact determination.

[Finite checks](checks.py) exercise the reductions on small instances. They do not test an infinite limit.

The checks enumerate all configurations through a four-by-four vertex square and verify matching duality coefficient by coefficient. They recover 2,172 seven-step square walks and 16,926 six-step cubic walks, and check 21,801 and 3,363,356 ordered perpendicular pairs respectively. The partition tests use the smaller scale $m=1$ to exercise cuts on short paths. The heat checks use floating point only for small scalar inequalities. They do not evaluate the moment formula.
