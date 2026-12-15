# Recovering near-optimal voting rules from noisy observations

Consider [ProofAtlas 402](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), balanced positive-correlation Plurality Is Stablest. We give a quantitative reduction and a reconstruction theorem. Whether the maximum equals the plurality value remains open in general.

Write $q\ge3$, $0<\rho<1$. A rule $f$ takes values in the probability simplex with $q$ coordinates and satisfies $\mathbb E f=b=(1/q,\ldots,1/q)$. On the uniform space $[q]^n$ each input coordinate is retained with probability $\rho$ and otherwise independently resampled. In Gaussian space with standard normal measure the second input is $\rho X+\sqrt{1-\rho^2}Z$ with independent standard normal $Z$. In both cases $T_\rho$ takes conditional expectation of a function of the second input given the first. Put

$$
S(f)=\langle f,T_\rho f\rangle,\qquad D(f,h)=1-\mathbb E[f\cdot h].
$$

The brackets integrate the Euclidean inner product. Thus $D$ is disagreement under conditionally independent votes on the same input. It bounds $\mathbb E\|f-h\|_1/2$ and $\|f-h\|_2^2/2$, with the latter norm integrating squared Euclidean length.

Let $M$ be the supremum of $S$ over all balanced Gaussian rules in all finite dimensions. For a discrete coordinate $i$ use total influence on the output vector $I_i(f)=\sum_j\mathbb E\operatorname{Var}_{x_i}(f_j)$, at most $q$ times the per-label bound. The limiting discrete optimum as $\max_i I_i\to0$ is $M$.

**Results.**

1. In either setting, a rule of deficit $\delta=M-S(f)$ is recoverable from moments through degree $k$ by a balanced regularized linear optimization. In Gaussian space the output $h$ satisfies
$$
 D(f,h)\ \le\ C_{q,\rho}\left(\sqrt\delta+\rho^{2(k+1)/3}\right).
$$
On discrete sequences of vanishing influences at fixed $k$, replace $\delta$ by its positive part and add $o(1)$. The estimate holds simultaneously for every compatible near-optimal rule. The analogous noise sensitivity bound is $1-S_s(f)\le C_{q,\rho}(\sqrt{\delta_+}+\sqrt{1-s})$ for $0\le s\le1$, again up to $o(1)$ in the discrete case. Here $S_s$ uses correlation $s$.
2. For fixed $q$ and fixed rational $\rho$, the limiting optimum and its gap above plurality can each be enclosed to width $2^{-p}$ in $2^{O_{q,\rho}(p^q)}$ deterministic bit operations. A strictly positive gap therefore has a terminating certificate search. This gives no finite stopping guarantee at zero.

The method takes two ideas from Gaussian control, comparing decisions through their posteriors and compressing posteriors to polynomial observations. The finite observation question is whether a single decision works for all underlying rules with the same readings. An extra independent voting block supplies a quantitative answer by turning disagreement into a stability gain.

