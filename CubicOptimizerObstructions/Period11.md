# Odd inputs and winding for periodic scalar Grothendieck games

Write $I=1/K$ for the reciprocal real Grothendieck constant. Use countably many independent standard Gaussian coordinates with positive integer grades. Reversal negates exactly the odd-grade coordinates. Write $\Pi_j$ for projection onto Hermite products of total weighted degree $j$, and $T_t=\sum_{j\ge0}t^j\Pi_j$ for graded noise. A minimizing profile has $q_1=1$, $|q_j|\le1$ on odd indices and
$$
 Q=\sum_{j\ {\rm odd}}q_j\Pi_j,\qquad
 \sup_{f,g}\langle f,Qg\rangle=I
$$
over graded odd signs. The bound holds also for odd tests bounded by one, by successive best responses. By [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477) there is an exact mixture of odd sign pairs with
$$
 \mathbb E_\mu\langle f,T_tg\rangle=It,\qquad -1\le t\le1. \tag{1}
$$
The results below apply to every such mixture.

**Odd inputs.** Suppose a minimizing profile has period $2m$, with $m\ge2$ a power of two and
$$
 a=m^{-1}\sum_{k=0}^{m-1}q_{1+2k}\ne0,\qquad s=\sin(\pi/m),\qquad B=2^{2/3}/\sqrt{s}.
$$
Then for almost every pair, neither sign can depend on finitely many odd inputs, even allowing arbitrary dependence on all the even inputs. In fact, if $P_n$ denotes conditioning on the first $n$ odd inputs in any enumeration together with all even inputs, then for $h=f,g$,
$$
 \limsup_{n\to\infty}\|h-P_nh\|_2^{1/n}\ \ge\ B^{-3/2}=s^{3/4}/2. \tag{2}
$$
One can freely pad with unused coordinates. The underlying obstruction is pointwise on a single full-measure set of pairs and applies to arbitrary enumerations there.

**Winding.** For any period $2m$ with $a\ne0$, even without the power-of-two hypothesis, couple two copies of the inputs with coordinate correlations $(\cos\theta)^{r}$ at grade $r$. For the *same pair* in (1) the probability that both signs change satisfies
$$
 \mathbb P\{f(X)\ne f(Y),\ g(X)\ne g(Y)\}
 \le \frac{1-\cos\theta}{2|a|}. \tag{3}
$$
This includes the average over the mixture. As a consequence the four sign states along a common random circle have a well-defined dyadic winding number, almost surely an odd integer.

These conditions leave open periodic optimizers with sufficiently complicated signs, as well as the unrestricted value.

## 1. Sign changes where a response stays large

Almost every pair attains $I$, by coefficient comparison in (1) and the individual upper bound. Consequently $fQg=|Qg|$ and $gQf=|Qf|$ almost surely. For $0<\rho<1$ we have
$$
 \mathbb E_\mu\mathbb E_X |Qg(X)|\,|f(X)-T_\rho f(X)|=I(1-\rho). \tag{4}
$$
Indeed for a sign, $|f-T_\rho f|=1-fT_\rho f$. Noise commutes with the profile, and only the first coefficient survives averaging.

Set $b=|a|$ and $\rho_k=1-4^{-k}$. For almost every pair, and on almost every line obtained by varying one odd coordinate $x$ with the rest fixed, the integral on that line in (4) is $o(2^{-k})$. This follows by summing (4) multiplied by $2^k$ and using Fubini for each of the countably many coordinates. On such a line $T_{\rho_k} f$ has a version Lipschitz in $x$ with constant at most $2^k$. Indeed at grade $r$ the derivative of the conditional normal density in the location parameter has integral norm at most $1/\sqrt{1-\rho_k^{2r}}$ and the mean varies with slope $\rho_k^r$.

It follows that **on any open interval where $|Qg|\ge b/2$ almost everywhere, $f$ is constant almost everywhere**. Otherwise some compact subinterval has positive measure of both signs. The weighted approximation forces the smoothed function to take values above $1/2$ and below $-1/2$ there for large $k$. A transition between those levels requires length at least $2^{-k}$ with approximation error at least $1/2$. The Gaussian density has a positive minimum there, a contradiction. All these conclusions also hold with $f,g$ exchanged.

