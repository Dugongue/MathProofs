# A three-residue obstruction in the scalar Grothendieck game

Let $K$ be the real Grothendieck constant and $I=1/K$. A scalar Gaussian correlation is
$$
 H(t)=\mathbb E f(X)g(tX+\sqrt{1-t^2}\,Y)
     =\sum_{j\ {\rm odd}}c_jt^j
$$
for independent standard Gaussian vectors and odd measurable functions bounded by one. We allow all finite dimensions, mixtures and closure in coefficient $\ell^1$. The expansion follows from Hermite orthogonality and $\sum|c_j|\le1$ by Parseval and Cauchy–Schwarz. The primal and dual theorem of [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477) gives
$$
 I=\sup_H\left(c_1-\sum_{j>1}|c_j|\right)
 =\min_q v(q),\qquad v(q)=\sup_H \sum_j q_j c_j,
$$
where $q_1=1$ and $|q_j|\le1$. Call the primal score $L(H)$. The numerical input used here is their bound $I\le1000/1773$.

For an even modulus $h\ge2$ and $\sigma\in\{1,-1\}$, fold the coefficients into $h/2$ residues,
$$
 C_j(H)=\sum_{k\ge0}\sigma^k c_{j+kh},\qquad j=1,3,\ldots,h-1.
$$
Set $I_{h,\sigma}=\sup_H(C_1-\sum_{1<j<h}|C_j|)$. By finite-dimensional minimax on the closure of the bounded convex set of folded coefficients, this is exactly the minimum $v(q)$ with the extra symmetry $q_{j+h}=\sigma q_j$.

**Theorem.** For either choice of sign,
$$
 I_{6,\sigma}\ge \frac{0.89306}{\pi/2+0.012}>0.56422>I+\frac1{5000}.
$$
The same strict lower estimate $I_{h,\sigma}>0.56422$ holds for $h=2,4$. Consequently, for any $H$ with $L(H)=I$, if $J=\{j>1:c_j\ne0\}$ is nonempty then
$$
 \gcd\{j-1:j\in J\}\ge8.
$$
In particular $c_7$ must vanish, and there is an absolute $\eta>0$ such that
$$
 I-L(H)\ \ge\ \eta(|c_3|+|c_5|+|c_7|)
$$
for every $H$. This excludes the indicated symmetries in the dual minimization. The value of the unrestricted game remains unknown.

## The three-residue test

We give two ingredients. First, for either polynomial
$$
 P(t)=0.89306t+0.012t^3,\qquad
 P_*(t)=0.8833t-0.0045t^5,
$$
the correlation $2P/\pi$ or $2P_*/\pi$ is admissible. Indeed the coefficient norm of the sine of either polynomial is below one. This follows by collecting terms through Taylor order thirteen and adding $2/15!$ for the tail since both input norms are below one. The [rational checks](scalar_game.py) verify these inequalities. For a series $p$ of coefficient norm at most one we can replace a correlation $H(t)$ by $H(p(t))$ when $p$ is odd. To see this for a finite polynomial, use independent coordinates of grade $k$, with cross correlation $t^k$. Such a coordinate is realized in the limit by a normalized sum of independent products of $k$ ordinary coordinates. A linear combination with weights $\sqrt{|p_k|}$ on both sides and coefficient signs on one side, padded with separate independent Gaussians, gives the correlation $p(t)$.

Here convergence is in coefficient norm. For bounded continuous odd tests, the joint central limit theorem gives pointwise convergence. The uniform coefficient norm bound gives convergence coefficient by coefficient by subsequence extraction and uniqueness in the open disk. For the corresponding autocorrelations the coefficients are nonnegative and their sums converge by evaluation at one, hence their tails are uniformly small. Cauchy–Schwarz gives the same tail conclusion for cross correlations. Approximate measurable tests by continuous ones in Gaussian $L^2$ in the limiting law, using Parseval on the original correlations and the contractivity of substitution in coefficient norm. Truncation gives the assertion for arbitrary odd $p$. Apply this construction to the hyperplane correlation $2\arcsin(t)/\pi$ with $p=\sin P$ or $\sin P_*$, using the principal branch on the real interval.

Second, for each $\sigma$ there are correlations $B$ with
$$
 \sum_{k\ge0}\sigma^k [t^{2k+1}] B(t)
