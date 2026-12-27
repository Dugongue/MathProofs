# A one-coordinate obstruction from dyadic winding

Consider a minimizing Hermite profile for the reciprocal $I$ of the real Grothendieck constant. We give a necessary lower bound, at **every sufficiently small angle**, for a perturbation of a single Gaussian input. The argument compares two copies of a random circle by a rectangular grid with different spacings in the two directions.

## 1. Setting and statement

Inputs are independent standard Gaussian variables of positive integer grades $r_i$. Reversal negates precisely the odd-grade variables. Write $\Pi_j$ for projection to Hermite products of total index weighted by grade equal to $j$. Put $T_t=\sum_{j\ge0}t^j\Pi_j$. We use [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477). For a minimizing profile $q_1=1$, $|q_j|\le1$, the operator
$$
 Q=\sum_{j\ {\rm odd}}q_j\Pi_j
$$
has supremum $I$ in the game $\langle f,Qg\rangle$ over graded odd signs, also allowing odd tests bounded by one by taking best responses. There exists a probability mixture of odd sign pairs on countably many graded inputs with
$$
 \mathbb E_\mu\langle f,T_tg\rangle=It,\qquad -1\le t\le1.        \tag{1}
$$
Use any such mixture, with a common list of inputs by padding if needed.

Suppose $q$ is periodic of period $2m$ on the odd indices, and
$$
 a=m^{-1}\sum_{j=0}^{m-1}q_{1+2j}\ne0,\qquad b=|a|,\qquad
 U=Qg-ag,\quad W=Qf-af.
$$
For a single coordinate $i$ let $Y$ be obtained from $X$ by replacing $X_i$ by $X_i\cos s+Z\sin s$ for a fresh independent standard normal $Z$. For $R<\infty$ define $H_i(s,R)$ to be the probability, over the mixture and inputs, of $X_i^2+Z^2\le R^2$ together with at least one of these events.
* both $f$ and $g$ change sign from $X$ to $Y$,
* $|U(X)-U(Y)|\ge b$ or $|W(X)-W(Y)|\ge b$.

**Theorem.** Some $i$ and some finite $R$ satisfy
$$
 \liminf_{s\downarrow0} H_i(s,R)/s^2>0 .                       \tag{2}
$$
Moreover write $q_j=a+\sum_{k=1}^{m-1}b_k z_k^j$ for the finite Fourier expansion on odd indices, where $z_k=\exp(\pi i k/m)$. At any input for which $z_k^{r_i}$ is nonreal whenever $b_k\ne0$, the second event alone, with the same cutoff, has probability $o(s^2)$. Thus if all inputs used by the signs satisfy this condition, simultaneous sign changes in a single input must attain the lower bound (2). The hypothesis concerns all coordinates used with positive probability in the mixture. The accompanying [resonance theorem](Mesh12.md) excludes such mixtures under this period and nonzero mean. The perturbation bound (2) itself also applies when resonant inputs are present.

The condition is on a fixed coordinate, whereas the upper bounds on sign changes used below concern a perturbation of **all** coordinates together. The theorem does not exclude simultaneous jumps at the quadratic scale, or prove nonexistence of these periodic profiles.

## 2. Upper bounds along a common random circle

We recall the winding construction. For two copies of the inputs with coordinate correlations $(\cos t)^{r_i}$, denote the signs by $F,G$ and $F',G'$, and let the responses be $A=Qg$, $B=Qf$ and their primed counterparts at the second point. Expectations include the mixture.

Every pair outside a null set attains $I$ against $Q$ by coefficient comparison in (1). Thus $FA=|A|$ and $GB=|B|$ by the two best responses. It follows that
$$
 \mathbb E[(|A|+|A'|)\mathbf1_{\{F\ne F'\}}]=I(1-\cos t),          \tag{3}
$$
and likewise for $B,G$. Indeed the integrand is $(F-F')(A-A')/2$, and both cross terms have expectation $I\cos t$ by (1).

