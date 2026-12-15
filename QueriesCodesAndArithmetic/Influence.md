# Finding all influential coordinates in one batch and predicting a vote from noisy ballots

Lance Fortnow's *On the Complexity of Finding an Influential Variable* (10 November 2026) searches a tree of subsets by estimating their influences. Here a single pair of queries contributes a signed estimate to **every coordinate at once**. We give two applications.

* For degree $d$ and a promised influence of at least $\tau$, finding a coordinate with half that influence takes $O(d\tau^{-2}\log(n/\eta))$ nonadaptive coin queries with failure probability at most $\eta$. We also estimate the entire influence vector to additive accuracy with a logarithmic overhead in precision.
* For voting rules of **unrestricted degree**, the same experiment screens for influential voters after smoothing. When the screen passes, a near-optimal balanced rule can be predicted from independent noisy elections using a number of noisy election outcomes independent of the electorate size. The decoder sees only the winning labels of these elections. Calibration requires labeled examples, with no table of low-degree moments.

The voting argument uses the extra independent voting block from *Recovering near-optimal voting rules from noisy observations*. We give the argument in full, including the comparison with Gaussian space.

## 1. One random mask

Take $0<\eta<1/2$. Inputs have a product distribution on finite sets. For a scalar function $f$ in $[0,1]$ an oracle gives a coin of bias $f(x)$. For a probability vector $f(x)$ it gives one label with that distribution. Calls are conditionally independent, even at repeated points.

Expand in an orthonormal product basis containing the constant on each factor, grouping terms by the set $A$ of nonconstant factors. Write $w_A$ for the squared norm of that component, summed over output coordinates. Thus $\sum_A w_A\le1$. Write

$$
 F_i(r)=\sum_{A\ni i}r^{|A|-1}w_A,\qquad I_i(f)=F_i(1).
$$

Here $I_i$ is expected conditional variance upon varying coordinate $i$, summed over outputs. Write $T_r$ for the averaging operator which independently keeps each coordinate with probability $r$ and otherwise resamples it. Each basis product has eigenvalue $r^{|A|}$ by independence. In particular $I_i(T_s f)=s^2 F_i(s^2)$.

Generate an input $X$, independent retention indicators $B_i$ of mean $r\in(0,1)$, and the corresponding noisy copy $Y$. Query both inputs. Let $Z$ be the product of the coins or the indicator that the two labels agree. Conditioning on $B$ and using orthogonality gives

$$
 \mathbb E[Z\mid B]=\sum_A w_A\prod_{j\in A}B_j.
$$

Consequently
$$
 U_i=\frac{(B_i-r)Z}{r(1-r)},\qquad
 \mathbb E U_i=F_i(r),\qquad \mathbb E U_i^2\le\frac1{r(1-r)}.
 \tag{1}
$$

Centering cancels all terms missing $i$. This differs from keeping a group just because its aggregate influence is large.

For any vector of unbiased estimates with coordinate second moments at most $V$, independent repetitions give simultaneous additive error $\epsilon$ with probability at least $1-\eta$ using $O((1+V/\epsilon^2)\log(n/\eta))$ samples. Indeed use means of $\lceil 8V/\epsilon^2\rceil$ samples for $V>0$ and take coordinatewise medians of an odd number of groups. Each mean fails with probability at most $1/8$ by Chebyshev. The probability that half of $b$ groups fail is at most $2^b8^{-b/2}$ for a given coordinate. Union bound over coordinates.

**Theorem 1.** Suppose $w_A=0$ for $|A|>d$, with $d\ge1$. For $0<\tau<1$ the search bound in the introduction holds, and the same batch lists all $I_i\ge\tau$ without including any $I_i\le\tau/2$.

Indeed use $r=1-1/(4d)$. Then $\tfrac34 I_i\le F_i(r)\le I_i$ by Bernoulli's inequality. Estimate to $\tau/16$ by (1) and retain estimates above $5\tau/8$. No existence theorem for influential variables is needed. For fixed $d,\tau$ with $\tau\le1/4$, the logarithm in $n$ is necessary even for the scalar search task on uniform bits. With a uniformly hidden dictator, a deterministic strategy with $b$ queries has at most $2^b$ transcripts, so its success probability is at most $2^b/n$, also after randomizing the strategy.

**Theorem 2.** In the same setting, simultaneous additive error $0<\epsilon<1/2$ on all $I_i$ takes

$$
 O\left(\frac{d\min(d,\log(1/\epsilon))}{\epsilon^2}
           \log(n/\eta)\right)
$$

nonadaptive queries. These are oracle counts. Forming the input vectors and processing all coordinates can cost linear time in $n$ per pair.

