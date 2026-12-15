# Witsenhausen control for arbitrary source laws

The source may have atoms, a singular continuous part or infinite variance. We give a modulus of continuity of the value in the weak topology, an exact selection by finite tests, and a bound on how far two near-optimal first controllers can differ when they use the same decoder. In particular a source atom cannot occur at a tie of an optimal decoder. The action estimates require only tail probabilities of the source.

## 1. Statement

Let $X$ have any Borel probability law $\mu$ on $\mathbb R$ and let $V$ be an independent standard normal. Write $F=f(X)$, $Y=F+V$, $u=F-X$, $e=F-g(Y)$. With $k>0$ set
$$
 J_\mu(f,g)=\mathbb E[ku^2+e^2],\qquad J_\mu^*=\inf_{f,g}J_\mu(f,g).
$$
The infimum ranges over Borel functions, with infinite costs allowed. For infinite-variance sources admissibility here requires only finite cost in the two penalized variables. The second estimate itself can have infinite second moment. Compare pairs on the same $X,V$ by the maximum of $\|\Delta u\|_2$ and $\|\Delta g(Y)\|_2$, where each estimate uses its own observation. These differences are square integrable for finite-cost pairs since $g(Y)=X+u-e$. A positive noise standard deviation $s$ reduces to this model by dividing all states, controls and observations by $s$ and multiplying the resulting cost by $s^2$.

**Theorem.** For every such law there is a sequence specified by finite tests with rational scores $v_p$ and policies $(f_p,g_p)$ satisfying
$$
 |v_p-J_\mu^*|\le 2^{-p},\qquad J_\mu(f_p,g_p)\le J_\mu^*+2^{-p}.
$$
The whole sequence converges in the stated distance to an optimal pair. Its decoder converges locally uniformly. The first states converge pointwise except possibly at a countable $\mu$-null set. All optima up to null changes are obtained from paths passing all the tests. At each level a finite list covers every optimum within a certified action error tending to zero. This is a one-sided covering guarantee. A surviving entry need not have a continuation to an infinite path.

The finite procedures are effective given approximations to $k$ and a weak name of $\mu$. For definiteness this name enumerates strict rational lower bounds for probabilities of finite unions of rational open intervals, including unbounded intervals. Upper bounds on closed sets of the corresponding form follow by complements. No moment or list of atoms is supplied. The value is computable and equals the absolutely convergent series $v_1+\sum_{p\ge1}(v_{p+1}-v_p)$. A general stopping time for distance to the particular limiting pair does not follow.