We also have
$$
 \mathbb P(F\ne F',\ G\ne G')\le (1-\cos t)/(2b).                 \tag{4}
$$
Realize the two copies using independent inputs of matching grades and rotating within each grade. Their mean tests $(F+F')/2$ and $(G+G')/2$ have averaged score $I(1+\cos t)/2$, since linear rotations within grades preserve each weighted chaos. The unused absolute magnitudes are the respective disagreement indicators $D_F,D_G$, even under reversal. Add to the two tests $D_F\xi$ and $\operatorname{sgn}(a)D_G\eta$, where $\xi,\eta$ come from a fresh independent pair of (1) with grades multiplied by a positive odd $l$. They preserve the bounds on the tests. Mixed terms vanish by centering, and the gain after averaging the fresh pair is
$$
 I\operatorname{sgn}(a)\sum_{j\ge0}q_{l+2j}\langle\Pi_{2j}D_F,\Pi_{2j}D_G\rangle .
$$
This follows by multiplying correlations on independent coordinates, since the fresh averaged correlation is $It^l$ as a function of the noise parameter $t$. Average $l$ uniformly over $1,3,\ldots,2m-1$. The mean gain is $Ib\mathbb E[D_FD_G]$ after averaging all variables, proving (4).

For $v(t)=(\cos t,\sin t)$ take
$$
 X_i(t)=\langle G_i,v(t)^{\otimes r_i}\rangle
$$
using independent standard Gaussian tensors on the full tensor powers of $\mathbb R^2$. This gives the required correlations along the circle. At the countable dyadic angles the sign pairs are almost surely antipodal under $t\mapsto t+\pi$. Give the four states $(+,+),(+,-),(-,-),(-,+)$ labels $0,1,2,3$ modulo four. By (4) and the union bound the probability of any opposite consecutive labels on the regular grid of $2^n$ points is $O(2^{-n}/b)$. Almost surely every sufficiently fine dyadic grid avoids them. Lift each consecutive label increment into $\{-1,0,1\}$. The lifted increments add under further bisection, since the two new increments have sum in $[-2,2]$ congruent to the old increment modulo four. The sum around the grid divided by four thus stabilizes to an integer $J$. The two half-circle sums agree by antipodality, and each is two modulo four. Hence $J$ is odd.

## 3. Changing one tensor must affect winding

Conditional on almost every sign pair, reflecting the second coordinate of the plane in every tensor preserves the tensor law and reverses $J$. Thus $\operatorname{sgn} J$ is a balanced sign conditional on the pair. Some coordinate $i$ has positive probability that replacing just $G_i$ by an independent copy $G_i'$ changes that sign. Indeed if every such replacement preserved it almost surely, the sign would be unchanged by resampling any finite prefix. It would then be measurable, modulo null sets, given the pair and each remaining tail. Conditional tail triviality, or convergence of conditional expectations given the pair and growing prefixes, contradicts balance.

