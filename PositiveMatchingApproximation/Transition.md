# The critical window for monotone approximation of the permanent

Let $P(x)=\operatorname{per}(x)/n!$. Circuits have binary addition and multiplication, arbitrary nonnegative constants and entry inputs. Size includes inputs. Deterministic guarantees are simultaneous. For fixed $A>0$ put
$$
h=A/\sqrt n,\quad X=A^2/2,\quad
M(X)=\min_{0\le q\le1}\frac{e^{Xq}+e^{X(1-q^2)}}2.
$$

**Theorem.** For any fixed $K>1$, let $A_K$ be the unique positive solution of $M(A_K^2/2)=K^2$. For sufficiently large $n$ the following hold.

* If $A\le A_K$, a polynomial-size monotone circuit achieves factor $K$ on the entire box $[e^{-h},e^h]^{n\times n}$. This includes equality.
* If $A>A_K$, the minimum size is $\exp(\Theta(\sqrt n))$. The lower bound already holds on the center and matrices $x_{ij}=\exp(hs_it_j)$ for signs $s_i,t_j$. They have ordinary and nonnegative rank at most two. Ordinary rank one permits exact computation by a diagonal product.

In particular $A_2\approx2.12416825087539$. The limiting optimal factor among sequences of size $\exp(o(\sqrt n))$ is $\sqrt{M(X)}$, attained asymptotically with polynomial size. The same limiting value holds for the restricted tests. See the [lower bound and optimization](ThresholdLower.md) and the [sampling bound](Dense.md). Below we prove the upper bound, including a finite-size improvement at equality. All constructions are nonuniform.

## The estimator

Write $x_{ij}=e^{hz_{ij}}$, $|z_{ij}|\le1$. Split $z_{ij}=\mu+r_i+c_j+w_{ij}$ into its grand mean, centered row and column means and doubly centered remainder. Write $R,C,W$ for the respective mean squares of $r,c,w$. Thus $R+C+W+\mu^2\le1$.

Choose a minimizing $q$, taking zero instead of one in an endpoint tie. Round $qn$ to the nearest integer $m$ and put $p=m/n$. When $q=0$ omit all inside terms. Choose a uniform $m$-subset $Y$ of the rows.

1. For each row outside $Y$ choose a uniform column independently.
2. Choose a uniform $m$-subset of the columns. For each chosen column pick an independent uniform row in $Y$.

Take the product of the selected entries and compute its expectation conditional on $Y$. The first part is a product of row averages. The second is the degree-$m$ elementary symmetric polynomial of the column averages over $Y$, divided by $\binom nm$. The recurrence adding one variable at a time is monotone. Average this construction with its transpose. We will modify step 1 slightly and use polynomially many choices of $Y$.

Each conditional experiment has mean log product $hn\mu$, exactly as for a uniform permutation. The purpose of $Y$ is to balance two errors. Row fluctuations contribute coefficient $p$ and column fluctuations contribute $1-p^2$ in the variance excess. Transposition exchanges them.

## Uniform expansion through third order

For the sum $S$ of selected $z$ entries, under a uniform permutation or in the unmodified experiment conditional on $Y$, we have
$$
\log\mathbb E e^{hS}=hn\mu+\tfrac12 h^2\operatorname{Var}S+
\tfrac16 h^3\kappa_3(S)+O_A(n^{-1}), \tag{1}
$$
where $\kappa_3$ denotes the third central moment. Variance and third cumulant are $O(n)$. In particular for any bounded array scaled by $1/\sqrt n$ the log moment of the permutation sum is its mean plus half its variance up to $O(n^{-1/2})$.