$$
arbitrarily close to one. For $\sigma=1$ take identical signs. For $\sigma=-1$ this is [Xie and Zhang's König theorem](https://arxiv.org/pdf/2608.14817). Indeed the alternating sum is $\operatorname{Im} B(i)$. Continue the correlated Gaussian density to $t=ir$ for $0<r<1$, then pass to $r=1$ by Gaussian domination and rescale both variables by $\sqrt2$. The imaginary part is
$$
 (\sqrt2\pi)^{-n}
 \int f(\sqrt2 x)g(\sqrt2 y)
 e^{-(\|x\|^2+\|y\|^2)/2}\sin(x\cdot y)\,dx\,dy.
$$
The continuation is valid in the open unit disk since the real parts of $1/(1\pm t)$ are positive there. Absolute coefficient summability gives the boundary value. Odd parts preserve the integral.

Now **substitute $t^3$ in $B$**. Every resulting degree is $3+6k$, so after folding at six the whole correlation approaches the single unit vector at residue three. Form the mixture
$$
 \frac{2P(t)/\pi-(2\cdot0.012/\pi)B(t^3)}{1+2\cdot0.012/\pi}.
$$
Negating one output implements the minus sign. This cancels the entire folded cubic term in the limit without affecting either other residue. Its limit in the three retained coordinates proves the first inequality. The unfolded coefficient sequences need not converge to that linear correlation.

A period or antiperiod two implies the same signed symmetry at six. For antiperiod four, the test $2P_*/\pi$ already gives $2(0.8833+0.0045)/\pi$. For period four write $b=q_3$. If $b<0$, decompose the profile as $(1+b)/2$ times the constant sequence plus $(1-b)/2$ times the alternating sequence. The König tests give $v(q)\ge-b$ since the constant pairing is at least $-1$. For $b\ge0$ the same inequality holds trivially. Testing $2P/\pi$ then yields
$$
 v(q)\ge (0.89306-0.012v(q))/(\pi/2),
$$
as required.

## Why a small support gcd would force a forbidden game

Let $\mathcal M$ be all minimizing profiles. It is compact in the product topology and convex, since $v$ is the supremum of continuous linear pairings there. For $q\in\mathcal M$, any odd $p$ of coefficient norm at most one with $q(p)=1$ induces another member with coordinates $q(p^j)$. Here $q$ acts linearly on the series. This follows from the substitution property and $\|p^j\|_1\le1$.

Call $j$ fixed if all members agree there at a sign $s_j$. In particular $s_1=1$. If $i,j$ are fixed, substitute $p=(t+s_jt^j)/2$. Then $q(p^i)=s_i$ for every minimizer, so every term of the binomial average has that sign and magnitude one. Taking the term with one copy of $s_jt^j$ proves $i+j-1$ fixed with sign $s_is_j$.

If there are fixed indices above one, let $h$ be the gcd of their offsets from one. The offsets form an additive semigroup, and the signs define a multiplicative character on it. The character extends to differences by quotients, well defined by adding offsets on both sides of an equality of differences. On $h\mathbb Z$ it is therefore $kh\mapsto\sigma^k$ for a sign $\sigma$. Every sufficiently large multiple of $h$ occurs. Indeed finitely many offsets already realize the gcd. After division by $h$, their nonnegative sums modulo the first generator form a subgroup, necessarily the whole cyclic group. Add copies of that generator to a representative of each residue.

Choose $a$ so $1+kh$ is fixed with sign $\sigma^k$ for every $k\ge a$. Fix one minimizer $q$ and substitute
$$
 p_u(t)=\sigma^a t^{1+ah}\frac{1-u}{1-\sigma u t^h},\qquad 0\le u<1 .
$$
It has norm one and $q(p_u)=1$. Average the resulting minimizing profiles with probability $du/((1-u)\log N)$ on $[0,1-1/N]$. For odd $j$ the coordinate is
$$
 \frac1{\log N}\sum_{k<N}
 \frac{\sigma^{aj+k} q_{j+(aj+k)h}}{k+j}
 +O_j(1/\log N).
$$
Indeed the exact weight before normalization is
$\binom{k+j-1}{j-1}\int_0^{1-1/N}u^k(1-u)^{j-1}\,du$.
Completing the integral to one gives $1/(k+j)$. The missing weight for $k<N$ is at most $\binom{N+j-1}{j}/(jN^j)$. The actual total weight is $\log N$, so the omitted tail is bounded too.

Replacing $j$ by $j+h$ shifts the index in the $q$ sequence by $1+ah$ steps of size $h$. After realignment the sign factor changes by $\sigma$ and the differences in the harmonic weights are absolutely summable. Thus a subsequential limit in $\mathcal M$ satisfies the full symmetry $q'_{j+h}=\sigma q'_j$. The tested moduli are impossible. Hence $h\ge8$.

For any sharp $H$, equality in $L(H)\le q(H)\le I$ for every $q\in\mathcal M$ makes each $j$ in $J$ fixed with sign $-\operatorname{sgn}(c_j)$. This proves the gcd conclusion. Moreover none of $3,5,7$ can be fixed. By convexity one minimizing profile is strictly interior at all three, by averaging a profile interior at each. Taking $\eta$ to be the smallest of these margins gives the deficit inequality directly. This last argument gives no explicit lower estimate on $\eta$.