## 2. A simultaneous restriction on the odd inputs

Fix one of these typical pairs. We prove that the following expansion of $g$ is impossible:
$$
 g=\sum_l h_l,\qquad
 \sum_l B^{d_l}\|h_l\|_3<\infty. \tag{5}
$$
Each $h_l$ is odd under reversal and uses some finite set of $d_l$ odd coordinates and arbitrary even coordinates. The sets can overlap. This gives (2) by taking $h_l=P_l g-P_{l-1}g$ with $P_0g=0$, since $\|h_l\|_3\le 2^{1/3}\|h_l\|_2^{2/3}$. The conditional expectation converges in $L^2$ and a strict violation of (2) would give the summability in (5).

Use the finite Fourier expansion of the periodic sequence on odd degrees,
$$
 q_j=a+\sum_{k=1}^{m-1} b_k z_k^j,\qquad z_k=\exp(\pi i k/m).
$$
On a coordinate of odd grade $r$, every $z_k^r$ in this sum is nonreal with imaginary part of magnitude at least $s$. This is where the power of two is used. On the even inputs each $T_{z_k}$ is just a unitary diagonal multiplier in complex $L^2$.

Consider $h=h_l$ with $d=d_l$, and denote its odd arguments by $x$ and all even arguments by $y$. Apply the unitary on the even variables first, obtaining $h^*(x,y)$. On each odd variable the integral kernel of multiplier $w^j$ on ordinary Hermite degree $j$, for $w=z_k^r$, is
$$
 K_w(x,u)=\frac{1}{\sqrt{1-w^2}}\exp\left(
 \frac{2wxu-w^2(x^2+u^2)}{2(1-w^2)}\right)
$$
relative to standard Gaussian measure. Its modulus is
$$
 |K_w(x,u)|=(2|\operatorname{Im}w|)^{-1/2}\exp((x^2+u^2)/4).
$$
The branch is continued radially from the open disk. To verify use at the boundary, replace $w$ by $tw$ for $t<1$. The ordinary Mehler formula follows from the Gaussian conditional density for real parameter and continuation, or by integrating against the Hermite generating function. Near $t=1$ the exponential bound with coefficient $1/4$ still holds up to a constant since both $\operatorname{Re}(1/(1\pm tw))\ge1/2$. The multipliers converge strongly in $L^2$, and the domination below identifies the limiting version.

Thus we have a continuous version in $x$ for almost every fixed $y$, and an envelope
$$
 |T_{z_k}h(x,y)|\le e^{\|x\|^2/4} L_k(y),
 \qquad \|L_k\|_{L^2(y)}\le (2s)^{-d/2}2^{2d/3}\|h\|_3 .
$$
Indeed take $L_k=(2s)^{-d/2}\int e^{\|u\|^2/4}|h^*(u,y)|\,d\gamma_d(u)$ for standard Gaussian measure $\gamma_d$. Use Minkowski's inequality, unitarity at fixed $u$ in the even inputs, and Hölder with exponent $3/2$ on the exponential. The envelope is finite almost surely and dominates the integral on every compact $x$ set. The resulting continuous function vanishes at $x=0$ by oddness.

Let $X$ denote the whole odd input sequence. On the box $|x_i|\le |X_i|$ the preceding envelope for a term has expectation over $X,y$ at most $B^d\|h\|_3$, since $\mathbb E e^{X_i^2/4}=\sqrt2$. By (5), almost surely the residual
$$
 R=(Q-a\,\mathrm{Id})g
$$
therefore has a uniformly absolutely convergent expansion on that box, with each summand continuous in finitely many odd coordinates and vanishing at their common origin. This specifies a measurable version by summing the terms wherever they converge, agreeing almost surely with the $L^2$ action.

