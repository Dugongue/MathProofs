# Universal escape profiles in a volume-preserving polynomial flow with only periodic motion

Consider a rational polynomial field with a computably parametrized arc $E(x)$ of equilibria, $0\le x\le1$. Use chord distance on a sphere, or Euclidean distance in the ambient space, and define
$$
 H(x)=\lim_{\epsilon\downarrow 0}
 \sup_{\|z-E(x)\|<\epsilon,\ t\ge0}
 \min(1,\|\Phi_t(z)-E(x)\|).
$$
In the spherical version the unit sphere is invariant and the starts lie on it. In the ambient version use the maximal forward interval. Stability is exactly $H(x)=0$.

**Theorem.** There is a single homogeneous integer polynomial field $F$ in fixed finite dimension such that

* $z\cdot F(z)=0$ and $\operatorname{div}F=0$ identically.
* Every nonstationary trajectory is periodic.
* On rationally parametrized arcs of unit equilibria, **every** function $H:[0,1]\to[0,1]$ whose hypograph has complement effectively open in the halting oracle occurs exactly, both on the sphere and in ambient space. The arcs form a computable sequence and are uniform in an index for the open set.

This condition on $H$ is necessary even for general rational polynomial fields. On the displayed arcs the cap at one is immaterial. The field may additionally be chosen with every derivative through any prescribed finite order zero on all the test arcs.

Thus at rational unit equilibria of one such field Lyapunov stability is $\Pi^0_3$-complete, and existence of a stable equilibrium on an input arc in the sequence is $\Sigma^1_1$-complete. Neither test involves escape to infinity or an aperiodic orbit. The flow preserves surface measure on each sphere by volume preservation and norm conservation, using disintegration and continuity in the radius.

