# A common polynomial with arbitrarily small polynomial corrections for the real Grothendieck problem

Let $V(A)$ and $S(A)$ be the real unit-vector and sign maxima of a bilinear form, and $K=\sup V(A)/S(A)$ for nonzero finite matrices. Normalize $V(A)=1$. Use unit vectors $u_i,v_j$ and write $t=t_{ij}=\langle u_i,v_j\rangle$. Choose a row set $I$, a real matrix $B$ on those rows and orthogonal projections $P_i$ of rank at most $d$ fixing $u_i$. Write $q=q_{ij}=\|P_i v_j\|^2$. For $0<|t|<1$ put
$$
 r=\frac{q-t^2}{1-t^2},\qquad x=\log\frac{t^2}{1-t^2},\qquad y=\log r .
$$
Allow $y=-\infty$ at zero. For a function $H$ of these two variables put
$$
 \nu(H)=\sum_{i\in I,j} b_{ij}t(1-r) H(x,y)
$$
omitting $t=0$ and $|t|=1$. Write $\|H\|_h$ for the maximum sup norm of all partial derivatives through order $h$ on $\mathbb R\times(-\infty,0]$, including the function. Require continuous derivatives there, one-sided at zero. For general tests allow arbitrary bounded values at $y=-\infty$, counted in the norm. Set $\Delta_h=\sup_{\|H\|_h\le1}|\nu(H)|$.

**Theorem.** For every $\alpha>0$ there exist a real polynomial $P$ and $\eta>0$ independent of dimension with the following properties.

1. For every positive integer $d$, nonnegative integer $h$ and $\epsilon>0$ there exist $\delta>0$ and **one** correction $H=(1-u^2)Q(u^2,q)$ with $u=|t|$ for a polynomial $Q$, with $\|H\|_h\le\epsilon$ such that
$$
 \sum_{i\in I,j} b_{ij} t (1-q)P(t^2)+\nu(H)\ \ge\ \eta                       \tag{1}
$$
whenever
$$
 S(A)\le1/K+\delta,\qquad
 \sum_{ij}a_{ij}t_{ij}\ge1-\delta,\qquad
 \sum_{i\in I,j}a_{ij}t_{ij}\ge\alpha-\delta,\qquad
 S(B-A_{I,*})\le\delta .
$$
The correction is continuous also at $y=-\infty$.

2. For sequences satisfying these hypotheses with $\delta\to0$ and fixed $d$, if $\Delta_h$ is bounded for **any** fixed $h$, the polynomial term alone has liminf at least $2\eta$. In particular this holds whenever $\sum |b_{ij}t|(1-r)$ is bounded.

The same holds for columns. The first assertion has **no** variation or discrepancy hypothesis. The polynomial correction is chosen before the matrix, vectors, row set, replacement and projections. High positive and negative masses close together in the logarithmic coordinates can cancel in $\Delta_h$. The use of a signed norm is important. Compare [angular escape](../WaringAndCurveArithmetic/Groth41.md), which used absolute mass with the additional factor $1/\sqrt q$. We do not assert a uniform positive tolerance $\delta$ as $d$ grows, or that $\epsilon=0$ is admissible in part 1.

