# Exact cubic tradeoff for one-coordinate Gaussian rounding

Let $K$ denote the real Grothendieck constant and write $I=1/K$. Consider pairs of odd measurable functions $f,g$ on standard Gaussian space with values in $[-1,1]$. Write $c_j=\langle\Pi_j f,\Pi_j g\rangle$ for their degree-$j$ Hermite inner products. Allow probability mixtures of pairs, with dimensions varying, and average the coefficients. For clarity a single pair's coefficients will also be written $c_j(f,g)$.

The Gaussian duality theorem of [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477) gives
$$
 \sup L=I,\qquad L=c_1-\sum_{j\ge3}|c_j|.
$$
We determine an exact two-coefficient optimum in a restricted class and use it to constrain all sequences approaching the unrestricted supremum.

## The restricted optimum

Let $\mathcal R$ consist of mixtures where, in each pair, at least one function depends on a single linear coordinate. That side, the direction and the other function may vary freely. Put
$$
 D(x)=x-2(1-x)\log((1-x)/2),\qquad D(1)=1,
 \qquad
 a_{\star} =\min_{1/5\le x\le1/2}\frac{1+x^2}{1+D(x)^2}.
$$
There is a unique minimizer $x_{\star}$. Equivalently it is the unique root on this interval of
$$
 x(1+D(x)^2)=(1+x^2)D(x)D'(x).
$$
We have $0.262<a_{\star}<0.263$.

**Theorem 1.** Every member of $\mathcal R$ satisfies
$$
 c_1-6a_{\star} c_3\le\frac2\pi(1-a_{\star}).
$$
For every prescribed $c_3$ between $-D(x_{\star})^2/(3\pi)$ and $1/(3\pi)$ this gives the exact maximum of $c_1$. In particular
$$
 \max_{\mathcal R,\ c_3=0} c_1=\frac2\pi(1-a_{\star}).
$$
Also $L\le 5/(3\pi)$ on $\mathcal R$. These conclusions concern the stated coefficient objective. They do not address arbitrary preprocessing of the input vectors.

### Scalar moment region

Condition the arbitrary side on the linear coordinate of the other side. This preserves every $c_j$ because the univariate Hermite polynomial spans the relevant direction in each degree. With $Z$ a standard normal variable and $A=\mathbb E|Z|=\sqrt{2/\pi}$, put
$$
 x=\mathbb E[Z f(Z)]/A,\qquad u=\mathbb E[(3Z-Z^3)f(Z)]/A.
$$
Write $(s,v)$ for the second pair of moments. Then $c_1=A^2xs$ and $c_3=A^2uv/6$. Under the probability tilted by $|Z|/A$, the random variable $T=Z^2$ has exponential density $e^{-t/2}/2$ on the positive axis. Thus $x$ and $u$ are integrals of $f(\sqrt T)$ against $1$ and $3-T$ in this probability.

At fixed $x$ the largest $u$ comes from taking $f(\sqrt T)=1$ up to $T=-2\log((1-x)/2)$ and $-1$ above it. Indeed subtracting the weight at the cutoff from $3-T$ does not affect a comparison at fixed mean, and the maximizing function now has the sign of this difference. Integration and negation give the full range
$$
 -D(-x)\le u\le D(x).
$$
In particular $u\ge3x-2$ for $x\ge0$, by $-z\log z\le1-z$.

### The supporting line

We show $|xs-a_{\star}uv|\le1-a_{\star}$. By changing signs take $u,v\ge0$. For the upper bound it suffices to consider $xs>1-a_{\star}$. We may simultaneously negate both functions to make $x,s$ positive, even if this changes the signs of $u,v$. Now both $x,s>2/3$, so $u,v$ are positive by the moment bounds. The expression
$$
 xs-a_{\star}(3x-2)(3s-2)
$$
has maximum $1-a_{\star}$ on $[2/3,1]^2$ by inspection of the four corners.

For the lower bound use the original orientation with $u,v\ge0$. It suffices to prove
$$
 F(x,s)=1+xs-a_{\star}(1+D(x)D(s))\ge0
 \qquad(D(x),D(s)\ge0). \tag{1}
$$
Both coordinates are at least $-2/3$ by $D(x)\le 2+3x$. The following short rational verification handles the region away from the minimum. All finite inequalities here can be reproduced by [the exact checker](opt_checks.py).

For $t\ge0$, maximization in $1-x$ gives $D(x)\le x+2(t-1)(1-x)+4e^{-t}$. Replace $e^{-t}$ by $1/P(t)$ where $P(t)=\sum_{k=0}^{16}t^k/k!$. With $t=1.13$ the resulting affine bound $mx+b$ gives $1+x^2-0.262(1+(mx+b)^2)>0$ by completing the square on the real line. This bounds $a_{\star}$ from below. For the upper bound take $x=0.35$ and use $\log(40/13)>1.123$.

On $[i/10,(i+1)/10]$, $i=-7,\ldots,9$, use the affine bound just described at $10t$ successively equal to
$$
 2,3,3,4,5,6,6,7,9,10,11,13,15,17,21,26,37.
$$
Replace negative endpoint values by zero and interpolate to give an affine majorant $U_i$ of $\max(D,0)$. For each pair of intervals except when both indices belong to $\{2,3,4\}$, all four corner values of
$$
 1+xs-0.263(1+U_i(x)U_j(s))
$$
exceed $0.005$. Bilinear interpolation proves strict positivity in (1) outside $[1/5,1/2]^2$ and on its boundary.

