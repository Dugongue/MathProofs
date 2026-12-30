# A dimension-independent angular escape bound for the real Grothendieck problem

Write $S(A)$ for the maximum of $\sum a_{ij}\epsilon_i\delta_j$ over signs, $V(A)$ for the corresponding maximum with sign products replaced by inner products of real unit vectors, and $K=\sup_{A\ne0} V(A)/S(A)$. Consider any sequence normalized by
$$
 V(A)=1,\quad S(A)\to\lambda=1/K,\quad
 t_{ij}=\langle u_i,v_j\rangle,\quad
 \sum a_{ij}t_{ij}\to1
$$
with unit vectors in arbitrary dimensions. Take row sets $I$ of score $\sum_{i\in I,j}a_{ij}t_{ij}$ with liminf at least $\alpha>0$ and matrices $B$ on them with $S(B-A_{I,*})\to0$. Take row-dependent orthogonal projections $P_i$ of rank at most a fixed $d$ with $P_i u_i=u_i$. Set $q_{ij}=\|P_i v_j\|^2$ and
$$
       L=\sum_{i\in I,j}|b_{ij}|\frac{|t_{ij}|}{\sqrt{q_{ij}}}
                  \frac{1-q_{ij}}{1-t_{ij}^2},
$$
with quotient zero at $|t_{ij}|=1$ or $q_{ij}=0$. The last fraction measures the fraction lost of the squared length perpendicular to the row direction.

**Theorem.** There are $\eta>0$ and an integer $N$, depending only on $\alpha$, such that

* $\liminf L\ge\eta$, without any boundedness assumption.
* If $L$ stays bounded, by any finite bound, then
$$
 \liminf\max_{0\le h\le N}
       \left|\sum_{i\in I,j} b_{ij}t_{ij}^{2h+1}(1-q_{ij})\right|\ge\eta .
$$
In this case even the unnormalized absolute leakage $\sum|b_{ij}t_{ij}|(1-q_{ij})$ has liminf at least $\eta$.

The conclusions apply also to columns. The dimension $d$ must be fixed along a sequence, but neither constant depends on it or on the bound for $L$. 
In particular these estimates permit unbounded total variation both inside the frame and off it. Compare the [variation-bounded argument](../ExactRankAndFieldTests/Analytic39.md) and [fixed-dimension signed trace theorem](../CurveTestsAndOptimalLists/Groth40.md).

## 1. Limiting responses