**Proof.** Set $L=\min(d,\lceil\log_4(2/\epsilon)\rceil)$, $\ell=L/(4ed)$. Interpolate $H_i(p)=F_i(1-p)$ at the $L$ nodes

$$
 \theta_j=\pi(j+1/2)/(2L),\quad
 p_j=\ell\sin^2\theta_j,\qquad 0\le j<L .
$$

The interpolation weights at zero are $a_j=(-1)^j\cot(\theta_j)/L$. Indeed the nodes are the roots of $Q(p)=\cos(L\arccos(1-2p/\ell))$, a polynomial by the cosine recurrence. Evaluating $Q(0)/(-p_j Q'(p_j))$ gives these weights. When $L=d$ the interpolation is exact. Otherwise $|H_i^{(L)}|\le d^L$ throughout the interval since the weights $w_A$ have sum at most one. The error at zero is bounded by $d^L\ell^L/L!\le4^{-L}\le\epsilon/2$. This remainder follows by subtracting the interpolant and a multiple of the nodal product to obtain $L+1$ zeros and applying Rolle's theorem $L$ times.

Draw one node with probability $\pi_j$ proportional to $|a_j|/\sqrt{p_j(1-p_j)}$. Return $a_j U_i/\pi_j$ using (1) at $r=1-p_j$. Its expectation is the interpolant and its second moment is at most

$$
 \left(\sum_j\frac{|a_j|}{\sqrt{p_j(1-p_j)}}\right)^2
 \le \left(\frac{2}{L\sqrt\ell}\sum_j\frac1{\sin^2\theta_j}\right)^2
 =O(L^2/\ell)=O(dL),
$$

using $\sin\theta_j\ge(j+1/2)/L$. The median argument supplies the other $\epsilon/2$. All masks and query points can be drawn before any answer is read. $\square$

## 2. Prediction from noisy elections

Use uniform inputs on $[q]^n$, $q\ge2$. A rule $f$ is balanced if its mean is $b=(1/q,\ldots,1/q)$. Assume throughout the prediction theorem that the rule is balanced. Fix $0<\rho<1$ and write $S(f)=\langle f,T_\rho f\rangle$, integrating the Euclidean inner product. Let $M$ be the supremum of the same stability over balanced probability-vector rules on all finite-dimensional standard Gaussian spaces, replacing the noisy copy by $\rho X+\sqrt{1-\rho^2}Z$ for an independent standard normal vector $Z$. The argument does not need the identity of a Gaussian maximizer.

**Theorem 3.** For $0<e_0<1/4$ put $s=1-e_0^2$. There is a threshold
$$
 \tau=\exp(-C_{q,\rho} e_0^{-2}\log(1/e_0))
$$
with the following properties. With probability at least $1-\eta$ a single batch either identifies a voter with $I_i(T_s f)>\tau/2$, or supplies a decoder with the guarantee below. The screen costs $O(e_0^{-2}\tau^{-2}\log(n/\eta))$ calls. Calibration uses

$$
 N=O_q(e_0^{-1}\log(1/(e_0\eta)))
$$

independent training elections, each with one true label and

$$
 m=O_q(e_0^{-2}\log(1/e_0))
$$

labels from independently perturbed copies at retention $\rho s$. For a fresh uniform election $X$, feed the decoder only $m$ such noisy labels. Its probability of disagreement with an independent true label at $X$ is

$$
 O_{q,\rho}\left(e_0+\sqrt{(M-S(f))_+}\right).
 \tag{2}
$$

The risk averages over fresh elections, queries and decoder randomness. Calibration and prediction work without the screen under the promise $\max_i I_i(T_s f)\le\tau$. The dependence of the screen on precision is large. Neither phase assumes a bound on the original influences.

### A finite comparison estimate

We use that for any $0<u<1/4$, a balanced rule $v$ satisfies
$$
 S(v)\le M+O_{q,\rho}(u^2)
 \quad\text{if}\quad
 \max_i I_i(v)\le\exp(-C'_{q,\rho}u^{-2}\log(1/u)).
 \tag{3}
$$

Here is a replacement proof. Smooth at $r=1-u^2$ and truncate to degree $K=\lceil 3u^{-2}\log(1/u)\rceil$, obtaining $P$. The discarded norm is at most $r^{K+1}\le u^3$, and the smoothing loss in stability is at most $2u^2\sup_{l\ge1} l\rho^l$ by the basis expansion. Replace each block of $q-1$ nonconstant basis values by independent standard normals. The resulting $P_G$ has the same mean, norm and stability as $P$, since the polynomials are multilinear in blocks and the paired block covariances agree.

In any mixed ensemble, a scalar polynomial $R$ of this form through degree $K$ has $\|R\|_4^2\le C^K\|R\|_2^2$, $C=\max(4,\sqrt{3q})$. Indeed a centered linear form $\xi$ of variance $v_0$ on one block has fourth moment at most $\max(q,3)v_0^2$ by atom size or Gaussianity. Expanding and using $4|a\xi^3|\le2a^2\xi^2+2\xi^4$ gives $\mathbb E(a+\xi)^4\le(a^2+Cv_0)^2$. Condition on the other blocks, apply the $L^2$ triangle inequality to the square terms and induct on block count, since linear coefficients have degree at most $K-1$. Summing the square terms over output labels gives the same estimate for vector length.

Use squared distance to the simplex as test function, convolved with a Gaussian of scale $t=u^2$. Its original gradient is twice the projection residual and is 2-Lipschitz by the projection inequality. Smoothing changes values by at most $qt^2$ by Taylor expansion, and third directional derivatives in unit directions are $O_q(1/t)$ by differentiating the Gaussian kernel three times after subtracting an affine Taylor polynomial. In each block replacement, Taylor terms through order two cancel about the block-independent part by matching means and covariances. The dependent part has squared norm $I_i(P)$, so the preceding fourth moment estimate bounds the total error by
$$
 O_q(C^{3K/2}K\sqrt{\max_i I_i(v)}/t),
$$
using $\sum I_i(P)\le K$ and $I_i(P)\le I_i(v)$. This is at most $O_q(u^4)$ for sufficiently large $C'_{q,\rho}$. Before replacement the mean squared distance is at most $u^6$ by comparison to $T_r v$. Therefore projecting $P_G$ to the simplex costs $O_q(u^2)$ in $L^2$ and changes stability by $O_q(u^2)$ by contraction. Transfer a fixed fraction of each excess label's weight proportionally to deficient labels to restore balance. The expected $\ell^1$ change equals the mean discrepancy in $\ell^1$, hence is $O_q(u^2)$. Stability changes by at most twice this amount by boundedness and symmetry. This proves (3).

### A price vector and a disagreement bound

Use (1) to estimate $I_i(T_s f)$ to $\tau/8$ for every $i$, reporting a voter if any estimate exceeds $3\tau/4$. On the simultaneous success event, a passed screen gives $\max I_i(g)\le\tau$ for $g=T_s f$. We now work under this last inequality. Write $u=e_0$, $\delta=(M-S(f))_+$. As in (3), $M-S(g)\le\delta+O_\rho(u^2)$.

Given $X$, the $m$ labels have common distribution $P(X)=T_\rho g(X)$ by composition of retention operators. Let $W$ be their empirical frequency vector. For a price vector $z$ let
$$
 H_z(W)=\arg\max_{a\in\Delta_q}\big[(W-z)\cdot a-u^2\|a\|^2/2\big],
$$
where $\Delta_q$ is the probability simplex. This is Euclidean projection of $(W-z)/u^2$ to the simplex. There exists a $z$ with $\min_j z_j=0$, $\max_j z_j\le2q$ and $\mathbb E H_z=b$. Indeed minimize
$$
 b\cdot z+\mathbb E\max_{a\in\Delta_q}\big[(W-z)\cdot a-u^2\|a\|^2/2\big].
$$
The expression is translation invariant along constant vectors. With minimum price zero, testing a zero-priced label bounds it below by $\max_j z_j/q-u^2/2$, and its value at zero is at most one. Thus a global minimizer exists within the stated range. Uniqueness of the maximizing action gives gradient $b-\mathbb E H_z$ by bounding increments between the evaluations at the old and new maximizers and using continuity. The gradient vanishes.

Fix this $z$, put $H=H_z(W)$ and $h(X)=\mathbb E[H\mid X]$. As a function of the categorical law $P$, the last expectation is $O_q(m)$-Lipschitz. Couple each pair of draws to coincide on the common mass of the two distributions and union bound the chance of any change. Since influences are half the expected squared change upon resampling a coordinate,
$$
 I_i(h)\le O_q(m^2)I_i(P)\le O_q(m^2)\tau .
$$

Set $D=1-\mathbb E[g\cdot h]$, the disagreement for conditionally independent labels. We claim
$$
 a_0 D^2\le M-S(g)+\langle P,g-h\rangle+O_{q,\rho}(u^2),
 \qquad a_0=\frac{2\arcsin(\rho)}{4\pi(q-1)} .
 \tag{4}
$$

Indeed let $v=(g+h)/2$, $L=\operatorname{diag}(g+h)-gh^\top-hg^\top$, and augment with $q$ independent unbiased signs $Z_j$ on fresh voter blocks, allowing zero on ties. Specifically take the sign of a sum of independent scores $1,-1,0,\ldots,0$ for the $q$ symbols in each block. As block sizes tend to infinity, paired sign correlations tend to $c=2\arcsin(\rho)/\pi$ by the bivariate central limit theorem and the angle between the two halfplanes under rotationally symmetric Gaussian measure. Each fresh influence tends to zero since a change requires the sum within two of zero. Now $v+LZ/4$ is balanced and simplex valued, since $\mathbf1^\top L=0$ and $|(LZ)_i|\le 2(g_i+h_i)$. Original influences are bounded by $O_q((1+m^2)\tau)$ by bounded derivatives in $g,h$. Choose the constant in $\tau$ large enough that (3) applies for all sufficiently large blocks. Taking the limit gives
$$
 M+O_{q,\rho}(u^2)\ \ge\ S(v)+\frac{c}{16}\sum_{ij}S(L_{ij})
 \ \ge\ S(v)+\frac{c}{16}\|\mathbb E L\|_F^2
 \ \ge\ S(v)+a_0 D^2 .
$$
The second inequality retains only the constant components. The last uses $\operatorname{tr}\mathbb E L=2D$ and Cauchy–Schwarz against the orthogonal projection onto $\mathbf1^\perp$. Expanding $S(v)$ and dropping $S(g-h)/4\ge0$ gives (4).

Pointwise optimality of $H$ against $g(X)$ and equal means give $\mathbb E[W\cdot(g-H)]\le u^2/2$. By Hoeffding and a union bound, with $m=\lceil(2u^2)^{-1}\log(2q/u^2)\rceil$, we have $\|W-P\|_\infty\le u$ except with probability at most $u^2$. We use the following $\ell^1$ bound.
$$
 \mathbb E\|g-H\|_1\le2\mathbb E[1-g\cdot H]=2D ,
$$
since the minimum of two probabilities dominates their product. Hence
$$
 \langle P,g-h\rangle\le u^2/2+2uD+2u^2 .
$$
Substitute into (4) to obtain $D=O_{q,\rho}(u+\sqrt\delta)$.

Finally $1-\|g\|_2^2\le2D$ since $\|h\|_2^2\le1$. Also $\langle f,g\rangle\ge\|g\|_2^2$ by the nonnegative spectrum of $T_s$ in $[0,1]$. Coupling independent draws from $f,g,h$ given $X$ and using the union bound through the intermediate $g$ shows $1-\langle f,h\rangle\le3D$. This proves (2) for the ideal prices.

### Learning the prices

Use a grid in $[0,2q]^q$ with mesh at most $u^3/q$. A grid point near the ideal prices increases risk by at most $u$ by nonexpansiveness of the projection. For each grid point use the same $N$ independent training samples $(W,J)$, with $J$ drawn from $f(X)$ independently of the noisy labels conditional on $X$. Minimize the empirical average of $1-H_z(W)_J$, then sample the predicted label from $H_z$ on a fresh input.

For a bounded loss in $[0,1]$ of mean $R$ and empirical average $\widehat R$, with probability at least $1-2e^{-c_1 Nu}$ one has $R/2-u\le\widehat R\le2R+u$ for an absolute $c_1>0$. Indeed the chord bound on the exponential gives $\mathbb E\exp(t N\widehat R)\le\exp(NR(\exp(t)-1))$. Use Markov with $t=1$ and $t=-1$ respectively for the upper and lower tails. Union bound over a grid of size $(1+O_q(u^{-3}))^q$, then compare the empirical minimizer to the grid point near the ideal prices. Its risk is at most four times that point's risk plus $4u$. Splitting the failure budget equally between the screen and calibration proves the theorem. $\square$

The result concerns predicting a random vote from noisy evaluations. It does not identify the optimal Gaussian partition or decide whether plurality is optimal. The decoder's calibration uses labeled samples from the particular rule being predicted.

## Background

* Lance Fortnow, *On the Complexity of Finding an Influential Variable*, 10 November 2026, section on black-box access. The set-influence method goes back to Fischer, Kindler, Ron, Safra and Samorodnitsky, *Testing juntas* (2004) and Blais, *Testing juntas nearly optimally* (2009). For random subsets see [Blais, Canonne, Eden, Levi and Ron](https://arxiv.org/abs/1607.03938).
* *Recovering near-optimal voting rules from noisy observations*, sections 1–3, for the comparison, disagreement and price arguments. For the relation between discrete and Gaussian voting see [Isaksson and Mossel](https://arxiv.org/abs/0903.3362).