For comparison, [Lu, Theorem 1.1](https://hexagonmath.org/pdf/2612.08900v1#page=2) studies stability at the origin in low dimension, and [Shevchenko, Liu and Liu](https://arxiv.org/abs/2610.12434) study homogeneous stability problems. The origin here is automatically stable. We use no dynamical simulation theorem. The arithmetic input is the Davis–Putnam–Robinson–Matiyasevich theorem.

## 1. Encoding an escape profile

Put $K=0'$. For rational $s>0$, the condition $H(x)<s$ for $s\le1$ can be tested by seeking a rational open ball containing $E(x)$ all of whose starts stay in a closed ball of rational center $b$ and rational radius $a$ with $\|E(x)-b\|+a<s$. Intersect the starting ball with the sphere in the spherical version. This is exact by strict slack. A violation of containment is enumerable by finite strict escape, rational times and a computable dense set of starts. Indeed polynomial solutions on finite segments have effective approximations by Lipschitz cutoffs on expanding balls, certifying containment in the cutoff region, and blowup must cross the bound first. The oracle can therefore list the successful ball pairs. Taking their open preimages and imposing $y>s$ gives, by union over $s$, the complement of the hypograph.

Define $L(t)=t/\sqrt{t^2+(1-t)^2}$ on $[0,1]$. It is an increasing homeomorphism. Sample the hypograph of $L^{-1}\circ H$ by taking the preimage of the given hypograph under $(x,t)\mapsto(x,L(t))$. Its complement is uniformly effectively open in $K$.

Index all oracle enumerations of open rational rectangles by $i\ge0$, working relative to the unit square. Each union is an ordinary computable list with some entries subsequently canceled by an enumerable process. Use finite transcripts, waiting for all affirmative oracle answers to be verified and canceling upon any refutation of a negative one. Replace each rectangle by an exhaustion by open subrectangles with closure inside it, inheriting cancellations. Use ambient rectangles before intersection with the square. Place these subrectangles in computable slots, with empties allowed, delaying each until its clearance from the boundary of the parent exceeds $3/n$ at its slot number $n\ge1$. This can be done by a queue, serving the next entry as soon as the bound permits.

For $0\le a\le n$ and $1\le c\le n$, enumerate $(i,n,a,c)$ if all of the first $n$ slots containing $(a/n,c/n)$ have been canceled. For a valid code $i$, every limit of enumerated grid points with $n\to\infty$ lies in the sampled hypograph, since any uncanceled subrectangle eventually excludes a neighborhood. Conversely any point there with positive height is approximated by such grid points. Its nearest grid points avoid all uncanceled subrectangles among the first $n$ by the clearance rule.

Choose a nonconstant integer polynomial $P$ of degree $d$ whose integral zeros project exactly onto the enumerated tuples, with four squares for nonnegativity and additional integer witness coordinates. Write $P^*(r,b)$ for its homogenization with variable $r$. The vector $b$ has designated entries $b_i,b_n,b_a,b_c$ and the witness slots. Fix an even integer $M>d+2$.

## 2. A reversible excursion

First work in affine coordinates. Freeze two real pairs $B,X$, reading
$$
 p=B_1/(1+B_2),\qquad x=X_1/(1+X_2).
$$
Also freeze $r,b,A,s$ and put $\delta=s^2$. Work for now where both denominators are nonzero and $\delta>0$. We describe a base system in time $\sigma$. Complex variables denote pairs of reals. Set
$$
 w'=\mathrm i r w,\quad Z_j'=\mathrm i b_j Z_j,\quad
 W_l'=\mathrm i\omega_l W_l,\qquad
 (\omega_1,\omega_2,\omega_3)=(P^*(r,b),p b_i-(1-p)r,x b_n-b_a).
$$
There is one $Z_j$ per entry of $b$. Add a periodically driven Euler top
$$
 (l_1,l_2,l_3)'=\frac{r\operatorname{Im}w}{\delta}
       (-l_2 l_3,-l_1 l_3,2l_1l_2),\qquad U=l_1^2 .
$$
It preserves its norm and has divergence zero. If $r\ne0$, its full state repeats every $2\pi/|r|$, because it follows an autonomous field for the signed time given by integrating the periodic coefficient of mean zero. Define the strictly positive function
$$
 Q=\delta^2+A^2r^{M+2}U+
 U\sum_j |Z_j-A|^2
 +\sum_l |W_l-A|^2 .
$$
Take a real pair $(u,v)$ and a three-vector $Y$ with
$$
 u'=Q v^2,\qquad v'=-Q u v,\qquad
 Y'= A^2 r^M b_n U v^2 D\times Y,\qquad D=(b_c,0,b_n-b_c).
 \tag{1}
$$
The base field $f$ conserves each indicated block norm and has divergence $-Qu$. It is complete since only frozen or bounded coordinates occur and the denominators stay bounded away from zero on each orbit. Write $R^2=u^2+v^2$.

Add a real pair $(\xi,\eta)$ and replace the equations by
$$
 \dot z=\xi f(z),\qquad \dot\xi=-\eta^2 Qu,\qquad
 \dot\eta=\xi\eta Qu ,
 \tag{2}
$$
where $z$ comprises all base variables. This field has divergence zero and conserves $\xi^2+\eta^2$ and $\eta v$. Multiply it by $(\eta v)^{2k}$ for a positive integer $k$, so points with $\eta v=0$ are stationary. This preserves divergence zero by the first integral identity.

To clear denominators also multiply by $s^4(1+B_2)^2(1+X_2)^2$. This factor is frozen and leaves zeros at the excluded parameter values. Finally adjoin a frozen coordinate $h$ and use the field $h^N F_{\rm aff}(z/h,\xi/h,\eta/h)$ with zero $h$ velocity, where $F_{\rm aff}$ is the polynomial just obtained and $N$ exceeds its degree. The hyperplane $h=0$ is stationary. Clear any rational constants by a positive integer. Divergence zero and norm conservation persist. Increasing $k$ gives the asserted vanishing jets where $\xi=\eta=u=v=0$.

## 3. Proof of periodicity

It suffices to study (2) with $\eta v\ne0$. All multipliers just used are constant on each orbit. Project onto the base orbit at signed time $\sigma$ with $\dot\sigma=\xi$. Along the whole unlifted orbit, $u$ increases strictly from $-R$ to $R$, since $u'=Q(R^2-u^2)$ with $Q\ge\delta^2$. Thus $|v|$ rises strictly to $R$ and falls strictly to zero, with nonzero slope except at the maximum. Write $J^2=\xi^2+\eta^2$, $C=\eta v\ne0$. Then
$$
 \dot\sigma^2=J^2-C^2/v(\sigma)^2.
$$
If $|C|=JR$ then $\xi=u=0$ and the point is stationary. Otherwise the allowed interval is bounded by two simple zeros. Travel between them takes finite time by the inverse square root estimate. At each endpoint $\dot\xi=-\eta^2 Qu$ reverses the motion. The base state retraces exactly, $\eta=C/v$ retraces with it and $\xi$ returns after a full cycle. This proves periodicity even if the unlifted frequencies are incommensurable.

Conversely any prescribed finite positive base segment with $v(0)\ne0$ can be followed in the projected motion from arbitrarily small $(\xi,\eta)$. Choose $J>0$ as small as desired, then $0<|C|/J<\min |v|$ on the segment, and start with positive $\xi$. The lifted variables meet no turning point before completion.

## 4. Detuning

Take the affine test equilibria with
$$
 B=B(p),\quad X=B(x),\quad B(t)=(2t,1-t^2)/(1+t^2),\qquad
 p=1/(i+1),\qquad Y=(0,0,1),
$$
all other coordinates zero. Here $B(t)$ denotes the parametrization of either frozen pair. In homogeneous coordinates set $h=1/2$ and multiply all these affine coordinates by $1/2$, giving the required unit arc. Near it, dehomogenize. All blocks except $Y$ stay uniformly close to the equilibrium as the starts tend to it, by block conservation and frozen parameters. The change in $Y$ is a rotation about the fixed vector $D$. For the ambient escape distance the asymptotic contribution is half the affine chord, since $h\to1/2$. We may work over any signed base interval starting at zero.

Suppose $r\ne0$ and put $\Delta=|r|^{d+2}$. We work near the arc with $|r|<1$, $U\le1$. If any $\operatorname{dist}(b_j,r\mathbb Z)\ge\Delta$ or any $|\omega_l|\ge\Delta$, then on every finite interval $I$
$$
 \int_I Q\,d\sigma\ge
 A^2\left(\int_I U\,d\sigma-C_0/\Delta\right)
 \tag{3}
$$
for an absolute $C_0$. For a direct test $W_l$ this follows by integrating $|W_l-A|^2$ and completing the square. In detail, for a unit phase $e^{\mathrm i\theta}$ on a measure space of mass $m>0$,
$$
 \int |z e^{\mathrm i\theta}-A|^2
 \ge A^2\left(m-\left|\int e^{\mathrm i\theta}\right|^2/m\right)
 \ge A^2\left(m-\left|\int e^{\mathrm i\theta}\right|\right).
$$
Use Lebesgue measure and the primitive bound $2/\Delta$ in the direct test. For a $Z_j$ use measure $U\,d\sigma$. Over whole consecutive carrier periods its exponential integral is bounded by one period length times the geometric sum bound
$2/|1-\exp(2\pi\mathrm i b_j/|r|)|\le C_1|r|/\Delta$.
A remaining partial period costs at most $2\pi/|r|$. This proves (3).

The superlevel sets of $v^2$ on any base interval are intervals by Section 3. Integrating (3) over levels in $[0,R^2]$ gives
$$
 A^2\int_I Uv^2\,d\sigma\le 2R+C_0 A^2R^2/\Delta ,
$$
using $u'=Qv^2$. Thus the absolute rotation angle is at most
$|r|^M |b_n|\,|D|(2R+C_0 A^2R^2/\Delta)$, tending to zero. If $r=0$ there is no rotation at all.

## 5. Exact upper bound

Consider any sequence of starts tending to one test point with a positive limiting escape along chosen trajectories. Pass to the remaining case of Section 4. Round $b/r$ to an integer vector $k$ (unrelated to the multiplier exponent). Then $\|b-rk\|_\infty\le\Delta$. By bounded derivatives on a fixed box and the bounds on the three direct frequencies,
$$
 |r|^d |P(k)|\le C_2\Delta,\qquad
 |p(k_i+1)-1|+|x k_n-k_a|\le C_2\Delta/|r| ,
$$
where $p,x$ here are the values read from the approaching starts. Hence eventually $P(k)=0$ by integrality and $k_i=i$ by convergence to the specified positive reciprocal. In particular $n=k_n\ge1$, $1\le k_c\le n$.

Since $Q\ge A^2r^{M+2} U$, the rotation angle is at most $2R|b_n||D|/r^2$. A bounded subsequence of $n$ would therefore force the escape there to tend to zero. Thus $n\to\infty$. The grid abscissae $k_a/n$ tend to the test parameter. Pass to a subsequence with $k_c/n\to t$. The maximum chord from the north pole under rotation about $D$ is twice $|b_c|/|D|$. In homogeneous coordinates the limiting escape is consequently at most $L(t)$. By Section 1 the sampled hypograph contains the limiting grid point, giving $L(t)\le H(x)$ at the test parameter. This proves the desired upper bound.

## 6. Attaining the bound

For a point with $H(x)>0$ take enumerated samples converging to $(x,L^{-1}(H(x)))$ with $n\to\infty$. For each integral witness $k$ choose $b=rk$ with $r>0$ sufficiently small that $r,b$ tend to zero. Use the exact code and the sampled abscissa as the two parameters. Then all $\omega_l$ vanish. Choose small positive $A,\alpha,\beta$ tending to zero, start $W_l=Z_j=A$ and $w=\alpha$, and start the top at $(\beta/\sqrt2,\beta/\sqrt2,0)$. This gives the exact periodic weight
$$
 U=\frac{\beta^2}2 \operatorname{sech}^2
       \left(\frac{\alpha\beta}{\delta}(1-\cos(r\sigma))\right).
$$
Indeed the autonomous top in signed time $\tau$ has $l_3=\beta\tanh(\beta\tau)$ and $l_1=l_2=(\beta/\sqrt2)\operatorname{sech}(\beta\tau)$, and $\tau=\alpha(1-\cos(r\sigma))/\delta$.

Fix each sample and these positive choices before decreasing $\delta$. Over one period write $m_\delta=\int U\,d\sigma$. Then $m_\delta\to0$ by dominated convergence, $m_\delta\ge c_0\sqrt\delta$ for a sample-dependent $c_0>0$ by the interval $0\le r\sigma\le\sqrt\delta$, and $U\,d\sigma/m_\delta$ concentrates at phase zero modulo $2\pi$ by exponential decay off its neighborhoods. Every $|Z_j-A|^2$ vanishes at that phase since $b_j/r$ is integral. Hence for the per-period integral $q_\delta=\int Q\,d\sigma$,
$$
 q_\delta/m_\delta\longrightarrow A^2 r^{M+2}.
$$

Start $u=0,v=R=n^{-1/2}$ and $Y$ at the north pole. Choose $\delta>0$ tending to zero sufficiently fast that $q_\delta\le 1/(4R)$ and $q_\delta\le2A^2r^{M+2}m_\delta$. During the first $\lfloor 1/(2R q_\delta)\rfloor$ periods we have $u\le R/2$ by (1), so $v^2\ge3R^2/4$. The angle swept is at least
$$
 A^2 r^M |b_n||D|\ \frac{3R^2}4\ \frac{m_\delta}{4R q_\delta}
 \ \ge\ \frac{3R|b_n||D|}{32r^2}
 \ \ge\ \frac{3Rn^2}{32\sqrt2}.
$$
It therefore reaches $\pi$ for all late samples. Use Section 3 to follow this finite segment with arbitrarily small additional coordinates. Take $h=1/2$ initially and, to obtain starts on the unit sphere, radially normalize the full initial point. The rescaling tends to one and changes only the time parametrization and scale of the trajectory by homogeneity. The limiting chord at the half turn is $L(L^{-1}(H(x)))=H(x)$. This proves equality for both choices of starts.

## 7. Decision consequences

The zero sets obtained are exactly the intersections of uniformly $K$-effectively open sets. Necessity follows by testing $H<1/j$. Conversely, for such sets $U_j$, $j\ge1$, prescribe the supremum of zero and the numbers $1/j$ for which $x\notin U_j$. Its strict sublevel test at any positive rational threshold involves only finitely many $U_j$. A $\Pi^0_3$ predicate can be written $\forall j\,\exists a\,\forall b\,R(i,j,a,b)$ with recursive matrix. Enumerate the entire interval as $U_j$ precisely when a successful $a$ is found using $K$. Thus the point with parameter zero tests that predicate. The upper bound follows from the same open tests at rational points.

For the arc existence problem, existential quantification of a real over the arithmetical stability test gives the analytic upper bound. For hardness use the effective tree normal form for analytic sets (see G. E. Sacks, *Higher Recursion Theory*). Encode an infinite branch through a recursive tree on finite strings of natural numbers by ternary digits in blocks $0^n2$ in the Cantor set. Require membership in that closed set by shrinking effective open neighborhoods, and for each $j$ membership in the union of cylinders for accepted strings of $j$ complete blocks. These are effectively open relative to the Cantor set by the gaps in its finite approximants. Thus existence on the resulting arc is precisely existence of an infinite branch. All reductions vary the query only, keeping the polynomial field fixed.