We use the graded Gaussian law and Fourier argument of [Singh](https://hexagonmath.org/2612.12164v1) as preprint inputs, in the forms proved in [the signed trace argument](../CurveTestsAndOptimalLists/Groth40.md) and [angular escape](../WaringAndCurveArithmetic/Groth41.md). The new analytic issue is to preserve cancellation under dilation.

## 1. A polynomial for scalar differences

Consider all coordinatewise limits
$$
        s_m=\lim\sum_{i\in I,j}a_{ij}t_{ij}^m,\qquad m=1,3,5,\ldots,
$$
under the asymptotic hypotheses, ignoring the projections and taking $B=A_{I,*}$. Each coordinate has modulus at most one by testing tensor powers. The limits form a compact convex set by diagonal extraction and weighted block sums. Both maxima are additive on diagonal blocks, and we take the vector spaces of distinct blocks orthogonal. Empty limit sets make the theorem vacuous by compactness.

This set contains no constant sequence. Indeed $s_1\ge\alpha$. On projecting onto each scalar axis alone, the limiting Gaussian operator of [angular escape, §1](../WaringAndCurveArithmetic/Groth41.md) would then be $g\mapsto s_1g(X)$, forcing $f=g$ almost surely for almost every realizing pair by the sign relation there. This contradicts the mean sum $1/K<1$ of the grade correlations. The sign relation requires no mass bound.

Thus the compact convex image $(s_m-s_{m+2})_m$ excludes zero. A finite projection already excludes zero by compactness. Strict separation gives coefficients $p_j$ of a polynomial $P(z)=\sum_j p_j z^j$ and $\eta>0$ with
$$
                \sum_j p_j(s_{2j+1}-s_{2j+3})\ge 2\eta .                 \tag{2}
$$

## 2. Polynomial tests and analytic dilation

It suffices for part 2 to assume bounds on **limiting polynomial tests**. Suppose that along the sequence all odd moments of the averaged frames converge as in [angular escape, §1](../WaringAndCurveArithmetic/Groth41.md), with limiting tensors $C_m$ of norm at most one. Such extraction is always possible. Write $u=|t|$ and take
$$
 \Lambda(H)=\lim \nu(H),\qquad H=(1-u^2)Q(u^2,q)
$$
for any polynomial $Q$. These limits exist by tensor contraction in fixed dimension. Assume $|\Lambda(H)|\le M\|H\|_h$ on this space, extending by Hahn–Banach to the test space of the introduction, then complexifying. No uniform estimate on the original sums is needed.

Use the notation of [angular escape, §1](../WaringAndCurveArithmetic/Groth41.md). The scalar moments of $B$ equal $s_m$ in the limit by Grothendieck's inequality. Write $T$ for the scalar Hermite multiplier with entries $s_m$ on odd grades and $R=Ug$ for the limiting Gaussian response of a realizing sign. For almost every realizing pair, $R=f(X)|R|$ and the noise-deficit bounds of equation (2) there hold, also upon interchanging signs.

On a finite prefix of tensor rows of grades $a_s$ denote the perpendicular entries by $z$. Retain **all** scalar coordinates $X$ and these perpendicular entries in the conditional expectation $\bar R$. For a common scale $\sigma\ge1$ on any selected subset of the prefix of size $p$ we claim
$$
 \left\|\mathbb E_z|\bar R(X,\sigma z)|\right\|_{L^2_X}
       \le \sigma^{p/2}+C_h M.                                         \tag{3}
$$
Here and below scaling acts only on the selected rows. We can integrate away unselected perpendicular entries first because of sign alignment. Constants may depend on the prefix and grades but are independent of the scale.

### Scalar comparison

First the function
$$
                  T(g\circ\sigma)(X/\sigma)                              \tag{4}
$$
has norm at most $\sigma^{p/2}$ by contraction and Gaussian density change. It is real analytic as an $L^2$ function of $\sigma\ge1$, including a right expansion at one. This requires proof since $g$ may be rough.

Let $L$ denote the limiting functional $\lim\sum b_{ij}t\,F(t^2,q)$ on polynomials $F$. For odd $m$ and $k\ge1$ we have
$$
 |L(u^{m-1}(1-u^2)^k)|\le C^k\sqrt{(2k)!m!/(m+2k)!}.                    \tag{5}
$$
Indeed replacing $1-u^2$ by $q-u^2$ inside the power gives this estimate by tensor symmetry. Contract $C_{m+2k}$ against $m$ axial slots and $k$ perpendicular identities. The $\binom{m+2k}{m}$ placements of the axial slots are orthogonal and have equal component norms, and the identity factors cost at most $d^{k/2}$ using the actual frame dimension or a fixed enlargement. The difference is $\Lambda$ applied to
$$
 u^{m-1}(1-u^2)^k\sum_{j=0}^{k-1}r^j .
$$
Its test norm is bounded by $C_h^k\sup_{0\le v\le1}v^{m-1}(1-v^2)^k$. Indeed $x$ differentiation costs powers through order $h$ of $1+k+m(1-u^2)$ by the logistic derivative. Absorb these by replacing the factor $u^{m-1}$ by $u^{(m-1)/2}$, which costs at most an exponential in $k$ in the supremum by elementary maximization. The $y$ derivatives cost powers of $k$. The supremum is bounded by the right side of (5) after increasing $C$, by the binomial theorem with exponents $(m-1)/2,k$ and the factorial estimates, or directly by maximizing and using $(2k)!\ge(2k/e)^{2k}$. Constants here may depend on $M$.

Around $\sigma_0\ge1$ set $b=g\circ\sigma_0$, $X'=X/\sigma_0$, $\gamma=\sigma/\sigma_0$. For a polynomial $b$, the comparison $T(b\circ\gamma)(X'/\gamma)$ has a Wick expansion in $\gamma^2-1$. From an input normalized Hermite monomial of row degrees $\beta_s$, a choice of $k_s$ contractions in selected rows leaves $\ell_s=\beta_s-2k_s$ and total remaining grade $m=\sum a_s\ell_s$, odd and positive. Unselected rows have $k_s=0$. Its coefficient besides $(\gamma^2-1)^k$, $k=\sum k_s$, is
$$
 \prod_s\frac{\sqrt{\beta_s!/\ell_s!}}{2^{k_s}k_s!}\cdot
 L\left(u^{m-1}\prod_s(1-u^{2a_s})^{k_s}\right).