Inside this square $D'=3+2\log((1-x)/2)>0$, $D>1.6$, $D'<1.2$ and $-D''=2/(1-x)\ge2.5$. Any interior minimum satisfies
$$
 s=a_{\star}D'(x)D(s),\qquad x=a_{\star}D'(s)D(x).
$$
If $x<s$, subtract the second equation from the first. The right side is at least $a_{\star}D(s)(D'(x)-D'(s))>s-x$, impossible. The case $s<x$ follows by exchange. On the diagonal (1) holds by definition. Furthermore the derivative of $x(1+D^2)-(1+x^2)DD'$ equals $1+D^2-(1+x^2)((D')^2+DD'')>0$. The minimum is interior by the strict boundary estimate, proving the claimed uniqueness.

For attainment, the common sign function gives $x=s=u=v=1$. Taking the optimizing threshold function at $x_{\star}$ on the first side and its negative on the second gives $s=-x_{\star}$, $v=-D(x_{\star})$. These two pairs attain the supporting line and their convex combinations give the whole stated segment. Finally interpolate the supporting line with $c_1\le2/\pi$ to get $c_1-c_3\le5/(3\pi)$, proving the assertion about $L$.

## Transverse cubic variation in unrestricted rounding

For each pair choose a unit direction $e$ parallel to the coefficient vector of $\Pi_1 f$ or of $\Pi_1 g$. Either choice is allowed, with an arbitrary direction if the chosen vector vanishes. Let $R_e f$ be the orthogonal projection of $\Pi_3 f$ off the line spanned by the third Hermite polynomial in coordinate $e$. Use measurable choices for mixtures.

**Theorem 2.** Along any sequence of mixtures with $L\to I$,
$$
 \liminf\mathbb E[-\langle R_e f,R_e g\rangle]
 \ \ge\ \frac{I-2(1-a_{\star})/\pi}{6a_{\star}}>0.057.
$$
In particular the cubic parts on the two sides must have a substantial negatively correlated component beyond the chosen linear coordinate. This bound applies even with dimensions tending to infinity.

**Proof.** Project both functions to their conditional expectations on coordinate $e$. The first coefficient is unchanged and the third becomes $c_3(f,g)-\langle R_e f,R_e g\rangle$. Apply Theorem 1 and average. It remains to justify $c_3\to0$ along the original sequence.

Here is the cubic contact argument. Normalize finite Grothendieck games (real matrices) to unrestricted unit-vector optimum one. Consider all coordinatewise limits $q$ of odd moments
$$
 q_j^{(m)}=\sum_{ab}M^{(m)}_{ab}\langle u_a,v_b\rangle^j
$$
along sequences where the sign optimum tends to $I$ and the first moment tends to one. These limits exist by the definition of $K$ and diagonal selection, with $|q_j|\le1$ by tensor powers. They form a convex set by taking weighted block sums. For any Gaussian pair,
$$
 \left|\sum_j q_j c_j(f,g)\right|\le I.
$$
Indeed apply the same matrix of independent standard Gaussians to each vector and use the bounded functions as scalar outputs. The expected product at inner product $r$ is $\sum_j c_j(f,g) r^j$ by Hermite orthogonality for correlated Gaussians, with absolute coefficient sum at most one by Cauchy–Schwarz. This also proves the inequality for mixtures.

If every $q$ had $|q_3|=1$, the sign $s$ would be common by convexity. In each sequence replace vector pairs by direct sums of their first and third tensor powers with equal squared weights and a sign $s$ on the cubic summand on one side. This substitutes $p(t)=(t+st^3)/2$ in each inner product, preserving the limiting first moment. If $q_j=s^{(j-1)/2}$ for every limit at degree $j$, the transformed moment
$$
 2^{-j}\sum_{k=0}^j\binom jk s^k q_{j+2k}
$$
has this endpoint value too. Every summand before averaging must have that value, so $k=1$ propagates the identity from degree one to all odd degrees. For $s=1$ common sign tests give pairing one. For $s=-1$ the pairing is the imaginary part of the correlation series at $i$, with supremum one by [Xie and Zhang, Theorem 1.1](https://arxiv.org/pdf/2608.14817). Indeed inserting $ir$, $0<r<1$, into the joint Gaussian density and letting $r$ tend to one gives, after rescaling both arguments by $\sqrt2$, their sine kernel
$$
 (\sqrt2\pi)^{-n}\exp(-(|x|^2+|y|^2)/2)\sin(x\cdot y).
$$
The continuation is valid by positive real parts of $1/(1\pm z)$ in the disk, and the imaginary radius has an integrable Gaussian majorant through its endpoint. Both alternatives contradict $I<1$, which already follows from the two-by-two sign matrix with rows $(1,1),(1,-1)$ and orthogonal vectors on one side.

Thus some fixed $q$ has $|q_3|<1$, and $I-L\ge(1-|q_3|)|c_3|$ proves convergence. For the numerical inequality use $I\ge2\log(1+\sqrt2)/\pi$. Indeed the absolute coefficient sum of $\sin(t\log(1+\sqrt2))$ is one. Direct sums of tensor powers weighted by the square roots of the absolute coefficients, with signs on one side, implement this substitution on inner products. Common random hyperplane rounding then gives the claimed linear factor by the arcsine formula. The estimate follows using $\log(1+\sqrt2)>0.881$, $\pi<22/7$ and $a_{\star}>0.262$.

The exact segment concerns only the first and third moments in the restricted class. The transverse bound leaves room for higher-dimensional tests and does not evaluate $K$.