The scalar problem goes back to [Witsenhausen (1968)](https://doi.org/10.1137/0306011). See [Wu and Verdú (2011)](https://doi.org/10.1109/CDC.2011.6160829) for a distributional formulation and [Saldi, Yüksel and Linder](https://arxiv.org/abs/1511.04657) for finite approximations. We use the decoder coding and accumulated tests of *A series for the Witsenhausen value and a convergent selection of optimal controllers*. The difficulties with a general source are tail costs without moment bounds and possible ties on sets of positive probability.

## 2. A bounded loss approximation uniform in the prior

For $D\ge1$ project $g(y)$ onto $[y-D,y+D]$ to obtain $g^D(y)$. Write
$$
 \tau_D=\mathbb E[V^2\mathbf1_{\{|V|>D\}}],\qquad C_D=2+2D^2.
$$
For any first state the squared error decreases or stays unchanged when $|V|\le D$. When $|V|>D$ an increase is possible only if the projection moves the estimate to the endpoint nearest the truth, giving squared error at most $V^2$. Hence the total increase is at most $\tau_D$. For the projected decoder, the second loss at any fixed state has expectation at most $C_D$.

For a decoder $h$ with $|h(y)-y|\le D$ put
$$
 R_h(t)=\mathbb E[(t-h(t+V))^2],\qquad
 m_h(x)=\min_t\{k(t-x)^2+R_h(t)\}.
$$
Gaussian integration in the variable $y=t+V$ makes $R_h$ continuous even for Borel $h$, by local domination. Comparison with $t=x$ gives $0\le m_h\le C_D$ and $|t-x|\le\sqrt{C_D/k}$ for a minimizer. The smallest minimizing state is measurable. Indeed adding the optimality inequalities for two ordered inputs shows every choice at the lower input is at most every choice at the higher input. Comparing at a neighboring input a distance $a$ away costs at most $2\sqrt{kC_D}|a|+ka^2$. Subdividing the interval gives Lipschitz constant $2\sqrt{kC_D}$.

Thus $J_\mu^*\le \inf_h\int m_h\,d\mu\le J_\mu^*+\tau_D$, over all such $h$. With $d_{\rm BL}$ the supremum of absolute differences of integrals over functions bounded by one with Lipschitz constant at most one, this proves
$$
 |J_\mu^*-J_\nu^*|
 \le \tau_D+\max(C_D,2\sqrt{kC_D})\,d_{\rm BL}(\mu,\nu).
 \tag{1}
$$
In particular this is $O_k(r\log(e/r))$ for $r=d_{\rm BL}\downarrow0$, by $\tau_D\le\sqrt6\,e^{-D^2/4}$ and $D=2\sqrt{\log(e/r)}$.

**Sharpness.** For $0<z<1/2$ let $a=\sqrt{\log((1-z)/z)}$ and $\mu_z=(1-z)\delta_0+z\delta_a$. For $a\ge2$ its distance from $\delta_0$ is $2z$, attained by $x\mapsto\max(-1,\min(1,x-1))$. If the two first states have signed separation $d=f(a)-f(0)$, the first cost is at least $kz(1-z)(d-a)^2$ by the variance identity. For $|d-a|\ge a/4$ this is at least $kza^2/32$. Otherwise $3a/4<d<5a/4$. Given the rare source input, the posterior log odds of that input are
$$
 -a^2+d^2/2+dV.
$$
On $V\le0$ this is negative. Thus even the posterior mean is at least $d/2$ away from the rare state on an event of joint probability $z/2$, giving second cost at least $9za^2/128$. Since the point mass has value zero, the uniform order $r\log(e/r)$ cannot be improved, even on laws supported on at most two points.

## 3. A compact decoder family

The identity pair costs one. Choose integers $a,B$ with $\mu((-a,a))>3/4$ and $B>a+\sqrt{8/k}$. Whenever $J_\mu(f,g)\le2$, Markov's inequality gives $\Pr(|F|\le B)\ge1/2$. The optimal decoder for this fixed $F$ is
$$
 G_F(y)=y-\mathbb E[V\mid Y=y]=y+(\log p_F)'(y),\qquad
 p_F(y)=\mathbb E\phi(y-F),
$$
where $\phi$ is the standard Gaussian density. The change of variables $F-g(Y)=Y-g(Y)-V$ proves this by orthogonal projection in $L^2$, including when $F$ has no mean. The saving is exactly $\mathbb E|g(Y)-G_F(Y)|^2$. The Gaussian formula gives a continuous version everywhere, with $p_F>0$.

Use a cube of codes $c_j\in[-1,1]$, $j\ge0$, and set
$$
 d_0=1,\quad d_j=(4/\lceil\sqrt j\rceil)^j\ (j>0),\quad
 A_c(y)=\sum_{j\ge0}d_jc_jy^j,\quad b(y)=\tfrac12 e^{-B|y|-B^2/2}.
$$
Let $g_c$ be $A_c'/\max(A_c,b)$ projected onto the interval of radius $|y|+B+3$ about $y$. Coordinatewise code convergence implies locally uniform decoder convergence by the power series bounds. The posterior above occurs in this family. Indeed take
$$
 d_jc_j=\mathbb E[e^{-F^2/2}F^j]/j!.
$$
For $j>0$ the magnitude is at most $(\sqrt e/\sqrt j)^j$ by maximization and the factorial bound. Then $A_c=p_F/\phi\ge b$ and $A_c'/A_c=G_F$. For $L=|y|+B$ the posterior probability of $|V|>L+t$ at $Y=y$ is at most $2e^{-t^2/2}$ for $t\ge0$, by the likelihood ratio and the mass on $[-B,B]$. Integration gives $\mathbb E[|V|\mid Y=y]\le L+\sqrt{2\pi}$, so the projection leaves $G_F$ fixed.

Define $M_D(c)=\int m_{g_c^D}\,d\mu$ and $M(c)=\int m_{g_c}\,d\mu$, allowing $+\infty$ in the latter. For the unprojected risk the linear growth envelope gives continuity in $t$ and existence and ordering of minimizing states as above. Every $D$ satisfies
$$
 J_\mu^*\le\inf_c M_D(c)\le J_\mu^*+\tau_D.
 \tag{2}
$$
For the upper bound use a minimizing sequence of cost at most two, replace its decoders by posteriors and apply Section 2. If $c_i\to c$ coordinatewise and $D_i\to\infty$, the decoders $g_{c_i}^{D_i}$ converge to $g_c$ uniformly on compact sets. Their risks converge uniformly on compact state sets by the common linear growth bound and Gaussian tails. For each fixed $x$ all minimizing states stay in a compact interval by comparison with $t=0$. Thus the conditional minima converge pointwise, and Fatou gives
$$
 M(c)\le\liminf_i M_{D_i}(c_i).
 \tag{3}
$$
This step needs no integrable majorant in $x$.

## 4. Quantitative uniqueness for a fixed near-optimal decoder

Suppose $f_1,f_2$ have cost at most $J_\mu^*+\delta$ with the same decoder $g$, $0\le\delta\le1/2$. Put $F_+=\max(f_1(X),f_2(X))$, $F_-=\min(f_1(X),f_2(X))$ and $Y_\pm=F_\pm+V$. The sum of the two costs is preserved, so each ordered pair has excess at most $2\delta$ and cost at most two. In particular
$$
 \int |g-G_{F_\pm}|^2p_{F_\pm}\le2\delta,\qquad
 \|F_+-F_-\|_2\le K=2\sqrt{2/k}.
$$
At $\delta=0$ both output densities have the same logarithmic derivative everywhere by continuity and positivity, and hence coincide by normalization. Since $Y_+\ge Y_-$ they are equal almost surely, as seen by integrating a strictly increasing bounded function. This proves uniqueness of the first response almost surely at an optimal decoder. The smallest and largest minimizing responses can differ only at countably many inputs because their disjoint open gaps each contain a rational. None of those inputs is a source atom.

For an effective version define
$$
 q_R=\mu\{|X|\ge R/3\}+\frac{18}{kR^2}+\Pr(|V|\ge R/3),\qquad
 l_A=\tfrac12\phi(A+B).
$$
Each output has tail probability at most $q_R$ by a union bound, and density at least $l_A$ on $[-A,A]$. For $A\ge R\ge1$ the oscillation of $\log(p_{F_+}/p_{F_-})$ there is at most
$$
 H=4\sqrt{A\delta/l_A}.
$$
Indeed its derivative is the difference of the posterior decoders. Use the preceding two squared error bounds, the density floor and Cauchy–Schwarz on the interval. Upon conditioning each output to that interval the density ratio lies between $e^{-H}$ and $e^H$, since its weighted average is one. Hence the $L^1$ distance of the unconditioned densities is at most $e^H-1+4q_A$ by comparison with their conditional densities.

Apply this estimate to the function clipping the observation to $[-R,R]$. The clipped difference on the coupled run is nonnegative, equals $F_+-F_-$ when both outputs are inside, and is always at most this gap. Cauchy–Schwarz on the remaining event yields
$$
 \mathbb E|f_1(X)-f_2(X)|\le
 L_{R,A}(\delta)=R(e^H-1+4q_A)+K\sqrt{2q_R}.
 \tag{4}
$$
It matters that $A$ can be much larger than $R$, since $Rq_R$ need not tend to zero.

To pass to mean square choose any $D\ge1$. For either policy replace $g$ by $g^D$, then change the first state to $x$ wherever $k|f_i(x)-x|^2>C_D$. The final cost is at least $J_\mu^*$, so
$$
 \mathbb E[(k|f_i(X)-X|^2-C_D)_+]\le\delta+\tau_D.
$$
Project each displacement to radius $b_D=\sqrt{C_D/k}$. Its squared change is at most the positive part above divided by $k$. The projected gap is bounded by $2b_D$ and by the original gap. Consequently
$$
 \|f_1(X)-f_2(X)\|_2\le
 2\sqrt{(\delta+\tau_D)/k}+\sqrt{2b_D L_{R,A}(\delta)}.
 \tag{5}
$$
For any tolerance first enlarge $D$, then $R$, then $A$, then reduce $\delta$. Each strict bound needed is certifiable by the weak name, using upper estimates for the closed tails. This gives a uniform modulus over decoders for the given prior.

For later use, if two pairs with possibly different decoders each have excess at most $\delta$ and first-state distance $d$, their realized estimates differ in $L^2$ by at most
$$
 2\sqrt\delta+d+(5d)^{1/3}(2\sqrt[4]3)^{2/3}.
 \tag{6}
$$
Here is a direct proof valid without source moments. For the posterior noise means interpolate $F=F_1+s\Delta$ where $\Delta=F_2-F_1$, $Y=F+V$, $m(y)=\mathbb E[V\mid Y=y]$. The derivative of $m(Y)$ in $s$ is
$$
 \mathbb E[(V^2-1)\Delta\mid Y]
 -m(Y)\mathbb E[V\Delta\mid Y]+(1-\operatorname{Var}(V\mid Y))\Delta.
$$
Differentiate the Gaussian ratio first at fixed $y$ and then along $Y$. The fixed-$y$ derivatives are dominated by a constant times $|\Delta|$ since Gaussian kernels times polynomials are bounded. The three terms have $L^1$ norms at most $\sqrt2 d,d,2d$ respectively by independence, Cauchy–Schwarz and conditional Jensen. In particular $\|1-\operatorname{Var}(V\mid Y)\|_2^2\le 1+\mathbb E[V^4]=4$. Integrate along the path and interpolate the $5d$ bound with the $L^4$ bound $2\sqrt[4]3$. Finally $G_F(Y)=Y-m(Y)$ and each posterior replacement costs at most $\sqrt\delta$ in norm. This proves (6).

## 5. Finite tests and action certificates

At level $p\ge1$ choose a positive dyadic $\eta$ with $10\eta<2^{-p}$. Reduce it until (5) and (6) at $\delta=10\eta$ give both action errors below $2^{-p}$, using independent auxiliary cutoffs from Section 4. This is a finite search by the order of choices after (5). Throughout the construction dovetail strict tests in a fixed enumeration and take the first certified answer, breaking simultaneous ties by index. Fix the input names across stages.

Take an integer $D\ge p$ with $\tau_D<\eta$. Encode the coefficients by $c_j=-1+2\sum_{r\ge1}a_{jr}2^{-r}$ with $a_{jr}\in\{0,1\}$. Fix a rectangle of positions $0\le j\le m$, $1\le r\le l$, with $m,l\ge p$, using midpoints of indicated intervals and zeros after $m$ as representatives. It can be taken large enough that whenever $c,c'$ share a rectangle assignment,
$$
 |M_D(c)-M_D(c')|\le\eta,\qquad
 |J_\mu(f,g_c^D)-J_\mu(f,g_{c'}^D)|\le\eta
 \quad\text{if }\mathbb E|f(X)-X|^2\le 2/k.
 \tag{7}
$$

Here are details of the choices. For any state $F$ with $\mathbb E|F-X|^2\le L^2$,
$$
 \Pr(|F+V|>S)\le \mu\{|X|\ge S/3\}+9(L^2+1)/S^2.
$$
Use $L^2=\max(2,C_D)/k$ to include minimizing states for both projected decoders. On $|F+V|>S$ the absolute difference of the second losses is at most $(D+|V|)^2$. Its expectation on that event is at most $(D+\sqrt[4]3)^2$ times the square root of the displayed bound. Choose $S\ge1$ making this below $\eta/2$. On the remaining event a uniform decoder discrepancy $\epsilon$ costs at most $2(D+1)\epsilon$ in expectation. Choose this below $\eta/2$. To achieve it, on $[-S,S]$ the series tail for $j>m\ge64(S+1)^2$ and its first two derivatives are bounded by $\sum_{j>m}(j+1)^2 2^{-j}$. The initial parts and derivatives have bound $\sum_{j=0}^m(j+1)^2d_j S^j$, multiplied by $2^{1-l}$ for differences within those coefficients. The denominator floor has known positive minimum. The quotient difference is bounded by the numerator difference divided by this minimum plus the numerator bound times the denominator difference divided by its square. Both projections are nonexpansive at fixed $y$. This proves (7) by first comparing at fixed $f$, then at the two minimizing policies.

For each representative $c'$ form a rational score $s$ within $\eta$ of $M_D(c')$ and a first policy of cost at most $M_D(c')+\eta$ with $g_{c'}^D$. Require conditional excess at most $\eta/2$ for this decoder on $[-p,p]$. The following construction also permits computation of distances between any two entries.

* Choose a central interval containing $[-p,p]$ in its interior with exterior mass below $\eta/(4(C_D+1))$. Off it set $f(x)=x$, charging at most $\eta/4$ for this tail, and use zero for the tail contribution to the score.
* On the interval optimize over displacements $u$ in a rational box $[-b,b]$ with $b>\sqrt{C_D/k}$. The objective $ku^2+R_{g_{c'}^D}(x+u)$ is effectively uniformly continuous there. Indeed truncate the Gaussian integral using $(D+|V|)^2$, then use the polynomial, positive denominator floor and projections on the compact observation range to obtain a Lipschitz bound for the truncated integrand. This also permits uniform quadrature by ordinary interval subdivision.
* Partition in $x$ and use a finite rational mesh in $u$, fine enough that replacing $x$ by a cell sample and $u$ by a nearest grid point changes the objective by less than $\eta/16$. Compute each grid cost within $\eta/16$. Pick the least index minimizing that rational row and keep its displacement throughout the cell. A comparison with a true minimizer and the reverse comparison for the selected action give conditional excess at most $4\eta/16$. The rational row minimum is within $2\eta/16$ of the conditional minimum throughout the cell. Multiply these minima by cell probabilities, approximating the sum within $\eta/4$. The stated cost and score bounds follow.
* All cell boundaries, including the outer two, may be computable continuity points of $\mu$ chosen in small prescribed open intervals, with the mesh condition allowing slack. Inside any such interval search for a closed rational subinterval with nonempty interior, length below $2^{-n}$ and mass below $2^{-n}$ at step $n$. Require strict interior nesting. Disjoint alternatives ensure success and the upper tests are enumerable. The limiting point has zero mass. Inner and outer rational bounds then compute cell probabilities, including for joint refinements. Assign boundary points to the left when possible. A boundary is specified by a finite program using the input name. The policies are Borel, and evaluating a comparison right at a boundary need not be effective.

Distances of finite entries are computable by intersecting their cells. Intersection masses use inner and outer rational bounds, so coincident endpoints require no equality test. The first displacements are bounded. Each realized estimate minus $X$ is bounded by $b+D+|V|$ for the respective entry. Discard tails in $X,V$ by independence and these bounds, then subdivide on compact cells using continuity of each branch and computable cell masses.

## 6. Selection and completeness

Let $v_p$ be the smallest score. By (2) and (7),
$$
 J_\mu^*-\eta\le v_p\le J_\mu^*+3\eta.
$$
Keep scores $s\le v_p+4\eta$ and impose all earlier tests too. Every exact optimal decoder in its continuous posterior version has a code by Section 3, and every such code passes in either expansion since $M_D(c)\le J_\mu^*+\eta$. Each passing representative has $M_D(c')\le J_\mu^*+8\eta$, and its selected pair costs at most $J_\mu^*+9\eta$.

To see nonemptiness independently of prior existence, choose a minimizing score separately at each level. A coordinatewise converging subsequence of its representative codes exists by compactness. Equation (3) gives an optimal limiting decoder and the measurable minimizing response attains the infimum. Conversely every infinite string passing all tests gives an optimal decoder by (3) applied to its representatives. At any optimum both controllers are best responses almost surely. Section 4 gives uniqueness of the first response for this decoder, and positivity of the observation density gives uniqueness of the posterior version up to Lebesgue null sets.

Fix any exact optimum and follow its code. At stage $p$ its true first state paired with the representative projected decoder costs at most $J_\mu^*+2\eta$ by clipping and (7). Compare this with the stage policy using the same decoder. Equation (5) applies, then (6) compares the stage pair with the original optimum. The prescribed choice of $\eta$ proves the $2^{-p}$ action covering assertion for the list along every optimal path.

For a single sequence order the bit positions by $j+r$ and then $j$, choosing the least lexicographic assignment satisfying the first $p$ tests on their finite union. Fill unspecified bits with zeros. These are the least infinite strings satisfying increasingly restrictive finite conditions. They are lexicographically nondecreasing, so every finite prefix stabilizes. The limit passes every test. The current representatives converge coordinatewise to its code and the projected decoders converge locally uniformly. For each fixed $x$ the selected states eventually have conditional excess at most $\eta/2$. Comparison with zero bounds these states uniformly in the level for that $x$, by the common decoder growth bound. As in (3) every cluster point minimizes the limiting conditional risk. Thus the first states converge off the countable null tie set, where a lower limit can be used.

Finally $(\sqrt k\,u_p,e_p)$ converges almost surely to the corresponding optimal vector. The expectations of its squared norms converge to the expectation of the limiting squared norm by the cost bounds. The squared norms therefore converge in $L^1$, by dominated convergence on their pointwise minimum with the limit and subtraction. Uniform integrability now gives mean square convergence of the vectors and hence of the action differences. This proves the theorem.

**Consequence under uniqueness.** If the optimum is unique up to null changes, the list diameters tend to zero. Otherwise take a subsequence of two separated entries, extract converging code subsequences for both and repeat (3) and the last two convergence arguments. The two limits coincide, a contradiction. Searching for a list whose certified radius plus its computed diameter is below a requested tolerance computes this optimum in the action distance. Without uniqueness the prefix argument alone supplies no certificate of final stabilization.

## 7. A jump rules out uniform action computation over source laws

Here the obstruction already occurs with two inputs. Fix $k=1$, put $z=(1+e^{5000})^{-1}$, and let $X$ be zero with probability $1-z$ and $a$ with probability $z$, where $40\le a\le75$. No algorithm, given arbitrarily accurate rational approximations to $a$, can always produce approximations to some optimal pair to arbitrary prescribed action accuracy. The cost remains computable.

Write $d=f(a)-f(0)$ and let $\pi$ be the posterior probability of the rare input. Optimizing the common translation of the two states makes the first displacement mean zero. Given $d$ the optimal second risk is $d^2\mathbb E[\pi(1-\pi)]=zd^2\mathbb E[1-\pi\mid X=a]$. Thus the objective divided by $z$ reduces exactly to
$$
 H_a(d)=(1-z)(d-a)^2+d^2h(d),\qquad
 h(d)=\mathbb E\frac{1}{1+\exp(-5000+d^2/2+dV)}.
$$
The second term is even and continuous, so all minimizers are nonnegative by the first term. Comparing to $d=0$ bounds them by $2a$. For $0\le d\le95$ and $|V|\le4$ the exponent is at most $-107.5$, whereas at $d=105$ it is at least $92.5$ on that event. Chebyshev's inequality gives $h(d)>0.9$ on $[0,95]$ and $h(105)<0.07$.

* No optimum has $80\le d\le95$, since its cost after division by $z$ exceeds $0.9\cdot80^2=5760$ and $H_a(0)\le5625$.
* At $a=40$ every optimum has $d<80$ by the preceding exclusion and $d\le2a$.
* At $a=75$ every optimum has $d>95$. Indeed $H_{75}(105)\le900+0.07\cdot105^2<1700$, whereas $H_{75}(d)\ge0.9((d-75)^2+d^2)\ge2531.25$ on $[0,95]$.

The sets of $a$ admitting a low or high optimum are closed by compactness on $[0,150]$. They cover the interval and must meet. For $a_1<a_2$ adding the two minimizing inequalities gives $d_1\le d_2$ for **every** choice of minimizers. Hence the two sets meet at just one $a_*$, with only low solutions to its left and only high solutions to its right. In particular some prior has multiple genuinely distinct optimal controller pairs. The transition point is computable. The minima on $[0,80]$ and $[95,150]$ are computable by uniform Gaussian truncation and compact subdivision, so searching for arbitrarily short rational brackets with opposite strict preferences succeeds.

For an effective contradiction, couple all sources by the same Bernoulli variable. A first-action error at most $\epsilon$ in $L^2$ controls the error in the difference of its two values by $\epsilon/\sqrt{z(1-z)}$, by the variance identity. Adding $a$ gives $d$. Thus an action name would determine a side of the gap by a finite computation, for instance by taking $\epsilon<\sqrt{z(1-z)}$ and approximating $a$ to within one. Give the algorithm a name at $a_*$ with strict slack in every error bound. Its finitely many queried answers are also compatible with nearby inputs on both sides. The same output must then fail on one side. This argument permits different answers on different names of the same input. It also applies to weak names because those can be generated from approximations to $a$.

The example rules out a uniform procedure across all these source laws. It does not show noncomputability of a single fixed optimum, or settle uniform selection within Gaussian sources.

## Replay code

Run with Python 3.11 or later with assertions enabled.

~~~python
"""Exact arithmetic checks for WPriors.md, using only Python 3.

These verify the constants in the two binary examples and sample three
elementary inequalities. They do not compute an optimal controller.
"""
from fractions import Fraction as Q
from itertools import product


def clip(x, radius):
    return max(-radius, min(radius, x))


def check_binary_constants():
    # Section 2, in units of the squared rare input.
    assert Q(5, 4) ** 2 / 2 < 1
    assert Q(3, 4) ** 2 / 8 == Q(9, 128)
    assert Q(1, 2) * Q(1, 4) ** 2 == Q(1, 32)

    # Section 7. On |V| <= 4 the exponent lies below -90 on
    # [0,95] and above 90 at 105. Use exp(90) >= 2**90.
    assert -5000 + Q(95**2, 2) + 4 * 95 < -90
    assert -5000 + Q(105**2, 2) - 4 * 105 > 90
    tail = Q(1, 16)
    h_low = (1 - tail) / (1 + Q(1, 2**90))
    h_high = tail + Q(1, 2**90)
    assert h_low > Q(9, 10) and h_high < Q(7, 100)
    assert Q(9, 10) * 80**2 > 75**2
    assert 1 - Q(1, 2**5000) > Q(9, 10)
    high_test = (105 - 75) ** 2 + Q(7, 100) * 105**2
    low_bound = Q(9, 10) * Q(75**2, 2)
    assert high_test < 1700 < low_bound


def check_samples():
    grid = [Q(i, 2) for i in range(-12, 13)]
    for v, offset, D in product(grid, grid, (1, 2, 3)):
        # Section 2 with offset = g(Y)-Y.
        increase = (v + clip(offset, D)) ** 2 - (v + offset) ** 2
        assert increase <= v**2 * (abs(v) > D)
        # Section 4. Cost to project an action.
        assert (offset - clip(offset, D)) ** 2 <= max(0, offset**2 - D**2)
    for f0, f1, a, z in product(grid, grid, (1, 3), (Q(1, 5), Q(1, 17))):
        # Section 7. First-action translation and separation.
        d = f1 - f0
        cost = (1 - z) * f0**2 + z * (f1 - a)**2
        mean = (1 - z) * f0 + z * (f1 - a)
        assert cost == mean**2 + z * (1 - z) * (d - a)**2


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without optimization so assertions are active.")
    check_binary_constants()
    check_samples()
    print("Binary constants and rational sample checks passed.")
~~~