$$
This follows by first using a scalar noise multiplier $t^m$ and the Hermite generating function, then taking the limiting linear combination. The functional is bounded as in (5) with a further exponential factor by expanding the geometric sums in $(1-u^{2a_s})/(1-u^2)$, which only increases $m$. Since $\prod\beta_s!/\ell_s!\le(m+2k)!/m!$, the full coefficients are bounded by $C_1^k$ by the multinomial theorem. Each fixed contraction tuple acts as an injective shift of the retained basis indices. Summing over tuples therefore gives positive operator radius of convergence on Gaussian $L^2$. Evaluating at $X'$ costs at most $\sigma_0^{p/2}$. Approximate bounded $b$ by odd polynomials in a Gaussian law of slightly increased selected variances, dominating all input laws for nearby $\gamma$. The original expression converges locally in probability under scalar dilation by absolute continuity. This identifies the analytic series with (4).

### Difference estimate

Compare integration of $R$ after scaling $z$ with (4). For polynomial $g$ their difference equals $\Lambda$ applied to the following kernel, by the finite response formula and taking moments. Use $u=|t|$, extracting the sign by graded oddness. The changed coordinates fed to $g$ have means $u^{a_s}X_s$ and respective variances
$$
 v_s=\sigma^2(q^{a_s}-u^{2a_s})+1-q^{a_s},\qquad
 v'_s=\sigma^2(1-u^{2a_s}).
$$
The remaining scalar coordinates act by Gaussian noise at correlations $u^{a_s}$. Take the difference of the two Gaussian expectations divided by $u(1-r)$. For polynomials this belongs to the test space of $\Lambda$ before extension. Indeed the difference is odd in $u$ and divisible by $1-q$, treating $q$ as an independent variable. The identity is interpreted by duality against $L^2_X$ tests.

For bounded odd $g$ this kernel has derivatives through order $h$ in $(x,y)$ bounded in $L^2_X$ by $C_h\|g\|_\infty$, uniformly for real $\sigma\ge1$. It is also analytic in $\sigma$ locally around each such scale, with the same type of bounds on a small complex neighborhood, using complex Gaussian densities. We give the details.

* Each positive factor $u^2,1-u^2,r,1-r$ has all logarithmic-coordinate derivatives bounded by a constant times itself except $1-r$ near $r=1$. For $r\le1/2$ use
$$
 q^a-u^{2a}=r(1-u^2)\sum_{l=0}^{a-1}q^l u^{2(a-1-l)},\qquad
 1-q^a=(1-r)(1-u^2)\sum_{l=0}^{a-1}q^l .
$$
Thus all positive variances have derivatives bounded by constants times themselves. For $r\ge1/2$ the same holds using ordinary $r$ derivatives as well, since $v_s\ge c_a\sigma^2(1-u^2)$ there. The difference is zero at $r=1$, so integrating one more $r$ derivative gives the bounds after division by $1-r$.
* The unscaled lower bound $v_s,v'_s\ge1-u^{2a_s}$ shows that all positive-order derivatives of the means divided by the standard deviations are bounded by constants times $|X_s|$. Consequently differentiating the Gaussian densities costs only a polynomial in the finite $X_s$ in integrated absolute value. Indeed translation derivatives cost inverse standard deviations and variance derivatives cost inverse variances, by scaling. The tail operator and its $x$ derivatives are bounded on $L^2$ since on positive grade $m$ they have multipliers $\partial_x^j u^m$ bounded by $C_j u$. This follows from $\partial_x u=u(1-u^2)/2$ and boundedness of $(m(1-u^2))^k u^{m-1}$ for fixed $k$. The zero grade multiplier is constant. These operator estimates apply at each fixed prefix argument of the bounded sign.
* To divide by $u$ near zero, the centered tail already gains this factor. For the tail mean the integral with all means set to zero is zero by graded symmetry. Interpolate the means from zero to their stated values. The extra translation derivative gains $O(u\sum_s|X_s|)$ since the variances are bounded below here. The same holds after any indicated derivatives. This proves the claimed bounds, including at $r=0$ by the same finite formulas.

