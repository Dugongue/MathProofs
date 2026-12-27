# Cubic and quintic contact in real Grothendieck games

Let $K$ be the real Grothendieck constant, $I=1/K$, and $K(d)$ the analogous constant with vectors in $\mathbb R^d$. We prove
$$
 \boxed{\displaystyle\limsup_{d\to\infty}d\left(1-\frac{K(d)}K\right)<1.}
$$
The strict improvement over the leading loss of the elementary residual estimate is existential. The proof uses the [König theorem of Xie and Zhang](https://arxiv.org/abs/2608.14817). It does not require a numerical estimate on $K$.

We also prove that a sharp Gaussian rounding law for the absolute-coefficient bound must have zero cubic coefficient. Using the lower bound $K\ge1.773$ of [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477), we obtain the same conclusion for its quintic coefficient and further explicit restrictions on the limiting games. These contact conditions constrain the value problem without evaluating $K$.

## The space of limiting games

For a nonzero finite real matrix $a$ normalize its unrestricted vector optimum to one. This is the maximum of $\sum a_{ij}\langle u_i,v_j\rangle$ over real unit vectors of arbitrary dimension. Its sign optimum $S$ is the same maximum in dimension one. For any unit vectors write
$$
 q_l=\sum_{ij}a_{ij}\langle u_i,v_j\rangle^l\quad(l=1,3,5,\ldots).
$$
Tensor powers and negation show $|q_l|\le1$. Let $\mathcal M$ consist of all coordinatewise limits along sequences for which $S\to I$ and $q_1\to1$. It is nonempty by the definition of $K$, compact by diagonal selection and convex by taking weighted block sums. Indeed both optima add on disjoint blocks with nonnegative weights. Members of $\mathcal M$ have $q_1=1$.

Write $q(H)=\sum_l q_l c_l$ for an odd series $H(t)=\sum_l c_lt^l$ of finite coefficient norm $\sum_l|c_l|$. If $p$ has coefficient norm at most one and $q(p)=1$, then
$$
 (q(p^l))_{l\ {\rm odd}}\in\mathcal M. \tag{1}
$$
To implement $p$, combine the tensor powers of each vector in orthogonal summands, weighting both sides by square roots of absolute coefficients and applying their signs on one side. Pad the two sides in disjoint directions to unit length. Infinite sums cause no problem because the resulting finite list spans a finite-dimensional space. Inner products become $p(\langle u_i,v_j\rangle)$. Absolute summability justifies passing to the limit at each power. The matrix is unchanged.

For odd measurable functions $f,g$ bounded by one on standard Gaussian space of any common finite dimension, define
$$
 H(t)=\mathbb E f(X)g(tX+\sqrt{1-t^2}\,Y),
$$
with $X,Y$ independent standard Gaussian vectors. The Hermite expansion gives $c_l=\langle\Pi_l f,\Pi_l g\rangle$ and $\sum|c_l|\le1$ by Cauchy–Schwarz. Here $\Pi_l$ is orthogonal projection onto total degree $l$ in the Hermite decomposition. The expansion follows by applying the joint Gaussian generating function to the exponential generating functions of Hermite polynomials and then using density. The formula also holds at both endpoints by parity and Parseval.

For every $q\in\mathcal M$,
$$
 |q(H)|\le I. \tag{2}
$$
Apply a common standard Gaussian matrix to all the vectors and evaluate $f$ on the left and $g$ on the right. The score for bounded scalar outputs has absolute value at most $S$ by convexity. Taking expectations and limits proves (2). It extends by linearity and continuity to the closed convex hull in coefficient norm of these correlations.

## Two prohibited endpoint profiles

No $q\in\mathcal M$ is identically one, since $f=g$ a halfspace sign gives $H(1)=1>I$. Here $K\ge\sqrt2$ follows from the two-by-two matrix with rows $(1,1),(1,-1)$, using two orthogonal vectors on the right and normalized sums and differences on the left.

The alternating profile $q_l=(-1)^{(l-1)/2}$ is also impossible. Its value on $H$ is $\operatorname{Im}H(i)$ by absolute summability. We verify the normalization. For $0\le r<1$ substitute $t=ir$ in the joint Gaussian density, giving
$$
 H(ir)=\frac{1}{(2\pi)^n(1+r^2)^{n/2}}
 \iint f(x)g(y)
 \exp\left(-\frac{\|x\|^2+\|y\|^2-2ir\,x\cdot y}{2(1+r^2)}\right)\,dx\,dy.
$$
Analytic continuation from real $t$ is valid inside the unit disk since in sum and difference coordinates the quadratic coefficients are proportional to $1/(1\pm t)$ with positive real part uniformly on compact subsets. Take $r\uparrow1$ by dominated convergence, rescale both variables by $\sqrt2$, and take imaginary parts. This gives
$$
 \frac{1}{(\sqrt2\pi)^n}\iint f(\sqrt2 x)g(\sqrt2 y)
 e^{-(\|x\|^2+\|y\|^2)/2}\sin(x\cdot y)\,dx\,dy .
$$
Its supremum over dimensions and inputs is one by [Xie and Zhang, Theorem 1.1](https://arxiv.org/pdf/2608.14817). Taking odd parts of the two functions preserves the integral. This contradicts (2).

## Strict cubic contact and the dimension estimate

Suppose $|q_3|=1$ throughout $\mathcal M$. By convexity the sign $s$ is fixed. For every member, (1) applies to $p=(t+s t^3)/2$. If $q_l=s^{(l-1)/2}$ throughout $\mathcal M$ at some odd degree $l$, then
$$
 s^{(l-1)/2}=2^{-l}\sum_{k=0}^l\binom lk s^k q_{l+2k}.
$$
Every term being averaged lies in $[-1,1]$, so they must all equal the endpoint on the left. Starting at $l=1$ and taking $k=1$ repeatedly forces a prohibited profile. Hence some $q\in\mathcal M$ has $|q_3|<1$.

To estimate $K(d)$, apply a common $d$-row Gaussian matrix to the defining vectors and normalize each image to unit length. The correlation function of the resulting vectors has nonnegative odd coefficients $w_l$ summing to one, the squared Hermite masses of $F(X)=X/\|X\|$ summed over coordinates. For $R=\|X\|$,
$$
 w_1=\frac{(\mathbb E R)^2}{d}=1-\frac1{2d}+O(d^{-2}),\qquad
 w_3=\frac{w_1}{2(d+2)} .
$$
Indeed by orthogonal equivariance the linear projection is a multiple of $X$ and the degree-three projection a multiple of $(R^2-d-2)X$. An equivariant vector polynomial of degree at most three is of the form $(a+bR^2)X$ by restricting to an axis and rotating, and orthogonality to degree one fixes the combination. The cubic vector has squared norm in $L^2$ equal to $2d(d+2)$ and pairing with $F$ equal to $-\mathbb E R$ by the radial moments. The expansion of $w_1$ follows from Stirling's formula applied to $\mathbb E R=\sqrt2\,\Gamma((d+1)/2)/\Gamma(d/2)$. See also [Briët, de Oliveira Filho and Vallentin](https://arxiv.org/abs/1011.1754) for Gaussian projection under rank constraints.

For fixed $d$, the projected score is at most $K(d)S$. Passing to the limit along the defining sequence for $q$ gives
$$
 \frac{K(d)}K\ge\sum_l w_lq_l
 \ge w_1+w_3q_3-(1-w_1-w_3)
 =1-\frac{1-q_3}{2d}+O(d^{-2}).
$$
Thus the coefficient is strictly below one for the selected $q$. Merely bounding all nonlinear levels by their worst sign would give $2w_1-1=1-1/d+O(d^{-2})$.

## Quantitative contact and the fifth degree

In the rest of this section use $I\le1000/1773$ from [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477). Every limiting game obeys
$$
 q_3<-0.59,\qquad q_5>-0.60. \tag{3}
$$
To see this take $P=a t+b t^m$ with $(a,b,m)$ equal to $(0.89306,0.012,3)$ or $(0.8833,-0.0045,5)$. In either case $\sin P$ has coefficient norm below one. For an explicit rational check, take the absolute coefficient sum after collecting like powers in
$$
 \sum_{k=1,3,\ldots,13}\frac{(-1)^{(k-1)/2}}{k!}
 \sum_{j=0}^k\binom kj a^{k-j} b^j t^{k+(m-1)j}
$$
and add $2/15!$ for the tail since $a+|b|<1$. The results are less than $0.999988$ and $0.999974$ respectively. [Exact checks](ContactChecks.py) use rational arithmetic.

Implement $\sin P$ on the vector pairs as in (1), without requiring preservation of their linear score. Apply common random hyperplane signs. The planar angle formula gives expected product $(2/\pi)\arcsin(\sin P(t))=2P(t)/\pi$. Therefore $a+bq_m\le\pi I/2$. Substitution using $\pi<355/113$ proves (3).

We claim that some member also has $|q_5|<1$. If not, (3) forces $q_5=1$ everywhere. Using $(t+t^5)/2$ in (1) and the endpoint averaging argument gives $q_{1+4k}=1$ everywhere for all $k\ge0$. We next remove dependence on $k$ in the other residue class.

Fix such a $q$ and take $p_u(t)=(1-u)t/(1-ut^4)$, $0\le u<1$. It has coefficient norm one and $q(p_u)=1$. Average the transformed sequences in (1) against $du/((1-u)\log N)$ on $[0,1-1/N]$, for integers $N\ge2$. The average belongs to $\mathcal M$ by closed convexity. In coordinate $l$ its value is
$$
 \frac1{\log N}\sum_{k\ge0}q_{l+4k}\binom{k+l-1}{l-1}
 \int_0^{1-1/N}u^k(1-u)^{l-1}\,du.
$$
For fixed $l$ this equals
$$
 \frac1{\log N}\sum_{0\le k<N}\frac{q_{l+4k}}{k+l}+O_l(1/\log N).
$$
Indeed completing the integral to one gives weight $1/(k+l)$ by the beta integral. The total missing weight for $k<N$ is at most $\binom{N+l-1}{l}/(lN^l)=O_l(1)$. The omitted tail $k\ge N$ also has weight $O_l(1)$ since the total weight before division is $\log N$ and the first $N$ completed weights sum to $\log N+O_l(1)$.

Changing $l$ to $l+4$ shifts the bounded sequence by one place and the harmonic weights by a fixed amount. The difference tends to zero by summability of the weight differences after reindexing. Thus a subsequential limit has $q'_{1+4k}=1$ and $q'_{3+4k}=h$ constant. It equals the sum of the constant profile times $(1+h)/2$ and the alternating profile times $(1-h)/2$. By (3), $h<-0.59$. Test on a sequence of correlations approaching one on the alternating profile. The constant profile has pairing at least $-1$, so the limiting lower bound is $-h>0.59>I$, contradicting (2). This proves the claim. Convex averaging now gives a single $q$ with both coordinates interior.

## Implication for Gaussian rounding

Let $H$ belong to the closed convex hull in coefficient norm of the odd Gaussian correlations above. Then
$$
 c_1-\sum_{l\ge3}|c_l|\le q(H)\le I.
$$
If the left bound is sharp, every $l$ for which some $q\in\mathcal M$ satisfies $|q_l|<1$ must have $c_l=0$. Thus $c_3=0$, and under the numerical input in (3), $c_5=0$ as well. More quantitatively the deficit from $I$ is at least $(1-|q_3|)|c_3|+(1-|q_5|)|c_5|$ for the common interior member. This applies separately to every sharp law, even though the limiting game used to prove the restriction need not be unique. The size of the interior margins and the remaining coefficients are undetermined.
