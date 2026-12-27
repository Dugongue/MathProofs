# Rotational scalar games with all polynomial moments at the endpoints

Write $K$ for the real Grothendieck constant. On a fixed sphere $S^{d-1}$, $d\ge2$, let $M_t$ average over the latitude of inner product $t$ with the argument, including the deterministic endpoints. Use uniform probability on the sphere. For a finite real signed Borel measure $\mu$ on $[-1,1]$, put
$$
 T=\int M_t\,d\mu(t),\quad
 S=\sup_{|f|,|g|\le1}\langle f,Tg\rangle,\qquad
 V=\int t\,d\mu(t).
$$
The supremum is over real measurable functions. Each $M_t$ is a self-adjoint contraction by rotational symmetry. Call $\nu=(\mu-\check\mu)/2$ the odd part, where the check denotes reflection at zero.

**Theorem.** If $V>0$ and for every positive integer $p$
$$
 \int_{|t|<1}(1-t^2)^{-p}\,d|\nu|(t)<\infty, \tag{1}
$$
then $V<KS$. Arbitrary endpoint atoms are allowed. An earlier argument in *A necessary endpoint condition for rotational scalar games* needed an exponential moment of $|t|/\sqrt{1-t^2}$. Here we need only (1). For instance atoms at $t_n=\sqrt{1-n^{-2}}$ of mass $e^{-\sqrt n}$ for $n\ge2$ satisfy (1) and fail that exponential condition.

This is a statement about a fixed input sphere and the displayed vector assignment. It does not exclude minimizers in the infinite-dimensional Gaussian dual problem, distributional spherical multipliers, or equality for measures failing (1). The proof extends a finite-matrix sign-boundary argument to a continuum of latitudes. All necessary details are given below.

## 1. Equality forces conditional sign inequalities

Replacing $\mu$ by $\nu$ keeps $V$ and cannot increase $S$, since it amounts to taking the odd part of a test. We use [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477). It supplies a probability mixture of graded Gaussian odd signs $f,g$ with averaged correlation $t/K$. The inputs are countably many independent standard Gaussian coordinates, with positive integer grades $r_a$. Reversal negates precisely the odd-grade variables. For a unit vector $w$ use
$$
 Z(w)_a=\langle G_a,w^{\otimes r_a}\rangle
$$
with independent standard Gaussian tensors on $(\mathbb R^d)^{\otimes r_a}$. Corresponding inputs have correlation $\langle w,w'\rangle^{r_a}$. Thus the sphere tests $f(Z(w)),g(Z(w))$ attain $V/K$ in expectation. All integrations can be made with measurable representatives, and changing them on Gaussian null sets has no effect by Fubini. This proves the weak bound and permits assuming $\mu=\nu$ in an equality case.

Assume equality. First $a_0=\mu(\{1\})-\mu(\{-1\})$ must vanish. Indeed the Hermite profile $q_j=V^{-1}\int t^j\,d\mu(t)$ on odd indices has first entry one and value at most $S/V=1/K$, by applying the same spherical realization to any sign pair. The [endpoint atom theorem](Atom11.md) forces $a_0=0$.

Almost every pair attains $S$ almost surely over the tensors. Changing either output to a best response gives a pointwise sign inequality almost surely for almost every central direction. By rotational invariance it holds almost surely at any one fixed direction $u$. Fix such a pair, and write $X=Z(u)$. The inequalities are
$$
 f(X)(a_0g(X)+R_g)\ge0,\qquad
 g(X)(a_0f(X)+R_f)\ge0 .                                  \tag{2}
$$
Here $R_g$ integrates $g(Z(v))$ over the open latitudes, with
$$
 v=tu+\sqrt{1-t^2}e.
$$
Take one representative $e$ of each line in $u^\perp$, with uniform projective probability $\sigma$, using a hemisphere whose boundary has measure zero. This gives the same integral as uniform oriented directions, since $(t,e)\mapsto(-t,-e)$ negates the argument and $\mu$ is odd. For $d=2$ there is just one line. The interior measure is nonzero, since otherwise the positive score $V$ equals $S$, whereas $K\ge\sqrt2$ by the sign matrix with rows $(1,1),(1,-1)$.

## 2. Freezing finitely many variables

Call a sign a ridge if it is a measurable function of one linear grade-one standard Gaussian variable, allowing square-summable unit coefficients. Pad with unused coordinates as necessary.

Keep the tail of $X$ beyond a finite initial block of $m$ coordinates fixed and call the first block $x$. The remaining perpendicular tensors $W_a$ are independent standard Gaussians on the complements of $u^{\otimes r_a}$. At a neighbor the first-block inputs have the form
$$
 t^{r_a}x_a+s_a\langle W_a,E_a\rangle,\quad
 s_a=\sqrt{1-t^{2r_a}},\qquad
 E_a=\frac{v^{\otimes r_a}-t^{r_a}u^{\otimes r_a}}{s_a}.