For nearby complex $\sigma$ the variances have positive real part and imaginary part bounded by a small multiple of the real part, and their sizes remain comparable to the original real variances. All density derivative bounds remain valid by taking absolute values of the complex Gaussian formulas. Local Cauchy estimates then give analyticity after applying $\Lambda$ by duality, with norm at most $C_h M$ for signs on the real axis.

We justify that the resulting analytic continuation bounds the **actual** integrated response. First take $g$ smooth bounded odd cylindrical with bounded derivatives of every order. For $1\le\sigma<\sqrt{2}$ the integrated response is continuous in the original Gaussian $L^2$ input by Cauchy–Schwarz, since the changed $z$ density ratio is square integrable. The polynomial identity passes to this $g$ by approximation. In detail, approximate on its finite coordinates with derivatives through order $2h+6$ uniformly after weighting by $\exp(-c\|X\|^2)$ for any sufficiently small fixed $c>0$. This follows by smooth compact truncation, Fourier inversion by finite sums of exponentials in that weighted norm and Taylor expansion of each exponential, dominated with derivatives by a fixed exponential in $\|X\|$. Symmetrize for oddness. For the kernels use differentiation on $g$ itself, a variance derivative costing two ordinary derivatives by the heat equation. The $u$ and $1-r$ divisions follow by integrating one derivative in each variable since the differences vanish on those faces. All means and variances are polynomial in $u,r$ with bounded coefficients apart from linear dependence on $X$. Thus these weighted approximations converge in the indicated test norm after pairing with $L^2_X$ functions by taking $c$ small, using Gaussian exponential integrability. The same approximation gives convergence in (4).

For arbitrary realizing signs approximate by such smooth cylindrical functions bounded by one, using conditional expectations and Gaussian smoothing. For $\sigma<\sqrt{2}$ the left sides converge strongly by the density estimate. The comparison (4) converges for each fixed real scale by bounded convergence along an almost everywhere convergent subsequence. For each scalar $L^2_X$ test the paired differences have locally uniformly bounded analytic extensions as just shown. Normal families thus continue the paired integrated response along the entire real ray with bound (3) times the test norm. There is no need to pass the Hahn–Banach functional through a pointwise limit.

Now pair with $f(X)$ times any nonnegative $L^2_X$ test. The original integral is nonnegative by sign alignment, and after multiplication by $\sigma^{\dim z_{\rm selected}}$ it is a Laplace integral with positive exponential factor
$$
                \exp\big((1-\sigma^{-2})\|z_{\rm selected}\|^2/2\big)
$$
against a fixed positive measure. Its power series in $1-\sigma^{-2}$ has nonnegative coefficients and continues analytically along $[0,1)$. By Pringsheim's theorem its radius is at least one. Monotone convergence now identifies the continuation with the actual integral at every finite scale. This proves (3).

Scaling the selected scalar prefix as well gives at most polynomial growth for the resulting mixed norm. Indeed on bounded scalar test supports the analytic continuation identity at each real scale agrees with (4) plus a weak limit of the smooth cylindrical kernel errors, by the normal families argument. For these errors the bounds above cost only a polynomial in the scalar prefix, with uniform tail $L^2$ estimates. After the scalar change the comparison term has norm at most one and the error still has at most polynomial growth in the scale, by the same estimates evaluated at the scaled prefix. Use compactly supported tests and duality to conclude.

## 3. Axiality

We check the two inputs to [angular escape, §3](../WaringAndCurveArithmetic/Groth41.md).

First, suppose a limiting tensor has a transverse component. By the frame averaging there is a monomial average, up to a nonzero constant,
$$
 A_0=\lim\sum b_{ij}t^{2a+1}(q-t^2)^b\ne0,\qquad a\ge0,\quad b\ge1.
