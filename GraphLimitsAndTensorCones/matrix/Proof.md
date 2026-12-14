# Exact hardness of entrywise approximation at corank one

## Theorem

For each fixed rational $p>4$, the following problem is complete for $\exists\mathbb R$ under deterministic polynomial many-one reductions. Given a rational $m$ by $n$ matrix $A$, is there a real matrix of rank at most $n-1$ within **strict** entrywise $\ell_p$ distance one of $A$? We may require $m\ge n$ by zero padding.

This gives a range of exponents for [Schaefer, Cardinal and Miltzow, A-Open8](https://arxiv.org/pdf/2407.18006#page=85). The corank-one formula has been used for approximation hardness, see [A PTAS for low-rank approximation](https://arxiv.org/abs/1807.06101). Here we use a perturbation in which an arbitrary quartic appears in the first term capable of deciding a strict comparison. An inverse-polynomial error estimate would not suffice. The proof concerns variable rank, and leaves the other exponents outside this theorem.

Put $q=p/(p-1)$ and $a=1/(p-1)$. The distance is
$$
                    \min_{x\ne0} \|Ax\|_p/\|x\|_q .
$$
Indeed for a prescribed null vector $x$ use Hölder on each changed row. The lower bound is attained by subtracting from each row its pairing with $x$ times the same dual norming vector scaled to pair to one with $x$. Membership in $\exists\mathbb R$ follows immediately since fixed rational powers of nonnegative quantities have polynomial graphs with a nonnegative output variable.

Our source is the [strict quartic sign test](Sources.md). Given a rational homogeneous quartic $F$ in $n-1$ variables we ask whether $F$ is negative somewhere. Add dummy variables so $n\ge2$ is a perfect $b$th power for $p=c/b$ in lowest terms. This preserves strict negativity. Write $x=t\mathbf1+z$ with $t$ its coordinate mean, and $\mu_j=n^{-1}\sum z_i^j$. The first $n-1$ coordinates of $z$ vary freely. Set
$$
 R(t,z)=\left(n^{-1}\sum_i|t+z_i|^q\right)^{p-1}.
$$
We construct a polynomial list of rational linear forms $L$ in $z$ with rational probability weights, and rational $\lambda,K>0$, for which
$$
 P(t,z)=\mathbb E|t+L(z)|^p+K\sum_i |z_i|^p
$$
has the following properties:

* $P(t,z)\ge R(t,z)$ everywhere if $F\ge0$.
* If $F(z_1,\ldots,z_{n-1})<0$, then $P(1,sz)<R(1,sz)$ for sufficiently small $s>0$.

Since $n^{p-1}R=\|x\|_q^p$, it suffices to implement $n^{p-1}P$ as $\|Ax\|_p^p$. Every positive rational multiplier $u/v$ is a sum of polynomially many rational $p$th powers. Expand $uv^{c-1}$ in base $2^c$. Each digit at position $j$ gives that many copies of $(2^j/v)^b$ as row scales. All dimensions and bit costs are polynomial for fixed $p$.

## 1. Matching the Taylor coefficients

At $t=1$ the constant and linear terms of $R$ are one and zero. Divide its degree-$j$ homogeneous Taylor term by $\binom pj a^j$ for $2\le j\le5$. The resulting polynomials are
$$
 \mu_2,\quad -\mu_3,\quad D\mu_4+3E\mu_2^2,\quad U\mu_5+V\mu_2\mu_3,
 \qquad D=\frac{2p-3}{p-3},\quad E=\frac{p}{p-3}.
$$
Here $U=(p-1)\binom q5/(\binom p5 a^5)$ and
$V=(p-1)(p-2)\binom q2\binom q3/(\binom p5 a^5)$.
These follow directly by expanding $(1+\sum_{j=2}^5\binom qj\mu_j+\cdots)^{p-1}$.

We first realize these four polynomials as moments of a mean-zero random linear form $Y$. The components below are subprobability measures added together, with remaining probability at the zero form. All choices of coordinate indices are uniformly distributed, independently with replacement.

**Fifth mixed term.** Give $B(z_i+z_j)$ mass $w=|V|/(20|B|^5)$ for a large fixed integer $B$ of the sign of $V$. If $V=0$ omit this component. Its fifth moment is $wB^5(2\mu_5+20\mu_2\mu_3)$, as required for the mixed term. Its second, third and fourth moments are $2wB^2\mu_2,2wB^3\mu_3,wB^4(2\mu_4+6\mu_2^2)$, respectively. All its lower contributions tend to zero as $|B|$ increases.

**Single-coordinate component.** Use $A z_i$ with a fixed rational atomic measure on scalars $A$ of mass $3/5$. Prescribe its scalar moments of orders two through five to be
$$
 u=3/4,\qquad v=-1-2wB^3,\qquad h=D-2wB^4,\qquad U-2wB^5.
$$
The first moment can be $uv/h$, since the mean of $z_i$ is zero anyway. The Hankel matrix of orders zero through four is positive definite. Taking its Schur complement at $h$ gives diagonal entries $3/5-u^2/h$ and $u-v^2/h$, positive since $D>2$ and $|B|$ is large.

For completeness such rational atoms and weights exist. For any positive definite moment matrix through degree four and any fifth moment, on polynomials of degree at most two the pairing $(f,g)\mapsto\mathcal L(Xfg)$ defines a self-adjoint operator in the moment inner product. Its first two powers on the constant one give $X,X^2$. The spectral measure at one therefore represents moments through five, including the last by pairing $X^2$ against its image. This works in an open neighborhood of the given moment list. Enclose the list strictly inside a simplex of such nearby lists. Represent its vertices by these finite measures, then approximate their weights and nodes by rationals. The simplex still contains the target strictly and its barycentric coefficients are rational by linear algebra. For fixed $p$ this is a constant computation, also achievable by enumerating rational lists.

**Isotropic component.** The remaining moments are zero at odd orders, $u_0\mu_2$ and $3h_0\mu_2^2$, where $u_0=1-u-2wB^2$ and $h_0=E-2wB^4$. Both are positive. We use a rational random form $G$ with second moment $\mu_2$, fourth moment $3\mu_2^2$, up to a scale as specified next. Specifically let $G=\sum \xi_i z_i$ with eight-wise independent coordinates having probabilities $1/12$ each at $\pm2$, $1/6$ each at $\pm1$ and $1/2$ at zero. Thus its moments are $n\mu_2$ and $3n^2\mu_2^2$. Symmetrize by a common random sign.

Generate the coordinates by the two independent degree-seven random polynomial evaluations over binary and ternary extension fields of sizes at least $n$, allowing at least two binary digits and one ternary digit. Each of eight distinct evaluation points gives independent uniform outputs by Vandermonde interpolation. Take two binary digits and one ternary digit per coordinate to sample from twelve equiprobable outcomes. Field sizes are $O(n)$ and enumeration takes polynomial time. Irreducible polynomials in the fixed characteristics can be found by trial division in polynomial time.

Mix two positive rational scales of $G$ with squared scales straddling $h_0/(nu_0)$ closely. Solve the two linear equations for their masses to give second and fourth moments as requested. Equivalently allocate a total $u_0/n$ of mass times squared scale, with weighted mean squared scale $h_0/(nu_0)$. The masses are positive and sum arbitrarily close to $u_0^2/h_0$, below $1/5$ for large $|B|$. A fixed small relative bracketing precision suffices, with polynomial bit size. Thus there is room for the other components and the zero atom.

An essential feature is that the coefficient vectors of the positive-mass atoms at one such scale admit arbitrary signed perturbations of the constant, quadratic and quartic moments. The evaluation matrix of all monomials of degrees $0,2,4$ in those vectors has full row rank. Indeed the mean square of a polynomial in these monomials equals that under independent coordinates by eight-wise independence. A polynomial of individual degrees at most four vanishing on the whole five-point grid in each variable is zero by successive interpolation. Scaling is invertible. Multinomial coefficients only rescale rows when converting evaluations into moments of linear forms. Use antipodal pairs to keep all odd moments zero. This argument even works in the ambient $n$ variables before restriction to $\sum z_i=0$.

## 2. Inserting the quartic without introducing spurious strict inequalities

Set $L=aY$. Use the preceding full row rank assertion on the scaled coefficient vectors for $L$. With a small positive dyadic $\lambda$, change the degree-four Taylor term of $\mathbb E|1+L|^p$ by $\lambda F$ while leaving all other terms through degree five fixed. This requires changing the fourth moment by $\lambda F/\binom p4$ and preserving mass and second moment. When $p>6$ make the following additional insertion at the same time. For each $i$ put total weight $\lambda/M^4$ equally at $\pm M z_i$ for a large integer $M\ge1$, subtracting their moments through degree five in the same linear solve. Their combined contributions in degrees zero, two and four have coefficient sum at most $3n\lambda$, independently of $M$.

To make this quantitative fix an invertible minor for the solve. Its inverse entries have polynomial bit size by the determinant bound. If $J$ bounds their absolute values, $w_*$ is the least positive adjustable pair mass and $C$ bounds the absolute coefficient sum of $F/\binom p4$, choose
$$
               0<\lambda<\frac{w_*}{2(1+J)(1+C+3n)}.
$$
Then every adjusted weight stays positive. All computations use rationals. The selection of $\lambda$ precedes the choice of $M$.

On writing $\rho=\max_i|z_i|$, for $\rho\le1/2$ the remainder of $R(1,z)$ through degree five is bounded by $C_p\rho^6$. Indeed along the segment $sz$ each of the first six derivatives of the inner mean is bounded by a constant times the appropriate power of $\rho$, and the mean is bounded away from zero. The chain rule gives the bound with a fixed integer $C_p$ chosen large enough.

When $4<p\le6$ there are no added large atoms. Take $\rho_0\le1/2$ small enough that every $|L(z)|\le1/2$ there, for example $\rho_0=1/(2+2H)$ with $H$ the maximum coefficient one-norm of the forms. The absolute remainder of the expectation is bounded by $C'_p(1+H)^6\rho^6$, by the scalar Taylor bound. Thus on this region the term $K\sum_i|z_i|^p$ dominates both remainders if $K\ge C_p+C'_p(1+H)^6$.

For $p>6$ the scalar function $|1+s|^p$ has nonnegative sixth derivative on the entire line, and that derivative has a positive lower bound on $|s|\le1/2$. Its Taylor remainder through degree five is everywhere nonnegative and at least $c_p|s|^6$ on that interval for a fixed rational $c_p>0$. Take $M$ large enough that $c_p\lambda M^2\ge C_p$. For $\rho\le\rho_0=1/(2M)$ the added atoms alone contribute remainder at least
$$
 c_p\lambda M^2\sum_i |z_i|^6\ge C_p\rho^6.
$$
This handles the case where a penalty of order $p$ alone would vanish too rapidly. The integer $M$ needs only polynomially many bits.

For both ranges increase the integer $K$ to at least $(1+1/\rho_0)^{\lceil p\rceil}$. On $\rho\ge\rho_0$ this gives $K\sum |z_i|^p\ge(1+\rho)^p\ge R(1,z)$. At $t=0$ the same follows directly using $\rho^p$ instead of $(1+\rho)^p$. Elsewhere rescale by $t$ using absolute homogeneity.

We have proved the global inequality for $F\ge0$. For the converse, fix a direction with $F<0$. Along that direction
$$
            P(1,sz)-R(1,sz)=\lambda s^4F(z_1,\ldots,z_{n-1})+o(s^4),
$$
since $p>4$ and the finite list is fixed. This is strictly negative for sufficiently small $s$. That value of $s$ never has to be computed. This completes the reduction.

## 3. A second application to exact matrix norm thresholds

For every fixed even integer $e\ge4$, testing either $\|B\|_{2\to e}>1$ or $\|B\|_{2\to e}\ge1$ for a rational rectangular matrix is $\exists\mathbb R$-complete. The same statements hold for $\|W\|_{e/(e-1)\to e}$ even for rational positive semidefinite $W$. This concerns exact comparisons. Compare [Barak et al.](https://arxiv.org/abs/1205.4484) for the $2\to4$ norm and approximation hardness.

Here is the general moment construction. Choose a fixed finite rational distribution on rational points matching the standard Gaussian moments through degree $2e$. Such a distribution exists since the Gaussian moment vector through that order is interior to the cone of moment vectors. To see this, the vector belongs to its closure by truncation and discretization. No nonzero polynomial of degree at most $2e$ nonnegative on the line has zero Gaussian integral, so no supporting hyperplane through that vector exists. The cone spans the space by Vandermonde interpolation. Approximate the vertices of a small surrounding simplex by finite rational conic combinations and use rational barycentric coordinates as in §1. The zeroth moment gives total mass one. A rational finite list can again be found by enumeration for fixed $e$.

Use $2e$-wise independent coordinates with this law to produce a rational vector $Z$ in the required dimension. Factor the fixed common probability denominator into prime powers. Independently for each use a field of the same characteristic large enough for all coordinates and all digits of that prime power. Evaluate random polynomials of degree below $2e$ as in §1 and retain the required digits. This gives a polynomial list for fixed $e$. Then
$$
            \mathbb E (Z\cdot x)^e=(e-1)!!\,\|x\|_2^e .
$$
The evaluation matrix of degree-$e$ monomials on this list has full row rank by the Gaussian mean-square identity through degree $2e$. After dividing the weights by $(e-1)!!$, perturb by a small rational signed solution, preserving nonnegativity, to obtain
$$
          \sum_j w_j (Z_j\cdot x)^e=\|x\|_2^e-\delta F(x)\|x\|_2^{e-4}.
$$
Here $\delta>0$ has polynomial bit size by the same minor estimate. Convert the weights to rational row scales as above. On the Euclidean sphere the maximum exceeds one exactly for strict negativity somewhere. The sign reduction in [Sources](Sources.md) has no boundary case, so also proves hardness for a weak threshold. For $W=BB^t$ the indicated operator norm is the square of the first, by Hölder duality and Cauchy–Schwarz. Membership follows by compactness of the norm spheres and existential quantification.

[Finite diagnostics](Check.py) test the moment coefficients, scaling, and the companion tensor constructions. They do not certify the asymptotic or complexity assertions.