First assume $L\le M<\infty$. Follow [the signed trace argument, §§1–3](../CurveTestsAndOptimalLists/Groth40.md), using the cited Gaussian and Fourier inputs from [Singh](https://hexagonmath.org/2612.12164v1). Write $D=\max(d,2)$, identify each projected space isometrically inside $\mathbb R^D$ sending its row direction to $e=e_1$, and denote the projected column vectors by $w_{ij}$. Average over rotations and reflections fixing $e$ by the operator $\mathcal P_m$. Extract limits, for odd positive $m$,
$$
 C_m=\lim \sum_{i\in I,j} b_{ij}\mathcal P_m(w_{ij}^{\otimes m}),\qquad
 \tau_m=\lim\sum_{ij}a_{ij}t_{ij}^m .
$$
Testing against a unit tensor pulled back through each frame and column tensors $v_j^{\otimes m}$ gives $\|C_m\|,|\tau_m|\le1$ since $V(B)\le1+o(1)$. Here $\tau_1=1$, $C_1=c e$ with $c\ge\alpha$.

We prove that $C_m$ is a multiple of $e^{\otimes m}$ for **every** odd $m$. No trace identity is assumed. Use the following notation from the signed trace argument.

* Scalar Gaussian coordinates have positive integer grades $a_s$, infinitely many of each grade. Oddness means antisymmetry under the simultaneous changes of signs in odd grades. Take independent standard Gaussian tensor rows $Y_s$ of orders $a_s$ on the frame, using all ordered entries. Put $X_s=\langle Y_s,e^{\otimes a_s}\rangle$.
* The contraction $U$ sends each odd normalized Hermite monomial of multi-index $\beta$ to the chaos with coefficient tensor $C_m$ in the normalized Hermite isometry, grouping the $m=\sum a_s\beta_s$ slots into $\beta_s$ blocks of length $a_s$ per row. This commutes with orthogonal mixing among rows of equal grade. For an odd bounded function $g$, $R=Ug$ is the strong Gaussian $L^2$ limit of
$$
 R_n(Y)=\sum_{i\in I,j} b_{ij}\mathbb E_{\rho,Z}\,g\left(
   \left(\langle Y_s,(\rho w_{ij})^{\otimes a_s}\rangle
                      +\sqrt{1-q_{ij}^{a_s}}Z_s\right)_s\right),       \tag{1}
$$
where $n$ indexes the sequence, $\rho$ averages the frame and the $Z_s$ are fresh standard normals. Indeed the finite chaos coefficients converge with uniformly bounded operator norms by the preceding tensor test.
* For almost every realizing sign pair $f,g$ of Singh's Lemma 1 with grade correlations $c_m$ and $\mathbb E c_m=\lambda 1_{m=1}$, one has
$$
 R=f(X)|R|,\qquad
 \mathbb E(|R|-f_t(X)R)\le D_t=\lambda-\sum_m c_m t^m\tau_m,\qquad
 \sum_{\ell\ge1}2^{3\ell/4}D_{1-2^{-\ell}}<\infty .                 \tag{2}
$$
Here $f_t$ is noise averaging at correlations $t^{a_s}$. Indeed the gain from optimizing row signs is bounded by the score deficit, then averaging and conditioning only decrease gain. Replacing the rows by $B$ costs at most twice the sign-norm error. This is exactly the argument of §3 there, independent of any trace identity. It applies also interchanging $f,g$.

## 2. Dilation after integrating the perpendicular variables

For a finite prefix write $x,z$ for its scalar and remaining entries and $y$ for the Gaussian tail. Let $\sigma_s\ge1$ scale finitely many rows in that prefix.

Let $\bar R$ denote conditional expectation of $R$ retaining **all** scalar coordinates $X$ but only the perpendicular entries $z$ in the prefix. Then
$$
       \left\|\mathbb E_z|\bar R(\sigma x,\sigma z,X_{\rm tail})|
                         \right\|_{L^2_X}\le 1+C M ,                 \tag{3}
$$
where $C$ depends only on the prefix and grades. The order of integration matters. By (2) the inner expression is the absolute value of the integral, since the sign depends only on the scalar coordinates. We can thus integrate **all** perpendicular entries before estimating.

First use (1) and suppress $ij$, writing $u=t_{ij}$ and $q=q_{ij}$. Integrating all perpendicular entries after scaling gives a response with arguments independent conditionally on $X$, of means $\sigma_s u^{a_s} X_s$ and variances
$$
 v_s=\sigma_s^2(q^{a_s}-u^{2a_s})+1-q^{a_s}.
$$
Compare this with using $g\circ\sigma$ in (1) and then integrating without scaling the frame. The means agree and variances become
$$
                   v'_s=\sigma_s^2(1-u^{2a_s}).
$$
For $|u|=1$ or $q=1$ there is no discrepancy. Otherwise the relative differences are at most $a_s(1-q)/(1-u^2)$ on the changed coordinates and zero elsewhere. The discrepancy in expectations of a sign is at most $C(1-q)/(1-u^2)$ by the Gaussian density derivative in the variance for relative differences below one half, and trivially otherwise.

For $0<q$ and $|u|\le\sqrt q/2$ there is in fact the additional factor $|u|/\sqrt q$ in $L^2_X$. Divide the changed coordinates by $\sigma_s$ and view the integrand as $g\circ\sigma$. The unchanged tail acts on the tail variables by Gaussian noise averaging of norm at most $|u|$ on functions of mean zero by the Hermite expansion. Thus the tail-centered part satisfies the improved bound, integrating this $L^2$ estimate against the absolute difference of the two prefix densities.

The tail mean is odd in the changed coordinates (under grading), so its integral against either centered density is zero. After dividing by $\sigma_s$ each standard deviation is at least $\sqrt{q^{a_s}-u^{2a_s}}\ge q^{a_s/2}/2$. Hence shifting to the indicated means changes the integral by $O((|u|/\sqrt q)\|X_{\rm changed}\|)$ by Gaussian translation. When $q\le3/4$ this suffices. When $q>3/4$ the divided variances lie in a fixed compact subinterval of $(0,1]$. Applying the mixed derivative in translation and variance to the Gaussian densities gives the same bound times $1-q$, since these derivatives have uniformly bounded $L^1$ norms by scaling. This proves the discrepancy estimate in all cases, including $q=0$ by oddness.

Summing proves the bound on the integrated responses since the comparison term has norm at most $1+o(1)$ by the finite chaos operator bound. To justify passage to the limit first integrate only the **unchanged** perpendicular tail in (1), giving strong $L^2$ convergence before scaling. To integrate the scaled perpendicular prefix, a separate uniform integrability justification is needed.

Here is that justification. Insert a smooth cutoff of the **unscaled** perpendicular prefix $z$, equal to one on a ball of radius $R_0$ and zero beyond twice that radius, bounded between zero and one with uniformly bounded derivatives for $R_0\ge1$. The error of truncating the comparison term is $o_{R_0}(1)$ uniformly in the sequence, by Cauchy–Schwarz and the finite chaos bound. The discrepancy estimate for the omitted part likewise gains a factor $o_{R_0}(1)$. To see this keep the rotation in (1) fixed and divide by $\sigma_s$ as before. Project the perpendicular prefix onto the one direction per changed row that occurs in the arguments, choosing an arbitrary direction for zero coefficients. Its joint Gaussian density weighted by one minus the cutoff tends to zero in every Schwartz seminorm after integrating out the unused directions, uniformly by orthogonality. The two changed distributions for the omitted part are the laws, with this same weight, of
$$
       u^{a_s}X_s+\sqrt{q^{a_s}-u^{2a_s}}\,Z'_s
                              +b_s\sqrt{1-q^{a_s}}\,Z_s,
       \qquad b_s=\sigma_s^{-1}\text{ or }1
$$
where $Z'$ carries the weighted density. After normalizing each coordinate by $\sqrt{1-u^{2a_s}}$, derivatives through order three of the resulting densities have $L^1$ norms tending uniformly to zero for fixed scales, also for intermediate residual variances. Indeed in each coordinate either the $Z'$ coefficient or the $Z$ coefficient is bounded below in modulus by $1/(\sqrt2\max\sigma_s)$. Move derivatives onto that density before pushforward and use the Schwartz bounds. A derivative in normalized residual variance costs two translation derivatives by the heat equation. Thus the variance comparison gains the claimed factor. When $|u|\le\sqrt q/2$ and $q>3/4$ the same reasoning applies to the mixed derivative and the oddness argument, taking the cutoff radial so the weighted centered measures preserve graded symmetry.
For $q\le3/4$ with fixed scales the normalized residual variances are bounded below, so the translation argument alone suffices. The tail-centered argument is unchanged. This proves the asserted gain. With the cutoff present convergence is local in the changed scalar coordinates and strong after integration there against bounded compactly supported tests by absolute continuity with bounded density ratios on compact sets. Thus each truncated integral in the limit has $L^2_X$ norm at most $1+CM+o_{R_0}(1)$ by duality. By (2) it has a fixed sign given $X$, so Fatou as the cutoffs exhaust proves (3).

## 3. Excluding transverse moments

Suppose some $C_m$ is not a multiple of $e^{\otimes m}$. Put $E$ equal to the positive odd grades where it is such a multiple. Then $\sum_{m\in E}1/m<\infty$. Indeed choose a transverse monomial $P$ of odd degree $b$ with nonzero limiting average $A_0$ against the rotated weighted points in §1. By reflection symmetry it has an odd positive power of the first coordinate. For $l\ge0$ let $A_l$ be the limiting averages of $P(w)\|w\|^{2l}$, given by the higher moments. Project the rotated signed measures with weights $b_{ij}P(w)(1-q_{ij})$ to $q_{ij}\in[0,1]$ and take a weak limit $\nu$, possible by the bound on $L$. Then
$$
         A_l=A_0-\int\frac{1-q^l}{1-q}\,d\nu(q).
$$
At one use the limiting quotient. The formula with complex $l$ in the right half-plane is analytic and of at most linear growth (split at $q=1/2$). There is no atom at zero since $P$ has at least two perpendicular factors, so the function tends to $A_0$ as $l$ decreases to zero. Dividing by $1+l$ and using the Blaschke zero condition as in [the variation-bounded proof, §2](../ExactRankAndFieldTests/Analytic39.md) proves the sparsity assertion, because $A_l=0$ if $b+2l\in E$.

Fix a sign pair satisfying (2) violating the one-dimensional bound as in [the signed trace proof, §4](../CurveTestsAndOptimalLists/Groth40.md), namely $\operatorname{Im}\sum c_m i^m>2\log(1+\sqrt2)/\pi$. We explain precisely how to apply that Fourier argument with the averaged response $\bar R$ on each prefix.

1. Keeping all scalar coordinates retains (2) by conditioning. On almost every scalar tail, $\bar R$ is tempered, with
$$
    \int\left(\int|\bar R(x,z)|(1+\|z\|)^{-N}\,dz\right)^2
                                  (1+\|x\|)^{-N}\,dx<\infty
$$
for sufficiently large $N$. Indeed (3) at a common scale $s$ bounds the expectation of the same unweighted mixed square integral on balls of radius $s$ by $O(s^{\dim x+2\dim z})$ by Gaussian density lower bounds. Sum over dyadic balls, using Minkowski. Polynomial dependence on the perpendicular coordinates of a single row implies independence there. Scale that row alone in (3). The scalar density loses at most a factor of $s$ and the perpendicular mean absolute value of any nonconstant polynomial grows at least linearly, so Fatou, first inside and then outside the absolute integral, excludes nonconstant dependence on positive-measure sections. This applies also to positive and negative parts, and after mixing rows of equal grade by equivariance.

2. The transform of $\bar R$ on a prefix satisfies every polynomial of the incidence cone of §4 there by (1), since the extra conditioning preserves the linear evaluation dependence. Its positive and negative parts satisfy the equations at most linear in scalar frequencies by (2) and exactly the derivative and product-rule estimate there. Thus on prefixes containing a higher-grade row and exhibiting both signs in $f$ at the given scalar tail, the first-order frequency equations in that proof imply independence of that row's perpendicular entries. Almost every scalar tail eventually exhibits both signs by reverse martingale convergence. Taking increasing prefixes recovers $R$ in $L^2$ by conditional expectation, and hence the same independence (the exceptional section probabilities tend to zero and the conditional squares are uniformly integrable).

3. Whenever $R$ ignores a perpendicular row, the chaos formula forces the grades of every nonzero coefficient of $g$ involving that coordinate to belong to $E$, by full tensor symmetry. Hence $g$ ignores that coordinate by the bounded sparse Hermite lemma of [§2 here](../ExactRankAndFieldTests/Analytic39.md), applied to its difference from the conditional average. This holds also after orthogonal mixing. Interchange the signs as well. Thus both signs use only grade one.

4. As in the cited Fourier argument the transforms of $\bar R_\pm$ satisfy the two-by-two minor equations and the two signs have disjoint supports for fixed $x$ in physical space. The separation proof of [Singh Lemma 3](https://hexagonmath.org/pdf/2612.12164v1#page=7) works with the mixed norm of step 1. Its scalar-frequency cutoffs converge in this norm by density and polynomial translation bounds, and the products on separate perpendicular variables converge against Schwartz tests by Cauchy–Schwarz on the scalar variables and separate weighted absolute integrals on the other two. These are the only uses of weighted square integrability there. Thus whenever both transforms have perpendicular frequencies, all such frequency columns lie in one common line in row space.

5. For clarity, these lines are consistent despite averaging out the later perpendicular entries. Some finite prefix of length $h$ has genuine perpendicular dependence for $\bar R_+$ on a positive measure of scalar tails, and likewise for $\bar R_-$ by oddness. Otherwise by convergence $R$ would ignore all perpendicular entries and step 3 would make $g$ constant. The conditional probabilities of those events given scalar tails after $n$ are eventually positive almost surely by reverse martingale convergence. On these longer sections both transforms have perpendicular frequencies projecting nontrivially to the first $h$ rows. Indeed absence gives polynomial dependence on the corresponding entries by distributional support, hence independence by step 1. This descends to the shorter response by integrating the additional perpendicular variables, since conditioning preserves the sign. Thus the common lines exist eventually and project nontrivially onto the first $h$ rows.

   As in the signed trace proof, the lines are measurable by countable tests on open direction charts. For $n'>n$ the shorter spectra are contained columnwise in the projection of the longer line whenever both exist, almost surely. Indeed sufficiently high derivatives in perpendicular column directions orthogonal to the longer line vanish by distributional support. Restrict to directions supported on the first $n$ rows and pass these identities to shorter sections by Fubini and Gaussian integration in the extra perpendicular entries. This uses only local integrability with that Gaussian weight, available by the original Gaussian square bound, and measurable choices of bases with countable dense tests. No dilation in a tail-dependent direction is needed. Thus the projection is the shorter line. For each $r\ge h$ projections to the first $r$ rows eventually stabilize to a nonzero line, deterministic by tail triviality. By step 1 after fixed rotations, the longer averaged responses ignore the perpendicular directions supported on these $r$ rows orthogonal to this deterministic line on the eventual events. Passing to $R$ by conditional convergence gives that same independence.

By step 3, $g$ ignores all those row directions. Their increasing union has closure of codimension at most one by consistency and nonzero projection onto the first $h$ rows. Hence $g$ uses one Gaussian coordinate by continuity of its Hermite tensors. Conditioning $f$ on that coordinate preserves the correlations, a contradiction to our choice of pair. This proves that every $C_m$ is axial.

## 4. Uniformity

Put $s_m=\lim\sum_{i\in I,j} b_{ij} t_{ij}^m$ for odd $m$, after extraction. Since $C_m=s_m e^{\otimes m}$, tracing $C_{m+2}$ gives
$$
           \lim\sum_{i\in I,j} b_{ij}t_{ij}^m(1-q_{ij})=s_m-s_{m+2}.
$$

If the second conclusion failed uniformly, choose for each $k$ a bounded-$L$ sequence with liminf of the maximum through $h=k$ below $1/k$, allowing its own dimension and bound. Pass to that subsequence and extract the limiting tensors. The displayed identity lets us choose one term with the first $k$ successive scalar differences at most $2/k$, with all asymptotic hypotheses met to within $1/k$. On this diagonal sequence, after extraction, all odd scalar limits equal a common $c\ge\alpha$. Use §1 on the diagonal sequence projecting onto the scalar axis alone. Formula (2) does not need the leakage bound. Since all tensors are now $c e^{\otimes m}$, $R=cg(X)$, forcing $f=g$ almost surely for almost every pair. This contradicts $\mathbb E\sum_m c_m=\lambda<1$.

Finally each signed defect is bounded by $L$. A subsequence with liminf below the asserted gap can be restricted to bounded $L$, already excluded. This proves both assertions.