$$
The sums are over the chosen rows and all columns. Use the extended functional $\Lambda$ of §2. For $\Re l>0$ put
$$
 A(l)=A_0-\Lambda\left(u^{2a}(q-u^2)^b(1-u^2)\frac{1-q^l}{1-q}\right),
 \qquad u^2=\frac{\exp(x)}{1+\exp(x)},\qquad q=u^2+r(1-u^2).
$$
Use the removable value at $q=1$ and complexify linearly. At positive integers this is precisely the limiting sum with the extra factor $q^l$ by the definition of $\nu$. It is analytic with at most polynomial growth and tends to $A_0$ as $l$ decreases to zero. Indeed all derivatives of $q$ of positive order in $x,y$ are bounded by constants times $q$. On $q\le1/2$ the differentiated powers are bounded by $C_h(1+|l|)^h$ and the factor $(q-u^2)^b$ with its derivatives is $O(q^b)$, giving continuity at zero in test norm by truncation. On $q\ge1/2$ use the integral of $l v^{l-1}$ over the segment from $q$ to one divided by its length, giving one additional polynomial factor. These estimates also give analyticity in the norm by local Cauchy estimates.

Thus if $E$ denotes the odd grades having axial tensors, $\sum_{m\in E}1/m<\infty$. Indeed $A(l)=0$ at positive integers with $2a+1+2b+2l\in E$, and we may divide by a sufficiently large power of $1+l$ and use the half-plane Blaschke condition. This is precisely the sparsity input of [the bounded Hermite lemma](../ExactRankAndFieldTests/Analytic39.md).

Second, on almost every scalar tail the prefix responses have the polynomially weighted mixed norm in step 1 of [angular escape, §3](../WaringAndCurveArithmetic/Groth41.md). The polynomial bound for simultaneous dilation just proved gives this by dyadic balls with sufficiently large weight exponent. Polynomial dependence on the perpendicular entries of one row again implies independence on those sections. Indeed scale only this perpendicular row by $s$ in (3). The bound is $\sqrt{s}+C_h M$, whereas a nonconstant polynomial has Gaussian mean absolute value growing at least linearly on dilation. Divide by $s$ and apply Fatou, integrating the remaining variables. The same reasoning applies to positive and negative parts and to fixed rotations among equal-grade rows, by applying the argument with rotated signs.

The rest of the Fourier contradiction in steps 2–5 there applies without change. Specifically the incidence equations and the product rule there use the unchanged sign and noise-deficit identities. The mixed norm gives the Fourier separation for the positive and negative parts, while the polynomial exclusion removes directions supported at zero frequency. The sparsity input transfers each discarded direction to the realizing sign. Thus a transverse moment would force the pair selected there to use only a single common grade-one direction after conditioning, contradicting the strict one-variable bound. All odd $C_m$ are therefore axial.

Tracing $C_{m+2}=s_{m+2}e^{\otimes(m+2)}$ in fixed dimension now gives
$$
               \lim\sum b_{ij} t^m(1-q)=s_m-s_{m+2}.
$$
Equation (2) proves part 2 by subsequence extraction.

## 4. Fixing the correction before the data

Write $J$ for the polynomial term in (1). For fixed $d$ and $\delta\le1$, $|J|$ is bounded by a constant depending only on $d,P,K$. Indeed $V(B)\le1+K$ and each $t^m q$ is an inner product between $u_i^{\otimes m}\otimes P_i$ and $v_j^{\otimes(m+2)}$, with the projection viewed as a tensor of norm at most $\sqrt d$.

For some $\delta>0$ and finite degree bound $D$ every admissible datum satisfies
$$
                     J+\epsilon\Delta_{h,D}\ge 3\eta/2 ,
$$
where the supremum in $\Delta_{h,D}$ is restricted to $H=(1-u^2)Q(u^2,q)$ of norm at most one with $Q$ of degree at most $D$. Otherwise along a sequence with $\delta\to0$ and $D\to\infty$ the truncated discrepancies would be bounded. After extracting tensors this yields exactly the bounded limiting polynomial functional of §2, contradicting (2) and §3.

This inequality persists for all convex mixtures because each finite mixture is itself a weighted block sum of admissible data. On each block extend the row projections by zero, retain the row sets blockwise and take the block sums of the replacements. Both $J$ and $\nu$ then mix linearly. The correction ball of radius $\epsilon$ in the finite-dimensional polynomial test space is compact and convex. For finitely many data, minimax against their probability simplex gives a common correction with all readings at least $3\eta/2$, by the mixture inequality. Compactness gives one correction for all data, proving (1).