Here is a justification following the zero-free method of [Barvinok](https://arxiv.org/abs/1601.07518). Replace $h$ by complex $u$ with $|u|\le0.05$. The inside expectation is a normalized permanent with $m$ identical rows of column averages of $e^{uz}$ over $Y$ and remaining rows all ones. Every entry lies within $0.06$ of one. Any such square matrix has nonzero permanent, and changing one row or column within the disks changes its argument by at most $0.3$ radians. Induct on dimension, starting with size one. Cofactor permanents in a row expansion have pairwise angular distance at most $0.3$ by induction after reordering columns. Their sum has modulus at least $\cos(0.3)$ times the sum of moduli by projection onto any one direction. Each allowed expansion lies within relative radius $0.06/\cos(0.3)$ of that sum, giving angular separation less than $0.3$. The column argument is identical. Outside averages are individually nonzero too.

The analytic log vanishing at zero has real part at most $0.05n$. On a circle of radius $0.04$ the nonnegative difference from this bound has average $0.05n$. Bounding its Fourier coefficients by that average gives absolute Taylor coefficients of order $j\ge1$ at most $0.1n(0.04)^{-j}$. The tail from degree four is $O_A(nh^4)$, proving (1).

## Variance and third moments

Let $S_*$ denote the uniform permutation sum. Direct expansion gives
$$
\operatorname{Var}S_*=\frac{\sum_{ij}w_{ij}^2}{n-1},\qquad
\kappa_3(S_*)=\frac{n\sum_{ij}w_{ij}^3}{(n-1)(n-2)}. \tag{2}
$$
Indeed after centering only $w$ remains. Summing products of two entries in distinct rows and distinct columns gives $\sum w^2$ by zero margins. For the cube the sums with all indices equal, a specified pair equal, and all rows and columns distinct are respectively $\sum w^3,\sum w^3,4\sum w^3$ before division by the appropriate falling factorial. For the last identity fix the first two entries, sum the third over the remaining submatrix, and use the sum of the four entries at the intersections of the removed rows and columns. Each of the four terms contributes $\sum w^3$ by zero margins.

For the inside part let $u_j,v_j,d_j$ denote the mean, variance and third central moment of column $j$ over $Y$. Write angle brackets for column averages, with covariance and variance also using uniform columns. Dividing by $n$, the inside variance and third cumulant are respectively
$$
p\langle v\rangle+p(1-p)\frac n{n-1}\operatorname{Var}(u),
$$
$$
p\langle d\rangle+
3p(1-p)\frac n{n-1}\operatorname{Cov}(u,v)
+p(1-p)(1-2p)\frac{n^2}{(n-1)(n-2)}
\langle(u-\langle u\rangle)^3\rangle. \tag{3}
$$
Condition on the sampled columns. The conditional cumulants add across independent draws. Expanding the centered cube gives the mean conditional third moment, three times the covariance of conditional mean and variance, and the third moment of the conditional mean. The subset indicators have joint means $(m)_j/(n)_j$ for $j=1,2,3$ distinct indices, with falling factorials. Substitution yields (3). Outside contributions are the sums of the individual row variances and third moments divided by $n$.

Set $L_Y=(\operatorname{Var}S-\operatorname{Var}S_*)/n$ and $B_Y=(\kappa_3(S)-\kappa_3(S_*))/n$. Uniformly,
$$
L_Y=pR+(1-p^2)C+E_Y,\qquad
|\mathbb E E_Y|+\mathbb E E_Y^2=O(1/n). \tag{4}
$$
The outside term is $n^{-1}\sum_{i\notin Y}\operatorname{Var}_j z_{ij}$, with mean $(1-p)(C+W)$. In the inside expression replace $u_j$ and the raw second column moment over $Y$ by their full-column analogues. This gives $p(R+W)+p(1-p)C+O(1/n)$. Each sample mean of bounded numbers is unbiased with mean square error $O(1/n)$ by the two-index inclusion formula. Products of a bounded number of such means have bias $O(1/n)$ and mean square error $O(1/n)$ by expansion, also after averaging by Jensen. Equation (2) subtracts $W+O(1/n)$.

We need two bounds on the cubic difference, where $T=R+C$ and $U=1-\max(R,C)$.
$$
\mathbb E |B_Y|\le O(\sqrt T+n^{-1/2}),\qquad
\mathbb E |B_Y|\le O(\sqrt U+n^{-1/2}). \tag{5}
$$
All normalized cubic expressions above are Lipschitz in the mean absolute entry difference on bounded arrays with fixed positive $q$ (or with the inside absent). This follows by expanding into averages of products, using $n/m=O(1)$ when needed. For the first estimate subtract the grand mean, which has no effect, then replace the array by $w$, at cost $O(\sqrt T)$. On $w$ the outside third moments are raw cubes. The inside column means have expected absolute value $O(n^{-1/2})$ on average. Thus all terms involving them in (3) cost $O(n^{-1/2})$, and the remaining raw cubes together give the full average cube as in (2) up to $O(1/n)$.

For the second estimate suppose $R\ge C$. Replace the array by its raw row means at cost $O(\sqrt U)$ by orthogonality. Their third central moment is $O(\sqrt U)$ since for these numbers $a_i\in[-1,1]$ we have $|\bar a|\le\sqrt U$ and $\mathbb E_i|a_i^3-a_i|\le U$. The outside terms vanish and the inside term uses their sampled third central moment, with expected absolute error $O(n^{-1/2})$ by the sample mean estimates. If $C>R$ use the raw column means instead. Outside terms use their full third moment and (3) retains only its last term. This proves (5).

## A correction at the boundary

Put $b=\lceil\log n\rceil$. Uniformly permute the outside rows, split them into successive groups of size $b$ with a possible shorter last group, and choose columns **without replacement within each group**, independently between groups. Fix $Y$ and the grouping for now. The expected product on a group is an injection sum divided by the falling factorial. A monotone circuit scans columns, keeping for each subset of group rows the sum of products of injections of those rows into the columns scanned. The next column is either unused or assigned to one of the subset's rows, so the cost per group is $O(nb2^b)$.

Let $D$ sum $\operatorname{Cov}_j(z_{ij},z_{i'j})$ over ordered pairs of different rows in a common group. The correction to the conditional log expectation in (1) is
$$
-\frac{X D}{n(n-1)}+o(1/n). \tag{6}
$$
Indeed the means are unchanged, while the covariance under two distinct column draws is minus the ordinary covariance divided by $n-1$. For a group the two laws differ in total variation by at most $b^2/n$, by conditioning independent draws on no collisions. Throughout $0\le u\le h$ this remains $O(b^2/n)$ under exponential tilting since $hb=o(1)$. The third derivatives of the log moments are tilted third central moments of variables bounded by $b$, differing by $O(b^5/n)$ by expanding in raw moments. Taylor's theorem over at most $n$ groups leaves $O(h^3 b^5)=o(1/n)$.

Average over the choices of $Y$ and groups. Every ordered distinct pair has the same inclusion probability. The average covariance over such pairs is $(n^2 C-n(C+W))/(n(n-1))$, by summing over all pairs then subtracting the diagonal. There are $(n-m)(b-1)+O(b^2)$ ordered pairs in groups. Consequently
$$
\mathbb E D=(1-p)n(b-1)C+O(b^2).
$$

All estimates used here persist with a distribution on only $O(n^2)$ choices of $Y$ and groups. Preserve exactly the means of the membership indicators, their pair products and the indicators of pairs belonging to a common outside group. The original vector of means is in the convex hull of the finitely many choice vectors, so Carathéodory's theorem suffices. The estimates in (4) and (5) used only the sample mean and its second moment, even for products of several bounded sample means. The calculation of $\mathbb E D$ uses just the remaining indicators. The distribution is independent of the input, and the nonnegative weights are allowed circuit constants.

Let $H(z)$ be the ratio of this averaged circuit output to $P(x)$ before symmetrizing. Write $a=qR+(1-q^2)C$ and $d=X(1-q)>0$. Equations (1) and (4)–(6) give
$$
H(z)=e^{Xa}\left(1-\frac{d(b-1)}n C\right)
+O\left(\frac1n+\frac{\min(\sqrt T,\sqrt U)}{\sqrt n}\right). \tag{7}
$$
To check the averaging, after subtracting $Xa$ the log ratio has mean $-d(b-1)C/n$ up to the stated error. Rounding $p$ costs $O(1/n)$. Its second moment is $O(1/n)$ by (4), boundedness of $B_Y$, and $|D|\le O(nb)$. The log ratio is uniformly bounded, so exponentiating adds only $O(1/n)$ to the mean error.

## Closing the two inequalities

Let $H_s$ be the mean of $H(z)$ and $H(z^\top)$. Its leading term is
$$
G(R,C)=\tfrac12(e^{X(qR+(1-q^2)C)}+e^{X(qC+(1-q^2)R)}).
$$
On $R,C\ge0$, $R+C\le1$, there are positive constants $c_1,c_2$ with
$$
1+c_1 T\le G(R,C)\le M(X)-c_2 U.
$$
The lower bound follows by linearization. For the upper bound $q\ne1-q^2$, since equality would give an interior point with nonzero derivative in the minimization defining $M$. On the segment $R+C=1$ the two endpoint values are $M(X)$ and the second derivative along the segment has a strictly positive minimum. The deficit there is thus at least a constant times $RC$. Interpolate radially with the origin by convexity to get a deficit at least a constant times $(1-T)+\min(R,C)=U$.

The subtracted correction in (7) after symmetrizing lies between $d(b-1)T/(2n)$ and $e^X d(b-1)T/(2n)$. At the lower end absorb the upper estimate into $c_1T/2$ and complete the square against the $O(\sqrt{T/n})$ error. This gives $H_s\ge1-C_0/n$. At the upper end absorb $O(\sqrt{U/n})$ into $c_2 U/2+O(1/n)$. Since $T+U\ge1$ this gives
$$
H_s\le M(X)-d(b-1)/(2n)+O(1/n)
$$
for large $n$. Here all constants are independent of $n$. Since $b\to\infty$, the ratio of the supremum to the infimum is strictly below $M(X)$ for sufficiently large $n$. Scaling the output by the reciprocal geometric mean of these extrema gives the asserted factor. Multiply by $n!$ for the unnormalized permanent. $\square$

The same proof even allows $A=A_K+\gamma_K\log(n)/n$ for a sufficiently small positive constant $\gamma_K$. Keep the optimizer at $A_K$ fixed. In (7) changing $X$ by $O(\gamma_K\log(n)/n)$ changes the leading term by $O(\gamma_K T\log(n)/n)$, while all error constants stay bounded on a compact neighborhood. The correction still dominates for small enough $\gamma_K$. This does not locate the full finite-size transition window.