For background see [De, Mossel and Neeman](https://theoryofcomputing.org/articles/v015a006/) on computability, [Isaksson and Mossel](https://arxiv.org/abs/0903.3362) on the discrete correspondence and [Heilman and Tarter](https://arxiv.org/abs/2011.05583) on exact dimension reduction. We use the last theorem for the time bound. We give the comparison argument below to specify the finite influence error. No priority claim is intended.

## 1. Comparing the two voting problems

In either model the orthonormal product expansion splits into levels. For discrete inputs use any orthonormal basis with first member constant on each coordinate and count nonconstant factors. In Gaussian space use normalized probabilists' Hermites and total degree. Conditional expectation multiplies level $l$ by $\rho^l$, directly by independence in the first case and by conditioning the generating function $\exp(tx-t^2/2)$ in each Gaussian coordinate in the second. In particular $T_\rho$ is positive semidefinite and contractive.

Write $B=\sup_{l\ge1} l\rho^l$, $C=\max(4,\sqrt{3q})$. For any integer $K\ge1$, $0<r<1$, $t>0$, and discrete rule with $\max I_i\le\tau$, we have

$$
 S(f)\le M+2B(1-r)+(3+2\sqrt q)r^{K+1}
 +O_q\big(t+C^{3K/2}K\sqrt\tau/t^2\big).
 \tag{1}
$$

To prove this, smooth by $T_r$ and truncate at level $K$, obtaining $P$. The lost stability is at most $2B(1-r)+r^{2(K+1)}$. The mean is unchanged. Replace each block of $q-1$ nonconstant basis values by independent standard normals. Distinct blocks remain independent. The resulting polynomial $P_G$ has identical squared norm and stability, by multilinearity in blocks and matching covariances.

Here are details of the replacement estimate. In any mixed ensemble a scalar polynomial $R$ multilinear in blocks of degree at most $K$ satisfies $\|R\|_4^2\le C^K\|R\|_2^2$. Indeed a centered linear form $\xi$ on one block with variance $v$ has fourth moment at most $qv^2$ by the atom size or Gaussian fourth moment. Expansion and $4|a\xi^3|\le2a^2\xi^2+2\xi^4$ give $\mathbb E(a+\xi)^4\le(a^2+Cv)^2$. Apply conditionally, take the triangle inequality in $L^2$ for the squared terms and induct on blocks, since coefficients of the linear part have degree at most $K-1$. Summing over output coordinates gives the same norm estimate for Euclidean length.

Test with the squared distance to the simplex convolved with a Gaussian of standard deviation $t$ in each coordinate. Its gradient before convolution is twice the residual from Euclidean projection and is 2-Lipschitz by the projection inequality. Thus convolution changes the function by at most $qt^2$. Its third directional derivatives after convolution on unit vectors are bounded by $O_q(1/t)$ by differentiating the kernel and subtracting the affine Taylor terms. Replacing block $i$, Taylor terms through second order around the block-independent part cancel in expectation. The third moment of the length of the dependent part is bounded by $C^{3K/2}I_i(P)^{3/2}$ by the norm estimate and Parseval. Sum using $I_i(P)\le I_i(f)$ and $\sum I_i(P)\le K$. The expected squared distance for $P$ is at most $r^{2(K+1)}$ by comparison with $T_rf$. Thus the distance of $P_G$ from its pointwise projection in $L^2$ is at most
$$
 e=r^{K+1}+O_q\big(t+C^{3K/2}K\sqrt\tau/t^2\big)
$$
using $\sqrt{u/t}\le t+u/t^2$. Projecting $P_G$ loses at most $2e$ in stability by contraction. Its projected mean differs from $b$ by at most $\sqrt q\, e$ in $\ell^1$. Transfer each excess label's mass proportionally to deficit labels, using fixed fractions of that label's pointwise weight. This changes expected $\ell^1$ by the mean discrepancy and stability by at most twice that discrepancy because both rules are bounded. This proves (1).

Taking $K$ a sufficiently small constant times $\log(1/\tau)$, $1-r=(\log K)/K$, $t=1/K$ gives excess $O_{q,\rho}(\log K/K)$. Conversely approximate any Gaussian rule in $L^2$ by conditional expectations on finite box grids and simulate each normal coordinate by a normalized sum of independent centered, variance-one single-voter scores on its own block. The joint central limit theorem gives convergence of means and stability since box boundaries have Gaussian measure zero. An individual voter can affect the output only within $O(1/\sqrt m)$ of a grid boundary for block size $m$, an event of probability tending to zero. The same proportional correction restores exact balance with vanishing stability loss and preserves vanishing influences by bounded linearity. This proves the claimed limiting equality.

## 2. A quantitative alternative to posterior ties

Let $f,h$ be any two balanced rules on the same space. Write $m=(f+h)/2$, $L=\operatorname{diag}(f+h)-fh^\top-hf^\top$ pointwise, and $c=2\arcsin(\rho)/\pi$. Then

$$
 S(m)+aD(f,h)^2\le M,\qquad a=\frac{c}{4(q-1)}.
 \tag{2}
$$

In the discrete version assume that both rules have vanishing influences along a sequence and add $o(1)$ on the right.

Indeed augment the input by $q$ independent standard normal signs $z_i$ and form $g=m+Lz/4$. Its coordinates sum to one. Since $|(Lz)_i|\le2(f_i+h_i)$ it is nonnegative, and its conditional mean is $m$. The signs on paired inputs have correlation $c$ by the angle between the defining halfplanes. Consequently

$$
 S(g)=S(m)+\frac c{16}\sum_{ij}S(L_{ij})
 \ge S(m)+\frac c{16}\|\mathbb E L\|_F^2
 \ge S(m)+aD(f,h)^2.
$$

The first inequality retains only constants. The last uses $L\mathbf1=0$, $\operatorname{tr}\mathbb E L=2D(f,h)$ and Cauchy–Schwarz against the orthogonal projection onto $\mathbf1^\perp$. In the discrete case simulate each sign on a fresh block using the sign of the sum of scores $1,-1,0,\ldots,0$ with sign zero at ties. Symmetry gives exact zero mean, correlations tend to $c$ and individual influences vanish as in Section 1. On the original coordinates the formula for $g$ is uniformly Lipschitz in $f,h$, so the resampling identity for variance preserves vanishing influences. Apply (1).

In particular if $f$ is an exact Gaussian maximizer, then **every** balanced $h$ satisfies the coercive linear comparison

$$
 \langle T_\rho f,f-h\rangle
 \ge a D(f,h)^2+\tfrac14 S(f-h).
 \tag{3}
$$

For general $f$ subtract $\delta$ on the right, and in the discrete limit allow the same vanishing error. This follows simply by expanding $S(m)$. The extra coordinates are essential to this proof because the upper bound must hold for the augmented rule.

## 3. A common reconstruction from finitely many moments

Observe the coefficients of $f$ through degree $k$ in the product basis. Form $P=(T_\rho f)_{\le k}$ and set $\lambda=\rho^{4(k+1)/3}$. Choose the unique balanced simplex rule $h$ maximizing

$$
 \langle P,h\rangle-\tfrac{\lambda}{2}\|h\|_2^2.
$$

This is projection of $P/\lambda$ onto a closed convex set in $L^2$. More explicitly $h(x)$ is Euclidean projection of $(P(x)-u)/\lambda$ onto the simplex for a constant vector $u$ chosen to balance. To see existence minimize

$$
 b\cdot u+\mathbb E\max_{w\in\Delta_q}
 \left[(P-u)\cdot w-\lambda\|w\|^2/2\right]
$$

on $\min_i u_i=0$. This is coercive there by testing a coordinate with zero price. Adding a common constant leaves the expression unchanged. Its gradient exists by uniqueness of the pointwise maximizer and dominated convergence of difference quotients, and is $b-\mathbb E h$. Hence it vanishes at the minimum. This formula also gives $I_i(h)\le\lambda^{-2}I_i(P)\le\lambda^{-2}I_i(f)$ for discrete inputs by nonexpansiveness and resampling. Thus at fixed $k$ we may use (3).

Optimality of $h$ gives $\langle P,f-h\rangle\le\lambda/2$. The tail has norm at most $\rho^{k+1}$, so for $D=D(f,h)$,

$$
 aD^2\le\delta_++\lambda/2+\sqrt{2D}\,\rho^{k+1}.
$$

Again add $o(1)$ on discrete sequences. If the final term is at least $aD^2/2$ then $D\le (2\sqrt2/a)^{2/3}\rho^{2(k+1)/3}$ for $D>0$. Otherwise use $D\le\sqrt{(2\delta_++\lambda)/a}$, with the discrete error understood. Only logarithmic degree in the desired reciprocal disagreement is needed at optimum. In Gaussian space if the observed score polynomial has additional $L^2$ error $\zeta$, the same calculation replaces $\rho^{k+1}$ in the tail term by $\rho^{k+1}+\zeta$. Thus each cell of a finite net of moment readings supplies a common reconstruction for all near-maximizers in that cell. No uniqueness or alignment of competing maximizers was used.

Taking $h=T_s f$ instead, influences can only decrease and

$$
 \langle T_\rho f,f-h\rangle
 =\sum_{l\ge1}\rho^l(1-s^l)\|f_l\|_2^2\le B(1-s).
$$

This proves the noise bound with $D=1-S_s(f)$. In particular every Gaussian maximizer has a level tail $\sum_{l\ge k}\|f_l\|_2^2\le \sqrt{B/(ak)}/(1-e^{-1})$ by taking $s=1-1/k$, $k\ge1$. Selection of an especially regular maximizer is unnecessary.

**A lower example for the deficit exponent.** Take any Gaussian maximizer $F$ in dimension $q-1$, whose existence follows from the dimension theorem cited above and the compactness argument below. It is a genuine partition by (2) with $h=f=F$. For $0<s<1$ form the soft vote $f=T_s F$. Its deficit is at most $B(1-s^2)$ by the level expansion. But every rule $h$, including ones using more variables, satisfies
$$
 D(f,h)\ge\mathbb E(1-\max_i f_i)
 \ge(1-\|f\|_2^2)/2=(1-S_{s^2}(F))/2.
$$
The middle bound uses $1-\sum f_i^2\le1-(\max_i f_i)^2$. To lower-bound noise sensitivity rotate between two independent normal inputs along the quarter circle in $m$ equal steps. The ends disagree with probability $1-1/q$. The union bound therefore gives
$$
 1-S_{\cos(\pi/(2m))}(F)\ge(1-1/q)/m.
$$
Choose $s^2=\cos(\pi/(2m))$, $m\ge2$. The deficit is $O(m^{-2})$ while disagreement is $\Omega(1/m)$, even with complete information. Thus the square root is necessary for the stated disagreement criterion.

## 4. Computing the limiting optimum

In any fixed finite dimension the feasible set is weakly compact in $L^2$ and $T_\rho$ compact by its level expansion. Thus the objective attains a maximum. It is strictly convex since every eigenvalue is positive. A maximizing rule must be a genuine partition. Indeed if two labels have weights bounded below by some positive number on a positive-measure set, split that set equally and transfer a small amount between those labels in opposite directions on its halves. This gives two distinct balanced rules with the original as midpoint. By the dimension theorem of Heilman and Tarter, the maximum for partitions is constant in dimensions at least $d=q-1$. Ignoring coordinates in larger dimensions covers smaller ones. Thus $M$ is attained in dimension $d$.

Take now fixed rational $\rho$ and $\epsilon=2^{-p}$ with $p\ge1$. We detail the algorithm to make its precision dependence explicit. Put $\eta=\epsilon/100$ and choose $K=O_\rho(p)$ with $\rho^{K+1}\le\eta$. The maximum truncated stability differs from $M$ by at most $\eta$. Write $H_\alpha$ for normalized Hermites on $\mathbb R^d$. The vector of coefficients

$$
 v_{j,\alpha}(f)=\rho^{|\alpha|/2}\mathbb E[f_j H_\alpha],\qquad
 |\alpha|\le K
$$

has length at most one and squared length equal to the truncated objective. Its dimension $N=q\binom{K+d}{d}$ is $O_q((1+K)^d)$. To compute the maximum length, enumerate an $\eta$-net of the unit ball by rounding coordinates toward zero to multiples of $\eta/N$, retaining points in the ball. For each such $u$ evaluate the support value

$$
 \max_f u\cdot v(f)
 =\min_{\min_j z_j=0}
 \left\{b\cdot z+\mathbb E\max_j(P_j-z_j)\right\},
 \qquad P_j=\sum_{|\alpha|\le K}u_{j,\alpha}\rho^{|\alpha|/2}H_\alpha .
$$

For the equality, apply the regularized argument of Section 3 and let the penalty tend to zero, since both extrema change by at most half the penalty parameter. The unregularized minimum is attained. Indeed $\|P\|_2\le1$ so the value at zero is at most one. Testing a label priced zero gives a lower bound $\max z_j/q-1$. Restrict to $[0,2q]^q$ and mesh with maximum coordinate error $\eta$, retaining zero minima. The objective has Lipschitz constant two in the sup norm of prices. The maximum over the $u$-net of these minima estimates the optimal length within $3\eta$ before integration errors.

For completeness the following direct quadrature suffices to absolute error $\eta$ per expectation. Discard the complement of $[-R,R]^d$ for integer $R=O_q(\sqrt p+1)$ large enough that $(1+2q)\sqrt{2d\exp(-R^2/2)}\le\eta/3$, by Cauchy–Schwarz. On the box,
$$
 |H_\alpha(x)|\le\exp(R\sqrt{dK}+K/2)
$$
by the univariate generating function and Cauchy's estimate on radii $\sqrt{\alpha_i}$ for positive indices, using $\sqrt{j!}\le j^{j/2}$. The derivative identity $\partial_i H_\alpha=\sqrt{\alpha_i}H_{\alpha-e_i}$ for positive indices gives polynomial factors only. With the Gaussian density included, a Lipschitz bound on the integrand is
$$
 L=(1+R\sqrt d+\sqrt{dK})(2q+\sqrt{N}\exp(R\sqrt{dK}+K/2)).
$$
The maximum operation preserves the common Lipschitz bound. A cubical midpoint mesh of side at most $\eta/[3(2R)^d\sqrt d\, L]$ gives error at most $\eta/3$. Upper dyadic bounds for $L$ with $O_{q,\rho}(p)$ bits suffice. Evaluate the integrand at each midpoint to error $\eta/[3(2R)^d]$. This costs polynomially many bit operations per point. For example evaluate unnormalized Hermites exactly by the integer recurrence at dyadic arguments, approximate square roots by bisection, and evaluate the exponential by Taylor series with argument $O_{q,\rho}(p)$ and a polynomial number of terms. The Gaussian normalization can use the arctangent series in Machin's formula. Intermediate rational bit lengths and required guard bits are polynomial since the degrees are $O_{q,\rho}(p)$ and all arguments have polynomial bit length.

Clamp the estimated length to $[0,1]$ and square it. Including truncation, the absolute error is at most $9\eta$. The number of directions is at most $(1+2N/\eta)^N$, and per direction the price grid and quadrature cost $2^{O_{q,\rho}(p)}$. This proves the claimed time bound.

For the plurality benchmark take $q$ independent pairs of correlated standard normals and compare the two winning indices. This gives the limiting stability by the multivariate central limit theorem on vote counts, since projecting away the common mean leaves the winner unchanged and Gaussian ties are null. Equivalently see [Isaksson and Mossel, Lemma 7.3](https://arxiv.org/abs/0903.3362). Its probability can be integrated to error $\eta$ in $2^{O_{q,\rho}(p)}$ time. Use the correlated density in $2q$ dimensions, truncate by the union bound at radius $O_q(\sqrt p+1)$ in each coordinate, and use the preceding midpoint method on cells away from winner ties. Cells meeting a tie have total probability $O_q(h)$ for side $h$, since some pairwise difference of variance two has magnitude at most $2h$. Omit them, choosing a sufficiently fine dyadic mesh. The density and its gradient are bounded by fixed constants for fixed $q,\rho$.

Subtracting the two estimates leaves room to round endpoints outwards at the stated precision. The resulting bound concerns the optimum over all limiting low-influence sequences, including rules of unbounded input dimension. A small certified interval around zero alone cannot establish the conjecture.
