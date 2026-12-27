# A strict cost for omitting both mixed cubic terms and higher multipliers

Let $K$ be the real Grothendieck constant, $I=1/K$. Use the [graded Gaussian formulation](https://arxiv.org/pdf/2610.10477) and the notation of [the transverse cubic calculation](Opt11.md). A scalar law $H$ is a probability mixture of correlations of pairs $f,g$ bounded by one, odd under grade reversal. Write $c_j=\langle f,\Pi_j g\rangle$ for a single pair and $H(t)=\sum_j \mathbb E_\mu[c_j] t^j$. For each pair let $X$ be the grade-one axis of the linear projection of $u=(f+g)/2$, choosing an arbitrary unit axis if zero. Put $v=(f-g)/2$ and
$$
 R=\|\Pi_3 v-\Pi_3^Y v\|_2^2,
$$
where $\Pi_3^Y$ keeps the grade-three part independent of $X$. All grades are weighted, and $Y$ comprises the remaining independent inputs. One can pad with unused inputs.

Use the unique diagonal root $b_*$ in Section 4 of the transverse calculation and write $a_*=b_*m/y$, $J_*=m^2$, evaluating at $\lambda=b=b_*$. In particular $2/3<a_*<1$.

**Theorem.** There exists an absolute $\delta>0$ such that whenever $H(1)\ge0.56$,
$$
 \mathbb E_\mu[c_1-a_*c_3-a_*R]\le J_*-\delta. \tag{1}
$$
Consequently, for **every** minimizing profile $q$ and **every** exact mixture $H(t)=It$,
$$
 \boxed{\displaystyle
 \sup_{j\ge5,\ j\ {\rm odd}}|q_j|+a_*\,\mathbb E_\mu R\ \ge\ \delta .} \tag{2}
$$
Here a minimizing profile has $q_1=1$, $|q_j|\le1$ and scalar game value $I$. In particular a game supported on degrees one and three could minimize only if every exact linear mixture has a uniformly positive amount of cubic disagreement involving the linear axis. The bound does not exclude that possibility. The constant $\delta$ in this proof is existential.

To obtain (2), use $I>0.56$ from the classical Krivine lower estimate $I\ge2\log(1+\sqrt2)/\pi$. For instance $\sinh(0.88)<1$, so the sine of $0.88t$ has absolute coefficient sum below one and common hyperplane signs after that substitution already give $I\ge1.76/\pi>0.56$. Thus (1) bounds $I-a_*\mathbb E_\mu R$ from above. The transverse diagonal pair has $c_1=J_*$ and $c_3=0$, so testing $q$ on it gives $I\ge J_*-\sup_{j\ge5}|q_j|$ by absolute summability with norm at most one. Combine the bounds.

## 1. Rigidity of the transverse comparison

The supporting inequality of the transverse calculation applies also to countably many graded inputs. We explain the required comparison for a normalized grade-three variable $P$ independent of $X$ in the remaining inputs. For finitely many inputs, such a polynomial is a sum of an ordinary third chaos, products of grades one and two, and linear terms of grade three. Replace each input of grade two or three by a normalized sum of independent products of that many ordinary normals on disjoint blocks. Each substituted expression lies entirely in ordinary chaos three and retains its second moment by independence and centering. Joint convergence in distribution and convergence of second moments permit passage of the squared-tail inequality from [Galatan, Theorem 1.2(i)](https://hexagonmath.org/pdf/2612.04540). Finite-coordinate approximation in $L^2$ then proves
$$
 \mathbb E(|P|-t)_+^2\ge \mathbb E(|Z|-t)_+^2\qquad(t\ge0)
$$
for a standard normal $Z$. The supporting inequality otherwise uses only projections onto the axis, independence, and this comparison.

We prove that any sequence of individual pairs with
$$
 c_1-a_* c_3-a_* R\longrightarrow J_*
$$
satisfies
$$
 \mathbb E[fg]\longrightarrow h_*=
 1-2\mathbb P\{|F_{b_*}(X)|< b_*|Z|\},                         \tag{3}
$$
where $Z$ is independent of $X$. All quantities associated with a candidate pair below can vary along the sequence. Write $a=a_*$, $\lambda=b_*$, $L=1-\lambda^2/a>0$, $S(t)=\mathbb E\max(|F_\lambda(X)|,t|Z|)$. With $m',d',y'$ the candidate moments from Section 3 of the transverse calculation, put $z=|m'-\lambda d'|$. Then
$$
 c_1-a c_3-aR\le z^2/L+a(y')^2
 =\max_{0\le t\le\infty}\frac{(z+t y')^2}{L+t^2/a}
 \le\max_{0\le t\le\infty}\frac{S(t)^2}{L+t^2/a}=J_*.
$$
The maximum on the right occurs only at $t=b_*$. Indeed $S(\sqrt s)^2$ is strictly concave in $s$ by the Gaussian mixture formula there. The mixing variance is nonconstant because the strictly increasing nonlinear cubic $F_\lambda$ cannot transport a standard normal to a centered normal, by comparison of quantiles. For two distinct variances the geometric mean of their translates is strictly concave. Thus the tangent touches only at $b_*^2$. Its slope strictly exceeds the limiting slope at infinity since a later finite secant slope is already smaller. This rules out equality at infinity. Continuity on the compactified half-line now gives convergence of maximizing candidate parameters to $b_*$. By boundedness of $z,y'$ it follows that $z+b_*y'\to S(b_*)$.

Choose $P=\Pi_3^Y v/y'$ if $y'>0$, and any normalized independent grade-three variable otherwise. The comparison gives
$$
 z+b_* y'\le\mathbb E\max(|F_\lambda(X)|,b_*|P|)\le S(b_*).
$$
We claim that $|P|$ converges in law to $|Z|$. Indeed the difference between the right and middle terms equals
$$
 \tfrac12\int_0^\infty (-p'(t))
 \left[\mathbb E(b_*|P|-t)_+^2-\mathbb E(b_*|Z|-t)_+^2\right]\,dt ,
$$
where $p$ is the density of $|F_\lambda(X)|$. Its derivative is strictly negative for every $t>0$ by the density formula. The bracket is nonnegative and uniformly Lipschitz by the common second moment. Hence it tends to zero locally uniformly on the positive axis. Along any weakly converging subsequence of $|P|$ (tightness follows from the second moment), test this convergence against the third derivative of a smooth function supported compactly in $(0,\infty)$. Since $\int (x-t)_+^2\phi'''(t)\,dt=2\phi(x)$ for $x\ge0$ with such a test, the limiting law agrees with $|Z|$ on $(0,\infty)$, which already carries all its mass.

Set $A=|F_\lambda(X)|$, $B=b_*|P|$. Because $|u|+|v|\le1$, the mean of
$$
 \max(A,B)-A|u|-B|v|
$$
tends to zero by the same squeeze. On $A>B$ this nonnegative expression dominates $(A-B)(1-|u|)$, and on $B>A$ it dominates $(B-A)(1-|v|)$. The probability of $|A-B|\le\epsilon$ is at most $2\epsilon\|p\|_\infty$ by independence. Thus $fg=u^2-v^2$ differs from $\operatorname{sgn}(A-B)$ by a quantity tending to zero in $L^1$. The preceding weak convergence and independence establish (3).

## 2. Separating the endpoint by elementary inequalities

The [rational checker](separation11.py) verifies the numerical inequalities below. We prove $b_*>0.258$ and $h_*<0.559$ using no numerical integration. At $b=0.258$, put $k=1/\sqrt6$, $c=1/b-3k$, $s=1+c^2$. Use expectation under the density proportional to
$$
 \exp\left(-\frac{s x^2}{2}-ck x^4-\frac{k^2 x^6}{2}\right)
$$
and denote its moments by $M_j$. By (4) of the transverse calculation, $d-y$ on this diagonal has the sign of
$$
 c-\sqrt6-(c-3k)M_2-3kM_4.
$$
Integration by parts gives $1=sM_2+4ckM_4+3k^2 M_6$ and $3M_2=sM_4+4ck M_6+3k^2 M_8$, so $M_4\le3/s^2$. Thus the last expression is bounded below by
$$
 c-\sqrt6-\frac{c-3k}{s}
 +\min\left(0,\frac{4ck(c-3k)}s-3k\right)\frac3{s^2}>0.002 .
$$
The rational enclosures $2.651<c<2.652$, $0.40824<k<0.40825$, $\sqrt6<2.4495$ suffice by direct substitution. By uniqueness of the diagonal root and the endpoint signs this gives $b_*>0.258$.

The disagreement probability in (3) increases with $b$ along the diagonal, since $F_b(x)/b=x/b-D(x)$ decreases for $x>0$. At $0.258$, the probability $\mathbb P(|Z|>c|X|)$ is $(2/\pi)\arctan(1/c)$ by uniform angle. Increasing the threshold by $k|X|^3$ costs at most
$$
 \sqrt{2/\pi}\, k\mathbb E[|X|^3 e^{-c^2 X^2/2}]=4k/(\pi s^2)
$$
by monotonicity of the half-normal density. Consequently
$$
 h_*\le1-\frac4\pi\left(\frac1c-\frac1{3c^3}-\frac{2k}{s^2}\right)<0.559 ,
$$
using $\arctan x\ge x-x^3/3$, monotonicity of $x-x^3/3$ here, the same enclosures and $\pi<355/113$.

Finally if mixtures satisfying $H(1)\ge0.56$ approached $J_*$, their nonnegative individual deficits would tend to zero in probability. By the sequential statement (3), individual endpoint scores would tend to $h_*$ in probability and thus also in mean by boundedness. This contradicts $H(1)\ge0.56$ and proves (1).