$$
Let $D$ be the intersection of the essential closures of the two sign sets of $f$ on this finite slice. At every $x\in D$ we have $R_g=0$ almost surely. Indeed (2) holds almost surely for almost every $x$, and we may approach each point of $D$ from both signs by the continuity below. The probability over the central tail that $D$ is nonempty tends to one as $m$ increases. The conditional mean given that tail tends to zero by reverse martingale convergence and tail triviality, and if both signs occur in positive measure, connectedness gives a common boundary.

Here are the details of the freezing. At fixed tails, the integral is continuous in $x$ in $L^1$ of the perpendicular randomness. Indeed each finite slice is bounded and translations are continuous against a nondegenerate Gaussian density. Integrate by dominated convergence, since $s_a>0$ in the interior. This works also after freezing the perpendicular tail. We may thus arrange the identities on a countable dense subset of $D$ simultaneously and extend by continuity once the perpendicular tail has been frozen.

Denote the resulting slice of $g$ at a neighbor by $h_{e,t}$.

## 3. Fourier localization

Take the distributional Fourier transform in the finite array $W=(W_1,\ldots,W_m)$. A summand with fixed $e,t$ is a function of the $m$ coordinates $\langle W_a,E_a\rangle$. Put $H_{e,t}(y)=h_{e,t}((s_a y_a)_a)$. Apart from a common normalization the Fourier transform is the pushforward of
$$
 \exp\left(i\sum_a \xi_a t^{r_a} x_a/s_a\right)\widehat H_{e,t}(\xi)
 \quad\text{by}\quad
 \xi\longmapsto(\xi_a E_a)_a .                              \tag{3}
$$
This follows by orthogonal splitting into the displayed coordinates and their complements. The integrated transform vanishes off zero, since the sum is constant. Testing and integration commute directly by boundedness in physical space. On any compact frequency region the transforms of all $H_{e,t}$ have a common finite order bound, since the $L^1$ norm of the inverse transform of a test there is controlled by finitely many uniform derivatives by integration by parts.

Suppose first that an active grade $r_a\ge2$ was selected. On $\xi_a\ne0$ the image in (3) recovers the parameters $e,t,\xi$ smoothly in local charts. Indeed project the $a$th tensor onto $(u^\perp)^{\otimes r_a}$ to get a nonzero multiple of $e^{\otimes r_a}$. This recovers the line and its locally chosen representative. The ratio of its component along $u\otimes e^{\otimes(r_a-1)}$ to the component along $e^{\otimes r_a}$ is $t/\sqrt{1-t^2}$. This determines $t$, then all $\xi_j$ by scalar products. These recovery maps extend smoothly to neighborhoods of the image, for instance recovering the line locally by contracting all but one factor with a fixed nearby direction and projecting to $u^\perp$.

Consequently on compact subcharts away from the hemisphere seam, endpoints and $\xi_a=0$, one may test (3) by arbitrary smooth compactly supported functions of $(e,t,\xi)$. Compose with the local recovery maps and insert ambient cutoffs equal to one near the compact support, using a finite partition of unity. No other image sheets enter locally by the same recovery formulas. At even one $x\in D$, cancel the smooth nonvanishing phase this way. Testing by products of parameter and frequency functions forces $\widehat H_{e,t}=0$ on $\xi_a\ne0$ for almost every neighbor with respect to $\sigma\times|\mu|$. Here and below use a countable dense family of frequency tests and countably many charts. A bounded function with this support restriction ignores that variable. Indeed smooth it by convolution with Schwartz approximate identities of compact Fourier support. The smooth functions restricted to lines parallel to that axis have spectrum at zero by Fourier inversion for compactly supported distributions. They are bounded polynomials, hence constant, and local $L^1$ convergence gives the same independence in the limit. If a coordinate $a$ of grade at least two is active in $g$, include it in all sufficiently large blocks. The probability that a random neighbor slice ignores that coordinate tends to one, by the nonemptiness of $D$ with probability tending to one. Here sample the neighbor under normalized total variation. Before freezing, all its inputs have standard product Gaussian law. The expected conditional variance in the chosen coordinate is therefore at most the exceptional probability, so is zero. This excludes all higher grades from $g$ and by symmetry from $f$.

We now use only grade-one inputs, padded to an infinite list. Repeat the freezing above. In (3) all $E_a=e$. Off $\xi=0$ we recover the line of $e$ and $\xi$ locally, but no longer $t$. The same localization using any nonzero component gives, almost surely for the frozen data and almost every $e$,
$$
 \int e^{i\lambda(t)\xi\cdot x}\widehat H_{e,t}(\xi)\,d\mu(t)=0
 \qquad(x\in D,\ \xi\ne0),\qquad
 \lambda(t)=t/\sqrt{1-t^2}. \tag{4}