Fix this $i$. There are $R<\infty$ and $\delta>0$ such that a sign change of $J$ and
$$
 \mathcal E=\{\|G_i\|^2+\|G_i'\|^2\le R^2\}
$$
occur together with probability at least $2\delta$. Rotate $G_i$ to $G_i\cos u+G_i'\sin u$. For each $u$ this is again a standard tensor independent of all other inputs. For $s>0$ let $n=\lfloor\pi/(2s)\rfloor$. Comparing $u=0$ to $u=ns$ in place of $u=\pi/2$ gives probability at least $\delta$ for all sufficiently small $s$. Indeed the bounded measurable sign of $J$ varies continuously in $L^1$ under these finite-dimensional rotations. One can approximate by finite sums of products of bounded measurable functions of the other data and continuous bounded functions of the two tensors.

## 4. A rectangular grid

Use columns $u=0,s,\ldots,ns$ and $M$ equally spaced vertical angles around each circle, with $M$ a power of two to be chosen. Declare a vertical edge bad if the labels are opposite or if the sum of the two costs in (3) for $A,F$ and $B,G$ is at least $b/2$. By (3), (4), Markov's inequality and the union bound, the probability of any bad vertical edge is at most
$$
 C_b (n+1)/M .
$$
At the first and last columns the probability that either grid winding does not yet agree with its limit, including failure to define the grid winding, is at most $C_b/M$ by the dyadic estimate and summation over refinements.

A horizontal edge is bad if either of the two events defining $H_i$ occurs, disregarding its cutoff for the moment. On $\mathcal E$, the two scalar projections of the rotated tensor and its independent perpendicular partner have sum of squares at most $R^2$ at every angle. Thus the probability of $\mathcal E$ together with any bad horizontal edge is at most $nM H_i(s,R)$. This comparison uses only the marginal law at each edge.

If there are no bad edges then every elementary rectangle has lifted sum zero. Indeed, suppose one has nonzero lifted sum, necessarily $4$ or $-4$ since each increment belongs to $\{-1,0,1\}$. In such a rectangle all four increments are the same unit step. Suppose the vertical edges change $F$. Then both vertical edges keep $G$ fixed, both horizontal edges flip $G$, and $|A|<b/2$ at every corner by the vertical cost bound. Across either horizontal edge the identity $U=A-aG$ gives a difference strictly greater than $b$, a contradiction. If the vertical edges change $G$ use $W$ in the same way.

Summing around rectangles cancels all internal edges, so the two end windings agree. Consequently
$$
 \delta\le C_b(n+2)/M+nM H_i(s,R).
$$
Choose $M$ the smallest power of two at least $2C_b(n+2)/\delta$. This gives (2) for all sufficiently small $s$.

## 5. The residual on one coordinate

Fix $i$ satisfying the nonreal phase condition. For clarity, work on one Fourier term $T_{z_k}g$ with $b_k\ne0$, where this complex multiplier is defined by its Hermite series. Put $w=z_k^{r_i}$. Apply the unitary multipliers on the other coordinates first to obtain $g^*(x,y)$ with $x$ the chosen input and $y$ all others. For almost every $x$, $\|g^*(x,\cdot)\|_{L^2(y)}=1$. In the variable $x$ the kernel relative to standard Gaussian measure is
$$
 K_w(x,v)=(1-w^2)^{-1/2}
 \exp\left(\frac{2wxv-w^2(x^2+v^2)}{2(1-w^2)}\right).
$$
For $|x|\le R$ both the kernel and its first $x$ derivative are bounded in magnitude by $C_{R,w}(1+|v|)e^{v^2/4}$. Indeed the kernel modulus is $(2|\operatorname{Im}w|)^{-1/2} e^{(x^2+v^2)/4}$ and differentiation adds a linear factor. The formula follows from the Gaussian conditional density continued to $tw$ for $0<t<1$, followed by the radial limit. For the latter step the same bound holds uniformly near $t=1$ since $\operatorname{Re}(1/(1\pm tw))\ge1/2$. Strong $L^2$ convergence identifies the boundary multiplier.

Minkowski's inequality now gives a derivative envelope on $[-R,R]$ with finite second moment over $y$ and the mixture. In fact integrate $C_{R,w}(1+|v|)e^{v^2/4}|g^*(v,y)|$ against the scalar Gaussian measure, using the unit norm in $y$. The same bound applies to $f$. Summing over the finitely many Fourier terms gives a common square integrable Lipschitz bound $L(y)$ for $U,W$ on this interval. On the cutoff event the coordinate displacements have magnitude at most $Rs$. Thus a residual jump requires $L(y)\ge b/(Rs)$. Its probability is $o(s^2)$ by integrability of $L^2$.

If an input is unused almost surely it cannot affect winding by resampling. The last assertion of the theorem follows by applying this estimate at the selected input. In particular the obstruction identifies a single input with a quadratic lower bound, without requiring any uniform approximation rate for the signs.