With positive probability over $X,y$, the supremum of $|R|$ on the entire box is less than $b/2$. Here are details to avoid any assumption of positive probability for an individual infinite box. Truncate the absolutely summable envelopes, including the finitely many factors $|b_k|$, so that their tail is below $b/4$ on an event of positive probability. On that event the finite sum is below $b/4$ in absolute value on shrinking all its finitely many odd arguments toward zero by a sufficiently small common factor. A fixed factor $1/N$ works on a positive-probability subset by countability. Scaling those coordinates of $X$ by $1/N$ preserves absolute continuity of its distribution and only decreases the tail envelopes. Thus the required small-box event has positive probability under the original law. The finite-sum suprema on the boxes are measurable by continuity. We can use as the event the convergence of the envelope sum together with the strict supremum bound, measurable by uniform convergence. It is invariant under arbitrary sign changes of the odd coordinates.

On this event, flipping any one odd coordinate of $X$ leaves $f$ unchanged almost surely. In fact on the line segment from that coordinate to its negative the bound $|R|<b/2$ gives $|Qg|\ge b/2$ almost everywhere by Fubini, since $g$ is a sign. Section 1 gives constancy on the interior. The endpoints agree for almost every chosen input by using one-dimensional Lebesgue points at both endpoints. By symmetry of Gaussian measure and invariance of the event we can flip any finite prefix. These reversals converge in $L^2$ on $f$ to full reversal by approximation by cylinder functions. Thus $f=-f$ almost surely on an event of positive probability, impossible. This proves the obstruction (5) and its counterpart with sides exchanged.

The same proof works for other periods if every odd input used by the sign in (5) has grade $r$ such that $z_k^r$ is nonreal for every nonzero Fourier coefficient $b_k$, $1\le k<m$. The remaining odd coordinates can be ignored in the expansion. For a constant profile the game value is one, so it cannot minimize.

## 3. Simultaneous changes of the two signs

Represent $X,Y$ as two copies of the graded variables with the prescribed correlations, using fresh independent variables of the same grades to obtain $Y$ from $X$. Both are now evaluated on one larger Gaussian space. Such linear combinations preserve weighted degrees since they rotate within a grade. The mean score against $Q$ of
$$
 (f(X)+f(Y))/2,\qquad(g(X)+g(Y))/2
$$
equals $I(1+\cos\theta)/2$ by (1).

The unused magnitudes in these two bounded tests are exactly $A=\mathbf1_{\{f(X)\ne f(Y)\}}$ and $C=\mathbf1_{\{g(X)\ne g(Y)\}}$. Both are even under reversal. Add $A\xi$ on the left and $C\eta$ on the right, where $(\xi,\eta)$ is an independent fresh pair from (1) with all its grades multiplied by a fixed positive odd $l$. We still have admissible tests. The mixed terms vanish by centering, and the added score after averaging the fresh pair is
$$
 I\sum_{j\ge0}q_{l+2j}\langle\Pi_{2j} A,\Pi_{2j} C\rangle.
$$
Indeed the fresh averaged correlation is $It^l$, which multiplies the base correlation of $A,C$ by independence. Now average $l$ uniformly over $1,3,\ldots,2m-1$ and choose the global sign of the added right term according to $a$. The gain is $I|a|\mathbb E[AC]$ after averaging all variables. The total score is at most $I$, proving (3).

## 4. A winding consequence

On the circle evaluate each coordinate of grade $r$ by contracting an independent standard Gaussian tensor with $(\cos t,\sin t)^{\otimes r}$. This has exactly the prescribed two-point law at angular separation $\theta$, and moving by $\pi$ implements reversal. At the countable dyadic grid points the two signs can therefore be taken antipodal almost surely.

Label $(+,+),(+,-),(-,-),(-,+)$ cyclically by $0,1,2,3$. The probability that any consecutive points of the grid of $2^n$ equally spaced points have opposite labels modulo four is $O(2^{-n}/|a|)$ by (3) and the union bound. Almost surely all sufficiently fine grids avoid such pairs, by summability. On those grids lift consecutive increments uniquely into $\{-1,0,1\}$. Bisecting any edge preserves the total lifted increment, since the two half increments sum to an integer from $-2$ to $2$ congruent to the original increment modulo four. Thus the lifted total around the circle divided by four stabilizes to an integer. The two half-circle sums agree by antipodality and each is two modulo four. The stabilized integer is odd.

This conclusion controls dyadic sampling. It does not by itself supply a continuous extension through a disk or exclude the infinite-input case.