$$
Use a countable dense subset of $D$ and continuity against frequency tests by (1). We show how to separate the latitudes without analyticity.


## 4. Directions of almost constant slabs

Fix a head of $k\ge2$ coordinates. For a closed set $C$ of lines in this head and $m\ge k$, consider the event $E_m^+(C)$, depending only on the tail after coordinate $m$. It says that on the $m$-variable slice there are affine hyperplanes
$$
 \eta_i\cdot x=b_i,\qquad \|\eta_i\|=1,
$$
with bounded offsets, converging normals and limiting normal having nonzero projection on the head in a line of $C$. In the ball of radius $i$ about zero, some open slab of positive width around the $i$th plane has $f=+1$ almost everywhere. There is no uniform lower bound on the widths. Define $E_m^-(C)$ with the other sign.

These events are measurable. Equivalently, for some integer $M$, at every sufficiently large integer radius $i$ there is such a slab with offset at most $M$ in magnitude, head projection norm at least $1/M$, and projected line within $1/i$ of $C$. Compactness and subselection give the plane formulation, and one can increase $M$, pass to larger radii and shrink widths to obtain strict parameter inequalities and rational data before normalizing. Constancy on each such truncated slab is tested by integration.

For either sign the events decrease in $m$ up to null sets. Indeed restricting from $m+1$ variables to $m$ at a fixed last coordinate preserves the limiting head projection after renormalization, keeps offsets bounded, and still gives radii tending to infinity. Fubini applies to the countable rational slab witnesses. Consequently each limiting probability is zero or one by the Gaussian tail law. The two signs have equal probabilities by oddness. Moreover $E_m^+(C)$ and $E_m^-(C')$ cannot hold together for disjoint closed sets $C,C'$. The limiting normals would be transverse. The two planes at each sufficiently large index then intersect at bounded distance from zero, by solving their two equations in the span of their normals. Their open slabs overlap in positive measure inside the ball.

It follows that there is at most one exceptional head line. More precisely, there is a line $L_k$ such that for every compact set $C$ avoiding it both event probabilities tend to zero. To see this, start with the whole projective space. If its limiting probability is zero choose any line. Otherwise successively cover by finitely many closed subsets of decreasing diameter and retain a nested subset of limiting probability one. This is possible since the event for a finite union is the union of the events, by the limiting normal definition. The nested sets converge to one line, and every compact set avoiding it is disjoint from a sufficiently late member.

Fix such a $C$ and take an $m$-slice where neither event occurs. If $P$ is any compact family of unit normals with head projection nonzero and projected line in $C$, then for every finite $B$ there is a finite $R$ such that
$$
 [-B,B]\subset\{\eta\cdot x:x\in D,\ \|x\|\le R\}
 \quad\text{for every }\eta\in P. \tag{5}
$$
Otherwise choose a missing offset for arbitrarily large closed balls. On a smaller ball a thin open slab at that offset misses $D$ by compactness. For large balls the truncated slab is nonempty and convex. The sign must be almost everywhere constant there, since the two essential closures cover it without intersecting. Subselect a common sign and converging normals to contradict the choice of slice.

## 5. Recovering the latitude measure

Take any open frequency region on which the head projection is nonzero with line in the interior of $C$. We prove on that region, for every real $w$,
$$
 \int e^{i\lambda(t)w}\widehat H_{e,t}\,d\mu(t)=0. \tag{6}
$$
Fix a smooth compactly supported test. Enlarge its support slightly to a compact neighborhood still in the region. By (5), for every frequency $\xi_0$ there we can find points of $D$ of uniformly bounded norm projecting under $\xi_0\cdot x$ to any prescribed value in $[w-1,w+1]$. Use the compact family of normalized frequencies and their positive lower bound in norm.

Fix an integer $N$ and small $\epsilon>0$. At each center $\xi_0$ choose $N$ such points $x_l$ with
$$
 \xi_0\cdot x_l=w+l\epsilon,\qquad 1\le l\le N.
$$
On a ball of radius $c\epsilon$ about the center for a fixed sufficiently small $c>0$, the nodes $u_l=\xi\cdot x_l$ are separated by at least $\epsilon/2$ and differ from $w$ by $O_N(\epsilon)$. Interpolate the scalar exponential in its argument at these nodes and evaluate at $w$. In the integral each interpolation term vanishes against any test on this ball by (4), multiplying the test by the smooth Lagrange weight.

For clarity, the remainder for the exponential is
$$
 \prod_{l=1}^N(w-u_l)\,(i\lambda)^N
 \int_{\Delta_N}\exp\!\left(i\lambda(\alpha_0 w+\sum_{l=1}^N\alpha_l u_l)\right)d\alpha.
$$
Here $\alpha_l\ge0$, $\sum_{l=0}^N\alpha_l=1$ and the ordinary simplex measure in the last $N$ coordinates has volume $1/N!$. This is the divided difference formula obtained by iterating the fundamental theorem of calculus. Up to order $s\le N$, its frequency derivatives are bounded by $C_{N,s}\epsilon^{N-s}(1+|\lambda|)^{N+s}$, since the nodes are linear with uniformly bounded gradients.

Choose $s$ large enough to control the uniform order of the distributions $\widehat H_{e,t}$ on the compact neighborhood, then take $N>m+s$. A smooth partition on a grid of mesh comparable to $c\epsilon$ costs $O(\epsilon^{-m})$ pieces and derivatives of order $l$ cost $O_l(\epsilon^{-l})$. Pairing each localized test with the remainder therefore costs $O(\epsilon^{N-s})$ after integration, by (1) and the product rule. The sum tends to zero. This proves (6).

For each frequency test in the region, (6) is a vanishing Fourier transform of a finite measure in $\lambda$. Fourier uniqueness and injectivity of $t\mapsto\lambda(t)$ force the test pairing with $\widehat H_{e,t}$ to vanish for $|\mu|$-almost every $t$. Using countably many tests gives vanishing on the region for almost every neighbor. In grade one, the scaling in $H_{e,t}$ is common to all coordinates, so the same conclusion holds for the transform of the unscaled neighbor slice on this conic region.

## 6. Returning to the original signs

For almost every good frozen configuration the resulting $m$-variable neighbor slice has Fourier transform vanishing wherever the head frequency is nonzero with line in the interior of $C$. Therefore almost every further slice in the first $k$ variables has the same vanishing property. Indeed test against products of head frequency tests there and arbitrary compactly supported frequency tests in the remaining variables, then use Fourier injectivity in the remaining variables and a countable dense set of head tests.

For a random neighbor this last property involves only its tail after $k$, with standard product Gaussian marginal. Its probability is at least the probability that neither event in Section 4 occurs for the central tail after $m$. Sending $m$ to infinity makes that probability one. Exhaust the complement of $L_k$ by interiors of countably many such compact sets $C$. Thus almost every $k$-variable slice of $g$ has spectrum supported on $L_k$ and depends only on that linear coordinate by the bounded-function argument of Section 3.

Conditional expectations of $g$ on the first $k$ coordinates are consequently functions of one unit direction each and converge in $L^2$ to $g$. These functions have a one-direction limit. Indeed choose a positive Hermite degree with nonzero limiting projection. Normalizing this projected sequence gives signed unit Hermite polynomials in the corresponding directions. Their pairings tend to one and equal up to sign the inner products of the directions raised to that degree. The direction lines are Cauchy and thus converge, since a subsequence with summable successive projective distances lifts after sign choices to a Cauchy sequence of unit vectors. At every degree the limiting projection lies in the corresponding one-dimensional span for that direction. Thus $g$ is a ridge almost surely in the mixture.

Condition $f$ on the grade-one coordinate of $g$. This preserves all correlation coefficients. For two odd one-coordinate tests bounded by one their linear and cubic coefficients satisfy $c_1-c_3\le 5/(3\pi)$. Here are details. Write $A=\mathbb E|Z|=\sqrt{2/\pi}$ for a standard normal $Z$, $x=\mathbb E[Z f(Z)]/A$, $u=\mathbb E[(3Z-Z^3)f(Z)]/A$, and $s,v$ for the other test. Then $c_1-c_3=A^2(xs-uv/6)$ by Hermite expansion. We have $|x|\le1$, $|3x-u|\le2$, and $|u|\le1+4e^{-3/2}<2$ by integrating the absolute moment. Change signs independently to take $u,v\ge0$ and bound the absolute score. Then $x,s\ge-2/3$. For the upper bound only $xs>5/6$ matters, so $x,s>2/3$. The bilinear expression $xs-(3x-2)(3s-2)/6$ is at most $5/6$ by checking the corners of $[2/3,1]^2$. For the lower bound $xs\ge0$ is immediate. For $x<0<s$, $-xs+uv/6\le-x+(3x+2)/3=2/3$, and likewise after exchange.

Averaging would give $1/K\le5/(3\pi)$, contradicting $1/K\ge2\log(1+\sqrt2)/\pi$. The latter follows by realizing the sine of $t\log(1+\sqrt2)$ by signed tensor powers (absolute coefficient sum one) and applying common random hyperplane signs. This completes the proof.
